Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305888;
	b=jh0R5PGHZzIv8u5oTWw38g7QGbSgWmjOS9zbuD4uxgrIeRdOwcPvDf7macG5ULVTpsW8
	 mp0I7WScZjUZh/hqlHLLK3fxGBegtw2XNmawBq15kHotNBwO9pW8UUPh3decgQw4oAKjt
	 /DcpzPD8ZOygarrV5U+soiEfEriP7WnE39RMyZiO5QEkgomiVInE1T3fT6IsxHjNUx8++
	 guZ4uhhSnBzE/RGAwI8FHzmxcq4yV6Y3QCP1Lom017glmeF1sZx2biEFrgDoHCOaYjqCI
	 62fA/iQ0gqD0njf4upbNjnr/J8USm8P2Jj9tYDv+7wEhFdv+pxm70j+gxOEdMKHVoQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=;
	b=L6Rfh5HIaoKuHg54EuLzkxCpPe2nNU7PHVGQpa1/lH6Blw8aVImBPwTqV+vArAmRrOXn
	 lODb9ieDgP9YqLt8vmwWqO6mZsZu6EZE8BTH2JQ0xMxZxZmE4uBUsNqkE7Vb3Ameps1/j
	 qGx3jIaYF4gN0H+dmuNwo96VZFV8tEFDYuxdCoOL77pC2xMdaZkIyF/l72eOKk9IHYqtU
	 RZB5nfS4ofwgDhJ33TRGnjF3Qurmhca8W/HdnPCkt3ymvJFLIIxB4ZBrtl9qeIs9b5pl1
	 usfVSmQPFlFOOi4EeRhuntxqh0OYQ4ff/4o5S3x8xSgk8NjUrvGa36lI6Hnf5NB9iwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TObB53hF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K22jfGtl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D282606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D282606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TObB53hF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K22jfGtl
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmFWT829132
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:51:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=; b=TObB53hFgU7g79x5
	d50n0+tYMVEaJhpST24cgPXFebkjgb1VLFk4Ncz+s6ufWIxALao0txhJRUhqhF7T
	d4tB/rkbl4O7lA8BJS3NK4c5oyZsASrUiAqPLVGy89Vx+9Gb2z7zO/KGFJWVeiDX
	AUxTQO/szwHQn1yw5ze8mYXWH98KSUIs38m3UsKfjqhOpf6pS3IJhLBARxzRHq+m
	VkhkUYujJlLUYc70nALd63ujjEJxl2JDI5hnVT8FNXc4Ztc47aN/nE+KR1CHFgfT
	BdYDRalTVzpxxckBHvUaCJSutxOGcbXhHHkaX6uADRCa8crfl4Kc6jZhkBNS2WHL
	XJJJZg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhxny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:51:26 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so633960137.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305886; x=1796910686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=;
        b=K22jfGtlbTRwaY5wtb2UP9SlYB50au7vSbJeO5mVcbXtZMT516wc++u51ma1v4YrNn
         OzsrKNIBeYwWlqChdwGzCsucdSSiGaQByjqUy6i5hubLzVhmtggowSSmNZbfOH4YLImh
         NmpSJDAoLmw1Dk0MOHi1Mbo9kJ3gOu3xqAnY5ddrlUGazQrpZfMRBinA/n9UziGbqf68
         UCxFD6vs0ddh14ekd3HLhH65q79ig2NpPPJapUpHd6+JBikvSZ9MgZG0pTgWUa8ivbDU
         FTeO8/xWWPmmyt4Q/PoaXybeppIyX/5mIjhCsZP/HjRkXLfslpDZFO9t0S7Ny+ZzUgtq
         n9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305886; x=1796910686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=;
        b=gZxrLgpiFkt9BdJ/BXFpJ/yQmLlns9FOXBGHhEPYVoS798FD301qYVJgmORvyqN5U3
         HrGo2sxVk2ymmIKDgD/JRS2CuKFHqraVhHskTEnE7vp6T33syq35RpFNSpaU7YusVw8h
         PdM3GLD5bN9auhvQHjuzKQudbWo/ZbkxcuDnC6nE4Ri3PGQxpPWXxwFx4Ao2h8MhuXDn
         OIRjdT9xmY0oKI7lORxaoj9+vzqElEcf07peo6J0NbAdlhaVSnbDyQcFyOQcJxYmyDre
         kgoYXl02c++UI1UCbssAQfEyWZ7k2EV95Pl9Wm1lGydMQ8nY668CrS734KWHE3Cf0qj6
         1gXg==
X-Forwarded-Encrypted: i=1; AL+hErGQNval/u/do/9dabApB5XqURwL8mTXCafdt4npNtJzZnlptxKHcFBn0IVPD/JoTQKPcAiGPvf1P7YswLg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DXnyLmYRxBBSsXwQsa6fzW5olNCnDHkZuxi852olyI5igd09I
	vgur4xogPVuh03NWDKSbb+BfqX7L+4hb5hUH8gUF+5fdMyZHLbKIPPht+Gbu22SsZ6rR4ithdWo
	aMTUS3Cf3zKfSgiMt26orKoOieP9Rs9rA2LTUc49BAQrW8lypP06xQ8uaNp1672CPgJM=
X-Gm-Gg: AZFdTZd3QAiJED2hb1h5oKD9PzpwckqbZ7lwYfJR9JtyF092Mqipe8Q4S2IHfXVW7Bd
	I0W2ipSB0FxFZKSK7H3qIB6q2PvOGJjTMHcg8HDezEk2Ztx2X6CcBSXu/gET3RejnMJaIN6uMek
	2tzzNk+XIHiIZLsTyxkr6GNwv7eO9u3n89RB8rqKANYv6eGbXc0wihfQQuFfEntaKNQFrLwDUGs
	jyx93GrjQ9aeX5tjXK20LIf0MDV79rcnEEKW1sgpnwSbXp5m1xyYZhi+9qChWczxE0Cztxy7LCm
	d+IJFi7IQcoQDYV1eWA2v1PhB/sq31+2iATZkZ0p5qzgc9lTF+FrDb6z0d4Nubz4c5uJfmBbJ/N
	aqAXdzU9jbqSbYwffvKdOegx2BnSOi8dxbTb4K0JrlJFKcwfRSxey9/afQ7/V/SRzcphLJQ==
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7dad8af9edcmr1006905137.0.1796305885510;
        Thu, 03 Dec 2026 05:51:25 -0800 (PST)
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7dad8af9edcmr1006861137.0.1796305884934;
        Thu, 03 Dec 2026 05:51:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm17415239a12.1.2026.12.03.05.51.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:51:24 -0800 (PST)
Message-ID: <0ba83394-30f2-4b1c-b13c-725b7ff3a4ac@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:51:20 +0100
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
Subject: Re: [PATCH 4/6] arm64: dts: qcom: Add sm6115-motorola-common
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Michael McAllister <me@michaelmcallister.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht,
        linux-kernel@vger.kernel.org
References: <20261109221453.658316-1-val@packett.cool>
 <20261109221453.658316-5-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261109221453.658316-5-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX28sizAMRd+Ej
 3O5PNd9uRFla/uCXw/mn3IFE4B986nb2XZgea96oqTBzJeHVkRBtEx4ww6PbRLKrsLyUuKRJsBe
 Ny48Fsm4jBRzJNcr5OYCZbyJLEN3lG6MGWr6A7BNOzA4+S4zOksPqDPRksch5Z1f50yi2kkZopl
 ENsIN3e+j4IBMg6+S8r6ZFAQkKjYUBncHYRbrUMRX6zuuRwS7TlG+2s9T1DtkeyVJxHfR1N3W1d
 VcYAlV5u3505AiF9BGQFgn00labgHZ1LkUjbCwJTYZqd5GBnlE7YBc3qUvD1OJ9zDnmbB1DtZz8
 hAkOibBivcKtzYywKbtUfZKOXeSDdYvLYWuGDrN7rviCSnwUdlii9NL4VWHdl1uGjmSkmwhVZzr
 z9uxIeLpWuk4SR3mOYTfl0KXriQVRYnABhn5ganZpBFdjQZqJm0g9UJi4R7jsF23Whu/jDj7vlM
 f+qSElBiItyopciSl6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXyp7Goyq8Owfy
 SFrsyUYqaqhRyxqfYMH9Srm3Hq2c2XnbWIEyd70r/YDngDD6wO7Nm9qTyAbdJA6J7sri5SRswSd
 y7Umi/sXPOjZ8f27+fjiKbVNKB9SnyY=
X-Proofpoint-GUID: wkqrKrutg-X__056b9pyQKILkTrbvsHF
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b1173de cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=_tmC5YKXEwceYwCrx_gA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: wkqrKrutg-X__056b9pyQKILkTrbvsHF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/9/26 11:14 PM, Val Packett wrote:
> Add the shared dtsi for sm6115/sm4250-based Motorola smartphones,
> with support for:
> 
> * Simple framebuffer from bootloader
> * Power, volume, and assistant buttons (PMI632)
> * Charging LED, haptics/vibrator (PMI632)
> * USB Type-C with dual-role USB 2.0 (PMI632)
> * eMMC onboard storage and microSD card slot
> * Wi-Fi, Bluetooth (WCN3990)
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

[...]

> +	chosen {
> +		#address-cells = <2>;
> +		#size-cells = <2>;
> +		ranges;
> +
> +		framebuffer0: framebuffer@5c000000 {
> +			compatible = "simple-framebuffer";
> +			memory-region = <&cont_splash_memory>;
> +			width = <720>;
> +			height = <1600>;
> +			stride = <(720 * 4)>;
> +			format = "a8r8g8b8";
> +
> +			clocks = <&gcc GCC_DISP_AHB_CLK>,
> +				 <&gcc GCC_DISP_HF_AXI_CLK>;
> +			vddio-supply = <&vreg_l9a>;

Please build-test the patches!

[...]

> +&pmi632_vbus {
> +	regulator-min-microamp = <500000>;
> +	regulator-max-microamp = <1000000>;
> +	status = "okay";

Let's keep a \n before status, uniformly

[...]

> +&sdc2_state_off {
> +	cd-pins {
> +		pins = "gpio88";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +};
> +
> +&sdc2_state_on {
> +	cd-pins {
> +		pins = "gpio88";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		/* This is odd, but it only works with pull *up* and ACTIVE_HIGH */
> +		bias-pull-up;

Have you tried pull-down?

[...]

> +&uart3 {
> +	status = "okay";
> +
> +	interrupts-extended = <&intc GIC_SPI 330 IRQ_TYPE_LEVEL_HIGH>,
> +				<&tlmm 11 IRQ_TYPE_EDGE_FALLING>;

Please align the '<'s

[...]

> +&usb {
> +	status = "okay";

status last, please

Konrad
