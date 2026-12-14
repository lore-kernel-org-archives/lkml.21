Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253324;
	b=sEdNC8FolaWp0kDMQ8beAll6EjMn1MQoiHer1Aj2e7MurAN+Jxkk911IrdieETWM65lM
	 letZuE5V8EfiAwcD7etyx4JRtfArVc5W3ZNv778EFUQYWBT4MQHOsLz/6G9NyHfnQ2dZU
	 qbXOxJ4tcxyR1FYzeHhvwMSAmtMTHmnyJUu8XYdNsR4xahYHNsS2HK40ryUNH0ozmJKcQ
	 6wM0LKufpSTo1HmyWf6Lv+2Z6CxglGqHMWoYsSvbVJOXx3ysVdxfkhXfSO22gDDPCY8OU
	 UxQy0GVfFXQ02nezd9dc1rK/FL3v6J5b9CPwtvwBbENlNUwkzVc5Q4lfCDB7b6WSAig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u/1lSZM5eAhK0VSqt8bexWz7hJuk76HAJibJ6ZUWNaw=;
	b=Hbhdd+bn5ewFj94ItwKzCQ33olG+FNEV/5WOnN1slkiYN3ud8bg5sZ4NB6vY/4+GxlzT
	 Y63d4YYTgW1xse8M5ELpyW4OUS1YrtzvLy9n2mvMTIlNXNHFPBTU9oY06WiTShg9JaQlS
	 cyXjnGeOK0xTaEp7rA4c1aiBXl3pTh1aBqoOOjnfBOkYuR1s4zhhp9Q1LAGITfZvGGUrY
	 gF2fy90GrlW7GBorvSR5vqfwMB7MnkznBHOR4nleqI2x4Ss2N7AcK7CCmBV8lUOrtf0wC
	 AeZyuA7wf2Wv/HRkQn+lvRfplwcobPuD61YEgRH6knLoOGw+mKlDxd+khi18znXlpgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cBFMs1Om;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kVqrt1cF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEFC606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEFC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cBFMs1Om;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kVqrt1cF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLk83307680
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u/1lSZM5eAhK0VSqt8bexWz7hJuk76HAJibJ6ZUWNaw=; b=cBFMs1Om/eyhyXYs
	ZmsAWotPEUT9ARxjmAn4Wp0Q4R9AKrDm7VpkeRRHEwxNAaFTRB2Ex2sr/4XUQhcL
	L9/OdAL4jU6rd1XebcAnnEgmTCbRkAexI8nruqLZZ1mnpgeJ7ZU+/hCJaP1QxHIe
	JfWwkUhKxnawJV0GqdYwzoVHqqQx8wJYJrLAoIKj77DiO2/NHgTrItGCTMBzwF4P
	xFw++RCCrNF0/nFmrX7kOR7VFIsLOpyh75jlPjDYKjJs5APEa7m4Iw3eAbIhBvot
	jZbNrgcLOVXHl6NGcTtmw5vEA1OEhNBYxAFV4mf8TNUx0IQJ3AdTqUsUzSsQSst5
	7q4nYw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98vub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:02:03 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd97f89731so1568035a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253323; x=1797858123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/1lSZM5eAhK0VSqt8bexWz7hJuk76HAJibJ6ZUWNaw=;
        b=kVqrt1cFWyaJN99oDJ0f12Zf9V6r83Yy1pOKUmS6hMgj15KbheykWjVzh7ovOO2T5D
         aCJcYwN2mDh5bKk6R6f3YWpgNjAT/Hh2S0LMDvAbQohDLBRhQSJ2JNn14PdPCuPt+72L
         gjRv1ziu5RKG1yrUDQJqd+edE4kXwpHsb7lLHK0F9H2+tFLP+reyGuZribs9tvOQ6mAC
         BdUnxY4oXaCCaJLff5KIeWsto78A9QsloYw3ghw56yx/EEIQZMVOaahVrX2VdAH6JU5l
         vkI5T7dAanWCHP1/tk/lziSw4HCkvwJwWsi3jkb+CCcGu6TIEUbC6SSNpf2q6sheLpcu
         jHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253323; x=1797858123;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/1lSZM5eAhK0VSqt8bexWz7hJuk76HAJibJ6ZUWNaw=;
        b=taMbWQgVzqSEcza+cIhKPf5sPCDdpJS4tzQMYJWHERrNjpQndossuvWg4TSEV8Of1q
         J6tYnbBIh2AlAF3FvlWk4LW0F5OD38kF3oUB8OOTm7O5JffjCcrpM4QfguIiUE6allwn
         +cOmvts9aW8eiWleS+UR0BbLr5pW6FOCNtWUMeAG91oDDgnH339bckOtxj+XUSae7adY
         I7SEqxxODCLBB0/DiUPrjoNYiwi8fSI9dLxI+3SEeTpGNttjW1yXXvgTvOzDhVsIkBtE
         PNxFlcCByekM4TpV+p71NKSQl7h9P4Yt4YdZxHoo6Etyais409xMzX0im/QWqJ3AQBX+
         E52g==
X-Forwarded-Encrypted: i=1; AL+hErFvptC5Q2OEzn+M8SfDRBk6wT77xr+tjWb3JIRRc4GaOBsyib+HuJ37XJOJqCauPuzpEgzar6n3W1LcCmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtH6Gp1KdCTqzTzIp9sTWc3APPjPuRTuL0heMU9oUHMFUyEOSN
	Da+gDUUbQB0yUqz+ix3Dd7yf2ULXsmXsyzdT536l8ouU2BuEvyT6NyZLv+OBrd4khU+lVKcsVOI
	KeSPWWY/FVz1rLfefkFmq+0y7e+n+JQXQOJ6BEj/ZkGY/5sFEzmyIMnECGL++iAh7gVzzhke0F8
	Q=
X-Gm-Gg: AZFdTZeg5Cfc43Zfj1P/ek2tdoHRIrL4dfwPauw6d2d5bfmRTl53b+zrji9mG6vp0gI
	No/NUOQ8+7et3nIi02JI5p/c7gidjkqtvAVPnLPRW/DHc6OVhx9NvCJaI/CU1mHxIAWi5qdnqR4
	Yb8b69bBuzImb2NulYodhPfdD9aqMf5rMBdaSFzdwQb+XgTcVjc4zFpiyH/+tRXs2bTVB2Fze3O
	L1/8rjFIpLENqR9/kEA27WyOiCgClTfEl44SEhHVF+4Eq4Uo5AbDqISilh77Ael/mbNyN4dO3ZJ
	YsATEvOc51GomOE7K+S8TlGTMjauK6+S5ln9PGDqdp0wI+cN+HDNyTAgnENCjyP7VOOMSRTOsM2
	sEnCJzgilT2glx1My+CHfd7m+NbHq0GIsJfryZGuYJk/pwm6RCJD54QbxTRiX2ysNb1q13GtNlc
	qnWN/BgVErH3soTj1S6G1siPw1Z9UgxBY=
X-Received: by 2002:a17:90b:4c8f:b0:3b5:2790:e0ee with SMTP id 98e67ed59e1d1-3b8dd499788mr4314793a91.51.1797253322335;
        Mon, 14 Dec 2026 05:02:02 -0800 (PST)
X-Received: by 2002:a17:90b:4c8f:b0:3b5:2790:e0ee with SMTP id 98e67ed59e1d1-3b8dd499788mr4314718a91.51.1797253321642;
        Mon, 14 Dec 2026 05:02:01 -0800 (PST)
Received: from [10.133.33.45] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf116bsm3798865a12.23.2026.12.14.05.01.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:02:01 -0800 (PST)
Message-ID: <3c628151-b794-4077-9ff5-20f9f121b611@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 21:01:56 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] opp: Use the first clock for multi-clock frequency
 lookup
To: Chuan Liu <chuan.liu@amlogic.com>, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
 <20261210-opp_core-v2-1-ee08f482ac24@amlogic.com>
 <def3cb80-7bfc-4011-96ac-ea1bf2239582@oss.qualcomm.com>
 <f6b8951e-3629-4a5a-9141-91b2a7a67c3c@amlogic.com>
 <dabaa604-5375-43a5-add4-3f66c2d5b6ee@oss.qualcomm.com>
 <c80baa1b-362d-4617-8a23-1e39204c7430@amlogic.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <c80baa1b-362d-4617-8a23-1e39204c7430@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fe8cb cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=_EeEMxcBAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BY5PBP3jAAAA:8
 a=g6vCjoi3sCm5fcvPCnkA:9 a=PRpDppDLrCsA:10 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-GUID: PoeQ2YQjBYBIFf_e32Ufz8VkI-1ikhTA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXxrLMEXzYGzvU
 6IvJt2AKTn9U2oCOSw055Q0q/P0QCOxl7Wd1c4cAaUEQBiwiZRpBU+qmK6ItCJ+j+9vlSCH7EI5
 bTuDOb4MNzRV/daFoig4ACpXOwmOYUz2H0wlDOMitkmfVHX5A/e2wQqXjF85vUzWWxjBxaMFJwf
 VKiGTDU9iNAR4Oy/8svKnKOPX1RBQe6wdj+xL56Or/wIGxKU2fcveGhYrRSSil4pj2mvTndvXzV
 onScOtnqsbj0Fpose6Rdb6shqcJXkhbOUcakjDPa1kkJR6ajh8HZOzwQA0hXJl2H0tF5YLlxTSc
 D4oxrH3c0312K65+DCF7XIMPT2fDyo+HRB1a094z10AfCXTTG/i6dkR5/DPxBPpILMuBrYwYWQQ
 Nmg5NczVbTHCE0xWGwNshGwvbujoC70xG0c0+iJ7eCG5pwZ2AU585ml3vUgXmEfbaGvhBy74wd3
 TZ+yWp+NMqVXDnfVBmw==
X-Proofpoint-ORIG-GUID: PoeQ2YQjBYBIFf_e32Ufz8VkI-1ikhTA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX4TeOQragnlJA
 XkLoxl0P+NBJkb65bj59vREFJws/4uR3irMvJ+jOw7AAaregubZzBv2nfd7/Te/uVVILsP5efYJ
 rrn5DhoD76aQ/aubfDjH/zqLgjcaYVc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 12/11/2026 5:16 PM, Chuan Liu wrote:
> Hi Zhongqiu,
> 
> On 12/11/2026 4:48 PM, Zhongqiu Han wrote:
>> [ EXTERNAL EMAIL ]
>>
>> On 12/11/2026 4:27 PM, Chuan Liu wrote:
>>> Hi Zhongqiu,
>>>
>>> On 12/11/2026 3:34 PM, Zhongqiu Han wrote:
>>>> [你通常不会收到来自 zhongqiu.han@oss.qualcomm.com 的电子邮件。请访问
>>>> https://aka.ms/LearnAboutSenderIdentification，以了解这一点为什么很 
>>>> 重要]
>>>>
>>>> [ EXTERNAL EMAIL ]
>>>>
>>>> Hi Chuan,
>>>>
>>>> On 12/10/2026 11:00 PM, Chuan Liu via B4 Relay wrote:
>>>>> From: Chuan Liu <chuan.liu@amlogic.com>
>>>>>
>>>>> The OPP core supports configuring multiple clocks through the
>>>>> config_clks callback. However, frequency-based OPP lookup and
>>>>> initial current OPP detection still assume a single clock in
>>>>> some paths.
>>>>>
>>>>> For multi-clock OPP tables, use the first clock as the primary
>>>>> clock for frequency-based OPP lookup. Keep the single-clock-specific
>>>>> helpers unchanged, and use indexed lookup for initial current OPP
>>>>> detection.
>>>>>
>>>>> Also allow dev_pm_opp_find_freq_ceil() to use clock index 0.
>>>>> This is needed by users such as CPUFreq table initialization
>>>>> and Energy Model registration, which use this API without an
>>>>> explicit clock index.
>>>>>
>>>>> The primary clock is used only to identify the target OPP.
>>>>> The OPP configuration callback remains responsible for applying
>>>>> all clocks associated with the selected OPP.
>>>>>
>>>>> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
>>>>> ---
>>>>>   drivers/opp/core.c | 18 +++++++++++++++---
>>>>>   drivers/opp/opp.h  |  3 ++-
>>>>>   2 files changed, 17 insertions(+), 4 deletions(-)
>>>>>
>>>>> diff --git a/drivers/opp/core.c b/drivers/opp/core.c
>>>>> index 4ccce7b6afcb..69a872522da4 100644
>>>>> --- a/drivers/opp/core.c
>>>>> +++ b/drivers/opp/core.c
>>>>> @@ -769,13 +769,22 @@ static noinline struct dev_pm_opp
>>>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>>>                                       assert_single_clk);
>>>>>   }
>>>>>
>>>>> +static noinline struct dev_pm_opp *
>>>>> +_find_freq_ceil_indexed(struct opp_table *opp_table, unsigned long
>>>>> *freq,
>>>>> +                     u32 index)
>>>>> +{
>>>>> +     return _opp_table_find_key_ceil(opp_table, freq, index, true,
>>>>> _read_freq,
>>>>> +                                     assert_clk_index);
>>>>> +}
>>>>> +
>>>>>   /**
>>>>>    * dev_pm_opp_find_freq_ceil() - Search for an rounded ceil freq
>>>>>    * @dev:    device for which we do this operation
>>>>>    * @freq:   Start frequency
>>>>>    *
>>>>>    * Search for the matching ceil *available* OPP from a starting freq
>>>>> - * for a device.
>>>>> + * for a device. For multi-clock OPP tables, the primary clock is 
>>>>> used
>>>>> + * for frequency-based lookup.
>>>>>    *
>>>>>    * Return: matching *opp and refreshes *freq accordingly, else 
>>>>> returns
>>>>>    * ERR_PTR in case of error and should be handled using IS_ERR.
>>>>> Error return
>>>>> @@ -790,7 +799,7 @@ static noinline struct dev_pm_opp
>>>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>>>   struct dev_pm_opp *dev_pm_opp_find_freq_ceil(struct device *dev,
>>>>>                                            unsigned long *freq)
>>>>>   {
>>>>> -     return _find_key_ceil(dev, freq, 0, true, _read_freq,
>>>>> assert_single_clk);
>>>>> +     return _find_key_ceil(dev, freq, 0, true, _read_freq,
>>>>> assert_clk_index);
>>>>
>>>> With only this patch applied, a platform that sets up a multi-clock CPU
>>>> table via dev_pm_opp_set_config() now gets past cpufreq-dt probe, but
>>>> set_target() still calls dev_pm_opp_set_rate(), which passes ERR_PTR(
>>>> ENODEV) to clk_round_rate() and then oops, until patch 3/3 switches
>>>> set_target() to dev_pm_opp_set_opp() for such tables.
>>>
>>> Are you suggesting that replacing assert_single_clk() with
>>> assert_clk_index() could trigger the oops related to clk_round_rate()?
>>
>> Yes, but only if this patch is applied first, alone. Probe would
>> succeed, but the existing set_target() -> dev_pm_opp_set_rate() path
>> would then oops until patch 3/3 is applied, right?
> 
> Not exactly. The oops is not caused by replacing assert_single_clk() 
> with assert_clk_index().
> 
> Even without this patch, calling set_target() -> dev_pm_opp_set_rate() 
> for a multi-clock OPP table would hit the same issue. The root cause is 
> that opp_table->clk is not initialized for multi-clock tables; their 
> clock handles are stored in opp_table->clks instead. However, 
> dev_pm_opp_set_rate() still relies on opp_table->clk and eventually 
> passes the error pointer to clk_round_rate().
> 

Agreed, the root cause is in dev_pm_opp_set_rate(): it passes
opp_table->clk to clk_round_rate() before its own assert_single_clk()
check in _find_freq_ceil().

But without this patch that path can't be reached, because cpufreq-dt
fails cleanly in probe (dev_pm_opp_init_cpufreq_table() ->
dev_pm_opp_find_freq_ceil() -> assert_single_clk()), right?

So how about reordering the series so that this patch comes last,
i.e. the current 2/3 becomes 1/3, 3/3 becomes 2/3, and this patch
becomes 3/3?


>>
>>>
>>> I don't think these two are related. In fact, the oops you mentioned is
>>> one of the issues I am trying to address with this series. When cpufreq-
>>> dt is extended to support multi-clock OPP tables, registering the Energy
>>> Model can hit the existing single-clock restriction in this lookup path.
>>> This change allows the lookup to use clock index 0, which is the primary
>>> clock, and avoids that failure.
>>>
>>> Viresh also reviewed this change earlier and considered the risk
>>> relatively low [1] (PS: If my understanding is correct).

OK, makes sense. Just FYI, floor() and exact() still WARN on multi-clock
tables, while ceil() now works. Not sure if they should be converted
too.

>>>
>>> As mentioned in the cover-letter, I was not particularly keen on
>>> modifying this part of the OPP core either. However, without this
>>> change, cpufreq cannot register the Energy Model for multi-clock OPP
>>> tables. I therefore decided to make this targeted change rather than let
>>> the issue spread into more places in the OPP core.
>>>
>>> [1] https://lore.kernel.org/all/awgLGFpH73_fcnbC@vireshk-B250M-D3H/
>>>
>>>>
>>>> Documentation/process/submitting-patches.rst asks that "the kernel
>>>> builds and runs properly after each patch in the series".
>>>
>>> Thanks for the reminder.
>>>
>>>>
>>>>
>>>>>   }
>>>>>   EXPORT_SYMBOL_GPL(dev_pm_opp_find_freq_ceil);
>>>>>
>>>>> @@ -1242,7 +1251,10 @@ static void _find_current_opp(struct device
>>>>> *dev, struct opp_table *opp_table)
>>>>>       struct dev_pm_opp *opp = ERR_PTR(-ENODEV);
>>>>>       unsigned long freq;
>>>>>
>>>>> -     if (!IS_ERR(opp_table->clk)) {
>>>>> +     if (opp_table->clk_count > 1) {
>>>>> +             freq = clk_get_rate(opp_table->clks[0]);
>>>>> +             opp = _find_freq_ceil_indexed(opp_table, &freq, 0);
>>>>> +     } else if (!IS_ERR(opp_table->clk)) {
>>>>>               freq = clk_get_rate(opp_table->clk);
>>>>>               opp = _find_freq_ceil(opp_table, &freq);
>>>>>       }

Without the _find_current_opp() change, the initial OPP of a
multi-clock table is always taken as the lowest one, so the first
switch down is treated as scaling up and the voltage is lowered
before the clocks. The device then briefly runs at a high frequency
with a low voltage, which may cause random crashes or data
corruption.

Maybe it should be a separate patch.

>>>>> diff --git a/drivers/opp/opp.h b/drivers/opp/opp.h
>>>>> index 9eba63e01a9e..59f6df40e2de 100644
>>>>> --- a/drivers/opp/opp.h
>>>>> +++ b/drivers/opp/opp.h
>>>>> @@ -182,7 +182,8 @@ enum opp_table_access {
>>>>>    * @supported_hw_count: Number of elements in supported_hw array.
>>>>>    * @prop_name: A name to postfix to many DT properties, while
>>>>> parsing them.
>>>>>    * @config_clks: Platform specific config_clks() callback.
>>>>> - * @clks: Device's clock handles, for multiple clocks.
>>>>> + * @clks: Device's clock handles, for multiple clocks. The first
>>>>> clock is
>>>>> + *        used as the primary clock for frequency-based OPP lookup

Nit: maybe explain "primary clock" as "the first clock (index 0)",
since it isn't defined in the OPP core. Also a missing period here.


>>>>>    * @clk: Device's clock handle, for single clock.
>>>>>    * @clk_count: Number of clocks.
>>>>>    * @config_regulators: Platform specific config_regulators() 
>>>>> callback.
>>>>>
>>>>
>>>>
>>>> -- 
>>>> Thx and BRs,
>>>> Zhongqiu Han
>>>
>>
>>
>> -- 
>> Thx and BRs,
>> Zhongqiu Han
> 


-- 
Thx and BRs,
Zhongqiu Han
