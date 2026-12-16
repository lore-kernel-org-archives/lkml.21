Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428608;
	b=RE/EVQF1rQ8/im4YspNwSarGAUFSmkhfvBEPgFCIuVj7jYEMcrzHSDJbjvAzadXTJ7ym
	 n1eVPOa4dL0ACFi5fdVhNkb81ONl5Hod7FhicBOxQcfEmOvWKbnNJkFq5p7mAmtOKFKnW
	 0mzR/D8yTyKD6YaXfu+pU/0/NBhkOggIBY6qarDj/820q3tGsp3l5fdQsu6/nP4kxGBR5
	 +2sYl9UeWQ49twMxQ2vKIX/zlXbeUa/I5utiEqLSdJDluEdBpOOoEOrYt4MiQcIQAU/UC
	 z/JDYidynCv2T+WRyLzQNkVd+KzZq4Bd6w6+ZRZAKgJZZ1UiJBgdhsOFqmb0xldyX4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=;
	b=nCpIsPqBQgK8PArU/Ni2y4XhJqJjFEo1L8Ik0nPPH0cGyAYu3Cb5U7A5TjjE/D7aBrPv
	 NWZWnWV3JYHsoysgzzA1ohlZmZ6q7yUgJCqiYPNKTV6wlMEHEobJm94gLBU8YQ4TR7ae4
	 Tn+5nO6XGhmwz4DKk51VoqAiLvdhEhQb8idhEFhHS/joSpBk7DqpywPBx5bj+ileMofJ7
	 sgQq1TH0eArJGfwnL91rniarrz+2HTsSsXDCVh0J0uDOIo1WnVzimJJ4X1ofzPqvW5ciS
	 48xVGihG7cmHjeprqD3FUSS1ogE0CSkK5D2mr92s7XmJMOEsRllaLDecWIdTC0eTWXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cYCqZxTX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iy1g8PPO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8485B606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8485B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cYCqZxTX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iy1g8PPO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbL06258930
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:43:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=; b=cYCqZxTXG+VngDid
	kYMCZlup5o3quFqSldsqjWEzf93kTh5RmKtrRF2K+dnQ41qFAproEcgIUFO3eGgW
	Pyi3Iygx8RdDqAY8O/FCEnr8wCGBdDWefG+xufTHdq0cO059lccQb81MiwT8Q7A5
	S1aU3T7TEm/5+msSdsUWzgMnacEmax+G69ka4+sJFCju1GL+L8TJqSwhgqD7YzXG
	1ap5WqSXD0FTiWtcXoIxQUT8vnTuwr/0tZZY4FZvwGD89he0+VjuGFfsEpCn/RM5
	IjyWWYTqbujGGlU+kK5Jfo8Qf5ifk4HCPolYvyrCaF89qChq2rymu2a+TPf+1fpJ
	StO07w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0h08v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:43:26 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9539f7f9fso97711a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428605; x=1798033405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=;
        b=Iy1g8PPO4RYPHBIYlCu39NJoTZvWogPQIq7fNpQpt/GaWYgYeTf811NE7kJtbkia8j
         cfbeWkVvil4IzzZSxadiCy8uZBPqCLjUzHB5vZ/fd6I6y1WEDcCYrfyYruv0mr2SGOJb
         1btuXtWUD0lebLnvqg8l3wrZfExUEsCr1fCZzlPGEtnUmPFzm3oia9nytXcBDLHAsdJi
         M3veAcQWsNfBlcj/fqcVmYpuw65W/cra1TKpFd2ghZh9XwJZD15jKKH11QMZnShf//F4
         gAaKpeqZNh8JVGqd2eyUFmOEAjFSplMLYazAb9wbJhxg1byGsqkdqHk1cuQDRMMM+R3N
         2lmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428605; x=1798033405;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JH8Sd2w69AF9QHBfIcIIkVz5QznVI45/teNa1l+OEtM=;
        b=giKr+9YDeOef5oBQurzbHcm5mZH0383oJroYpSPwINDBvxSTYVDOO1SkUjgW/V3s4A
         Se2PTR3TMizyiwAFG51PJadwKogZH2nfmXIX8JRM0fBrC9GTQ9fluVvyZPqYTRGM4dxF
         xSd6nXGu0RSfM124AcneocLUJFj3670pr3PixCg6+xcZBxe+RWPFByouo/lApVIQ60Hq
         EqTyoKGayEzEbQ5pbdci49mOHB3lLOyjbHdKDic80n74LUEaeDhxyV9FgGoTuFnD5YUB
         Q1ntqBzYXJ0JfKkOYS0wLxfs/wXuPFPvvtnOPb0vd4rJW1wn2BZUwzQJO3RbZ4Czy7qA
         r14A==
X-Forwarded-Encrypted: i=1; AL+hErH/C/ezhuaQ3XEoHDE0UPmvGo1s7qaoo2YpqZjBAOEL2LuFDsWpr+dQOfdmybxH/4fO7Ah02pa0jBkOHRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uExsnc2djO2kJc90tagWWsqnJFpazp0xaR/h8BhJ3vWfB+Q0gEU
	K093DMufD2I148IDyLI0Qqevyilxtxk1DGIrRcMd+/9JorItLvI+6uPZmkzkcNKGL0qebUeuYRR
	0XuQe7EDUN7fGMBZiOz3M1HfpkwE4LIzGUcZCyyGv92RemgTq6zm3we4HaFJkjrd+zvk=
X-Gm-Gg: AZFdTZcK3FkjkH2BX8tFsiboubdGCTU8zJx4N9ZpBFmBuZKQ9xoC26Mk5Bcu5c54Xj5
	0MuyTaETJluYA8Ie+NLAENcv+jpTsbaI9VNWCVTIQFLTPVBCnhjDfvP1ulJmTr0iyh01wwk2jcP
	sC92Y+RbElHEAIsxvhc4suS5lf1A94j/8NPZJCO8SAHQ318616b8Iy9Yrs4M1xgYITpzi0+XM7S
	0J3ssv6Z0VburWuw2/0/7YB8BXBUfMv7VHm1AHEjD+hcy/QnnbUNi5HWLN2HefQ4o5eRJT5pxVi
	hmCqDnwuN1Dg+7UZpE/i80KwAEOCmw3OGFI6ktt9/WlnZ10Jx9XjeUlcSozHtA0KvQADMQxdYi9
	Kv+R3ojv9B5VFaBMS8tr4WQpVG5iGmRj0ANix65EPq6qY6Q6APzi+nrD0164h/ETQ/4XCgZgSxO
	+OgXy8jnQkTDD1oN2euiDcVsE+jPCg6uQ8EZLuz91pfxlkySCpvR6DPvryfKKrwpJgBBmO48UTD
	7s=
X-Received: by 2002:a17:90b:4acf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b9461949a2mr4534256a91.4.1797428605224;
        Wed, 16 Dec 2026 05:43:25 -0800 (PST)
X-Received: by 2002:a17:90b:4acf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b9461949a2mr4534214a91.4.1797428604614;
        Wed, 16 Dec 2026 05:43:24 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm2603071a91.4.2026.12.16.05.43.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:43:24 -0800 (PST)
Message-ID: <36b47294-d54a-43c4-9ebe-7177370a1ed7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:13:19 +0530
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
Subject: Re: [PATCH 3/7] arm64: dts: qcom: Introduce monaco-embedded.dtsi as a
 placeholder
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-3-39a5230075c0@oss.qualcomm.com>
 <c757ac23-1714-4adf-a2b8-ca057308eefc@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <c757ac23-1714-4adf-a2b8-ca057308eefc@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: vlKDwUZ80-E3HP46lYmDVaTsRimVFc26
X-Proofpoint-GUID: vlKDwUZ80-E3HP46lYmDVaTsRimVFc26
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22957e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=XEkVfR-ND3jqPmIZuskA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXxg6AFvjB0sBt
 itI2E+OEUp6/QUqNBEiFq0LgpXa1u+7I71fgRuASCJgTHTNqsDxs4i439awPHFp2haMJH8UBYzU
 THW64guFUrkDpLi83XK6U53OVSdtiF0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX+yGX420AfhH8
 mM2oisqqsIimoiM0ZJI0MV8MUQXD4qF+mwwBsRQByn416RPgtcVz+PqWeG+MhRZg5b5d6bhWmf5
 PWQvzUhi3I1Un3uSEoruxwa5DetVNcxbc3KUMWg2IAS4+QJQbYFQJa7fyP0qQkTrccBYDm7Xfq+
 gSyC+mFb/nBeNqRwbHsnFs/J3c5IkDX5T3lGD6SSbjNHZjfZ/tTycxvhisFMDrUF6cLIYNxrP29
 gCRAWrOVAfyw6Sbb+FraFua5woyF69IKrU3HRn58lbzj5SEDZBA8RxXkc0n21MQEecs7suEmcp4
 Nh18H1yN80oM4Y2q+6tu0VjYnVX81Uou+fkkKKRAnHAk/+TFjHlFEv0vlCSbhvx1ycW4QlGyH+2
 6gqTeg2rV5eQsqhj3ewqJ9AzlfvIhW2QKFHPAi8XVMzQye7uK2FZyfAvRKo531rcnjw9D5cRqF5
 1Wh3Ani3K0vDzzQpGvg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 1:30 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:49, Ninad Naik wrote:
>> Monaco is a Qualcomm SoC family with two variants: the Embedded variant,
>> where platform resources such as clocks, regulators and interconnects are
>> managed by the operating system, and the GearVM variant, where they are
>> managed by a VM acting as SCMI server. The current monaco.dtsi covers the
>> Embedded variant only.
>>
>> Introduce monaco-embedded.dtsi as a placeholder and switch the existing
>> Monaco boards to it. Later changes will move the Embedded variant settings
>> into it, so that monaco.dtsi can be shared with the GearVM variant.
>>
>> No functional change.
>>
>> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 2 +-
>>  arch/arm64/boot/dts/qcom/monaco-embedded.dtsi  | 6 ++++++
>>  arch/arm64/boot/dts/qcom/monaco-evk.dts        | 2 +-
>>  arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 2 +-
>>  arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 2 +-
>>  5 files changed, 10 insertions(+), 4 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
>> index 395489c65242..e138b592114f 100644
>> --- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
>> +++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
>> @@ -10,7 +10,7 @@
>>  #include <dt-bindings/sound/qcom,q6afe.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  
>> -#include "monaco.dtsi"
>> +#include "monaco-embedded.dtsi"
>>  #include "monaco-pmics.dtsi"
>>  
>>  / {
>> diff --git a/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
>> new file mode 100644
>> index 000000000000..c2bb55cb9583
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
>> @@ -0,0 +1,6 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +#include "monaco.dtsi"
> 
> This is a pointless include
> 
> 
>> diff --git a/arch/arm64/boot/dts/qcom/monaco-evk.dts b/arch/arm64/boot/dts/qcom/monaco-evk.dts
>> index 539c9c80a808..6906b13213af 100644
>> --- a/arch/arm64/boot/dts/qcom/monaco-evk.dts
>> +++ b/arch/arm64/boot/dts/qcom/monaco-evk.dts
>> @@ -10,7 +10,7 @@
>>  #include <dt-bindings/sound/qcom,q6afe.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  
>> -#include "monaco.dtsi"
>> +#include "monaco-embedded.dtsi"
> 
> And this is a pointless rename.
> 
Agreed, on its own this commit changes nothing. In v2 I will fold it
into the first commit that moves content into monaco-embedded.dtsi.

The goal of the split is that monaco.dtsi keeps what QCS8300 and
SA7255P share, and monaco-embedded.dtsi takes what Linux manages only
on QCS8300, so that the SA7255P DT can include monaco.dtsi. The same
split was applied for SA8775P/SA8255P with lemans-embedded.dtsi which I
used as a reference.

If you prefer a different structure for QCS8300, please let me know.

Thanks,
Ninad
> 
> Best regards,
> Krzysztof

