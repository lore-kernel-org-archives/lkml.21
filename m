Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001954;
	b=dU4z0ik7JY8pAqzGvaU2hhWNxpZ4I1Pnh+L8yMROc+tt8tDhv5XpP0KZk7ns0Svn8TNz
	 didQWOfcipKXYrarVBjo6G2fs9RvWWKgCFrpyouaQSW23CmMFMsQh8bQvWjjiWkaFWaXW
	 QOLXQNRbMihy6uvbpWKuVMI64i2s40Q+0PpPJrssyCxKJW9Jkk1Qpc1anlFUyDbNgPNan
	 AV5xo/TF0nfC82TjXE6UUN/6OK1prY8Rn172mc8eA7Q+CYNZgcksdWsL76yStBTFJpJSz
	 k+eyx97R0wIt9zgoEe60Jem+JnOkfvrTZLk+/apmWWiJFDLlKfE5OFRvzMWNvFlnMPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
	b=MXAyg8iYxvCgl4OxRcGoolX6E9fA6Zt1XUfPeJ6cQeqx0RnQvMZWrvlBMvQ/H/o/Qk/E
	 cZCHbDg20UuKoSAnposQuB9Eb8YKufbvSKaXWwBFmBz2WeajOmyTF3FLxEoQx6VA97Z5u
	 Dk+sl7nJzF/s72EAr/BaTxKwqyjr5TPqHO7ycUQb81yqNf2/76eM/SVD5D54HS6lHppKM
	 SyI7vueOIFlP5eGSOON4xlnCNCgreCfYaoPE2xToKyrRdm0zJAO3GL4ovk/PyD1FtxjXi
	 rIZ6+zdKpMsfuLBbVHuwgMc0DkF4+VoBmYOfP2LDOLP/TOY9bRqCesfojT9Iwtuk5MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEEsxL8s;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90498606A335
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90498606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEEsxL8s
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb61185057so62572115e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001952; x=1796606752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
        b=uEEsxL8sF1XqfuZEgVojUt7btxVMj1otg8o9xTBE9zke1d22e2Pj4xz7FGaEB0VVtX
         /hbG8JJgcF0Uuj6svWr+BqMAYaLAT2eGpMVECczopTUjHzQacRYXCtP5lwq/oqGguFnv
         k+2fFMXVJFcGJai+i3SBeoFwWfySfcPdB3FXx2tEHOdj8Ln+Gk3fzLzWowwJc1rZW7IY
         +BSpWY6VtcsbajT/px+2OThhSp6KeZGbR6X3fcUNMWPSh/7si1xFG0EAZMMCIgYYkBr3
         c5gMaplQRhhLIYBKCtnVbWYVskyr667fxjezHqFGe7p4RYFiCQn5BeJHr7eihzDyAQjc
         Okow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001952; x=1796606752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
        b=2jn5fBLuEEn/S3SP1mTXCu288FOwuCRsTi+4Q9yl74t8D1uFNl0BMfW6CEM894PSYZ
         ZHNjc+mxtZJiOZkmo5OM841PD2oiVcv2X0wEH2+87+rM3osOoTOsV7+n+ZhBGlj/lu2Y
         0H6UF++P5kkaGWw+WXD6zcS0WyQyxrncjFRvaSI+3Gf4du7GHuNSRX0/PW905nZyxNlD
         l04sgoNLXMAo5dfjEjVuxbf6QTiT+ElSP9ErKjIEq6dDafyj71C1noUWn480upSzLsVl
         uK/sM/LDvdFzq7W4T0mmuQwUHeRCmRkQ+rEBHfbpSbmx1e9KUuHVeXyvgNzteYBukLbR
         75zw==
X-Forwarded-Encrypted: i=1; AL+hErE+T3HPqiQv4UDHqBFvtWC0rYsyRaciujB4nwwc+OaXROMwA2U++zVgWcDVPTDTxbY8xhkS4Sc9DOScAuo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oBmoawQwj+BjWuBj+aj1JbqpXh6bJXjfc3H2vZEVE/W3306RD
	UuGXlklFz4o+tHTJRY8i/NLNpvHO4eorEfGQfiZ5fnddK9szdu4z//WD
X-Gm-Gg: AZFdTZd/fYVBc03luGW7ItKfK5zd8m/45jsghJUMiaR42TB2/S6FL/Lf9kVTmWOoqbg
	oRat2WGfmim015uDPoAg/UnJjiWqe27cHr3u/NCLOEiXyZljlNZLUyg/4bUZVdXi0JurqtGDu96
	zsQa9XwPiGGLMGoo0sv5J6FCoQCLZhT0RSlqTQuVuZPdes+CZ9EYuZolzB2lHp5ix/UAa07bXwl
	/4gnEjeJIUEbGnmDd10x7liV9BERQZcdPjJCjMPEE0ilMDJwRWtVIP3YHxq1HaSwS4aHNKX+CVU
	tFWrlHDkQaXzUACHIbzg6M8wMSsmAVasJheJP3AEP37BBW6MQU7zIzshsd71Czqe/YJmQlFmg+e
	o60FuWBHDn2VXq2+syABaQ4WnrF5/8uMu7J2nrUXNdfzxCfAUERKlic3yJ3jNJGe0uYhc7eJ01R
	5jm+sfv1bOV2CzhWok9bKr94t/pWei++5ZwrDuLOtn1v56cT7A9YFEI8ZJn1R1bsCaM640P+8Kh
	MsO9BQRH/eFMf0HauSY80/GvO6pfGAOg5oDQh9au81A3FJNHM2sorMdR1G9YvHdH7vU78flYfyi
	sL1CCsclwZOT48X72JpIEAAsGJ5NxPmafo3+vWTYqCXMDl2vo3cxrwrt9uNZ8MhcOsE2TRAbK/a
	ob97wc9tRvi8MBFnW0w==
X-Received: by 2002:a05:600c:1d29:b0:4a9:2a92:231f with SMTP id 5b1f17b1804b1-4bb88804d4dmr666901595e9.7.1796001951907;
        Sun, 29 Nov 2026 17:25:51 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:51 -0800 (PST)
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
Subject: [PATCH v16 5/8] clk: en7523: convert to full clk_hw implementation for en7581
Date: Mon, 30 Nov 2026 02:25:03 +0100
Message-ID: <20261130012507.660547-6-ansuelsmth@gmail.com>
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

In preparation for support of .set_rate, convert the clock register
logic from fixed clock implementation to full clk_hw implementation with
dedicated OPs for Airoha EN7581 SoC.

While at it also rework the en7581_register_clocks() and
en7523_register_pcie_clk() function to return error on clock register
fail or on allocating dynamic memory.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 105 +++++++++++++++++++++++++++------------
 1 file changed, 74 insertions(+), 31 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index 6c522dca51e0..20b387bd4e64 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -126,6 +126,12 @@ struct en_clk_gate {
 	struct clk_hw hw;
 };
 
+struct en_clk {
+	struct regmap *map;
+	const struct en_clk_desc *desc;
+	struct clk_hw hw;
+};
+
 struct en_rst_data {
 	const u16 *bank_ofs;
 	const u16 *idx_map;
@@ -683,10 +689,11 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 		.ops = &soc_data->pcie_ops,
 	};
 	struct en_clk_gate *cg;
+	int ret;
 
 	cg = devm_kzalloc_obj(dev, *cg);
 	if (!cg)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 
 	cg->base = np_base;
 	cg->hw.init = &init;
@@ -694,8 +701,9 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	if (soc_data->pci_unprepare)
 		soc_data->pci_unprepare(dev, cg);
 
-	if (devm_clk_hw_register(dev, &cg->hw))
-		return NULL;
+	ret = devm_clk_hw_register(dev, &cg->hw);
+	if (ret)
+		return ERR_PTR(ret);
 
 	return &cg->hw;
 }
@@ -773,7 +781,8 @@ static void en7523_register_clocks(struct device *dev, struct clk_hw_onecell_dat
 	}
 
 	hw = en7523_register_pcie_clk(dev, np_base);
-	clk_data->hws[EN7523_CLK_PCIE] = hw;
+	if (!IS_ERR(hw))
+		clk_data->hws[EN7523_CLK_PCIE] = hw;
 }
 
 static int en7523_clk_hw_init(struct platform_device *pdev,
@@ -796,46 +805,77 @@ static int en7523_clk_hw_init(struct platform_device *pdev,
 				     en7581_rst_ofs);
 }
 
-static void en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
-				   struct regmap *map, void __iomem *base)
+static unsigned long en7581_recalc_rate(struct clk_hw *hw,
+					unsigned long parent_rate)
+{
+	struct en_clk *c = container_of(hw, struct en_clk, hw);
+	const struct en_clk_desc *desc = c->desc;
+	struct device *dev = clk_hw_get_dev(hw);
+	struct regmap *map = c->map;
+	u32 val, reg, rate;
+	int err;
+
+	err = regmap_read(map, desc->base_reg, &val);
+	if (err) {
+		dev_dbg(dev, "Failed reading fixed clk rate %s: %d\n",
+			desc->name, err);
+		return 0;
+	}
+	rate = en7523_get_base_rate(desc, val);
+
+	reg = desc->div_reg ? desc->div_reg : desc->base_reg;
+	err = regmap_read(map, reg, &val);
+	if (err) {
+		dev_dbg(dev, "Failed reading fixed clk div %s: %d\n",
+			desc->name, err);
+		return 0;
+	}
+
+	return rate / en7523_get_div(desc, val);
+}
+
+static const struct clk_ops en7581_clk_ops = {
+	.recalc_rate = en7581_recalc_rate,
+};
+
+static int en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
+				  struct regmap *map, void __iomem *base)
 {
 	struct clk_hw *hw;
-	u32 rate;
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
 		const struct en_clk_desc *desc = &en7581_base_clks[i];
-		u32 val, reg = desc->div_reg ? desc->div_reg : desc->base_reg;
+		struct clk_init_data init = {
+			.ops = &en7581_clk_ops,
+		};
+		struct en_clk *en_clk;
 		int err;
 
-		err = regmap_read(map, desc->base_reg, &val);
-		if (err) {
-			dev_err(dev, "Failed reading fixed clk rate %s: %d\n",
-				desc->name, err);
-			continue;
-		}
-		rate = en7523_get_base_rate(desc, val);
+		en_clk = devm_kzalloc_obj(dev, *en_clk);
+		if (!en_clk)
+			return -ENOMEM;
 
-		err = regmap_read(map, reg, &val);
-		if (err) {
-			dev_err(dev, "Failed reading fixed clk div %s: %d\n",
-				desc->name, err);
-			continue;
-		}
-		rate /= en7523_get_div(desc, val);
+		init.name = desc->name;
+		en_clk->map = map;
+		en_clk->desc = desc;
+		en_clk->hw.init = &init;
 
-		hw = devm_clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
-		if (IS_ERR(hw)) {
-			dev_err(dev, "Failed to register clk %s: %ld\n",
-				desc->name, PTR_ERR(hw));
-			continue;
-		}
+		err = devm_clk_hw_register(dev, &en_clk->hw);
+		if (err)
+			return dev_err_probe(dev, err, "Failed to register clk %s\n",
+					     desc->name);
 
-		clk_data->hws[desc->id] = hw;
+		clk_data->hws[desc->id] = &en_clk->hw;
 	}
 
 	hw = en7523_register_pcie_clk(dev, base);
+	if (IS_ERR(hw))
+		return PTR_ERR(hw);
+
 	clk_data->hws[EN7523_CLK_PCIE] = hw;
+
+	return 0;
 }
 
 static int en7523_reset_update(struct reset_controller_dev *rcdev,
@@ -1117,7 +1157,9 @@ static int en7581_clk_hw_init(struct platform_device *pdev,
 
 	priv->base = base;
 
-	en7581_register_clocks(&pdev->dev, clk_data, map, base);
+	ret = en7581_register_clocks(&pdev->dev, clk_data, map, base);
+	if (ret)
+		return ret;
 
 	val = readl(base + REG_NP_SCU_SSTR);
 	val &= ~(REG_PCIE_XSI0_SEL_MASK | REG_PCIE_XSI1_SEL_MASK);
@@ -1179,7 +1221,8 @@ static void en751221_register_clocks(struct device *dev,
 
 	/* PCI */
 	hw = en7523_register_pcie_clk(dev, np_base);
-	clk_data->hws[EN751221_CLK_PCIE] = hw;
+	if (!IS_ERR(hw))
+		clk_data->hws[EN751221_CLK_PCIE] = hw;
 
 	/* SPI */
 	rate = EN751221_SPI_BASE;
-- 
2.55.0

