Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.143.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441466;
	b=wHZnZINhsLDkXhs5enmMjDMUmc16zM+nbNHJb30robiV5unr/ukThgMa1Cm9RnxU6aOi
	 FBbC3AsT69d8b+cEr+pVDpntxTDUFaOO5NkhVyQ50EVRRBXDUX0j4itXC8xW6YrftLAY6
	 MUZWe8rR+IZPG1joLUe0JKbhkq5hnU3BqsabKU4lla+dyb/iq3obAF0QTsxaNDXN+M+Dk
	 4K0seTGOQ+XLl7/VDtKnYfOGdPEFlc5ehmq8dYrd/Wx+PRsrjOeTHw8fWjCIeiVYabkcJ
	 0PL1paYNoHjiYkfd1itSdaw6GjtkX9V6HRVC8GjEGDYScSQAsE3oR9p4eJ85tHnqLwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441466;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vXzhzcdh1jwfxKpIqzcwraA29wfsrFObkNbEYlIWgsk=;
	b=VFYWNajo9vol/QSMjzGC25KgGlxjaxIO/IOheUF55mBeURFd+UdLRNM7+iEAwS1Q5oES
	 QY+94J0PBCcl1tCg23OtBz0w/arF6dhyKrh/YHuFJhlN4gJ7shVr/BoFbJBCmg/ESmStc
	 3QcYdFph2F1fx6GcrSGTunOsmNSmWvdUx587Q9kQRB4AB+H5ETlQ6+ErqOYXTl2rwwdU2
	 qCHAwYnDwH+tJOgcVvUDmewWAaT9iFmxia/LyerY09EzXh4ztY20lmFVuprhSpr2XwCwT
	 h4ifwCk/NdTQ0NsOyWiwI9Eii0ghoxJWoNgIKIpBdc7BjiD+d1oWAex3L0+ChTeYg2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=x14.nl;
	spf=pass smtp.mailfrom=x14.nl;
	dkim=pass header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b=AgB9lpdT;
	arc=none smtp.remote-ip=5.75.143.220
Received: from zerosum.x14.nl (zerosum.x14.nl [5.75.143.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AB3606A685
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56AB3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=x14.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=x14.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=x14.nl header.i=@x14.nl header.a=rsa-sha256 header.s=zerosum header.b=AgB9lpdT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=x14.nl; s=zerosum;
	t=1798441458; bh=XMEVkXfkC1JT0Fp+JMH72VOWwEU07B2m0wFruYpXjgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AgB9lpdTRTPkfViPVzUpRypuD2rKW2bkRAz5jkuulhCYaGioeVF1N50mi58GvAlg5
	 DJoET8Mla0qf6zpBizCDd4+gOx9NX7oHqWsi/arOOujy8d9JS3fxLKs+NY89TQJtC1
	 V5Ym1lwgkWwVFli+f3bOpTRSWHo0ZPE8UXCoXLqMRr0J4PWljUV4LO0gDBWGhJBzvR
	 mgivvPAyLU2f4ys8caPXcW8hCYjBOciWmw1NlpvB8isqbYtsoOWuIbpThx/S1WiIR9
	 ms/qET2kZyb8m+BYTsJxhfR4kw0/jnjr67u0BE1hcAJ5zgLoWDHT/udztc3+v2DAZm
	 GHhAc+LlzcrIw==
Received: by zerosum.x14.nl (Postfix, from userid 0)
	id E1146DD9C3; Mon, 28 Dec 2026 07:04:18 +0000 (UTC)
From: "Michiel W. Beijen" <mb@x14.nl>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: "Michiel W. Beijen" <mb@x14.nl>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Owen O'Hehir <oo.hehir@gmail.com>,
	linux-phy@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] phy: starfive: jh7110-inno-hdmi: Compute rates missing from the table
Date: Mon, 28 Dec 2026 08:04:05 +0100
Message-ID: <20261228070406.3306097-3-mb@x14.nl>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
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

My 34" ultrawide runs at 3440x1440@50 with CVT reduced blanking, which
needs a 266.58 MHz pixel clock. That rate is not in the pre-PLL table,
so the PHY rejects it and X fails to set the mode:

    (EE) modeset(0): failed to set mode: Invalid argument

The monolithic StarFive driver computed the pre-PLL settings for any
rate, and this mode worked there. So I now compute the settings when
the table has no entry. I reuse the dividers of the 297 MHz and
148.5 MHz entries, which run the VCO at 8 and 16 times the pixel clock,
and let the fractional divider make up the rest. Both formulas give
exactly the table values for those entries.

My first try used the pattern of the fractional table entries, which
puts the feedback divider in MHz. That runs the VCO at 24 times the
pixel clock, 6.4 GHz here, and the pre-PLL never locked. So the
fallback only covers 87.5 to 297 MHz, where the VCO stays between 1.4
and 3.2 GHz. Lower rates still need a table entry.

Tested on a VisionFive 2 Lite at 3440x1440@50.

Signed-off-by: Michiel W. Beijen <mb@x14.nl>
---
 drivers/phy/starfive/phy-jh7110-inno-hdmi.c | 93 +++++++++++++++++----
 1 file changed, 79 insertions(+), 14 deletions(-)

diff --git a/drivers/phy/starfive/phy-jh7110-inno-hdmi.c b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
index 43e1a79f11dc..087e63f45306 100644
--- a/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
+++ b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
@@ -31,6 +31,7 @@
 #include <linux/phy/inno-hdmi-phy.h>
 #include <linux/phy/phy.h>
 #include <linux/slab.h>
+#include <linux/units.h>
 
 /*
  * StarFive (JH7110) Innosilicon HDMI PHY Register Definitions
@@ -191,6 +192,16 @@ static const struct post_pll_config post_pll_cfg_table[] = {
 	{ 594000000, 4, 20, 0, 0 }, /* postpll_postdiv_en = 0 */
 };
 
+/*
+ * Rates outside the table reuse the dividers of the 297 MHz and 148.5 MHz
+ * entries, which run the VCO at 8 and 16 times the pixel clock, and make up
+ * the difference with the fractional divider. These limits keep the VCO
+ * inside its 1.4 to 3.2 GHz range.
+ */
+#define STF_INNO_FRAC_X16_MIN_RATE	(87500 * HZ_PER_KHZ)
+#define STF_INNO_FRAC_X8_MIN_RATE	(175 * HZ_PER_MHZ)
+#define STF_INNO_FRAC_MAX_RATE		(297 * HZ_PER_MHZ)
+
 struct starfive_hdmi_phy {
 	struct device *dev;
 	struct regmap *regmap;
@@ -224,6 +235,48 @@ static inline struct starfive_hdmi_phy *to_starfive_hdmi_phy(struct clk_hw *hw)
 	return container_of(hw, struct starfive_hdmi_phy, hw);
 }
 
+static int starfive_hdmi_phy_pre_pll_cfg(struct starfive_hdmi_phy *inno,
+					 unsigned long rate,
+					 unsigned long parent_rate,
+					 struct inno_hdmi_phy_pre_pll_config *cfg)
+{
+	const struct inno_hdmi_phy_pre_pll_config *table_cfg;
+	u64 vco, fbdiv, rem;
+	bool x8;
+
+	table_cfg = inno_hdmi_phy_pre_pll_lookup(&inno->pre_pll, rate, rate);
+	if (!IS_ERR(table_cfg)) {
+		*cfg = *table_cfg;
+		return 0;
+	}
+
+	if (!parent_rate || rate < STF_INNO_FRAC_X16_MIN_RATE ||
+	    rate > STF_INNO_FRAC_MAX_RATE)
+		return -EINVAL;
+
+	x8 = rate >= STF_INNO_FRAC_X8_MIN_RATE;
+	vco = (u64)rate * (x8 ? 8 : 16);
+	fbdiv = div64_u64_rem(vco, parent_rate, &rem);
+
+	*cfg = (struct inno_hdmi_phy_pre_pll_config) {
+		.pixclock = rate,
+		.tmdsclock = rate,
+		.prediv = 1,
+		.fbdiv = fbdiv,
+		.tmds_div_a = x8 ? 0 : 1,
+		.tmds_div_b = 1,
+		.tmds_div_c = 1,
+		.pclk_div_a = 1,
+		.pclk_div_b = x8 ? 0 : 2,
+		.pclk_div_c = 2,
+		.pclk_div_d = 2,
+		.fracdiv = min_t(u64, DIV_ROUND_CLOSEST_ULL(rem << 24, parent_rate),
+				 GENMASK(23, 0)),
+	};
+
+	return 0;
+}
+
 static int starfive_hdmi_phy_pre_pll_power_up(struct starfive_hdmi_phy *inno)
 {
 	int ret;
@@ -303,29 +356,40 @@ static int starfive_hdmi_phy_clk_determine_rate(struct clk_hw *hw,
 						struct clk_rate_request *req)
 {
 	struct starfive_hdmi_phy *inno = to_starfive_hdmi_phy(hw);
+	struct inno_hdmi_phy_pre_pll_config cfg;
+	unsigned long rate = rounddown(req->rate, 1000);
+	int ret;
 
-	return inno_hdmi_phy_pre_pll_determine_rate(&inno->pre_pll, req);
+	ret = starfive_hdmi_phy_pre_pll_cfg(inno, rate, req->best_parent_rate,
+					    &cfg);
+	if (ret)
+		return ret;
+
+	req->rate = rate;
+
+	return 0;
 }
 
 static int starfive_hdmi_phy_clk_set_rate(struct clk_hw *hw, unsigned long rate,
 					  unsigned long parent_rate)
 {
 	struct starfive_hdmi_phy *inno = to_starfive_hdmi_phy(hw);
-	const struct inno_hdmi_phy_pre_pll_config *cfg;
+	struct inno_hdmi_phy_pre_pll_config cfg;
+	int ret;
 
 	/*
 	 * The JH7110 only drives 8bpc, so the TMDS clock always matches the
 	 * pixel clock.
 	 */
-	cfg = inno_hdmi_phy_pre_pll_lookup(&inno->pre_pll, rate, rate);
-	if (IS_ERR(cfg))
-		return PTR_ERR(cfg);
+	ret = starfive_hdmi_phy_pre_pll_cfg(inno, rate, parent_rate, &cfg);
+	if (ret)
+		return ret;
 
-	dev_dbg(inno->dev, "%s rate %lu tmdsclk %lu\n",
-		__func__, rate, cfg->tmdsclock);
+	dev_dbg(inno->dev, "%s rate %lu tmdsclk %lu fracdiv %#x\n",
+		__func__, rate, cfg.tmdsclock, cfg.fracdiv);
 
 	inno_hdmi_phy_pre_pll_power_down(&inno->pre_pll, true);
-	inno_hdmi_phy_pre_pll_configure(&inno->pre_pll, cfg);
+	inno_hdmi_phy_pre_pll_configure(&inno->pre_pll, &cfg);
 	/*
 	 * Without this bit the pre-PLL output wanders in fractional mode, and
 	 * the sink drops the link every few seconds. It is always set by
@@ -367,7 +431,7 @@ static int starfive_hdmi_phy_power_on(struct phy *phy)
 {
 	struct starfive_hdmi_phy *inno = phy_get_drvdata(phy);
 	const struct post_pll_config *cfg = NULL;
-	const struct inno_hdmi_phy_pre_pll_config *pre_cfg;
+	struct inno_hdmi_phy_pre_pll_config pre_cfg;
 	unsigned long tmdsclock;
 	u8 reg_1ad_value;
 	u8 reg_1aa_value;
@@ -377,13 +441,14 @@ static int starfive_hdmi_phy_power_on(struct phy *phy)
 	int ret;
 
 	tmdsclock = clk_hw_get_rate(&inno->hw);
-	pre_cfg = inno_hdmi_phy_pre_pll_lookup(&inno->pre_pll, tmdsclock,
-					       tmdsclock);
-	if (IS_ERR(pre_cfg)) {
+	ret = starfive_hdmi_phy_pre_pll_cfg(inno, tmdsclock,
+					    clk_get_rate(inno->refoclk),
+					    &pre_cfg);
+	if (ret) {
 		dev_err(inno->dev, "no pre-PLL config for current pixel clock\n");
-		return PTR_ERR(pre_cfg);
+		return ret;
 	}
-	tmdsclock = pre_cfg->tmdsclock;
+	tmdsclock = pre_cfg.tmdsclock;
 
 	/* Find Post-PLL config */
 	for (i = 0; i < ARRAY_SIZE(post_pll_cfg_table); i++) {
-- 
2.47.3

