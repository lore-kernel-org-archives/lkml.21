Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958384;
	b=nzhIDA2zY/6yhnksj1gn+4SRg3Zxe/uiuF3yx3lGKXrtUQa88Y+1Yqhf1y/kpArv1Z7s
	 OFPXcPH+VKfH4xvPyhHSh49bu438O36NrolXc8C03IDFttjNtwn8MDtH+qhoDv5qEaC2b
	 +OvnJrg2BfmxLisj9LnSIuhYBz26ReRCLY6AVwcZl43GMT1nuIibJ6d02RvSbb9LZjnu7
	 Np4ZrgrEfeo0+fCgoHxv7hYeuqdqFYPQonKDkLJsrd6tudp7wccZbBWF/eu+YMMFzdFQ5
	 FUAQv4OtDN8wFey5mMJmLWjEjfx6iDwT7r9D209Qtar7BlBZacFyASxnDJBbQvF0GyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958384;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DtcaJ39KJNY+cwpvsiAVGDf4kGdBovDo2fhVTJu4Hik=;
	b=tUF7kFEn4/lc0KzX0e4h5oyM3c5YT0+t2SqE7W5YHwHr2lScoa1x5feSBT0fMbZH6lET
	 UKOcITMk0JBZEHo4otrrI7h1PK9AoBzb1tB5yYTSfmVGTN1CDWo6B4Klxv1zAmaoe7laZ
	 f7eCHwqlj0zXEG7t1JUzha05la7AGHefOfFDCSTIIH5AuEcq5DOWCpZNoAa6QAHTGViXy
	 3PIfZYpQcvNwmgKeSDnPaRuSPde14LMy0f73xNeO0sO7/S+nzYHpWPryT1x2zwgCwIIvg
	 xOV42ql9viw9cDtT58DmnDNldKJO4KU2GAQq6IJgCHwWjemsrM0tTEnYvCivVWEShOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203F660A262A;
	Fri, 11 Dec 2026 03:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203F660A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 11:06:15 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 11:06:15 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Fri, 11 Dec 2026 11:06:21 +0800
Subject: [PATCH v9 09/10] EDAC/aspeed: Add AST2700 support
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
Message-ID: <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
In-Reply-To: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=4802;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=ecVjVAtQMXe1svkzTqqNCbudSdwoAYNTp4mKSyN2rC4=;
 b=3+sKHWZ/vgzZ2+W2GJBjhCCUAFodvMEG8jl6SrOGtsxitqujSDghPomS3levqZnFNE8QJR9tk
 VBhIQ/QKy7pAtwNc/am4yg48HrDcDyF258JbNEAGvhk7Vok4eP8IoXl
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=

Add support for the memory controller in the Aspeed AST2700.

Unmask only the ECC interrupts and mask everything else, rather than
trust whatever mask was left set, since the driver doesn't handle the
other events on that line.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
Changes in v9:
- Report errors through count_errors() and mark the AST2700 as having a
  single address register.
- Also clear the interrupt of every error whose counter is non-zero, so
  that an error counted after the status was read isn't reported twice,
  as reported by Sashiko.
- Retest and update the log below.

Tested on an AST2700 by injecting a correctable error with the memory
controller's error injection; the failure address is above 4 GiB:

  # mw 12c00000 1688a8a8; mw 12c00080 31
  EDAC MC0: 1 CE on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x406043 offset:0x510 grain:16 syndrome:0x0)

Each injected error raised one interrupt and was reported once, and
the interrupt status and error counters read back as zero afterwards.
---
 drivers/edac/aspeed_edac.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 94aa0f9ffff9..5642f3ebcea1 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -3,6 +3,7 @@
  * Copyright 2018, 2019 Cisco Systems
  */
 
+#include <linux/bitfield.h>
 #include <linux/edac.h>
 #include <linux/init.h>
 #include <linux/interrupt.h>
@@ -30,6 +31,22 @@
 #define ASPEED_MCR_INTR_CTRL_CNT_UNREC  GENMASK(15, 12)
 #define ASPEED_MCR_INTR_CTRL_ENABLE     (BIT(0) | BIT(1))
 
+#define AST2700_INT_STS			0x04
+#define AST2700_INT_CLR			0x08
+#define AST2700_INT_MASK		0x0c
+#define   AST2700_INT_ECC_RECOVERABLE	BIT(5)
+#define   AST2700_INT_ECC_UNRECOVERABLE	BIT(4)
+#define   AST2700_INT_ECC		(AST2700_INT_ECC_RECOVERABLE | \
+					 AST2700_INT_ECC_UNRECOVERABLE)
+#define   AST2700_INT_ALL		GENMASK(16, 0)
+#define AST2700_MCFG			0x10
+#define   AST2700_MCFG_ECC		BIT(6)
+#define   AST2700_MCFG_DRAM_TYPE	BIT(0) /* 0=DDR4, 1=DDR5 */
+#define AST2700_ECC_STS			0x78
+#define   AST2700_ECC_REC_CNT		GENMASK(15, 8)
+#define   AST2700_ECC_UNREC_CNT		GENMASK(7, 0)
+#define AST2700_ECC_FAIL_ADDR		0x7c
+
 struct driver_priv;
 
 struct aspeed_mc {
@@ -214,6 +231,53 @@ static void ast2400_set_irq(struct driver_priv *priv, bool enable)
 			enable ? ASPEED_MCR_INTR_CTRL_ENABLE : 0);
 }
 
+static irqreturn_t ast2700_irq_handler(int irq, void *arg)
+{
+	struct mem_ctl_info *mci = arg;
+	struct driver_priv *priv = mci->pvt_info;
+	u32 int_sts, ecc_sts, fail_addr, clr;
+	u8 rec_cnt, un_rec_cnt;
+	phys_addr_t addr;
+
+	int_sts = readl(priv->regs + AST2700_INT_STS);
+	if (!(int_sts & AST2700_INT_ECC))
+		return IRQ_NONE;
+
+	ecc_sts = readl(priv->regs + AST2700_ECC_STS);
+	fail_addr = readl(priv->regs + AST2700_ECC_FAIL_ADDR);
+
+	rec_cnt = FIELD_GET(AST2700_ECC_REC_CNT, ecc_sts);
+	un_rec_cnt = FIELD_GET(AST2700_ECC_UNREC_CNT, ecc_sts);
+
+	clr = int_sts & AST2700_INT_ECC;
+	if (rec_cnt)
+		clr |= AST2700_INT_ECC_RECOVERABLE;
+	if (un_rec_cnt)
+		clr |= AST2700_INT_ECC_UNRECOVERABLE;
+	writel(clr, priv->regs + AST2700_INT_CLR);
+
+	/* the register holds address bits [35:4], in units of 16 bytes */
+	addr = (phys_addr_t)fail_addr << 4;
+
+	count_errors(mci, rec_cnt, addr, un_rec_cnt, addr);
+
+	if (!rec_cnt && !un_rec_cnt)
+		dev_dbg_ratelimited(mci->pdev, "received interrupt with no ECC counters set\n");
+
+	return IRQ_HANDLED;
+}
+
+static void ast2700_set_irq(struct driver_priv *priv, bool enable)
+{
+	u32 val = AST2700_INT_ALL;
+
+	/* interrupts are enabled by clearing their mask bits */
+	if (enable)
+		val &= ~AST2700_INT_ECC;
+
+	writel(val, priv->regs + AST2700_INT_MASK);
+}
+
 static int config_irq(void *ctx, struct platform_device *pdev)
 {
 	struct mem_ctl_info *mci = ctx;
@@ -414,10 +478,22 @@ static const struct aspeed_mc ast2600_mc = {
 	.set_irq = ast2400_set_irq,
 };
 
+static const struct aspeed_mc ast2700_mc = {
+	.conf_reg = AST2700_MCFG,
+	.conf_ecc = AST2700_MCFG_ECC,
+	.conf_dram_type = AST2700_MCFG_DRAM_TYPE,
+	.dram_type = { MEM_DDR4, MEM_DDR5 },
+	.mtype_cap = MEM_FLAG_DDR4 | MEM_FLAG_DDR5,
+	.single_addr_reg = true,
+	.irq_handler = ast2700_irq_handler,
+	.set_irq = ast2700_set_irq,
+};
+
 static const struct of_device_id aspeed_of_match[] = {
 	{ .compatible = "aspeed,ast2400-sdram-edac", .data = &ast2400_mc },
 	{ .compatible = "aspeed,ast2500-sdram-edac", .data = &ast2400_mc },
 	{ .compatible = "aspeed,ast2600-sdram-edac", .data = &ast2600_mc },
+	{ .compatible = "aspeed,ast2700-sdram-edac", .data = &ast2700_mc },
 	{},
 };
 

-- 
2.34.1

