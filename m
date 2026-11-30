Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059033;
	b=jsDBPFH+Ln0L5mZ5nHSCE21tVDjPU4QyR0wCYqAVYCghssKBprH/Phcda/4ZJikiYkK5
	 Hi8ATmYbtcTwZsUW3FtB2ihx4W3rJ6mALAkv1UrJn9qGc2NVpaBraZEwXSiOMPjnoorf8
	 /Oy5HfxnlyjSwdXI5VSujzQ/jJXdhLcHEvCDthxXGU4uSamaTaAFIY+Onkzu/lMqGZsjB
	 tON3jffTmQkihlnF4BDFcshy/3HLvtbhwI4SI6j8GajH1SFu3InuQMVouEodyZN0TCQBt
	 vKbLIfSa5uTKgus7aoerv+tGgJJc44/+UrM8jTD6Ku2rHJ4NbZts1yjzGLl32QPRfKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0b9FbEuYzHgicYWHJgOssD8psY/ITmlSqD0QS0iCd8E=;
	b=q6CB0Dhb0K1sWmICUhvoSzjosKpPXWd3CsluU5CbY5kCu3FJlfzQj4Ptl6O0m5BKuJi/
	 ha3k9vLgqhqHGEcUDClb+Yvu/3kSa9sd92xJvVtCEXkb1muiYJ2+62WxUHKn08+No8gSM
	 jqBkfASTMJFS6zhRztYX7lEMTT2U9KEH4Om0DFO4fa1AUdPrBbrNOthWfAqnyy4e+WGO4
	 VQ0Jutlxnnfaaz+bPhXYfzqYLw7QUdV+5owJ6vvaB7Nx7jYX2R8WZjSo1WLJQK/oNxyT2
	 sLI9NJejY3lIaoY/aSxLn6CZh9JMEpSq48I8VB74OIIZi+DEC2DK/MnSKZVv/E5SuKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhQfHKXU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33468606A32A;
	Mon, 30 Nov 2026 17:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhQfHKXU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 790C71F00930;
	Mon, 30 Nov 2026 17:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059032;
	bh=0b9FbEuYzHgicYWHJgOssD8psY/ITmlSqD0QS0iCd8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jhQfHKXUwAMDtd9Tnb/nyr/9ez8dnHaHSCzBYcOgVnwtooKy3Okj8X1RelrEWVhuU
	 /G/3gvXJ9YQDFZ0MQBIOiB33NKAKAssSW7mvOmGfyXS+wQpC1RCGRTkY5mtZ+kkMtT
	 G3V8iEkxEPCj+7Djb0aBtaScNUa7kxtiRuLfigwlWoggv3bWTO2jIiKrGw7JR8wKpo
	 7P0RmTf6wf3SAizQ0Vvlw5SJywmpt9nnJAbFa+a8f+hL7XQjDPaE4mbyvIdBlSiIHt
	 NqHMzWZ4F+zQkTQ44ByHUREjaCEU4Ln9+31HVhmD6vxOUZHriN1i66gZNp97xBJTA3
	 LmS8HIsqnNKCg==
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2 2/2] net: stmmac: Add glue layer for Synaptics SL2610 SoC
Date: Tue,  1 Dec 2026 00:56:39 +0800
Message-ID: <20261130165639.12839-3-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130165639.12839-1-jszhang@kernel.org>
References: <20261130165639.12839-1-jszhang@kernel.org>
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

Add dwmac glue driver to support the DesignWare-based GMAC controllers
in the Synaptics SL2610 SoC.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  11 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 141 ++++++++++++++++++
 3 files changed, 153 insertions(+)
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0b3f0d63216f..0c7988546e57 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3811,6 +3811,7 @@ F:	Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
 F:	arch/arm/boot/dts/synaptics/
 F:	arch/arm/mach-berlin/
 F:	arch/arm64/boot/dts/synaptics/
+F:	drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
 
 ARM/TEGRA HDMI CEC SUBSYSTEM SUPPORT
 M:	Hans Verkuil <hverkuil@kernel.org>
diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
index c6559e749c0c..79ffebcaba0e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
+++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
@@ -310,6 +310,17 @@ config DWMAC_SUN55I
 	  stmmac device driver. This driver is used for A523/T527
 	  GMAC200 ethernet controller.
 
+config DWMAC_SYNA
+	tristate "Synaptics SL2610 DWMAC support"
+	depends on OF && HAS_DMA && (ARCH_BERLIN || COMPILE_TEST)
+	select MFD_SYSCON
+	help
+	  Support for the Synaptics SL2610 DesignWare Ethernet MAC glue.
+	  This configures the PHY interface through the system controller.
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
index 000000000000..0bc440606584
--- /dev/null
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
@@ -0,0 +1,141 @@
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
+#include <linux/module.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
+#include <linux/of_device.h>
+#include <linux/of_net.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+#include "stmmac_platform.h"
+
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
+	struct device *dev;
+};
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
+		dev_err(dwmac->dev, "unsupported phy interface %s\n",
+			phy_modes(phy_intf_sel));
+		return -EINVAL;
+	}
+
+	return regmap_update_bits(dwmac->regmap, dwmac->rgmii_ctl, CTL_PHY_INTF_SEL, phyif);
+}
+
+static int syna_dwmac_init(struct device *dev, void *priv)
+{
+	struct syna_dwmac *dwmac = priv;
+	u32 mdio_sel;
+
+	/* Only the MAC providing the shared MDIO bus selects its master. */
+	if (!dwmac->plat->mdio_node ||
+	    !of_device_is_available(dwmac->plat->mdio_node))
+		return 0;
+
+	/* Interface-control offsets identify the hardware MAC, unlike aliases. */
+	switch (dwmac->rgmii_ctl) {
+	case SYNA_RGMII0_CTRL:
+		mdio_sel = 0;
+		break;
+	case SYNA_RGMII1_CTRL:
+		mdio_sel = SYNA_MDIO_MASTER_SEL;
+		break;
+	default:
+		return dev_err_probe(dev, -EINVAL,
+				     "Unknown Ethernet interface register %#x\n",
+				     dwmac->rgmii_ctl);
+	}
+
+	return regmap_update_bits(dwmac->regmap, SYNA_TW_PORT_CTRL,
+				  SYNA_MDIO_MASTER_SEL, mdio_sel);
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
+	dwmac->dev = &pdev->dev;
+	dwmac->plat = plat;
+	plat->bsp_priv = dwmac;
+	plat->init = syna_dwmac_init;
+	plat->set_phy_intf_sel = syna_dwmac_set_phy_intf_sel;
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

