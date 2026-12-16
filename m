Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423482;
	b=xD1hw2ZSZN7sV2iYnTDN7DQ56R/l2zzwXL8F2Kj22oJTAOE9RzPAFpDI0WYeXBPAJCjj
	 wYvBlPkbEb2e1FYM8FUH2WEg+NY8Edl1NND8T52+yMGdFQWUpdpf4i0GgdizprUYyH/rj
	 u+e7Rg6jRLhMQA0xiYYXHzSAijUdEGF5yf90/13JXOcpjvLnz9UUwkb6MRbdiGuXYsQJL
	 kYwM1ZoKNWMf5YSgqkLZdNHERID9k1UPkHNdyo7aHWLTNBJqEee/nP288oLnVSfGFkVgu
	 NraUoAqWE5BU6dXs2POOu3+X7djujIFw6c+lPhTHeZUDUs5W0yGblK7ey8IBQTkHJBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zdlU00saYgIEoJEmMiNqqme5lje22BP8OpzxzQFM/z4=;
	b=v0VaZ7DNPuBxHz2Xc95O6Lb4xQVOaRjLTdLkFHkocP6gBYYxE1DUbgboznRMTI15zvxG
	 uYXqHxoWhlS+JoleKmiAHSOUzHlM+G35AKQ6dhSSRhiQnTen5rlFZBKQ0+1VfP8YUIs/L
	 FNupWW0MMozrwRgj/3DE61jddhyE3nAyQFomGkumLp8a08L/DnTk9q/T75JZGZ94Ueu64
	 G9WquhuEzjjHEkuWqCGPWKbACR4kmltB5++bJ98vhmPa+xbHC8jvUj6ulLN7QR+eohZuo
	 bDbyHuW6HAweV6laQmAu1XjrNlYbRYwD1qkNVOgYgPZ/s6TuLN3aOJJiY5v5oejewmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ixj7eRzh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMoDVunS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9E3606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C9E3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ixj7eRzh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMoDVunS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6mT2935476
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:18:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zdlU00saYgIEoJEmMiNqqme5lje22BP8OpzxzQFM/z4=; b=Ixj7eRzhaOAM2SxQ
	bsNQjmOKvW11ZyhXaUMoK5EcZDBYM3fxrP8Hq1j0NTiYC5EoUsssgFn/OW1P5Mxy
	Lw7Aj24Kn6DSU1gHhmoM/FDbkY3J1FkUP5HQs7jSP+hqwMIlUX3m6NhXUHONuXea
	F3MaT0D1YxA3OBd8zZgwI5yso1tvi4zFrW3NYsZF4QHvq+bIt3mIntt/kAhV0Npn
	cU/q10HymrAWvzToHJ+IoML423KY3Q+JLePn9sg/zRb/TUWtwyo8wDsOnrd2wDGb
	diS6wvZnNuznH6YISw7Zw5ZArjW9Tggo2EaJuJHjTTR+6a3PgZZBRGmXTOETEJ++
	FIBJpw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gtda-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:18:00 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a17ec1fadeso12743241.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423479; x=1798028279; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdlU00saYgIEoJEmMiNqqme5lje22BP8OpzxzQFM/z4=;
        b=aMoDVunS8rcbak4aCuah3MVLpo1o1gYYz6eUq2uodT3lkdSWyKKCpYrmWKrN2Fw8v1
         9LdyrItYVb/oDP1srY3OPA0eOmjlDzqjLrmDGem8pHQfQ5OQr8/t4EtYEIwSag8vjtuS
         EzHAj0J8dW4TvX2ocUR13EesKFwq5KiU85tTGTC+kkoKOnrXwkBqWsRMOZ9jjBGCQGdy
         HBVm6B8ePBn1FLF3ATS+BqpwCXy5LL5QsaAO6eivM0XctMrunzBMKEVAQ3QbPk8TNDVQ
         mjTEba1hgfNglw/pNtIe2tfT3MFWbDALT0qvRXjmrjCqvkJuIWnXD4mcHozvBtejTTle
         VQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423479; x=1798028279;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zdlU00saYgIEoJEmMiNqqme5lje22BP8OpzxzQFM/z4=;
        b=jg+xtWtmK6BnlGLL74UwRNBxa7DD77BJIXYS0pcBJt+lTK0vyzuIl6N3tOYQcXWe+P
         mOcrjv5dL1GALV26PWD7TXiT2FvHAT8PMQT5tUPyzkDcHIPSE4LDOaNtP85Ym+QknDJf
         gQ5olZekAsScEXkTeobIlbTU5ZlBSG7/X1IBWsSqAZ0edjbxMRQG2IEXCgnYg3V8BBXs
         WW/OKhSXzSL0crCLOe9njg7JIQauMpptr3dn+vwZBz0X8t7FP0WZIJ/lYIa3XktvY1a0
         28eQrIvL0NuxWF/Li9Z1Q2ND5zDD/2JoVelGACYEhJ8VZtn1eN4H1dZHTzX0dOsC3bX0
         LxbA==
X-Forwarded-Encrypted: i=1; AL+hErHFRO7/hwlzA7bFFYis05FNtrA4txSuXgW372cG1Zso/qv8dTxvkuZj6HnN15G2Hu3XkkOqBWczn/GaJp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIeWHo7g17ahWYIxYKkkvtxPpFgxJmjoAEzkw+m+CDmuTiCYHH
	5HOO/02ixKC4YM5BHpw79ot0jqg3ze2k4y7dDXsv5b1mvBuDJoqdBm1cluSW5tFRdRdAErIwfuy
	4dUvll8lFzCPkJd9Un5M7ed6CitJCwbyPjDwF7VP850w7vjkfoNXHaIaKdSf25aUVZ2U=
X-Gm-Gg: AZFdTZeGg3IvINVwQ7HuH/2lo31TQtFifQZLG+5x5hTcAk2FJlsYF0I15UhjzJJWmWq
	Xtt2LxZYxgdlm1XYSsGUGU0HTnVviTT3xXYNbDLHiEirmdkZ+WjxfO0NyHdiKDHWzqaFpjjvQPJ
	Gx6sWaKetxj/f+uG3HFKwVwLx8tADb72gPqJdO2hZdPesGQHKL4MVD9dyNMv1krQKmnV7dccC8A
	S2UmQAneP+Vua5YmfpefoBmbbcRtBnhXgZS52NzIsz5h5siljIacBJ7RdENAY9BG+CVVQNKaOwA
	ia1Xh6cyoctjhaB34mxmEjG8fH0xGd9ZcJ15zH7Lihf/uXz507JTOwVt2h9ORuYLF2xIPdv8ji9
	KKBHBDoCZUMElDRF0jU+PwHl74QMR7xpWBYPn7btLdFp9OU0iHByTsDtTRW8ls7/A/2UfuL+c6J
	o7vuzL/Q==
X-Received: by 2002:a05:6122:6c19:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f1ab4014c5mr1353925e0c.2.1797423478683;
        Wed, 16 Dec 2026 04:17:58 -0800 (PST)
X-Received: by 2002:a05:6122:6c19:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f1ab4014c5mr1353917e0c.2.1797423478259;
        Wed, 16 Dec 2026 04:17:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cade60sm73878566b.8.2026.12.16.04.17.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:17:57 -0800 (PST)
Message-ID: <ef03ea1c-bec3-4a82-a602-79c701333052@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:17:55 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: ipq9650: add and enable various
 device nodes
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <20261120-ipq9650_various_devices-v1-3-14f53b84c42c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-ipq9650_various_devices-v1-3-14f53b84c42c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b228178 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=f6uFxDuXF3YkIKozV5wA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: qg8v4qKe1QJ0NxaAWQOoPwFyrK7LybE5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX/3XoF01PtdF7
 Yhtjb2jxvxwX8xIMfVMlwhxMKj+QVrUIy+pOsYG/lku+GGT2nemFU7+4E+eQLioYdjGqjgW7p2B
 Z+0ya7RY/MOR6tAVp8PChpLecHyrpAs=
X-Proofpoint-ORIG-GUID: qg8v4qKe1QJ0NxaAWQOoPwFyrK7LybE5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX9TilJXs9DoX7
 4280syLqrVml/aSAxDK1Av9KTGSmmARo3rNWEt0T6aCsVDmL4MBjp03qJmbLv37Q+HSdzOuhAdp
 WfJYpASzl/efrRmKUVSWzLSmXixeqV5Sl6+fZ9ZchL2bHY2I7MgETsrKLP0aYYrHeXUvlCqiqyz
 Pp5Yi8Y+HLXdzxwmGvwh+YBWQGryzNscZMcv7ryVsTrueKdCV57Z+BM2kuT8gmvuCLU3QGVfcG7
 TI6oRribbbsr4Ddh8WYJJPyEzD21/54xyR62iKJE+MZ2kjgum+CqBKmYrAxgsbVXGR95E4YQWvM
 U/H+GXj4Nj9YaitT3sVAToJUzFSewJE2+jChB+GROb1w+dxcHc6vtElk2jVs3e/jVtLAi+fSWcq
 VC6c7qoV0/xn9Zvm5JgFOwM+wGtWI4r887XXkMjJ7skAKZgVWq+8NSGVGTVZhcFv0X8MwQHq4k7
 9J61IAY6oryBzEOUXVg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160048

On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
>  Add the device tree nodes required to support:
>   - QUPv3 nodes for SPI and I2C
>   - Download mode support
>   - QSPI NAND and BAM
>   - CPU Idle States
>   - USB2 and USB3
>   - DSU PMU
>   - LLCC
>   - SMMU
>   - eMMC ICE

Please break this up a bit, it's too much to digest at once

[...]



> +&qusb_phy_1 {
> +	vdda-pll-supply = <&vreg_misc_0p875>;
> +	vdda18-supply = <&vreg_misc_1p8>;
> +	vdda33-supply = <&vreg_misc_3p3>;
> +
> +	status = "okay";
> +};
> +
> +&i2c2 {
> +	pinctrl-0 = <&qup_i2c2_default_state>;
> +	pinctrl-names = "default";
> +
> +	status = "okay";
>  };

Let's keep the node references sorted by label, alphabetically

[...]


> +&usb2 {
> +	dr_mode = "otg";

This is the default value, you can skip it


> +		usb3: usb@8a00000 {
> +			compatible = "qcom,ipq9650-dwc3", "qcom,snps-dwc3";
> +			reg = <0x0 0x08a00000 0x0 0x200000>;
> +
> +			clocks = <&gcc GCC_SNOC_USB_CLK>,
> +				 <&gcc GCC_USB0_MASTER_CLK>,
> +				 <&gcc GCC_USB0_PHY_CFG_AHB_CLK>,
> +				 <&gcc GCC_USB0_SLEEP_CLK>,
> +				 <&gcc GCC_USB0_MOCK_UTMI_CLK>;
> +
> +			clock-names = "cfg_noc",

Stray \n above

[...]

> +		iommu@15000000 {
> +			compatible = "qcom,ipq9650-smmu-500",
> +				     "qcom,smmu-500",
> +				     "arm,mmu-500";
> +			reg = <0x0 0x15000000 0x0 0x40000>;
> +
> +			interrupts = <GIC_SPI 527 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 530 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 531 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 532 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 533 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 534 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 535 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 536 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 537 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 538 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 539 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 540 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 541 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 542 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 543 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 544 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 545 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 547 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 548 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 549 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 550 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 551 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 552 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +			#iommu-cells = <2>;
> +			#global-interrupts = <1>;
> +		};

No dma-coherent?

Konrad
