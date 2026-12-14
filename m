Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242307;
	b=LshlRu0RqPnii9Jhia//B7XSzCJPxy7loo0KCkqBol5t9iUnqMKkYzrWZKJTHY90L/Z0
	 tRApn+YQTpf6LEcq/rPUY7F0kVBRYUMITwYPv2QSBcbH+RB6Y3t5IsMPGBvoV7/E9y7KK
	 gSufq1KejYsf85TDbSz7pSVrtm8w3hxPTwFa28AQYFIEbm8X+Nxyfj5NW86zveEAuej8d
	 WzCMGSXyibilasAEDVGFrpwBgS8Lj+4wQt1EUOGCuKrS8A/rTgEtQ4ucT5uJQKnnhibDO
	 wwop4f8g3w/XuGO0SOzF8deGNPt3q2yGE9ufJyuUu5HYy95mSCAopEj4QHYVKylUZSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=;
	b=0DY7nyDFmJy0KC/XNhUhBZ2IfhAUjL46Lms3+DO9z3xKUe4O1OmRhBO+wlBo6stf7YbY
	 1tja0MiTyK8VmnQW2ltqUA64Fstl8Hbw52tat71rJE1cYnbYADMg5RbOHQ8hLojhlijCZ
	 VnfxA6D5uK6QzDTSyaL1FolQ2TnjGQmVXgVqcHqqVVxOwNL0dlEbvwRQR76PHmjOxQpfF
	 jBebfB9ED6WMgGRoYZFFESxiR9Wm4KWlHn/LmlH1xL2ut3M3YC/nJfDAaFAyPJ9tldOxz
	 Y7SEFBzDX4evPvVwFGQFdbZbU3AGzNr1yxm2PuHYdQTGnF8BRFPQQqFY7hsI3BS5TdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VmC+RugT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6Db4+u0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A551A606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A551A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VmC+RugT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6Db4+u0
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9FTdT1688649
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:58:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=; b=VmC+RugTMFzNUt9R
	oROWSz4HvG3Rf4ikMVTpB8SsRGEPvPvc9ixIN4CiA2KaSWjgAg89By/T9kswIUHD
	AEjAyZbX0LmKNONEAOZHUF7kcdP7TmDTPEyffcjoT0VpmD59iZh4CugO0vxQnKFX
	3kJY/V4wNQhTHagQ7SrVTDY7xviiWJcoQbOhKpkAh0gnYUr95A/mV/zmdDjuGhmd
	UjVYxlIj6kLxiiSaU3SCazdKcpoifgsj4X/WQTwkwyBvGC/JZMODrBGHWbcFg5+7
	QeS3a2S6tLaSsu2TkIObVYZJlVFJ/SMcsddwwyTFgyUq+gpg8uFD5/A4WnIjyDUR
	LsYgLg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu85t7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:58:25 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1964480b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242304; x=1797847104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=;
        b=e6Db4+u0C3wkkM1agXL7FYyO1T68FWlNIJZw42Rm3rLTddLDKAEhBj1xPZY4oIhg6f
         Y5nm2C6N/0+t0Lw42fy1maRmEfzatfHEnpzoMWryP8G0D+eVQ9JyotoMhg28z8pSLm1r
         7AvjDrVWxythmYrRxiNlAHb0fw6rO+3WzEtOPrw8gGrKxhjd9NnOOYlimpu+N9+sGrsI
         gVzcvZGELCMQqIXACVnXnVSZsaQmegU/bp2NFWJdWeE8yow+OwSm70Okfw57XF0qLW20
         mq50Xs5zt7BijJG5CECTATxnMaGpVL0lNi7l+F7wMyBn4Iq4pBTVh3gT3/aSLMCWTOrl
         qDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242304; x=1797847104;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=;
        b=WMgJMJ7LFJse8TS1+8Nq14euL+EBm2vb2ZyjD0ciw9hfhGIXNr5SWFZuGFiQotCGog
         uMkYyQH8B7yAmpYlPQoyNA7cWtycQNiRVW5JW7Wt+sGGHSWddlgi4hx9dQF5mABONwcn
         KJtnOrPh69tZ6Reu2JF/T8cQ7uTuwSe4k0oviGndCkfiGUrMQHz+gd0P5dn1JA7ZiFeO
         7boLnMdrdzkIHG6pRiAmkkW8Hc0IhZbzDY/FVOVl32JhNyJyZMD8O81ySZO1dnX0vQYw
         UfjvjnE8nhVGJdjPvZ+roHBZ14q6q1S9wLirlbzkptioy/KXm0+EY3CV7HORKSv57Vd3
         HYRg==
X-Forwarded-Encrypted: i=1; AL+hErEtcCdXzdhTZ2eJ/t/lvySr7rXUFD37BYFtZEi2x+6rfqQNMqWGYKD/6EvMZHdkbZbdrql2pELckMYG0Vs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpivHc3UK03SNyB5Aqz/Hdj+JJS0Kh/4LDBmcF7imbJde0hhiW
	iVxlOppD6s0TK2cyKnczddmmmZFr47dBC4CsRrYGLsMZpSGR9j7zCEo5O9B9d5O2oMQpKsCuJe1
	HKrT7OUs8724WD/V0QpC/h1tY0AlgzkSyKASNPz0AHAHaxI9tk4Mwdwq9LL9fPnCZEII=
X-Gm-Gg: AZFdTZdWPcStE59APIqwJT+YfDZcpU4f05S3syZFwKbSvpjK7J5Qa6lW4m9q0r7o6B3
	kWBSjnimeuunXtihOKd16XE70D+GmS9kAxCn9NDPSOWmY8JNjcsAYhBKxQv2i4sxCJvn8l6hPOG
	vprwVLLKSpJ62iHx+ZpDht/eFA3FDkLxQwh1noG9aw3zScyPKk0NcE4Ya0BULPhovFNIQYT9r09
	K3sU3cgJZ71sXbO0OKCmXJFqN7GjmtFfoFNCwfeKzOq+V6XOxISCuMOltT5R8X1O93AlAYyNJMU
	ensqNbZ7FVBJwVAGuiB2W+tuke7snggdwOqfxFYMIg2QVmjHdgxZ03dJ9DV6Rayu5i/sCC3hiHL
	s13+NbhUAAYPDqtfThbbeHDxPQ86v8JISinBSksBUwgXyzabHn35FfpQ03lIjULBTJ79im/qatD
	XjLg1mI3pNxoeBIq9h5MvOvaGTCPLssmRmUr2qafJO5lJ6RQiFouq3RqhAUq/7BfBN3RkeSqz4u
	w==
X-Received: by 2002:a17:90b:4c0f:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b8e07213efmr5578662a91.55.1797242304453;
        Mon, 14 Dec 2026 01:58:24 -0800 (PST)
X-Received: by 2002:a17:90b:4c0f:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b8e07213efmr5578649a91.55.1797242304005;
        Mon, 14 Dec 2026 01:58:24 -0800 (PST)
Received: from [10.79.117.126] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm16286862a91.5.2026.12.14.01.58.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:58:23 -0800 (PST)
Message-ID: <a8de09fc-1703-42f6-8a45-20a31ac7d470@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:28:18 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur: Fix missing SMMU stream IDs for
 ADSP
From: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
References: <20260811-adsp-smmu-fix-v1-1-a596d284c455@oss.qualcomm.com>
 <40c85916-6694-4976-95be-6ce2a2f19732@oss.qualcomm.com>
 <6ae07fc4-fa79-4c05-9958-67154e850563@oss.qualcomm.com>
 <apWp5vxhRYozKQ7Q@baldur>
 <7a73d847-ee43-4a8f-9149-2471230e3969@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7a73d847-ee43-4a8f-9149-2471230e3969@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXy19uHhyafpR7
 /jDCz5w8c6/Le6bodCmEMlMedBPZqSbcFP7nmH7XMWrq78NeRxvntk1ldv4QMhuNgOdiGJRbdlD
 uEHzzUXl0CfULGJD1oXSmcfcvL4mxX2DEZdZSZsqT7vlQ9BUyz+cndckdbfl1/+EzuJk5OcRvvw
 9fl5adrc9fWDHm2OobBqeuH7pOzIk7hWJWJdL0lG0T6vgyMZW9Q4jVZlnI8kpW40wykuQ7lLZlG
 ZC2uY/25BQbh6Unu+gdE/tECs9UEd2/K9GQV9gxYZMZLcbmhrRuAKnBKIefOIGK7hlOb6wVgjPp
 2OIdOT/LhWWrh0TSKx5aQM1Otb/InyZNf5cgh8+Qu97siVW6rA282dOvO4dwYRdhfsTXZ6MCk9p
 fd8rAzaefyvVqEgwQdDGD3yKlMyoZgoVgz4e/OndD0KzYEHrapsg11cy7v2zbEv5OBapFlAUPOH
 JyE7jNoKsQtdodl5JpQ==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fbdc1 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=gtA6OWlSOCwiRRUoedMA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: bJ2e_vXyI1iEoD_UlPRQRdyy9aTDwhYr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX1raT0cXYIInn
 Fi+asHRGR8P2S0ugiCc71z+baic7MtlX5uo9UguCLV0exWnSsq+WFP0opz51/aOqMAQR8ch/IvY
 I9KmksMJ4eyMeBlz5gIPT5Xqn+zlEL0=
X-Proofpoint-GUID: bJ2e_vXyI1iEoD_UlPRQRdyy9aTDwhYr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1011 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039



On 03-09-2026 09:47, Iranna Mundaganur wrote:
> 
> On 31-08-2026 21:55, Bjorn Andersson wrote:
>> On Fri, Aug 21, 2026 at 12:54:03PM +0530, Iranna Mundaganur wrote:
>>> On 19-08-2026 17:16, Konrad Dybcio wrote:
>>>> On 8/11/26 6:44 PM, Iranna Mundaganur wrote:
>>>>> From: Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
>>>>>
>>>>> Add the missing SIDs for the LPASS eNPU masters to the ADSP
>>>>> iommus list. These masters are exercised during audio record
>>>>> use cases where Environmental Acoustic Intelligence (EAI)
>>>>> models run on the eNPUs.
>>>> Could you share a bit more details on how we can reproduce t his?
>>> This use case is not enabled upstream yet, we validate it downstream with the
>>> AudioReach application where EAI models run on eNPU0/eNPU1 and need memory
>>> access from those masters.
>>>
>> Even more reason to provide a proper commit message, clearly describing
>> the actual problem.
> 
> We are discussing this with the team and will get this fixed in the next re-spin.
> Thanks for the review, Bjorn/Konard
> 
> Thanks,
> Iranna

Drop this patch, as the required feature is not enabled in upstream.

Thanks,
Iranna
> 
>>
>>>>> Currently all transactions from these eNPU masters will result
>>>>> in global faults; fix them by adding the additional SIDs.
>>>>>
>>>>> Fixes: cd1d174c75f7 ("arm64: dts: qcom: glymur: Add ADSP and CDSP for Glymur SoC")
>>>>> Signed-off-by: Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
>>>>> Co-developed-by: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>
>>>>> Signed-off-by: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>
>>>>> ---
>>>>>  arch/arm64/boot/dts/qcom/glymur.dtsi | 4 +++-
>>>>>  1 file changed, 3 insertions(+), 1 deletion(-)
>>>>>
>>>>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>>>>> index f04058d2e089..6b06e0acbcf0 100644
>>>>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>>>>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>>>>> @@ -4084,7 +4084,9 @@ remoteproc_adsp: remoteproc@6800000 {
>>>>>  			compatible = "qcom,glymur-adsp-pas", "qcom,sm8550-adsp-pas";
>>>>>  			reg = <0x0 0x06800000 0x0 0x10000>;
>>>>>  
>>>>> -			iommus = <&apps_smmu 0x1000 0x0>;
>>>>> +			iommus = <&apps_smmu 0x1000 0x0>,
>>>>> +				 <&apps_smmu 0x1040 0x20>,
>>>> The correct SID base is 0x1060 (although the mask makes them equivalent)
>>> Yes, will fix this up in the next re-spin.
>>>
>>>>> +				 <&apps_smmu 0x1080 0x0>;
>>>> This will bind the eNPU streams together with the ADSP firmware stream
>>>> into a single iommu domain - is that your intent?
>>> Yes, we've been told that these SIDs would need access to all the memory
>>> regions ADSP firmware stream is given access to, so we want them grouped
>>> into a single domain.
>>>
>>>
>>> Thanks,
>>> Iranna
>>>

