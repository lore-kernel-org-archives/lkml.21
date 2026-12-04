Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404607;
	b=J+gb4Ob9SMHwCuEP7KAyRJS7GcS8PcNUa18I3yef/oAVbYmMO4Bw2rz7znUeJbmCwRLO
	 42jBYyt4LcuDKcPgZpY5kRRuZluMRwxFeDY0Sy0ihm4W+wM9Hd0K+CLmFwqdeOUm3v5uo
	 RD1SwK7GAMTC4OhAxGz267dq24ngtfkR13EqF7Ct69FoRIqxV675G1wn6mlz7QAqP+lsP
	 FTFbNVN4fbbz2MoY4BY6wgiyZamaoetzqsY7WHZq/fQLZyXQxQbeJXasc2RU8IeLC/EvK
	 e/oGqpLT9evwp0IEQw9VzUBcvww3w3YajBOR3igdj9RAc3+x5txiowQXZ/1pCwP8Iow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404607;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=mxBplWgQxTskP91sYdqrwPyEvqoweUhNLkQaBtmrQ1Q=;
	b=FZW/cwZJXXl/ddXzyPS9q+GEHK3IDLZwkWbN4VPJqnHciqXH/Twzs90ppc+uYYX19n8M
	 nh760pm787/0sm8dzHl/0GjI7c7Db9CIJ5wNIKKqHnV37cpnYsFk9B2XMRo9mionBnbkq
	 aGXvVCdc6htLzh2/aun8Ugq1VF8VUIplNnwrtxxzwqQ5xIsts/CFKoi3GwoBLyi2AAmCA
	 /lVE34Pfrpvk1st8SwI2JRXjtgn5kjTuDtpxfmH+H1p0fCYG/G42ksH9mjC6Cy2+V3JQS
	 qEyNhOLjXyeegJx+DMr+yjGs6nnOqOIxfb1iqGM9cGVdaK7ZAa3KNb1XQjJcCfPppwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="PhSX/jxZ";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C13606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C13606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PhSX/jxZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E381B1A194C;
	Fri,  4 Dec 2026 17:16:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B060D603C4;
	Fri,  4 Dec 2026 17:16:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 599F911EA1834;
	Fri, 04 Dec 2026 18:16:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796404599; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=mxBplWgQxTskP91sYdqrwPyEvqoweUhNLkQaBtmrQ1Q=;
	b=PhSX/jxZVWayikqs6S2Wtve1ziaQ5U09DdTXMTtH5p6Tlzza2W0CsJBlFUS1m5bIGnP4sH
	xKZVHhGNGPzsQF46sOP3qIkm9wZp8VR23KyjXG8woIFMXTtbqLjO3O3AndSmgKltoAqjTX
	LGVx4kaIph9VclwnVZ63rHkhazxrSNeF6jhu1azJiDZiTrfnifcV8rAcDxrcpO7bZdkpoc
	xy3MZ6FAY3E7msYFUkwM8UjcIF09OKYulmOvVNJh/cZt4+b3MIe8jihNiZ1o2fzpGLRtYF
	j1N3WUgi9ZF2r6VCUUjYJC5zBoHGPmaZZtFnc4Js6EbbyPCkidGsvLcPTj0a+w==
Message-ID: <d4eda519-290f-46c3-bb39-51428869ef23@bootlin.com>
Date: Fri, 4 Dec 2026 18:16:31 +0100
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
Subject: Re: [PATCH net-next v5 2/2] net: stmmac: Add glue layer for Synaptics
 SL2610 SoC
To: Jisheng Zhang <jszhang@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 richard.genoud@bootlin.com
References: <20261204152836.31432-1-jszhang@kernel.org>
 <20261204152836.31432-3-jszhang@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261204152836.31432-3-jszhang@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/4/26 16:28, Jisheng Zhang wrote:
> Add dwmac glue driver to support the DesignWare-based GMAC controllers
> in the Synaptics SL2610 SoC.
> 
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>  drivers/net/ethernet/stmicro/stmmac/Kconfig   |  11 ++
>  drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
>  .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 165 ++++++++++++++++++
>  3 files changed, 177 insertions(+)
>  create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> index c6559e749c0c..79ffebcaba0e 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
> +++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> @@ -310,6 +310,17 @@ config DWMAC_SUN55I
>  	  stmmac device driver. This driver is used for A523/T527
>  	  GMAC200 ethernet controller.
>  
> +config DWMAC_SYNA
> +	tristate "Synaptics SL2610 DWMAC support"
> +	depends on OF && HAS_DMA && (ARCH_BERLIN || COMPILE_TEST)
> +	select MFD_SYSCON
> +	help
> +	  Support for the Synaptics SL2610 DesignWare Ethernet MAC glue.
> +	  This configures the PHY interface through the system controller.
> +
> +	  To compile this driver as a module, choose M here. The module
> +	  will be called dwmac-syna.
> +
>  config DWMAC_THEAD
>  	tristate "T-HEAD dwmac support"
>  	depends on OF && (ARCH_THEAD || COMPILE_TEST)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/Makefile b/drivers/net/ethernet/stmicro/stmmac/Makefile
> index b16a456b730e..d132353e9403 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/Makefile
> +++ b/drivers/net/ethernet/stmicro/stmmac/Makefile
> @@ -35,6 +35,7 @@ obj-$(CONFIG_DWMAC_STM32)	+= dwmac-stm32.o
>  obj-$(CONFIG_DWMAC_SUNXI)	+= dwmac-sunxi.o
>  obj-$(CONFIG_DWMAC_SUN8I)	+= dwmac-sun8i.o
>  obj-$(CONFIG_DWMAC_SUN55I)	+= dwmac-sun55i.o
> +obj-$(CONFIG_DWMAC_SYNA)	+= dwmac-syna.o
>  obj-$(CONFIG_DWMAC_THEAD)	+= dwmac-thead.o
>  obj-$(CONFIG_DWMAC_ULTRARISC)	+= dwmac-ultrarisc.o
>  obj-$(CONFIG_DWMAC_DWC_QOS_ETH)	+= dwmac-dwc-qos-eth.o
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> new file mode 100644
> index 000000000000..b2cb47c0d39e
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> @@ -0,0 +1,165 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Synaptics DWMAC platform driver
> + *
> + * Copyright (C) 2026 Synaptics Incorporated
> + * Author: Jisheng Zhang <jszhang@kernel.org>
> + *
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/module.h>
> +#include <linux/mfd/syscon.h>
> +#include <linux/of.h>
> +#include <linux/of_device.h>
> +#include <linux/of_net.h>
> +#include <linux/platform_device.h>
> +#include <linux/regmap.h>
> +
> +#include "stmmac_platform.h"
> +
> +#define CTL_PHY_INTF_SEL	GENMASK(4, 1)
> +#define CTL_PHY_INTF_RGMII	FIELD_PREP(CTL_PHY_INTF_SEL, PHY_INTF_SEL_RGMII)
> +#define CTL_PHY_INTF_RMII	FIELD_PREP(CTL_PHY_INTF_SEL, PHY_INTF_SEL_RMII)
> +
> +#define SYNA_RGMII0_CTRL	0xa18
> +#define SYNA_RGMII1_CTRL	0xa3c
> +#define SYNA_TW_PORT_CTRL	0xa04
> +#define SYNA_MDIO_MASTER_SEL	BIT(4)
> +
> +struct syna_dwmac {
> +	struct plat_stmmacenet_data *plat;
> +	struct regmap *regmap;
> +	u32 rgmii_ctl;
> +	struct device *dev;
> +};
> +
> +/* Only one MAC can provide the shared external MDIO bus. */
> +static unsigned long syna_mdio_claimed;

If another SoC with this glue comes up without that muxing logic but instead
uses one mdio per MAC, this won't work anymore :) But I don't see another
clean way of doing the validation, let's roll with this for now,

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> +
> +static void syna_dwmac_release_mdio(void *data)
> +{
> +	clear_bit(0, &syna_mdio_claimed);
> +}
> +
> +static int syna_dwmac_claim_mdio(struct syna_dwmac *dwmac)
> +{
> +	if (!dwmac->plat->mdio_node ||
> +	    !of_device_is_available(dwmac->plat->mdio_node))
> +		return 0;
> +
> +	if (test_and_set_bit(0, &syna_mdio_claimed))
> +		return dev_err_probe(dwmac->dev, -EINVAL,
> +				     "Shared MDIO bus already claimed\n");
> +
> +	return devm_add_action_or_reset(dwmac->dev, syna_dwmac_release_mdio, NULL);
> +}
> +
> +static int syna_dwmac_set_phy_intf_sel(void *bsp_priv, u8 phy_intf_sel)
> +{
> +	struct syna_dwmac *dwmac = bsp_priv;
> +	u32 phyif;
> +
> +	switch (phy_intf_sel) {
> +	case PHY_INTF_SEL_RMII:
> +		phyif = CTL_PHY_INTF_RMII;
> +		break;
> +	case PHY_INTF_SEL_RGMII:
> +		phyif = CTL_PHY_INTF_RGMII;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return regmap_update_bits(dwmac->regmap, dwmac->rgmii_ctl, CTL_PHY_INTF_SEL, phyif);
> +}
> +
> +static int syna_dwmac_init(struct device *dev, void *priv)
> +{
> +	struct syna_dwmac *dwmac = priv;
> +	u32 mdio_sel;
> +
> +	/* Only the MAC providing the shared MDIO bus selects its master. */
> +	if (!dwmac->plat->mdio_node ||
> +	    !of_device_is_available(dwmac->plat->mdio_node))
> +		return 0;
> +
> +	/* Interface-control offsets identify the hardware MAC, unlike aliases. */
> +	switch (dwmac->rgmii_ctl) {
> +	case SYNA_RGMII0_CTRL:
> +		mdio_sel = 0;
> +		break;
> +	case SYNA_RGMII1_CTRL:
> +		mdio_sel = SYNA_MDIO_MASTER_SEL;
> +		break;
> +	default:
> +		return dev_err_probe(dev, -EINVAL,
> +				     "Unknown Ethernet interface register %#x\n",
> +				     dwmac->rgmii_ctl);
> +	}
> +
> +	return regmap_update_bits(dwmac->regmap, SYNA_TW_PORT_CTRL,
> +				  SYNA_MDIO_MASTER_SEL, mdio_sel);
> +}
> +
> +static int syna_dwmac_probe(struct platform_device *pdev)
> +{
> +	struct stmmac_resources stmmac_res;
> +	struct plat_stmmacenet_data *plat;
> +	struct syna_dwmac *dwmac;
> +	int ret;
> +
> +	ret = stmmac_get_platform_resources(pdev, &stmmac_res);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret,
> +				     "failed to get resources\n");
> +
> +	plat = devm_stmmac_probe_config_dt(pdev, stmmac_res.mac);
> +	if (IS_ERR(plat))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(plat),
> +				     "dt configuration failed\n");
> +
> +	dwmac = devm_kzalloc(&pdev->dev, sizeof(*dwmac), GFP_KERNEL);
> +	if (!dwmac)
> +		return -ENOMEM;
> +
> +	dwmac->regmap = syscon_regmap_lookup_by_phandle_args(pdev->dev.of_node,
> +							     "syna,syscon", 1,
> +							     &dwmac->rgmii_ctl);
> +	if (IS_ERR(dwmac->regmap))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(dwmac->regmap),
> +				     "Failed to get syscon regmap\n");
> +
> +	dwmac->dev = &pdev->dev;
> +	dwmac->plat = plat;
> +	plat->bsp_priv = dwmac;
> +	plat->init = syna_dwmac_init;
> +	plat->set_phy_intf_sel = syna_dwmac_set_phy_intf_sel;
> +
> +	ret = syna_dwmac_claim_mdio(dwmac);
> +	if (ret)
> +		return ret;
> +
> +	return devm_stmmac_pltfr_probe(pdev, plat, &stmmac_res);
> +}
> +
> +static const struct of_device_id syna_dwmac_match[] = {
> +	{ .compatible = "syna,sl2610-dwmac" },
> +	{ /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, syna_dwmac_match);
> +
> +static struct platform_driver syna_dwmac_driver = {
> +	.probe = syna_dwmac_probe,
> +	.driver = {
> +		.name = "syna-dwmac",
> +		.pm = &stmmac_pltfr_pm_ops,
> +		.of_match_table = syna_dwmac_match,
> +	},
> +};
> +module_platform_driver(syna_dwmac_driver);
> +
> +MODULE_AUTHOR("Jisheng Zhang <jszhang@kernel.org>");
> +MODULE_DESCRIPTION("Synaptics DWMAC platform driver");
> +MODULE_LICENSE("GPL");

