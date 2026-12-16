Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412894;
	b=uSEAHHS26fKS2zcJMngaPWG1OyEckKdntVAsAJYOoy2AnOdbwjXSTZ73shjhjJ/1Sfn7
	 ANFGPiCUDtovW3Ru4UQgmxp7diri55h5Z7E6hGUYDUUvC5MqgkCw9C0JEXeCM9EoTh5EJ
	 F4iMxHpKeIpSDabBEz3zfmSF8+GlRYpyz9DbtN2Ky8PXuk+YJTT0NZOJXYfURNlrjNjI3
	 9FG8KeG/lS+iuarPiM6Ce7nOgZGCy/hQ7zxCIZevgj7IvtaY6ssLXNj6vW5KPwvzfmxX/
	 5HrBJhPqDC/Gm0fOWyg/6r10pYgw5sc/MZyZLSVQ/RU9WJGYhHOagROTWMta0lvdeiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PMiXcVuEpJ/gGZslXvaWVOCD3SCT8haa7m8/irNmaeU=;
	b=1JT/orozpR9erywW5fllEpSkJobxOpHDP4E3GHTgIdArLazpo4TV6oUfbwE1yQa/gcyB
	 A0GX1Rq1ocEHZ1xhd4jsJSje+0Zpco3qbtGrbNtpoqJsDiW2Wqzm28ill+54V0Dfy/2FW
	 cf2XwxoFWPYEtvQ87Bb/sioBkXGcKgUikDxTRIqr+udCEDxsJAYZjiUDRTaPWJTxOZu50
	 OVVzOZre+RYSTeZqSZtka60SQoOtLJrVZ+FB/b9+lWTvwaD6AinSgY3PEz9AtEwuauZXh
	 HF1vda5ca6ctumpSf3hfBmKox/qSIuHiIw8h9LAG60t08duTcO+yPqgNffRg2FG2LMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTJjZJ2e;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15183606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15183606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTJjZJ2e
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1058921f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412892; x=1798017692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PMiXcVuEpJ/gGZslXvaWVOCD3SCT8haa7m8/irNmaeU=;
        b=WTJjZJ2e84q/1WA1YSN+6l8rzDSxBZJK1tiuJGkHSaQJKpYATbxDvu7gWiABdlo0wx
         00mPyywUITwrmaFYu+g+igDHk9GBZsI0MCR8uzqYfE16KG+zUXJV/qRkpiYJUZE/xHzq
         pM/7CuvQ5pNwgvmXq7ioZGKdlZ9MGgNetxmW3QBJHrpSa/2/9T/DyBSqpEaCAA9I675c
         OFQs9JdGp++ZKQTeLBZ1PXWykXdWxksB4lZCYQq3wNNrQObyo/SoyMRmZ/G1VwMXtd9w
         VswFCTmzGGBojEZuZ8a/ncTq193Rn6Hgow7sShL7qDsNBfm9y2kkJwY0dpMzFqZ3lf3M
         HV/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412892; x=1798017692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PMiXcVuEpJ/gGZslXvaWVOCD3SCT8haa7m8/irNmaeU=;
        b=BVN0LGuGU9YnDd7BeeD59m3ypoDd08E/vdM5q3UF/3h4pXE+la5wT/TYhXBSxSXdtT
         Kd5VcFIb1mQvzWz6LB+VD/v937kuq+Ww+NPuhij2VwL7gi6a6D3646HtDWOrDjWOe2Hy
         vtPqwRaPVqgW3JREaMwrSPIVf5zJm40aOaQontGy3DNlSTq+EKiw7ZhOqWKUZa2tp7cU
         dmUa3lOc4e4H5qYBUXRazSnQeC8liUwbLwdwB6IRKZ8B2K0/22ybUB3jgM+l8P33RVO4
         gXKLp6xE2xfMioDKfVEtdgWxOXo1SETrZdk3Dp/qBRujpeLrasiOyQIDO6UAawH0Zgby
         CqMQ==
X-Forwarded-Encrypted: i=1; AL+hErE0pv27wFhA/4AQ0q5oU9Rx3zmpvgYP1eMiUsUy37FEhjMr79fS2LLabpwPHzptT3TWA2LSoE7ZvjaCxPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIvCCvn46J/jbAI0nkLYHJ1WGhpNi5n7WI/ihtvkdFQbqfC/+A
	fQTwC4hYEOJQ+GwKgPlmk1n7er/MYIzSBmxGevhk1pEeMv+C5f/EvydY
X-Gm-Gg: AZFdTZfv0zSNLwAkZmxil13zq6p24XPRJck4tntLQNw1J6ES/I86vVySmRJWMXx/V/u
	5PwNMkKrRroCPv3oWtTo/7JW6HBYtojp3twUNg1Zktqd/YtxwlCE7km6/f4acwIshKurMFSzN83
	I/JdaaAmqI68gJBVtYtBxRBT6Giq5tuWStfCpVdGrhlTopSywudhHnkaBNVWO/90oDMkS8OYy/m
	71sSF2fRbRHWKFVpLnd7L/N2zP6XVKWB/MigCOup/pHRBkVH8MQa/Bo0rNLDhVt2+4nnL6mxtGl
	MAcOOF+OmBdiOnG48foPWc4WSHtcFTSHF2j99epZjEEmzqLQ7UvD/4HAQc9DuJbOKQSHNrzXTMc
	N/z447/qTokbAVxJA0A9LcZL6mgPJEY8MA7UnCOr1BxGJO8s4sffK6N684/SZuVDUZMPpJZFGT4
	4jLEMuWe76HZxvru4OqaRKZ4jnDjXiYa6Kax3jBK/rmQrksAgstYk691UXSfXNT8OlO3Xm+W/oZ
	3YplVqKBRZlCgtO2O5/MYDf6jT3F6VzsLimQge4BdjNpnG7S7y/Ied7qKjU105i+L48H+m084SV
	4fvCP0ak2t1cteJvYKplp70O5MwXOFxlFZqDC4zozFudyD8KkqEm6zBzJhZ2mlFHtjD3P4QR7eY
	=
X-Received: by 2002:a05:6000:4201:b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4ea7f57559dmr2728042f8f.36.1797412892295;
        Wed, 16 Dec 2026 01:21:32 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327a1dsm4292427f8f.34.2026.12.16.01.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:21:31 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/2] clk: mstar: Add SigmaStar SSD20xD CLKGEN driver
Date: Wed, 16 Dec 2026 10:21:27 +0100
Message-ID: <20261216092127.1096401-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
References: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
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

Add a driver for the clock generator (CLKGEN) of the SigmaStar SSD201
and SSD202D. The register layout comes from the SigmaStar vendor kernel.

- Each clock is a gate and a mux in a 16-bit register. Register it as a
  composite of the generic mux and gate.
- The gate bit is set to stop the clock.
- Some mux inputs are MPLL outputs divided by a fixed factor inside the
  block. Register them as fixed factor clocks.
- Two or three clocks share each register, so one lock covers all of
  them.
- The clock of the memory-mapped window of the SPI flash controller can
  also select the memory clock. Linux does not describe that clock, so
  it is a parent that is not registered and the clock has no known rate
  while it runs from it. The boot loader selects it, so the clock keeps
  its parent on rate changes.
- Bit 5 of that register must be set, or the clock runs from the 12 MHz
  reference whatever the mux says. Probe sets it.

The CPU, bus and memory clocks of the block are not registered. The
boot loader sets them up, and gating them would hang the SoC.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- Add the clock of the memory-mapped window of the SPI flash
  controller. It keeps the memory clock that the boot loader selects,
  and probe sets the bit that lets the mux drive it.
- Make it tristate, drop suppress_bind_attrs (Uwe).
- Drop <linux/mod_devicetable.h> (Uwe).
- Prefix the driver constants and macros with SSD20XD_ (Uwe), and the
  clock names with clkgen_.
- s/makes/provides/ in the help text (Uwe).
- Use devm_kzalloc_obj() and devm_kzalloc_flex().
- Report a failed fixed factor registration with dev_err_probe().

 drivers/clk/mstar/Kconfig              |  11 ++
 drivers/clk/mstar/Makefile             |   1 +
 drivers/clk/mstar/clk-ssd20xd-clkgen.c | 222 +++++++++++++++++++++++++
 3 files changed, 234 insertions(+)
 create mode 100644 drivers/clk/mstar/clk-ssd20xd-clkgen.c

diff --git a/drivers/clk/mstar/Kconfig b/drivers/clk/mstar/Kconfig
index b9bcb5e028141..fbf4407f4ea0d 100644
--- a/drivers/clk/mstar/Kconfig
+++ b/drivers/clk/mstar/Kconfig
@@ -14,3 +14,14 @@ config MSTAR_MSC313_MPLL
 	help
 	  Support for the MPLL PLL and dividers block present on
 	  MStar/Sigmastar SoCs.
+
+config SSTAR_SSD20XD_CLKGEN
+	tristate "SigmaStar SSD20xD CLKGEN driver"
+	depends on ARCH_MSTARV7 || COMPILE_TEST
+	default ARCH_MSTARV7
+	help
+	  Support for the clock generator of the SigmaStar SSD201 and
+	  SSD202D. It provides the clocks of most peripherals.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called clk-ssd20xd-clkgen.
diff --git a/drivers/clk/mstar/Makefile b/drivers/clk/mstar/Makefile
index 17d97eedcd366..2e501edc24798 100644
--- a/drivers/clk/mstar/Makefile
+++ b/drivers/clk/mstar/Makefile
@@ -5,3 +5,4 @@
 
 obj-$(CONFIG_MSTAR_MSC313_CPUPLL) += clk-msc313-cpupll.o
 obj-$(CONFIG_MSTAR_MSC313_MPLL) += clk-msc313-mpll.o
+obj-$(CONFIG_SSTAR_SSD20XD_CLKGEN) += clk-ssd20xd-clkgen.o
diff --git a/drivers/clk/mstar/clk-ssd20xd-clkgen.c b/drivers/clk/mstar/clk-ssd20xd-clkgen.c
new file mode 100644
index 0000000000000..89409228aaf5a
--- /dev/null
+++ b/drivers/clk/mstar/clk-ssd20xd-clkgen.c
@@ -0,0 +1,222 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SigmaStar SSD20xD clock generator (CLKGEN)
+ *
+ * Each clock is a gate and a mux in a 16-bit register. The mux selects
+ * one of the MPLL outputs or the 12 MHz reference, some of them divided
+ * by a fixed factor inside the block.
+ *
+ * Copyright (C) 2026 Angelo Compagnucci <angelo.compagnucci@gmail.com>
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/clk-provider.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/spinlock.h>
+
+#include <dt-bindings/clock/sstar,ssd20xd-clkgen.h>
+
+/* Input clocks, in the order of the binding */
+enum {
+	SSD20XD_IN_XTAL,
+	SSD20XD_IN_MPLL_432,
+	SSD20XD_IN_MPLL_288,
+	SSD20XD_IN_MPLL_216,
+	SSD20XD_IN_MPLL_172,
+	SSD20XD_IN_MPLL_144,
+	SSD20XD_IN_MPLL_123,
+	SSD20XD_IN_MPLL_86,
+};
+
+/* Fixed dividers of the block */
+enum {
+	SSD20XD_DIV_MPLL_288_2,
+	SSD20XD_DIV_MPLL_288_4,
+	SSD20XD_DIV_MPLL_216_2,
+	SSD20XD_DIV_MPLL_216_4,
+	SSD20XD_NUM_DIVS
+};
+
+struct ssd20xd_div {
+	const char *name;
+	u8 parent;
+	u8 div;
+};
+
+static const struct ssd20xd_div ssd20xd_divs[SSD20XD_NUM_DIVS] = {
+	[SSD20XD_DIV_MPLL_288_2] = { "clkgen_mpll_288_div2", SSD20XD_IN_MPLL_288, 2 },
+	[SSD20XD_DIV_MPLL_288_4] = { "clkgen_mpll_288_div4", SSD20XD_IN_MPLL_288, 4 },
+	[SSD20XD_DIV_MPLL_216_2] = { "clkgen_mpll_216_div2", SSD20XD_IN_MPLL_216, 2 },
+	[SSD20XD_DIV_MPLL_216_4] = { "clkgen_mpll_216_div4", SSD20XD_IN_MPLL_216, 4 },
+};
+
+/* A mux parent: an input clock, a fixed divider or a clock not registered */
+#define SSD20XD_IN(n)		(SSD20XD_IN_##n)
+#define SSD20XD_DIV(n)		(0x80 | SSD20XD_DIV_##n)
+#define SSD20XD_NONE		0x7f
+#define SSD20XD_IS_DIV(p)	((p) & 0x80)
+#define SSD20XD_IDX(p)		((p) & 0x7f)
+
+#define SSD20XD_MAX_PARENTS	5
+
+/* When bit 5 is clear, the SPI clock runs from the 12 MHz reference */
+#define SSD20XD_SPI_REG		0xc8
+#define SSD20XD_SPI_MUX_EN	BIT(5)
+
+struct ssd20xd_clk {
+	const char *name;
+	u16 reg;
+	u8 gate_bit;
+	u8 mux_shift;
+	u8 mux_width;
+	u8 num_parents;
+	/* in mux value order; the values after the last parent are unused */
+	u8 parents[SSD20XD_MAX_PARENTS];
+	unsigned long flags;
+};
+
+#define SSD20XD_CLK(_id, _name, _reg, _gate, _shift, _width, _parents, _flags)	\
+	[_id] = {							\
+		.name = _name,						\
+		.reg = _reg,						\
+		.gate_bit = _gate,					\
+		.mux_shift = _shift,					\
+		.mux_width = _width,					\
+		.num_parents = sizeof((const u8[])_parents),		\
+		.parents = _parents,					\
+		.flags = _flags,					\
+	}
+
+#define SSD20XD_UART_PARENTS \
+	{ SSD20XD_IN(MPLL_172), SSD20XD_DIV(MPLL_288_2), SSD20XD_IN(XTAL) }
+#define SSD20XD_MSPI_PARENTS \
+	{ SSD20XD_DIV(MPLL_216_2), SSD20XD_DIV(MPLL_216_4), SSD20XD_IN(XTAL), \
+	  SSD20XD_DIV(MPLL_288_2) }
+#define SSD20XD_MIIC_PARENTS \
+	{ SSD20XD_DIV(MPLL_288_4), SSD20XD_DIV(MPLL_216_4), SSD20XD_IN(XTAL) }
+#define SSD20XD_EMAC_AHB_PARENTS \
+	{ SSD20XD_DIV(MPLL_288_2), SSD20XD_IN(MPLL_123), SSD20XD_IN(MPLL_86) }
+/* The last one is the memory clock, not described in Linux */
+#define SSD20XD_SPI_PARENTS \
+	{ SSD20XD_IN(MPLL_216), SSD20XD_DIV(MPLL_216_2), SSD20XD_IN(MPLL_86), \
+	  SSD20XD_DIV(MPLL_288_4), SSD20XD_NONE }
+
+static const struct ssd20xd_clk ssd20xd_clks[] = {
+	SSD20XD_CLK(SSD20XD_CLK_UART0, "clkgen_uart0", 0xc4, 0, 2, 2, SSD20XD_UART_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_UART1, "clkgen_uart1", 0xc4, 8, 10, 2, SSD20XD_UART_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_UART2, "clkgen_uart2", 0xc4, 12, 14, 2, SSD20XD_UART_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_FUART, "clkgen_fuart", 0xd0, 0, 2, 2, SSD20XD_UART_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_MSPI0, "clkgen_mspi0", 0xcc, 0, 2, 2, SSD20XD_MSPI_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_MSPI1, "clkgen_mspi1", 0xcc, 8, 10, 2, SSD20XD_MSPI_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_MIIC0, "clkgen_miic0", 0xdc, 0, 2, 2, SSD20XD_MIIC_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_MIIC1, "clkgen_miic1", 0xdc, 8, 10, 2, SSD20XD_MIIC_PARENTS, 0),
+	SSD20XD_CLK(SSD20XD_CLK_EMAC_AHB, "clkgen_emac_ahb", 0x108, 0, 2, 2,
+		    SSD20XD_EMAC_AHB_PARENTS, 0),
+	/*
+	 * Memory-mapped window of the SPI flash controller. The boot loader
+	 * selects the memory clock, the fastest one: keep it on rate changes.
+	 */
+	SSD20XD_CLK(SSD20XD_CLK_SPI, "clkgen_spi", SSD20XD_SPI_REG, 0, 2, 3,
+		    SSD20XD_SPI_PARENTS, CLK_SET_RATE_NO_REPARENT),
+};
+
+/* Several clocks share one register */
+static DEFINE_SPINLOCK(ssd20xd_clkgen_lock);
+
+static int ssd20xd_clkgen_probe(struct platform_device *pdev)
+{
+	struct clk_hw *div_hws[SSD20XD_NUM_DIVS];
+	struct clk_hw_onecell_data *data;
+	struct device *dev = &pdev->dev;
+	void __iomem *base;
+	unsigned int i, j;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	for (i = 0; i < SSD20XD_NUM_DIVS; i++) {
+		const struct ssd20xd_div *d = &ssd20xd_divs[i];
+
+		div_hws[i] = devm_clk_hw_register_fixed_factor_index(dev, d->name, d->parent,
+								     0, 1, d->div);
+		if (IS_ERR(div_hws[i]))
+			return dev_err_probe(dev, PTR_ERR(div_hws[i]),
+					     "failed to register %s\n", d->name);
+	}
+
+	/* Let the mux drive the SPI clock, as the register layout assumes */
+	writel(readl(base + SSD20XD_SPI_REG) | SSD20XD_SPI_MUX_EN, base + SSD20XD_SPI_REG);
+
+	data = devm_kzalloc_flex(dev, *data, hws, ARRAY_SIZE(ssd20xd_clks));
+	if (!data)
+		return -ENOMEM;
+	data->num = ARRAY_SIZE(ssd20xd_clks);
+
+	for (i = 0; i < ARRAY_SIZE(ssd20xd_clks); i++) {
+		const struct ssd20xd_clk *c = &ssd20xd_clks[i];
+		struct clk_parent_data pdata[SSD20XD_MAX_PARENTS] = {};
+		struct clk_gate *gate;
+		struct clk_mux *mux;
+		struct clk_hw *hw;
+
+		mux = devm_kzalloc_obj(dev, *mux);
+		gate = devm_kzalloc_obj(dev, *gate);
+		if (!mux || !gate)
+			return -ENOMEM;
+
+		for (j = 0; j < c->num_parents; j++) {
+			u8 p = c->parents[j];
+
+			if (p == SSD20XD_NONE)
+				pdata[j].index = -1;
+			else if (SSD20XD_IS_DIV(p))
+				pdata[j].hw = div_hws[SSD20XD_IDX(p)];
+			else
+				pdata[j].index = SSD20XD_IDX(p);
+		}
+
+		mux->reg = base + c->reg;
+		mux->shift = c->mux_shift;
+		mux->mask = GENMASK(c->mux_width - 1, 0);
+		mux->lock = &ssd20xd_clkgen_lock;
+
+		gate->reg = base + c->reg;
+		gate->bit_idx = c->gate_bit;
+		gate->flags = CLK_GATE_SET_TO_DISABLE;
+		gate->lock = &ssd20xd_clkgen_lock;
+
+		hw = devm_clk_hw_register_composite_pdata(dev, c->name, pdata, c->num_parents,
+							  &mux->hw, &clk_mux_ops, NULL, NULL,
+							  &gate->hw, &clk_gate_ops, c->flags);
+		if (IS_ERR(hw))
+			return dev_err_probe(dev, PTR_ERR(hw), "failed to register %s\n",
+					     c->name);
+		data->hws[i] = hw;
+	}
+
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, data);
+}
+
+static const struct of_device_id ssd20xd_clkgen_of_match[] = {
+	{ .compatible = "sstar,ssd20xd-clkgen" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ssd20xd_clkgen_of_match);
+
+static struct platform_driver ssd20xd_clkgen_driver = {
+	.driver = {
+		.name = "ssd20xd-clkgen",
+		.of_match_table = ssd20xd_clkgen_of_match,
+	},
+	.probe = ssd20xd_clkgen_probe,
+};
+module_platform_driver(ssd20xd_clkgen_driver);
+
+MODULE_DESCRIPTION("SigmaStar SSD20xD clock generator driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0

