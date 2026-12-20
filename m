Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781459;
	b=r29qyEdvk51Yzhw22AYyObSR+G2wzJDiGUsZMBjVgiixZVbS06ASnlseB/RVjrGg0Tj3
	 khnxESZ1ASzdZj29iHDdLuyY9H1moo/bKoFLy/GLOavw6iFKTpNcvPK1xhCiZ87GiPynv
	 dMweZNPdZSJBXGkClErn//zu9/LAZ6qX7ZOkcoAtV/QWSTB0R7ntrPUWh8nKX0CEkI2pd
	 TR3bQHZMp48n5+7c4xU0AifGmAA07QF7CWpsZcP9rYXcGbpUb7DCltb3MI7NiTByJUkEt
	 3ksrS01idgbrg1hLMjDGfpD7MH6asZwG3UnemI51OVaossrEqkzlH0t8tKwJcDvmK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781459;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=XLpAKAIA0xKyzZ6c5D6FxSUrsgB+NneNF91USq1e6ME=;
	b=gm2odWUYBm/InHdvriLd3DkXWHJ0PVLUlDbFW6fZ19a39R5vmt3JKZEwBd3p0VCwmO8B
	 qY4zxFV48Rue3aIdvgOQfPBLvODIy2WWCt0458L/yh7TfQWPBnnT5eIOziBD4Y6kwoUGS
	 7GesOSY2FBWAxA73pgeP7ZiSoGbbEOVckJHxoxtCos9KwihPNoB9x/udSjBu8BmSygtnF
	 cn5FZxXJeydIBM0YnudkrPB9xMgg1Qq/t299Q3MMlpsmrXcegJyGXlb0mPZUDU7ELDD4I
	 E+QyFwNVJ1mx9oEAKhPcw3CV1/1+AcwASQMZutmIzQZF4CVIgrq0Y5yrkb932x+79sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=aX7tax17;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D881B606A332;
	Sun, 20 Dec 2026 15:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D881B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=aX7tax17
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BKFi9Vy94057700, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797781449; bh=XLpAKAIA0xKyzZ6c5D6FxSUrsgB+NneNF91USq1e6ME=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=aX7tax17VNOFsH9B+lPyKsl8Pm9xwuetJ8/xYXo/5zqNBbaO24IIsia2qXh+gyQUd
	 vsxKhhaG67tmM/N9NvfniV7kBVh9YlMrNElSDKXCIB4grI1T8zQvOJO9OYg9Yy8Hjk
	 fUo2z7yeBJu8tqW2r+UVd84zLJmC7/cLgkC9NWOKsiDT24EX8GJDyOxNSRQBrTl/QR
	 VxOgzp/7PQdxmlglr5LkSNhs6K16pcGHVamv0svLLHukIXy3qFcN/vb/P4igC7Z+Ac
	 5iykaRkgeatFt7k5x17FuVBdDCGNX0F+tlovpr7V7jx0vPNDuBLzL3JbdDbzlHu2uM
	 8OLXklBBswAtw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BKFi9Vy94057700
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 20 Dec 2026 23:44:09 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 23:44:10 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 23:44:09 +0800
Received: from cn1dhc-k02 (172.21.252.101) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Sun, 20 Dec 2026 23:44:09 +0800
From: Yu-Chun Lin <eleanor.lin@realtek.com>
To: <lee@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>, <tglx@kernel.org>, <radu@rendec.net>
CC: <mfd@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <james.tai@realtek.com>,
	<cy.huang@realtek.com>, <stanley_chang@realtek.com>,
	<eleanor.lin@realtek.com>
Subject: [PATCH v6 5/6] irqchip/realtek-rtd1619b: Add driver for Realtek DHC RTD1619B SoC
Date: Sun, 20 Dec 2026 23:44:07 +0800
Message-ID: <20261220154408.2351892-6-eleanor.lin@realtek.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261220154408.2351892-1-eleanor.lin@realtek.com>
References: <20261220154408.2351892-1-eleanor.lin@realtek.com>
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
Content-Type: text/plain

From: James Tai <james.tai@realtek.com>

Add support for interrupt controller driver found on Realtek DHC RTD1619B
SoCs.

Signed-off-by: James Tai <james.tai@realtek.com>
Signed-off-by: Yu-Chun Lin <eleanor.lin@realtek.com>
---
 drivers/irqchip/Kconfig                |  11 ++
 drivers/irqchip/Makefile               |   1 +
 drivers/irqchip/irq-realtek-rtd1619b.c | 187 +++++++++++++++++++++++++
 3 files changed, 199 insertions(+)
 create mode 100644 drivers/irqchip/irq-realtek-rtd1619b.c

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 889019a89b7e..685082ce1c32 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -309,6 +309,17 @@ config REALTEK_RTD1319D_INTC
 
 	  If unsure, say N.
 
+config REALTEK_RTD1619B_INTC
+	tristate "Realtek RTD1619B interrupt controller"
+	depends on ARCH_REALTEK || COMPILE_TEST
+	select REALTEK_DHC_INTC
+	help
+	  Enable support for the Realtek RTD1619B SoC Interrupt Controller.
+	  Each Realtek DHC SoC has two sets of interrupt controllers, each
+	  capable of handling up to 32 interrupts.
+
+	  If unsure, say N.
+
 config RENESAS_INTC_IRQPIN
 	bool "Renesas INTC External IRQ Pin Support" if COMPILE_TEST
 	select IRQ_DOMAIN
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index 9cde9fee6ce2..4c723df8f762 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -51,6 +51,7 @@ obj-$(CONFIG_RDA_INTC)			+= irq-rda-intc.o
 obj-$(CONFIG_REALTEK_DHC_INTC)		+= irq-realtek-intc-common.o
 obj-$(CONFIG_REALTEK_RTD1319_INTC)	+= irq-realtek-rtd1319.o
 obj-$(CONFIG_REALTEK_RTD1319D_INTC)	+= irq-realtek-rtd1319d.o
+obj-$(CONFIG_REALTEK_RTD1619B_INTC)	+= irq-realtek-rtd1619b.o
 obj-$(CONFIG_RENESAS_INTC_IRQPIN)	+= irq-renesas-intc-irqpin.o
 obj-$(CONFIG_RENESAS_IRQC)		+= irq-renesas-irqc.o
 obj-$(CONFIG_RENESAS_RZA1_IRQC)		+= irq-renesas-rza1.o
diff --git a/drivers/irqchip/irq-realtek-rtd1619b.c b/drivers/irqchip/irq-realtek-rtd1619b.c
new file mode 100644
index 000000000000..c0a0b88be556
--- /dev/null
+++ b/drivers/irqchip/irq-realtek-rtd1619b.c
@@ -0,0 +1,187 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Realtek RTD1619B interrupt controller driver
+ *
+ * Copyright (c) 2023-2026 Realtek Semiconductor Corporation
+ */
+
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include "irq-realtek-intc-common.h"
+
+#define ISO_NMI_WDT_MASK     0x08008090
+#define ISO_NORMAL_MASK      0xf7ff7f6e
+#define MISC_NORMAL_MASK     0xffffded6
+#define MISC_UART1_MASK      0x00000028
+#define MISC_UART2_MASK      0x00002100
+
+#define ISO_ISR_EN_OFFSET    0x40
+#define ISO_ISR_OFFSET       0
+#define MISC_ISR_EN_OFFSET   0x80
+#define MISC_ISR_OFFSET      0xc
+
+enum rtd1619b_iso_isr_bits {
+	RTD1619B_ISO_ISR_TC3_SHIFT		= 1,
+	RTD1619B_ISO_ISR_UR0_SHIFT		= 2,
+	RTD1619B_ISO_ISR_LSADC0_SHIFT		= 3,
+	RTD1619B_ISO_ISR_WDOG1_NMI_SHIFT	= 4,
+	RTD1619B_ISO_ISR_IRDA_SHIFT		= 5,
+	RTD1619B_ISO_ISR_SPI1_SHIFT		= 6,
+	RTD1619B_ISO_ISR_WDOG2_NMI_SHIFT	= 7,
+	RTD1619B_ISO_ISR_I2C0_SHIFT		= 8,
+	RTD1619B_ISO_ISR_TC4_SHIFT		= 9,
+	RTD1619B_ISO_ISR_TC7_SHIFT		= 10,
+	RTD1619B_ISO_ISR_I2C1_SHIFT		= 11,
+	RTD1619B_ISO_ISR_HIFI_WAKEUP_SHIFT	= 14,
+	RTD1619B_ISO_ISR_WDOG4_NMI_SHIFT	= 15,
+	RTD1619B_ISO_ISR_TC8_SHIFT		= 16,
+	RTD1619B_ISO_ISR_VFD_SHIFT		= 17,
+	RTD1619B_ISO_ISR_VTC_SHIFT		= 18,
+	RTD1619B_ISO_ISR_GPIOA_SHIFT		= 19,
+	RTD1619B_ISO_ISR_GPIODA_SHIFT		= 20,
+	RTD1619B_ISO_ISR_ISO_MISC_SHIFT		= 21,
+	RTD1619B_ISO_ISR_CBUS_SHIFT		= 22,
+	RTD1619B_ISO_ISR_ETN_SHIFT		= 23,
+	RTD1619B_ISO_ISR_USB_HOST_SHIFT		= 24,
+	RTD1619B_ISO_ISR_USB_U3_DRD_SHIFT	= 25,
+	RTD1619B_ISO_ISR_USB_U2_DRD_SHIFT	= 26,
+	RTD1619B_ISO_ISR_WDOG3_NMI_SHIFT	= 27,
+	RTD1619B_ISO_ISR_PORB_HV_CEN_SHIFT	= 28,
+	RTD1619B_ISO_ISR_PORB_DV_CEN_SHIFT	= 29,
+	RTD1619B_ISO_ISR_PORB_AV_CEN_SHIFT	= 30,
+	RTD1619B_ISO_ISR_I2C1_REQ_SHIFT		= 31,
+};
+
+static const u32 rtd1619b_iso_isr_to_scpu_int_en_mask[32] = {
+	[RTD1619B_ISO_ISR_SPI1_SHIFT]		= BIT(1),
+	[RTD1619B_ISO_ISR_UR0_SHIFT]		= BIT(2),
+	[RTD1619B_ISO_ISR_LSADC0_SHIFT]		= BIT(3),
+	[RTD1619B_ISO_ISR_IRDA_SHIFT]		= BIT(5),
+	[RTD1619B_ISO_ISR_I2C0_SHIFT]		= BIT(8),
+	[RTD1619B_ISO_ISR_I2C1_SHIFT]		= BIT(11),
+	[RTD1619B_ISO_ISR_VFD_SHIFT]		= BIT(17),
+	[RTD1619B_ISO_ISR_GPIOA_SHIFT]		= BIT(19),
+	[RTD1619B_ISO_ISR_GPIODA_SHIFT]		= BIT(20),
+	[RTD1619B_ISO_ISR_PORB_HV_CEN_SHIFT]	= BIT(28),
+	[RTD1619B_ISO_ISR_PORB_DV_CEN_SHIFT]	= BIT(29),
+	[RTD1619B_ISO_ISR_PORB_AV_CEN_SHIFT]	= BIT(30),
+	[RTD1619B_ISO_ISR_I2C1_REQ_SHIFT]	= BIT(31),
+	[RTD1619B_ISO_ISR_WDOG1_NMI_SHIFT]	= IRQ_ALWAYS_ENABLED,
+	[RTD1619B_ISO_ISR_WDOG2_NMI_SHIFT]	= IRQ_ALWAYS_ENABLED,
+	[RTD1619B_ISO_ISR_WDOG3_NMI_SHIFT]	= IRQ_ALWAYS_ENABLED,
+	[RTD1619B_ISO_ISR_WDOG4_NMI_SHIFT]	= IRQ_ALWAYS_ENABLED,
+};
+
+enum rtd1619b_misc_isr_bits {
+	RTD1619B_MISC_ISR_UR1_SHIFT	= 3,
+	RTD1619B_MISC_ISR_TC5_SHIFT	= 4,
+	RTD1619B_MISC_ISR_UR1_TO_SHIFT	= 5,
+	RTD1619B_MISC_ISR_TC0_SHIFT	= 6,
+	RTD1619B_MISC_ISR_TC1_SHIFT	= 7,
+	RTD1619B_MISC_ISR_UR2_SHIFT	= 8,
+	RTD1619B_MISC_ISR_UR2_TO_SHIFT	= 13,
+	RTD1619B_MISC_ISR_I2C5_SHIFT	= 14,
+	RTD1619B_MISC_ISR_I2C4_SHIFT	= 15,
+	RTD1619B_MISC_ISR_I2C3_SHIFT	= 23,
+	RTD1619B_MISC_ISR_SC0_SHIFT	= 24,
+	RTD1619B_MISC_ISR_SC1_SHIFT	= 25,
+	RTD1619B_MISC_ISR_SPI_SHIFT	= 27,
+	RTD1619B_MISC_ISR_FAN_SHIFT	= 29,
+};
+
+static const u32 rtd1619b_misc_isr_to_scpu_int_en_mask[32] = {
+	[RTD1619B_MISC_ISR_UR1_SHIFT]		= BIT(3),
+	[RTD1619B_MISC_ISR_UR1_TO_SHIFT]	= BIT(5),
+	[RTD1619B_MISC_ISR_UR2_TO_SHIFT]	= BIT(6),
+	[RTD1619B_MISC_ISR_UR2_SHIFT]		= BIT(7),
+	[RTD1619B_MISC_ISR_I2C5_SHIFT]		= BIT(14),
+	[RTD1619B_MISC_ISR_I2C4_SHIFT]		= BIT(15),
+	[RTD1619B_MISC_ISR_SC0_SHIFT]		= BIT(24),
+	[RTD1619B_MISC_ISR_SC1_SHIFT]		= BIT(25),
+	[RTD1619B_MISC_ISR_SPI_SHIFT]		= BIT(27),
+	[RTD1619B_MISC_ISR_I2C3_SHIFT]		= BIT(28),
+	[RTD1619B_MISC_ISR_FAN_SHIFT]		= BIT(29),
+};
+
+static const struct realtek_intc_mask rtd1619b_intc_iso_cfgs[] = {
+	{ ISO_NORMAL_MASK, },
+	{ ISO_NMI_WDT_MASK, },
+};
+
+static const struct realtek_intc_info rtd1619b_intc_iso_info[] = {
+	{
+		.isr_offset		 = ISO_ISR_OFFSET,
+		.scpu_int_en_offset	 = ISO_ISR_EN_OFFSET,
+		.isr_to_scpu_int_en_mask = rtd1619b_iso_isr_to_scpu_int_en_mask,
+		.subset_mask		 = rtd1619b_intc_iso_cfgs,
+		.subset_num		 = ARRAY_SIZE(rtd1619b_intc_iso_cfgs),
+	}
+};
+
+static const struct realtek_intc_desc rtd1619b_intc_iso_desc = {
+	.banks    = rtd1619b_intc_iso_info,
+	.bank_num = ARRAY_SIZE(rtd1619b_intc_iso_info),
+};
+
+static const struct realtek_intc_mask rtd1619b_intc_misc_cfgs[] = {
+	{ MISC_NORMAL_MASK, },
+	{ MISC_UART1_MASK, },
+	{ MISC_UART2_MASK, },
+};
+
+static const struct realtek_intc_info rtd1619b_intc_misc_info[] = {
+	{
+		.isr_offset		 = MISC_ISR_OFFSET,
+		.scpu_int_en_offset	 = MISC_ISR_EN_OFFSET,
+		.isr_to_scpu_int_en_mask = rtd1619b_misc_isr_to_scpu_int_en_mask,
+		.subset_mask		 = rtd1619b_intc_misc_cfgs,
+		.subset_num		 = ARRAY_SIZE(rtd1619b_intc_misc_cfgs),
+	}
+};
+
+static const struct realtek_intc_desc rtd1619b_intc_misc_desc = {
+	.banks    = rtd1619b_intc_misc_info,
+	.bank_num = ARRAY_SIZE(rtd1619b_intc_misc_info),
+};
+
+static const struct of_device_id realtek_intc_rtd1619b_dt_matches[] = {
+	{
+		.compatible = "realtek,rtd1619b-iso",
+		.data = &rtd1619b_intc_iso_desc,
+	}, {
+		.compatible = "realtek,rtd1619b-misc",
+		.data = &rtd1619b_intc_misc_desc,
+	},
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, realtek_intc_rtd1619b_dt_matches);
+
+static DEFINE_NOIRQ_DEV_PM_OPS(realtek_intc_rtd1619b_pm_ops, realtek_intc_suspend,
+			       realtek_intc_resume);
+
+static int rtd1619b_intc_probe(struct platform_device *pdev)
+{
+	const struct realtek_intc_desc *desc;
+
+	desc = of_device_get_match_data(&pdev->dev);
+	if (!desc)
+		return -EINVAL;
+
+	return realtek_intc_probe(pdev, desc);
+}
+
+static struct platform_driver realtek_intc_rtd1619b_driver = {
+	.probe = rtd1619b_intc_probe,
+	.remove = realtek_intc_remove,
+	.driver = {
+		.name = "realtek_intc_rtd1619b",
+		.of_match_table = realtek_intc_rtd1619b_dt_matches,
+		.pm = pm_sleep_ptr(&realtek_intc_rtd1619b_pm_ops),
+	},
+};
+module_platform_driver(realtek_intc_rtd1619b_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Realtek RTD1619B Interrupt Controller Driver");
-- 
2.43.0

