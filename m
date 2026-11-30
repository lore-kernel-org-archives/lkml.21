Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023499;
	b=x2S1rtwimx5gtIx2wvsKo+woNAuZmnYnoUsg2yVHeYLpRVf0ZmT4V9LhKeZyOjf5qzb5
	 835Q75icHQmHdg/S7X7L8AuRkwbLUQGFTqcIjL2P9PqjsUKfwokr3B/lPr2GoRq8scYdo
	 5UvFnah1iOcxbMoXS8kifmr4+SDMFutujmt5gZP635swLyFfMr86mKWRWJKucAyx3KGpX
	 rOsfGY95aHgDm/OBV7mvV75DjQ81wWDp5GcxuCeO0ssaUo583h6zmPNlZ9Vydw6iZJoAe
	 5y7g5wXRdAkaKSxaQnHCjgr6BDP8a9lfdCAYgFG4M0O583PaETjeezpabyuyKG8fsFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023499;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=woFkNG5tR29flWTLOAXGrm5xyIuukL/1oI0ceYrH8fE=;
	b=vu711bYboMeVFvxetkYUGQ9fpVBcQM8pYYZOJ77zRzZAHWP0nQi9vb+7fdcScmmE80kE
	 nVOFHnMo5ixm1fPMv5yF15PiDxft4e21aROp8J28bQ0k+ZOBAWQ0kv6IwUh6jXyZlpyd+
	 b2cVb17nElt573ZgnXm4zhh9z/jNxE+PE3CNhrarQth6Yq+v0pfKuP8hS1dmULG+tuP9A
	 F5f9FvecFKLuxxAcmqmZchbICuGCbzjBkp2p39Uw4Wdw82NqPYZWcQHwHNwXb0Yr84gnA
	 uRQpSrj/N1tBbJyhkE2xdQW88GJ7Oskbw9i9Rn6/5JXCb3E0FxI/e6ioG4Vfty+Wx2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA03606A336;
	Mon, 30 Nov 2026 07:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA03606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 30 Nov
 2026 15:24:47 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 30 Nov 2026 15:24:47 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Mon, 30 Nov 2026 15:24:32 +0800
Subject: [PATCH v7 05/10] EDAC/aspeed: Let each chip provide its own
 interrupt handling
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
Message-ID: <20261130-edac-v7-5-3aaf6d243f07@aspeedtech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796023486; l=2907;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=vuCXZYBXYJGMyphzLISqOPlBhVUp/gMvm8g48yVrYo8=;
 b=LWfGupLouAQDjQ6mWi3jUXXr0W3PB6IzTAl0W8XizdZ/A9oHNY5T28iclXyjvBhM9hcFUNows
 M/Qj0Va4PKuDgXG3Tn8FxyhKxuoqRQuU6ZdpqqsCTG9Ru8DxDT1zxV9
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=

Prepare for the AST2700, which has separate registers to read, clear
and mask its interrupts, so it can't share the interrupt handler or the
code that enables the interrupt with the older chips.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index e3158265dde8..5858a15ddfac 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -30,6 +30,8 @@
 #define ASPEED_MCR_INTR_CTRL_CNT_UNREC  GENMASK(15, 12)
 #define ASPEED_MCR_INTR_CTRL_ENABLE     (BIT(0) | BIT(1))
 
+struct aspeed_edac;
+
 struct aspeed_edac_chip {
 	u32 conf_reg;
 	u32 conf_ecc;
@@ -37,6 +39,8 @@ struct aspeed_edac_chip {
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
 	bool intr_ctrl_locked;
+	irqreturn_t (*isr)(int irq, void *arg);
+	void (*set_irq)(struct aspeed_edac *priv, bool enable);
 };
 
 struct aspeed_edac {
@@ -180,6 +184,12 @@ static irqreturn_t mcr_isr(int irq, void *arg)
 	return IRQ_HANDLED;
 }
 
+static void mcr_set_irq(struct aspeed_edac *priv, bool enable)
+{
+	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL, ASPEED_MCR_INTR_CTRL_ENABLE,
+			enable ? ASPEED_MCR_INTR_CTRL_ENABLE : 0);
+}
+
 static int config_irq(void *ctx, struct platform_device *pdev)
 {
 	struct mem_ctl_info *mci = ctx;
@@ -193,15 +203,15 @@ static int config_irq(void *ctx, struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
-	rc = request_irq(irq, mcr_isr, IRQF_TRIGGER_HIGH, DRV_NAME, ctx);
+	rc = request_irq(irq, priv->chip->isr, IRQF_TRIGGER_HIGH, DRV_NAME,
+			 ctx);
 	if (rc)
 		return rc;
 
 	priv->irq = irq;
 
 	/* enable interrupts */
-	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL, ASPEED_MCR_INTR_CTRL_ENABLE,
-			ASPEED_MCR_INTR_CTRL_ENABLE);
+	priv->chip->set_irq(priv, true);
 
 	return 0;
 }
@@ -347,8 +357,7 @@ static void aspeed_remove(struct platform_device *pdev)
 	struct aspeed_edac *priv = mci->pvt_info;
 
 	/* disable interrupts */
-	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL,
-			ASPEED_MCR_INTR_CTRL_ENABLE, 0);
+	priv->chip->set_irq(priv, false);
 
 	free_irq(priv->irq, mci);
 
@@ -364,6 +373,8 @@ static const struct aspeed_edac_chip ast2400_edac = {
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
 	.intr_ctrl_locked = true,
+	.isr = mcr_isr,
+	.set_irq = mcr_set_irq,
 };
 
 static const struct aspeed_edac_chip ast2600_edac = {
@@ -372,6 +383,8 @@ static const struct aspeed_edac_chip ast2600_edac = {
 	.conf_dram_type = ASPEED_MCR_CONF_DRAM_TYPE,
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
+	.isr = mcr_isr,
+	.set_irq = mcr_set_irq,
 };
 
 static const struct of_device_id aspeed_of_match[] = {

-- 
2.34.1

