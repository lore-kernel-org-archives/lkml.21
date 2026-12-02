Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209017;
	b=BaPp+7bAuyA1ECHMqXEx7YOTa5gb+wenRXjrCI9Zcsk3IYN7fsIs+0sagsmBqfL/uXrp
	 RSvu8rs5VYNZgvom/ujSkagFb1GIi2Rib6udM6srwQcAWBHs+Z3ZeBdK2HfyIXBl49nE9
	 QFAduP1x4XyNCboA+KF8gXokdLDwanuCfBxdikqGSTEu/nddcRG18zR+CKBBE0YgnO4SH
	 YzGlNk61FmyNyMwKJaRjU1LqOicO/1J0Gz0EG5xsIa6rtl8ihkCBWwxwAAd8Ub4BzNsPp
	 zj7jbik0fNlJa6uUzyLYRdSMY+tmp4tPzpiiadsV/alr0lE3E1bFjtjgaRlDSg1S24w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3/ONLzxLqOA+G8XRo0ttoTODXFsuOM6iAdK3TAV6+4c=;
	b=hdx26gWdA+sa18xnlSiTOskX6b/iZ10kXpq24JiOS6rR3VxFWKuR9MUWJYwnDFJvqPJ8
	 m4MZYCI2mc1h0Hcn3cIlE4wYPDdgG77Ut3Hfs3D67a9Ccce1bfBRfdstc1RaiYPSsV+e0
	 vashg/1Xs+cSb8dGe5y7MdcCbz6l623hB7fJ4+aYW3AZp9yLB7Mk0R3KRPrWcfa+YTr+4
	 d7P4rqDJgDrgcSFTNgjuZiccbEh4Z2TBt+juhJZBkZwBbWs0podZPrVF5waoEpcyADJJy
	 dhaflTBlRRE49p5Zy25y1OxXL+3CvAZrkH6+7JDUEfWz/RZEpXtPjMpjtBj4lijffGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qeNDdCX+;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615F8606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615F8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qeNDdCX+
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ab1bb9666aso9591691fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209015; x=1796813815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3/ONLzxLqOA+G8XRo0ttoTODXFsuOM6iAdK3TAV6+4c=;
        b=qeNDdCX+4DSiQSbTtbOlFjMxS+QTNk5jFyvahqoUqjzKwmnBS7TCsvOdwmUwAhdhfn
         H5DZvJOWWWWadfpf9D3cnwhjvZvz/hhQw9ql6lgY+jOz56BGIOnvqvc/vNoQykDtwwap
         FLYK37eikr8dgG+K36gsnyZ5WSsHt+l/1rsrj7tLt5xyiIZeQcL03L49CCEuei5bJnOF
         mkg4XneY4nk3mHWE2FOiSmoXcQrfP93hjRuleKFbIYOPQeFCnZt7LKXBfWY2Ez5kekwr
         LID+5RnJNfCXCrwqqB5Zsrm5QQgBnW1c8Jz0jZE4FkIEl4wLyL1l3fbINf2jPOFuRNBs
         rSdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209015; x=1796813815;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/ONLzxLqOA+G8XRo0ttoTODXFsuOM6iAdK3TAV6+4c=;
        b=bgTHw2qZEVtIou3Z12EN+oBBtOgb4VqFQh23PHHOLy8zr5GBI3T1LRvCazn1A0BGqS
         Jfn8+uDcYZjzrIklmXGlX3/23wRA+Xe7dSpeS6N2fwRz3y6TjFlK/u1dFYFnGU2nHO+t
         E0xFwVLY3c42dkZ3XaNRM3e4i9BK7tU+aWbjkF9RAwdwFeYV5DCHJcv6mmldwzvMX4ts
         yDFbhZxf7OzULBddL+xZGUMDzuG0NfTVZD+CwjvVeq4bUnqsE5u3/ej5iNwm5e4WOPz+
         60pW/8oarCGcQLSpoIFWH9VDSjapDPTBi2nrJm7ld48NVRTK4cjAlwljPvHmADnEmhk7
         GZ5w==
X-Forwarded-Encrypted: i=1; AL+hErFttRU5ZtRPlE6RGzAwMFgMyLdbrmXDerWsJLjzr+Dily02P7UmJcwQJa94YnZniHV4+VX9ICajto1iKiY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8y2KL2fRBOiY63m4dNl1vI2DFIZTEpG/mj6flRYzLpKttMLMRv
	SkaIUFc9i/dngznoE+qxzMpS3p/2ykcVgaNINKdRLn7lIYDVpT1LlEHqBvU3noCzpbs=
X-Gm-Gg: AZFdTZdxdoqItiF8afp2D2xOkthvyjesX6ySQzKBwRU45SQt9M1Kl25Z4t7JyyD6I0V
	/bEe15nt1ULswaTWWxyyGiJW0BaMQz88yemZKo8rgAx0vGzP7OjT3oI8dhSzseT2Yujq+HAGats
	RjM+CIkoNZoFa352q3p9wGWHdY16FQrBnaK0Xx2ojyLQzL1tbdSkGU16d6pEckV2gs/5ycVDIoS
	GrG1eyajC0F02fFxfvvslBi//Us3QFmrgRA+hqTkwzwVdC/a2KmA7D3iVnNeU9nPiz+sMjCfI1R
	NhYKKFGdPMaZzhlJ8sHabkV7nz8peCYSwoC1WoXeffpq8iMbiDtfYjrS/meogNCIDt55F0EkaCx
	37dPXERBmAnAzSFnEd1e2I6mm7oaXFXX6K6DoU3mt/RSx7JjB3S1QmudM0Lr3PNmMbIc4i7hvCQ
	PWDaWFJ2oYDl3yHRWWDiYS/knYFo61jewqsje3QUQnRKY1EdWVQlppTFmRlrQGwjPCGGnOaFykm
	qAC6d4mptrs9cn2mKsWE4StJ6WHfITKyNlYXEuoCslu7WygGlVc9jM3HHAueAJVW7Po4KOGJEMK
	qzKhnTMyHifj0lY9CJt+oj9ZTggKUS42QzH/z1iI23oqg9r9fAA6B+kaAyDzY9oNsNi4FPbhzGw
	Nf0/Zux1vQRYsmaod9flI1n2g3tc=
X-Received: by 2002:a05:6512:1318:b0:5c0:465:3fc6 with SMTP id 2adb3069b0e04-5c1bc8601a5mr14023727e87.4.1796209015137;
        Wed, 02 Dec 2026 02:56:55 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8056f133sm96221291fa.38.2026.12.02.02.56.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:56:54 -0800 (PST)
Message-ID: <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
Date: Wed, 2 Dec 2026 12:56:53 +0200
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
Subject: Re: [PATCH v8 16/23] arm64: dts: qcom: sm8750-qrd: Enable S5KJN1
 camera sensor
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 QRD board. The S5KJN1
> camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
> connects to CSIPHY3 over a 4-lane D-PHY link.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/sm8750-qrd.dts | 71 +++++++++++++++++++++++++++++++++
>   1 file changed, 71 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
> index 75927e1f7b9ab0316781c64dbcc82d3394c414f6..020652e2b892e5dffaf79bffa139c1f997256f7d 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
> @@ -7,6 +7,7 @@
>   
>   #include <dt-bindings/gpio/gpio.h>
>   #include <dt-bindings/leds/common.h>
> +#include <dt-bindings/media/video-interfaces.h>
>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>   #include "sm8750.dtsi"
>   #include "pm8010.dtsi"
> @@ -858,6 +859,69 @@ vreg_l7n_3p3: ldo7 {
>   	};
>   };
>   
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy3_in_port {
> +	camss_csiphy3_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy3_out_ep>;
> +	};
> +};
> +
> +&cci1 {
> +	status = "okay";
> +};
> +
> +&cci1_i2c0 {
> +	camera@56 {
> +		compatible = "samsung,s5kjn1";
> +		reg = <0x56>;
> +
> +		reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		vdda-supply = <&vreg_l4m_2p8>;
> +		vddd-supply = <&vreg_l2m_1p056>;
> +		vddio-supply = <&vreg_l5m_1p8>;
> +
> +		port {
> +			s5kjn1_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

Drop 'data-lanes' property, the sensor does not support any other configuration.

> +				link-frequencies = /bits/ 64 <700000000>;
> +				remote-endpoint = <&csiphy3_in_ep>;
> +			};
> +		};
> +	};
> +};
> +
> +&csiphy3 {
> +	vdda-0p9-supply = <&vreg_l1f_0p88>;
> +	vdda-1p2-supply = <&vreg_l3g_1p2>;
> +
> +	status = "okay";
> +};
> +
> +&csiphy3_in_port {
> +	csiphy3_in_ep: endpoint {
> +		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&s5kjn1_out_ep>;
> +	};
> +};
> +
> +&csiphy3_out_port {
> +	csiphy3_out_ep: endpoint {
> +		remote-endpoint = <&camss_csiphy3_in_ep>;
> +	};
> +};
> +
>   &gpu {
>   	status = "okay";
>   };
> @@ -1081,6 +1145,13 @@ &tlmm {
>   	/* reserved for secure world */
>   	gpio-reserved-ranges = <36 4>, <74 1>;
>   
> +	cam3_reset_default: cam3-reset-default-state {
> +		pins = "gpio109";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
>   	sdc2_card_det_n: sd-card-det-n-state {
>   		pins = "gpio55";
>   		function = "gpio";
> 

-- 
Best wishes,
Vladimir
