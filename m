Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211101;
	b=2kbdRO7QWZhv0HOLtCtmKZlRwRZrPwK+vJqmuMIPGMBMM3NlVSfjGEXJ1DfWwXYmCHWi
	 NWZvET+Zkle7qW6tl0x0/NRNMGM8G3TXGxJFbcVN0gBa3mHWXCUabFVk5YUGTOZE09V2m
	 PWE/K6LHJuCspOkOIhDvHVsScDWzMRn9WSap4EEbpvyjaack6B4XLeiqFCfm/CV1V97XJ
	 Ru+DnfbiillTOqFjhpieh1Iyy9CW5Lz3BYwUhUExpwxDe/svLbXsiwFrzbpU2/gUd06Nm
	 a1gbdbGAqkjwts3jDpsN5wuWD6dGZtTFv8E+Bao69WAl+0vJSU8WXZC247u0JFZ9ykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=;
	b=Kz7h109MGfBMFsVJ9KjxYxBLPUGaZlo0qoItJaXQ3ctawbohbROGWsBMtNw2/E4py2hK
	 5MnyiOSz0I2lK4KKk5vrfca50H/bkvm9STbOMM4VfmnRWIRwaSX7ihEjUpW4/G13zMwV6
	 P5xqOi588nKVue8nSysAqRRmA+n8QMb1T4VGiIcKXxR2ztuxjWHaaPlKZ5/IsnfHaQ+ww
	 e0wh9kAAdFCvsYrXDm/zHX3mxoi1DqizyHvfBkzp92EFPGzVLsf8glCjAhnHgbl/CL1v/
	 GmjjJz5Vyvm2l1IEV2tGZ0h9pjDmkMr9mJhQNDNTRdf1yJQlXi8/e46OkSP/k7t2HLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQQXzTds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8y6ehml;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE27606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQQXzTds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8y6ehml
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B54uB2143984
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=; b=DQQXzTdsCjTit/RG
	ysiOLOYm3wQmus/vhuhW8gqKNuykKnO8uLE2vQUFWh1cZhjLin/fpshNuOZHVTuM
	ekXrMFUXQQogYIS5MwRIHEsRrXqCY1B5VLtB4vSpZhrlCz1Iiw6eL1HMHMdtxPYQ
	VoMD345crOK6kgeMo3NJ8H2Yd5vCzBQX014mpOM4oSsFMU78f8bP6ANUxJ5/TKM8
	PGFJjV++w4XUemAhuYz3gCfjDEt9WqdZ6jxZY6iN4KuDDQwgM55tfe9xYP8TeK/V
	BVBvumxNrlqPBTsVLTl8awXczJWT+LxzrPbvKD/mnBq+ukRjPsHzjq5M4AonDPE4
	XQHs5A==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56g2pf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:31:39 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc781089b9so462087137.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211099; x=1796815899; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=;
        b=A8y6ehmlM+yjBqKVZu7rWFYKQc6+f6onanr9WgPkueEH9HBtv4sJ/vHkfwTIqqgJiI
         9VYb+RfJMwCZIiygy3XZ5SJehW/nUp2heX6tTeVDZT5FMmMeJN2OidbfHQWsG4u3kdsE
         9rUsTX8lCCziWY5v1szbp1IaAtwvoIXODwJtiB78Y9bB15N89Nn0pnIPwsaEKDltBxbt
         HoGRhKq6pogpuowhg5H1pufZF6goPuP0ajJb4qpq5Uo3QpFodVkbvR7YZl4HDF1ga2yC
         kTZSn98yc9lhNuuWvgFu0KmIyoGRlf25wGuJ3Htrvr22NwDGpJBOlzdv4kjzGG0jAACl
         v3tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211099; x=1796815899;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=;
        b=Lkv2w8qF+55E9qyehqOM142kGYy++vcj/y/pWOp2u+sfi6DCly6Tc2Bm8qKAB0Ybvz
         KfqaqUQuMA8EbSoyYJY4DqRX6bwzx4m3NtdIKB+wxK9GPfWuI0yKXC9O1OYG1ckUu2wR
         XvhH4FlbUqG31m1vgy/Q/zfYA8TSvPCg7zhQ04/OnVwwwgXiqGF6LFwIqVbOawpAQFaI
         dviVzZW5IZnmCDt4RvL8EQHP5yOJRde/spkXEp4/cTsljCYuyc3r0peqv1TnI7/Gxt3h
         lIqWWuiF9PeUtHbKffgkUkxl+mydjadDfvE+TlB53Q/57tMb+Ubh2RK5/0fWiHrdaPMG
         5GSw==
X-Forwarded-Encrypted: i=1; AL+hErEGviXV+7bz7vnLHjXVGafKJwhG+TrUugHmj/gGynrxjOOR2mGLokOZUZ74lN2J8XMh1m/3qepfx2/oe+w=@vger.kernel.org
X-Gm-Message-State: APuU4Z85JPQ6H2BT8caSrHH8+7nTtwJ8lR/S7RBNDWmruyNT4d8own6o
	M6KeJ3nQbrjOl5FhaT7tUHjrjcHDUkRm3Frk81cCJnRsRsEb2ic0dhAiT/tBsaxwEfoGROfyicD
	rSy/9JitgicQ6QVc0zGUduPYFO1n9Bxh9o5eEGAwBT2oOTGJolR78CMEHktToWCo3/xqyhl1YNS
	0=
X-Gm-Gg: AZFdTZdn0YYuaj2IO8ePW59oYfOUnCI494QYTsl8YT18UvH0PUaxZvixXhVSOd22Hee
	jA8mCDqyNEOG1L1nJJbvACJ0xDwo1kjspCIfj9bHMvZA3xG1g389rRz5ryU/xo25Iw914/2BwiD
	s2yrlgRU1wseIrO6h2KkWh4D9zezUmtBukCT2lCCPPWMsWF8oVUuvO2e8VmmdqrG8gS+enWv6a1
	jQXlxYzZkFDr1y045rqw33D2Oktt7dGLc1Lvav8i7Rb6svwr3Y1PEK7yQpYf+j18pkvrZcSFoq3
	nWOhZDI8V5wzjs0GeU4UD1NSYtUkkuUabaJlo8Z+AAMdxy4bNzImxeI+/VPU17GcP6ukik1Z+Kn
	O71teUpeVumHwG1mnN71PNN/ZHcr0cCClWYnT9sOW/sGY8t71gX8XB64xg0Lvp+VGKMX/gQ==
X-Received: by 2002:a05:6122:1250:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5effaf96dc1mr3424251e0c.4.1796211099023;
        Wed, 02 Dec 2026 03:31:39 -0800 (PST)
X-Received: by 2002:a05:6122:1250:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5effaf96dc1mr3424211e0c.4.1796211098479;
        Wed, 02 Dec 2026 03:31:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm418986566b.52.2026.12.02.03.31.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:31:37 -0800 (PST)
Message-ID: <d7d22aae-8bf7-4f52-9485-935a23f83c7a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:31:35 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: add ASUS Vivobook S16 S3607QA
 (X1P42100)
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261120201127.90969-1-ingo.kubbilun@gmail.com>
 <20261120201127.90969-3-ingo.kubbilun@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120201127.90969-3-ingo.kubbilun@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX93NBxayh9ddq
 tePWsxZqkGAYPtO29rXrhPfVY5dMl/mIg9dQqtnRvHnGD1y5GoXT8AkqtoDoLMp4KAMOYtsDxH6
 o761q9sC7alhmnwr9s1aMenAeq+Ka/2jdSAPnDLivKoc09H0Ko0jbJXxwj6/nJDZelbwhVgoIl1
 G5fNBxqdJWbgBnodsV4gWqpDXadgeP6O0wa6AYXCrGuiCawDFUsFurZvpKGQq7DkBcNMOjHSIR/
 Do0H8qqjf7p6HYI6T4AGruQJzpVc50PG/Z7ae1CXvYSaO6Ci1tJNc3rg1Z91lPhdnCc6O41OjpI
 2y40E1HsEs5n7ziBkxkv9atsbHR6+uyEms5GAK4lEBNS0FLpLU1ZUc/fIECuOTz3jBBEEZmWBVk
 M80KDvNF7ZOlzwwDRxwLjbTSYGPggJTFfacQ0BsAbfU6/A9GFwx762v8PPwp7SvJZ6iJ6EwuoOZ
 2M+NVFsrde8paTMtGsA==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b10019b cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=xjA7lJlrT2f6JzBKt_8A:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: EiAz78HkYi41YysyI7-yB6fjFf08pBsC
X-Proofpoint-ORIG-GUID: EiAz78HkYi41YysyI7-yB6fjFf08pBsC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX/tgmbE1F+NRK
 MRSvTX2E+FXiO8GJryLGmtmdppi5mZM0fXoGwd9RtedWbpA4oaSSGyOX+PwXNdUg0IW6ZWl03my
 OA0WlEZVJMMvMded7EWR9LKWa0SZZRQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

On 11/20/26 9:10 PM, Ingo A. Kubbilun wrote:
> Add the device tree for the ASUS Vivobook S 16 S3607QA, a 16" laptop
> based on the Snapdragon X X1-26-100 (X1P42100, Purwa): BOE eDP panel
> with PMIC PWM backlight, Adreno X1-45, WCN6855 NFA765 Wi-Fi/BT,
> 2x WSA8845 speakers and a WCD9385 headset codec, NVMe, USB-A, USB-C
> and HDMI.

[...]

> +		/* ACPI ADSP.ADCM.AUCD: TLMM 191 */

Let's remove all the ACPI reference comments


> +	/*
> +	 * TODO: These two regulators are actually part of the removable M.2
> +	 * card and not the CRD mainboard. Need to describe this differently.
> +	 * Functionally it works correctly, because all we need to do is to
> +	 * turn on the actual 3.3V supply above.
> +	 */

There's a binding for that nowadays, see e.g. the Glymur DTs

[...]

> +	/*
> +	 * Topology: qcom/x1e80100/X1P42100-ASUS-Vivobook-S16-tplg.bin
> +	 * (link it to ASUSTeK/zenbook-a14/X1E80100-ASUS-Zenbook-A14-tplg.bin)

Please file a PR to the topology repo for that to be done
automatically and remove this comment

[...]

> +	/* EC @ 0x76 (ACPI UMPC), EC aux @ 0x5b (ACPI SL5B) */

This potentially sounds like drivers/platform/arm64/asus-glymur-ec.c?

[...]

> +&mdss_dp3 {
> +	/delete-property/ #sound-dai-cells;
> +
> +	pinctrl-0 = <&edp0_hpd_default>;
> +	pinctrl-names = "default";
> +
> +	status = "okay";
> +
> +	aux-bus {
> +		/*
> +		 * 16" 2560x1600 IPS LCD. ACPI only carries a generic panel
> +		 * profile (timings from EDID), so use the generic eDP panel.
> +		 */

This is fine, edp-panel will pick up all the data necessary through EDID


> +&tlmm {
> +	gpio-reserved-ranges = <34 2>, /* Unused */
> +			       <44 4>, /* SPI (TPM) */
> +			       <65 1>, /* EC reset */
> +			       <238 1>; /* UFS Reset */
> +
> +	edp_reg_en: edp-reg-en-state {
> +		pins = "gpio70";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +	};
> +
> +	us_euro_hs_sel: us-euro-hs-sel-state {
> +		pins = "gpio68";

Let's keep these sorted by the pin index

> +		function = "gpio";
> +		bias-pull-down;
> +		drive-strength = <2>;
> +	};
> +
> +	wcd_default: wcd-reset-n-active-state {
> +		pins = "gpio191";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +		output-low;

Drop output-foo on TLMM pins, the driver will set the correct state

[...]

> +/*
> + * CPU thermal throttling. hamoa.dtsi only has 115 C critical trips for the
> + * CPU zones, so under sustained load (e.g. make -j8) the SoC ran into the
> + * hardware/EC protection and powered off abruptly. Add a passive trip at
> + * 90 C that lets the thermal core reduce the cluster frequency (scmi-cpufreq
> + * cooling devices), like the GPU zones already do at 95 C.
> + */
> +&{/thermal-zones/cpu0-0-top-thermal} {

This is the worst way to reference nodes. Add a label and refer to
it directly.

Konrad
