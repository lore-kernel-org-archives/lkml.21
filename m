Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341182;
	b=C8zNM9meajFnvShz4z5WgrLNOc7SGpqyN6DYN562fwL5HeijdIac2pIzhz8D7TRMO5lK
	 16in03R8XWlrxHwTd+7IgM7JbwbXyyQzCxqXZQqHQg2AqlPeEDXdlltS3l2DyxwU9Wlg+
	 KHUzE6OYaEElSXVqYAX7wd4XYiTI95nRuA22qOairLjmbV6tU1Hn2iInQPA9hLXTzvOcw
	 5bSPfTXEQ5b5MXiEDlWkspfPJlOOIZ9Oiz9sqWjJueFk3C143Ix/I0TMfdHQGurtEz6tP
	 vyyyx7JsqhgT9bpu2BcEDib3M3/n8kVKbmNG1gyF2CN2GLBNChjoMhif8uRHCD13PxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ga9GMe/i/mxKkfJ70b/SlRs7AgZV38CcuUl0H/MLmek=;
	b=NaaDG/WpzkFgxUW7anAmyzc+9KHZtFClQEWW9YCihjsuGzmEzH0JgHSqLJded7UNV7bf
	 IQSaPg4VoCGKpyM5vrduYTGDniuEgoF7HblUAyqgWAA2c5vz7SOgpX5XjGKKCfrL/2mMl
	 r2z4Tm7SDUDk2fCIpjfHV/Hby/KkeUlUucvS9E/pVgqU/4pZJ2toxO+/HticI7PQGiioU
	 c8lqVQDDcgpsK6W0s8E6Z/hLNpkPEaWZRElX5JcmQJWTxNgFtmxxXE4T5IY3n7/l/3JOe
	 QGfJoEnbw59IQXvusbr1uv8kqGWrHDoULvb+iUjo5HKmZT57+pmmsHfZGEJVfXFJ84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLXt5bFO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80610606A326;
	Tue, 15 Dec 2026 13:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLXt5bFO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E369E1F00936;
	Tue, 15 Dec 2026 13:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341182;
	bh=Ga9GMe/i/mxKkfJ70b/SlRs7AgZV38CcuUl0H/MLmek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VLXt5bFObXgIf8LMN/hLe0h/7u8BIqfosJEb8wJmChw7d3rHsal/uZTH9GMGXwyrj
	 t+PXyk6DSwyYBZDlRz4N5qUaVOv/6nCeN7KzIP2cIMCsl9exn0tpvgex+B9YWm9RlZ
	 d5jioryaYpiFcGjpzej/to42j30vbnN6dUo7NwP+l8xtr1bSsZ29csjJpH5hkTXbZQ
	 1nNCBNgbwmRgYXgYrK/Ja/mUW1UZrrc6T3J88smYfP5WsaVYXh93TDrZ64pFzsYeaO
	 DAp9e669pDCYHrnPuw1Es+ByyYZ2GjWjG3o20M693VKDrrBDMyeEjJIS7X9F8Ch6n4
	 GDW4O9CBHh8hg==
From: Jisheng Zhang <jszhang@kernel.org>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	richard.genoud@bootlin.com
Subject: [PATCH net-next v8 2/2] net: stmmac: Add glue layer for Synaptics SL2610 SoC
Date: Tue, 15 Dec 2026 21:05:41 +0800
Message-ID: <20261215130541.17085-3-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215130541.17085-1-jszhang@kernel.org>
References: <20261215130541.17085-1-jszhang@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a glue driver for the DesignWare-based GMAC controllers in the
Synaptics SL2610 SoC. Configure the PHY interface mode and the routing
of the shared MDC/MDIO signals through the system controller.

The two MACs have separate MDIO controllers but share one external MDIO
bus. Require an explicit, enabled MDIO child node on the MAC providing
that bus and disable the legacy MDIO auto-probe path. Describe all PHYs
under that child; the other MAC references its PHY through phy-handle
and omits or disables its MDIO child. Either MAC can provide the bus,
including on boards using only one MAC.

Validate the Ethernet interface control offset for every MAC during
probe. This offset also identifies the hardware instance used to select
the MDIO controller, independently of DT aliases. Only the bus provider
programs the shared routing selector, including when its init callback
runs on resume.

Reserve the shared bus with an atomic driver-wide claim because the MACs
probe independently but control the same routing selector. Reject a
second provider with -EINVAL to prevent it from redirecting the bus away
from the first. This rejects the second MAC's probe as an invalid DT
configuration. Release the claim on probe failure or driver removal,
after any registered MDIO bus has been removed

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  14 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 175 ++++++++++++++++++
 3 files changed, 190 insertions(+)
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
index c6559e749c0c..c3346b686999 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
+++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
@@ -310,6 +310,20 @@ config DWMAC_SUN55I
 	  stmmac device driver. This driver is used for A523/T527
 	  GMAC200 ethernet controller.
 
+config DWMAC_SYNA
+	tristate "Synaptics SL2610 DWMAC support"
+	depends on OF && HAS_DMA && (ARCH_BERLIN || COMPILE_TEST)
+	select MFD_SYSCON
+	help
+	  Support for the Synaptics SL2610 DesignWare Ethernet MAC glue.
+	  This configures the PHY interface and selects the controller for
+	  the shared external MDIO bus through the system controller. Only
+	  one MAC may have an enabled MDIO child node; the other MAC uses
+	  phy-handle to reference PHYs on that bus.
+
+	  To compile this driver as a module, choose M here. The module
+	  will be called dwmac-syna.
+
 config DWMAC_THEAD
 	tristate "T-HEAD dwmac support"
 	depends on OF && (ARCH_THEAD || COMPILE_TEST)
diff --git a/drivers/net/ethernet/stmicro/stmmac/Makefile b/drivers/net/ethernet/stmicro/stmmac/Makefile
index b16a456b730e..d132353e9403 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Makefile
+++ b/drivers/net/ethernet/stmicro/stmmac/Makefile
@@ -35,6 +35,7 @@ obj-$(CONFIG_DWMAC_STM32)	+= dwmac-stm32.o
 obj-$(CONFIG_DWMAC_SUNXI)	+= dwmac-sunxi.o
 obj-$(CONFIG_DWMAC_SUN8I)	+= dwmac-sun8i.o
 obj-$(CONFIG_DWMAC_SUN55I)	+= dwmac-sun55i.o
+obj-$(CONFIG_DWMAC_SYNA)	+= dwmac-syna.o
 obj-$(CONFIG_DWMAC_THEAD)	+= dwmac-thead.o
 obj-$(CONFIG_DWMAC_ULTRARISC)	+= dwmac-ultrarisc.o
 obj-$(CONFIG_DWMAC_DWC_QOS_ETH)	+= dwmac-dwc-qos-eth.o
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
new file mode 100644
index 000000000000..07f60e152d44
--- /dev/null
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
@@ -0,0 +1,175 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Synaptics DWMAC platform driver
+ *
+ * Copyright (C) 2026 Synaptics Incorporated
+ * Author: Jisheng Zhang <jszhang@kernel.org>
+ *
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/module.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
+#include <linux/of_device.h>
+#include <linux/of_mdio.h>
+#include <linux/of_net.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+#include "stmmac_platform.h"
+
+/* PHY interface selector occupies bits [4:1], but bit 4 is unused. */
+#define CTL_PHY_INTF_SEL	GENMASK(4, 1)
+#define CTL_PHY_INTF_RGMII	FIELD_PREP(CTL_PHY_INTF_SEL, PHY_INTF_SEL_RGMII)
+#define CTL_PHY_INTF_RMII	FIELD_PREP(CTL_PHY_INTF_SEL, PHY_INTF_SEL_RMII)
+
+#define SYNA_RGMII0_CTRL	0xa18
+#define SYNA_RGMII1_CTRL	0xa3c
+#define SYNA_TW_PORT_CTRL	0xa04
+#define SYNA_MDIO_MASTER_SEL	BIT(4)
+
+struct syna_dwmac {
+	struct plat_stmmacenet_data *plat;
+	struct regmap *regmap;
+	u32 rgmii_ctl;
+	u32 mdio_sel;
+	struct device *dev;
+};
+
+/* Only one MAC can provide the shared external MDIO bus. */
+static unsigned long syna_mdio_claimed;
+
+static void syna_dwmac_release_mdio(void *data)
+{
+	clear_bit(0, &syna_mdio_claimed);
+}
+
+static int syna_dwmac_claim_mdio(struct syna_dwmac *dwmac)
+{
+	if (!dwmac->plat->mdio_bus_data)
+		return 0;
+
+	if (test_and_set_bit(0, &syna_mdio_claimed))
+		return dev_err_probe(dwmac->dev, -EINVAL,
+				     "Shared MDIO bus already claimed\n");
+
+	return devm_add_action_or_reset(dwmac->dev, syna_dwmac_release_mdio, NULL);
+}
+
+static int syna_dwmac_set_phy_intf_sel(void *bsp_priv, u8 phy_intf_sel)
+{
+	struct syna_dwmac *dwmac = bsp_priv;
+	u32 phyif;
+
+	switch (phy_intf_sel) {
+	case PHY_INTF_SEL_RMII:
+		phyif = CTL_PHY_INTF_RMII;
+		break;
+	case PHY_INTF_SEL_RGMII:
+		phyif = CTL_PHY_INTF_RGMII;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return regmap_update_bits(dwmac->regmap, dwmac->rgmii_ctl, CTL_PHY_INTF_SEL, phyif);
+}
+
+static int syna_dwmac_init(struct device *dev, void *priv)
+{
+	struct syna_dwmac *dwmac = priv;
+
+	/* Only the MAC providing the shared MDIO bus selects its master. */
+	if (!dwmac->plat->mdio_bus_data)
+		return 0;
+
+	return regmap_update_bits(dwmac->regmap, SYNA_TW_PORT_CTRL,
+				  SYNA_MDIO_MASTER_SEL, dwmac->mdio_sel);
+}
+
+static int syna_dwmac_probe(struct platform_device *pdev)
+{
+	struct stmmac_resources stmmac_res;
+	struct plat_stmmacenet_data *plat;
+	struct syna_dwmac *dwmac;
+	int ret;
+
+	ret = stmmac_get_platform_resources(pdev, &stmmac_res);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret,
+				     "failed to get resources\n");
+
+	plat = devm_stmmac_probe_config_dt(pdev, stmmac_res.mac);
+	if (IS_ERR(plat))
+		return dev_err_probe(&pdev->dev, PTR_ERR(plat),
+				     "dt configuration failed\n");
+
+	/* Require an explicit, enabled MDIO child; do not scan a legacy bus. */
+	if (!of_device_is_available(plat->mdio_node)) {
+		if (!plat->phy_node && !of_phy_is_fixed_link(pdev->dev.of_node))
+			return dev_err_probe(&pdev->dev, -EINVAL,
+					     "phy-handle or fixed-link required without an enabled MDIO node\n");
+
+		devm_kfree(&pdev->dev, plat->mdio_bus_data);
+		plat->mdio_bus_data = NULL;
+	}
+
+	dwmac = devm_kzalloc(&pdev->dev, sizeof(*dwmac), GFP_KERNEL);
+	if (!dwmac)
+		return -ENOMEM;
+
+	dwmac->regmap = syscon_regmap_lookup_by_phandle_args(pdev->dev.of_node,
+							     "syna,syscon", 1,
+							     &dwmac->rgmii_ctl);
+	if (IS_ERR(dwmac->regmap))
+		return dev_err_probe(&pdev->dev, PTR_ERR(dwmac->regmap),
+				     "Failed to get syscon regmap\n");
+
+	/* Interface-control offsets identify the hardware MAC, unlike aliases. */
+	switch (dwmac->rgmii_ctl) {
+	case SYNA_RGMII0_CTRL:
+		dwmac->mdio_sel = 0;
+		break;
+	case SYNA_RGMII1_CTRL:
+		dwmac->mdio_sel = SYNA_MDIO_MASTER_SEL;
+		break;
+	default:
+		return dev_err_probe(&pdev->dev, -EINVAL,
+				     "Unknown Ethernet interface register %#x\n",
+				     dwmac->rgmii_ctl);
+	}
+
+	dwmac->dev = &pdev->dev;
+	dwmac->plat = plat;
+	plat->bsp_priv = dwmac;
+	plat->init = syna_dwmac_init;
+	plat->set_phy_intf_sel = syna_dwmac_set_phy_intf_sel;
+
+	ret = syna_dwmac_claim_mdio(dwmac);
+	if (ret)
+		return ret;
+
+	return devm_stmmac_pltfr_probe(pdev, plat, &stmmac_res);
+}
+
+static const struct of_device_id syna_dwmac_match[] = {
+	{ .compatible = "syna,sl2610-dwmac" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, syna_dwmac_match);
+
+static struct platform_driver syna_dwmac_driver = {
+	.probe = syna_dwmac_probe,
+	.driver = {
+		.name = "syna-dwmac",
+		.pm = &stmmac_pltfr_pm_ops,
+		.of_match_table = syna_dwmac_match,
+	},
+};
+module_platform_driver(syna_dwmac_driver);
+
+MODULE_AUTHOR("Jisheng Zhang <jszhang@kernel.org>");
+MODULE_DESCRIPTION("Synaptics DWMAC platform driver");
+MODULE_LICENSE("GPL");
-- 
2.55.0

