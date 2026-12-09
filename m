Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825928;
	b=imdFaEqamUMABvVFn4p4dadKmQR4z9trLNAm5Yqu2gGlt7c7e9n9SbQ5t9mlFlsfX9wq
	 KzXyiC4mVl6e3hP1Jo/Kvi9hdt8Kwmqs8UOopBI1jKkR1xena2B0Z4jwZ+i7s8+em1l+4
	 N84WELYa6zolyw2cYjzOLccOe9pZwZP6tZYaF9TDy7Fy53KU7uowW3XomaBi+hbXa+R2T
	 /NHPnxOcYADhwIxcLql9EEQ4+8GUGYrBIP2kZc60wZNpV0kddSYaPHJf7hZPhhy3GKjRh
	 mOO51LReiU8JrlVc5VmtKMx5Terinc33bjT4V7Y1yg/r2JxcJULeyF3NiFjDl4xQL5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VsT4leZExnvPQWNeunTWnbUCXWTT7pKSIBb0q4gNmsM=;
	b=WNEL23bb3JfwMvJxetdJZbAdHrGO6wuW7yiCq0FibG+FTEBFpHDgJWdqOEHRdsieP2ID
	 7NDNq9t9H42Movz5D7i/trHyCIqI9wepNY4AGllKxmdoAvkb9QHweSHMXmR7i2KJgSXyY
	 XMm7Jp4u5GYflSEKABoW7TlkYU9fR5FD+Hkbe/PhvxvhDc4Xp0/d3/IfdJlQiy4UDEzgd
	 t19OTIta6Y+W/Z6+nrcf9X+yZ8mvYy4rpJOB7O88MA4yHoV9xhgzx0JZ2zFnIPgCbtJHB
	 A00ArqEMwJqiYWNVURbNsEWGvJAxGN2d+DRCKLRzeab7jriDhhhxaMX35SWtm7zMWFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=u43eQFn8;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC43606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC43606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=u43eQFn8
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-53ec2cc397aso500187b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796825926; x=1797430726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VsT4leZExnvPQWNeunTWnbUCXWTT7pKSIBb0q4gNmsM=;
        b=u43eQFn8crAuWVP9i1ZzFTrV8txBhF6Yib/M9Z3Inh4JLECl+zQAYEhdwcxPvrVxBh
         vbKrubJgS6iDmUs8nUUfaYsV9iyB5yv9/8M2tH2Xsj3HRNxZiZcenSKbPHVQw4m1WnpS
         duKuhAnXT19Gba2y3IB+KWh81KpbeTYsQXCuFE4dJa1V5BDfoKl0ZwN/cnaChtCr8xQW
         zvZdl5dszK8sV4txfA5rI1YONCvKAzxss2D5Z/Zkozd/R/nAMWE6MWsruJg9HOWNM35M
         i6wgd7Vryqik9ppqKD9mnNmY0pxovsEZFx6Md3WVD9XVyypxm+XaVylBSlbUWQo//Mpw
         WlaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825926; x=1797430726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VsT4leZExnvPQWNeunTWnbUCXWTT7pKSIBb0q4gNmsM=;
        b=AffzAIku0yArqCpVaAW/IVtP4AdlnLkxFeyGIDPjq4HuxfmYf52Mt10D9lNkkm0XwU
         fuZNaPs1nx28BRYksdDCm3ND22KqLHhCSdZI8LLNAA/UhQRrHtzDahrxCFW5dlAGQent
         dExT+kx8ImKg3aUeOranlCDKlMmUWRBx7FmdNygrV2zb47198We8maa8I2gMgnrl3wKY
         mS/VZIQ84u7xzHfLJItssJTrg4tzKVxuccKUlRno5wPjf/IFMrJWSNZSMMA+BX3rEB9w
         dRSZotnVet/tRSmMcKoocrumJqKJjOPKR2mRvLDZq2mdRlu3Q+SzPbpSsIP3p+Sm2z/q
         OnJw==
X-Forwarded-Encrypted: i=1; AL+hErF+4CcmmzaNl3zpZRyCSb6pLuzwwzsT99rtpXEbwy1nIMo/qr7+CvMqHKp2vWK4YJ2X0cO1s1YGZd3PWZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X2ByzPswlXF18sojraL+jGk3gmlebN0f8TG8xfI1+OyQgrc9O
	gdN9nIC/RniZmRePnsQgJe5EJU/1GDofbYBb/gyibedcbtYl57Nj8LwvtAHg4asl6ho=
X-Gm-Gg: AZFdTZcAloRV3RXgTO6Bu3+xipLpFoCiaVlqLXF7toqyRLNOIyAwHOweSrfhod7+nl8
	GNpCaDR1GK+0ULcTq7lMWmAQYSs0ruaF5I6o7OG5Nx2tP2H1hOln2iaUJq55q46ZbNM9Evus9dq
	5cPJ5VgBnv07zRjjgjle9MstkvEXcvDpEuwh3y7ia7QM0jEIkyRK567+2T2eh22m5PGOZS5LUZa
	9Rz03VXR/KfLqpnQTYsXR7qeLo+34Sc4ZFXWKYpvntHXvD3yF30H7Hp4oC02YWPUu56jav0KAfu
	5TeBbu7vo/U9ZB0l9D3w4V46pvtcP6A+bH8LczWq/VHuiuvXE6UXYTqNmMZtYR73L57o4e8Jtuo
	qmpHuqklw/kO9twZ/eD6yE0UNXx4EJZ9LBODAXdhQXltVL9kGWhUdlCD22OvS5qv+Rghso1Ii6Z
	wTSsKWMOE+hRuyO9Fi8pwGr4bq8/WyFSSMfUt+dkevcfmGLuQeAmeGhX2IOybDTtQn20AP3Lojp
	TPvqZYZTh2KbC6yUiE2k/84gVF9i1q5YQljxLaE10uGPDIJaEA6Q8uycM5CxubJsfmSqnn9ffRv
	cE82ukkaDBw3GzbYZgbgxNABGbw5VN28LMmm
X-Received: by 2002:a05:6808:3c47:b0:53b:30cf:ba6e with SMTP id 5614622812f47-57f93b4c319mr2406787b6e.1.1796825926488;
        Wed, 09 Dec 2026 06:18:46 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2039032fac.12.2026.12.09.06.18.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:18:46 -0800 (PST)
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
Subject: [PATCH v7 2/4] reset: toshiba: introduce a TC9564 reset driver
Date: Wed,  9 Dec 2026 08:18:35 -0600
Message-ID: <20261209141839.1235590-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209141839.1235590-1-elder@riscstar.com>
References: <20261209141839.1235590-1-elder@riscstar.com>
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

Define a new auxiliary device driver that manages resets implemented
by the Toshiba TC9564 SoC.  The TC9564 clock driver will create the
reset device, which will bind to this driver.

The reset controller uses two registers to control a set of 13 resets
that can be asserted or deasserted.  Only a subset of the resets can
currently be managed.

The MMIO region containing the two control registers is mapped by
the clock controller driver, and passed via the auxiliary device's
platform data.

Some common definitions are added to <linux/soc/qcom/tc9563.h> to
specify the interface between the clock and reset drivers.

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v7: - No longer leak clock reference if crystal rate is wrong
    - Now pass the ID to the "devm" cleanup routine rather than an

 MAINTAINERS                     |   1 +
 drivers/reset/Kconfig           |   8 ++
 drivers/reset/Makefile          |   1 +
 drivers/reset/reset-tc9564.c    | 165 ++++++++++++++++++++++++++++++++
 include/linux/soc/qcom/tc9563.h |   9 ++
 5 files changed, 184 insertions(+)
 create mode 100644 drivers/reset/reset-tc9564.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 7fbe970eb8bff..23f9afcb5fe7c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28897,6 +28897,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
 S:	Maintained
+F:	drivers/reset/reset-tc9564.c
 F:	include/dt-bindings/reset/toshiba,tc9564.h
 
 TOSHIBA WMI HOTKEYS DRIVER
diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index 673bca1e594e0..f8ef663ac5b79 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -369,6 +369,14 @@ config RESET_SUNXI
 	help
 	  This enables the reset driver for Allwinner SoCs.
 
+config RESET_TC9564
+	tristate "Toshiba TC9564 reset controller driver"
+	select AUXILIARY_BUS
+	help
+	  This enables support for the reset controller embedded in the
+	  Toshiba TC9564 SoC.  The device is created by the TC9564 clock
+	  controller driver as an auxiliary device.
+
 config RESET_TENSTORRENT_ATLANTIS
 	tristate "Tenstorrent atlantis reset driver"
 	depends on ARCH_TENSTORRENT || COMPILE_TEST
diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
index 2fe527a7be8e1..2144095c14b3d 100644
--- a/drivers/reset/Makefile
+++ b/drivers/reset/Makefile
@@ -47,6 +47,7 @@ obj-$(CONFIG_RESET_SKY1_AUDSS) += reset-sky1-audss.o
 obj-$(CONFIG_RESET_SOCFPGA) += reset-socfpga.o
 obj-$(CONFIG_RESET_SUNPLUS) += reset-sunplus.o
 obj-$(CONFIG_RESET_SUNXI) += reset-sunxi.o
+obj-$(CONFIG_RESET_TC9564) += reset-tc9564.o
 obj-$(CONFIG_RESET_TENSTORRENT_ATLANTIS) += reset-tenstorrent-atlantis.o
 obj-$(CONFIG_RESET_TH1520) += reset-th1520.o
 obj-$(CONFIG_RESET_TI_SCI) += reset-ti-sci.o
diff --git a/drivers/reset/reset-tc9564.c b/drivers/reset/reset-tc9564.c
new file mode 100644
index 0000000000000..3a2b7770a2e2b
--- /dev/null
+++ b/drivers/reset/reset-tc9564.c
@@ -0,0 +1,165 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bits.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/reset-controller.h>
+#include <linux/slab.h>
+#include <linux/soc/qcom/tc9563.h>
+
+#include <dt-bindings/reset/toshiba,tc9564.h>
+
+/*
+ * Two registers implement the bits that control whether our resets are
+ * asserted.  These offsets are relative to the mapped memory passed
+ * as platform data from the TC9564 clock driver.
+ */
+#define RESET0_OFFSET	0x4
+#define RESET1_OFFSET	0xc
+
+struct tc9564_reset {
+	void __iomem *regs;	/* Mapped registers base address */
+	spinlock_t lock;	/* Protects register updates */
+	struct reset_controller_dev rcdev;
+};
+
+struct reset_init {
+	u16 offset;		/* Control register offset (0x4 or 0xc) */
+	u16 bit;		/* Bit in the control register (0-31) */
+};
+
+static const struct reset_init reset_init[] = {
+	[TC9564_RST_MAC0_MAC] = {
+		.offset = RESET0_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_RST_MSIGEN] = {
+		.offset = RESET0_OFFSET,
+		.bit = 18,
+	},
+	[TC9564_RST_MAC0_PMA] = {
+		.offset = RESET0_OFFSET,
+		.bit = 30,
+	},
+	[TC9564_RST_MAC0_XPCS] = {
+		.offset = RESET0_OFFSET,
+		.bit = 31,
+	},
+	[TC9564_RST_MAC1_MAC] = {
+		.offset = RESET1_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_RST_MAC1_PMA] = {
+		.offset = RESET1_OFFSET,
+		.bit = 30,
+	},
+	[TC9564_RST_MAC1_XPCS] = {
+		.offset = RESET1_OFFSET,
+		.bit = 31,
+	},
+};
+#define RESET_COUNT	ARRAY_SIZE(reset_init)
+
+static int reset_update(struct reset_controller_dev *rcdev,
+			unsigned long id, bool assert)
+{
+	struct tc9564_reset *reset = dev_get_drvdata(rcdev->dev);
+	const struct reset_init *init = &reset_init[id];
+	void __iomem *reg = reset->regs + init->offset;
+	u32 mask = BIT(init->bit);
+	u32 val;
+
+	guard(spinlock_irqsave)(&reset->lock);
+
+	val = readl(reg);
+	if (assert)
+		val |= mask;
+	else
+		val &= ~mask;
+	writel(val, reg);
+	(void)readl(reg);	/* Ensure the write has reached its target */
+
+	return 0;
+}
+
+static int reset_assert(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	return reset_update(rcdev, id, true);
+}
+
+static int reset_deassert(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	return reset_update(rcdev, id, false);
+}
+
+static int reset_status(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	struct tc9564_reset *reset = dev_get_drvdata(rcdev->dev);
+	const struct reset_init *init = &reset_init[id];
+	void __iomem *reg = reset->regs + init->offset;
+
+	return readl(reg) & BIT(init->bit) ? 1 : 0;
+}
+
+static const struct reset_control_ops reset_control_ops = {
+	.assert = reset_assert,
+	.deassert = reset_deassert,
+	.status = reset_status,
+};
+
+static int tc9564_reset_probe(struct auxiliary_device *adev,
+			      const struct auxiliary_device_id *id)
+{
+	struct reset_controller_dev *rcdev;
+	struct tc9564_aux_data *aux_data;
+	struct device *dev = &adev->dev;
+	struct tc9564_reset *reset;
+	int ret;
+
+	aux_data = dev_get_platdata(dev);
+	if (!aux_data)
+		return dev_err_probe(dev, -EINVAL, "no register pointer\n");
+
+	reset = devm_kzalloc_obj(dev, *reset);
+	if (!reset)
+		return -ENOMEM;
+
+	reset->regs = aux_data->regs;
+	spin_lock_init(&reset->lock);
+
+	/* This needs to be set before registering */
+	dev_set_drvdata(dev, reset);
+
+	rcdev = &reset->rcdev;
+	rcdev->ops = &reset_control_ops;
+	rcdev->owner = THIS_MODULE;
+	rcdev->dev = dev;
+	rcdev->of_node = dev_of_node(dev);
+	rcdev->nr_resets = RESET_COUNT;
+
+	ret = devm_reset_controller_register(dev, rcdev);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to register reset controller\n");
+	return 0;
+}
+
+static const struct auxiliary_device_id tc9564_reset_ids[] = {
+	{ TC9564_CLK_MODNAME "." TC9564_RESET_DEV_NAME },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, tc9564_reset_ids);
+
+static struct auxiliary_driver tc9564_reset_driver = {
+	.probe = tc9564_reset_probe,
+	.id_table = tc9564_reset_ids,
+};
+module_auxiliary_driver(tc9564_reset_driver);
+
+MODULE_DESCRIPTION("Toshiba TC9564 Reset Driver");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/soc/qcom/tc9563.h b/include/linux/soc/qcom/tc9563.h
index 086f37a40d801..f778ce9ae2e7c 100644
--- a/include/linux/soc/qcom/tc9563.h
+++ b/include/linux/soc/qcom/tc9563.h
@@ -16,4 +16,13 @@
 #define TC9563_GPIO_CONFIG		TC9563_GPIO_EN0_OFFSET
 #define TC9563_RESET_GPIO		TC9563_GPIO_OUT0_OFFSET
 
+/* Name of the clock driver and the reset auxiliary device it creates */
+#define TC9564_CLK_MODNAME	"clk_tc9564"
+#define TC9564_RESET_DEV_NAME	"tc9564-reset"
+
+/* Platform data passed to the TC9564 reset auxiliary driver */
+struct tc9564_aux_data {
+	void __iomem *regs;
+};
+
 #endif /* __QCOM_TC9563_H */
-- 
2.53.0

