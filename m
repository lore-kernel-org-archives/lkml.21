Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933837;
	b=eXJG9Zb5joh+szP9Q2W3Zf6pMQZfdYWCy1OE/kTYAorZBMQszbhQvgUSDf+cs8qL8kuy
	 0Qb12RaWtAWA4LiDHM/G402zdBiND+VJuIVtwioyIOXhItTaP+Z+hB41Gpp/HrrGhbHsf
	 hUFiWcnxgmkzAL+jJrunwc6BeNy5431xzRubhrzTJbQiuq0f7yRR0EV71Sxv772Z5zXuW
	 ezs4gp0ReCFdjoAZ6+7VkH/Cjs8LgF7WexlN6UFCGuQb2A4rDVjFl/LYU7Rd80mlJzB3z
	 fbI6u++pWVKOp1WX2vZkaugBEsGtIqi4UrqZEIec5zURcnTJ7ISU52ErciObDkbXBqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WxZXEPGyN82nC1GlVuhu6rkiD1livLx84LRW96yFXXI=;
	b=EDEorSMuJsIbEue9LJj/c0Prs1bp+lER7hhdXQDQmwUBzayq5HVSGMK7bzs+EgxCNVOP
	 KmMQdHt33tnsGlEsx1cYDUeXtVdWb2MjtbVP9wsAdOi7gBFVm88Qi0gSKHFybM5T9DPaH
	 zZHh4e2xjnVs0m10CILMDx12ntF4+OcYEYYQFiuYMvuVH7lb5HiCFflPJF7X8ku06pU7t
	 DorALSoKZpFdxTZ3MFEercQHKy6Z9yV59/soQgUQ+jFEhY4/hKmSg3+ybeULIk6etlfoY
	 m6dk5sZfJSsfxXJERRd16jl0sLe/H9mYMO7falF4zyEFMLlCxQCwV5KHORTU44CwHMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsyCtNLI;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AF5606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83AF5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsyCtNLI
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso512039c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933837; x=1797538637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxZXEPGyN82nC1GlVuhu6rkiD1livLx84LRW96yFXXI=;
        b=GsyCtNLInKVEvvhJ3HmzP563tEnKHzOt34RJrwMXtp/YJggoRqfp+GhzmrnfH2k/hi
         2EnzyI6lKyOB8S0G5bNzyTwXZy++r5ysH3ZW9muDBxwni1BszOygrKZOQePUgrmnSpXB
         VUquUGdXGWDC4cu+HbihuBrUiwW112vkSR+eNsJ4ebJylxWjhvrqCr6DbDJNFExGVzDU
         8LKoWM7ZI1L79Vx1ejCWdDFETDkLTXxSXk5kr6Khz4K6cZqk8ErM3STOjnQUmy2i16Hr
         j0PDPugCdJaYSdSIjySmFTSJl86oqKq3McO0Fz8/+Eu5+Bn5HFdsB6+r1ZW8mK0XXNCk
         lqrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933837; x=1797538637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxZXEPGyN82nC1GlVuhu6rkiD1livLx84LRW96yFXXI=;
        b=epA0PaHN1os0TzYLYZ9BmFTAl5h8j5PwMR6vUOm4z/pZzvDLCNz49hT7Aa5sen6zNx
         6Vhwlaxq9fk64+IpDvxhzO7R+dSjtiZg8gEdgEVowWOrE9KV8nwbySW+EAN7Zxj15801
         dqKn+koTF9gjf884xSl0EnZFRtFUuHb0C6BsQadJ9sRCK2/JEF/YqYHu4qusVE9s2qWX
         qorVN0iF+SajWMcJ/Lei4wv+sPE+/dxxOtzH8haN7/S6QHb2uDn7/pZqxbk7tqQ3nFf6
         NL86a/RnXa6/o+YstNjgMH/b2g82DwbC2WqOldtvCYKuVul5d3VEcbo0u3K9Vr73VR4z
         NNwg==
X-Gm-Message-State: APuU4Z90LagIvAaUAKH/K/AEnMoM8rzKq4/yCYxUnD7SaeLhPjfWLPfT
	wnN7c4XGh624OhED347yimLNzW71bc2h48uwQSbl3Na2C9X6XweBVnzh
X-Gm-Gg: AZFdTZfJTyOoO5sgxGKtGhv4LRN2y2rXQsGXWdlZXGcFWVdy6ZPt9OBvOM51y0UVuIv
	k+XoGwHfdqV3SikUB41rMixImsQqk/yJoMEwWXc54oF3fhAhNEpYO2Swxf0WaXo6dvbTo0yoOvL
	rs2M8Oy1Iazb31gjQAkjPQkrXNwWtlT4UmWJKywSAD4/wie2SrvZEdxMfE7Fn8Qu2kn+7js1r84
	1UE75LQlcIAdJQJGg937gmbW7lwj78uNAJNxCR7mLIOQV67dF0jemxlrsa55DeAtsbkcqOk8lYM
	9fHqsGQat51Svo4B3ZF0JJbmlSJnE0VPLibhLVKONqq6L95t8NZylP+e/W6QFrSy8JEUPnLhuw2
	h3zRntcOysYVTcIE6q/rit5b1H9rOlwI3yRu6CViECgHD4lfQTLXV9MK/9Gl3DsmAN2YqF9z0tu
	o7wefDNAoWWrr4+LZbjiWg/b8RMMKUPZdnXu+MYf+kfUsddZG84PWrpnzOH9XvqK+R3qta0YG1T
	l21dk4t3i8fTBCrCzbn4aiimEhos0TozHtEM8q8McfSOm2nShnfo1HnvXQM5fIF2W5GASr2UKTf
	1wiVmnbCYSITCRDkEj9JWgS4kqJR7niR3/q0TMKPnBghONprieiNkB95yEIiZr3F9bDI9vqH22f
	AquOEaTcw4ZiqMkZiVXql9jXw8FB2uSF4w2Zhtk9IbhniFDlWHWLf85e+KTceeg/HpcBlcPDC30
	mzuQ==
X-Received: by 2002:a05:701a:cc8b:20b0:15a:2b63:a0cb with SMTP id a92af1059eb24-1b614d7c928mr629980c88.13.1796933836530;
        Thu, 10 Dec 2026 12:17:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:13 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v7 2/7] MIPS: ath79: move the bootstrap reference clock to setup
Date: Thu, 10 Dec 2026 12:16:43 -0800
Message-ID: <20261210201648.76083-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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

The qca,ath79-pll binding requires the reference clock as an input, and a
rate in the device tree already took precedence over the 25/40 MHz that
the clock code read from the bootstrap pins. Many AR933x boards leave the
rate out, though, and rely on the pins.

Read the pins in plat_time_init() instead. When the device tree gives
no rate, so that the fixed-clock driver can't register the clock, register
it from the pins as the provider of the reference clock node. The clock
code then takes it from the device tree, like every other consumer of the
node, such as the AR933x UART, and no longer needs ath79_reset_base.

When the device tree does give a rate, warn if it disagrees with the
pins: a wrong rate leaves the CPU, DDR and AHB rates off, the UART baud
rate included.

A PLL node without a clocks property is no longer handled, and the
error is reported. The binding has required the property since it was
added in 2015, and every in-tree and OpenWrt device tree has it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c |  66 +++++--------------------
 arch/mips/ath79/setup.c | 106 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 118 insertions(+), 54 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index dfea050bfa6a..d72e4e4dff97 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -25,9 +25,6 @@
 #include <asm/mach-ath79/ar71xx_regs.h>
 #include "common.h"
 
-#define AR71XX_BASE_FREQ	40000000
-#define AR724X_BASE_FREQ	40000000
-
 static struct clk *clks[ATH79_CLK_END];
 static struct clk_onecell_data clk_data = {
 	.clks = clks,
@@ -78,16 +75,12 @@ static struct clk * __init ath79_set_ff_clk(int type, const char *parent,
 	return clk;
 }
 
-static unsigned long __init ath79_setup_ref_clk(unsigned long rate)
+static unsigned long __init ath79_get_ref_rate(void)
 {
-	struct clk *clk = clks[ATH79_CLK_REF];
-
-	if (clk)
-		rate = clk_get_rate(clk);
-	else
-		clk = ath79_set_clk(ATH79_CLK_REF, rate);
+	if (!clks[ATH79_CLK_REF])
+		panic("ath79: no reference clock");
 
-	return rate;
+	return clk_get_rate(clks[ATH79_CLK_REF]);
 }
 
 static void __init ar71xx_clocks_init(void __iomem *pll_base)
@@ -100,7 +93,7 @@ static void __init ar71xx_clocks_init(void __iomem *pll_base)
 	u32 freq;
 	u32 div;
 
-	ref_rate = ath79_setup_ref_clk(AR71XX_BASE_FREQ);
+	ref_rate = ath79_get_ref_rate();
 
 	pll = __raw_readl(pll_base + AR71XX_PLL_REG_CPU_CONFIG);
 
@@ -126,7 +119,7 @@ static void __init ar724x_clocks_init(void __iomem *pll_base)
 	u32 mult, div, ddr_div, ahb_div;
 	u32 pll;
 
-	ath79_setup_ref_clk(AR71XX_BASE_FREQ);
+	ath79_get_ref_rate();
 
 	pll = __raw_readl(pll_base + AR724X_PLL_REG_CPU_CONFIG);
 
@@ -143,7 +136,6 @@ static void __init ar724x_clocks_init(void __iomem *pll_base)
 
 static void __init ar933x_clocks_init(void __iomem *pll_base)
 {
-	unsigned long ref_rate;
 	u32 clock_ctrl;
 	u32 ref_div;
 	u32 ninit_mul;
@@ -152,15 +144,8 @@ static void __init ar933x_clocks_init(void __iomem *pll_base)
 	u32 cpu_div;
 	u32 ddr_div;
 	u32 ahb_div;
-	u32 t;
 
-	t = ath79_reset_rr(AR933X_RESET_REG_BOOTSTRAP);
-	if (t & AR933X_BOOTSTRAP_REF_CLK_40)
-		ref_rate = (40 * 1000 * 1000);
-	else
-		ref_rate = (25 * 1000 * 1000);
-
-	ath79_setup_ref_clk(ref_rate);
+	ath79_get_ref_rate();
 
 	clock_ctrl = __raw_readl(pll_base + AR933X_PLL_CLOCK_CTRL_REG);
 	if (clock_ctrl & AR933X_PLL_CLOCK_CTRL_BYPASS) {
@@ -237,18 +222,11 @@ static void __init ar934x_clocks_init(void __iomem *pll_base)
 	unsigned long ahb_rate;
 	u32 pll, out_div, ref_div, nint, nfrac, frac, clk_ctrl, postdiv;
 	u32 cpu_pll, ddr_pll;
-	u32 bootstrap;
 	void __iomem *dpll_base;
 
 	dpll_base = ioremap(AR934X_SRIF_BASE, AR934X_SRIF_SIZE);
 
-	bootstrap = ath79_reset_rr(AR934X_RESET_REG_BOOTSTRAP);
-	if (bootstrap & AR934X_BOOTSTRAP_REF_CLK_40)
-		ref_rate = 40 * 1000 * 1000;
-	else
-		ref_rate = 25 * 1000 * 1000;
-
-	ref_rate = ath79_setup_ref_clk(ref_rate);
+	ref_rate = ath79_get_ref_rate();
 
 	pll = __raw_readl(dpll_base + AR934X_SRIF_CPU_DPLL2_REG);
 	if (pll & AR934X_SRIF_DPLL2_LOCAL_PLL) {
@@ -355,15 +333,9 @@ static void __init qca953x_clocks_init(void __iomem *pll_base)
 	unsigned long ahb_rate;
 	u32 pll, out_div, ref_div, nint, frac, clk_ctrl, postdiv;
 	u32 cpu_pll, ddr_pll;
-	u32 bootstrap, dith;
-
-	bootstrap = ath79_reset_rr(QCA953X_RESET_REG_BOOTSTRAP);
-	if (bootstrap &	QCA953X_BOOTSTRAP_REF_CLK_40)
-		ref_rate = 40 * 1000 * 1000;
-	else
-		ref_rate = 25 * 1000 * 1000;
+	u32 dith;
 
-	ref_rate = ath79_setup_ref_clk(ref_rate);
+	ref_rate = ath79_get_ref_rate();
 
 	pll = __raw_readl(pll_base + QCA953X_PLL_CPU_CONFIG_REG);
 	out_div = (pll >> QCA953X_PLL_CPU_CONFIG_OUTDIV_SHIFT) &
@@ -453,15 +425,8 @@ static void __init qca955x_clocks_init(void __iomem *pll_base)
 	unsigned long ahb_rate;
 	u32 pll, out_div, ref_div, nint, frac, clk_ctrl, postdiv;
 	u32 cpu_pll, ddr_pll;
-	u32 bootstrap;
 
-	bootstrap = ath79_reset_rr(QCA955X_RESET_REG_BOOTSTRAP);
-	if (bootstrap &	QCA955X_BOOTSTRAP_REF_CLK_40)
-		ref_rate = 40 * 1000 * 1000;
-	else
-		ref_rate = 25 * 1000 * 1000;
-
-	ref_rate = ath79_setup_ref_clk(ref_rate);
+	ref_rate = ath79_get_ref_rate();
 
 	pll = __raw_readl(pll_base + QCA955X_PLL_CPU_CONFIG_REG);
 	out_div = (pll >> QCA955X_PLL_CPU_CONFIG_OUTDIV_SHIFT) &
@@ -536,15 +501,8 @@ static void __init qca956x_clocks_init(void __iomem *pll_base)
 	unsigned long ahb_rate;
 	u32 pll, out_div, ref_div, nint, hfrac, lfrac, clk_ctrl, postdiv;
 	u32 cpu_pll, ddr_pll;
-	u32 bootstrap;
-
-	bootstrap = ath79_reset_rr(QCA956X_RESET_REG_BOOTSTRAP);
-	if (bootstrap &	QCA956X_BOOTSTRAP_REF_CLK_40)
-		ref_rate = 40 * 1000 * 1000;
-	else
-		ref_rate = 25 * 1000 * 1000;
 
-	ref_rate = ath79_setup_ref_clk(ref_rate);
+	ref_rate = ath79_get_ref_rate();
 
 	pll = __raw_readl(pll_base + QCA956X_PLL_CPU_CONFIG_REG);
 	out_div = (pll >> QCA956X_PLL_CPU_CONFIG_OUTDIV_SHIFT) &
diff --git a/arch/mips/ath79/setup.c b/arch/mips/ath79/setup.c
index d9e1cc77ad04..9db8e5e284af 100644
--- a/arch/mips/ath79/setup.c
+++ b/arch/mips/ath79/setup.c
@@ -15,6 +15,8 @@
 #include <linux/memblock.h>
 #include <linux/err.h>
 #include <linux/clk.h>
+#include <linux/clk-provider.h>
+#include <linux/of.h>
 #include <linux/of_clk.h>
 #include <linux/of_fdt.h>
 #include <linux/irqchip.h>
@@ -235,6 +237,109 @@ void __init plat_mem_setup(void)
 	pm_power_off = ath79_halt;
 }
 
+static const struct of_device_id ath79_pll_ids[] __initconst = {
+	{ .compatible = "qca,ar7100-pll" },
+	{ .compatible = "qca,ar7240-pll" },
+	{ .compatible = "qca,ar9130-pll" },
+	{ .compatible = "qca,ar9330-pll" },
+	{ .compatible = "qca,ar9340-pll" },
+	{ .compatible = "qca,qca9530-pll" },
+	{ .compatible = "qca,qca9550-pll" },
+	{ .compatible = "qca,qca9560-pll" },
+	{ /* sentinel */ }
+};
+
+/* the crystal that the bootstrap pins select */
+static unsigned long __init ath79_bootstrap_ref_rate(bool *strapped)
+{
+	unsigned int reg;
+	u32 bit;
+
+	*strapped = true;
+	if (soc_is_ar933x()) {
+		reg = AR933X_RESET_REG_BOOTSTRAP;
+		bit = AR933X_BOOTSTRAP_REF_CLK_40;
+	} else if (soc_is_ar934x()) {
+		reg = AR934X_RESET_REG_BOOTSTRAP;
+		bit = AR934X_BOOTSTRAP_REF_CLK_40;
+	} else if (soc_is_qca953x()) {
+		reg = QCA953X_RESET_REG_BOOTSTRAP;
+		bit = QCA953X_BOOTSTRAP_REF_CLK_40;
+	} else if (soc_is_qca955x()) {
+		reg = QCA955X_RESET_REG_BOOTSTRAP;
+		bit = QCA955X_BOOTSTRAP_REF_CLK_40;
+	} else if (soc_is_qca956x() || soc_is_tp9343()) {
+		reg = QCA956X_RESET_REG_BOOTSTRAP;
+		bit = QCA956X_BOOTSTRAP_REF_CLK_40;
+	} else {
+		/* no bootstrap pin for the crystal on AR71xx, AR724x, AR913x */
+		*strapped = false;
+		return 40000000;
+	}
+
+	return (ath79_reset_rr(reg) & bit) ? 40000000 : 25000000;
+}
+
+/*
+ * The clock code takes the reference clock from the device tree. Many
+ * AR933x boards leave its rate out and rely on the bootstrap pins, so
+ * register it from those for them, as the provider of the DT node so that
+ * its other consumers find it too. Otherwise warn if the device tree
+ * disagrees with the pins, as a wrong rate leaves every derived clock off,
+ * the UART baud rate included.
+ */
+static void __init ath79_setup_ref_clk(void)
+{
+	struct device_node *np, *ref_np;
+	unsigned long strap_rate;
+	struct clk_hw *hw;
+	bool strapped;
+	u32 dt_rate;
+	int ret;
+
+	strap_rate = ath79_bootstrap_ref_rate(&strapped);
+
+	for_each_matching_node(np, ath79_pll_ids)
+		if (of_device_is_available(np))
+			break;
+	if (!np)
+		return;
+
+	ref_np = of_parse_phandle(np, "clocks", 0);
+	of_node_put(np);
+	if (!ref_np) {
+		pr_err("ath79: the PLL node has no reference clock\n");
+		return;
+	}
+
+	if (!of_property_read_u32(ref_np, "clock-frequency", &dt_rate)) {
+		if (strapped && dt_rate != strap_rate)
+			pr_warn("ath79: reference clock is %u Hz in the device tree, but the bootstrap pins select %lu Hz\n",
+				dt_rate, strap_rate);
+		goto out_put;
+	}
+
+	/* stand in only for a fixed-clock that has no rate */
+	if (!of_device_is_compatible(ref_np, "fixed-clock") ||
+	    !of_device_is_available(ref_np))
+		goto out_put;
+
+	hw = clk_hw_register_fixed_rate(NULL, "ref", NULL, 0, strap_rate);
+	if (IS_ERR(hw)) {
+		pr_err("ath79: failed to register the reference clock\n");
+		goto out_put;
+	}
+
+	ret = of_clk_add_hw_provider(ref_np, of_clk_hw_simple_get, hw);
+	if (ret) {
+		pr_err("ath79: failed to add the reference clock provider\n");
+		clk_hw_unregister_fixed_rate(hw);
+	}
+
+out_put:
+	of_node_put(ref_np);
+}
+
 void __init plat_time_init(void)
 {
 	struct device_node *np;
@@ -254,6 +359,7 @@ void __init plat_time_init(void)
 		ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
 	}
 
+	ath79_setup_ref_clk();
 	of_clk_init(NULL);
 
 	np = of_get_cpu_node(0, NULL);
-- 
2.56.1

