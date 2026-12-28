Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496309;
	b=XzHwMQTbQ5wgHy6EnS4tPODQAyAVAZqEEr9rp488BtGw0YfArTKDGG2WcxwJXmVfCJ34
	 kKj4ykKKSH7z8La7hyjORIoGgXI3VGeApcC0QwUZU2s0QP8BnFnfDlIptni2lbM4bSJYK
	 96QtAXQ3uJLGBSKL9E0L6hp1PkUkYl1AN9vCm8VkFIRHsA8Kh7RTU23YDSafDZaCP9NPu
	 nlzGxKEmRxkvmBuN6RApihftMj7h9YcJvHcuWQQ8zyhIAcgDCX/RsSEl+pyiw1/VCYBiB
	 IP0vTqTSyaPfz8E/eiJMextRmAiifmfHJ0OyCgxeRMJRTOyL+yCWv337V++KSGWVLvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Dg43vYxwcbQqTgFypRyqTl3XHH7GeqlpOVlhmHmRumU=;
	b=zWUjDNbBvubUBgvQczRG651qpYlBMtHGjCtJ+2dDjF9wAEuPwphoJld6ojq3uW6NwYYo
	 GZFaMg19vh3Z8YctPOdh2wZ5RO6G9NYL6K3seadxbjrf+8hrmXQjslMblCjDdWXSRKIId
	 4i6oGDgVQ0X0yAzFq/9TWL0QFhdbT0ECNfcXMQ6/F4Ucjk8BlsQfYsGDT+GSUzjWEGc36
	 qLWX0YWh87VfNY1A5Pa5kr0R7Kjgck6iHRasbyzhocjr+Go4jl7rfohw3IE739R01E+TZ
	 oVUNTFu1EU8ARChss4IHav+xNWhLCo1HSCuIRiOQlh4n8Psr1l9EpVibTKTakrH/Y7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8E2Qbag;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523D1606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523D1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8E2Qbag
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f23caebb97so3725939b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496308; x=1799101108; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dg43vYxwcbQqTgFypRyqTl3XHH7GeqlpOVlhmHmRumU=;
        b=l8E2QbagZqhURWRLRfW6Qy7DQ1/LAanAPDb0ez0pP0FnX/Vi9nDNhhxfXRlsdKEnrK
         vrcKv3yKSNxN8FWP5mNKwZSz28NLAwdA9TB+JmNf5aqTeo70Gtk7bFlyRxM3bCdl4mJI
         VFnnhAKjvyfhnEljuP7dTcugvOw596Pg8XOd3Bm5X/oJU/x3jyAoapHMScsuvZ5kA5vx
         FG7KiAv08YV27WO4iF0z2iOLI/Dg/Q7V7f/vp798aOfIM4U21TAizxjNw30TFiRq+zg8
         T/2DiC5KCfBlKcSj5+khIrBiaRCkx9/kfPrMWcJeoJTLJ7dNFWqAPYdXKm33Mbvp1GXA
         rd+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496308; x=1799101108;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dg43vYxwcbQqTgFypRyqTl3XHH7GeqlpOVlhmHmRumU=;
        b=CtAesyBQ02W8XEPSdW8Q0pubsKVQUxhn/suYcOOJ5F2TwTHsHEnZfqN1a0Kfsg6trM
         dyMhNaMqNwXV4/jFu6pENynTLZ7EG+givhuG4mnLuHxraCwC4xFW7VHNi5uX+IqXqKXO
         TQUc/xsjBkq17orgyo1gQIn0WGG90DyF4XV+4craboUMud6ajOEnv9xbJMeF8cZK5cBk
         enQ20A72bRJqfwWTZ0rDczBWkBnt6anaLKYguk1B0fVRHCJiv8KulX9OghpX6FiLNMyW
         8z8HBF1UOWUb/kF78UgBiEXoSoQ/nP1t+26lnX0hyU8FsFzpf8yjy8lUdc7Hwn/sv/3e
         AngQ==
X-Forwarded-Encrypted: i=1; AL+hErGNsYvKF0yE2FIdAkJCka7KO6/wdeykPlKKi3BSW4A4Nvm8UFKbPgIVhvxLBtWOGICNidlUiySMAoIEbyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6SoUuUhN7LE3pO8pYsr+NOYmVMZxUeQttoeZXbmdCvzjK8Z/U
	6fkvhs9jshZ/mVlYvvMxNtqJOgtAEd5G1GCOrtqO9V0OtzV/IFLXxOi1
X-Gm-Gg: AZFdTZcOewvOgku4bgDFgx76Yh0qVKzTZyWtjw0MrUaxQ/pwruiQ1zD4ZC1Tb2IFh0G
	aAe8JMHBdyr3V4B3+5Y5qaSTKifNqYgk/xtKn/xnDD0AiVveYAl7byLlv2fY+z1Rqbx5koJnQwv
	TZiHPvUF09dRtHRO5qBBpPKJERSlKYsM/tvi92EtXVMDZx7e/sW3CTRRhnAC72zLWcwZeH0+qO1
	cNXiXhXqN0GDc2a9dO63gg8W/WPToy7+7V6mqKQ3UCu/SwMpkEK4mY/P7ObqkXmgqbRLD8wJq2S
	PJfwhnQpvvYAL83tg6sDeNc7+kKduzPjMfXfFl+50ftF2twme+c2dhOuUZNz7Jnbr9AdlNv55Ue
	17T+JuNfRB5b5v5FqeTu1pOHhTBddoZtoioi2JbgDGupHSkl6Xr72fjaq9dCyjAbYkXY+sglCaG
	cGrpvEYg016uOdDFPca1/J+6ZFg2RyLmRAiac6zCMvdsBYRZljvpOZ6pnzQzEr83oCAYddOwfhi
	G77odw8mnvkyPKWJ3XSAidB6vcPHARGZzMatR7l+Weva+eE6eaeoAKTTX/T51VuO7l8pqOYZ+RJ
	FKl6nc2oXHKzPN1mAolL8W9cNRa44vihp5IIDqHG+m90y8E9hg==
X-Received: by 2002:a17:90b:2644:b0:3b8:b73b:7333 with SMTP id 98e67ed59e1d1-3bbbb8de833mr16878457a91.54.1798496308208;
        Mon, 28 Dec 2026 14:18:28 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm42465890a91.5.2026.12.28.14.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:18:27 -0800 (PST)
Date: Tue, 29 Dec 2026 06:17:53 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
	Junzhong Pan <junzhong.pan@spacemit.com>, Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
Message-ID: <azLf3PPkPsRtY9p5@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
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
In-Reply-To: <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>

On Mon, Dec 28, 2026 at 03:23:14PM +0100, Iker Pedrosa wrote:
> Add a driver for the dedicated USB 3.0 PHY of USB Port A, the dual-role
> port of the SpacemiT K3 SoC. Ports B, C and D are served by the combo
> PHY driver; this PHY sits outside the combo matrix and consists of two
> identical register copies, of which the APMU Type-C orientation mux
> selects one.
> 
> Without a driver the SuperSpeed PHY stays unconfigured and blocks even
> high-speed enumeration on this port.
> 
> The register init sequence and the rcal calibration are shared with the
> combo driver through phy-k3-common.c. At probe, any orientation override
> left by the firmware is cleared so the DIR pin of the CC controller
> controls the mux; boards that drive the orientation in software get a
> Type-C switch instead.
> 
> Based on the driver by Junzhong Pan <junzhong.pan@spacemit.com> from the
> SpacemiT downstream tree.
> 
> Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
> ---
>  drivers/phy/spacemit/Kconfig       |  12 ++
>  drivers/phy/spacemit/Makefile      |   1 +
>  drivers/phy/spacemit/phy-k3-usb3.c | 287 +++++++++++++++++++++++++++++++++++++
>  3 files changed, 300 insertions(+)
> 
> diff --git a/drivers/phy/spacemit/Kconfig b/drivers/phy/spacemit/Kconfig
> index b5f36621b207..edc8ccdae0f7 100644
> --- a/drivers/phy/spacemit/Kconfig
> +++ b/drivers/phy/spacemit/Kconfig
> @@ -42,3 +42,15 @@ config PHY_SPACEMIT_K3_COMBO_PHY
>  	  driver takes care of enabling and clock setup and will be used
>  	  by K3 dwc3 driver.
>  	  If unsure, say N.
> +
> +config PHY_SPACEMIT_K3_USB3_PHY
> +	tristate "SpacemiT K3 USB3 Port A PHY support"
> +	depends on (ARCH_SPACEMIT || COMPILE_TEST) && OF
> +	depends on TYPEC || !TYPEC
> +	select PHY_SPACEMIT_K3_COMMON_OPS
> +	default ARCH_SPACEMIT
> +	help
> +	  Enable this to support the dedicated USB 3.0 PHY of USB Port A
> +	  (the dual-role port) in the SpacemiT K3 SoC. Ports B, C and D
> +	  are served by the combo PHY driver instead.
> +	  If unsure, say N.
> diff --git a/drivers/phy/spacemit/Makefile b/drivers/phy/spacemit/Makefile
> index f679c1851b4f..cba46a210514 100644
> --- a/drivers/phy/spacemit/Makefile
> +++ b/drivers/phy/spacemit/Makefile
> @@ -3,3 +3,4 @@ obj-$(CONFIG_PHY_SPACEMIT_K1_PCIE)		+= phy-k1-pcie.o
>  obj-$(CONFIG_PHY_SPACEMIT_K1_USB2)		+= phy-k1-usb2.o
>  obj-$(CONFIG_PHY_SPACEMIT_K3_COMBO_PHY)		+= phy-k3-combo.o
>  obj-$(CONFIG_PHY_SPACEMIT_K3_COMMON_OPS)	+= phy-k3-common.o
> +obj-$(CONFIG_PHY_SPACEMIT_K3_USB3_PHY)		+= phy-k3-usb3.o
> diff --git a/drivers/phy/spacemit/phy-k3-usb3.c b/drivers/phy/spacemit/phy-k3-usb3.c
> new file mode 100644
> index 000000000000..0331fc7eebfc
> --- /dev/null
> +++ b/drivers/phy/spacemit/phy-k3-usb3.c
> @@ -0,0 +1,287 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * SpacemiT K3 USB3 Port A PHY driver
> + *
> + * Copyright (c) 2025 SpacemiT Technology Co. Ltd
> + * Copyright (c) 2026 Iker Pedrosa <ipedrosa@redhat.com>
> + *
> + * The K3 SoC embeds a dedicated USB 3.0 PHY for USB Port A (the
> + * dual-role port), separate from the PCIe/USB3 combo-matrix PHYs that
> + * serve ports B, C and D (phy-k3-combo.c). The PHY consists of two
> + * identical register copies; the APMU Type-C orientation mux selects
> + * which copy drives the SuperSpeed lanes, either autonomously from
> + * the DIR pin of the CC controller or by software through the Type-C
> + * switch class.
> + *
> + * The register init sequence is shared with the combo driver through
> + * phy-k3-common.c.
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/io.h>
> +#include <linux/mfd/syscon.h>
> +#include <linux/phy/phy.h>
> +#include <linux/platform_device.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>
> +#include <linux/usb/typec_mux.h>
> +
> +#include "phy-k3-common.h"
> +
> +/* APMU: Type-C orientation mux (PMUA_TYPEC_CTRL) */
> +#define PMUA_TYPEC_CTRL			0x110
> +#define TYPEC_ORIENT_FLIP		BIT(2)
> +#define TYPEC_ORIENT_OVRD_EN		BIT(3)
> +#define TYPEC_ORIENT_OVRD		BIT(4)
> +
> +/* PHY registers not handled by phy-k3-common.c */
> +#define PHY_OVERRIDE			0x18
> +#define PHY_OVERRIDE_MPU_U3		BIT(17)
> +#define PHY_OVERRIDE_CFG_MPU_U3		BIT(16)
> +
> +#define PHY_MODE_CFG			0x0c
> +#define CFG_LFPS_RX_FILTER_EN		BIT(11)
> +
> +#define PHY_PU_SEL			0x40
> +#define PHY_PU_CFG_STATUS		BIT(9)
> +#define PHY_PU_OVRD_STATUS		BIT(10)
> +
> +#define PHY_CLK_CFG			0x08
> +#define CFG_SW_INIT_DONE		BIT(11)
> +
> +#define K3_USB3_NUM_PHY			2
> +
> +struct k3_usb3_phy {
> +	struct device *dev;
> +	void __iomem *bases[K3_USB3_NUM_PHY];
> +	struct regmap *apmu;
> +	struct regmap *apb_spare;
> +#if IS_ENABLED(CONFIG_TYPEC)
> +	struct typec_switch_dev *sw;
> +#endif
> +};
> +
> +static int k3_usb3_phy_init(struct phy *phy)
> +{
> +	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
> +	u32 val;
> +	int i, ret;
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
> +		/* Power the PHY up: clear the power-down override */
> +		val = readl(k3->bases[i] + PHY_OVERRIDE);
> +		val = u32_replace_bits(val, 0, PHY_OVERRIDE_CFG_MPU_U3 | PHY_OVERRIDE_MPU_U3);
> +		writel(val, k3->bases[i] + PHY_OVERRIDE);
> +
> +		ret = k3_usb3phy_init_port(k3->dev, k3->bases[i]);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int k3_usb3_phy_exit(struct phy *phy)
> +{
> +	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
> +	u32 val;
> +	int i;
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
> +		/*
> +		 * Return the PHY to its unconfigured state: the PLL
> +		 * will not re-lock until CFG_SW_INIT_DONE is set again.
> +		 */
> +		val = readl(k3->bases[i] + PHY_CLK_CFG);
> +		val &= ~CFG_SW_INIT_DONE;
> +		writel(val, k3->bases[i] + PHY_CLK_CFG);
> +
> +		/* Power the PHY down: force the override value */
> +		val = readl(k3->bases[i] + PHY_OVERRIDE);
> +		val &= ~PHY_OVERRIDE_CFG_MPU_U3;
> +		val |= PHY_OVERRIDE_MPU_U3;
> +		writel(val, k3->bases[i] + PHY_OVERRIDE);
> +	}
> +
> +	return 0;
> +}
> +
> +static int k3_usb3_phy_power_on(struct phy *phy)
> +{
> +	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
> +	u32 val;
> +	int i;
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
> +		/*
> +		 * Enable the LFPS RX filter. It needs the SoC 24 MHz clock,
> +		 * which is in the PM domain and gated off during system sleep,
> +		 * hence the power_on/power_off pairing instead of doing it in
> +		 * .init().
> +		 */
> +		val = readl(k3->bases[i] + PHY_MODE_CFG);
> +		val |= CFG_LFPS_RX_FILTER_EN;
> +		writel(val, k3->bases[i] + PHY_MODE_CFG);
> +	}
> +
> +	return 0;
> +}
> +
> +static int k3_usb3_phy_power_off(struct phy *phy)
> +{
> +	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
> +	u32 val;
> +	int i;
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
> +		/* Disable the LFPS RX filter */
> +		val = readl(k3->bases[i] + PHY_MODE_CFG);
> +		val &= ~CFG_LFPS_RX_FILTER_EN;
> +		writel(val, k3->bases[i] + PHY_MODE_CFG);
> +	}
> +
> +	return 0;
> +}
> +
> +static const struct phy_ops k3_usb3_porta_phy_ops = {
> +	.init		= k3_usb3_phy_init,
> +	.exit		= k3_usb3_phy_exit,
> +	.power_on	= k3_usb3_phy_power_on,
> +	.power_off	= k3_usb3_phy_power_off,
> +	.owner		= THIS_MODULE,
> +};
> +

Shall we use k3_pcie_phy_ops in phy-k3-common.c?

IIRC the type C phy and the normal phy share the same backend

Regards,
Inochi

> +#if IS_ENABLED(CONFIG_TYPEC)
> +static int k3_usb3_phy_switch_set(struct typec_switch_dev *sw,
> +				  enum typec_orientation orientation)
> +{
> +	struct k3_usb3_phy *k3 = typec_switch_get_drvdata(sw);
> +	u32 val = TYPEC_ORIENT_OVRD_EN;
> +
> +	if (orientation == TYPEC_ORIENTATION_REVERSE)
> +		val |= TYPEC_ORIENT_OVRD;
> +
> +	return regmap_update_bits(k3->apmu, PMUA_TYPEC_CTRL,
> +				  TYPEC_ORIENT_OVRD_EN | TYPEC_ORIENT_OVRD,
> +				  val);
> +}
> +
> +static void k3_usb3_typec_unregister(void *data)
> +{
> +	struct k3_usb3_phy *k3 = data;
> +
> +	typec_switch_unregister(k3->sw);
> +}
> +
> +static int k3_usb3_typec_register(struct k3_usb3_phy *k3)
> +{
> +	struct typec_switch_desc sw_desc = {};
> +	struct device *dev = k3->dev;
> +
> +	sw_desc.drvdata = k3;
> +	sw_desc.name = dev_name(dev);
> +	sw_desc.fwnode = dev_fwnode(dev);
> +	sw_desc.set = k3_usb3_phy_switch_set;
> +	k3->sw = typec_switch_register(dev, &sw_desc);
> +	if (IS_ERR(k3->sw)) {
> +		return dev_err_probe(dev, PTR_ERR(k3->sw),
> +				     "failed to register typec switch\n");
> +	}
> +
> +	return devm_add_action_or_reset(dev, k3_usb3_typec_unregister, k3);
> +}
> +#else
> +static int k3_usb3_typec_register(struct k3_usb3_phy *k3)
> +{
> +	return dev_err_probe(k3->dev, -EINVAL,
> +			     "orientation-switch requires CONFIG_TYPEC\n");
> +}
> +#endif
> +
> +static int k3_usb3_phy_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct k3_usb3_phy *k3;
> +	struct phy_provider *provider;
> +	struct phy *phy;
> +	int i, ret;
> +
> +	k3 = devm_kzalloc(dev, sizeof(*k3), GFP_KERNEL);
> +	if (!k3)
> +		return -ENOMEM;
> +	k3->dev = dev;
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++)
> +		if (!platform_get_resource(pdev, IORESOURCE_MEM, i))
> +			return dev_err_probe(dev, -EINVAL,
> +					     "expected %d register regions\n",
> +					     K3_USB3_NUM_PHY);
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
> +		k3->bases[i] = devm_platform_ioremap_resource(pdev, i);
> +		if (IS_ERR(k3->bases[i]))
> +			return dev_err_probe(dev, PTR_ERR(k3->bases[i]),
> +					     "error mapping registers\n");
> +	}
> +
> +	k3->apmu =
> +		syscon_regmap_lookup_by_phandle(dev_of_node(dev), "spacemit,apmu");
> +	if (IS_ERR(k3->apmu))
> +		return dev_err_probe(dev, PTR_ERR(k3->apmu),
> +				     "spacemit,apmu lookup failed");
> +
> +	k3->apb_spare = syscon_regmap_lookup_by_phandle(dev_of_node(dev),
> +							"spacemit,apb-spare");
> +	if (IS_ERR(k3->apb_spare))
> +		return dev_err_probe(dev, PTR_ERR(k3->apb_spare),
> +				     "spacemit,apb-spare lookup failed");
> +
> +	ret = k3_phy_calibrate(k3->apb_spare);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to calibrate phy\n");
> +
> +	/*
> +	 * Clear any orientation override left by the firmware so the
> +	 * DIR pin of the CC controller controls the mux.
> +	 */
> +	ret = regmap_update_bits(k3->apmu, PMUA_TYPEC_CTRL,
> +				 TYPEC_ORIENT_FLIP | TYPEC_ORIENT_OVRD_EN |
> +				 TYPEC_ORIENT_OVRD, 0);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to clear orientation override\n");
> +
> +	phy = devm_phy_create(dev, NULL, &k3_usb3_porta_phy_ops);
> +	if (IS_ERR(phy))
> +		return dev_err_probe(dev, PTR_ERR(phy),
> +				     "failed to create phy\n");
> +	phy_set_drvdata(phy, k3);
> +
> +	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
> +	if (IS_ERR(provider))
> +		return dev_err_probe(dev, PTR_ERR(provider),
> +				     "error registering provider\n");
> +
> +	if (device_property_read_bool(dev, "orientation-switch"))
> +		return k3_usb3_typec_register(k3);
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id k3_usb3_phy_of_match[] = {
> +	{ .compatible = "spacemit,k3-usb3-phy" },
> +	{ },
> +};
> +MODULE_DEVICE_TABLE(of, k3_usb3_phy_of_match);
> +
> +static struct platform_driver k3_usb3_phy_driver = {
> +	.probe = k3_usb3_phy_probe,
> +	.driver = {
> +		.name = "spacemit,k3-usb3-phy",
> +		.of_match_table = k3_usb3_phy_of_match,
> +	},
> +};
> +module_platform_driver(k3_usb3_phy_driver);
> +
> +MODULE_DESCRIPTION("SpacemiT K3 USB3 Port A PHY driver");
> +MODULE_LICENSE("GPL");
> 
> -- 
> 2.56.1
> 
