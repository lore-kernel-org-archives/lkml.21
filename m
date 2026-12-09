Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825429;
	b=eOkt6jKj9deRtqASlLNCGB6lhAjaGiMF8gm8GdQXg/oemU31acvNExf9vNaaT6tGWHVA
	 rfjJjHdh/9Um4NJv85EuavxAQFBUgQU+RIFwfByGt7lw6z5iwwQHOC2ET9JqizZsPfokQ
	 r5g+lxwQHJmIsxz5/WH8Xd2ksGEFWHpi9rPPq1TbwxBCsnGt0Pni7KnE6L1cQR4Ivlt7u
	 lSKEVwWq5GK6xC0nn5q/v2wrRuDO1qkCL8nFJQeMGvtL0hhVFOINjEso//kZ2taK+o1rE
	 Q0p8ZqVr+CUJmT6FBBO9N6vpx6Fb6OUyxhkqUPpRT9Z5T/rGAKSFl1NSP4d743bXLGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=;
	b=X54pXbMWDmisQ0yXZmax6uxIswPkjyYDY4q0uFYMEfmcFnCyCfoj2+9OQftOopX1atI6
	 Z12UnSTdx1AWjdmybnfnmUifgcUaZaZIB4WnSpP+W4TJ3EfhyrLz4hdsNCFzhYUKk0WPK
	 x0h262YkGW4fkoB7f+9HmKq/DTv6/1/bTDdbdzWizZOJ2HxpEbh0lmEGXX+Nd2uXDLYPB
	 YcHo5TYFUhEv442ltFGtGnAlDnr+ycx5IJvvHjoj0aY1gsxuuQF0X7ZHVLJAz+KXvzNO1
	 vRQRxQy74VNAJPEvoHBX3QHpYVBr/EJnVNbWde52ALsmUIyYQnCcygvsGvDVQf4xR6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FxOOfpgQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bbe5VBdY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C694606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C694606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FxOOfpgQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bbe5VBdY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASOvb423345
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:10:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=; b=FxOOfpgQ/2rdBc9N
	Y6uv4RUULiCGGJlZQi4uYY4TTsqwF4cTAqgwTvnFsrvBs+C90HhPNlJycxQT6h6R
	eZrfcJdK9gMdYoE9DGDP8Jtw0B1gp9WJpPSnxC5P/8G3jfhZRX7RbzAI2KOgR3im
	RepExwXMbjIzzLmzKCvXVkhqkVyDnbKo+2xkhOlsM9Ee/sOaVrKmYy18mRM1lEZI
	B21hzN1bIzLIF9f2B51noj52RYx56FCDwLNB9qJJ/TGyfdvoypB0x04Cfs5Qgek2
	mudc3naN52TzsmbX8G2rpf6PHXFaApwNfvgP6DaxrTGmzuvglLd27f2dwRZ3ULfm
	4cTuDg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv43ew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:10:27 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-77f133855b9so43251137.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825427; x=1797430227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=;
        b=Bbe5VBdYGRAQ+XSBAiSsN7gMtqBvhu5NfM96FAsOTWdiRcRlh8ndlhyuItoM8pTG/Z
         MuXeYmnW6vSfrsDdisJXBU5lHoMbO8z16lWwKcf99x6q9a/a2L37e0WQB4xIWtg/NLHk
         D07Izq5V9HotKYnAw2x826O574sthtTSSu4sLyff+0qFDz3BP163LxnCd40lVWrg8oQK
         B+8LSvwmDytrBsL+oEq4zhYRk0dOLIW8EnrB4Tb6xkNIy5XElkeetNrvCmRU0QkmLDYG
         J0avco7PYc4umj2WrB6Go3VQSz7+tsFneHZuQ7RRcMJyPYQ4UxaUCYzlQKOxBfnvr/sG
         y1Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825427; x=1797430227;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=;
        b=R1VATtQUKsOHVh0b6tCYDY3wbxcr9L2FzF0BQr1NEm/Hx7H/5aK0Wc1zFm93CzTMFk
         YFDdG/6iqFKM33JCZHp5XLO+YJ7dK8XmFWhPP6aILLjdubVmOFjdHYB3pAqnCPqpASbd
         AJ7bg7VYjSjQ0lm0vE7vsCIHtbFaIpk0qFfm6/p3kGWR89Xo4CFOhpbLc8oK4rdTTC6H
         StUes1rrzWa2VyUtsLjXvckkGmpZg5qtrcGQsgVvILDdSm5uieG4DiboLL1zAqxR//Qp
         c78VcLrA+9oCtlWu09Tuo1VgMs5DWeDiKEbkxVv0iXJBbWsUzYbahP6Kp7BXvecV/N/W
         OjDw==
X-Forwarded-Encrypted: i=1; AL+hErG5jsOaKr6q1bk24LCZHm44BLiQFNK2dGMKJmJWSEzH4fDtjRBcEPfnmPLSqHWHX35HEBD9dKFfI94ghLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGedeeKzykM/72BLgh/ueFyReaqH9Pvu6DWlI/G8vxTB+uRTsj/
	2QBpqRO4kh1rbTNCdzbshFktRU1ZnlR5gtCNxF5zH3UdDnbZJ/vEZrkpO6la92LdmWP9ZNbzSnP
	reGlCYxPBSeyFQIZr28clnEKlgPLoWoo2SSFmF05z1JkxuQKa8oISNxcbx2DBUJLEgwfTWC2Efm
	M=
X-Gm-Gg: AZFdTZdG5uKppPsWWGphOYBQ+2h2CLs26/0J80cwBxUXbqVZk0yx+jUQ/NyYB2zjP6G
	XT1uJ0WmWkEkJgLCWye9qPqz6XWWbjDh1FvsNtJ2ADxRc7OxAuRrx7upeK/R3HzRJX4rfX1urxz
	O3/pCJqTacqY+ObPCploo3D7PzRhsKUYp4N+gEXN3nc+q0NMrh7iOqsIlemzMRvaSOx9dE2lqOT
	6MACRlZwHPjvKXUrq9bk3kPk4WugFufZY7NK3FVm9Qeqeg4eRn0tkdHkjS14JaFfNB9R6Nu/jhH
	Pa307tzTaI5oWF5LjBAFR2iouLCKjfszdsHEzQAfwSBlyu7YYm2uzYunQSB+bqpBm19idDT/+g/
	Lgzy7kKT5gaOvkqnPpK/GlI/lFA2gSxGTx29+4AqaoMmZnrGRbRxzBWZpwbF5TdjWtxqxgA==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr557299e0c.2.1796825426573;
        Wed, 09 Dec 2026 06:10:26 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr557239e0c.2.1796825426052;
        Wed, 09 Dec 2026 06:10:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c11437sm83284066b.53.2026.12.09.06.10.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:10:25 -0800 (PST)
Message-ID: <401a7b81-8ac0-4be6-84d5-5011ef35cb16@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:10:22 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm8350: Add Xiaomi MIX 4
To: alex.andries.aa@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-0-4711c4fec4bd@gmail.com>
 <20261129-upstream-sm8350-xiaomi-odin-v1-v1-2-4711c4fec4bd@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-2-4711c4fec4bd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: U93QDq76_K4HA4mpJdVz8IP_gw_wAsUw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX/wX27sz569AJ
 uENDup+XFESVIiO+g0xytpN2TFYO0M7B9oyw2C1aK4M56xiWhukSr+ZAtYBtlV4n9mowfjDDGJu
 62R5pQL4URicCYeYUUuS4s7mSMtSvxQoJ5OfRY2iufMXwvcwsCRUJDYQjMBJKgj8BhX43tdExyj
 JdlZQ6YBzJbDYbTXe1uH5TYv/P0q3IAoLn2RJsbnuEzF0vLdCj2eR2XjTOC7i3p4lJPsYXfTjUy
 7vT0NdCk3ZoDdw/ouG597AcHNXBhzlHbk9VwbdsLk61om6gVV33s0GVmVqa4KM2bpxg/M+BVPMg
 4nTOWmlT+Ov1ouEgmbcK0PnmUB9/7Fo7BAeZRDhJcZWUaylQvoN0kF6NlJ2Huw3bqsJT1dPJTL1
 c1gJ472HqgOGVSfh6kVErvseIifJCmcUhx9lvYb4SKYl/pNkzg7S/V4sn84tlSdPmP2+gt//X9f
 k1P53VLOKYv7DvzHY+A==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b196153 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=PNHPhgqjvf9PDK3cpxEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: U93QDq76_K4HA4mpJdVz8IP_gw_wAsUw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX+0EmRXYSaoj+
 aLYOXld2RtqNAvhpZRs8namyIj1LAuvZzhIJTQMw5T8SDOCFZPZWIzQNN1JoJVKIy5eGyv/+/xQ
 3nb36i+gOYqgakNwr0wkG5WQCtA7lXc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053

On 11/29/26 8:17 PM, Alexandru Andrieș via B4 Relay wrote:
> From: Alexandru Andrieș <alex.andries.aa@gmail.com>
> 
> Add initial devicetree support for the Xiaomi MIX 4 (xiaomi,odin),
> a smartphone powered by the Qualcomm Snapdragon 888+ (SM8350) SoC.

[...]

> +&crypto {
> +	status = "disabled";
> +};
> +
> +&cryptobam {
> +	status = "disabled";
> +};

Hm?

[...]


> +&pcie0_port0 {
> +	reset-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;
> +	wake-gpios = <&tlmm 96 GPIO_ACTIVE_LOW>;
> +	aspm-no-l0s;

This smells really bad.. is it necessary?

[...]

> +&pm8350_thermal {
> +	cooling-maps {
> +		map0 {
> +			trip = <&pm8350_trip0>;
> +			cooling-device = <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;

This thermal trip comes from the temperature alarm, which is very
much not what you want to use for throttling - probably something
like a skin temperature sensor/thermistor instead

[...]

> +&rng {
> +	status = "disabled";

Any reason?


> +};
> +
> +&scm {
> +	/delete-property/ sram;
> +};

Likewise?


> +
> +&slpi {
> +	firmware-name = "qcom/sm8350/xiaomi/odin/slpi.mbn";
> +
> +	status = "okay";
> +};
> +
> +&soc {
> +	/*
> +	 * 0x14680000..0x146befff is TZ/HYP XPU-protected OCIMEM on Odin;
> +	 * only 0x146bf000..0x146bffff is HLOS IMEM.
> +	 */
> +	sram@14680000 {
> +		status = "disabled";
> +	};

Yeah that's expected, what's not expected is anything triggering that
at bootup

[...]

> +	wlan_en_state: wlan-en-state {
> +		pins = "gpio64";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		output-low;

Drop output-low, the driver asserts it

[...]

> +&usb_1_dwc3 {
> +	dr_mode = "otg";

This is the default value

> +	usb-role-switch;

This belongs in the SoC DTSI

> +	maximum-speed = "high-speed";
> +	phys = <&usb_1_hsphy>;
> +	phy-names = "usb2-phy";

Is there no superspeed / dp altmode wired up in hw?

Konrad
