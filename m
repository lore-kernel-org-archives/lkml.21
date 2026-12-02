Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210310;
	b=OQ2SquiCBIKMftfpfrFZjKSI49aKpssMOvV6D68tMvZ+dIq2mu6WCTV5HJpOLFpXNtuX
	 TuhbDUWYlQUWSVap1PAwLJBuRwD/oOmZb5iughOWmJrdasEuB0EIocUec1bSAvHtT9gr/
	 1l1aGSRpYJEpKHUWB6qxj4LNkrGAFkFYyaonYYo8iFidcmUC1JxBTnWur5jXxdAIMO/Kh
	 ObimAQyF9q8jkUukioA0bCLN+SdV4XwYST1ZDYKRJgiNaOai8K2PwxBmOiscw46bZ663p
	 uDojuqaW0fdmShiL1jKVh2jjaJekdU2/w8hP2SfKaZZ/7+W7m6iZpLJBbiKgsjpGH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
	b=2UBMyfL7wxUpcfZjgtquBNtSMlxg8p8NQHeSaDbuBg8lQlHkz+Hjkl2Ma+dOT2kwVjG9
	 q+DfU/NXHFvEbBdkgSPfgHzvP23oaWd12CjP5m0FcJNQLri4WCz/eOOSbfxarBHhvIzRv
	 hS7HvZArTfgxImx+C+ziF1sXSyH56ktgJ5BAS6h0cr4FeU7G846fiENcpyL9o8C1OBKPM
	 neSi09XzMSx/nK0i9/llHoADp7t5wnAohIRZ6T6AE/dfPQz4wweDKypoAZPQYTIPzKvjD
	 rkMossnP22tSo/2aRxmbNqLo+TMzQCgh8diD8Nuai0SzPhaQb+HghNFsV989RZuBw4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Lsv14/L/";
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F196C606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F196C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Lsv14/L/
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso1096988e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796210308; x=1796815108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
        b=Lsv14/L/c86s76EIhEOB2CloKZFDQHQnfej3N+dLrTg7VQ4rXtpKa9eQWITk+k0QnB
         +ziBYSpzSTJoUOiKs90x6fMxdQytYJgz/kabXggrQdZdFPIZA/j0mx6wxvPygFc/CnsK
         wJ87O4NW7LFP7ibucxmNiTvtCGX+fplGbK3IOH7VFZdeSly1GFI7b/b2TwkQERlLkX+i
         2/n5tNxFxCiyijLLBVkzn7r3+8OQnu9tVlfLaWWTW170tql0MlN3DVyCMkfsfKP2RCau
         1C5MjNlBZ2a5eard8MglnClmtFXX80+MYJHJ8/2GAr9DgZ26Jbb+1gFr+Glg5tFEx4NL
         OsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210308; x=1796815108;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
        b=qxZdZUXgwM5V5F+jB2XVrfuQb0hM1GiqPzBK8SDXM95f/XrY9fRWZOWv0EeJTaM9BI
         UP/H8+HLlR/6U+tLM+9pg6EpBNiHSe2YrNqE8Lln8pjkz93SRnJvGBfQJBCpNxYPxWQq
         Dg0PukIAGk1SAP4HNZei9w4pkv1hcr1rQ4muBAzaYKdjxhE+vDh/GwWgeqcZKpWri4Qr
         IA6WfUOU/k1mgEl/qZPX28TA1Ef9RWY7npKAcwcgGFnXiqjUo6DfMl89BNu7zKBWCGfJ
         mWHPrXRFIPbT/gdxzf9Mf+zSSl5EnWRP5QOaMcv8pZZpfGytZBJkjLjgZiVgmXJ+khNJ
         VAMA==
X-Forwarded-Encrypted: i=1; AL+hErE7P4uzuU5lh0D/vGtlFPgOkwYW4tXxzjtJfIdVhSBerN1hO6/Yt0u5DZNMJdvlioOSzjinSQ6jdSBedBE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SV6K1xRlr4+14AeyLGVRdDAGA4BKwQoj1WX3ordvob5jZOHSj
	PWaDiUeMBqawjeb++kD0gTWi3n+Jp+odiPjl4oUaOaYTHi8n5vXgOyxtwtOPis2r3QI=
X-Gm-Gg: AZFdTZf2UCsIrRTTfMPI2uUnJxubcUjIfnkDM1ACng68oFt1M594FfS0b0jGv+FEYfn
	J3ji4f2xeulqhusPH1k9QnI/lvR0mbQLf1BJd1JoRIhCUHggi6hOqmQtlrduLghzBRzBXdJ7ASa
	H/PL40a07qK2dyJr7TARZDulmzTnuGOi0oKNCH42DHSe3r7SWd+6sLh/BLXNnz7nL0BFcjFeaUH
	LLDouuOER84EGgNgfqqa1nacT9/6c+EKi2wve9Tva7T9I3eGiaylo1hne+Q4Ha1HmGrYu80+Wpv
	oo7uuchYz0N0Ylgj2v7Y/JDJw6zibsRoR69RjbOuW4TAjWCptf4e6GzmhBEaQfZ9YqjNzl+hiIA
	PbiUoXvPhsaKVJb6GcgNbrGuoFTsVBneMLi2ezhAorz7rYbUxWHsEdoEH001xPGuQ9Ypcg/+pc3
	uVUmnnWOTE2RRhZ+5oDj0YjTtWFqAzE8hcGkmCQiaRY/IiZsiGmR2hcekoJO16ogAZULEbnR01a
	Pkx5qNgAYPAsTTOGOOExZgM8lG5pNGNxwXVHgXusVEl0Sbg35lxyIhGdgLRX7VOl46r08eRayGC
	b/Bhy16nGdS8H9xV10v98ekEunemujsjMb0PYRI4BkSv0NFMEUgZ7bGLhvmgu/qCmiwZf5DLh0c
	V/3DDaJQ=
X-Received: by 2002:a05:6512:1151:b0:5c0:62:7fc3 with SMTP id 2adb3069b0e04-5c1bc7ceb5fmr16920843e87.5.1796210308110;
        Wed, 02 Dec 2026 03:18:28 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf33a96sm9868484e87.11.2026.12.02.03.18.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:18:27 -0800 (PST)
Message-ID: <da7b88c6-8102-487f-a5b7-8cb83f0995b9@linaro.org>
Date: Wed, 2 Dec 2026 13:18:26 +0200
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
Subject: Re: [PATCH v8 22/23] arm64: dts: qcom: eliza-mtp: Enable rear camera
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>,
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
 <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Enable the rear camera on the Eliza MTP: a Samsung S5KJN1 on CCI1 I2C
> bus 0, connected to CSIPHY2 over four data lanes. The sensor takes MCLK2
> at 24 MHz, is powered from the PM8010 regulators added in the previous
> patch and is reset through GPIO125.
> 
> Also enable CAMSS, CSIPHY2 and CCI1.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/eliza-mtp.dts | 71 ++++++++++++++++++++++++++++++++++
>   1 file changed, 71 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> index af7450fa2020d29a4ce98eb958dabd0cd8c61860..c0d3e67b66a75200b7b390fe7a2457a42573d3a6 100644
> --- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> @@ -6,6 +6,7 @@
>   /dts-v1/;
>   
>   #include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
>   #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>   #include "eliza.dtsi"
> @@ -538,6 +539,69 @@ vreg_l7n: ldo7 {
>   	};
>   };
>   
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy2_in_port {
> +	camss_csiphy2_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy2_out_ep>;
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
> +		reset-gpios = <&tlmm 125 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk2_default &cam2_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		vdda-supply = <&vreg_l4m>;
> +		vddd-supply = <&vreg_l2m>;
> +		vddio-supply = <&vreg_l5n>;
> +
> +		port {
> +			s5kjn1_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

The same thing about the sensor, 'data-lanes' property is fixed, which makes
its description redundant.

-- 
Best wishes,
Vladimir
