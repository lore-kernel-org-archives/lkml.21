Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617042;
	b=KIGmT+RmLd8IX+5LkKQ7TosB1DJktC0/sjbmRpyG6EYtwZVclRmtmstFxqyLK+0QXIT5
	 7gO9jkpgkaTh1EcqoM37ln3x/IQgJYe85raa90RuS9/85vIPz9XFf1mWI8mpgAYsiEm3n
	 6mOIFBfwJNQI2AbWAGyfrAEUtWab6iBpPYhSOInjCzdhcYzAhV9tHsQAWefLyMAsaW19L
	 VVqCAks7ZC/ZUA0ofysgODHLmCgIk0QXF6+NP/HoNQ4vMjgwtnQoMSbIDBm9QYhxHsHkC
	 RqajeodscA+kBsYTuMntmr/xXuMBteKHX6P5TPTqueflDpcz9amd4kUZO3SfjqQ00lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=29cqcK/N2UKxlM4U0ZifDabA3khiPrPNs01rQX+BBqw=;
	b=AZZyCvFvtmUC/Aj1vIZwES2nTUNVteWSclocGqZIASt2yrgB4j8NdpG+vvYyMNvgehRF
	 zDV5cIrhIV7HJQmON3u64mXVHtwEOoUzPyG5P7aKP6tr9Tqw9i3PNQqQMB1w1ehOdWEsP
	 8JUFdT4cs0Dwsw6gksX2r6xp+VnTs2oNiLaPr7ws+YwTDVh81LrxD44OvR0nbxto08oYM
	 nK9ZSeGf+Q/Fv59/tzCGTISy5PxDgITgQ95usEUGijFCWqhcHSlDCC8nYSls7zBjuVW5P
	 g/FTtiJPb0Y6oqKe0S3W3pe3Pni6W53U3Gtnauong9OuWqDy3BAhv044e7sk7DEblhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NcDmVozY;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAC6606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DAC6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NcDmVozY
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d6036854so5943048c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797617041; x=1798221841; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=29cqcK/N2UKxlM4U0ZifDabA3khiPrPNs01rQX+BBqw=;
        b=NcDmVozYFTbW5rc0e5s0YKWE/O7wgtf/DUaqsKUEx7dyQf4pyP6rlsNKPE+iS0kIcW
         DgytLupAsw2NDpUw9xkH4xLbKdUBbGnnPIS8j9VrZ4Yd7V2wbXJ/LbjVaH5Kbd6/M3Cw
         CWrjhY52QOYAOFF70JyI/pxpp0IuPQ5kkMkCkv+0zbwtnQ5prN8gcjtK7eIukZFRf17K
         Burt0OZQwy3QerM+64VCUOkx5fDPagLxNKAhLVhbHoNOZfmyRgPW07dXRohbcEPYS5kW
         cGexv3ryrpHQXYXBukm/bL5KvwtUkuMJb8msSTgda04P5mfajNNJcKrE534UGIc61m4R
         Drrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617041; x=1798221841;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29cqcK/N2UKxlM4U0ZifDabA3khiPrPNs01rQX+BBqw=;
        b=CwiiSnR1b1w1geLY/EathB8JtK+QN2R5pHPg9RKjtbgKKCNNTgkDnzjg5pOBgmFC+A
         AIF/m9jVxCK7EJM+7kWK2x0mYlAx3vZ6vHM6E70EjoMVEMVxCfSgHKxMmdMXnc1asgRf
         QGZlYHu551Eb8KTEaEpmrUysCyCPdUBgsErA8KThpvb77erGocghJtqtnhIQ2Gr+cmpi
         kZQQUQR/DQpWtCFghLBhAOmSBSsPXvAR6vYyTtB7CBpOprjlbt/ULBMiEUnEj7wHPXXd
         8iLgR9VdaHoJDNU2HmpvhgHPH/SnxejETxBjB8CZsw9hlZmBpskdihNpXvoF1EpIj5fF
         F4yQ==
X-Forwarded-Encrypted: i=1; AL+hErGNOd5iHdqFuMeCc6Yd3giKyQmM9tPVJUZfib4L6N668mufCzu9adQOgWxBxsFjisWHejWcqlqJRGJh738=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbRoHN8DdE6xWtmoOeEZu6mclw7SIBL5hxRNjjfDIr5YXCtT3b
	m/FM+rovdYdsYVSBlN7RzvZiIJ0ntiPrzwUqbL4FYzmvFzziRyuK8buAl2AWOdR7X6vgmEFDy8E
	0XUbavIY+jFEYSA==
X-Received: from dlbts5-n1.prod.google.com ([2002:a05:7022:b045:10b0:1ba:54f5:33f7])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:1719:b0:1b7:7637:2513 with SMTP id a92af1059eb24-1bc0aeb1f2fmr5422463c88.13.1797617040877;
 Fri, 18 Dec 2026 10:04:00 -0800 (PST)
Date: Fri, 18 Dec 2026 18:04:00 GMT
In-Reply-To: <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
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
Message-ID: <1797617040.series_2_clk_ast2700.v3.elbadrym@google.com>
Subject: [PATCH v3] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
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

Register an internal read-only "bclk" divider using a dedicated
ast2700_bclk_div_table ((div + 1) * 4) via
devm_clk_hw_register_divider_table_parent_hw() parented to
hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK, and reparent
SCU1_CLK_GATE_MAC{0,1,2}CLK to SCU1_CLK_MACHCLK. Keeping "bclk" local
avoids exposing a new clock ID in the DT binding and preserves the
__counted_by(num) invariant on struct clk_hw_onecell_data. Since
ast2700_clk_hw_register_gate() is already devm-managed on clk-next,
LIFO devres teardown unregisters bclk-gate before bclk, mpll, and
clk_ctrl.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Changes in v3:
- Confirmed both SCU0 0x280[22:20] (P-Bus BCLK divider) and
  SCU1_CLK_STOP[10:8] (MHCLK gate for MAC0/1/2) with Ryan Chen on the v2
  thread.
- Rebased onto clk-next (where ast2700_clk_hw_register_gate() is already
  devm-managed and devm_clk_hw_register_divider_table_parent_hw() is
  available), eliminating the v2 devm teardown ordering UAF reported by
  Sashiko AI.
- Replaced ast2700_clk_div_table2 (divisors 2..16) with dedicated
  ast2700_bclk_div_table ((div + 1) * 4, divisors 4..32) and marked the
  internal "bclk" divider CLK_DIVIDER_READ_ONLY.
- Rewrote commit message to remove unsupported consumer impact claims and
  dropped Fixes: tag since this targets clk-next as a clock-tree topology
  cleanup.
- v2: https://lore.kernel.org/r/1797374303.series_2_clk_ast2700.v2.elbadrym@google.com
- v1: https://lore.kernel.org/r/1797372954.series_2_clk_ast2700.00.elbadrym@google.com

Testing: compile-tested only against clk-next (ARM64, W=1 with -Werror,
both CONFIG_PM=y + CONFIG_UBSAN_BOUNDS=y and CONFIG_PM=n). Runtime
/sys/kernel/debug/clk/clk_summary on AST2700 hardware has not been
exercised yet.

Disclosure: An AI coding assistant (Gemini) assisted with drafting and
compile verification against clk-next; code and register definitions
were reviewed by the author.

 drivers/clk/aspeed/clk-ast2700.c | 45 +++++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 963cc271e..5ce817c5a 100644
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
+	/* Parent overridden with internal "bclk" divider in ast2700_soc_clk_probe() */
 	GATE_CLK(SCU0_CLK_GATE_BCLK, CLK_GATE_ASPEED, "bclk-gate", -1,
 		 SCU0_CLK_STOP, 4, CLK_IS_CRITICAL),
 	GATE_CLK(SCU0_CLK_GATE_VGA0CLK,  CLK_GATE_ASPEED, "vga0clk-gate", -1,
@@ -540,11 +553,11 @@ static const struct ast2700_clk_info ast2700_scu1_clk_info[] __initconst = {
 		 SCU1_CLK_STOP, 6, CLK_IS_CRITICAL),
 	GATE_CLK(SCU1_CLK_GATE_LPCHCLK, CLK_GATE_ASPEED, "lpchclk-gate", -1,
 		 SCU1_CLK_STOP, 7, CLK_IS_CRITICAL),
-	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 8, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 9, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 10, 0),
 	GATE_CLK(SCU1_CLK_GATE_UART0CLK, CLK_GATE_ASPEED, "uart0clk-gate", SCU1_CLK_UART0,
 		 SCU1_CLK_STOP, 11, CLK_IS_CRITICAL),
@@ -873,6 +886,20 @@ static inline const struct clk_hw *get_parent_hw_or_null(struct clk_hw **hws, in
 		return hws[idx];
 }
 
+static struct clk_hw *
+ast2700_soc0_register_bclk_div(struct device *dev,
+			       struct ast2700_clk_ctrl *clk_ctrl,
+			       const struct clk_hw *mpll_hw)
+{
+	return devm_clk_hw_register_divider_table_parent_hw(dev, "bclk",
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
2.98.0.rc1.278.g4ba0cf19fe-goog

base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
