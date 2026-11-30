Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023498;
	b=s76OuRrmHQ5+OHa8dL6r0+LEvQ/9ARGlNwKpwzzd4qlLoidr52G+AhPcPhKmS6TAqwRm
	 uYsy6QrqZwjyXK8R7vVUkeBm/K5dSDq6Bzaqg5wZNlhVNLndn7YxBuRsPsuEwfRWJJ1vH
	 PMDTKenWcJM8dqePFYArzC3CrKNEU1BUVbEIwFirRGETQVacRIlWyacCwP74ut7zaWLv+
	 /8o8WQYWyQhg1wAa+YE9fHmvrfWopQ+PYdL3XSLpLffqb7Ye6VxQZmRy27S1KN74I7d8Y
	 j6q2ihmo7BEwwC+f1Uo7VLnutp/V1+5JXyAaGzVcayL6emPuhcB24/tsyutaDxMU9Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023498;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6EUicHkNM11vtzrpfFASixXn2Py+G90DeB5FB4uQAkk=;
	b=phXFTR02/d3GbQ3GVcj7gK1lF6Nhf00vWoQcat1JR95bwHWW8GDqbDmRRKADP5m0kxoz
	 j2GGqA22vPGg1Kc6nr8GGdtndOVj421FItG3oaRI4MqFU5wdvBRRv1/wURLRnbWuSvZgC
	 nhoCvirP+4CYKGP9FtreY7QkElbqVQoG7jPFuMdffjyITzaT93Sszjc4wP6wsb9RE3QwI
	 su8X5b8mrLpg/eXMdHU9gtrwoY4H9zpRf+gWf9npw7+s0VGSsf7lOB9Iy7BSR06vjFee6
	 HeETvpmoqO2D2fizsa0wGUD/ltrkOPUQQXSHkILIcRfCQRCVPcqyHkihbQs5lrgPpQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2064E606A68A;
	Mon, 30 Nov 2026 07:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2064E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 30 Nov
 2026 15:24:46 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 30 Nov 2026 15:24:46 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Mon, 30 Nov 2026 15:24:30 +0800
Subject: [PATCH v7 03/10] EDAC/aspeed: Put the differences between chips in
 a table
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
Message-ID: <20261130-edac-v7-3-3aaf6d243f07@aspeedtech.com>
References: <20261130-edac-v7-0-3aaf6d243f07@aspeedtech.com>
In-Reply-To: <20261130-edac-v7-0-3aaf6d243f07@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796023486; l=4284;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=OcajINYf5ri7kaysdbdJZ/Y2eQXa7ZFJ4PaWSfykaws=;
 b=GT+So0Ggg3xPMIem0XHeQFAIrR6Bb1BXiU/tlVyiuXGq65d/nISNTVoa5Bi+Z7GW8iCJT0GFD
 OudATwtrcDUANhcS/kivSdcBsMM8y7cWl/XRxrWq2O6fu6+tkN/QUSE
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=

Prepare for the AST2700, which has its ECC enable and DRAM type bits in
a different register and supports DDR4 and DDR5 instead of DDR3 and
DDR4. With these in a table, it only needs one more entry.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 45 +++++++++++++++++++++++++++++++++++----------
 1 file changed, 35 insertions(+), 10 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 5bc5630b6c50..f4ef9430258a 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -8,6 +8,7 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
 #include <linux/spinlock.h>
@@ -29,7 +30,16 @@
 #define ASPEED_MCR_INTR_CTRL_CNT_UNREC  GENMASK(15, 12)
 #define ASPEED_MCR_INTR_CTRL_ENABLE     (BIT(0) | BIT(1))
 
+struct aspeed_edac_chip {
+	u32 conf_reg;
+	u32 conf_ecc;
+	u32 conf_dram_type;
+	enum mem_type dram_type[2];
+	unsigned long mtype_cap;
+};
+
 struct aspeed_edac {
+	const struct aspeed_edac_chip *chip;
 	void __iomem *regs;
 	/* serializes register updates */
 	spinlock_t lock;
@@ -196,12 +206,13 @@ static int config_irq(void *ctx, struct platform_device *pdev)
 static int init_csrows(struct mem_ctl_info *mci)
 {
 	struct aspeed_edac *priv = mci->pvt_info;
+	const struct aspeed_edac_chip *chip = priv->chip;
 	struct csrow_info *csrow = mci->csrows[0];
 	u32 nr_pages, dram_type;
 	struct dimm_info *dimm;
 	struct device_node *np;
 	struct resource r;
-	u32 reg04;
+	u32 conf;
 	int rc;
 
 	/* retrieve info about physical memory from device tree */
@@ -227,8 +238,8 @@ static int init_csrows(struct mem_ctl_info *mci)
 	nr_pages = resource_size(&r) >> PAGE_SHIFT;
 	csrow->last_page = csrow->first_page + nr_pages - 1;
 
-	reg04 = readl(priv->regs + ASPEED_MCR_CONF);
-	dram_type = (reg04 & ASPEED_MCR_CONF_DRAM_TYPE) ? MEM_DDR4 : MEM_DDR3;
+	conf = readl(priv->regs + chip->conf_reg);
+	dram_type = chip->dram_type[!!(conf & chip->conf_dram_type)];
 
 	dimm = csrow->channels[0]->dimm;
 	dimm->mtype = dram_type;
@@ -244,20 +255,25 @@ static int init_csrows(struct mem_ctl_info *mci)
 
 static int aspeed_probe(struct platform_device *pdev)
 {
+	const struct aspeed_edac_chip *chip;
 	struct edac_mc_layer layers[2];
 	struct aspeed_edac *priv;
 	struct mem_ctl_info *mci;
 	void __iomem *regs;
-	u32 reg04;
+	u32 conf;
 	int rc;
 
+	chip = of_device_get_match_data(&pdev->dev);
+	if (!chip)
+		return -ENODEV;
+
 	regs = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(regs))
 		return PTR_ERR(regs);
 
 	/* bail out if ECC mode is not configured */
-	reg04 = readl(regs + ASPEED_MCR_CONF);
-	if (!(reg04 & ASPEED_MCR_CONF_ECC)) {
+	conf = readl(regs + chip->conf_reg);
+	if (!(conf & chip->conf_ecc)) {
 		dev_err(&pdev->dev, "ECC mode is not configured in u-boot\n");
 		return -EPERM;
 	}
@@ -277,11 +293,12 @@ static int aspeed_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	priv = mci->pvt_info;
+	priv->chip = chip;
 	priv->regs = regs;
 	spin_lock_init(&priv->lock);
 
 	mci->pdev = &pdev->dev;
-	mci->mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4;
+	mci->mtype_cap = chip->mtype_cap;
 	mci->edac_ctl_cap = EDAC_FLAG_SECDED;
 	mci->edac_cap = EDAC_FLAG_SECDED;
 	mci->scrub_cap = SCRUB_FLAG_HW_SRC;
@@ -337,10 +354,18 @@ static void aspeed_remove(struct platform_device *pdev)
 	edac_mc_free(mci);
 }
 
+static const struct aspeed_edac_chip ast2400_edac = {
+	.conf_reg = ASPEED_MCR_CONF,
+	.conf_ecc = ASPEED_MCR_CONF_ECC,
+	.conf_dram_type = ASPEED_MCR_CONF_DRAM_TYPE,
+	.dram_type = { MEM_DDR3, MEM_DDR4 },
+	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
+};
+
 static const struct of_device_id aspeed_of_match[] = {
-	{ .compatible = "aspeed,ast2400-sdram-edac" },
-	{ .compatible = "aspeed,ast2500-sdram-edac" },
-	{ .compatible = "aspeed,ast2600-sdram-edac" },
+	{ .compatible = "aspeed,ast2400-sdram-edac", .data = &ast2400_edac },
+	{ .compatible = "aspeed,ast2500-sdram-edac", .data = &ast2400_edac },
+	{ .compatible = "aspeed,ast2600-sdram-edac", .data = &ast2400_edac },
 	{},
 };
 

-- 
2.34.1

