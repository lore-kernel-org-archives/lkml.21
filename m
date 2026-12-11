Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958381;
	b=4Ki1LpmUNmRQRknEfjbebDAaQLt92tuPT3z4KvgU7MFToKGKJgwGK1mzJ3yYZe9nP3Hh
	 Fzf5t5yTbnSlk4kP3kwk9hqFEq1PgrRZuxxPRi8oBToSFXat+iCTPNIzmXq4BK4LR0CFg
	 JUSTXNRpUdcFtxL+qQqfxN1bLE0jL/2GcfboGavM8NJONdA+2NQiiSegKkplohnxqfWIn
	 7dQ9sumkjLYN4skxOVUE/2Fh+CGamBoOcjqloxM2QGlKtsnTcOVzdk3rbGsUNokEGp/b3
	 UfzyHvvfiZ4tfDGUxxzWboCe9l5eO0vFWybPx6/HhO8ZeK2rSrmjMxxP7pg4+c7p8uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958381;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/vpa0H4hmgNSjMA2T+wK29/47IKG0UAQ5NmVD79HSbw=;
	b=5L69SMwnBvVY1nlrAAdpX6V1UPaXsytzJOb0Dy4Q3ahzwMy9rMWxI698FmH/J/IXcbrc
	 CSe3hMledp+O04O6HZUW55sGnPM81o1d+BGJYzoM6UiZIXHfDDlyrM+0HA6OMgG8b8Xy0
	 dyhlderfNrPK9BBJxjdGQKqqj9XkPfUm321cVm2lQNBpJABy/aAwyoapi+n63yVMFUPC5
	 NpaEe5XEscpY8HOKBIAx+4yuN2PWy1iCN0fnc7yCz1zL8g4au9BvncbQg6WbL8U4eezTk
	 IyVNNvPmUvy+z6/pVfQ7aLkyfwE3qzQj2FaV5jc49qQQ5l50PG0G0s1++8ZiH3cz5Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90823606A68D;
	Fri, 11 Dec 2026 03:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90823606A68D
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
Date: Fri, 11 Dec 2026 11:06:16 +0800
Subject: [PATCH v9 04/10] EDAC/aspeed: Don't unlock the interrupt control
 register on AST2600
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
Message-ID: <20261211-edac-v9-4-c8fa9101bb42@aspeedtech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=2732;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=gT40e/F3bfwZ8GCReQrBK6lfbr2g1HxozOohXMdsTWQ=;
 b=KJESiMlDO0JcVWBHp+We0K5m+F6B7LAoWzjWyrpMQICRUIjct2tbj2iwbdSK36dbwxDkXzaz7
 XEnPhRdZ4QpA8gcxx/5ou7VBGryxScoEjlyZOcvFuLmi3wchkhNuCGw
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=

On the AST2600 the interrupt control register can be written without
the unlock key. Unlocking also makes the rest of the memory controller
settings writable, so skip it where it isn't needed.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
Tested on an AST2600 by injecting correctable errors with the memory
controller's error injection; the trigger is repeated because a single
one doesn't always produce an error:

  # mw 1e6e0000 fc600309
  # for i in 1 2 3 4 5 6 7 8; do mw 1e6e00b0 81; done
  EDAC MC0: 1 CE address(es) not available on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x0 offset:0x0 grain:16 syndrome:0x0)
  EDAC MC0: 1 CE on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x81818 offset:0x440 grain:16 syndrome:0x0)
---
 drivers/edac/aspeed_edac.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index d8e10df5a895..92c85fb51e50 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -36,6 +36,7 @@ struct aspeed_mc {
 	u32 conf_dram_type;
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
+	bool unlock_needed;
 };
 
 struct driver_priv {
@@ -58,12 +59,14 @@ static void mcr_update_bits(struct driver_priv *priv, u32 reg, u32 mask,
 	tmp = (tmp & ~mask) | (val & mask);
 
 	/* enable write to MCR register set */
-	writel(ASPEED_MCR_PROT_PASSWD, priv->regs + ASPEED_MCR_PROT);
+	if (priv->mc->unlock_needed)
+		writel(ASPEED_MCR_PROT_PASSWD, priv->regs + ASPEED_MCR_PROT);
 
 	writel(tmp, priv->regs + reg);
 
 	/* disable write to MCR register set */
-	writel(~ASPEED_MCR_PROT_PASSWD, priv->regs + ASPEED_MCR_PROT);
+	if (priv->mc->unlock_needed)
+		writel(~ASPEED_MCR_PROT_PASSWD, priv->regs + ASPEED_MCR_PROT);
 
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
@@ -360,12 +363,21 @@ static const struct aspeed_mc ast2400_mc = {
 	.conf_dram_type = ASPEED_MCR_CONF_DRAM_TYPE,
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
+	.unlock_needed = true,
+};
+
+static const struct aspeed_mc ast2600_mc = {
+	.conf_reg = ASPEED_MCR_CONF,
+	.conf_ecc = ASPEED_MCR_CONF_ECC,
+	.conf_dram_type = ASPEED_MCR_CONF_DRAM_TYPE,
+	.dram_type = { MEM_DDR3, MEM_DDR4 },
+	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
 };
 
 static const struct of_device_id aspeed_of_match[] = {
 	{ .compatible = "aspeed,ast2400-sdram-edac", .data = &ast2400_mc },
 	{ .compatible = "aspeed,ast2500-sdram-edac", .data = &ast2400_mc },
-	{ .compatible = "aspeed,ast2600-sdram-edac", .data = &ast2400_mc },
+	{ .compatible = "aspeed,ast2600-sdram-edac", .data = &ast2600_mc },
 	{},
 };
 

-- 
2.34.1

