Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432026;
	b=a/N7QJpkHqkS1sq0eMo+xsB5cGKmxI/fDZA+k5sGBqx3z2biOO2OVDh0H+oguj+e5rhM
	 DXF136iorvzLC83J+CIbAYmy5N3Iipg47kxeXHJb8Zy8or+Nt4E6RfVe9wCPGvKAPZ2eo
	 IsN4BD1BOvxqkvIS1wGRsMOOyiu1+axeelkhSAhOcWBSwxm42srxJqqX8F+6JKaiqZkfC
	 5RnpiIj+nfFANw5YLN0ikSlY1/aOnZcXQREshfGLy0+/9UHZT5ksliYeyXtzC3j/dj4V1
	 HqQzPOqouArYtjHdh3V7e5ZFzkFGpNRlBGLA0RiZaM5OysQqcQ1SbCJ54a7TdzatPSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432026;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=o0b6yCIr1GZ6J5B0uyTN1AQgVQt7XmOrWsZZALJehak=;
	b=eJJFg7ii9R90RIJBwk84hL6+VwlpI6YNlQCRoXnLHCepkF1Vv5QIvAeGuUIe+hhX/MOY
	 oDU9D2Ax9yXS+IlfGWVvn4yIdxwlBGVo1oxGJjxKp2DB2db0ezLOQzcMR7v1Y3jE8Ltr9
	 i1gcTTqLjfwPVFEKvK99AvYTy4W57yCT6lnFIhdTpnvhtJpj/Wv2ueOAuxa4UtuHRClTS
	 mBw/zOAN7A6xkf1LvCjPR2G3hqKgLJhP8HXcchz5GN6Hne64OI4ikx1p35P3wb801cyjg
	 B60UXiKIaL9YpPUhn336cLT+oLcdc4i86sWIHpCCwJh/zT1rUO4gCKrSD5NdBqSnsgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B09606A6B5;
	Sat,  5 Dec 2026 00:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B09606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Sat, 5 Dec
 2026 08:53:34 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Sat, 5 Dec 2026 08:53:34 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Sat, 5 Dec 2026 08:53:36 +0800
Subject: [PATCH v8 04/10] EDAC/aspeed: Don't unlock the interrupt control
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
Message-ID: <20261205-edac-v8-4-8a27981a6053@aspeedtech.com>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
In-Reply-To: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796432014; l=2615;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=b6X7xGiteHsb5YASfeyDGrxfvdIUm2Xxi33pAfXA3iM=;
 b=W3EAiVoZT0NAmIGMJgMW4nR3tAII4ZWH7jhSMXZuS+reI6cp0QtpnElPRdJIXMtgcjFlwW93i
 Yl7mGlplqUOAPK8B5G6zgqQ9AsAHIFO3jq+98ipmYC7ZRlZaWtzends
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=

On the AST2600 the interrupt control register can be written without
the unlock key. Unlocking also makes the rest of the memory controller
settings writable, so skip it where it isn't needed.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
Tested on an AST2600 by injecting a correctable error with the memory
controller's error injection:

  # mw 1e6e0000 fc600309; mw 1e6e00b0 81
  EDAC MC0: 1 CE address(es) not available on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x0 offset:0x0 grain:16 syndrome:0x0)
  EDAC MC0: 1 CE on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0xb2b2f offset:0x180 grain:16 syndrome:0x0)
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

