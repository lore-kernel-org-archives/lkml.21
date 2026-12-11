Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999079;
	b=Eye7cRN8ULRjrA2buYEBMxYuW3ZP0WNzbq3LZHWsMfwOk3l7M2hqay45iIye29JUeBFl
	 bo7/2gXq/mSxjHcwe/bp3ddZQBTVCeiBKuZ+MtzlChvbq4R04wot6VBj3C6JEM/Jl3Nap
	 OuufwLdiqL4zb2sGnnM63cjHkj/353FDsEht4CK3iOltk65a6TG9q7rOih695lYq5bwlz
	 TwTVXoH4hexJCbKJvqtL64pWw5HhDaV9EhUBVVFnLG+YfkrazDBQHUMBe3ju/DVUtTx1i
	 QRjxC8BaN7vR31u9FV5dkwLTX4VwZ8Si/OH7yh322PdIbztmd9L239JRrwmauej1syQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GT8ZZt0zwYQMmflsLtzqQ5Xg/Wzq9Ex/LeyZMOeZC9k=;
	b=KfQ3SElw3yELBxarfIyN5airEcd66/PatTF1lIhPLFvUc4VPl6DxzlnHV6jmlf/BktMb
	 AH5b1NQJ1nc2CpxmGM7/kzfLbMkvJAjGjowvI1jWMrjYJZX2erZeMOmC1+miwjFxM77c7
	 6ivMd0vUT/saTp5QUwHrJTeQVDegMlI84Y/kbzgqnguZ0BLKfiqcR+cWOtIdUr9ZQQGdY
	 BvUmZI8e+0f1ME2zgqseNcrVoULpd1mHh2aelHAALyfqjssbnRI+IdT49XA21NnYrhrCn
	 5Q6r0QG5cQyL2YlJS7Ry4nFGwUIO/mgAW6XWjzUMQFkW4ta8Cd+NOgGEcOiEbN5sI0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TZIqp68b;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C740D606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C740D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TZIqp68b
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so525628b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796999078; x=1797603878; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GT8ZZt0zwYQMmflsLtzqQ5Xg/Wzq9Ex/LeyZMOeZC9k=;
        b=TZIqp68b80C8LjRICyrcmPtMuliTIzKL7OM9G/NDbpewKAh8i2IFJ4s8NA85kXgMBM
         0FCB/OpsuzsU8ylAp+Bs7q0RppcHX1UxtuMdZFObcnajJLj/QMua7PisIYWbo2AF8Knp
         B4PI2URsvBLkL+A3HsbqVOOPwFsTuQnPtXhcxxgmPs5J9oykNOMPnMKg2JBsiEDmmD4e
         UjjaYhXVLMa/e3I/jEVyv0y0QWjf6MUZBxQEj6ISXfYMd1WYu1yNn30wFZqKjIEOXdRZ
         5XtJQIG2BSanKjf/sywvmpC1w3Sa1YIUNK3PyDBWpMSNxt+q7gf7yDR6daaJRjzHGxLo
         izMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999078; x=1797603878;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GT8ZZt0zwYQMmflsLtzqQ5Xg/Wzq9Ex/LeyZMOeZC9k=;
        b=TJo5wSmmJ7s5+WDDmqr8uFwV+F7LF2yP8+FXOhoKKxKr98SJB5x2JDHgVK3Iax1S9+
         qI6GWbHVMzewZWpi6l6CFyQMRcRVt1g5JbrteGt/SgZEbu9E6bJQkWz0Vk15sSa2dza+
         qgVCto4R2W48+coDR//LSIVkx3gTUSPgHKlXx0cZZM5xrI74JRXvx5D2Asl7WIE90UWS
         hesa8AnXctpINOJrfmxQ2tjD8jzgoMJSKSbrrH5HRG3XvxueOJ8pwHfIFcX4IXC+mIRA
         +fWOWrQUboTPHlOhe1kH5x2N5hisSQVbJkaBQ5AVNLi3/97wA2n6lEZsivgK3e5Q0Hig
         YcZQ==
X-Forwarded-Encrypted: i=1; AL+hErGydgLm9rnHby/HCd4EMi7qLeIjupxplMf81UXzV3Ifckvzaggw+gmMUg7ygNMoRKut2McQaoyp/zL5hjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrEo8OIuk33slKLh455ZE7y8lzravf22kGOZ3A5UBF/BImR+vO
	7+/XirklRlBnXb9H5vF7qx5Eryv2qq3Bib4cCEn3CZ2nb8YhIZpup6oUAqIuGAe2dzI=
X-Gm-Gg: AZFdTZeJkf7PykE1L4zYCM9/TvIFB2bvU27Oz1yXyfnsPp1GzLiihpXvjWCBO4wQf00
	1QiVSHrQPaMaSrTjjKV/s6dDjzvA99KjPIHdsDYOs9XZ4HtV+3LAo0EouquWb5hOUm2Z5ORnUlx
	cpAuTceb9Gru423H+/tSEOyCEostEi4fRJUuvnnzR3kneN3Nf5G4jogW9aXOJLQg1kr8g2SUyok
	ZIjwSOnvY5L8w9CfnAjTTXk1zuoO3w6vER3ozATQIuisYMAoC/eoXh4JWPPq43rCBwBIff9ClzN
	CDihdNgVx9NLD5niYUU6sGpEr9hJE/1ViRcUmf+6FfA8603LAIgfghP8UlZpzezKqV82Iw0wHA+
	jWpclQdbRfjJI0mWTI+E/TjHexJ5SdhjLFazDsHProa5K+kQBTxpnU32LVFpDfMEHMYawFv5O1l
	JTlbSvOgq1ulpp+CPmAFX0kaLzfYrhsHbtiQn4LlQkBW6w5SG1DNKHa8NHbn/JRg1anyLtf8RtN
	f4LZa4yHeLI0r4BQAY8DVjJ5GS4P7ludAAfz8PJLqLVFJv6OlBhFWBiyA+88rkUQEFW2O956ksu
	ZEexvTHB/Ed/7/+sNLriNIDzj5NHtEki
X-Received: by 2002:a17:90b:4b8d:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b8ba803ab0mr2594594a91.53.1796999077873;
        Fri, 11 Dec 2026 06:24:37 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:c1ac:e3f3:c7f9:52c0])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90e89a9sm2614336a91.0.2026.12.11.06.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:24:37 -0800 (PST)
Date: Fri, 11 Dec 2026 08:24:34 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Suman Anna <s-anna@ti.com>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, goledhruva@gmail.com,
	m-chawdhry@ti.com, daniel.baluta@gmail.com, simona.toaca@nxp.com
Subject: Re: [PATCH v3] dt-bindings: remoteproc: ti,keystone-rproc: Convert
 to DT schema
Message-ID: <axwHokvRLzM7Rpwq@p14s>
References: <20261211-ti-keystone-rproc-v3-1-79a2d54db07c@gmail.com>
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
In-Reply-To: <20261211-ti-keystone-rproc-v3-1-79a2d54db07c@gmail.com>

On Fri, Dec 11, 2026 at 02:48:03AM +0530, Bhargav Joshi wrote:
> Convert TI Keystone DSP remoteproc binding from legacy text format to DT
> schema. No functional changes are introduced during conversion.
> 
> Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> ---
> Changes in v3:
> - Rebased to latest rproc-next branch 
> - Link to v2: https://lore.kernel.org/r/20261029-ti-keystone-rproc-v2-1-7fac1d72f4b3@gmail.com
> 
> Changes in v2:
> - Removed unnecessary refferences.
> - Rebased to latest mainline.
> - Link to v1: https://lore.kernel.org/r/20261006-ti-keystone-rproc-v1-1-41f7f078b44e@gmail.com
> ---
>  .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 ---------------------
>  .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 ++++++++++++++
>  2 files changed, 126 insertions(+), 182 deletions(-)
> 

Applied.

Thanks,
Mathieu

> diff --git a/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.txt b/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.txt
> deleted file mode 100644
> index 94f4508c8b0c5..0000000000000
> --- a/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.txt
> +++ /dev/null
> @@ -1,182 +0,0 @@
> -TI Keystone DSP devices
> -=======================
> -
> -The TI Keystone 2 family of SoCs usually have one or more (upto 8) TI DSP Core
> -sub-systems that are used to offload some of the processor-intensive tasks or
> -algorithms, for achieving various system level goals.
> -
> -These processor sub-systems usually contain additional sub-modules like L1
> -and/or L2 caches/SRAMs, an Interrupt Controller, an external memory controller,
> -a dedicated local power/sleep controller etc. The DSP processor core in
> -Keystone 2 SoCs is usually a TMS320C66x CorePac processor.
> -
> -DSP Device Node:
> -================
> -Each DSP Core sub-system is represented as a single DT node, and should also
> -have an alias with the stem 'rproc' defined. Each node has a number of required
> -or optional properties that enable the OS running on the host processor (ARM
> -CorePac) to perform the device management of the remote processor and to
> -communicate with the remote processor.
> -
> -Required properties:
> ---------------------
> -The following are the mandatory properties:
> -
> -- compatible:		Should be one of the following,
> -			    "ti,k2hk-dsp" for DSPs on Keystone 2 66AK2H/K SoCs
> -			    "ti,k2l-dsp" for DSPs on Keystone 2 66AK2L SoCs
> -			    "ti,k2e-dsp" for DSPs on Keystone 2 66AK2E SoCs
> -			    "ti,k2g-dsp" for DSPs on Keystone 2 66AK2G SoCs
> -
> -- reg:			Should contain an entry for each value in 'reg-names'.
> -			Each entry should have the memory region's start address
> -			and the size of the region, the representation matching
> -			the parent node's '#address-cells' and '#size-cells' values.
> -
> -- reg-names:		Should contain strings with the following names, each
> -			representing a specific internal memory region, and
> -			should be defined in this order,
> -			     "l2sram", "l1pram", "l1dram"
> -
> -- ti,syscon-dev:	Should be a pair of the phandle to the Keystone Device
> -			State Control node, and the register offset of the DSP
> -			boot address register within that node's address space.
> -
> -- resets:		Should contain the phandle to the reset controller node
> -			managing the resets for this device, and a reset
> -			specifier. Please refer to either of the following reset
> -			bindings for the reset argument specifier as per SoC,
> -			Documentation/devicetree/bindings/reset/ti,syscon-reset.yaml
> -			    for 66AK2HK/66AK2L/66AK2E SoCs or,
> -			Documentation/devicetree/bindings/reset/ti,sci-reset.yaml
> -			    for 66AK2G SoCs
> -
> -- interrupts: 		Should contain an entry for each value in 'interrupt-names'.
> -			Each entry should have the interrupt source number used by
> -			the remote processor to the host processor. The values should
> -			follow the interrupt-specifier format as dictated by the
> -			'interrupt-parent' node. The purpose of each is as per the
> -			description in the 'interrupt-names' property.
> -
> -- interrupt-names:	Should contain strings with the following names, each
> -			representing a specific interrupt,
> -			    "vring" - interrupt for virtio based IPC
> -			    "exception" - interrupt for exception notification
> -
> -- kick-gpios: 		Should specify the gpio device needed for the virtio IPC
> -			stack. This will be used to interrupt the remote processor.
> -			The gpio device to be used is as per the bindings in,
> -			Documentation/devicetree/bindings/gpio/ti,keystone-dsp-gpio.yaml
> -
> -SoC-specific Required properties:
> ----------------------------------
> -The following are mandatory properties for Keystone 2 66AK2HK, 66AK2L and 66AK2E
> -SoCs only:
> -
> -- clocks: 		Should contain the device's input clock, and should be
> -			defined as per the bindings in,
> -			Documentation/devicetree/bindings/clock/ti,keystone,psc-clock.yaml
> -
> -The following are mandatory properties for Keystone 2 66AK2G SoCs only:
> -
> -- power-domains:	Should contain a phandle to a PM domain provider node
> -			and an args specifier containing the DSP device id
> -			value. This property is as per the binding,
> -			Documentation/devicetree/bindings/soc/ti/sci-pm-domain.yaml
> -
> -Optional properties:
> ---------------------
> -
> -- memory-region:	phandle to the reserved memory node to be associated
> -			with the remoteproc device. The reserved memory node
> -			can be a CMA memory node, and should be defined as
> -			per the bindings in
> -			Documentation/devicetree/bindings/reserved-memory/reserved-memory.txt
> -
> -
> -Examples:
> ----------
> -
> -1.
> -	/* 66AK2H/K DSP aliases */
> -	aliases {
> -		rproc0 = &dsp0;
> -		rproc1 = &dsp1;
> -		rproc2 = &dsp2;
> -		rproc3 = &dsp3;
> -		rproc4 = &dsp4;
> -		rproc5 = &dsp5;
> -		rproc6 = &dsp6;
> -		rproc7 = &dsp7;
> -	};
> -
> -	/* 66AK2H/K DSP memory node */
> -	reserved-memory {
> -		#address-cells = <2>;
> -		#size-cells = <2>;
> -		ranges;
> -
> -		dsp_common_memory: dsp-common-memory@81f800000 {
> -			compatible = "shared-dma-pool";
> -			reg = <0x00000008 0x1f800000 0x00000000 0x800000>;
> -			reusable;
> -		};
> -	};
> -
> -	/* 66AK2H/K DSP node */
> -	soc {
> -		dsp0: dsp@10800000 {
> -			compatible = "ti,k2hk-dsp";
> -			reg = <0x10800000 0x00100000>,
> -			      <0x10e00000 0x00008000>,
> -			      <0x10f00000 0x00008000>;
> -			reg-names = "l2sram", "l1pram", "l1dram";
> -			clocks = <&clkgem0>;
> -			ti,syscon-dev = <&devctrl 0x40>;
> -			resets = <&pscrst 0>;
> -			interrupt-parent = <&kirq0>;
> -			interrupts = <0 8>;
> -			interrupt-names = "vring", "exception";
> -			kick-gpios = <&dspgpio0 27 0>;
> -			memory-region = <&dsp_common_memory>;
> -		};
> -
> -	};
> -
> -2.
> -	/* 66AK2G DSP alias */
> -	aliases {
> -		rproc0 = &dsp0;
> -	};
> -
> -	/* 66AK2G DSP memory node */
> -	reserved-memory {
> -		#address-cells = <2>;
> -		#size-cells = <2>;
> -		ranges;
> -
> -		dsp_common_memory: dsp-common-memory@81f800000 {
> -			compatible = "shared-dma-pool";
> -			reg = <0x00000008 0x1f800000 0x00000000 0x800000>;
> -			reusable;
> -		};
> -	};
> -
> -	/* 66AK2G DSP node */
> -	soc {
> -		dsp0: dsp@10800000 {
> -			compatible = "ti,k2g-dsp";
> -			reg = <0x10800000 0x00100000>,
> -			      <0x10e00000 0x00008000>,
> -			      <0x10f00000 0x00008000>;
> -			reg-names = "l2sram", "l1pram", "l1dram";
> -			power-domains = <&k2g_pds 0x0046>;
> -			ti,syscon-dev = <&devctrl 0x40>;
> -			resets = <&k2g_reset 0x0046 0x1>;
> -			interrupt-parent = <&kirq0>;
> -			interrupts = <0 8>;
> -			interrupt-names = "vring", "exception";
> -			kick-gpios = <&dspgpio0 27 0>;
> -			memory-region = <&dsp_common_memory>;
> -		};
> -	};
> diff --git a/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.yaml
> new file mode 100644
> index 0000000000000..79510abae8ea7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.yaml
> @@ -0,0 +1,126 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/remoteproc/ti,keystone-rproc.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: TI Keystone DSP devices
> +
> +maintainers:
> +  - Suman Anna <s-anna@ti.com>
> +
> +description: >
> +  The TI Keystone 2 family of SoCs usually have one or more (up to 8) TI DSP
> +  Core sub-systems that are used to offload some of the processor-intensive
> +  tasks or algorithms, for achieving various system level goals.
> +
> +  These processor sub-systems usually contain additional sub-modules like L1
> +  and/or L2 caches/SRAMs, an Interrupt Controller, an external memory
> +  controller, a dedicated local power/sleep controller etc. The DSP processor
> +  core in Keystone 2 SoCs is usually a TMS320C66x CorePac processor.
> +
> +  Each DSP Core sub-system is represented as a single DT node, and should also
> +  have an alias with the stem 'rproc' defined. Each node has a number of
> +  required or optional properties that enable the OS running on the host
> +  processor (ARM CorePac) to perform the device management of the remote
> +  processor and to communicate with the remote processor.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - ti,k2hk-dsp
> +      - ti,k2l-dsp
> +      - ti,k2e-dsp
> +      - ti,k2g-dsp
> +
> +  reg:
> +    minItems: 3
> +    maxItems: 3
> +
> +  reg-names:
> +    items:
> +      - const: l2sram
> +      - const: l1pram
> +      - const: l1dram
> +
> +  interrupts:
> +    minItems: 2
> +    maxItems: 2
> +
> +  interrupt-names:
> +    items:
> +      - const: vring
> +      - const: exception
> +
> +  ti,syscon-dev:
> +    description: Phandle and offset to syscon device
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: Phandle to Keystone Device State Control node
> +          - description: offset of the DSP boot address register
> +
> +  resets:
> +    maxItems: 1
> +
> +  kick-gpios:
> +    maxItems: 1
> +    description:
> +      GPIO used by the virtio IPC stack to interrupt the remote processor.
> +
> +  memory-region:
> +    maxItems: 1
> +    description:
> +      Reserved memory node can be CMA memory node.
> +
> +  clocks:
> +    maxItems: 1
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - interrupt-names
> +  - ti,syscon-dev
> +  - resets
> +  - kick-gpios
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: ti,k2g-dsp
> +    then:
> +      properties:
> +        clocks: false
> +      required:
> +        - power-domains
> +    else:
> +      properties:
> +        power-domains: false
> +      required:
> +        - clocks
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    dsp@10800000 {
> +      compatible = "ti,k2g-dsp";
> +      reg = <0x10800000 0x00100000>,
> +            <0x10e00000 0x00008000>,
> +            <0x10f00000 0x00008000>;
> +      reg-names = "l2sram", "l1pram", "l1dram";
> +      power-domains = <&k2g_pds 0x0046>;
> +      ti,syscon-dev = <&devctrl 0x844>;
> +      resets = <&k2g_reset 0x0046 0x1>;
> +      interrupts = <0>, <8>;
> +      interrupt-names = "vring", "exception";
> +      kick-gpios = <&dspgpio0 27 0>;
> +      memory-region = <&dsp_common_memory>;
> +    };
> 
> ---
> base-commit: c99cabea3293fbd873eeaafbd6d9dad9bc6eabb7
> change-id: 20261006-ti-keystone-rproc-4e3b8f328662
> 
> Best regards,
> --  
> Bhargav
> 
