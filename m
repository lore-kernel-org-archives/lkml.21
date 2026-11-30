Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062391;
	b=HK4EoERCBXAf28kl4KWpkgYtV8+awjXvoa7DQi9gZ3l7CAzGruJSVYM59pkahqR5B8gE
	 wbB1ebwEvppwo/5yBo4CORG+9FGzg3US9lAcCRDF4wXYJqely+uxqgHX/C8Bi20fbrC2x
	 De+3oOQbz9x23IPi+KVcDVIgB7gHadCqda3iD1T7Mxt65PiyBtJZ4H7H541ja5ZwPZpks
	 nSG5cEKN7/MLQi908+j7CRg7AL+tHXhAHP4/amZUrKxgrr7AVXsR3PG/olNwTjxgoawZ3
	 SUYQT/6OPrRS7ZJzynxY7gervuYa6U6fVyiBfVL6eOZj8U62t9TipHsx3x3qzHc47uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
	b=QvQ0qK5OwG81rAkJOgKdRtHNxzC/zbpL7izpSMajqTwKse8zPUf8S0cMvxWQLyge9jVl
	 ugQyHwNaKeQnCHYlwcKa5qpI4lvu4bvt7irNt/YTKFkpmxl1Ox/qeAxSl/ukD5yGK4Fns
	 vrja4Oi99NfY6ebm5lI7JaEpI+//asFuqpWUjHYdBfviqmo3RlGOr84beVd2fqq8gxx2j
	 iAvAB0rBsiBH+H27ijCnmVQZUWFAVnjwzN2RS6lAw7cZktyegkeh2LbpUiHl8YeotB7WS
	 R0mrK7R4oA2OqatmvbriPe6Tu8COCs8Jf1pzL1ZrTjkurFU/HHsDS6jPWR67t1Y0Erg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxyfkLNX;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64C3606A685
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64C3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxyfkLNX
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so6453924f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062388; x=1796667188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
        b=KxyfkLNXHiVnwjpQ+CN33mJI/6tyBZS04jMi+ezWyGbFFyRv2notkoiMzcbSYlXuub
         YowYD/hlYzUZELDp08AxI5GqPSxFD68Efdl+1Yb7b3D1i3QspRoOGfgcxkp8Faj5SNV0
         U+UcgCqIyDrI0zQ6068mM3S8Acpb6fcnPdL3QI8fPkLA4Kqez/RrfT6PAYuBhFwEwIfp
         L1hsiwAW3wQs3hL53PSs0cjTSYT2Nmez8tZdoWkO3oP5dhbvTH9Zx/WLFc6QNn3X2Z79
         Wy2uYh4kmaJFTPNGMP/MPbH8LyzNGVfEVFY6hhq9D4E5GytevbCLT/drN4bEA4Xoyf/R
         jy6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062388; x=1796667188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
        b=AkF7dT0kV/AKAQyFygee9U2Ey0CeEDwf9hy9SU9uDji5TUqOM8sJjTMatRj8t29vKx
         MYpWl63xdY2sY/r+b1gIErNCMuqCdFlKR9IdXZhmLEbsa9zDu416OZspcKEqkMKt0hYi
         4Ef4gX31QasaLMmTgv+Vb2H+qCX464fndDT2G2VnIqggEw5g5ejkPjVk3ZCmeZdXeu+U
         rY93EuoKGWWY5qcl2xnFbBN+tCdm0XkJgLcWMs0qjsi1S2D96fX7D+RNINdPEboPQWqE
         2QLSSUVA2mZp0VBeh3Mz3IfzpsgyGboCM7MF/BObSWJVO6o6Zzg7kcGI2atY4ZfZ0qIA
         LBKA==
X-Forwarded-Encrypted: i=1; AL+hErFtCgwrqmV5rCuwo/dmDwXykC1SMVTpAIhISjnRyg3JbbWfrVN8ct0GD3FWR6vNenEbFzxjjJZ6HUdSzio=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bU4EMXbE8IVW3hTibr8omw1+QzQcwk42vFXm60EJwMtb7GFgs
	ei1EXe9By7U0Scv2eVY3mC5le+uzqjP2N7GLfqCIJ5Dx78rlOVVbc8x+
X-Gm-Gg: AZFdTZeHHYrbrSRYUfPf18+9BpCxnGNtYjY5j7/acNqCdWb5Jd0A2xKc5xmcX7w122q
	MMNvY7DO0fk60WXmOwGZUe1uynkFwL02XHD3x4yqsY1DdYPo5nJwvOrfTb+ARDrNrFtKY6h7/1+
	mdPwd8R2nvCGZXcTQAiUjeA/VuHncbazXEarCY3qcS29Fuh6+LLDG0Qi4NtDlCWzkFxK/Bo7FtI
	7xCNbigxNlxSWipxFiMTmte231R+60uUPFn0JNrytJGg/SRiEyviyX/W2PkYZ4b4b2cvswBunio
	XT1B2WC1b3a/ayb5u8aRY3ugvnM9q/R44kCVirZYKWLSTys8B/G7BIkjWQo+vJV9PpjfKzGKJt7
	ZiY9Pd0JqeItIb9BDUC7/2RQM4ADGymxbotHOSL0zxxCwJHyVfW9uArCKEPUKu7wxPZtoXtvpgq
	38yJgKJaMWsgGCXsSYp1hRrmZQ606oQdjKHcmGjbkJlWgaGgT2xHmL3H9HT5DMhSRdeWfZOKtXR
	Ngxg5gZlBG+Tn8aY/suUdlw8ddLRDrvto/8oquhHgYRbL6FdzaL3fNKaJQ1/BiHymtVk25ezsHj
	eWGf+3iVx4Iof0LVQDNFHf9jsItcDA/ZBydpquiX3KWWNgEAcVs38QdVjNiP2XH8hGhA1dR3F2q
	sbqs97I8Rpf7EdS70zVVSoNlQpmmHjLu2hw==
X-Received: by 2002:a05:600c:3508:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bb88826921mr698732055e9.5.1796062388200;
        Mon, 30 Nov 2026 10:13:08 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:07 -0800 (PST)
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
Subject: [PATCH v17 4/8] clk: en7523: protect concurrent access to reset and PCI register
Date: Mon, 30 Nov 2026 19:12:49 +0100
Message-ID: <20261130181255.693022-5-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130181255.693022-1-ansuelsmth@gmail.com>
References: <20261130181255.693022-1-ansuelsmth@gmail.com>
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

