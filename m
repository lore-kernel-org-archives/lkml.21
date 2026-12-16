Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416279;
	b=jFTz1RYvYco9nQGfPQYa1d7zPRlFhoABqfspKGFmEFH5H1j/ZokgYjJx9iFyKCFQbadY
	 gOq9IdFK/IptpUW2LYIWogTLjiRLf5agO4YfWwC6x4iXEXsvQMSiHKNfqiylcDkeTqAuR
	 5kWciFo2T/6r93elzAsPxQXR03RFrfWJ8a4DGo8AWh0VKoeo/ceEx4zsOOdqID4xV84RW
	 3wyzKjjE1sF1ZFY3yHbH42pD7QcJCDLaJGpqgervMhsQ+lhXGQYLAIZqZkxlhuvFEtHeD
	 3B7KEtcH4oUs+eLLU8oLZEn8sk++sA6zZFZlopgEQYDxe0JHpvGFaaRfAIDhBvM0nDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=;
	b=NUqyxxqB/Brt5jR1eYaRvELmz6f0Irz6xn3UhktuXBUPRgHFa1h4OIGD0Gr8hUI3KAgU
	 q9CssSBMTGiv5J5au8oVIaORDu0js9PaNKnR3De+atqtb3OjK5jRdv3S839mpn2t2gWFl
	 0Pp0asGt3asephnOyS/PdfH2QjhOsvv0OaJg3u6pZbxytbNib5/BfO5gHan3rbS93NrOZ
	 rvNjdLnPGnFVe19Oly8/qNzLfL20VrA8XY988hoZ9Rcr0DY6rtVyLqM1BGtHVSLUb2NVf
	 DxtljWK0Irpupja+kFgCxv1TblwZg3qmNHimdyM3i/u1aH/E8+guQ1FUxLOE0vf9sRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oj0it3Uj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IEdtpCcf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3E6606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD3E6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oj0it3Uj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IEdtpCcf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BJAG3828071
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:17:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=; b=Oj0it3UjtDseOvb2
	LgISy9JssqjTOtPwOM1tXztm0/rVJ4VHqj56j3G12xUEE1CEhcbEsUUcRf73jD8/
	/UIHWJ98kp8zn3uelUdutxkdCk7zE8+8qlGNoeIU0jzZnjqOrT7VNZ7/6C1LQTHQ
	ULadI6a2QenwsZVVo/hNcymWAwyZjlWDH8B55GB15E9Fo0kX0H6Ys7QCQ5MerLvY
	KkB2c/rHN9y26fOlLMGfd9IWY8lUHOkrXCi7MyJytT9jmz76NjAjzwsReNVB1C/N
	KTxz5qSZ3Z6+sQErX7KsdmVvNym3qr7Y8u5QMPEGxE4/vu5CKr41NjybJb5x80c9
	VkC61w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f3cj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:17:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1400362a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416277; x=1798021077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=;
        b=IEdtpCcf7vqjLW9gjFei35+i5o3JGYZATAHss9OA6mN3yXs3+2JKf+J+0hVNDjrb5E
         7tJCKoZsQlVgO6yJD+1MplAa/obN8yRP5RyTyts6wZo3clK1QOVs+l+WBdvgf524mXr7
         UWKHYN3s+v0ZfzOaArb0E3mHMsiuLvljl++H2/GPXdbhVJDOlNcBT3ls/h6uqFfsmHE4
         g7mTo/BHT6UXt2G0HFS/8p5DR6AqUE7GXLM+tl6qQdXxcRId9IBEh5qlIZLfekxER7RS
         0b81jDRmjAmReQT063uaUsJ+p5PstOcZK3qfg8hiOLeJZVdlTxr0RF9D0c/Q0XYJqIsZ
         1dLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416277; x=1798021077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=;
        b=uDP3AvNQDvttyCbvXhzn0WyxzOhO2IFsX4O4PNRfv1AL2kEocl+wA3UU9y8rSe/IM5
         7+kV15JGpK+icTQSWFLs9Bb+PrWaClBOORFYXvSOx17wRMvsSQOnVx+FxONSGPbi5vTd
         3CtFEepcx30IhvKhvft/JMNSjFjS/EGMDdxu9yPufIW9G0k4qdPhJLnMQMvbfVHhvCno
         gLnHfLZOWQYgPqoDNEegbAMtYfMLj7cUdu7V2q/Zjohi6JvvmgGFL2Pdk2zwFXNs9BsE
         JrEzbcF46L6mN0NzDCqWySlx7zU2IE58mkxc4x70AXnJnAk5JW9bVeOf3lYuVX7PqZLy
         e3iw==
X-Forwarded-Encrypted: i=1; AL+hErFOLT9tbOXk3FDBUN9Y2c0/DrP6EbO8jC1kG8w8825X2Wf1ZuP1iZfTRgKDk9DPKIu85MX6M3tozZGWLos=@vger.kernel.org
X-Gm-Message-State: AB4q+uETFU0DLMgDI52BJ0wd1V8+ZQwBOh6o4YHmbPONaWqj2D7Eej/a
	ko9uovTx1sDtodATDSutFviBGYdIPWkRgNXVvYd1jJQAeUS9K5/wu6nG29SwANjVLX+2rXpDaQr
	zKOevOCz7ZuarzsoNgZtsEV70ppqE6JEPszt7vR0MYTXGez6UwRYZSD8wS01IKxq/ECI=
X-Gm-Gg: AZFdTZfPMbYmoT1As4r+DYWXRIZhYDuLgXxzlBuWowKIkyanKLd6Mkwbac68jRb7iEU
	5s+M10Vgh42VafKqe2Ju15pFYpOOKwBOKYu/CA59LEBJMNIJNTYoyQbYaL3ylxpuGA0Zd3iay0I
	P+egUJ1fwSA0oLgc0YsVzfPi/Pnyvs8kJHnqAA9++9/eTWJA3qA9rtxJVHlTDVYryMJAtbrLLP0
	e4UUjWt4BK5KXFdh6msabjWaO17auWBPBxB3Z01SCo0OUz+6DYg68f8TExhNw25CumyWCfWLaY6
	+n1jY2M9qje0Z0EhvkatHx8gjOqTzx9QvdL5xjBFWgL/q1Q6tyEPaN7CIPetHeoEk8l+nj76wQD
	vpeuE2ZZljGdsBLsOaqmMOPO5hXzq1e346wymBpK3JrngpaImfYARo5WBLSpS/kL9Be99jM789z
	C+jC7bbBMofWR/Hf3/z5FhYihWXFdY5RqvionrpMSHWHc161E=
X-Received: by 2002:a17:90b:41:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b94c958b3cmr1289649a91.21.1797416277101;
        Wed, 16 Dec 2026 02:17:57 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b94c958b3cmr1289609a91.21.1797416276563;
        Wed, 16 Dec 2026 02:17:56 -0800 (PST)
Received: from [10.133.33.100] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b180dsm4705060b3a.43.2026.12.16.02.17.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:17:56 -0800 (PST)
Message-ID: <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:17:41 +0800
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
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
        Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, "ping.li" <leeonion.muyu@gmail.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini
 <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
 <f0b78559-bb1a-4b4b-bf81-c7c92b4628f7@oss.qualcomm.com>
 <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: -S6j9VlbzBHgrmsNiYqUfAiisBMwdL3L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX9/uVeY5SP0Sb
 46Wj+kHCk6thd4MkGfFK1DulZEFOn5vRnU+7CzdhfE/+SwAtYGsXiWRORjJ3xdGXO2slT8l9Y9/
 OIDJ+HalgDMTezRTBQZ18xFX/ys+BPAUpNl/bn/Y4w7f02Hx+hwW2YTeJ6cf3yfRxlu6BNWpTVT
 y9nmKt0wxa9uvMZoAgwr3Q8osJwKEfi0qnSOeYf91MZM8K5XLX9Kg2AlokkjY7YZNAR3XLQZ7Zu
 8BUR4033SNNhlo8B1DrRg9wqDEnFDAiJugQ5eOD3Bs8FkOShMRxbHUYyNIsTJj/bOx1eK1Z65ba
 IX/W1PwYXrsGOUk+aimyWUeItJuasq8tWHAUShV6W0/XkYUrAn1VKNLLmMKG6YOXUNXpjV54h+s
 PUTyxznHdMywGS9DAgO+Vi033pgLjfjQwm6tez2lCmO9tpeurLc39gxJ8p1NrnaV8bQedmrvILK
 xIYSiXjySC8WiA0sBIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX4IG/JGEyYZ97
 1vYgZnYimmPxmqShWybZCAOjPx12UIMuW/0acSY+Z6d30MIhjwWaZh5jwnI2jYOH7y6HSRLvYD3
 BkBjFpoPqVlWz8dD2OTAkQMQTpmcvLs=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b226555 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8
 a=EUspDBNiAAAA:8 a=401-p9c1-R1HHdFDVHwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: -S6j9VlbzBHgrmsNiYqUfAiisBMwdL3L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040



On 12/16/2026 5:52 PM, Ben Horgan wrote:
> Hi Yin,
> 
> On 16/12/2026 01:45, Yin Li wrote:
>>
>>
>> On 12/15/2026 6:57 PM, Ben Horgan wrote:
>>> Hi Yin,
>>>
>>> On 14/12/2026 14:55, Yin Li wrote:
>>>> From: Shanker Donthineni <sdonthineni@nvidia.com>
>>>>
>>>> The MPAM DT path only handles cache MSCs. Memory-controller MSCs
>>>> cannot be probed yet.
>>>>
>>>> Add support to discover memory-controller MSCs from the device tree:
>>>> derive the component id from the NUMA node and create a 'memory' class
>>>> RIS, and treat a memory parent as accessible from all CPUs.
>>>>
>>>> Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
>>>> [ morse: split out of a bigger patch, added affinity piece ]
>>>> Signed-off-by: James Morse <james.morse@arm.com>
>>>> [ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
>>>>     for component_id and compare against ~0U; drop the arm,mpam-memory
>>>>     handling (a phandle to an external memory node), unsupported by
>>>>     arm,mpam-msc.yaml ]
>>>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>>>> Tested-by: Ping Li <leeonion.muyu@gmail.com>
>>>> ---
>>>>    drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
>>>>    1 file changed, 29 insertions(+), 15 deletions(-)
>>>>
>>>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>>>> index bc8d45a3a392..51cb7e691e1a 100644
>>>> --- a/drivers/resctrl/mpam_devices.c
>>>> +++ b/drivers/resctrl/mpam_devices.c
>>>> @@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>>>                      u8 ris_idx)
>>>>    {
>>>>        int err = 0;
>>>> -    u32 level = 0;
>>>> -    u32 cache_id;
>>>> +    u32 class_id = 0;
>>>> +    u32 component_id = 0;
>>>>        struct device *dev = &msc->pdev->dev;
>>>> +    enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>>>        struct device_node *cache __free(device_node) = NULL;
>>>>        struct device_node *parent __free(device_node) = of_get_parent(np);
>>>>          if (of_device_is_compatible(parent, "cache")) {
>>>>            cache = of_node_get(parent);
>>>> +        type = MPAM_CLASS_CACHE;
>>>> +    } else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>>>> +        type = MPAM_CLASS_MEMORY;
>>>>        } else {
>>>> -        /* For now, only caches are supported */
>>>> -        cache = NULL;
>>>> -        return err;
>>>> -    }
>>>> -
>>>> -    err = of_property_read_u32(cache, "cache-level", &level);
>>>> -    if (err) {
>>>> -        dev_err_once(dev, "Failed to read cache-level\n");
>>>> +        /*
>>>> +         * For now, only caches and memory controllers are
>>>> +         * supported.
>>>> +         */
>>>>            return err;
>>>>        }
>>>>    -    cache_id = cache_of_calculate_id(cache);
>>>> -    if (cache_id == ~0U) {
>>>> -        dev_err_once(dev, "Failed to calculate cache-id\n");
>>>> -        return -ENOENT;
>>>> +    /* Determine the class and component ids, based on type. */
>>>> +    if (type == MPAM_CLASS_CACHE) {
>>>> +        err = of_property_read_u32(cache, "cache-level", &class_id);
>>>> +        if (err) {
>>>> +            dev_err_once(dev, "Failed to read cache-level\n");
>>>> +            return err;
>>>> +        }
>>>> +        component_id = cache_of_calculate_id(cache);
>>>> +        if (component_id == ~0U) {
>>>> +            dev_err_once(dev, "Failed to calculate cache-id\n");
>>>> +            return -ENOENT;
>>>> +        }
>>>> +    } else if (type == MPAM_CLASS_MEMORY) {
>>>> +        err = of_node_to_nid(np);
>>>> +        component_id = (err == NUMA_NO_NODE) ? 0 : err;
>>>> +        class_id = MPAM_CLASS_ID_DEFAULT;
>>>>        }
>>>>    -    return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>>>> +    return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>>>    }
>>>>      static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
>>>> @@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>>>        } else {
>>>>            if (of_device_is_compatible(parent, "cache"))
>>>>                get_cpumask_from_cache(parent, &msc->accessibility);
>>>> +        else if (of_device_is_compatible(parent, "memory"))
>>>> +            cpumask_copy(&msc->accessibility, cpu_possible_mask);
>>>
>>> How does this work? I thought you were allowing the memory MSC to be at root level.
>>>
>>
>> Hi Ben,
>>
>> Yes, this series supports memory-controller MSCs only as direct children of the DT root, as shown in the binding
>> example. The existing root-level path in update_msc_accessibility() handles them, so they never reach this branch.
> 
> What's the benefit of having a special case for MSC at memory controller under root rather than having them always under
> memory? Do you have a DT system with an MSC at the memory controller. I think we need a dts to justify this addition to
> the binding.
> 

Hi Ben, Ping

Ping posted the DTS excerpt below in the v4 discussion. On his SoC,
the MSC sits on the DDR egress path and has its own MMIO window. It
isn't a sub-block of the memory controller, so the DTS places it
directly under the root rather than under a /memory node:

	ddr_msc: msc@2238000 {
		compatible = "<vendor>,<soc>-ddr-qos",
			     "arm,mpam-memory-controller-msc",
			     "arm,mpam-msc";
		reg = <0x0 0x02238000 0x0 0x1000>;
		arm,not-ready-us = <10>;
	};

https://lore.kernel.org/all/20261105055347.947416-1-leeonion.muyu@gmail.com/

Ping tested on this hardware and confirmed that the MSC probes from
DT and that bandwidth allocation and mbm_total_bytes monitoring work
through resctrl.
https://lore.kernel.org/all/20261111130457.4143667-1-leeonion.muyu@gmail.com/

If you'd like a board DTS patch as well, I'll check with Ping whether
he can post one.

Thanks,
Yin


> Thanks,
> 
> Ben
> 
>>
>> I missed the "memory" parent check. I'll drop it in v7.
>>
>> Thanks,
>> Yin
>>
>>> Thanks,
>>>
>>> Ben
>>>
>>>>            else
>>>>                dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>>>        }
>>>>
>>>
>>
> 

-- 
Thx and BRs,
Yin

