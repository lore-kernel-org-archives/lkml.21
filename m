Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222541;
	b=DpMPv+byiCkzljnnsdx52zOjvBjOYkdMlJT3My9dCKCmGAFZqVZjf4N9fDHKyIhdGqSQ
	 PUvXOaLdueBoFWbxEAyvBl37DWtOZpevlsfG2wQ6oRHA1uUUFyIyEnGrncizcwaKvop5n
	 UzUA4EAyXpizPebUFEs9mm+7UqLOx4jW9rqZmBD1qD+qDLBFjeVlGxx9wVJo1rxhPLr4M
	 ygVLGzrPkMpxZIDuZ8r2P5Du78XY7KaaPU7nLFOMwoeN7QQ18T6szayDfHwsjas5xtY8N
	 3wtaU56sRjMZAhThOD7+B3WK6ppHXqTRMBmHpHxEjgSgufwjPqSA4gO78Wa7YQLt6ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=;
	b=U3vSzHJuSKpD60MOoFMaw7rnrT9SkDia4JKaZGDIo0O+VlPqAznrfEam8toE78f3w3RG
	 SCERC654i13hdjE8M2/81RqNycxZmlhyklH2DOOxhuoAJ9n15qyoqNBGLDBmAzKojuTTq
	 /48g68TRnWvL5G5O8+eZuFGdLvTS3QbLTKWuYIN9cxXRFdXcfzHs/qWWn+ExV7R9QBbGO
	 49vs3j0gLw0k+rqyLvttneinoxeqWYVLSy5fxR6AMGF5+KpINn00bzY7UVdBP987MMOUN
	 +Gl0xN7F+Js5GuUOcHNvWfg8Nd6HzTJjsMLfTk6aWGl/RLF3ivktO/O68Ut5LS/J+Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0JzXMHi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Knk2XAz3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD31606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0JzXMHi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Knk2XAz3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQSQq419131
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:42:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=; b=f0JzXMHiXQpe/aHM
	BJ21bwiwT7AJjA3seCWlVEq+k7TMIS+VgcQm5PbPFpcYN1bIQ0swMA5vg9pXkqI2
	v+E0o1GCDBhK3bmPEDxoTD1CbmcM3QxjwBwJ7mfKCnGkmPXia+yY8RE3r9m0hhi+
	uSTme6sInSshP8ZS6+X4jO5sLje5wLDi7nl4Kli2n5LSYzeCCCeiZJwa2puSJsPt
	jgFw/mGvCK9kYOD2H1nZZQDNuvBIRpta822XCR07WnKbhtgUNjlFsWMNjOTyhIMQ
	96/NDZXrcw+asWqSy8d2JrwsJGPGRHMLaG9IIfXZc9XWvlYlcfqvFrDFlZq8ssGQ
	zxWIVA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a0ueb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:42:19 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ec78f43e7fso693218e0c.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222539; x=1796827339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=;
        b=Knk2XAz3Kd0ZFoD+lF2RrLVAWOYgAIQ7ePlCVRLe22BEDBY67tKM1ff8Loio5vnOLv
         bW2Y+B6G9BlTHOF0BPHzKVL0ap376rMFPQkKN1y5//muKIyhvYk7qbGLefo1cAWUgu0s
         GpMrzIKijIkWxKX0Cra7CO4rEURytB/crmotaTMnINwXU6peca7RirivSvOx8VbUpVie
         ymkP0w1I9yrLywww5Ej44wCgyMOe2uzTtmUlmGwS52X1iLMI06nKU7EY7g/Vxie0YvdJ
         vizfGsRu/ySaUjuHzGxy4mN/Bno+Vg6fvpnkseiScARb03k6ueUyEhbtQiakzCZcutl0
         Xaag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222539; x=1796827339;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzUWTi10K65jC0pLxNJMI0HcYoUfZsHre1Gdkbdg1uQ=;
        b=G3ecGzhpr6SpfPGTlor953ogAyp0RidV4qeoBKa5+vnt8g7kOfqZUugfanTjHqEAeQ
         oXWCTQwQDu2FI57JHetDN5ihfIwE6LHV4bWsmkOcH8VYGzIyYqiLw/RKMgnIRwpnnj91
         W2JlBqub/DWzOO2DaUQ8DRY0dwEiiRE+Grv8r6fZ97V50K8fHvKbiSGuJ6+OJh6No/yU
         3hHiYlLxt7giTTN7gUQucbQMu2p1qQNzHPwIalroeGlyBhiJQLTtduZzDtGoeSniFpk7
         vLCG4Mvv70y2GX+wVPpRml4emQNA7a5wUdfCrUxI5dTMYhms6A5ot0yn6iXlza7ZGZb9
         BMfA==
X-Forwarded-Encrypted: i=1; AL+hErE+AhLnFufaM6d/SnAWfycwZbeRZKYzjijzaNqK+vsl514rQ/wxB+xMyLpzzzaeL93Pnnl/yai+/MgsyvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CoboHjFZ8HTy4g1eSDV6DCzRbcc8GwtRC0HlVDgUwI6QJaPz+
	2rRtmThB6pLjmsmQ+RPJVTUgeSWEmYbh5qKObRmQJr15VvkW6NTV5pf7VbWdp9aUT5eswAcaNOF
	Jhzd+Pz9NmVnbZxnlAQsa7EKMn8E6Gixq5HBr08SRsd7g2WWxYAReO95l0eAhqOnoBn0=
X-Gm-Gg: AZFdTZdCkZDvRu6yMRyskGzRUkUgovsAsA5i10r/qEWNXEU7ZWPlCS5g5aJwUQrR2e9
	bqWn973eRoFngb7KDNSiEgDzQ4t8/oIUOZSobK9a/ujfbiGiikbe0TmFxzBTv2uEQ5qqXW6/MfG
	olQpu3cWwqu59Ut/8hq5VTTdqIkZf17xvfEYmk/jDqevYYr8kiSDu9urx/Bm+ztSrDCcXiQN7kO
	RtOpXWMv57/wEhPFPXC3Qb8ERg/1hTbNrJjd16JY2/lbM1+L9Q7jI5nwE4tNDS8dY9asJaNLsXi
	fHrgNSdcSpYFaa1Xew9AMUXtzkXszYVws31UN8twrRgWLISftgkuLUgYdzVXPakbRu+OTqaAfd+
	cQw3kCYia9MN97PYHjxkAtgukhOQL474ZvbRCWLkNDNynmLReb/t889v+RPpw4sXZ+V/Tqw==
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33419108e0c.2.1796222538698;
        Wed, 02 Dec 2026 06:42:18 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33419067e0c.2.1796222538169;
        Wed, 02 Dec 2026 06:42:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1337596366b.67.2026.12.02.06.42.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:42:17 -0800 (PST)
Message-ID: <4036a4cb-1c03-4b90-bdf2-c6b10a99054f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:42:15 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: Introduce Seca SoC
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: F0k5AyLz0WHL39ZWr15tHATACeKkgPL_
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b102e4b cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=5Dy6X8DhN6NDOYiQWHkA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX3MMunpcZqFJO
 276BwS8HqX40bzp81fZ4LtuzEtEgCPnXEAvGnso1GrVr3Xnw2RfCV6V7Rrg/uYS1ud5rq0sqn3R
 8Fv4ICQ01O6uTgPJH5XWcLurilVIetfjaUQ37LaizSH0HZKqvWpWXupUh90ykddm5NcwbNKqxX2
 4/rSld8eJ1yCHGp6VkrjbBlDLZxiL46/54qdkDXXVPBrBoox9nibo89xbt4jE2W4z0zT2jv5tnC
 WAKnfYur+G1yZsMogDbu9OBMPvcoaWtuZv3ogQCwL5IsbwD2g7L7eelzCDP5BE36S3hgEO+AZIv
 JbR3qASoRJ9pX54sLId1E0X4Sq6/DjY+cySXFiBvlr8wwaQzb5XtS1MqrMnMhcV7Zsf/+dy9Y08
 hB1ir8J1B5pmApsrB8N1ILWz4f4fqeYsijzFsU9+T+4fU7nWBcmDkRZJW9GAROdMP0lMyjwXbZz
 84zo68k+JanFupakcuw==
X-Proofpoint-GUID: F0k5AyLz0WHL39ZWr15tHATACeKkgPL_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXzKitI3P66VcA
 4pA4TKayhG98qMJCQRueRgdqZShBZBEdG68uiq6PIn9IdRaA+3P0a5JnC4CTX452iFVgoxw9RNu
 6g1OHVC6d3Yh8JFIiIySPcFdnAf9ejw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add base device tree include (seca.dtsi) for the Qualcomm Seca
> automotive SoC describing the core hardware components:
> 
>  - 12 Oryon (qcom,oryon-1-5) cores in two clusters, with PSCI-based
>    power management and CPU/cluster idle states
>  - ARM GICv3 interrupt controller with ITS, and PDC
>  - TLMM GPIO/pinctrl controller
>  - 6 TSENS thermal sensors with thermal zones
>  - 3 APPS SMMU-500 instances and a PCIe SMMUv3
>  - 4 QUPv3 GENI SE QUP blocks
>  - IPCC and CPUCP mailboxes
>  - PDP SCMI channel and mailbox for CPU performance scaling
>  - UFS host controller
>  - Watchdog, TRNG and TCSR mutex
>  - Reserved memory, SMEM, CMD-DB and firmware SCM
>  - PSCI, PMU and architected timers
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

[...]

> +			uart14: serial@880000 {
> +				compatible = "qcom,geni-debug-uart";
> +				reg = <0x0 0x00880000 0x0 0x4000>;
> +				interrupts = <GIC_SPI 373 IRQ_TYPE_LEVEL_HIGH>;
> +				status = "disabled";
> +			};
> +
> +			uart15: serial@884000 {
> +				compatible = "qcom,geni-debug-uart";
> +				reg = <0x0 0x00884000 0x0 0x4000>;
> +				interrupts = <GIC_SPI 583 IRQ_TYPE_LEVEL_HIGH>;
> +				status = "disabled";
> +			};

Are both debug UARTs?

I2C and SPI nodes should carry #address-cells = <1> and #size-cells = <0>

[...]

> +		pdc: interrupt-controller@b220000 {
> +			compatible = "qcom,seca-pdc",
> +				     "qcom,pdc";
> +			reg = <0x0 0x0b220000 0x0 0x30000>;

sz = 0x10000, see e.g.

ce4014c27071 ("arm64: dts: qcom: sm8650: Reduce OS PDC DRV span to 0x10000")

[...]

> +		watchdog@17826000 {
> +			compatible = "qcom,kpss-wdt";

This compatible alone is deprecated, we need a SoC-specific one

Konrad
