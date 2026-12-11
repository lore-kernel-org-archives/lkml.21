Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978922;
	b=EwjCWojGE84IX0E2cTf041MoMH9B8dL9ryibDzSsrXjxR91XFnYBU8KoftLbVyS6FEFp
	 05uT9gMAKnU4X7sUtRE6N0U/MUHSWqXUTJjVko24kS3Bd6XpY8m/rHCVrPn3R5pNrXVio
	 sKG9nAelNd91/xwJhL7BHwa13GQ+TbmMdBnvm/i6SODbQ+Mmxc2pc0mquHX60jHIyZEpz
	 H7rSQPAZpbUJtXMOeCWYf4uwG64kPbcsqFfvWqSpIx8fREnvc8DkenN30uW90pfdgj/Os
	 CAgaVs3vW/Ne9QAZwmqIDK/ldrPXS9xlejx+Mzr6yZUqXek4XDo3wUh+qcPofel0bPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978922;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+mh9znwoy5nouhQMbXoK8OlCpeo2WJOvGDsJ573WdLU=;
	b=a1aWwAUhtOtiJyzZHxKKup20TTFbsDDcgJcz4h48fh2+GiYjgMqBaLLBK/VZ7ntCpGvX
	 ZPC7r0FxN6+Tw9dfWIcO+/emNc1UN4DUhZ92D+O31ylNHM5Nrlkf+dkUBt/Oba61VXR+X
	 74JbJ48tRP/R6qnZjSlNQjNv2gYH+CqpsjA0YGhiOnGrNFX7ChX4r+EVe1H7LbJqjWOQe
	 MyLt/eSXViMczYyBKNp7LCXprvPe7bkbN2+24oAQLvIHRh1jLcI/2qnIwZ+OQaENE4bfB
	 C7HeXPA2iGjZ0ba+iWn0F+sfSkPIajG8s8DrsKrSJyLuUfnSmSUiRKzqa78kH5vOTaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sab1QSZU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bP0JxW9x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364F2606A687
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 364F2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sab1QSZU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bP0JxW9x
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JKwv3924094
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+mh9znwoy5nouhQMbXoK8OlCpeo2WJOvGDsJ573WdLU=; b=Sab1QSZU1iHj78w/
	i6dIig+Bdam74jTFC+7+/Y0pB2kOdMk3WQqaQcuPbNohCSeN4g/GqhIVRtWByaDt
	tespgvbajcpDWZ26WkeRDGjDAE1D7H1R05gXkftcKYH6pJl8SZUcc2rBDwyEhfqu
	MJ06KFly1gDQ1zClgMiVnDRePwTauM5Z6B1+CDTardM7KMEd26FVIL1ExGjf616K
	kZJYzeJgmK2/6NoVgQze20iq+KAl+BrUmjFFMd5MXH5o9+zyk24/IpVa8NUadjXk
	VGWiX25Qd+InVvWfCnzgwzO/0o/pZ9ULt+bHqzFAxBkEgq7kvBBBGSr1QN/ookId
	oDDWfw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90h6b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:48:38 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so888577a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796978918; x=1797583718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mh9znwoy5nouhQMbXoK8OlCpeo2WJOvGDsJ573WdLU=;
        b=bP0JxW9xESmq7hOgA4sZ+qdctxuAl5f49jc3yZV+ddaaH71aaKDxTKMPOsmHj4cAnJ
         HcL1qKXJR0yrYhlS95x2zuatkXGwXYsfcC6V4Tbo5XEEGpLQIbHmXtFg9LpeVtZEbEIB
         PYkmZRs0vlzwXLDB6c/SJGnR14YwfrVqz+oQ0FEq9osdogpYuoOI3qf2Wrp1jFKVQPGh
         frtpmU/lpz7re7SgaYZCN2BreyGl29ka8rB7NoEssD/OB2l+g42NR5SYxbYZmG2uzrCF
         xR/uQPqcYAIUs/F8324KPUFt3coecu3mOMCWvp/ycIHwBcPf/ooIXfH1NAzgSjQRqJ2r
         GkSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978918; x=1797583718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mh9znwoy5nouhQMbXoK8OlCpeo2WJOvGDsJ573WdLU=;
        b=WpKprSUyQmBPdzOXx/R7lRrzAVCao5HNbX6X7LAbeT6qgGjXa41UnzD8Z7jwRimZbl
         pPzgoWqayyCQNdbgG9CFMx/KiSAUVBKJ5hVn87X/yZcSo9oRHmm3wiKZ3tVKsDxSt64s
         Oh4hy/kqP/Sg+EoQlu+Ih6OUY5c9QqGfztIpqrdmtQC8b8mNxN4vbR4oxtLX45yBXMLV
         eFMlMORxCiij+JO3sWxQgw4rsQpclz1ACJR9YTx2MC98HacHURdG9KR8FsodKNjEEkfP
         dyZ8JUmdSmZCWByh05zyEiVlEY2KoFhQEjkyKHmXVyiB6YbxzKitw1QkUnDfjw9C/g6j
         6RDw==
X-Forwarded-Encrypted: i=1; AL+hErFAAZyFE1nCNIwYYtIXHg/vxS2KcNKrpmi0FkaTTv/Pi9MeP7TqkST0ObfAbgA+qfD0h4ByOA8u7csswqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjMQtXQc3loY6C1ZVoef6QIskHws5K7PyLbLfM8gXOHxmf1nQP
	83SxkHm3jLUMYxhqnADDXhx1myC6nRlqLwdP2i4YXFC6QYKo0G3keuv437EA1XtXGYvtb5E73dJ
	xlQaSO1CJx6dBzKCOZOcy9Y2B108wAbcdJqXfCsZQYV+1bBKHHOKFUhDqrt7+sNYrqho=
X-Gm-Gg: AZFdTZd0KS7TRlHJKN+DLySu4sBKn0Ct9fn4lTnLpVUrtO/P+iExiw8Y9QL/HBg6mCi
	QWEw8XxV+SzaxBVMVVZbxjX8XAeYuy2kgFtWtemyszR9ly69+QeAC9l3ihCpD6BvMCqJwXuAINw
	IFd3xUqRrq/4Nb5/K+NsvHmdZCkj1pmjUj01zoj9VacxFsUabf9OkPr7mYHYBauZnj86akVvy9r
	drfaFkQnMoBs+mekalCYEbyrs8RbNfsq9CqXf5pwYFVWJs+ZqZDKRpPm63qsixc/hry3BrBSXSu
	T5ffi9H4SbasYDebnlMEmv6a16WEypJPzuZFIYfxQtSNotXxYwdTLZ+p6gnmHxY3LqqG1Y4c6Nn
	M8GEg8Qfk+iAHIdehxgB5VGAugq/30PvuUlgDuyXsCFDPkCWCiMdD0pcdmQjeFoJRMKQ4OjqUIQ
	lJ4C1MiY2Vm2JAvNURlYpk6yzA+YIByfgFIMP2ZwScBw5BHg==
X-Received: by 2002:a17:90b:4ac9:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b8ba6d6819mr1603306a91.20.1796978917328;
        Fri, 11 Dec 2026 00:48:37 -0800 (PST)
X-Received: by 2002:a17:90b:4ac9:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b8ba6d6819mr1603279a91.20.1796978916666;
        Fri, 11 Dec 2026 00:48:36 -0800 (PST)
Received: from [10.133.33.127] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm2548960a91.6.2026.12.11.00.48.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:48:36 -0800 (PST)
Message-ID: <dabaa604-5375-43a5-add4-3f66c2d5b6ee@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:48:32 +0800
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
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <f6b8951e-3629-4a5a-9141-91b2a7a67c3c@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX+obsVb2cgNij
 y5mUUg539xpYp7nlqNlGFD/Gq7AKz0aK4gVbYUG9PxDn9jTKdKbI/RwbmzBjK1RF5GMcO1xwfKI
 9kDtRVKcR87ywZHTbIVWIrUHiRmAiDc=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bb8e7 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=_EeEMxcBAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BY5PBP3jAAAA:8
 a=DBpr7RdhVSPIk0-ClAIA:9 a=PRpDppDLrCsA:10 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-GUID: jLNO43Jj0glPklNYaWOnPTdoBTBk-WW_
X-Proofpoint-ORIG-GUID: jLNO43Jj0glPklNYaWOnPTdoBTBk-WW_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX8SQJ59Sv7gEe
 aetAB1FG61vRPN7mWmeUNMz7kX6FJ1JXb//P/QL+/eVWL7vimtvxfrqlr1r5rQGq7KjiqG6U755
 Y0e4fvh1vJuPNGRiYPXuppyP96aYRe0QUzAahqw9WEnenIB9XlXOA1dtCZtRzikXrFBKOPKaGcg
 crwIfeaqfBalRUXtx/fuwqkBhAtqxgl/DfD+O07bVCMdp4ToGKNaKoTfVLFEXpZ6L3X2I+eysOK
 zKAwIIMXuoWDqejt+1tWhWf3tOsba/4TtKPsA1tyo5V05oz3ML87+cQOnqf8mtyjLV0QrAPrBjp
 LRKdtD7tXaKcOshvj/AjoslyF4zNH9Fw4iX/xy04LCOLBdVMyCMMCm8jGr7LWWpfmTRu0buOuy1
 Vcxxl8KZ6br9imSjaKMEtEVMMosGGmpy7MUpQdS073298AJcVTtUdj3pzSspmPq+P6i8GQQaKpT
 ercWKmj5iRsDrWMeDxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110034

On 12/11/2026 4:27 PM, Chuan Liu wrote:
> Hi Zhongqiu,
> 
> On 12/11/2026 3:34 PM, Zhongqiu Han wrote:
>> [你通常不会收到来自 zhongqiu.han@oss.qualcomm.com 的电子邮件。请访问 
>> https://aka.ms/LearnAboutSenderIdentification，以了解这一点为什么很重要]
>>
>> [ EXTERNAL EMAIL ]
>>
>> Hi Chuan,
>>
>> On 12/10/2026 11:00 PM, Chuan Liu via B4 Relay wrote:
>>> From: Chuan Liu <chuan.liu@amlogic.com>
>>>
>>> The OPP core supports configuring multiple clocks through the
>>> config_clks callback. However, frequency-based OPP lookup and
>>> initial current OPP detection still assume a single clock in
>>> some paths.
>>>
>>> For multi-clock OPP tables, use the first clock as the primary
>>> clock for frequency-based OPP lookup. Keep the single-clock-specific
>>> helpers unchanged, and use indexed lookup for initial current OPP
>>> detection.
>>>
>>> Also allow dev_pm_opp_find_freq_ceil() to use clock index 0.
>>> This is needed by users such as CPUFreq table initialization
>>> and Energy Model registration, which use this API without an
>>> explicit clock index.
>>>
>>> The primary clock is used only to identify the target OPP.
>>> The OPP configuration callback remains responsible for applying
>>> all clocks associated with the selected OPP.
>>>
>>> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
>>> ---
>>>   drivers/opp/core.c | 18 +++++++++++++++---
>>>   drivers/opp/opp.h  |  3 ++-
>>>   2 files changed, 17 insertions(+), 4 deletions(-)
>>>
>>> diff --git a/drivers/opp/core.c b/drivers/opp/core.c
>>> index 4ccce7b6afcb..69a872522da4 100644
>>> --- a/drivers/opp/core.c
>>> +++ b/drivers/opp/core.c
>>> @@ -769,13 +769,22 @@ static noinline struct dev_pm_opp 
>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>                                       assert_single_clk);
>>>   }
>>>
>>> +static noinline struct dev_pm_opp *
>>> +_find_freq_ceil_indexed(struct opp_table *opp_table, unsigned long 
>>> *freq,
>>> +                     u32 index)
>>> +{
>>> +     return _opp_table_find_key_ceil(opp_table, freq, index, true, 
>>> _read_freq,
>>> +                                     assert_clk_index);
>>> +}
>>> +
>>>   /**
>>>    * dev_pm_opp_find_freq_ceil() - Search for an rounded ceil freq
>>>    * @dev:    device for which we do this operation
>>>    * @freq:   Start frequency
>>>    *
>>>    * Search for the matching ceil *available* OPP from a starting freq
>>> - * for a device.
>>> + * for a device. For multi-clock OPP tables, the primary clock is used
>>> + * for frequency-based lookup.
>>>    *
>>>    * Return: matching *opp and refreshes *freq accordingly, else returns
>>>    * ERR_PTR in case of error and should be handled using IS_ERR. 
>>> Error return
>>> @@ -790,7 +799,7 @@ static noinline struct dev_pm_opp 
>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>   struct dev_pm_opp *dev_pm_opp_find_freq_ceil(struct device *dev,
>>>                                            unsigned long *freq)
>>>   {
>>> -     return _find_key_ceil(dev, freq, 0, true, _read_freq, 
>>> assert_single_clk);
>>> +     return _find_key_ceil(dev, freq, 0, true, _read_freq, 
>>> assert_clk_index);
>>
>> With only this patch applied, a platform that sets up a multi-clock CPU
>> table via dev_pm_opp_set_config() now gets past cpufreq-dt probe, but
>> set_target() still calls dev_pm_opp_set_rate(), which passes ERR_PTR(
>> ENODEV) to clk_round_rate() and then oops, until patch 3/3 switches
>> set_target() to dev_pm_opp_set_opp() for such tables.
> 
> Are you suggesting that replacing assert_single_clk() with 
> assert_clk_index() could trigger the oops related to clk_round_rate()?

Yes, but only if this patch is applied first, alone. Probe would
succeed, but the existing set_target() -> dev_pm_opp_set_rate() path
would then oops until patch 3/3 is applied, right?

> 
> I don't think these two are related. In fact, the oops you mentioned is 
> one of the issues I am trying to address with this series. When cpufreq- 
> dt is extended to support multi-clock OPP tables, registering the Energy 
> Model can hit the existing single-clock restriction in this lookup path. 
> This change allows the lookup to use clock index 0, which is the primary 
> clock, and avoids that failure.
> 
> Viresh also reviewed this change earlier and considered the risk 
> relatively low [1] (PS: If my understanding is correct).
> 
> As mentioned in the cover-letter, I was not particularly keen on 
> modifying this part of the OPP core either. However, without this 
> change, cpufreq cannot register the Energy Model for multi-clock OPP 
> tables. I therefore decided to make this targeted change rather than let 
> the issue spread into more places in the OPP core.
> 
> [1] https://lore.kernel.org/all/awgLGFpH73_fcnbC@vireshk-B250M-D3H/
> 
>>
>> Documentation/process/submitting-patches.rst asks that "the kernel
>> builds and runs properly after each patch in the series".
> 
> Thanks for the reminder.
> 
>>
>>
>>>   }
>>>   EXPORT_SYMBOL_GPL(dev_pm_opp_find_freq_ceil);
>>>
>>> @@ -1242,7 +1251,10 @@ static void _find_current_opp(struct device 
>>> *dev, struct opp_table *opp_table)
>>>       struct dev_pm_opp *opp = ERR_PTR(-ENODEV);
>>>       unsigned long freq;
>>>
>>> -     if (!IS_ERR(opp_table->clk)) {
>>> +     if (opp_table->clk_count > 1) {
>>> +             freq = clk_get_rate(opp_table->clks[0]);
>>> +             opp = _find_freq_ceil_indexed(opp_table, &freq, 0);
>>> +     } else if (!IS_ERR(opp_table->clk)) {
>>>               freq = clk_get_rate(opp_table->clk);
>>>               opp = _find_freq_ceil(opp_table, &freq);
>>>       }
>>> diff --git a/drivers/opp/opp.h b/drivers/opp/opp.h
>>> index 9eba63e01a9e..59f6df40e2de 100644
>>> --- a/drivers/opp/opp.h
>>> +++ b/drivers/opp/opp.h
>>> @@ -182,7 +182,8 @@ enum opp_table_access {
>>>    * @supported_hw_count: Number of elements in supported_hw array.
>>>    * @prop_name: A name to postfix to many DT properties, while 
>>> parsing them.
>>>    * @config_clks: Platform specific config_clks() callback.
>>> - * @clks: Device's clock handles, for multiple clocks.
>>> + * @clks: Device's clock handles, for multiple clocks. The first 
>>> clock is
>>> + *        used as the primary clock for frequency-based OPP lookup
>>>    * @clk: Device's clock handle, for single clock.
>>>    * @clk_count: Number of clocks.
>>>    * @config_regulators: Platform specific config_regulators() callback.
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
