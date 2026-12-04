Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414146;
	b=vJag3qvoBG/uApRVVS+j+GQXW1KUUvFX7rUpeFyPKbkX+KoA7RHYVaEkQrHRGEvWejgy
	 mQat7pjbgx0OV1iCImGMgJzRZV1SNzQAuS+VKG9dSvTiJ5N1sZ+hK6M09EEgin1qCJvQ9
	 HROv5y31NbDZCYSmU/D8u3gGHoQaaMzmR8yqtnjCSyFygcOlqhND07pIIHwWJMvEfTME4
	 0KvUvJdjE947uJ/5ch+pI1TAhPabg0BBv3H/5notIxTADpi7DsNpp/uvKj6Y/ZgG0vjYo
	 jlKoo4lrzHxkgBw8GkS+TxN7wiGAllbTKKrG0940IIPHuX0HAIy+xG5Bj2gDG3v7PSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414146;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MjFY+f1GIlyqnmi8bVjStz53SC8YtMK/Bwa3Vzwkj2I=;
	b=x5894wr3hmDiyMyYJ+s9/tDsHEUlJw0u2YELSkVXtbcbvTiyi6PeXGppCg2rF6WPQlTs
	 mxyzQq+3CPY58O+i76TEwRPR5Eg9Mo897u2IZ/gOYtuBW4HcVRNdlMjp5SPvBM2u2Cvyz
	 bGGzZzE6+TtjUu4NvKnAxHLeiAu+04lpzSMf9tH46kd+Q0dJw422MB954/Q2wiaYdu1QB
	 XgiA5ym4lLXRTH033FGrOYy9glSnYHnW/XiWLFwXpoue5bmf3h0di3UMlACZfgnQ2OtLy
	 ZY/QbseU5NOfdkmXRJ51STvqi3MfF4CEQVSfxvgWrmz7TmECGDA9KF934Z0MAevClpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlACelwr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5192606A332;
	Fri,  4 Dec 2026 19:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlACelwr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7291F0093B;
	Fri,  4 Dec 2026 19:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414146;
	bh=MjFY+f1GIlyqnmi8bVjStz53SC8YtMK/Bwa3Vzwkj2I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BlACelwrdQWuKHstSKDYxJmaCD7CpqEhjVIBVT8z31e2W/c7MIi6EFwlXG+Hnl7c8
	 Y9DSXwmqEfraqsHqu7p2YULDlrvOfwekFanaZckpz8y0oekicUvQlvO/F2SvgbHn15
	 dsbQ2nuEEtgoPRODKBD83QztRI13LT1G4nFuAT5VAfJj9wdhmdzKeB14FI1OMpqR1k
	 V24DdDxxByO/WCoS7lBr89oJBekYHDM4iBCAvHwnKNzjxiMtLrG9wMvLM+d4AI/+w6
	 3b8oSl9tsvnMQLte87X4GNNl3/N5lInk1TK0XehUgsPEGbZ7nYp8HTOWzcGtS3wjzV
	 I4za/ixPQgViA==
Date: Fri, 4 Dec 2026 13:55:38 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, mani@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sarthak.garg@oss.qualcomm.com, pradeep.pragallapati@oss.qualcomm.com, 
	nitin.rawat@oss.qualcomm.com, shiraz.hashim@oss.qualcomm.com
Subject: Re: [PATCH V6 2/3] arm64: dts: qcom: monaco-evk: Enable SDHCI for SD
 Card via overlay
Message-ID: <axMafWsx1yK6Wfc1@zenbook>
References: <20261105101955.3732723-1-monish.chunara@oss.qualcomm.com>
 <20261105101955.3732723-3-monish.chunara@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261105101955.3732723-3-monish.chunara@oss.qualcomm.com>

On Thu, Nov 05, 2026 at 03:49:54PM +0530, Monish Chunara wrote:
> The monaco EVK board supports either eMMC or SD-card, but only one can
> be active at a time.
> 

What does that mean?

> Make the base monaco-evk.dtsi storage-agnostic by removing eMMC-specific
> configuration from it. This allows storage media selection to be handled
> through device tree overlays.
> 

Doesn't that imply that eMMC support is now gone?

Regards,
Bjorn

> Introduce an SD card overlay that enables the SD Host Controller
> Interface (SDHCI) for SD-based storage on the monaco EVK board.
> 
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile             |  4 ++
>  .../boot/dts/qcom/monaco-evk-sd-card.dtso     | 72 +++++++++++++++++++
>  arch/arm64/boot/dts/qcom/monaco-evk.dts       | 11 ---
>  3 files changed, 76 insertions(+), 11 deletions(-)
>  create mode 100644 arch/arm64/boot/dts/qcom/monaco-evk-sd-card.dtso
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 88230c4e00ea..1c5b2e95cb9d 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -82,6 +82,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= monaco-ac-evk-ifp-mezzanine.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-el2.dtb
>  monaco-evk-ifp-mezzanine-dtbs	:= monaco-evk.dtb monaco-evk-ifp-mezzanine.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-ifp-mezzanine.dtb
> +
> +monaco-evk-sd-card-dtbs := monaco-evk.dtb monaco-evk-sd-card.dtbo
> +dtb-$(CONFIG_ARCH_QCOM) += monaco-evk-sd-card.dtb
> +
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8216-samsung-fortuna3g.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-acer-a1-724.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-alcatel-idol347.dtb
> diff --git a/arch/arm64/boot/dts/qcom/monaco-evk-sd-card.dtso b/arch/arm64/boot/dts/qcom/monaco-evk-sd-card.dtso
> new file mode 100644
> index 000000000000..bc4ea12587a2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/monaco-evk-sd-card.dtso
> @@ -0,0 +1,72 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +#include <dt-bindings/gpio/gpio.h>
> +
> +/ {
> +        vmmc_sdc: regulator-mmc-sdc {
> +                compatible = "regulator-fixed";
> +
> +                regulator-name = "vmmc_sdc";
> +                regulator-min-microvolt = <2950000>;
> +                regulator-max-microvolt = <2950000>;
> +        };
> +
> +        vreg_sdc: regulator-sdc {
> +		compatible = "regulator-gpio";
> +
> +		regulator-name = "vreg_sdc";
> +		regulator-type = "voltage";
> +		regulator-min-microvolt = <1800000>;
> +		regulator-max-microvolt = <2950000>;
> +
> +		gpios = <&expander1 7 GPIO_ACTIVE_HIGH>;
> +		states = <1800000 1>, <2950000 0>;
> +
> +		startup-delay-us = <100>;
> +        };
> +};
> +
> +&sdhc_1 {
> +	vmmc-supply = <&vmmc_sdc>;
> +	vqmmc-supply = <&vreg_sdc>;
> +
> +	pinctrl-0 = <&sdc1_state_on>, <&sd_cd>;
> +	pinctrl-1 = <&sdc1_state_off>, <&sd_cd>;
> +	pinctrl-names = "default", "sleep";
> +
> +	cap-sd-highspeed;
> +	no-1-8-v;
> +
> +	bus-width = <4>;
> +	cd-gpios = <&tlmm 11 GPIO_ACTIVE_LOW>;
> +	no-mmc;
> +	no-sdio;
> +
> +	status = "okay";
> +};
> +
> +&sdhc1_opp_table {
> +	opp-100000000 {
> +		opp-hz = /bits/ 64 <100000000>;
> +		required-opps = <&rpmhpd_opp_low_svs>;
> +	};
> +
> +	opp-202000000 {
> +		opp-hz = /bits/ 64 <202000000>;
> +		required-opps = <&rpmhpd_opp_svs_l1>;
> +	};
> +};
> +
> +&tlmm {
> +        sd_cd: sd-cd-state {
> +                pins = "gpio11";
> +                function = "gpio";
> +                bias-pull-up;
> +        };
> +};
> diff --git a/arch/arm64/boot/dts/qcom/monaco-evk.dts b/arch/arm64/boot/dts/qcom/monaco-evk.dts
> index 539c9c80a808..4c30dd110832 100644
> --- a/arch/arm64/boot/dts/qcom/monaco-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/monaco-evk.dts
> @@ -744,17 +744,6 @@ &remoteproc_gpdsp {
>  	status = "okay";
>  };
>  
> -&sdhc_1 {
> -	vmmc-supply = <&vreg_l8a>;
> -	vqmmc-supply = <&vreg_s2s>;
> -
> -	no-sd;
> -	no-sdio;
> -	non-removable;
> -
> -	status = "okay";
> -};
> -
>  &serdes0 {
>  	vdda-0p9-supply = <&vreg_l4a>;
>  	vdda-1p2-supply = <&vreg_l5a>;
> -- 
> 2.34.1
> 
