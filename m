Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001953;
	b=BQMgnmizyNbRKNReh01KnAj2izP/hXJ+iNpXv5kzlFld/GHTkY0pVoK2xWWxmM8roTvl
	 MGSLcdJZrroO1oTjL1NG4ZSUp61ZDbdUO2k3guQxYjPy/h3ah6djGuKsmlFcbzN+yXMsb
	 BUBucI3A1xM/Cinv3OLunavdYxrg5fvnpeW1Xm7mnDZ3TMyficBznhwCCjGzqH3ffxfym
	 kAGoWSDep5V2WrbuDkehWFu3MEWz/IUuHcO8mOHS3EsYK5R5Btkl0ZUpj1fnsfpNF/EJg
	 RlQgDwGhuE/LeouAM0/aQ23ExHxOHFoFtQhn4egGDBh1A6tfTeYujjuRTKAfKxGyk3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
	b=bvNy5FveWytJyYYPeRY2BUpWksovL/IoC8OZyQa3yqdEGg5tE6RCdNtzvmTX529D9Fxt
	 hiI8cZvoOsAiY+hcoeHeeiKNQyqeYN+UF09XxU6tf4BHwp15y7nxcK09yOBNWEPxEDBN5
	 2lF7qNuK+c+f1hl3lPYPDAt7lc27IBLuvjbOno5atR/O9GKkAsieejpkEnVr+1P+vRgnc
	 Eb1Yji5KG6LqbADen1qT7UQf+aD6WsgR1LIpJMBFuTQzxTo+e1caVsUwemJBsV4Rd+2wW
	 9funJu+ck0IBMM/SZfZnFpKbfc/ST8LdoOyBlTjwfkWV6jdGB/ARENb5AoSno7/cv2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDJNfA9b;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE49606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE49606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDJNfA9b
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so89831795e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001950; x=1796606750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
        b=RDJNfA9bYD5ig5ZP1DxiWmPu4J6kr0G2k3wq+DwEOiKOkHv6gnX6hlKGdi9cicxOGt
         c32fIGG0/Deg/BxOYoxAvKcDQAALpOcIam2SJDCaIR43fR5rPok9BqHZC17XlSJeyJpO
         HjEU1cym7ARpBAS+58Iaq1olM/Cv0tTZhBWqNsg6O+iRuWLYoG1QMWrb5udzNhj5GSI6
         KPZIk+u640MpUW6clO0DM/uvnb3GsobyD4gdJXGLrpr3Jz6z6HhQMSbH1Ev5DS4vhCZU
         3fsWRdNJZUy2mbSzeg8+H3UVej4rgEnUn/lVnuYkWv9IkOBmVQoQixBCT1HGPtks7tG0
         eWtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001950; x=1796606750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
        b=eOTwqPOuvnR5osAKgdsamPTEB3xA6EgvKs3I6nR80vZ4jFP13JzP6gkjWnXTorZfOm
         WfiAw8/Ejb928Wp9MtH58ISVddUG15zMn60IInWenYVA621wpZY8Qszyl5zB8cvHBKPe
         /P5N/JAWEzR2Y+WCcO/TWKyFPXX/BbfQC+Hww8nPB5UNK0VczIuWq02REPjOEZbC+HkN
         swuGXLJJaXoQqnUmJouPVdHEcCpEuXBJQ5fPHjI1Sq1sLEFYs/ayb+BGC0Xny9k+LQ74
         Q7iyV7iljDcLeIpy1o08jO/WPh5wm6Apa8YJCKM8+nwki4wQVVQc6tWKMkwrbJsCAkMx
         q2sg==
X-Forwarded-Encrypted: i=1; AL+hErG4sISpBiUFubDC6ZV+WZE411b6YI6rNmt6wfNzPEVtsh4Ia92R6qGcT0TH0g3rb6fUzmdlqN74JpqoFl4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mDLpydqw45VyMbgMJ5XFuOoP7hEbxU47zrlViBW+VhchbRAaR
	sCJI+O5hQayfAypsK6eqpISd4jVM396vcBWhGY1b2BC4CDjvzQQdNYNa
X-Gm-Gg: AZFdTZck4AhZZO+4sUvEJ6h4qRw6XV+423zkwD3thcU1r0llva1qug6LU+V9o4HAx03
	bbknCYlqZ/HgslWZLVT8c6RwKhlfmZdMhcRf0+ZDHqG+JftchOZqdNQZXTywrsSEuL0AKJIqC/b
	nHYZJdDmJ88iN9YPlL4FQ4cC/1DrCuuPZCJoXGu/h/Tknp6jWb9FH8CnIrYCyo2t3/C51xQgeWw
	VWuugUgdF5KpiUIFoA4SZO+Hey9FMPZ1GP3vqyblWIm5+TZLXEPrxKL+rshduf9TSFZJ54vghgj
	LCyEJWLdv1geeBG32avzTANAIPQAaWFDmTj8ElYYUlRTqOm8QtdCN14ROy7PsIFyMDckGbnQryR
	nVwc/hf+FK3i7qO0Y8T66lqCdNF6wMBfMLvh8x+blIa56FLd94ziIg409OOinYvTqtoekl7Km0h
	NMnXvr2EvHLkjtkVDxFImPeH7uzyPAw/lpiyRwhobHgOl2vZnMt4R94uBM7C6gJ67zU5NOypzWz
	y8DQfqLiSCZ1c+mBCvuqsQbI5hczqcY8Ue75uT7ju0qd1+Gm59hNBqbYjnzOZmQExhSsLDTXyIx
	fgeKUsk2NLRLXDBsd+T5caLb/G4j14swGdFkA28KjBtMm2L6eUiKmxBKd0pHaB/jKqKQTBL8bVO
	j/izZYLmiCjD2fYqBxQ==
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bb88922a67mr607094015e9.31.1796001950155;
        Sun, 29 Nov 2026 17:25:50 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:48 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v16 4/8] clk: en7523: protect concurrent access to reset and PCI register
Date: Mon, 30 Nov 2026 02:25:02 +0100
Message-ID: <20261130012507.660547-5-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130012507.660547-1-ansuelsmth@gmail.com>
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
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

Use spinlock for concurrent access to reset and PCI register to catch case
when clock is enabled/disabled while a reset is also operated at the same
time. This is needed as register are shared for both clock and reset
operation and rmw operation require protection against writing inconsistent
data.

Some minor rework was needed for early PCI unprepare case to reference the
global spinlock.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 94 ++++++++++++++++++++++++++++++----------
 1 file changed, 72 insertions(+), 22 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index ba66ac6de13b..6c522dca51e0 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -150,7 +150,7 @@ struct en_clk_soc_data {
 	const struct clk_ops pcie_ops;
 	int (*hw_init)(struct platform_device *pdev,
 		       struct clk_hw_onecell_data *clk_data);
-	void (*pci_unprepare)(struct en_clk_gate *cg);
+	void (*pci_unprepare)(struct device *dev, struct en_clk_gate *cg);
 };
 
 static const u32 gsw_base[] = { 400000000, 500000000 };
@@ -585,47 +585,82 @@ static int en7523_pci_is_enabled(struct clk_hw *hw)
 static int en7523_pci_prepare(struct clk_hw *hw)
 {
 	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
+	struct device *dev = clk_hw_get_dev(hw);
 	void __iomem *np_base = cg->base;
+	struct en_clk_priv *priv;
 	u32 val, mask;
 
+	priv = dev_get_drvdata(dev);
+
 	/* Need to pull device low before reset */
-	val = readl(np_base + REG_PCI_CONTROL);
-	val &= ~(REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT);
-	writel(val, np_base + REG_PCI_CONTROL);
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_PCI_CONTROL);
+		val &= ~(REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT);
+		writel(val, np_base + REG_PCI_CONTROL);
+	}
+
 	usleep_range(1000, 2000);
 
 	/* Enable PCIe port 1 */
-	val |= REG_PCI_CONTROL_REFCLK_EN1;
-	writel(val, np_base + REG_PCI_CONTROL);
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_PCI_CONTROL);
+		val |= REG_PCI_CONTROL_REFCLK_EN1;
+		writel(val, np_base + REG_PCI_CONTROL);
+	}
+
 	usleep_range(1000, 2000);
 
 	/* Reset to default */
-	val = readl(np_base + REG_RESET_CONTROL1);
-	mask = REG_RESET_CONTROL_PCIE1 | REG_RESET_CONTROL_PCIE2 |
-	       REG_RESET_CONTROL_PCIEHB;
-	writel(val & ~mask, np_base + REG_RESET_CONTROL1);
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_RESET_CONTROL1);
+		mask = REG_RESET_CONTROL_PCIE1 | REG_RESET_CONTROL_PCIE2 |
+		       REG_RESET_CONTROL_PCIEHB;
+		writel(val & ~mask, np_base + REG_RESET_CONTROL1);
+	}
+
 	usleep_range(1000, 2000);
-	writel(val | mask, np_base + REG_RESET_CONTROL1);
+
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_RESET_CONTROL1);
+		writel(val | mask, np_base + REG_RESET_CONTROL1);
+	}
+
 	msleep(100);
-	writel(val & ~mask, np_base + REG_RESET_CONTROL1);
+
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_RESET_CONTROL1);
+		writel(val & ~mask, np_base + REG_RESET_CONTROL1);
+	}
+
 	usleep_range(5000, 10000);
 
 	/* Release device */
-	mask = REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT;
-	val = readl(np_base + REG_PCI_CONTROL);
-	writel(val & ~mask, np_base + REG_PCI_CONTROL);
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_PCI_CONTROL);
+		mask = REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT;
+		writel(val & ~mask, np_base + REG_PCI_CONTROL);
+	}
+
 	usleep_range(1000, 2000);
-	writel(val | mask, np_base + REG_PCI_CONTROL);
+
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_PCI_CONTROL);
+		writel(val | mask, np_base + REG_PCI_CONTROL);
+	}
+
 	msleep(250);
 
 	return 0;
 }
 
-static void __en7523_pci_unprepare(struct en_clk_gate *cg)
+static void __en7523_pci_unprepare(struct device *dev, struct en_clk_gate *cg)
 {
+	struct en_clk_priv *priv = dev_get_drvdata(dev);
 	void __iomem *np_base = cg->base;
 	u32 val;
 
+	guard(spinlock_irqsave)(&priv->lock);
+
 	val = readl(np_base + REG_PCI_CONTROL);
 	val &= ~REG_PCI_CONTROL_REFCLK_EN1;
 	writel(val, np_base + REG_PCI_CONTROL);
@@ -634,8 +669,9 @@ static void __en7523_pci_unprepare(struct en_clk_gate *cg)
 static void en7523_pci_unprepare(struct clk_hw *hw)
 {
 	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
+	struct device *dev = clk_hw_get_dev(hw);
 
-	__en7523_pci_unprepare(cg);
+	__en7523_pci_unprepare(dev, cg);
 }
 
 static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
@@ -656,7 +692,7 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	cg->hw.init = &init;
 
 	if (soc_data->pci_unprepare)
-		soc_data->pci_unprepare(cg);
+		soc_data->pci_unprepare(dev, cg);
 
 	if (devm_clk_hw_register(dev, &cg->hw))
 		return NULL;
@@ -677,10 +713,16 @@ static int en7581_pci_is_enabled(struct clk_hw *hw)
 static int en7581_pci_enable(struct clk_hw *hw)
 {
 	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
+	struct device *dev = clk_hw_get_dev(hw);
 	void __iomem *np_base = cg->base;
+	struct en_clk_priv *priv;
 	u32 val, mask;
 
+	priv = dev_get_drvdata(dev);
 	mask = REG_PCI_CONTROL_REFCLK_EN0 | REG_PCI_CONTROL_REFCLK_EN1;
+
+	guard(spinlock_irqsave)(&priv->lock);
+
 	val = readl(np_base + REG_PCI_CONTROL);
 	writel(val | mask, np_base + REG_PCI_CONTROL);
 
@@ -690,10 +732,16 @@ static int en7581_pci_enable(struct clk_hw *hw)
 static void en7581_pci_disable(struct clk_hw *hw)
 {
 	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
+	struct device *dev = clk_hw_get_dev(hw);
 	void __iomem *np_base = cg->base;
+	struct en_clk_priv *priv;
 	u32 val, mask;
 
+	priv = dev_get_drvdata(dev);
 	mask = REG_PCI_CONTROL_REFCLK_EN0 | REG_PCI_CONTROL_REFCLK_EN1;
+
+	guard(spinlock_irqsave)(&priv->lock);
+
 	val = readl(np_base + REG_PCI_CONTROL);
 	writel(val & ~mask, np_base + REG_PCI_CONTROL);
 }
@@ -794,11 +842,14 @@ static int en7523_reset_update(struct reset_controller_dev *rcdev,
 			       unsigned long id, bool assert)
 {
 	struct en_rst_data *rst_data = container_of(rcdev, struct en_rst_data, rcdev);
+	struct en_clk_priv *priv = dev_get_drvdata(rcdev->dev);
 	u32 offset = rst_data->bank_ofs[id / RST_NR_PER_BANK];
 	void __iomem *addr = rst_data->base + offset;
 	bool inverted = false;
 	u32 val;
 
+	guard(spinlock_irqsave)(&priv->lock);
+
 	/* For PCIC reset logic is inverted, 0:assert 1:deassert */
 	if (offset == REG_NP_SCU_PCIC)
 		inverted = true;
@@ -890,7 +941,6 @@ static int en7581_serdes_phy_set_mode(struct phy *phy, enum phy_mode mode,
 	struct en_serdes_phy_instance *instance = phy_get_drvdata(phy);
 	struct en_clk_priv *priv = dev_get_drvdata(phy->dev.parent);
 	u32 reg, mask, sel, val;
-	unsigned long flags;
 
 	switch (instance->serdes_port) {
 	case AIROHA_SCU_SERDES_PCIE1:
@@ -977,12 +1027,12 @@ static int en7581_serdes_phy_set_mode(struct phy *phy, enum phy_mode mode,
 		return -EINVAL;
 	}
 
-	spin_lock_irqsave(&priv->lock, flags);
+	guard(spinlock_irqsave)(&priv->lock);
+
 	val = readl(priv->base + reg);
 	val &= ~mask;
 	val |= sel;
 	writel(val, priv->base + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
 
 	return 0;
 }
-- 
2.55.0

