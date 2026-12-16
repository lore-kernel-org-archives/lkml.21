Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436899;
	b=YVGSa7gU5qJbijezuV7dGjfVB7vRvgEHHRfxa5iLSHFTmurj6hg0QB1VSjouL+XgXE4v
	 y/ApFMqc0dF5HCHd6S/neKtvTesIrVJeLXbhcepphKLkw/t1OmgVQxeHYUm/EFf5Q2KcA
	 PPiqrqtlTipGZ9jd4daBoTeUndF7DrYhJwh8IrtV1wdzDTBj5bdkWLiBQiz/QI/iWDKiy
	 uJcbfc/q01rTgCA9ptC8tXvwXxdgWBxpx2S0BbosfoBoyByWDNzLieugWRsqvfIqH+kga
	 ijNhsAwvy78TTpjgSVxm5OJ3v5zzbCBnstYedD8J4zqgVu254w9KJ7SsdM6rwfu4ZCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=;
	b=TjUvID2y/w/hlUlClkp3JIDkVvqvkj9AYMP2s2SFh47FZ9Q95XyoGXDPe3cbksbmz/Fz
	 tmiAWCqcF4m9sLAr3b3cpi/lQLrSGv/T/qWMxULoAk6iXzJP271ZUq7jpBkqHF+rebZfn
	 HzM+Nh9Ow8xylHaTqolRc6GYeGx/tkT5v6JDESoPtB4c614X7/NKdBB7b/Wu0QNCV1IIb
	 hkkH2juXz3T1/nOjfURY9iLORr0gmyvexFEs0D+mSKEufRDYYHOZnfhE+GvSfqXPK4jcq
	 zwCkF6miQYnPbJEayzG7OFnTWjm7YQRnQ6iBa5w/P8jcbfGm1KBfJHFl+C8taZ8GUFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYG+hwN1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ykayg0dy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10459606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10459606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYG+hwN1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ykayg0dy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpP5m4076764
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:01:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=; b=VYG+hwN1HiRwMjwr
	QSRjOghP/BJA0XpggeOacS/Ic9cLv+77ne1Vq8y4SH5OkZOMzXn976xPWWu5cIM/
	HmgUspIbE21ihcJmrICIiso2zHt80n/fiY92199kPrNktnvvh5I5CUSiMMznC8Bs
	JkW4KdwFUk0+vMFfqYnRNIdeW+naq66IiuygN9CUUnJuHANXSo/O0S3oUStCl2vy
	iqBXsIBO8S48Csa8mF84L1lxf3gBevQarIvIzxllftWvplhtSP+pTSsvVI7bp46J
	C2cHgrlu1BJYXaPWiD/qyXs5Sph5O2gvq3uio83ahquhtfc0G3vSeTtSXsw3l+iV
	+8laUg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7usa8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:01:36 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20dc236b7so13138555ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436895; x=1798041695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=;
        b=Ykayg0dyI2QpgMDo9QIHJiI13Qzxw6PAh4Yj3oFltBESdoXWG9wDmosdHHlAAJo/3W
         jaezf0ACQTmPAPmxzhj1+xzFOiMzL2ZRhnTUuh78U9DySvcDBXVuOjZBSMQQG1VE4/VI
         UpHTE1TOQhUJOdWct2tWsmIoVCindBPTbP7esafODyy/ZhPhJvPcBIclQ78Vsubj8I6P
         XqatPbHTB580jwOUtytMWBSN6PWbAkz7jnYvxhBtkqgjhYeChQZAzCjJl0dHTY1Vfzed
         UlFyNiGHjIQVCIUpfVJ4KK75z8shrPbNpohFGgNaCzlx9bMNv8DSI3PcMaFFLtQHpBIq
         Olpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436895; x=1798041695;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAORRSiknMglsPiwLjf4ww2bLAAoMWGalX5W3ytsZWs=;
        b=hcVTdF7KNi8GtvZrVp8G9y0uxhxNyjHcG1jfv02rSIVDo1dD5RlVNL3DjkOCEceUwx
         RZPwGTJqQFDlI9tI4fW3004Aog3N+77sdse42/MqgbsRezfp+J9FVONvO2N9Iu6+0aWE
         V/IvG6zep12hLbCvyogT1X8B1LamcFeSZBNWo3ZJteweyvESGeSj3EY8YCO3086p2efM
         LbdIq/WN6iwIFEc/nbpq+3kzP7vwvaGtNwfZ98IUcHLIh1HM3isdbjb0y50MEfAuCxuw
         fbPAxzAkLIdnqPXKDbm0liTt5B1/EwwplPrG5t2UK4rX3h2VScoPMPFwkYbydTglqetF
         +3cw==
X-Forwarded-Encrypted: i=1; AL+hErE7xdWD+OjExcQOiXiiqfGA73VVSYs9GLA1ajQ0g5lRpRr9PrJCYS0V731PZ9EiLDTUR7RdzkAcSNyRp8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRQCx0cb+Xyk6L4Pz1K3px5OSNvsAkbxiVkiBty/0iFZRxQMcO
	dOkQnKu28SkrxgjrGIh644ehh1zw2X5yIKEvWY69VFwDnH5KyfM37bhUVDVmI0oyZ9291P3icnw
	KQnN0SPm1K6+FL+tcdl1/7fgglYGGpQKggNF81hZ3EGCqmF+wy7z7LhqKBMixxOKH6NZUtO6ADT
	g=
X-Gm-Gg: AZFdTZeKwicCE+lb++ShNscWqJtlE694JlZe/ihjLBcgb1+Hslx1Hlitne9QXC6Rx9Z
	Zo/eKOPgxR1nQ1JrYmVePNfJzIP3iplkTqDpHmc3p/6bWu3cuoTt86s7c/bPke092NpdqPJc1BC
	c6GYbJ7Bw5/Jr/w7C5nmWzECeCMN/yN29xwuxOPpMxm4cAi2/xQc/VbT/gO0XBNm4+CPV3OfzDS
	IOnW14grH227RHj+ZKqt4GL8mjnu/IMmg+n466N1iTABpuk0vBWrB+ge99srLE+hv4Lwyo991xH
	LVC1VqcQfRVbxRmnR6xNhdcX9+71fscNAiorDW1fgFYQ6WrICeUirb9Dt2MdZnTdat/0dxXy+K3
	9xGjt4FIpFXgQcanQKpDxDfcN8QF5DpS2ORaMAU/Q566f+ly4FqsSFy3glgpiaZa/hPF8ZpN0sm
	2sFsR746rkymUIl4AHwyXToOb3fb8=
X-Received: by 2002:a17:902:fc50:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f533200064mr15306555ad.3.1797436894895;
        Wed, 16 Dec 2026 08:01:34 -0800 (PST)
X-Received: by 2002:a17:902:fc50:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f533200064mr15306045ad.3.1797436894227;
        Wed, 16 Dec 2026 08:01:34 -0800 (PST)
Received: from [192.168.1.8] ([122.164.83.234])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm51276835ad.69.2026.12.16.08.01.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:01:33 -0800 (PST)
Message-ID: <3621fe42-802d-4d16-bd4c-24432074f1c3@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:31:28 +0530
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
 <ef03ea1c-bec3-4a82-a602-79c701333052@oss.qualcomm.com>
Content-Language: en-US
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
In-Reply-To: <ef03ea1c-bec3-4a82-a602-79c701333052@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX6H0XLf3rxriQ
 YUcqto65x7bieJ+Ux7TUn8DJB5nbICmvOoxu7mZ6TFDhfpSI3fctdLB3Pja+WsT7seQQOqYL8fg
 LV4ttMLOLIcdHg6abgTRhrt3AErkruChlAsuybEm5U0X0YSJBELlS9XGYakPCUPliFUXSwPphU8
 u4htq5XdR0vK6bBldbYrA3soOygnEyrYDTzB/mebuV7xdaVrYcnp08N5yLxuiaOYqTv6y1QuKy9
 uzifT9S//QqMASIqE5pxifc0BENGLlZeX9qBAfO3MMCbKqbj3/Sr/EpxX3qUHwW+GCh/2yGXyw1
 dzuh5s9qqQLZ4531TTG4LXhbSPsco5F0gRGDTNjnU4ZShgjgcltPU58toW+a0jObBeQsorR3WWj
 nSl0n6ARlM3Xh1YAlqMxy0ipuehRgw==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22b5e0 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Pi1rOjSFH/wz6AFyaWONbw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=sfFhf8Pi9_k-2TziXycA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX1QbuEE+IAAUf
 8N3Q4no+4a3Wxat+SUAmuLMn+yCgw4cvGODlb4ftXGBfTXWfoYId9r3zrpaJ4Ni6E95sHouoexU
 zlToJg7QQjeFaHt5XbcKvP3JcBdX/68=
X-Proofpoint-ORIG-GUID: Gj-26DZTIM7z15crUmO-XGAJr1CRHJYr
X-Proofpoint-GUID: Gj-26DZTIM7z15crUmO-XGAJr1CRHJYr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 adultscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160063


On 12/16/2026 5:47 PM, Konrad Dybcio wrote:
> On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
>>   Add the device tree nodes required to support:
>>    - QUPv3 nodes for SPI and I2C
>>    - Download mode support
>>    - QSPI NAND and BAM
>>    - CPU Idle States
>>    - USB2 and USB3
>>    - DSU PMU
>>    - LLCC
>>    - SMMU
>>    - eMMC ICE
> Please break this up a bit, it's too much to digest at once

Ack.

>
> [...]
>
>
>
>> +&qusb_phy_1 {
>> +	vdda-pll-supply = <&vreg_misc_0p875>;
>> +	vdda18-supply = <&vreg_misc_1p8>;
>> +	vdda33-supply = <&vreg_misc_3p3>;
>> +
>> +	status = "okay";
>> +};
>> +
>> +&i2c2 {
>> +	pinctrl-0 = <&qup_i2c2_default_state>;
>> +	pinctrl-names = "default";
>> +
>> +	status = "okay";
>>   };
> Let's keep the node references sorted by label, alphabetically

My bad! Let me sort it.

>
> [...]
>
>
>> +&usb2 {
>> +	dr_mode = "otg";
> This is the default value, you can skip it

Okay.

>
>
>> +		usb3: usb@8a00000 {
>> +			compatible = "qcom,ipq9650-dwc3", "qcom,snps-dwc3";
>> +			reg = <0x0 0x08a00000 0x0 0x200000>;
>> +
>> +			clocks = <&gcc GCC_SNOC_USB_CLK>,
>> +				 <&gcc GCC_USB0_MASTER_CLK>,
>> +				 <&gcc GCC_USB0_PHY_CFG_AHB_CLK>,
>> +				 <&gcc GCC_USB0_SLEEP_CLK>,
>> +				 <&gcc GCC_USB0_MOCK_UTMI_CLK>;
>> +
>> +			clock-names = "cfg_noc",
> Stray \n above

Ack.

>
> [...]
>
>> +		iommu@15000000 {
>> +			compatible = "qcom,ipq9650-smmu-500",
>> +				     "qcom,smmu-500",
>> +				     "arm,mmu-500";
>> +			reg = <0x0 0x15000000 0x0 0x40000>;
>> +
>> +			interrupts = <GIC_SPI 527 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 530 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 531 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 532 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 533 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 534 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 535 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 536 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 537 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 538 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 539 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 540 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 541 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 542 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 543 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 544 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 545 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 547 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 548 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 549 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 550 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 551 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 552 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH 0>,
>> +				     <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH 0>;
>> +
>> +			#iommu-cells = <2>;
>> +			#global-interrupts = <1>;
>> +		};
> No dma-coherent?

No, it is not. Let me recheck once again to double confirm.

>
> Konrad
