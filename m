Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467834;
	b=fwMjLsVrhQqcWDTqv1eTLHsmruw8VguQllu5UuyImuOuBbtgopzcfNlcFP7XrgR8kPZP
	 ep3+tL5A4j5TWyXZDSYr1Xwau8XcFyA12OYLi5rc11niKOab5aylIBgQw8HPQVbYNWtI7
	 d3Y3PZL0iUdootWHDA+aIwtpOd6EjaYn6Y9nV+27bOwPaIxwaa2NS6DjDlAJDD+5sQBBP
	 zeX8+tmCD+ZSkyb9arQ12TugcBc/doBw1f5OxSqYhwPdCjbVvgUBJvw+abjWQsC+HPdAL
	 jKm6O9T8g2eZcdTL421ptDieRE+i88vE3DChyk4fizSHUa/umQQZBO5lDsB55OxTdVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467834;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Scanned-By;
	bh=d95w6hvZccAoEdbmTQ5gDR7nspYYZOsH2cq+R0QVIwc=;
	b=YRC9TPuO1BubqrEWfvLC93nJJhD6Is5H/+FeoiFobCdrNeXJ5DVX2T7dsFX7fgA7KFMF
	 v9r+P3/9RoOKTFs7wVxhiXR0tRR5Mxcf0ma/GH3R/Mt+9CowQklJe3TOv5USbTRZPOjHg
	 XEquQl2DegfaX824A+OT/j8MebEnWOfjyuyRzDxx/fKQRI3e3GfZO2IfVrpzdAd/LUxdk
	 9nl2V+7a83kp6NygHLLqej4HQnmKfJ9wbfrVO/FyGGawUzoC7KHkJABBgl285O+nswpFL
	 7wghMcBvI8u5K2v55dqpnYHvKslDzSnUDCqoKKTLzftqFcKPIzrcJrDjJ6zCcydSJ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gfUemw0e;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAD4606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BAD4606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gfUemw0e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798467833;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d95w6hvZccAoEdbmTQ5gDR7nspYYZOsH2cq+R0QVIwc=;
	b=gfUemw0e5EckYXS5aXhEYq59soSe5A+9+jOYISJJ2o6m5KNg2H99/GqkTIAIra+WPu87Gl
	96xAV3x8/vYiiT/lw9ccEef18eGYgC6tobtIbRco9JhcO8Mo+/1AWBGxZa31r/C5Ch1/2O
	PCVX1I5ycO2/oNAUVzVpy6VQlRKSiEU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-618-I2H2CXNZM0mjUlOpcUAVuQ-1; Mon,
 28 Dec 2026 14:23:48 +0000
X-MC-Unique: I2H2CXNZM0mjUlOpcUAVuQ-1
X-Mimecast-MFC-AGG-ID: I2H2CXNZM0mjUlOpcUAVuQ_1798467826
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A747419560AA;
	Mon, 28 Dec 2026 14:23:45 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E5D58195608B;
	Mon, 28 Dec 2026 14:23:40 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Date: Mon, 28 Dec 2026 15:23:14 +0100
Subject: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
In-Reply-To: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
 Junzhong Pan <junzhong.pan@spacemit.com>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Iker Pedrosa <ipedrosa@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Add a driver for the dedicated USB 3.0 PHY of USB Port A, the dual-role
port of the SpacemiT K3 SoC. Ports B, C and D are served by the combo
PHY driver; this PHY sits outside the combo matrix and consists of two
identical register copies, of which the APMU Type-C orientation mux
selects one.

Without a driver the SuperSpeed PHY stays unconfigured and blocks even
high-speed enumeration on this port.

The register init sequence and the rcal calibration are shared with the
combo driver through phy-k3-common.c. At probe, any orientation override
left by the firmware is cleared so the DIR pin of the CC controller
controls the mux; boards that drive the orientation in software get a
Type-C switch instead.

Based on the driver by Junzhong Pan <junzhong.pan@spacemit.com> from the
SpacemiT downstream tree.

Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 drivers/phy/spacemit/Kconfig       |  12 ++
 drivers/phy/spacemit/Makefile      |   1 +
 drivers/phy/spacemit/phy-k3-usb3.c | 287 +++++++++++++++++++++++++++++++++++++
 3 files changed, 300 insertions(+)

diff --git a/drivers/phy/spacemit/Kconfig b/drivers/phy/spacemit/Kconfig
index b5f36621b207..edc8ccdae0f7 100644
--- a/drivers/phy/spacemit/Kconfig
+++ b/drivers/phy/spacemit/Kconfig
@@ -42,3 +42,15 @@ config PHY_SPACEMIT_K3_COMBO_PHY
 	  driver takes care of enabling and clock setup and will be used
 	  by K3 dwc3 driver.
 	  If unsure, say N.
+
+config PHY_SPACEMIT_K3_USB3_PHY
+	tristate "SpacemiT K3 USB3 Port A PHY support"
+	depends on (ARCH_SPACEMIT || COMPILE_TEST) && OF
+	depends on TYPEC || !TYPEC
+	select PHY_SPACEMIT_K3_COMMON_OPS
+	default ARCH_SPACEMIT
+	help
+	  Enable this to support the dedicated USB 3.0 PHY of USB Port A
+	  (the dual-role port) in the SpacemiT K3 SoC. Ports B, C and D
+	  are served by the combo PHY driver instead.
+	  If unsure, say N.
diff --git a/drivers/phy/spacemit/Makefile b/drivers/phy/spacemit/Makefile
index f679c1851b4f..cba46a210514 100644
--- a/drivers/phy/spacemit/Makefile
+++ b/drivers/phy/spacemit/Makefile
@@ -3,3 +3,4 @@ obj-$(CONFIG_PHY_SPACEMIT_K1_PCIE)		+= phy-k1-pcie.o
 obj-$(CONFIG_PHY_SPACEMIT_K1_USB2)		+= phy-k1-usb2.o
 obj-$(CONFIG_PHY_SPACEMIT_K3_COMBO_PHY)		+= phy-k3-combo.o
 obj-$(CONFIG_PHY_SPACEMIT_K3_COMMON_OPS)	+= phy-k3-common.o
+obj-$(CONFIG_PHY_SPACEMIT_K3_USB3_PHY)		+= phy-k3-usb3.o
diff --git a/drivers/phy/spacemit/phy-k3-usb3.c b/drivers/phy/spacemit/phy-k3-usb3.c
new file mode 100644
index 000000000000..0331fc7eebfc
--- /dev/null
+++ b/drivers/phy/spacemit/phy-k3-usb3.c
@@ -0,0 +1,287 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SpacemiT K3 USB3 Port A PHY driver
+ *
+ * Copyright (c) 2025 SpacemiT Technology Co. Ltd
+ * Copyright (c) 2026 Iker Pedrosa <ipedrosa@redhat.com>
+ *
+ * The K3 SoC embeds a dedicated USB 3.0 PHY for USB Port A (the
+ * dual-role port), separate from the PCIe/USB3 combo-matrix PHYs that
+ * serve ports B, C and D (phy-k3-combo.c). The PHY consists of two
+ * identical register copies; the APMU Type-C orientation mux selects
+ * which copy drives the SuperSpeed lanes, either autonomously from
+ * the DIR pin of the CC controller or by software through the Type-C
+ * switch class.
+ *
+ * The register init sequence is shared with the combo driver through
+ * phy-k3-common.c.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/io.h>
+#include <linux/mfd/syscon.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <linux/usb/typec_mux.h>
+
+#include "phy-k3-common.h"
+
+/* APMU: Type-C orientation mux (PMUA_TYPEC_CTRL) */
+#define PMUA_TYPEC_CTRL			0x110
+#define TYPEC_ORIENT_FLIP		BIT(2)
+#define TYPEC_ORIENT_OVRD_EN		BIT(3)
+#define TYPEC_ORIENT_OVRD		BIT(4)
+
+/* PHY registers not handled by phy-k3-common.c */
+#define PHY_OVERRIDE			0x18
+#define PHY_OVERRIDE_MPU_U3		BIT(17)
+#define PHY_OVERRIDE_CFG_MPU_U3		BIT(16)
+
+#define PHY_MODE_CFG			0x0c
+#define CFG_LFPS_RX_FILTER_EN		BIT(11)
+
+#define PHY_PU_SEL			0x40
+#define PHY_PU_CFG_STATUS		BIT(9)
+#define PHY_PU_OVRD_STATUS		BIT(10)
+
+#define PHY_CLK_CFG			0x08
+#define CFG_SW_INIT_DONE		BIT(11)
+
+#define K3_USB3_NUM_PHY			2
+
+struct k3_usb3_phy {
+	struct device *dev;
+	void __iomem *bases[K3_USB3_NUM_PHY];
+	struct regmap *apmu;
+	struct regmap *apb_spare;
+#if IS_ENABLED(CONFIG_TYPEC)
+	struct typec_switch_dev *sw;
+#endif
+};
+
+static int k3_usb3_phy_init(struct phy *phy)
+{
+	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
+	u32 val;
+	int i, ret;
+
+	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
+		/* Power the PHY up: clear the power-down override */
+		val = readl(k3->bases[i] + PHY_OVERRIDE);
+		val = u32_replace_bits(val, 0, PHY_OVERRIDE_CFG_MPU_U3 | PHY_OVERRIDE_MPU_U3);
+		writel(val, k3->bases[i] + PHY_OVERRIDE);
+
+		ret = k3_usb3phy_init_port(k3->dev, k3->bases[i]);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int k3_usb3_phy_exit(struct phy *phy)
+{
+	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
+	u32 val;
+	int i;
+
+	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
+		/*
+		 * Return the PHY to its unconfigured state: the PLL
+		 * will not re-lock until CFG_SW_INIT_DONE is set again.
+		 */
+		val = readl(k3->bases[i] + PHY_CLK_CFG);
+		val &= ~CFG_SW_INIT_DONE;
+		writel(val, k3->bases[i] + PHY_CLK_CFG);
+
+		/* Power the PHY down: force the override value */
+		val = readl(k3->bases[i] + PHY_OVERRIDE);
+		val &= ~PHY_OVERRIDE_CFG_MPU_U3;
+		val |= PHY_OVERRIDE_MPU_U3;
+		writel(val, k3->bases[i] + PHY_OVERRIDE);
+	}
+
+	return 0;
+}
+
+static int k3_usb3_phy_power_on(struct phy *phy)
+{
+	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
+	u32 val;
+	int i;
+
+	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
+		/*
+		 * Enable the LFPS RX filter. It needs the SoC 24 MHz clock,
+		 * which is in the PM domain and gated off during system sleep,
+		 * hence the power_on/power_off pairing instead of doing it in
+		 * .init().
+		 */
+		val = readl(k3->bases[i] + PHY_MODE_CFG);
+		val |= CFG_LFPS_RX_FILTER_EN;
+		writel(val, k3->bases[i] + PHY_MODE_CFG);
+	}
+
+	return 0;
+}
+
+static int k3_usb3_phy_power_off(struct phy *phy)
+{
+	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
+	u32 val;
+	int i;
+
+	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
+		/* Disable the LFPS RX filter */
+		val = readl(k3->bases[i] + PHY_MODE_CFG);
+		val &= ~CFG_LFPS_RX_FILTER_EN;
+		writel(val, k3->bases[i] + PHY_MODE_CFG);
+	}
+
+	return 0;
+}
+
+static const struct phy_ops k3_usb3_porta_phy_ops = {
+	.init		= k3_usb3_phy_init,
+	.exit		= k3_usb3_phy_exit,
+	.power_on	= k3_usb3_phy_power_on,
+	.power_off	= k3_usb3_phy_power_off,
+	.owner		= THIS_MODULE,
+};
+
+#if IS_ENABLED(CONFIG_TYPEC)
+static int k3_usb3_phy_switch_set(struct typec_switch_dev *sw,
+				  enum typec_orientation orientation)
+{
+	struct k3_usb3_phy *k3 = typec_switch_get_drvdata(sw);
+	u32 val = TYPEC_ORIENT_OVRD_EN;
+
+	if (orientation == TYPEC_ORIENTATION_REVERSE)
+		val |= TYPEC_ORIENT_OVRD;
+
+	return regmap_update_bits(k3->apmu, PMUA_TYPEC_CTRL,
+				  TYPEC_ORIENT_OVRD_EN | TYPEC_ORIENT_OVRD,
+				  val);
+}
+
+static void k3_usb3_typec_unregister(void *data)
+{
+	struct k3_usb3_phy *k3 = data;
+
+	typec_switch_unregister(k3->sw);
+}
+
+static int k3_usb3_typec_register(struct k3_usb3_phy *k3)
+{
+	struct typec_switch_desc sw_desc = {};
+	struct device *dev = k3->dev;
+
+	sw_desc.drvdata = k3;
+	sw_desc.name = dev_name(dev);
+	sw_desc.fwnode = dev_fwnode(dev);
+	sw_desc.set = k3_usb3_phy_switch_set;
+	k3->sw = typec_switch_register(dev, &sw_desc);
+	if (IS_ERR(k3->sw)) {
+		return dev_err_probe(dev, PTR_ERR(k3->sw),
+				     "failed to register typec switch\n");
+	}
+
+	return devm_add_action_or_reset(dev, k3_usb3_typec_unregister, k3);
+}
+#else
+static int k3_usb3_typec_register(struct k3_usb3_phy *k3)
+{
+	return dev_err_probe(k3->dev, -EINVAL,
+			     "orientation-switch requires CONFIG_TYPEC\n");
+}
+#endif
+
+static int k3_usb3_phy_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct k3_usb3_phy *k3;
+	struct phy_provider *provider;
+	struct phy *phy;
+	int i, ret;
+
+	k3 = devm_kzalloc(dev, sizeof(*k3), GFP_KERNEL);
+	if (!k3)
+		return -ENOMEM;
+	k3->dev = dev;
+
+	for (i = 0; i < K3_USB3_NUM_PHY; i++)
+		if (!platform_get_resource(pdev, IORESOURCE_MEM, i))
+			return dev_err_probe(dev, -EINVAL,
+					     "expected %d register regions\n",
+					     K3_USB3_NUM_PHY);
+
+	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
+		k3->bases[i] = devm_platform_ioremap_resource(pdev, i);
+		if (IS_ERR(k3->bases[i]))
+			return dev_err_probe(dev, PTR_ERR(k3->bases[i]),
+					     "error mapping registers\n");
+	}
+
+	k3->apmu =
+		syscon_regmap_lookup_by_phandle(dev_of_node(dev), "spacemit,apmu");
+	if (IS_ERR(k3->apmu))
+		return dev_err_probe(dev, PTR_ERR(k3->apmu),
+				     "spacemit,apmu lookup failed");
+
+	k3->apb_spare = syscon_regmap_lookup_by_phandle(dev_of_node(dev),
+							"spacemit,apb-spare");
+	if (IS_ERR(k3->apb_spare))
+		return dev_err_probe(dev, PTR_ERR(k3->apb_spare),
+				     "spacemit,apb-spare lookup failed");
+
+	ret = k3_phy_calibrate(k3->apb_spare);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to calibrate phy\n");
+
+	/*
+	 * Clear any orientation override left by the firmware so the
+	 * DIR pin of the CC controller controls the mux.
+	 */
+	ret = regmap_update_bits(k3->apmu, PMUA_TYPEC_CTRL,
+				 TYPEC_ORIENT_FLIP | TYPEC_ORIENT_OVRD_EN |
+				 TYPEC_ORIENT_OVRD, 0);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to clear orientation override\n");
+
+	phy = devm_phy_create(dev, NULL, &k3_usb3_porta_phy_ops);
+	if (IS_ERR(phy))
+		return dev_err_probe(dev, PTR_ERR(phy),
+				     "failed to create phy\n");
+	phy_set_drvdata(phy, k3);
+
+	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
+	if (IS_ERR(provider))
+		return dev_err_probe(dev, PTR_ERR(provider),
+				     "error registering provider\n");
+
+	if (device_property_read_bool(dev, "orientation-switch"))
+		return k3_usb3_typec_register(k3);
+
+	return 0;
+}
+
+static const struct of_device_id k3_usb3_phy_of_match[] = {
+	{ .compatible = "spacemit,k3-usb3-phy" },
+	{ },
+};
+MODULE_DEVICE_TABLE(of, k3_usb3_phy_of_match);
+
+static struct platform_driver k3_usb3_phy_driver = {
+	.probe = k3_usb3_phy_probe,
+	.driver = {
+		.name = "spacemit,k3-usb3-phy",
+		.of_match_table = k3_usb3_phy_of_match,
+	},
+};
+module_platform_driver(k3_usb3_phy_driver);
+
+MODULE_DESCRIPTION("SpacemiT K3 USB3 Port A PHY driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

