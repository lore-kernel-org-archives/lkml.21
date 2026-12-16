Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438672;
	b=4KWToXraqeWlF1ylRD3PlNhiLz1SQuWu/k2wPIU4cQTC0tm295X8kutb6M8ROUCulnK8
	 N4IvJaD+zN+ZB+e6+vq/V89DfNS/3rLaz6i23ovhlPYR9Zs+Lq3H9RK/q/quhxM072cxQ
	 7HoxomzQ95TcfnjxPDWEhzZ/vx5BL7tq6XIf18ZYi0wtR937ciAcxwyIb7YDfazJMoJHa
	 avt03KcLDAjbDXCV/1WFDxFljVxcbliCDN+5CqrKecdx/hgVaBbh1CVN3hPuEdBGh1cgM
	 +MbSwtEIEMnYnzFgdmf7E/M/Ztoc1gQzmb0vVxu2CS57RMLaLeRq0Pl7i7fgCz5XRQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=;
	b=G63wS8L78vSYUT1duFd7lIk74+knVy6CfQJvEvpEK8tFU553GIFSKAxxrK782XuVVeBa
	 5W7341JkiZfOXQsW2RBSmiiTLVsh5cDgYF2d0hYdMc2htSgO8BVSkHk7UZXAW/v3TnP/v
	 aOCssMSu2pwsKcsFcW+w5CyCtU5Hk4mVO1KZdJLjgYI36nFbOt8wtrCS8KZjrrCbzr1+u
	 NlWqT4SGPU5xcRnIf8aQsUX/5zpNcmblSOdW7kxG3OeLPjVdg2vOcc/FiN3KqImIJyLER
	 XYIOmdsJOVfcbRESpOs08dpm7ztS4KBoLf7C3jaC8oIhGz2t8NlTwzWEM0uYmIsb1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TsEGKovY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LSA3BNOa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC14606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC14606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TsEGKovY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LSA3BNOa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFowN7667564
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:31:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=; b=TsEGKovY9/Xm6m1A
	i2JiOISWewXTveW2GcAdE6t9Ibk6BiULAbk0ja2FycKJZyr16NUcukwqnsnzXeCu
	e6hSqZ92jSI6euhveeKRaXS7oNq01QajEwoFmDEgHIZ1Hp9hCw4UDq18vgoSO9JY
	ajGF398wU0gyqGRYjaiQX615ZVCiAcdqAVWR+t3xF6sbX5dBn0Y9J+3kgRJVoWhJ
	X8OGq+cMyvvlTf96CnWc9dy8zdI5n2TxprX3Ls7fcehvx6URPX1ZeIcLl9H0VkVu
	vu3fwYt1RSweeFbaCVvq6a+YivbGN0d2CM+EJb6nlu5q0pZvCkbgcgI/Nnuoy9pf
	mehVpQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscssax7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:31:10 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0282786c5so170755e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797438670; x=1798043470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=;
        b=LSA3BNOaPpGNbY4ej5Dh2aSxNu6UO2LWAE4ZDZqPcdFH23bblbFW838+cbP4WLMkt5
         dfcBD+0u8LC9BftTn6Vi56TXE6EM+8ZAlGZGAbTU1RxEypClRcibYjYPi0fy8q0I9SsP
         FWYo+u7K8AAkqvfQQfVPy9eKRok7iWtjnX6XZhB9bzclxttdDzRVOE0QdRbHSMoMZmeI
         YQx6bXLzdW1uRray8hEPP9eOV/hbS4sVkrwDFF0m4p1cTW7LG0Ipl1MuMIBVzkhh0P4F
         yG5Dll9EaWSONlZo3D/ydHMiOvQDvkTca2M833MuKKr4rZTVbtsJc8Zj4i8NAFQ7RUhu
         /OSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438670; x=1798043470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=;
        b=JCpfgIDhBGtN8tibno4omTrq0Bpy84uRIKZQZMvmtlcYvn0nE+2bNVAlAaw/Ih1gbP
         eEdFdZ+fskUVcYV3nxgJTfNNLPc6la0UGfWfsF3mRAY7r0Do/C58DY3fUdeC63nIYtFa
         QJBA++NA+XrVTCmVq3duTBveP0wiEURijbGcyIrFYlO20OBJZOs195dyNAm2GAbWoMzy
         tZyqi0Xj3RM8vnXk2xu50Gdkedh2Iv/BISD1oGfvsuTmq9/6z+uMZCKBwlYg9iswn54m
         Vf/nK3q+yAiT7UBGqJpGZEyZ68JrbFu/MC/WgI/pQH4yZXLkB6p94MiFGQ3sE2D9uM+j
         wQJQ==
X-Forwarded-Encrypted: i=1; AL+hErFLSofzAru5o0G7alXTbhw0SKlnCJtMThrF5X9ntKtbg9e5nKwU0hx5U4SZVtiJDQqFLbBsZzPE0NKWo98=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG3WM5sgWdDHHEyjaZbfKWY0LW6Leu/wiYNyAc4p2CVoWjVYP5
	y6vxonnzv2smDUQ70Q9ARG4OYoi+LoyPDgIrmIS6iOEb33OSq8tESSKeB5ao04Jydgddzpi25dz
	Qs57MOutVB0jYmsIO34tEM+uUAmFKZ+26dddWd/nvZUt3kDadf48LN0Euexn0Jn/lIm0=
X-Gm-Gg: AZFdTZc7zl0A+K94vYNtMvCw764sjbLCck9AuMjJZqlGyyZPSxmlAGZnthJcbh/x+kk
	vXXcnDOZbDXRGNOHZwIrPlEvwhPXb77+ISW5GnaOA7U+9TVgoII/t07NLcmUQcjuo4baENCzz74
	Ry5+IK80bbsvSb4Uptqr+f3bqPsqIQnNcBbs9nvYVyF07yeDeJ13DBuFPSFLoB8U27CDElX1OyT
	rAxoXTzzfvU281pvI9FX+rUAkg9DOydCIsKpDwZ1VrhgL4BTOo1HOSiA05l2Id/ytCyhiyiOZQp
	mhamYPG7yHYvtPZdMjkx/hHkAHt00zDz1+z6paLhCVKov53hAubc5cgDJzZFgjCHOt8pZ38Idu2
	8twC328dsJxHpLC/5Kx8NanKWj2h+6vpqXKUbeUhh+mUJHjdJdvTtf/N4eMcSNxXX0qBs2QOOhe
	C2v4GrKA==
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1815234e0c.5.1797438669682;
        Wed, 16 Dec 2026 08:31:09 -0800 (PST)
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1815190e0c.5.1797438669135;
        Wed, 16 Dec 2026 08:31:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e901f1sm95425766b.19.2026.12.16.08.31.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:31:08 -0800 (PST)
Message-ID: <1501f285-5ac7-4c6e-82b6-29e6e14a7d42@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:31:06 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: add ASUS Vivobook S16 S3607QA
 (X1P42100)
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
 <20261205224621.950012-3-ingo.kubbilun@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205224621.950012-3-ingo.kubbilun@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22bcce cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=eEmxqzp-_tUZlMh8pKAA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: Lq1LtWYbUi-sy4rdl4qbEuyVUpo_-DAZ
X-Proofpoint-ORIG-GUID: Lq1LtWYbUi-sy4rdl4qbEuyVUpo_-DAZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX00n5F2YW0TtV
 FXGulVzjSdf3FTci6KS4uRuny2vyit6kV3ecPGj/pQKcepk7o5x6reHLcmnC2F4zahYdjaoadxN
 kEEcMwQbH0o7y4ZmTULzj4/uxbit4tIymKKsiBKVa7C2Pr+iJQO8Jp2JKNwaQxdrdLk34HBn/5D
 Dgci19brxSna6tOA/Hhzt0jZBfeRtrCHZhT+Aph9cZEItHMvUkVwv5yg+q3O9Ke8Zo91wdS/de5
 C+A9hOZeh9uELKni1fsH52m+dZn6RGh8FKC9oG+wZ3Uu37obj3ViBvokDQu1LbAzk/yRYFKbEWQ
 UIT1fqnOooRTBOgTVfqC6GgVUSWZmHxJ0HjYOPK+yNMk9B95BvFDDHs+u5TJ6od5TMxQW7eung6
 DcL9SyXHn+EDJ0eaFxUUk5dBNyLeiaNUyA/SICpHtcwxvBWdS0Ur45Z9HGOgVdSAuz+mhxyXo/F
 mVQdYZIpuVXcLxn4Caw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXxafxE1NwmS5N
 o5YWYJ3Ag0wxp2iM6AwEVGSsHnsotZ9x4j44Q+9RktMSqMh6ovTWftp9aWKnC/ipBsRpmgIMEqk
 UsvN/RbH++rf1A4A4DfXvLRf+LNDn30=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

On 12/5/26 11:45 PM, Ingo A. Kubbilun wrote:
> Add the device tree for the ASUS Vivobook S 16 S3607QA, a 16" laptop
> based on the Snapdragon X X1-26-100 (X1P42100, Purwa): BOE eDP panel
> with PMIC PWM backlight, Adreno X1-45, WCN6855 NFA765 Wi-Fi/BT,
> 2x WSA8845 speakers and a WCD9385 headset codec, NVMe, USB-A, USB-C
> and HDMI. Also add the EL2 variant.

[...]


> +	sound {
> +		compatible = "qcom,x1e80100-sndcard";
> +		model = "X1P42100-ASUS-Vivobook-S16";
> +		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
> +				"SpkrRight IN", "WSA WSA_SPK2 OUT",
> +				"IN1_HPHL", "HPHL_OUT",
> +				"IN2_HPHR", "HPHR_OUT",
> +				"AMIC2", "MIC BIAS2",
> +				"VA DMIC0", "MIC BIAS1",
> +				"VA DMIC1", "MIC BIAS1",
> +				"VA DMIC0", "VA MIC BIAS1",
> +				"VA DMIC1", "VA MIC BIAS1",

see

Fixes: b49e37de8e70 ("arm64: dts: qcom: x1e80100-crd: Drop duplicate DMIC supplies")

[...]


> +&cpu0_0_btm_thermal {
> +	polling-delay-passive = <250>;
> +
> +	trips {
> +		cpu0_0_btm_alert: cpu-alert {
> +			temperature = <90000>;
> +			hysteresis = <2000>;
> +			type = "passive";
> +		};
> +	};
> +
> +	cooling-maps {
> +		map0 {
> +			trip = <&cpu0_0_btm_alert>;
> +			cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;

All the '<'s should be aligned. But as sashiko suggests, you could
drop this and instead wire up a skin temperature sensor
(thermistor read out via a PMIC ADC)

[...]

> +&i2c3 {
> +	clock-frequency = <400000>;
> +	status = "okay";

Keep a \n before 'status' please, file-wide

Konrad
