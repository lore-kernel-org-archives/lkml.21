Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426059;
	b=3QJawE7WUnfa2XTpjvDTGVspT6Zx58fI6aEz5lRA2sUUzA0xkdevWvRjn6wYhK30ygGm
	 IcHwA/nCvSQApN6OvcyAzfV8C6L3J3xEV8wXRkPF2tJAdjFwmxj4HOiVicdaN9WFmY9BF
	 dv7aLd32SGadt0LMqRs88C4JIYDNVxRq4aoNUtx+aRlRFFJ3b9OwXjngxwteBkNrz/IbX
	 keRXeTJnjMD/w5WHtpnSfvXIjZvi0Z/uLWUOkIZCCUznzkSAKBp2OVrjpJuBaasZ9d+ZF
	 M9SUWwdwPcJjB+t1piT6MFHSGPGG3TGWZDlkVhO0Upk+dH2ALUl02TFuSaB5w/nfGwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426059;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lhftdsmzTlp778fv2sU1HitWEIJeuu36bJuwdn4aBTI=;
	b=tWb3tmrZej1T2V0kyb9LjxaEyDgGdlezLziFiqNAbso0CPTTQsQcIdDUBE53XW2SL2WY
	 mYRozrLkWWluMk8Zku8TwU5boIEChzBX9SO7dnArza7mg0BGJ14RWWjWv4lEmHv9/sowM
	 fHq6R6KvJXeNgftpFl76NUGARoDx03BABKObzwob1ARjt3fph5cXVf6bSuwYUxMI22vU0
	 qGh/0QM3x5e/GVdPujqn8S1H3oanaajxra25nFgXJ+mvl81dFndX+ZwTyKDV7wP3qFLO/
	 sOZDoNbSun6fRi3htAaUoE0L7weKKj9GLZYz54dEtJTxaqSPgOGtToA6QVpas/pD92w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTubXApP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82798606A322;
	Fri,  4 Dec 2026 23:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTubXApP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 215531F0093B;
	Fri,  4 Dec 2026 23:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796426059;
	bh=lhftdsmzTlp778fv2sU1HitWEIJeuu36bJuwdn4aBTI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HTubXApP1WfH3Ic7NYXiHce+EdL4HytCTr2RmTuSkEU8j2lYbwehmIjJl7vhAlr8l
	 gipH58+25qxwV1pqe3EhbPDH9jl3YK9aHO6Asiq3a48H6Hv9uK0CbQu8tVzxRiaZwl
	 tXV74xhL27fEq9I5qYicGiwF+BZwf0+aDn6HRbFVdjb9LPcstZq6/sIfC3UYyqDEGa
	 MgoAUBhgTmie62SrbhqfGtM3nHxmnXvaEdVxJkqv5JYVUmYVo8otcGxEbaeqgV709u
	 +BIJYEfbntkrov0QAc6uHcar/pQqhyHYGJ0h001TgKu/xya/9qBPS59Kk58gdP8XoS
	 VXBdJ4re1wwkA==
Date: Fri, 4 Dec 2026 17:14:11 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, mani@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sarthak.garg@oss.qualcomm.com, pradeep.pragallapati@oss.qualcomm.com, 
	nitin.rawat@oss.qualcomm.com, shiraz.hashim@oss.qualcomm.com
Subject: Re: [PATCH] arm64: dts: qcom: lemans: Add SDHCI support for SD card
 via overlay
Message-ID: <axNIbTPcuRaMRryH@zenbook>
References: <20261203111625.1526521-1-monish.chunara@oss.qualcomm.com>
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
In-Reply-To: <20261203111625.1526521-1-monish.chunara@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 04:46:25PM +0530, Monish Chunara wrote:
> Enable the SDHCI controller for SD card on the LeMans Draco EVK using a
> device tree overlay. Add the fixed vmmc supply, the GPIO-controlled
> vqmmc supply that switches between 1.8V and 2.95V, and the card-detect
> and SD mode pin configuration.
> 
> As on the LeMans EVK, the SoC has a single SDHC instance that can be
> routed to either the SD card slot or eMMC, so storage support is kept in
> overlays rather than the base board DT. An eMMC overlay will be added
> once hardware with eMMC populated is available.
> 

We use overlays for cases where you can plug in different daughter
cards or possibly where you have a dip-switch to select between two set
of hardware.

Your commit message doesn't indicate that your EVK is either one of
these - I'm guessing the EVK has a SD-card slot, and if so that should
be described in the dts.

Please fix your patch and/or commit message.

Thanks,
Bjorn

> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---
> This patch depends on the LeMans Draco EVK base support series:
> https://lore.kernel.org/all/20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com/
> ---
>  arch/arm64/boot/dts/qcom/Makefile             |  3 +
>  .../dts/qcom/lemans-draco-evk-sd-card.dtso    | 57 +++++++++++++++++++
>  arch/arm64/boot/dts/qcom/lemans-draco-evk.dts |  1 +
>  3 files changed, 61 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index e34b6cd8409e..45257b32989d 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -72,6 +72,9 @@ lemans-draco-evk-el2-dtbs := lemans-draco-evk.dtb lemans-el2.dtbo
>  
>  dtb-$(CONFIG_ARCH_QCOM)	+= lemans-draco-evk-el2.dtb
>  
> +lemans-draco-evk-sd-card-dtbs := lemans-draco-evk.dtb lemans-draco-evk-sd-card.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)	+= lemans-draco-evk-sd-card.dtb
> +
>  lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
>  lemans-evk-camera-dtbs	:= lemans-evk.dtb lemans-evk-camera.dtbo
>  
> diff --git a/arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso b/arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso
> new file mode 100644
> index 000000000000..e81bc933df31
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso
> @@ -0,0 +1,57 @@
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
> +&{/} {
> +	vmmc_sdc: regulator-vmmc-sdc {
> +		compatible = "regulator-fixed";
> +		regulator-name = "vmmc_sdc";
> +
> +		regulator-min-microvolt = <2950000>;
> +		regulator-max-microvolt = <2950000>;
> +	};
> +
> +	vreg_sdc: regulator-vreg-sdc {
> +		compatible = "regulator-gpio";
> +
> +		regulator-name = "vreg_sdc";
> +		regulator-type = "voltage";
> +		regulator-min-microvolt = <1800000>;
> +		regulator-max-microvolt = <2950000>;
> +
> +		gpios = <&tlmm 12 GPIO_ACTIVE_HIGH>;
> +		states = <1800000 1>, <2950000 0>;
> +
> +		startup-delay-us = <100>;
> +	};
> +};
> +
> +&tlmm {
> +	sd_cd: sd-cd-state {
> +		pins = "gpio59";
> +		function = "gpio";
> +		bias-pull-up;
> +	};
> +};
> +
> +&sdhc {
> +	vmmc-supply = <&vmmc_sdc>;
> +	vqmmc-supply = <&vreg_sdc>;
> +
> +	pinctrl-0 = <&sdc_default>, <&sd_cd>;
> +	pinctrl-1 = <&sdc_sleep>, <&sd_cd>;
> +	pinctrl-names = "default", "sleep";
> +
> +	bus-width = <4>;
> +	cd-gpios = <&tlmm 59 GPIO_ACTIVE_LOW>;
> +	no-mmc;
> +	no-sdio;
> +
> +	status = "okay";
> +};
> diff --git a/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts b/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts
> index 00a0a4315bf3..14b8fdefd443 100644
> --- a/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts
> @@ -16,6 +16,7 @@ / {
>  	aliases {
>  		ethernet0 = &ethernet0;
>  		ethernet1 = &ethernet1;
> +		mmc1 = &sdhc;
>  		serial1 = &uart17;
>  	};
>  
> -- 
> 2.34.1
> 
