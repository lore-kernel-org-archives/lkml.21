Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958381;
	b=pOVWt3kltToabL7r8TIQM8bsEoax3wbWRT/q3oHHAak59gojOR06HPup3n74BcX8eLU9
	 904doqo8szVnH6CsfhkxGkGNiKkm+mTHn/lIrOppJ7xUGpKgl+lh71lcmpW2V6GZGIOJA
	 T+uFW7GQQoLUp2sUsEQHRF70bxF6BwQE6ZO1IfzEfRy69qAyrWQQvy32V4Jd2DKGG+0hR
	 FO4AecafGr8DuJIFUjkrA06q5LH6Er3mjyFBgOV+FghsC25WLsYGy9hIFOnegV9L9VCvt
	 vy/SaOE2a7jKGXEl4mFI2illUbDcx0nPHbBqvjiu/BuViN35tw3g1/8ma16R50ZgHFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958381;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IlBn3ryuhW6gz6LWZQ3tvLGVTIZ2siM7s+5LiQ4de7Y=;
	b=5LelNCo/Q14Gz7YSWwXIiqerDkGCDWfXYGz8M77xp3vxqTiqCjvrzkVXVzFMYDOMX4/6
	 o+p1iNBLQDfRg5KPBMmTcKGjJkCxkTwXjnnQ4T61SCi5oT5+qesOUBu0gsNhBt6waUbC6
	 WvkbnwUoi92GTwBg5VCIov49tuKzvJa98EziLE84APPQ762ub6mzlALHcQ8QD7Oq17idG
	 T7Y5QdzgKbx14ywcxeVaz3zu0x+yZKproIJee3+IyBblCjhKGSLRV3SK0WoGQmHDuMb/I
	 uJZbWYYJOoobtQvFC/DCH4GoVQu834Id852KA7JOkVaAscuzcT9BogkUoLk/OrT77LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9CA606A6A2;
	Fri, 11 Dec 2026 03:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B9CA606A6A2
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
Date: Fri, 11 Dec 2026 11:06:17 +0800
Subject: [PATCH v9 05/10] EDAC/aspeed: Let each chip provide its own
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
Message-ID: <20261211-edac-v9-5-c8fa9101bb42@aspeedtech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=3217;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=xgeIpW/gt9xpJgk4IbCWsibyhcgKJagQhQyBWGuYE5Y=;
 b=eS9zTGdwSjL7E3VU3plDI7ZX7XR/g8n8Hl/c/oBRYyii+XYH1PhOvaWQBiW34Fwg+0AC1VZFM
 4x3WS/Qki9RAzHfjcvPe2mt08IAPAspvEzCLj2U1Kg04i+9GCHjhf5/
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=

Prepare for the AST2700, which has separate registers to read, clear
and mask its interrupts, so it can't share the interrupt handler or the
code that enables the interrupt with the older chips.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 92c85fb51e50..faec30dffbcb 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -30,6 +30,8 @@
 #define ASPEED_MCR_INTR_CTRL_CNT_UNREC  GENMASK(15, 12)
 #define ASPEED_MCR_INTR_CTRL_ENABLE     (BIT(0) | BIT(1))
 
+struct driver_priv;
+
 struct aspeed_mc {
 	u32 conf_reg;
 	u32 conf_ecc;
@@ -37,6 +39,8 @@ struct aspeed_mc {
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
 	bool unlock_needed;
+	irqreturn_t (*irq_handler)(int irq, void *arg);
+	void (*set_irq)(struct driver_priv *priv, bool enable);
 };
 
 struct driver_priv {
@@ -134,7 +138,7 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 	}
 }
 
-static irqreturn_t mcr_isr(int irq, void *arg)
+static irqreturn_t ast2400_irq_handler(int irq, void *arg)
 {
 	struct mem_ctl_info *mci = arg;
 	struct driver_priv *priv = mci->pvt_info;
@@ -180,6 +184,12 @@ static irqreturn_t mcr_isr(int irq, void *arg)
 	return IRQ_HANDLED;
 }
 
+static void ast2400_set_irq(struct driver_priv *priv, bool enable)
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
+	rc = request_irq(irq, priv->mc->irq_handler, IRQF_TRIGGER_HIGH,
+			 DRV_NAME, ctx);
 	if (rc)
 		return rc;
 
 	priv->irq = irq;
 
 	/* enable interrupts */
-	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL, ASPEED_MCR_INTR_CTRL_ENABLE,
-			ASPEED_MCR_INTR_CTRL_ENABLE);
+	priv->mc->set_irq(priv, true);
 
 	return 0;
 }
@@ -347,8 +357,7 @@ static void aspeed_remove(struct platform_device *pdev)
 	struct driver_priv *priv = mci->pvt_info;
 
 	/* disable interrupts */
-	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL,
-			ASPEED_MCR_INTR_CTRL_ENABLE, 0);
+	priv->mc->set_irq(priv, false);
 
 	free_irq(priv->irq, mci);
 
@@ -364,6 +373,8 @@ static const struct aspeed_mc ast2400_mc = {
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
 	.unlock_needed = true,
+	.irq_handler = ast2400_irq_handler,
+	.set_irq = ast2400_set_irq,
 };
 
 static const struct aspeed_mc ast2600_mc = {
@@ -372,6 +383,8 @@ static const struct aspeed_mc ast2600_mc = {
 	.conf_dram_type = ASPEED_MCR_CONF_DRAM_TYPE,
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
+	.irq_handler = ast2400_irq_handler,
+	.set_irq = ast2400_set_irq,
 };
 
 static const struct of_device_id aspeed_of_match[] = {

-- 
2.34.1

