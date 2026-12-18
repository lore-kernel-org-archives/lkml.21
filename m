Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624501;
	b=Oa3MPbw9mOFt6C5PBdarEMTXLUUpsR/QraeRNsUaFuASu9Z4Nx3WjayrCZ3FEQ1AphoZ
	 3hkykbT3bWi+T2oVb5Ci/cobPCKnU8GnXJ5WPap/g+p3omdcerKzgOW9KnpFV/inkjGzd
	 7I+iQcGRM/bc+gRHvCfsePb18opl1eCxziusi4wInQ+ixqk8fhO1Ua39eZLigGOHyAf5C
	 C3m+p6SJQGsAv7HH0ss+oigdVHMjhY5a4JoGRt58ZBDiXd8B9NAk9qAFTcHwjZfjwq/kt
	 vv+NBarPKcGtONBZP1jC+PTyFrn+0kb27fruf6Jtq4CJPCEXhWtbwCcp1RHyK7LgKug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Oi0jiLQGxR0Dplq15YNmJOILyPD3y1ynnRPTpEr914A=;
	b=Tlr0PyMQuLqtFKjBzfGsEsAip5X4/2wDhOrnsO30cWR3+Rw2kb8T19maYDIEan5aoJLS
	 4tBpyCEp3tu441YbDxkMJ/H8yoraC/59pTMv2zWk6RCPWh0zkUeYb6gTYu87WPbuFpalj
	 K97IbkKNxcGuSf/5MpugZxNKQOQEeC05RyxysDQE9gxQP3TSAI6/CqjesTbXjaY4wLneC
	 G52+k/EiPOxQG9GY2DE3UVZB63FgVu/9pbEvd1PnjOdsw6/rDl6BaAvLHPpyWVki6zh8I
	 T2FxI4LwyF69UjyRLGw69TDjdR3hYjXyQgb5VvxyqI4cxtgIL/eQZmvuojRa28WvGSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqpwXWVw;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795AC606A6BF
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795AC606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqpwXWVw
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so14239595e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624499; x=1798229299; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oi0jiLQGxR0Dplq15YNmJOILyPD3y1ynnRPTpEr914A=;
        b=cqpwXWVww3ksYPLDsZLsTI2C14Ky+xQhmsxa4/Jo197xXzkokRfMV2Qmv8blqZ00S+
         e9Su/lejjlHurr0yWPdCo7u32Zn01Og2N+AhswNx1Y3CJ9KoosMAmqhen64PlwnvGNhI
         9L9KRp1HXzRHZwtPnhUyg+77HICTXIREI0pPetb56dbIo+Wm6/mp8mTrTiFvJUO8nxYs
         jwKrMrt/mozgRKAo1jXBhmv98wUTqK44/QTK9MGq7cnXYlVMrysMGa+tTnVjsc244QuJ
         XRiWuVe7WRsg/5jWzx0j/wqci7pYIEIgCBR07s781qm4lbsv8ZhdmTKU28mB6adbjo54
         CZYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624499; x=1798229299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oi0jiLQGxR0Dplq15YNmJOILyPD3y1ynnRPTpEr914A=;
        b=wfQcqH3+oNu/UlGYU6vAdoMIEmmZma5M0zCWaqJTYUmFizUg/uOa3RPR+peQA/fQ6i
         RWMpVCxpcWjqOK0Xcr8ycMecDiEGCPEJVztBs9RxNrXfKqYM3A89OkAZ5ExA70cnb7GQ
         YUSn8/lg5rBCOOeF8LcSwFxtnzLpNaqCT2aSqBD01w/f6NEVMMbrL+iMUYv+B3sJDR4+
         4fDrah2hI9A5qELZGp46RULGsmgtrK+UfrV0CqXJLrzoZ93R+rcufIs0SX7+LOytv5Fu
         IVlmtmICIuY6n1VpTRJrQhl7C0pEbQCjrmG1ISVuat6If6leXjronUH1nhJkfYWabUJv
         Nftg==
X-Forwarded-Encrypted: i=1; AL+hErEpzJB4Sv4suBmVynuBFUZnlBYRHpxLGRckPiixH+JaLkXLR7wdw6oe71mZskAybY1YW2aVmxOgfFJyP4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbhcw4gJpCMQ9G1NSfEarNXdDhnNq2jH6VazLEnmyYJCo7slmf
	mrkMyepW8QMPlM2gn6VW43SDq7uoBSr2/6eCDNdUQuHQv4URr2Sa+oni
X-Gm-Gg: AZFdTZe0oQkHuNoz3khDpA6cRbQslKrNywNEpjSgrdZiGCVlGC/ZRo3GX29l953rWxD
	vAYGs2Iw1vXjW5gfcGNizW0vG6d8xxX44JJJTHE5cm3O6NK5+HSYi/4pN/JoDjNyNaxcDm2bX4G
	BL3tnsk8oZUWELEi0LIApCTEewbphpqiqHyHymuMkltPI/v0fTLlsV95gVSBeofJ0i2+y4U2YTI
	rG7WT8JSdC4l5wNEW/Z5XwX3sCXbP/9F1b730Ilz41eULiTYfZQhCOQY8B2o6tLcUQFpgas2jW/
	+CyZ3VR5Z9w0kLP6LxO2ZiLIwt277MzOHgvYrDS9z5qpyXWEPOcIILxPlwAfN/THGZA9u29mQsh
	VcEcFshxC0IcO8OBgCsWpJpZEVF5IMthHaq9LPukuJs7ZADcvD1RQ33byMk5ogxVPbfYt6cDjN+
	ilRy9L9sKVpNx8hQyPDbkLJ8z3Hqj2jY4NDrm30MFEHo2qFTx0WvNJ/vDMsEYv0+vh8paqeWEVM
	0+p+19n/hbnA8DxnHGUZFh9NY95gpt3AqjTNhSJNDTGQOcQ0UQSbvpqDBWRZ0yLbbPw0PJCVNPK
	GmUOpGu0HZxveClKdehXqvj09wYIkPs1AroHbRHvdxPA/UMLFTCre3ig3B1aLfX83FuUzLoimhk
	HAK1OwJs9rxI=
X-Received: by 2002:a05:600c:3b97:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bd9df4b3f1mr116132175e9.4.1797624498881;
        Fri, 18 Dec 2026 12:08:18 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:18 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:15 +0000
Subject: [PATCH v2 6/9] clk: renesas: rzt2h: Move common CGC/CLMA code to a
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
Message-Id: <20261218-t2n_bringup-v2-6-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=12654;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=QpPSr5d9HNogPpvNS0CsfEgivY2aruJDxzbp9zl00UA=;
 b=fSbDkTjeE/idizPfS5v9dk/Wf9W3ZfDXvwnLOgik4wVLTdq4QMZaCbSqhXCQFisOU2lPFwTcn
 BNicxlcE3RRCHmEbsJKXdwz7IRFzb67mlD0niut5EQ3bb/5aipJaYRq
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

