Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325179;
	b=Yflqctnc+75aV9piX8NRSUWqsYykfb5ZrqgIqzVUoqvfsc8xhgxi7IFhb1Rvj/gSclDh
	 tvc3axWy+atskOg5vhdW6sME7HTVbi2nFpPTqrl8iMRDfYdzo70DNNaGoNOJxjMD3VKmG
	 UbUB7J8EwAGVCMwhOVlg/O2k49C0AT+HAAkbiB+kEjLyQsHO9QCMqayBN4cxJtsYyin7z
	 m+FNncRDIRXa7AuRAMbGPqr725SCyAM1j0g7bfMOz6W7OIy2LIV2NDj1IFPaAp7MLZsSg
	 wQ2ph+uokJ8Qm9NOGzsFqNPQp+PltLxlwloUGaX53Rf8KqCK7g7waXvnN6RA0zkAzUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d8rTxfbAaIe4Q6rkZiTl+OUqmjMc+sAJYrJl8f4duyM=;
	b=tkwx/ZVpArTxl3kd7BM/4P3UefqYygfHDttJq2d8MzknOTq34vlDpNiKbYU+UWYOVr17
	 +pBdsqmYXndn1oSDWM5i4fcAup1W6IAppJ5JMY10H1jHSkeutDqUOnwbAPWCIRHWEk87a
	 grNVTSfkXgcNGH3s018IYcTaSwEm35jNTiqgI5L/9iiG1QbD/7qPcMQ2nzDOu41RgYrHO
	 ey4fQjnuUw1R74eoWKHJFQP0bgYuhRC+pq+6ZXK0ay/G4vhubZ1bF5X06MgIhBsM2fksp
	 MIUECeWYWwqvBrpKOBPQEUc2xJygaIj7E+4VpzpvQ0IELF+9a/ZM4cppvQ1AoJzyAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Llrz1Ktt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkHXbwVe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93336606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93336606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Llrz1Ktt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkHXbwVe
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Gecm726346
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:59:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d8rTxfbAaIe4Q6rkZiTl+OUqmjMc+sAJYrJl8f4duyM=; b=Llrz1KttXt4vXgOX
	fXHM3B+IPgjMjTk3ukjaXw9ATwHoioSJFRgdVdupCLCc8u5FxyhAGxzESndh31bO
	10kv9GdnHkOG/BsjoK0ZkHDQ7xDqBTr12Sgmq9NIMR7Y+hG9UhwzYiAgVrx0Cpd9
	vFcbRbS7P+NUrsdWFXxBpCqE1oyIjIOhBdElRbjqxZxdnpC091CFqkd6qJIUQZql
	HKBX8HALTv957VfVksDnACojzKh44RFrg+rTX4UD+s3emn+ei1tDBylkoY7ZxKUV
	LqtVgUxobiMn1Eu+TAVoLAWW+q2S4JG5awPOHUcY/B4ykf2PRnx8u5+Spyg2syiN
	DMvw5w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhsqjk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:59:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495e11a684so9518485a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325177; x=1797929977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d8rTxfbAaIe4Q6rkZiTl+OUqmjMc+sAJYrJl8f4duyM=;
        b=FkHXbwVedDLuSzNne0OlFQ26YgVrvR8eSksWQ85EsRG/WzyN8KTFpNF7WO4pwetp+Z
         Iz9/MoDP7yJE/5rGYaRZNhYMO3y2TrVACSJSJGNLaO3D/BB0TRzaWLSBpaFh+Bfyu8yQ
         5JxAvdlxGExuiesm85xc4ug22474cM9jDLUVkdZX34K5Gtba6CdfSMbtyuX2JaKKwudb
         fU4Iq4gF5V+PAekH/OHLd/4ZM+jE2jYoB5Gfu+4A0FZomGcl2oyMRE0y+bDo59SSleul
         f4ugvnf8F/RQ/MfQcSiToww+utLniDoY586HEepFyv4JeANg5uhxdFCMo4efhqmBsSOA
         s2Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325177; x=1797929977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8rTxfbAaIe4Q6rkZiTl+OUqmjMc+sAJYrJl8f4duyM=;
        b=pvcZSpWIhryy7jknCyic4tmRgZvZq4BI2WpJQNcVvMxLGAwoxosQKWsuL2a5+s7Wc1
         IM9DCnvu71zmclrOJLqI5vUuwfpHfHNFdstDrB4rLy5+7eLaTK5iHz3VZjLS+NclHO+K
         J8LnEUI0h0/C8rx313VVaNHuISUEx+s+0RbGCSkCYVL7gawO1Ix8C251js4MpIhrGmPc
         WnLHqwtA8/+WALQBITuQlEYohG8k7SGZIeyx6PetbDqDj/W8HzQKP9P6vd1Ohf9N6Eh3
         aQQQhmsxI90PvmMF00aBhVoGb1eaNayWHPK8hE5xIPSPsmkBW1B8a/UfcRgn9k8m0AM8
         TxRA==
X-Forwarded-Encrypted: i=1; AL+hErH/NRXu7uVYMDhru+xq3+ierycIkIEiZBXevZT2IY6o64mMnBFDqnwTvMzJ/E30I5IFjcE8bXLSDCJzV7g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tI3OA9CFi3yu7usq/PVjJwbD/UL4T3Z15SNlL+tFBLDw3CfBF
	Z2y/VKty5zdl7qgZRSvhY/ClnanQn/CD5DBKRSxMjBP4E0TZU5OleKSBITym3IM3GaNnvAX8QA0
	XTIk/D/qBWaXS6Sps2KzFYpUozF9eTPTFsrRjJ6ulU6N8FidQthlQexqykVpPZwXCE1FYSqLZ2S
	o=
X-Gm-Gg: AZFdTZczITsBuiMNbX3duZOXi2OYoCeVxzbzXUkGyvQ9T7U77bvZgTz9glbbO26/PQ2
	G3HMOmTYH+AywqEbfgMLiLtXLpdDVk7xzc+z+Ofjoo3Ny2gQxGi6efqmEiiY2GZiUhPVoQmTHwb
	/ZyEobfnvvjrMqYOWq9WfmPl39mM+dNI8+Bsnc3qwObXypJGtga/+Tbei7oQwKpSXMgplpVHLby
	KWbkZHXTQdB0AsNF20iO8Ozu9uHevzc44ZD9GsvSS0druS2Q5BGlQor8jF+Bwe5fJ3/hFzI6Jdh
	Ll+hBkQRh0eaT5THoxvU+Ha3ga7BCMgg7K/ExPmQd2TxcLZF1uA1rMuPuq8JPpgZ4NftoorzQmq
	vL4CgqVrl6h0BLmKqlpfd2R99yEf0UCaFnrwihyFAyb/8Zvoxw/2yTqAOhf6f7TsNdw6U8LU=
X-Received: by 2002:a05:620a:2409:10b0:94c:9538:2f0d with SMTP id af79cd13be357-94caeaa8a06mr233637685a.4.1797325176568;
        Tue, 15 Dec 2026 00:59:36 -0800 (PST)
X-Received: by 2002:a05:620a:2409:10b0:94c:9538:2f0d with SMTP id af79cd13be357-94caeaa8a06mr233633385a.4.1797325175997;
        Tue, 15 Dec 2026 00:59:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036263d9sm472425a12.1.2026.12.15.00.59.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:59:35 -0800 (PST)
Message-ID: <91dc667c-7f88-475b-aea9-82256311d2b5@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:59:31 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: Add the Acer Aspire 14 AI and 16 AI
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-acer-aspire-ai-v1-0-384ff2fe30fe@pm.me>
 <20261201-qcom-acer-aspire-ai-v1-3-384ff2fe30fe@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-acer-aspire-ai-v1-3-384ff2fe30fe@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX91XZtkPPLlKf
 JkEWTqcWNF4zFyYB8jcqt3PXtrj9+zcW4pwIJTOwR53FefsOwnTSLD5FVtBA/Z6vx4l/LvJvwiE
 GDSibHT0Rfkf52liaDYIm5VZWSX87vrDezPm1v2pwdFE5xGA9rZw6n/KCZJQgJi4Ev16nG0dU0j
 X+IkZ741p1/OYZfhida2cfpuakk7Rs/pOJlIFp3EXCdvCMxOq/ERAuT2aKM9PKaJV62Cx/+iltA
 XsuQ4PXUV6QyZeGD2ypF/b/tOdjzkvrmH4omDMirqCS1op43zX0Z/Yj1fqDcNh6uHf4he9PI8YM
 gWHJm8hJcEYodTMMXehJU6luj3FAOxzXlTPyz5NR+1BYLq4fI4BZ8RwaNV8rJ5En8Bcdym/l+4u
 xkU+oiRT0QlxRClsxpMKbehJaQCzhTY6GWLb52Ofba4oYJn2mCuRLNKYgnSh1OEbWz1Alu4/mkk
 BZ58oKsGOzXY9NxHo8g==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b210179 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=RR8U6G67c1H7aqAcRr0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: kCzW-9rJ7mz8kqnD9rVErXJSnPKW9SK8
X-Proofpoint-GUID: kCzW-9rJ7mz8kqnD9rVErXJSnPKW9SK8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX9zUG4CF2nwZF
 z/KaUp0dxjfsUXD6rL2IW/C8gB67KedVUIFWbnUIenkg+DpcJZJeSXFwyrGy5PWqYovxK9RRl3L
 T5uF0CRe3g/Cfdb5vkVA2xox479vSHA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150035

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> Add device trees for the Acer Aspire 14 AI (A14-11M) and Aspire 16 AI
> (A16-11M), built on the Snapdragon X X1-26-100 (Purwa). The two
> laptops' ACPI tables list the same I2C, GPIO and interrupt resources,
> so they share x1p42100-acer-aspire-ai.dtsi while each board .dts sets
> its model, compatible, firmware paths and board-verified nodes.

[...]


> +++ b/arch/arm64/boot/dts/qcom/x1p42100-acer-aspire-14-ai.dts
> @@ -0,0 +1,31 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Acer Aspire 14 AI (A14-11M).
> + */

This comment brings no additional value given the model field
right below it is identical

[...]


> +&tlmm {
> +	wcd_default: wcd-reset-n-active-state {
> +		pins = "gpio191";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +		output-low;

Drop this line - the driver asserts it fro you

[...]

> +	wcn7850-pmu {
> +		compatible = "qcom,wcn7850-pmu";

If the card is removable, you may want to use the appropriate m.2
slot binding instead

[...]


> +&i2c5 {
> +	clock-frequency = <400000>;
> +
> +	status = "okay";
> +
> +	/* USB-A, usb_mp port 0 */

The label makes this comment not useful

[...]

> +	/* USB-C port 1 */

Likewise, the OF graph below tells us the story

> +	typec-mux@8 {
> +		compatible = "parade,ps8830";
> +		reg = <0x08>;

[...]


> +/*
> + * Only the touch models (A14-11MT, A16-11MT) have a touchscreen: ACPI shows
> + * it when a touch panel flag is set, and neither report's laptop has one.
> + */

This comment can also go

[...]

> +&tlmm {
> +	/*
> +	 * The ACPI tables don't list the pins TrustZone keeps. This is every
> +	 * range the Zenbook A14, OmniBook X 14 and Swift 14 AI trees reserve;
> +	 * none of them is used by this board's nodes.
> +	 */

???

Please minimize the range through smoke testing and try to infer
what these pins connect to. If you don't know, don't guess


> +	gpio-reserved-ranges = <34 2>,  /* Unused */
> +			       <44 4>,  /* SPI11, TZ protected */
> +			       <65 1>,  /* EC reset */
> +			       <72 2>,  /* Secure EC I2C connection (?) */
> +			       <90 1>,  /* Unknown, TZ protected */
> +			       <238 1>; /* UFS reset */
> +
> +	acer_hid_default: acer-hid-default-state {
> +		pins = "gpio91";
> +		function = "gpio";
> +		bias-pull-up;
> +	};

Please keep the pin nodes sorted by the pin index

[...]


> +	usb_2_repeater_reset_n: usb-2-repeater-reset-n-state {
> +		pins = "gpio7";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +		output-low;
> +	};

And drop output-foo from all TLMM pins please

Konrad
