Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981942;
	b=lUWu95UDmag1Xx9eC+QYhY7uC40HMFviLyGppFqVuvS2u0utWZACpW5ekx72o/efIPAK
	 s9IPnAWYx8ror4AduzcBiQS+zGGCFVaEGat/arTpg8snvm7oGK1wJV2jhDNKV3TKfZA+n
	 I4GZNTgOZSVPcI1R907bt3UpuBYwguv1ZQ2Lv87uWf/DIXsNpcha6zob59Jp7fsoG+A1M
	 a0GSVDn7y67rT8pCgY2sUlX+HUuhNuc7TkRnPGaMaelZDBD8nbBdw2+H9K7fJEcjelMI0
	 kLgG6wGknSPf+LR1gbV2S/fNp0NyvUcCjJ841NrnCytP7rjDP2wM2t1jfFCzqHlGcYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981942;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=u5DUitGcJg4wqwJ7HBD5bOUWOsUJtvrlsQFAthlvqSc=;
	b=PlmsDBvsnXKcH4ohRuhrTLId0EjmUg7Tnv2WE5xeXXYGg/yj2wkA05HVDJ7rTKOOsok9
	 nQFq/cPP6Y+uFGXmY+UHYg/T62KHIuHHlxXgo/hX/b4andWIRSE5YBqpGSfxoYOYhuKZt
	 /Dfcs7E36NlMgdI6/Utf887/3SuSWk9Q/P3ruUBb8TAQXDk3+6ldtMijOov2lqJIabOSY
	 Yj0XzGEmfhKzWtVKxOGenQLGJmldaq8RVPSWxKZ9cqFXZ2yyhhGI2VoD6ZR7yR2q0aRNW
	 NhsgW2nbSw0RO5ghlPzslJnJozbGM34vcatteKzNZimH2Go6QB1ajAHqhHeI6eAl2zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gyVARFp4;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECCF606A68D;
	Fri, 11 Dec 2026 09:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECCF606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gyVARFp4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 06E65C0A241;
	Fri, 11 Dec 2026 09:39:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 23A0460223;
	Fri, 11 Dec 2026 09:39:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 69A9911ED0C68;
	Fri, 11 Dec 2026 10:38:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796981939; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=u5DUitGcJg4wqwJ7HBD5bOUWOsUJtvrlsQFAthlvqSc=;
	b=gyVARFp42+KPHpzixjAhujO7/bM0EpVvoP1RhFfyVKKTXuGQCkvHy5IwC7wbbn21+XxzZs
	WcSSkzX4qGelfTG8jXi6BH3xv2kL2a61XxYI3ueBU0/duoWGHODLD1R5MunBiuhubIe1ys
	sdya6etUshaW9+232x6AVMyXy0kkuYdSl2EUsNf57IzgBR92yJN0NCMz80qZKDw9W9yoc6
	gyq7BzZFfuJrqrrg/9cpEdDjyHQmesikxaf2H3ygOl06hvAl2b0CLVMqHqDBbOxPshluKH
	ynW+ZDg+1oXeMqKpAiB6LUt598v3HrE9SPqBzCNtQ5teb1kvB42E0bMJGmZ4JA==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Fri, 11 Dec 2026 10:38:39 +0100
Subject: [PATCH v10 2/3] EDAC/cadence: Add Cadence DDR EDAC driver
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
Message-Id: <20261211-paul-v7-3-rc1-edac-v10-2-675d2252772a@bootlin.com>
References: <20261211-paul-v7-3-rc1-edac-v10-0-675d2252772a@bootlin.com>
In-Reply-To: <20261211-paul-v7-3-rc1-edac-v10-0-675d2252772a@bootlin.com>
To: Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-edac@vger.kernel.org, devicetree@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Herve Codina <herve.codina@bootlin.com>, 
 "Paul Louvel (Schneider Electric)" <paul.louvel@bootlin.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796981931; l=12680;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=yng6adwkKumlMmjw2paT+qHGzyDll0UYRafjM6p49fQ=;
 b=W5BgV5gLv7bPB87gXWhSFL0ZrX8+3BpWhx0oDEJWx5+/fGfsXWQM/+UC7aRVJVp89DuHxVmpM
 vlWc3jXfYUXC8we7eZaF+mQXgetqUerZ+FwRqheVgOtlOy2WtfoLHQZ
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

Add the Cadence EDAC driver found on Renesas RZ/N1x SoC.
The memory controller supports ECC, software scrubbing, and SECDED.

Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
---
 MAINTAINERS                 |   1 +
 drivers/edac/Kconfig        |  10 ++
 drivers/edac/Makefile       |   1 +
 drivers/edac/cadence_edac.c | 380 ++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 392 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5070e3e02bf2..1e8fe131b601 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6003,6 +6003,7 @@ M:	Paul Louvel <paul.louvel@bootlin.com>
 L:	linux-edac@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/edac/cdns,ddr-edac.yaml
+F:	drivers/edac/cadence_edac.c
 
 CADENCE MIPI-CSI2 BRIDGES
 M:	Maxime Ripard <mripard@kernel.org>
diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
index 63f263c4263d..2d7a2df0331a 100644
--- a/drivers/edac/Kconfig
+++ b/drivers/edac/Kconfig
@@ -515,6 +515,16 @@ config EDAC_QCOM
 	  For debugging issues having to do with stability and overall system
 	  health, you should probably say 'Y' here.
 
+config EDAC_CADENCE
+	tristate "Cadence Memory Controller"
+	depends on HAS_IOMEM && OF
+	depends on ARCH_RZN1 || COMPILE_TEST
+	help
+	  Support for error detection and correction on RZN1x SoCs. ECC must be
+	  configured by the bootloader.
+	  The controller supports single bit error correction, double bit error
+	  detection.
+
 config EDAC_ASPEED
 	tristate "Aspeed AST BMC SoC"
 	depends on ARCH_ASPEED
diff --git a/drivers/edac/Makefile b/drivers/edac/Makefile
index 4020ea60738a..f8f02fb442e1 100644
--- a/drivers/edac/Makefile
+++ b/drivers/edac/Makefile
@@ -94,3 +94,4 @@ obj-$(CONFIG_EDAC_LOONGSON)		+= loongson_edac.o
 obj-$(CONFIG_EDAC_VERSALNET)		+= versalnet_edac.o
 obj-$(CONFIG_EDAC_CORTEX_A72)		+= a72_edac.o
 obj-$(CONFIG_EDAC_DUMMY)		+= dummy_edac.o
+obj-$(CONFIG_EDAC_CADENCE)		+= cadence_edac.o
diff --git a/drivers/edac/cadence_edac.c b/drivers/edac/cadence_edac.c
new file mode 100644
index 000000000000..91092f7c32c6
--- /dev/null
+++ b/drivers/edac/cadence_edac.c
@@ -0,0 +1,380 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2015 Renesas Electronics Europe Ltd.
+ * Copyright 2026 Bootlin
+ *
+ * Based on highbank EDAC driver:
+ *
+ * Copyright 2011-2012 Calxeda, Inc.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/edac.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/platform_device.h>
+#include <linux/spinlock.h>
+#include <linux/string_choices.h>
+
+#include "edac_mc.h"
+#include "edac_module.h"
+
+#define DRV_NAME			"cadence_edac"
+
+#define REG_BYTE_SZ			4
+#define DDR_CTL(n)			((n) * REG_BYTE_SZ)
+
+#define DDR_STAT			DDR_CTL(0)
+#define DDR_STAT_DRAM_CLASS		GENMASK_U32(11, 8)
+#define DDR_STAT_DRAM_DDR2		BIT(2)
+#define DDR_STAT_GET_DRAM_CLASS(reg)	FIELD_GET(DDR_STAT_DRAM_CLASS, reg)
+
+#define ECC_STAT			DDR_CTL(36)
+#define ECC_STAT_ENABLED		BIT(16)
+#define ECC_STAT_IS_ENABLED(reg)	FIELD_GET(ECC_STAT_ENABLED, reg)
+#define ECC_STAT_FWC			BIT(24)
+
+#define ECC_XOR				DDR_CTL(37)
+#define ECC_XOR_CHECK_BITS		GENMASK_U32(13, 0)
+
+#define BUS_CTRL			DDR_CTL(54)
+#define BUS_CTRL_REDUC			BIT(1)
+
+/* DDR Controller Error Registers */
+
+#define ECC_U_ERR_ADDR			DDR_CTL(38)
+#define ECC_U_ERR_STAT			DDR_CTL(39)
+
+#define ECC_C_ERR_ADDR			DDR_CTL(41)
+#define ECC_C_ERR_STAT			DDR_CTL(42)
+
+#define ECC_ERR_STAT_GET_SYNDROME(reg)	FIELD_GET(GENMASK(6, 0), reg)
+
+/* DDR Controller Interrupt Registers */
+
+#define ECC_INT_STAT			DDR_CTL(56)
+#define ECC_INT_STAT_CE			BIT(3)
+#define ECC_INT_STAT_MULTIPLE_CE	BIT(4)
+#define ECC_INT_STAT_UE			BIT(5)
+#define ECC_INT_STAT_MULTIPLE_UE	BIT(6)
+#define ECC_INT_EDAC			(ECC_INT_STAT_CE | \
+					 ECC_INT_STAT_MULTIPLE_CE | \
+					 ECC_INT_STAT_UE | \
+					 ECC_INT_STAT_MULTIPLE_UE)
+
+#define ECC_INT_ACK			DDR_CTL(57)
+#define ECC_INT_ACK_MASK		GENMASK_U32(21, 0)
+
+#define ECC_INT_CTRL			DDR_CTL(58)
+#define ECC_INT_CTRL_MASK		GENMASK_U32(21, 0)
+#define ECC_INT_CTRL_MASK_ALL		BIT(22)
+#define ECC_INT_CTRL_UNMASK(i)		((~(i)) & ECC_INT_CTRL_MASK)
+
+struct mc_priv {
+	int irq;
+	void __iomem *io_base;
+	struct dentry *debugfs;
+	unsigned long pfn_base;
+	bool ecc_enabled;
+	spinlock_t lock;
+	u16 xor_check_bits;
+};
+
+static irqreturn_t mc_err_handler(int irq, void *dev_id)
+{
+	struct mem_ctl_info *mci = dev_id;
+	struct mc_priv *priv = mci->pvt_info;
+	u32 status, err_addr, syndrome, reg;
+
+	status = readl(priv->io_base + ECC_INT_STAT);
+	if (!status)
+		return IRQ_NONE;
+
+	/*
+	 * Hardware is not exposing how many CE / UE occurred since last ACK in
+	 * case of multiple errors. Always set the error count to 1.
+	 */
+
+	if (status & (ECC_INT_STAT_UE | ECC_INT_STAT_MULTIPLE_UE)) {
+		reg = readl(priv->io_base + ECC_U_ERR_STAT);
+		syndrome = ECC_ERR_STAT_GET_SYNDROME(reg);
+
+		err_addr = readl(priv->io_base + ECC_U_ERR_ADDR);
+
+		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, 1,
+				     priv->pfn_base + PFN_DOWN(err_addr), err_addr & ~PAGE_MASK,
+				     syndrome, 0, 0, -1, mci->ctl_name, "");
+	}
+
+	if (status & (ECC_INT_STAT_CE | ECC_INT_STAT_MULTIPLE_CE)) {
+		reg = readl(priv->io_base + ECC_C_ERR_STAT);
+		syndrome = ECC_ERR_STAT_GET_SYNDROME(reg);
+
+		err_addr = readl(priv->io_base + ECC_C_ERR_ADDR);
+
+		edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci, 1,
+				     priv->pfn_base + PFN_DOWN(err_addr), err_addr & ~PAGE_MASK,
+				     syndrome, 0, 0, -1, mci->ctl_name, "");
+	}
+
+	writel(status & ECC_INT_ACK_MASK, priv->io_base + ECC_INT_ACK);
+
+	return IRQ_HANDLED;
+}
+
+#ifdef CONFIG_EDAC_DEBUG
+
+static void rmw(struct mc_priv *priv, u32 reg, u32 mask, u32 val)
+{
+	u32 regval;
+
+	regval = readl(priv->io_base + reg);
+	regval |= field_prep(mask, val);
+	writel(regval, priv->io_base + reg);
+}
+
+static ssize_t force_ecc_error(struct file *file, const char __user *data, size_t count,
+			       loff_t *ppos)
+{
+	struct device *dev = file->private_data;
+	struct mem_ctl_info *mci = to_mci(dev);
+	struct mc_priv *priv = mci->pvt_info;
+
+	spin_lock(&priv->lock);
+
+	rmw(priv, ECC_XOR, ECC_XOR_CHECK_BITS, priv->xor_check_bits);
+	rmw(priv, ECC_STAT, ECC_STAT_FWC, 1);
+
+	spin_unlock(&priv->lock);
+
+	return count;
+}
+
+static const struct file_operations ecc_error_fops = {
+	.open = simple_open,
+	.write = force_ecc_error,
+	.llseek = generic_file_llseek,
+};
+
+static void setup_debugfs(struct mem_ctl_info *mci)
+{
+	struct mc_priv *priv = mci->pvt_info;
+
+	if (!priv->ecc_enabled)
+		return;
+
+	priv->debugfs = edac_debugfs_create_dir(DRV_NAME);
+	if (!priv->debugfs) {
+		dev_dbg(mci->pdev, "failed to create debugfs dir\n");
+		return;
+	}
+
+	edac_debugfs_create_x16("bits", 0644, priv->debugfs, &priv->xor_check_bits);
+	edac_debugfs_create_file("inject", 0200, priv->debugfs, &mci->dev, &ecc_error_fops);
+}
+
+static void remove_debugfs(struct mem_ctl_info *mci)
+{
+	struct mc_priv *priv = mci->pvt_info;
+
+	if (!priv->ecc_enabled)
+		return;
+
+	edac_debugfs_remove_recursive(priv->debugfs);
+}
+
+#else
+
+static void setup_debugfs(struct mem_ctl_info *mci) {}
+
+static void remove_debugfs(struct mem_ctl_info *mci) {}
+
+#endif
+
+static int setup_irq(struct platform_device *pdev, struct mem_ctl_info *mci)
+{
+	struct mc_priv *priv = mci->pvt_info;
+	int ret;
+
+	priv->irq = platform_get_irq(pdev, 0);
+	if (priv->irq < 0)
+		return dev_err_probe(&pdev->dev, priv->irq, "unable to get irq\n");
+
+	ret = devm_request_irq(&pdev->dev, priv->irq, mc_err_handler, 0, dev_name(&pdev->dev), mci);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "unable to request irq %d\n", priv->irq);
+
+	return 0;
+}
+
+static int setup_mc(struct platform_device *pdev, void __iomem *io_base)
+{
+	struct edac_mc_layer layers[2];
+	struct mem_ctl_info *mci;
+	resource_size_t mem_sz;
+	struct dimm_info *dimm;
+	struct device_node *np;
+	struct mc_priv *priv;
+	struct resource res;
+	int ret;
+	u32 reg;
+
+	layers[0].type = EDAC_MC_LAYER_CHIP_SELECT;
+	layers[0].size = 1;
+	layers[0].is_virt_csrow = true;
+	layers[1].type = EDAC_MC_LAYER_CHANNEL;
+	layers[1].size = 1;
+	layers[1].is_virt_csrow = false;
+
+	np = of_find_node_by_name(NULL, "memory");
+	if (!np)
+		return dev_err_probe(&pdev->dev, -ENODEV, "unable to find memory node\n");
+
+	ret = of_address_to_resource(np, 0, &res);
+
+	of_node_put(np);
+
+	if (ret)
+		return ret;
+
+	mem_sz = resource_size(&res);
+
+	mci = edac_mc_alloc(0, ARRAY_SIZE(layers), layers, sizeof(struct mc_priv));
+	if (!mci)
+		return dev_err_probe(&pdev->dev, -ENOMEM, "unable to allocate edac mc\n");
+
+	mci->pdev = &pdev->dev;
+	priv = mci->pvt_info;
+
+	priv->io_base = io_base;
+	spin_lock_init(&priv->lock);
+	priv->xor_check_bits = 0;
+	priv->pfn_base = PFN_DOWN(res.start);
+	platform_set_drvdata(pdev, mci);
+
+	reg = readl(priv->io_base + ECC_STAT);
+	priv->ecc_enabled = ECC_STAT_IS_ENABLED(reg);
+
+	mci->edac_cap = priv->ecc_enabled ? EDAC_FLAG_SECDED : EDAC_FLAG_NONE;
+	mci->mtype_cap = MEM_FLAG_DDR2 | MEM_FLAG_DDR3;
+	mci->edac_ctl_cap = EDAC_FLAG_NONE | EDAC_FLAG_SECDED;
+	mci->mod_name = pdev->dev.driver->name;
+	mci->ctl_name = "cdns-ddr-ctrl";
+	mci->dev_name = dev_name(&pdev->dev);
+	mci->scrub_mode = SCRUB_SW_SRC;
+
+	dimm = *mci->dimms;
+	dimm->nr_pages = PFN_UP(mem_sz);
+	dimm->grain = 4;
+	dimm->edac_mode = priv->ecc_enabled ? EDAC_SECDED : EDAC_NONE;
+
+	/* Check if half datapath feature of the controller is active. */
+	reg = readl(priv->io_base + BUS_CTRL);
+	if (reg & BUS_CTRL_REDUC)
+		dimm->dtype = DEV_X8;
+	else
+		dimm->dtype = DEV_X16;
+
+	strscpy(dimm->label, "Channel#0_DIMM#0", sizeof(dimm->label));
+
+	reg = readl(priv->io_base + DDR_STAT);
+	if (DDR_STAT_GET_DRAM_CLASS(reg) == DDR_STAT_DRAM_DDR2)
+		dimm->mtype = MEM_DDR2;
+	else
+		dimm->mtype = MEM_DDR3;
+
+	ret = edac_mc_add_mc(mci);
+	if (ret) {
+		dev_err_probe(&pdev->dev, ret, "failed to add mc\n");
+		goto free_edac_mc;
+	}
+
+	ret = setup_irq(pdev, mci);
+	if (ret)
+		goto del_edac_mc;
+
+	setup_debugfs(mci);
+
+	edac_mc_chipset_printk(mci, KERN_DEBUG, DRV_NAME, "ECC %s\n",
+			       str_enabled_disabled(priv->ecc_enabled));
+
+	return 0;
+
+del_edac_mc:
+	edac_mc_del_mc(&pdev->dev);
+free_edac_mc:
+	edac_mc_free(mci);
+	return ret;
+}
+
+static int mc_probe(struct platform_device *pdev)
+{
+	void __iomem *io_base;
+	struct clk *clk;
+	int ret;
+
+	io_base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(io_base))
+		return dev_err_probe(&pdev->dev, PTR_ERR(io_base), "unable to map regs\n");
+
+	clk = devm_clk_get_enabled(&pdev->dev, "ddrc");
+	if (IS_ERR(clk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(clk), "unable to get ddrc\n");
+
+	clk = devm_clk_get_enabled(&pdev->dev, "pclk");
+	if (IS_ERR(clk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(clk), "unable to get pclk\n");
+
+	writel(ECC_INT_CTRL_MASK_ALL, io_base + ECC_INT_CTRL);
+
+	ret = setup_mc(pdev, io_base);
+	if (ret)
+		return ret;
+
+	writel(ECC_INT_CTRL_UNMASK(ECC_INT_EDAC), io_base + ECC_INT_CTRL);
+
+	return 0;
+}
+
+static void mc_remove(struct platform_device *pdev)
+{
+	struct mem_ctl_info *mci = platform_get_drvdata(pdev);
+	struct mc_priv *priv = mci->pvt_info;
+
+	writel(ECC_INT_CTRL_MASK_ALL, priv->io_base + ECC_INT_CTRL);
+
+	/* Wait for any pending interrupt before releasing resources. */
+	devm_free_irq(&pdev->dev, priv->irq, mci);
+
+	remove_debugfs(mci);
+
+	edac_mc_del_mc(&pdev->dev);
+	edac_mc_free(mci);
+}
+
+static const struct of_device_id ddr_ctrl_of_match[] = {
+	{ .compatible = "cdns,ddr-edac" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, ddr_ctrl_of_match);
+
+static struct platform_driver mc_edac_driver = {
+	.probe = mc_probe,
+	.remove = mc_remove,
+	.driver = {
+		.name = DRV_NAME,
+		.of_match_table = ddr_ctrl_of_match,
+	},
+};
+
+module_platform_driver(mc_edac_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Renesas Electronics Europe Ltd.");
+MODULE_AUTHOR("Paul Louvel <paul.louvel@bootlin.com>");
+MODULE_DESCRIPTION("EDAC driver for Cadence DDR controller");

-- 
2.56.1

