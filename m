Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047308;
	b=M0Js+2kpmwzeyG8U/pO/PXVXeTPrK0WJkgOC2pmFDWGvjsgWW303wkGOmD4SaJWpVwIq
	 ScV7i/wjhHy6Ib6CGd8PIqzAcUxXvDZq5epGbXGzi7FG+QYoA0K7pMjxcC4cvj50zDdmF
	 tKEunpa+KqQIOi1C+6N2myAGUWBIMWR0q8rYDPZU6KczkPv1XsEHDj44Yak+nMyLgvzY3
	 sa+g5xIvBBAQV72FHHezAjHGkmb3VXDvBr8saAY4U8vpCaDjMOeneLm5ySMoXBJe8JUG/
	 EOY7ipp/7xytz2pdJ8i4feXAAtFJEmzrnjAyqZ64JyG+7pqcOk+s51WxwWpu8MRSgVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GisSgArgLBXu58ZXlj0LUi9CLaPPSg0huw36p6gNGlM=;
	b=ap/MuiBeAvhfCNgBwnNAp7Pz4OsuzDVyuyU/IKyov7IeHgkGnyd+bgiTEIiaKFDby26Y
	 9AuCeT6/rQ5hx3LzQb8EOuhaQPHgWA9qPfOzMbh8FKnwGjmCuHInrs6WKl6qgftNAT5VJ
	 ToOTd+FP/WEMkcmD8raMCeA4fcTGTB/O0UVEoinYtg9A0gu4oYjoeTFGv18UdtnPO79Fx
	 yR4ZNl9hh29C1GykUn+WnBaBjyvrqL4XklUupu48NQU8imC0i4LbQWFf4nHLArwAJIEMt
	 YZcFwOjzl6SPQHOJlW1LtNHkolrpvQuX84evsBhyKM6vwgjbEg+a2blrTrEodCWTD2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUuPX6cd;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC37A606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC37A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUuPX6cd
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38d15a426ccso531559eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798047307; x=1798652107; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GisSgArgLBXu58ZXlj0LUi9CLaPPSg0huw36p6gNGlM=;
        b=jUuPX6cdv2yl6IDMceWeTCUkaBILexXjDJRzBdeXIC021dWaqYUUqtSH8TuJyFz6ff
         bA1Imf/d/0aqEECL5JyHGTdF4cQRFRmxbUthEQOb/KjiljvpwSQmcG2dAd1rW8GX8VKg
         PdVnJRWtg9OJYYsy+ZEwFOK7F85gyxro+sLCmt3MemE+WgMo3gDR05CGLylAPWPPXW02
         ue5i3yi9aYyvJ7kDGLP7FjrCHdtTC4qVDv771zl7EpMEGRkk/jyibbFP699UV3b5sA87
         q7wwioyaAl46XjrwWpwMpYNO5uHSkHxEvHtWcz7duBIJpuours1uEz9Qa2ia9F2V1S8X
         a2Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047307; x=1798652107;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GisSgArgLBXu58ZXlj0LUi9CLaPPSg0huw36p6gNGlM=;
        b=AfWjFz8WK1+Ndp05375RF4Yt+UvoqqYaVr8s/6zHC74OWYTbWwDOrR7ODkHdQGCLj/
         ETXjiaV585FqnAostYW2VrEwYAggJ40Qdzs1nmkQxvSoLnNW7AxoKaQ2SQgXx4BteZbm
         SmJThGE/VTBXyx0uOer6rmxoysvj40R1dJU/qM6NEQ9Ba+ktlGQhbm+0jGJIgDQvR5r3
         9vCt5KgR3DA+EMvvD+YaFMJfSQ1eWEEyIRL8jdPa/TfArpXDababnZc8rrmvv0TKlGlh
         SWmNsaBIoXm+/b2H5s0ShATlCpCEsOw8nOAo2IhUJOM95yu6i2z+J9ldw3htgwkaEIt3
         sR9w==
X-Forwarded-Encrypted: i=1; AL+hErFBXvZ1LdZXDkcaZR8cKCRB62UclvuCA4UdUU6mbcbWbmEEkcz8KhZolPmfo9g+4yaGpmUje4XXU19gV2s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0UyHRUrEILECZpOHqRAUklHyVuomWXHvGt55cji+hH+5QH/fe
	DbjEexfLKgnyexT35XwmNN8PZT867Dhb697mf9kEPazx+HIkHYMUj9yu3xgB6h6ODYmm/jHaz7L
	sY1yr33rRM7jOvg==
X-Received: from dybsy14.prod.google.com ([2002:a05:7301:700e:b0:38a:6edf:5fc7])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr4123704eec.26.1798047306567;
 Wed, 23 Dec 2026 09:35:06 -0800 (PST)
Date: Wed, 23 Dec 2026 17:35:05 GMT
In-Reply-To: <1798046763.series_2_clk_ast2700.v4.elbadrym@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
 <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com> <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
 <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
 <1797617040.series_2_clk_ast2700.v3.elbadrym@google.com> <PUZPR06MB7874918CEECE8D6FFC9333586FF258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
 <1798046763.series_2_clk_ast2700.v4.elbadrym@google.com>
Message-ID: <1798047305.series_2_clk_ast2700.v5.elbadrym@google.com>
Subject: [PATCH v5] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Cooper Huang <cooper_huang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Yongbing Chen <yongbingchen@google.com>, linux-clk@vger.kernel.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In drivers/clk/aspeed/clk-ast2700.c, SCU0_CLK_GATE_BCLK ("bclk-gate")
and SCU1_CLK_GATE_MAC{0,1,2}CLK ("mac{0,1,2}clk-gate") are registered
with parent_id = -1, leaving them as parentless root gates that report
0 Hz in the Common Clock Framework.

On AST2700:
- SCU0_CLK_SEL1[22:20] (SCU0 0x280) selects the P-Bus BCLK divider from
  MPLL as MPLL / ((div + 1) * 4) (divisors 4..32, default 0 = MPLL/4),
  gated by SCU0_CLK_STOP[4] (SCU0 0x240).
- SCU1_CLK_STOP[10:8] (SCU1 0x240) gate the MAC controller bus clock
  (SCU1_CLK_MACHCLK, selected by SCU1_CLK_SEL1[31:29]) for all three
  MAC controllers (MAC0/MAC1/MAC2).

Register an internal read-only "soc0-bclk" divider using a dedicated
ast2700_bclk_div_table ((div + 1) * 4) via
devm_clk_hw_register_divider_table_parent_hw() parented to
hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK, and reparent
SCU1_CLK_GATE_MAC{0,1,2}CLK to SCU1_CLK_MACHCLK. The "soc0-bclk"
divider is kept internal because no consumer needs it directly. Since
ast2700_clk_hw_register_gate() is already devm-managed on clk-next,
LIFO devres teardown unregisters bclk-gate before soc0-bclk,
soc0-mpll, and clk_ctrl.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Changes in v5:
- Added Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
  trailer (per Sashiko AI).
- v4: https://lore.kernel.org/r/1798046763.series_2_clk_ast2700.v4.elbadrym@google.com

Changes in v4:
- Renamed internal divider clock from "bclk" to "soc0-bclk" to match the
  other SCU0 clocks (per Ryan Chen).
- Dropped the DT binding ABI / __counted_by rationale from the commit
  message; kept "soc0-bclk" internal simply because no consumer needs it
  directly (per Ryan Chen).
- Wrapped the comment and MAC gate table lines to <=80 columns. (Note: the v3 email reached
  vger.kernel.org / Patchwork unwrapped, so the wrapping seen on reply
  appears to have happened on the receiving mail client side; Patchwork
  v3: https://patchwork.kernel.org/project/linux-clk/patch/1797617040.series_2_clk_ast2700.v3.elbadrym@google.com/)
- v3: https://lore.kernel.org/r/1797617040.series_2_clk_ast2700.v3.elbadrym@google.com
- v2: https://lore.kernel.org/r/1797374303.series_2_clk_ast2700.v2.elbadrym@google.com
- v1: https://lore.kernel.org/r/1797372954.series_2_clk_ast2700.00.elbadrym@google.com

Testing: compile-tested only against clk-next (ARM64, W=1 with -Werror,
both CONFIG_PM=y + CONFIG_UBSAN_BOUNDS=y and CONFIG_PM=n). Runtime
/sys/kernel/debug/clk/clk_summary on AST2700 hardware has not been
exercised yet.

Disclosure: An AI coding assistant (Gemini) assisted with drafting and
compile verification against clk-next; code and register definitions
were reviewed by the author.

 drivers/clk/aspeed/clk-ast2700.c | 51 +++++++++++++++++++++++++++-----
 1 file changed, 44 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 963cc271e..d73a62e87 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -183,6 +183,18 @@ static const struct clk_div_table ast2700_clk_div_table2[] = {
 	{ 0 }
 };
 
+static const struct clk_div_table ast2700_bclk_div_table[] = {
+	{ 0x0, 4 },
+	{ 0x1, 8 },
+	{ 0x2, 12 },
+	{ 0x3, 16 },
+	{ 0x4, 20 },
+	{ 0x5, 24 },
+	{ 0x6, 28 },
+	{ 0x7, 32 },
+	{ 0 }
+};
+
 static const struct clk_div_table ast2700_hclk_div_table[] = {
 	{ 0x0, 6 },
 	{ 0x1, 5 },
@@ -413,6 +425,7 @@ static const struct ast2700_clk_info ast2700_scu0_clk_info[] __initconst = {
 	GATE_CLK(SCU0_CLK_GATE_ECLK, CLK_GATE_ASPEED, "eclk-gate", -1, SCU0_CLK_STOP, 1, 0),
 	GATE_CLK(SCU0_CLK_GATE_2DCLK, CLK_GATE_ASPEED, "gclk-gate", -1, SCU0_CLK_STOP, 2, 0),
 	GATE_CLK(SCU0_CLK_GATE_VCLK, CLK_GATE_ASPEED, "vclk-gate", -1, SCU0_CLK_STOP, 3, 0),
+	/* Parent overridden with internal "soc0-bclk" divider during probe */
 	GATE_CLK(SCU0_CLK_GATE_BCLK, CLK_GATE_ASPEED, "bclk-gate", -1,
 		 SCU0_CLK_STOP, 4, CLK_IS_CRITICAL),
 	GATE_CLK(SCU0_CLK_GATE_VGA0CLK,  CLK_GATE_ASPEED, "vga0clk-gate", -1,
@@ -540,12 +553,12 @@ static const struct ast2700_clk_info ast2700_scu1_clk_info[] __initconst = {
 		 SCU1_CLK_STOP, 6, CLK_IS_CRITICAL),
 	GATE_CLK(SCU1_CLK_GATE_LPCHCLK, CLK_GATE_ASPEED, "lpchclk-gate", -1,
 		 SCU1_CLK_STOP, 7, CLK_IS_CRITICAL),
-	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate", -1,
-		 SCU1_CLK_STOP, 8, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate", -1,
-		 SCU1_CLK_STOP, 9, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate", -1,
-		 SCU1_CLK_STOP, 10, 0),
+	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate",
+		 SCU1_CLK_MACHCLK, SCU1_CLK_STOP, 8, 0),
+	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate",
+		 SCU1_CLK_MACHCLK, SCU1_CLK_STOP, 9, 0),
+	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate",
+		 SCU1_CLK_MACHCLK, SCU1_CLK_STOP, 10, 0),
 	GATE_CLK(SCU1_CLK_GATE_UART0CLK, CLK_GATE_ASPEED, "uart0clk-gate", SCU1_CLK_UART0,
 		 SCU1_CLK_STOP, 11, CLK_IS_CRITICAL),
 	GATE_CLK(SCU1_CLK_GATE_UART1CLK, CLK_GATE_ASPEED, "uart1clk-gate", SCU1_CLK_UART1,
@@ -873,6 +886,20 @@ static inline const struct clk_hw *get_parent_hw_or_null(struct clk_hw **hws, in
 		return hws[idx];
 }
 
+static struct clk_hw *
+ast2700_soc0_register_bclk_div(struct device *dev,
+			       struct ast2700_clk_ctrl *clk_ctrl,
+			       const struct clk_hw *mpll_hw)
+{
+	return devm_clk_hw_register_divider_table_parent_hw(dev, "soc0-bclk",
+							    mpll_hw, 0,
+							    clk_ctrl->base + SCU0_CLK_SEL1,
+							    20, 3,
+							    CLK_DIVIDER_READ_ONLY,
+							    ast2700_bclk_div_table,
+							    &clk_ctrl->lock);
+}
+
 static int ast2700_soc_clk_probe(struct platform_device *pdev)
 {
 	const struct ast2700_clk_data *clk_data;
@@ -1000,7 +1027,17 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
 		} else if (clk->type == CLK_GATE_ASPEED) {
 			const struct ast2700_clk_gate_data *gate = &clk->data.gate;
 
-			phw = get_parent_hw_or_null(hws, gate->parent_id);
+			if (!clk_data->scu && id == SCU0_CLK_GATE_BCLK) {
+				struct clk_hw *bclk_hw;
+
+				bclk_hw = ast2700_soc0_register_bclk_div(dev, clk_ctrl,
+									 hws[SCU0_CLK_MPLL]);
+				if (IS_ERR(bclk_hw))
+					return PTR_ERR(bclk_hw);
+				phw = bclk_hw;
+			} else {
+				phw = get_parent_hw_or_null(hws, gate->parent_id);
+			}
 			reg = clk_ctrl->base + gate->reg;
 			hws[id] = ast2700_clk_hw_register_gate(dev, clk->name, phw, reg, gate->bit,
 							       gate->flags, &clk_ctrl->lock);
-- 
2.98.0.rc2.307.g244b56dba8-goog

base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
