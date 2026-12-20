Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790009;
	b=cqtW6AbL7nYbiqDIQXNjc9KrJujNwT4rbr14+yDtVliKajBkwCvVxmQGh5eD4Z+YFISW
	 yn+oNZY2Eo8VfAZ2cfjRg3npguFQkMSt0dxKaWpit6xPWgIuDbFM4e2+odcKV5aDtKJyj
	 /TqY3OsoXAU9q/xUfIK/TVmlwOb9pRYkMjmIa9xTK2M8o5vl9tdJyFQVvY0h9A54catpY
	 40v19ldJ71Rfzdv/3/cr0UPjwbG3iIraCfBPTy8p9hDhxKR53HfPKywsjJ0gIF9GHHHJx
	 DdCdgjEMEP1M+IG3a3oPE6xeuT9CZvn+BbCXZ1vebNoxIsdq6SFVcRm85yND+U9zplQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OOSUEiv1xRBTeMS36lukuGgOa5BFwEPfhXi4wcodNPw=;
	b=BIPULD5y8TPYo/WZo7ZL1HMSU+c/WOKg857r8VjJkr5b5y1dxn5hp+Oz8/9Ehu6vMD19
	 8XLtz0PlWtXzJ3NMUXOrE7dIaaoqkynNpXPjXSsJ/r09UpKB/F7C6ggWFCyOd0mhuOULk
	 LrXJVQJHPHqOmHG4Z9JsUyXtM1eGzCu6RqvEQ9LLdpa0vnkvVDi2M1OvhjR0hK+pXMKVK
	 gjrOYy+oyn+jRRbXTnXjE9Fmyhbla0KEfuOg/8dNvjKoVTy6wx/LFNUWRmUas1Kz/rzJb
	 d2ipLVYD7Knp1F81tNaHaElurs5FLw608rwz7SUa1TzRHJucY2QkPlbvinWZEOnkq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dpiwhxab;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04886606A69F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04886606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dpiwhxab
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so3028015e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790007; x=1798394807; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOSUEiv1xRBTeMS36lukuGgOa5BFwEPfhXi4wcodNPw=;
        b=Dpiwhxaby+GikbTGe4c27a2d2cp1bZt31Z0M1O14b84snBi28YL/8F4bkxMHNK2I6m
         7rVtH/Qs7xObkfsoVrmYw8p9GbWcy3Nrb2If3aXkbD8Cnbc5B9FUGWPZPMk9rQy/8hFX
         pHenCxldlrDG0CbDqwKkjmXRKjaYJq0wnC338khHGmz111wxaH9C0QgEXZhpLI6Px4Ez
         Ue1LleihF7dzmu7iqsc7Zq6c8vb90zQK9XaCMq1eVtD1m80Lmav2z8/9ZbxOC/ZW2gfK
         bWodm7YfPATXWqKs5N7OjxMLYYkFSXTPLv+dtk09LGwtrYARBfdOtmZpBC+RZ4CTJC8G
         q7xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790007; x=1798394807;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOSUEiv1xRBTeMS36lukuGgOa5BFwEPfhXi4wcodNPw=;
        b=eV0mq34usYKv7scMFNDeXTtS1VcNvb1KuG49yRoZXy9tx0KxiK+h+N8aX9jkdWFqJD
         fWZWTR0/2+g2H3XW/EYSX8iGfqnu8aC8F09KPmTwD4B2OYiYAAZr2sTXI3+kO0h4z+nQ
         Lv4pK5qJywttlxBVzie+c0jZrvBEsvhB6wF5Ng81NksjyxwhXWwZDyLya3ClOCeQyO4G
         dftwx34PVbz/yJKievm7zkj9SF1+krY2GTzcobSBPHNSr4U+0SY8LH3lWxgXBopx9xcC
         ScqYyTwrd/5LLFfbOlsSHb7yvqYrw/bvlev7YChPNYzFbDMJEThts2xFH1CRX5vxf/R8
         3xIw==
X-Forwarded-Encrypted: i=1; AL+hErFNGwGIhr6IcTyL/IY8c7ZCE42j+FGGhFdcYwEOJlt99OqhSxSFVCKnJDKVo96/W7LTsoejjuBMSLta7nk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0BiGFkFZPheJUgt9fSvRqcmAOPv9PKR5XOUIcRB+tw8tJrXvY
	k4eZvlR7fP4rnVHdME5xEiOuMkW+l2ihirHUJ+O5tSztEZjb3x/qfHBM
X-Gm-Gg: AZFdTZdlROJV7KhgbJfNO3BvKNW7VDsrYFbVjXOrIAOHMQguYMvdvIkCiAzboMttUwE
	zfRqFkk7XoZVrDwJt7FDc8tFmRjfQVrubpRwAqGWCsS6RGl89LTtN4htAAK2TSA8U5PIU7ZUcR8
	wUayr8lO07F+e4IeQY+5BEs1Mck5E77SSJl9qPOuaXVSIamr3CV9c665+nMySTtxY2pEI9qb24w
	xtXiexUVYx6RCHdXCr+KQlCYL8uZREH/ICUbbcvh4ECPvaWsEhk9x7dwaXCki7EsYWiBRNgl0WR
	7uxZgTB6lqccwrFfImFtKwt38cvyMcJMRzeEuZ9n1iZkm4WJQQLSLU+LShoBRFZYG/gDwFDgsy+
	ykzkHxg+1EjrC8XoA5G8zKZ2Nm6WaiFFNpUQjR2d1UFGIXyVCQqYnftnl3BT1LQHuiTc66ZRpCf
	Uo6psfP80OB0BgexjemSOwZpM7E67Svv8jPx8v5F4hufCa8IkDT49ZktTVCmROl7gVt64P9jiET
	ZTaxST1ViSAeGhZtAx8gupWoUKtdZJkWWZg1SMIL8FTeE2EfzH+0YPMROtq+IG8SSXMHRGC9r25
	xE6DHL6MAYilRz4/WgLe3QWlkEJHf4i91vzuZ14cRLRUuaH/Y/x11BqbvNLK1ma9hycek3o8Eyt
	tIHbhiKua52g=
X-Received: by 2002:a05:600c:a08e:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdc114f32bmr18849065e9.17.1797790007263;
        Sun, 20 Dec 2026 10:06:47 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:46 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:40 +0000
Subject: [PATCH v3 6/9] clk: renesas: rzt2h: Move common CGC/CLMA code to a
 shared file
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
Message-Id: <20261220-t2n_bringup-v3-6-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=12671;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=RAV423WHZ5Gfj3xtJ+sHb20HShjOVN6XveP2LsFy/EQ=;
 b=VSiH4ctmMW3Cv+zYmvteDL0kEqsfSqlFGHtDI/LUHewZdw6AvAksvrJNRZMKSrQcVzHG3SNfx
 Cg2d4IdzPWLAEDRTzFgZocz3v5Ui+sO44IJZzKwfnRu3LsYk6PXj5gF
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/T2H CPG driver (r9a09g077-cpg.c) contains the register
configuration encoding macros (RZT2H_REG_CONF(), CONF_PACK(), etc.) and
the divider/mux clock registration helpers. The same code is needed by
the RZ/T2N clock driver, which uses the same CGC/CLMA register scheme.

Move these into a new rzt2h-cgc-clma.{c,h}, built under the new
CLK_RZT2H family symbol, and rename the helpers to
rzt2h_div_clk_register() and rzt2h_mux_clk_register(). Select CLK_RZT2H
from the RZ/T2H and RZ/N2H clock configs.

This is a preparatory change for RZ/T2N support, with no functional
change.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- No change
v2
- Collected tag
---
 drivers/clk/renesas/Kconfig          |   5 ++
 drivers/clk/renesas/Makefile         |   1 +
 drivers/clk/renesas/r9a09g077-cpg.c  | 105 +----------------------------------
 drivers/clk/renesas/rzt2h-cgc-clma.c |  78 ++++++++++++++++++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h |  69 +++++++++++++++++++++++
 5 files changed, 156 insertions(+), 102 deletions(-)

diff --git a/drivers/clk/renesas/Kconfig b/drivers/clk/renesas/Kconfig
index a02ca6b096c0..5004bfb07e6c 100644
--- a/drivers/clk/renesas/Kconfig
+++ b/drivers/clk/renesas/Kconfig
@@ -227,12 +227,14 @@ config CLK_R9A09G057
 config CLK_R9A09G077
 	bool "RZ/T2H clock support" if COMPILE_TEST
 	select CLK_RENESAS_CPG_MSSR
+	select CLK_RZT2H
 	select CLK_RZV2H_CPG_LIB
 	select MFD_SYSCON
 
 config CLK_R9A09G087
 	bool "RZ/N2H clock support" if COMPILE_TEST
 	select CLK_RENESAS_CPG_MSSR
+	select CLK_RZT2H
 	select CLK_RZV2H_CPG_LIB
 	select MFD_SYSCON
 
@@ -271,6 +273,9 @@ config CLK_RZG2L
 	bool "RZ/{G2{L,UL},G3{S,L},V2L} family clock support" if COMPILE_TEST
 	select RESET_CONTROLLER
 
+config CLK_RZT2H
+	bool "RZ/T2H family clock support" if COMPILE_TEST
+
 config CLK_RZV2H
 	bool "RZ/{G3E,V2H(P)} family clock support" if COMPILE_TEST
 	select CLK_RZV2H_CPG_LIB
diff --git a/drivers/clk/renesas/Makefile b/drivers/clk/renesas/Makefile
index 5c1b798118db..f76ae538d712 100644
--- a/drivers/clk/renesas/Makefile
+++ b/drivers/clk/renesas/Makefile
@@ -54,6 +54,7 @@ obj-$(CONFIG_CLK_RCAR_GEN3_CPG)		+= rcar-gen3-cpg.o
 obj-$(CONFIG_CLK_RCAR_GEN4_CPG)		+= rcar-gen4-cpg.o
 obj-$(CONFIG_CLK_RCAR_USB2_CLOCK_SEL)	+= rcar-usb2-clock-sel.o
 obj-$(CONFIG_CLK_RZG2L)			+= rzg2l-cpg.o
+obj-$(CONFIG_CLK_RZT2H)			+= rzt2h-cgc-clma.o
 obj-$(CONFIG_CLK_RZV2H_CPG_LIB)		+= rzv2h-cpg-lib.o
 obj-$(CONFIG_CLK_RZV2H)			+= rzv2h-cpg.o
 
diff --git a/drivers/clk/renesas/r9a09g077-cpg.c b/drivers/clk/renesas/r9a09g077-cpg.c
index 7dd1f44b26e3..394c7cd5e96a 100644
--- a/drivers/clk/renesas/r9a09g077-cpg.c
+++ b/drivers/clk/renesas/r9a09g077-cpg.c
@@ -28,34 +28,10 @@
 #include <dt-bindings/clock/renesas,r9a09g077-cpg-mssr.h>
 #include <dt-bindings/clock/renesas,r9a09g087-cpg-mssr.h>
 #include "renesas-cpg-mssr.h"
+#include "rzt2h-cgc-clma.h"
 
 MODULE_IMPORT_NS("RZV2H_CPG");
 
-#define RZT2H_REG_BLOCK_SHIFT	11
-#define RZT2H_REG_OFFSET_MASK	GENMASK(10, 0)
-#define RZT2H_REG_CONF(block, offset)	(((block) << RZT2H_REG_BLOCK_SHIFT) | \
-					((offset) & RZT2H_REG_OFFSET_MASK))
-
-#define RZT2H_REG_BLOCK(x)		((x) >> RZT2H_REG_BLOCK_SHIFT)
-#define RZT2H_REG_OFFSET(x)		((x) & RZT2H_REG_OFFSET_MASK)
-
-#define SCKCR		RZT2H_REG_CONF(0, 0x00)
-#define SCKCR2		RZT2H_REG_CONF(1, 0x04)
-#define SCKCR3		RZT2H_REG_CONF(0, 0x08)
-
-#define OFFSET_MASK	GENMASK(31, 20)
-#define SHIFT_MASK	GENMASK(19, 12)
-#define WIDTH_MASK	GENMASK(11, 8)
-
-#define CONF_PACK(offset, shift, width)  \
-	(FIELD_PREP_CONST(OFFSET_MASK, (offset)) | \
-	FIELD_PREP_CONST(SHIFT_MASK, (shift)) | \
-	FIELD_PREP_CONST(WIDTH_MASK, (width)))
-
-#define GET_SHIFT(val)         FIELD_GET(SHIFT_MASK, val)
-#define GET_WIDTH(val)         FIELD_GET(WIDTH_MASK, val)
-#define GET_REG_OFFSET(val)    FIELD_GET(OFFSET_MASK, val)
-
 #define FSELXSPI0	CONF_PACK(SCKCR, 0, 3)
 #define FSELXSPI1	CONF_PACK(SCKCR, 8, 3)
 #define DIVSEL_XSPI0	CONF_PACK(SCKCR, 6, 1)
@@ -107,21 +83,6 @@ struct r9a09g077_sysc_reg {
 	void __iomem *base[2];
 };
 
-enum rzt2h_clk_types {
-	CLK_TYPE_RZT2H_DIV = CLK_TYPE_CUSTOM,	/* Clock with divider */
-	CLK_TYPE_RZT2H_MUX,			/* Clock with clock source selector */
-	CLK_TYPE_RZT2H_FSELXSPI,		/* Clock with FSELXSPIn source selector */
-	CLK_TYPE_RZT2H_PLL3,			/* PLL3 Clock */
-	CLK_TYPE_RZT2H_LCDCDIV,			/* LCDC divider clock */
-};
-
-#define DEF_DIV(_name, _id, _parent, _conf, _dtable) \
-	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_DIV, .conf = _conf, \
-		 .parent = _parent, .dtable = _dtable, .flag = 0)
-#define DEF_MUX(_name, _id, _conf, _parent_names, _num_parents, _mux_flags) \
-	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_MUX, .conf = _conf, \
-		 .parent_names = _parent_names, .num_parents = _num_parents, \
-		 .flag = CLK_SET_RATE_PARENT, .mux_flags = _mux_flags)
 #define DEF_DIV_FSELXSPI(_name, _id, _parent, _conf, _dtable) \
 	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_FSELXSPI, .conf = _conf, \
 		 .parent = _parent, .dtable = _dtable, .flag = 0)
@@ -394,66 +355,6 @@ static const struct mssr_mod_clk r9a09g077_mod_clks[] __initconst = {
 	DEF_MOD("sdhi1", 1213, R9A09G077_CLK_PCLKAM),
 };
 
-static struct clk * __init
-r9a09g077_cpg_div_clk_register(struct device *dev,
-			       const struct cpg_core_clk *core,
-			       void __iomem *addr, struct cpg_mssr_pub *pub)
-{
-	const struct clk *parent;
-	const char *parent_name;
-	struct clk_hw *clk_hw;
-
-	parent = pub->clks[core->parent];
-	if (IS_ERR(parent))
-		return ERR_CAST(parent);
-
-	parent_name = __clk_get_name(parent);
-
-	if (core->dtable)
-		clk_hw = devm_clk_hw_register_divider_table(dev, core->name,
-							    parent_name,
-							    CLK_SET_RATE_PARENT,
-							    addr,
-							    GET_SHIFT(core->conf),
-							    GET_WIDTH(core->conf),
-							    core->flag,
-							    core->dtable,
-							    &pub->rmw_lock);
-	else
-		clk_hw = devm_clk_hw_register_divider(dev, core->name,
-						      parent_name,
-						      CLK_SET_RATE_PARENT,
-						      addr,
-						      GET_SHIFT(core->conf),
-						      GET_WIDTH(core->conf),
-						      core->flag, &pub->rmw_lock);
-
-	if (IS_ERR(clk_hw))
-		return ERR_CAST(clk_hw);
-
-	return clk_hw->clk;
-}
-
-static struct clk * __init
-r9a09g077_cpg_mux_clk_register(struct device *dev,
-			       const struct cpg_core_clk *core,
-			       void __iomem *addr, struct cpg_mssr_pub *pub)
-{
-	struct clk_hw *clk_hw;
-
-	clk_hw = devm_clk_hw_register_mux(dev, core->name,
-					  core->parent_names, core->num_parents,
-					  core->flag,
-					  addr,
-					  GET_SHIFT(core->conf),
-					  GET_WIDTH(core->conf),
-					  core->mux_flags, &pub->rmw_lock);
-	if (IS_ERR(clk_hw))
-		return ERR_CAST(clk_hw);
-
-	return clk_hw->clk;
-}
-
 static unsigned int r9a09g077_cpg_fselxspi_get_divider(struct clk_hw *hw, unsigned long rate,
 						       unsigned int num_parents)
 {
@@ -880,9 +781,9 @@ r9a09g077_cpg_clk_register(struct device *dev, const struct cpg_core_clk *core,
 
 	switch (core->type) {
 	case CLK_TYPE_RZT2H_DIV:
-		return r9a09g077_cpg_div_clk_register(dev, core, addr, pub);
+		return rzt2h_div_clk_register(dev, core, addr, pub);
 	case CLK_TYPE_RZT2H_MUX:
-		return r9a09g077_cpg_mux_clk_register(dev, core, addr, pub);
+		return rzt2h_mux_clk_register(dev, core, addr, pub);
 	case CLK_TYPE_RZT2H_FSELXSPI:
 		return r9a09g077_cpg_fselxspi_div_clk_register(dev, core, addr, pub);
 	case CLK_TYPE_RZT2H_PLL3:
diff --git a/drivers/clk/renesas/rzt2h-cgc-clma.c b/drivers/clk/renesas/rzt2h-cgc-clma.c
new file mode 100644
index 000000000000..fffad31f9fed
--- /dev/null
+++ b/drivers/clk/renesas/rzt2h-cgc-clma.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Renesas RZ/T2H Clock Generation Circuit / Monitor Circuit
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ *
+ * Based on rzg2l-cpg.c
+ *
+ * Copyright (C) 2015 Glider bvba
+ * Copyright (C) 2013 Ideas On Board SPRL
+ * Copyright (C) 2015 Renesas Electronics Corp.
+ */
+
+#include <linux/clk-provider.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/init.h>
+
+#include "renesas-cpg-mssr.h"
+#include "rzt2h-cgc-clma.h"
+
+struct clk * __init
+rzt2h_div_clk_register(struct device *dev, const struct cpg_core_clk *core,
+		       void __iomem *addr, struct cpg_mssr_pub *pub)
+{
+	const struct clk *parent;
+	const char *parent_name;
+	struct clk_hw *clk_hw;
+
+	parent = pub->clks[core->parent];
+	if (IS_ERR(parent))
+		return ERR_CAST(parent);
+
+	parent_name = __clk_get_name(parent);
+
+	if (core->dtable)
+		clk_hw = devm_clk_hw_register_divider_table(dev, core->name,
+							    parent_name,
+							    CLK_SET_RATE_PARENT,
+							    addr,
+							    GET_SHIFT(core->conf),
+							    GET_WIDTH(core->conf),
+							    core->flag,
+							    core->dtable,
+							    &pub->rmw_lock);
+	else
+		clk_hw = devm_clk_hw_register_divider(dev, core->name,
+						      parent_name,
+						      CLK_SET_RATE_PARENT,
+						      addr,
+						      GET_SHIFT(core->conf),
+						      GET_WIDTH(core->conf),
+						      core->flag, &pub->rmw_lock);
+
+	if (IS_ERR(clk_hw))
+		return ERR_CAST(clk_hw);
+
+	return clk_hw->clk;
+}
+
+struct clk * __init
+rzt2h_mux_clk_register(struct device *dev, const struct cpg_core_clk *core,
+		       void __iomem *addr, struct cpg_mssr_pub *pub)
+{
+	struct clk_hw *clk_hw;
+
+	clk_hw = devm_clk_hw_register_mux(dev, core->name,
+					  core->parent_names, core->num_parents,
+					  core->flag,
+					  addr,
+					  GET_SHIFT(core->conf),
+					  GET_WIDTH(core->conf),
+					  core->mux_flags, &pub->rmw_lock);
+	if (IS_ERR(clk_hw))
+		return ERR_CAST(clk_hw);
+
+	return clk_hw->clk;
+}
diff --git a/drivers/clk/renesas/rzt2h-cgc-clma.h b/drivers/clk/renesas/rzt2h-cgc-clma.h
new file mode 100644
index 000000000000..5c3c9d3f7a48
--- /dev/null
+++ b/drivers/clk/renesas/rzt2h-cgc-clma.h
@@ -0,0 +1,69 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Renesas RZ/T2H Clock Generation Circuit / Monitor Circuit
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ *
+ */
+
+#ifndef __RENESAS_RZT2H_CGC_CLMA_H__
+#define __RENESAS_RZT2H_CGC_CLMA_H__
+
+#include <linux/bitfield.h>
+#include <linux/types.h>
+
+struct cpg_mssr_pub;
+struct cpg_core_clk;
+
+#define RZT2H_REG_BLOCK_SHIFT	11
+#define RZT2H_REG_OFFSET_MASK	GENMASK(10, 0)
+#define RZT2H_REG_CONF(block, offset)	(((block) << RZT2H_REG_BLOCK_SHIFT) | \
+					((offset) & RZT2H_REG_OFFSET_MASK))
+
+#define RZT2H_REG_BLOCK(x)		((x) >> RZT2H_REG_BLOCK_SHIFT)
+#define RZT2H_REG_OFFSET(x)		((x) & RZT2H_REG_OFFSET_MASK)
+
+#define SCKCR		RZT2H_REG_CONF(0, 0x00)
+#define SCKCR2		RZT2H_REG_CONF(1, 0x04)
+#define SCKCR3		RZT2H_REG_CONF(0, 0x08)
+
+#define OFFSET_MASK	GENMASK(31, 20)
+#define SHIFT_MASK	GENMASK(19, 12)
+#define WIDTH_MASK	GENMASK(11, 8)
+
+#define CONF_PACK(offset, shift, width)  \
+	(FIELD_PREP_CONST(OFFSET_MASK, (offset)) | \
+	FIELD_PREP_CONST(SHIFT_MASK, (shift)) | \
+	FIELD_PREP_CONST(WIDTH_MASK, (width)))
+
+#define GET_SHIFT(val)         FIELD_GET(SHIFT_MASK, val)
+#define GET_WIDTH(val)         FIELD_GET(WIDTH_MASK, val)
+#define GET_REG_OFFSET(val)    FIELD_GET(OFFSET_MASK, val)
+
+enum rzt2h_clk_types {
+	CLK_TYPE_RZT2H_DIV = CLK_TYPE_CUSTOM,	/* Clock with divider */
+	CLK_TYPE_RZT2H_MUX,			/* Clock with clock source selector */
+	CLK_TYPE_RZT2H_FSELXSPI,		/* Clock with FSELXSPIn source selector */
+	CLK_TYPE_RZT2H_PLL3,			/* PLL3 Clock */
+	CLK_TYPE_RZT2H_LCDCDIV,			/* LCDC divider clock */
+};
+
+#define DEF_DIV(_name, _id, _parent, _conf, _dtable) \
+	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_DIV, .conf = _conf, \
+		 .parent = _parent, .dtable = _dtable, .flag = 0)
+#define DEF_MUX(_name, _id, _conf, _parent_names, _num_parents, _mux_flags) \
+	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_MUX, .conf = _conf, \
+		 .parent_names = _parent_names, .num_parents = _num_parents, \
+		 .flag = CLK_SET_RATE_PARENT, .mux_flags = _mux_flags)
+
+struct clk *rzt2h_div_clk_register(struct device *dev,
+				   const struct cpg_core_clk *core,
+				   void __iomem *addr,
+				   struct cpg_mssr_pub *pub);
+
+struct clk *rzt2h_mux_clk_register(struct device *dev,
+				   const struct cpg_core_clk *core,
+				   void __iomem *addr,
+				   struct cpg_mssr_pub *pub);
+
+#endif	/* __RENESAS_RZT2H_CGC_CLMA_H__ */

-- 
2.43.0

