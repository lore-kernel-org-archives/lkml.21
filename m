Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822412;
	b=Qsf7DpVyE43wkIahoKBUgVcY1zqPml+ng5dkEZwLb8RBaxjNggtQYXSZBz33YF3Bwi01
	 8bhXALM+rLo94TW9SUmdmmHBRbeQGNGjhayReyKg00zhDZMniTMraPWDTMlWSVMq0ty4Z
	 SsHUa23kq+OrMDW84SYpo/AONRe0fsUP8Zg3ZstHC12AFRIEMH8HKWYRTlJrbv8xGITth
	 ikvzAECUNORHV4hVqS48gUmGR96r1UQn8UqNdA2OtbbjwMbUs8Ky/qt/SRG284jDF5oxh
	 f6djEGeJHZK/HWOmZzmj6uEc8b64fMk2hQGwtGGjZVw7fDcY3mGNs76sJIyKWw+macw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J5urFaCeTOE62AbhRXK7KhdSLf9LnAbq2pVaRtv4+BY=;
	b=07DpIc3+W1/R9d0zIMF7dXasU/EqYExS6lWKbYgoaZ9d3o8jFgy0OJAbAVCGFmUueXj6
	 7lBaYy7HJ/GkzzOqy8nyq6IPcIVhoWUomJoQQwSty3kq39z3PHUrH1lOQ+3zqskggfVty
	 NcAUTP0Kjrog55NFYwn6x3ZhFsNM43Ifrd9JEKErFXRkjgKRT7INsm0EFb4y8iZ9e3cyG
	 yuqoIQZFdgzUe5kC1XAVqIHiF+yr4N0bwiZ9qzxG8kxv8wyHAu3gjRqsqqdj4GmsTXyZH
	 5ItBUbPX8gRK4j+UeTco+JlQQZgUnnXlpv1jF1IkHQoJ6ggbgEAtrK7bQqatA3ezhmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=hTNWKcXB;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5082606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5082606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=hTNWKcXB
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71b7b706946so361298eaf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796822411; x=1797427211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J5urFaCeTOE62AbhRXK7KhdSLf9LnAbq2pVaRtv4+BY=;
        b=hTNWKcXBGxZXT+qC6nTLuIHwq41806j/9J4HXSrBaXZ9xuRCcqtE6Sb5aU8VMtUg68
         ca52C3RBI/3SS6YUxxyGOZXBX9mdgauUFhDHeBcwp74Rx7ea5oh8DoJbn0VcSmj3Pfz8
         XZG1PYy210IrqHSiPjtN3XnzGuLA24aXYlxFkkd348EhhJ2Fpggb0eosl0xAC0d+WXOD
         J8CASVi4IiJWiVZdQtoJPnxid5joh7vSBnE2rDzl9DxMhIUDuoiKl49YMhXDBq+VOx5Z
         st37dEWx5rQzk3Oj/p7/YtY1jLAgpjgU9lgGRTS4W9LO9+dRbJwNnY3GI/T+WCE2mG0h
         Nj/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822411; x=1797427211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J5urFaCeTOE62AbhRXK7KhdSLf9LnAbq2pVaRtv4+BY=;
        b=mXYZOlTZWRYK104vfjuPiFoqWP61P7TnKJZm1pZpiMBbIf9GXnV1lTpirOH2wcWb/M
         pv67BzTM0c5R6lZcKmCr84Pg23EKtMpWIG3ghjy+K/EPQiFuPhn1IL3DA6cJ3U4HGI9b
         cKJPIdM51rG3D7X7ay/ZSDSlyU+O4NnR++ADdxyoBqv9et8rHIC+Wk96lbdYctjG42mX
         YDUWU9LN70gSO1oa0KiQyP/u0WCt1QvPQS8AcDXM/Khiy6gVowH/XpcFjw4KI3aPey/n
         CcR2HQ0fgR/OMhQQcKd4ryfbVGJuA0K2O2Tx3AO1Eux6izSvk3IDUQbbks2BY1WfB2XO
         SZzA==
X-Forwarded-Encrypted: i=1; AL+hErHBAwI9kqTpQ/A/cDi3hc4S7XXOeT/3xKkwRmSTGwfo4iHAIx9kUwqpgHtXEzAiT6X9S+KBMRt1mo7e4mo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yrqffx3HrGnubloqgFQgZh+WMri9k32rVu5MW3gmj0W8tT6Cp
	W+FGqeu8VcgwYOh8CVHzNy92peFWf5wS0YJ9t+RjHx+n85Jdv4mrUBr/Kug3+77SndE=
X-Gm-Gg: AZFdTZehf4dEwzJq6NoXE12rxD6lqztMkd5KATCLAsJsgIOirNuGJ5re0AkQHGdH0Nm
	x+xUNG3R4GfipXDKioJTy4c2N53d2/wPXOjeToJkLPdgP8H+2OfQn0LaCAQogjA8m1nxvRyIE0n
	1+QbCcKaM/bkp8mJZIKHvCEDQL3NEr0/DblnsomvuBk4TWwaCCkGhgUJB5Z8eNPgUfrbV9aPH/I
	MEHwIU0vFWqRMMxvQRy/07/xyRi+6XgDD0cQIXq7qrmGmBNUCk0WZ3wlwgrJtYH/wlcGFZOxQQs
	S16MNfHH63D6kRpb5hkBI1OS2lcLC45ltekQXa0qSdUSh5pydZy81eB6ygdjMgi1hGLF6WxyUuQ
	17a6PCQUu2SK9nUe0KhSaAEakwzaaCvisU8nfmSZ50sSTDj7cYTEN6PE6Okb7YmsvX5jYZJPAfW
	cOIPlNHkfgOsmH2WkSh8wncMQ8F0G38xnnsY3SW0XJlvY+AX36RXswXTANrXCGwJfQY5SszsQQh
	XGdCTfw7+2s/tZxXtzRegkCPFEkC5lIOCZ5I4+0KUNqBDcEwMphBootL8WRhFWKzxq0Y6Ch1RO0
	CeMUYJ5qUkLoakJhn+arcbaU5Y2+XC20h9jw
X-Received: by 2002:a05:6820:161e:b0:71b:3f6d:610e with SMTP id 006d021491bc7-71c299e2b93mr2000424eaf.33.1796822410512;
        Wed, 09 Dec 2026 05:20:10 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm2246345eaf.8.2026.12.09.05.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:10 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/4] clk: toshiba: introduce a TC9564 clock driver
Date: Wed,  9 Dec 2026 07:20:00 -0600
Message-ID: <20261209132001.1163105-4-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209132001.1163105-1-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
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

Define a new platform driver that manages clocks implemented by the
Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
and disabled, but currently only the clocks that are (or will soon be)
used are defined to be controllable.  The I2C and PCIE clocks marked
as CRITICAL to prevent their state from ever changing.

Two registers in an MMIO region manage the state of the clocks.  The
region is provided via a BAR on one of the PCI functions embedded in
the TC9564 SoC.

This driver creates an auxiliary device responsible for managing the
reset controller implemented within the SoC.  Definitions found in
<linux/soc/qcom/tc9563.h> specify the interface between this driver
and the reset auxiliary driver.

Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - Added more comments explaining things.
    - Now call clk_get() on the oscillator to ensure it's registered
      by the time we need to use it.
    - Now verify the oscillator rate is 25 MHz.
    - Use standard of_clk_hw_onecell_get() when registering the clock
      hardware provider, which only publishes gate clocks.
    - Reordered a few things when creating the reset device to avoid
      use-after-free.
    - Made a few other minor code changes.

 MAINTAINERS              |   1 +
 drivers/clk/Kconfig      |  10 ++
 drivers/clk/Makefile     |   1 +
 drivers/clk/clk-tc9564.c | 341 +++++++++++++++++++++++++++++++++++++++
 drivers/misc/Kconfig     |   1 +
 5 files changed, 354 insertions(+)
 create mode 100644 drivers/clk/clk-tc9564.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 23f9afcb5fe7c..f6574caff6e43 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28883,6 +28883,7 @@ M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
 S:	Maintained
 F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
+F:	drivers/clk/clk-tc9564.c
 F:	include/dt-bindings/clock/toshiba,tc9564.h
 
 TOSHIBA TC9564 PCI DRIVER
diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
index 97db129f184ec..da547851c7c2b 100644
--- a/drivers/clk/Kconfig
+++ b/drivers/clk/Kconfig
@@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
 	help
 	  This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
 
+config COMMON_CLK_TC9564
+	tristate "Toshiba TC9564 clock support"
+	select AUXILIARY_BUS
+	imply RESET_TC9564
+	help
+	  This enables support for the clock controller embedded in the
+	  Toshiba TC9564 SoC.  It is also required to support the embedded
+	  reset device, which is represented as an auxiliary device created
+	  by the clock controller driver.
+
 config COMMON_CLK_TPS68470
 	tristate "Clock Driver for TI TPS68470 PMIC"
 	depends on I2C
diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 99377a13ebc57..d67cfb6d623d3 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -111,6 +111,7 @@ obj-$(CONFIG_COMMON_CLK_SI570)		+= clk-si570.o
 obj-$(CONFIG_COMMON_CLK_SP7021)		+= clk-sp7021.o
 obj-$(CONFIG_COMMON_CLK_STM32F)		+= clk-stm32f4.o
 obj-$(CONFIG_COMMON_CLK_STM32H7)	+= clk-stm32h7.o
+obj-$(CONFIG_COMMON_CLK_TC9564)		+= clk-tc9564.o
 obj-$(CONFIG_COMMON_CLK_TPS68470)      += clk-tps68470.o
 obj-$(CONFIG_CLK_TWL6040)		+= clk-twl6040.o
 obj-$(CONFIG_CLK_TWL)			+= clk-twl.o
diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
new file mode 100644
index 0000000000000..b9c0bcb0d92ef
--- /dev/null
+++ b/drivers/clk/clk-tc9564.c
@@ -0,0 +1,341 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/clk-provider.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/slab.h>
+#include <linux/soc/qcom/tc9563.h>
+
+#include <dt-bindings/clock/toshiba,tc9564.h>
+
+/*
+ * The Toshiba TC9564 is an SoC accessed by a host system through the
+ * upstream PCIe port on the PCIe switch it implements.  The chip includes
+ * an embedded PCIe endpoint that provides access to various peripherals
+ * within the SoC via its BARs, including a simple controller to gate
+ * internal clocks, and a reset controller.
+ *
+ * A 25 MHz input oscillator drives an internal PLL.  A set of fixed rate
+ * clocks is derived from the PLL, and a set of gate clocks are children
+ * of the fixed rate clocks.  An auxiliary device is created by this driver
+ * to represent the reset controller.
+ */
+
+/*
+ * Two registers implement the bits that control whether our clocks are
+ * enabled.  These offsets are relative to the address space defined in
+ * devicetree.
+ */
+#define CLOCK0_OFFSET	0x0
+#define CLOCK1_OFFSET	0x8
+
+struct fixed_init {
+	const char *name;
+	unsigned int div;	/* Rate is PLL rate divided by this */
+};
+
+struct gate_init {
+	const char *name;
+	unsigned long parent_rate;
+	u8 offset;		/* Control register offset (0x0 or 0x8) */
+	u8 bit;			/* Bit in the control register (0-31) */
+	bool critical;
+};
+
+/* Device IDs used for auxiliary bus reset devices */
+static DEFINE_IDA(reset_ids);
+
+/*
+ * Fixed clocks are derived directly from the PLL, which runs at 1250 MHz.
+ * Each fixed clock divides the PLL rate by an integral amount.  No two
+ * fixed clocks have the same rate.
+ */
+static const struct fixed_init fixed_init[] = {
+	{ .name = "312.5MHz", .div = 4, },
+	{ .name = "250MHz", .div = 5, },
+	{ .name = "125MHz", .div = 10, },
+	{ .name = "62.5MHz", .div = 20, },
+};
+#define FIXED_COUNT	ARRAY_SIZE(fixed_init)
+
+/*
+ * Each gate clock runs at a fixed rate, determined by the rate of a fixed
+ * rate parent clock.  Bits in two registers are used to enable/disable
+ * these clocks.  Gate clocks determine their parent by finding the fixed
+ * rate clock that has the desired clock rate.
+ */
+static const struct gate_init gate_init[] = {
+	[TC9564_CLK_MAC0_TX] = {
+		.name = "MAC0-TX",
+		.parent_rate = 312500000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_CLK_PCIE] = {
+		.name = "PCIe",
+		.parent_rate = 250000000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 9,
+		.critical = true,
+	},
+	[TC9564_CLK_I2C] = {
+		.name = "i2c",
+		.parent_rate = 62500000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 12,
+		.critical = true,
+	},
+	[TC9564_CLK_MAC0_RX] = {
+		.name = "MAC0-RX",
+		.parent_rate = 312500000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 14,
+	},
+	[TC9564_CLK_MSIGEN] = {
+		.name = "msigen",
+		.parent_rate = 125000000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 18,
+	},
+	[TC9564_CLK_MAC0_125M] = {
+		.name = "MAC0-125MHz",
+		.parent_rate = 125000000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 29,
+	},
+	[TC9564_CLK_MAC0_ALL] = {
+		.name = "MAC0-ALL",
+		.parent_rate = 250000000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 31,
+	},
+	[TC9564_CLK_MAC1_TX] = {
+		.name = "MAC1-TX",
+		.parent_rate = 312500000,
+		.offset = CLOCK1_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_CLK_MAC1_RX] = {
+		.name = "MAC1-RX",
+		.parent_rate = 312500000,
+		.offset = CLOCK1_OFFSET,
+		.bit = 14,
+	},
+	[TC9564_CLK_MAC1_125M] = {
+		.name = "MAC1-125MHz",
+		.parent_rate = 125000000,
+		.offset = CLOCK1_OFFSET,
+		.bit = 29,
+	},
+	[TC9564_CLK_MAC1_ALL] = {
+		.name = "MAC1-ALL",
+		.parent_rate = 250000000,
+		.offset = CLOCK1_OFFSET,
+		.bit = 31,
+	},
+};
+#define GATE_COUNT	ARRAY_SIZE(gate_init)
+
+/* Caller must free the returned pointer */
+static const char *clock_name_alloc(struct device *dev, const char *name)
+{
+	return kasprintf(GFP_KERNEL, "%s-%s", dev_name(dev), name);
+}
+
+/* Initialize the PLL (parent is the input oscillator) */
+static struct clk_hw *pll_register(struct device *dev)
+{
+	const char *name __free(kfree) = clock_name_alloc(dev, "pll");
+	struct clk *parent;
+
+	if (!name)
+		return ERR_PTR(-ENOMEM);
+
+	/*
+	 * Since we're looking up by devicetree index, we can't be sure the
+	 * parent clock is registered yet (it might be an orphan).  If we
+	 * look up the parent clock first we can proceed safely (we'll get
+	 * -EPROBE_DEFER if it's not ready).
+	 */
+	parent = of_clk_get(dev_of_node(dev), 0);
+	if (IS_ERR(parent))
+		return ERR_CAST(parent);
+
+	/* We assume the oscillator runs at 25 MHz, so make sure that's true */
+	if (clk_get_rate(parent) != 25000000)
+		return ERR_PTR(-EINVAL);
+	clk_put(parent);
+
+	return devm_clk_hw_register_fixed_factor_index(dev, name, 0, 0, 50, 1);
+}
+
+static struct clk_hw *fixed_clock_register(struct device *dev,
+					   struct clk_hw *pll_hw,
+					   const struct fixed_init *finit)
+{
+	const char *name __free(kfree) = clock_name_alloc(dev, finit->name);
+
+	if (!name)
+		return ERR_PTR(-ENOMEM);
+
+	return devm_clk_hw_register_fixed_factor_parent_hw(dev, name, pll_hw,
+							   0, 1, finit->div);
+}
+
+/* Return the clk_hw pointer for a fixed clock having the given rate */
+static struct clk_hw *fixed_hw_find_by_rate(struct clk_hw **fixed_hws,
+					    unsigned long rate)
+{
+	for (u32 i = 0; i < FIXED_COUNT; i++)
+		if (clk_hw_get_rate(fixed_hws[i]) == rate)
+			return fixed_hws[i];
+
+	return NULL;
+}
+
+static struct clk_hw *gate_clock_register(struct device *dev,
+					  struct clk_hw **fixed_hws,
+					  const struct gate_init *ginit,
+					  void __iomem *regs)
+{
+	const char *name __free(kfree) = clock_name_alloc(dev, ginit->name);
+	unsigned long flags = ginit->critical ? CLK_IS_CRITICAL : 0;
+	void __iomem *reg = regs + ginit->offset;
+	struct clk_hw *parent_hw;
+
+	if (!name)
+		return ERR_PTR(-ENOMEM);
+
+	/* Each gate clock's parent is one of the fixed rate clocks */
+	parent_hw = fixed_hw_find_by_rate(fixed_hws, ginit->parent_rate);
+	if (!parent_hw) {
+		dev_err(dev, "failed to find %lu parent\n", ginit->parent_rate);
+
+		return ERR_PTR(-EINVAL);
+	}
+
+	return devm_clk_hw_register_gate_parent_hw(dev, name, parent_hw, flags,
+						   reg, ginit->bit, 0, NULL);
+}
+
+static void reset_adev_id_free(void *data)
+{
+	struct auxiliary_device *adev = data;
+
+	ida_free(&reset_ids, adev->id);
+}
+
+/* Create the TC9564 reset auxiliary device; called by probe */
+static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *regs)
+{
+	struct tc9564_aux_data *aux_data;
+	struct auxiliary_device *adev;
+	int ret;
+	int id;
+
+	aux_data = devm_kzalloc_obj(dev, *aux_data);
+	if (!aux_data)
+		return -ENOMEM;
+	aux_data->regs = regs;
+
+	id = ida_alloc(&reset_ids, GFP_KERNEL);
+	if (id < 0)
+		return dev_err_probe(dev, id, "failed to get reset id\n");
+
+	ret = devm_add_action_or_reset(dev, reset_adev_id_free, adev);
+	if (ret)
+		return ret;
+
+	adev = __devm_auxiliary_device_create(dev, TC9564_CLK_MODNAME,
+					      TC9564_RESET_DEV_NAME,
+					      aux_data, id);
+
+	return adev ? 0 : -ENOMEM;
+}
+
+static int tc9564_clk_probe(struct platform_device *pdev)
+{
+	struct clk_hw_onecell_data *clock_data;
+	struct clk_hw *fixed_hws[FIXED_COUNT];
+	struct device *dev = &pdev->dev;
+	struct clk_hw *pll_hw;
+	void __iomem *regs;
+	struct clk_hw *hw;
+	int ret;
+	u32 i;
+
+	if (!dev_of_node(dev))
+		return dev_err_probe(dev, -EINVAL, "no devicetree node\n");
+
+	regs = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(regs))
+		return dev_err_probe(dev, PTR_ERR(regs),
+				     "failed to map registers\n");
+
+	/* Only the gate clocks are available to the "get" interface */
+	clock_data = devm_kzalloc_flex(dev, *clock_data, hws, GATE_COUNT);
+	if (!clock_data)
+		return -ENOMEM;
+	clock_data->num = GATE_COUNT;
+
+	pll_hw = pll_register(dev);
+	if (IS_ERR(pll_hw))
+		return dev_err_probe(dev, PTR_ERR(pll_hw),
+				     "failed to register PLL\n");
+
+	for (i = 0; i < FIXED_COUNT; i++) {
+		const struct fixed_init *finit = &fixed_init[i];
+
+		hw = fixed_clock_register(dev, pll_hw, finit);
+		if (IS_ERR(hw))
+			return dev_err_probe(dev, PTR_ERR(hw),
+					     "failed to register fixed %s\n",
+					     finit->name);
+		fixed_hws[i] = hw;
+	}
+
+	for (i = 0; i < GATE_COUNT; i++) {
+		const struct gate_init *ginit = &gate_init[i];
+
+		hw = gate_clock_register(dev, fixed_hws, ginit, regs);
+		if (IS_ERR(hw))
+			return dev_err_probe(dev, PTR_ERR(hw),
+					     "failed to register gate %s\n",
+					     ginit->name);
+		clock_data->hws[i] = hw;
+	}
+
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
+					  clock_data);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to add clock provider\n");
+
+	return tc9564_reset_auxdev_create(dev, regs);
+}
+
+static const struct of_device_id tc9564_clock_match[] = {
+	{ .compatible = "toshiba,tc9564-clock", },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, tc9564_clock_match);
+
+static struct platform_driver tc9564_clk_driver = {
+	.probe = tc9564_clk_probe,
+	.driver = {
+		.name = KBUILD_MODNAME,
+		.of_match_table = tc9564_clock_match,
+	},
+};
+module_platform_driver(tc9564_clk_driver);
+
+MODULE_DESCRIPTION("Toshiba TC9564 Clock Driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index c40e89cc57243..391d0ba79c96f 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -574,6 +574,7 @@ config TC9564_PCI
 	tristate "Toshiba TC9564 PCI function support"
 	depends on PCI_DYNAMIC_OF_NODES
 	depends on PCI_QUIRKS
+	imply COMMON_CLK_TC9564
 	default m
 	help
 	  This enables support for two PCI functions implemented by the
-- 
2.53.0

