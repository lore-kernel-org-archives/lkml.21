Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820512;
	b=s7MjCz7R3tY+Yp+Ce+/Ds5ljUoREOhK4NvIQPfX2+zOaRID24EVROwcQVJHTpJR5hmFH
	 VRbBw3najFwbN5CC8hgLIgH19oHcYSDPlW6FG1VJvStCdmosLbXvnhqHOoaJEshSTxYH5
	 f0iBlyOs6dPJlbu1xrdqmx7w8Jh7MgN4tRU8Cimu7ImTCTxPvU2yFFHIsQOVOz9WjwK65
	 muA67C5La9WybiTawetKa1fuabucGyNfX6chHEdZv/dTiwbAJlX+JLw+lxmh5RN0hiwEd
	 cDzX6616fX533hvf0rGgL/NrK8TIpTY9/Gf1xWlTDE+gXce/00xdbq2VJBJlkchSQyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1ISXVGIaDaFxP/W/e5R82qqJBI8rKhmiQJamoLcR2XY=;
	b=u1dqLiH/zxM9owxHGuCmGbsSW8SYWdUfTCW/wTT6xBgk5h57pVHsLZjleZA7RXnCtFSs
	 g1ta2iqHYniH28a7Ht1rmAOVGPwvaeU0q/03QYm+Z6OeNel4RGWvLSTzmhM9SClXEaSSq
	 nZUpmVU6IloBZMx1sp7w96p2xX6GaQkSenCgRKfS4HXT0Z5PuuJAH7bogLCqhf65AQBVn
	 J4BjsDPXqPCR9HRuKb3VH3qXg7eLZDlxf2vhYvHuI9rRFXMpA4ZP4cazjnZjz0Y+iDiYN
	 ppmh4kR6Bjc+PEkcnPhlKDcaDbUQQtAzR1LPZo0wicEax8jNX/8lk+U+pR0ki9lMxAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFpkgqcw;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69841606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69841606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFpkgqcw
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so548774a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820511; x=1797425311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ISXVGIaDaFxP/W/e5R82qqJBI8rKhmiQJamoLcR2XY=;
        b=yFpkgqcwA6dfALA0pmIuonfh3rOwnU9cvIqODJIFbFOmxazySFa+NsHRzj5iYShCKz
         Qb2KdHcQ5jdeDsuUgPZNiJ2kSU2YmyMUA2Ww6a2kSr0jggGGP4iOi70qJ/IMg2hVUJOs
         rJ8MHClR+T1IsGC5ekDebhblHezqlIQtWet0fv574pLGlA+CxlwUlMGXYlNknY+M19e7
         NjQrOYaOlVXdmGX8Q9s/rtUg3MKqKwdsZ32j25/rbOqdi5gfZp0YUkfWZLMmpDmiOO4x
         ZqFnLwf460s5WcSFVYhKydRhOObMXR2DFpsckwLUKQYwoh73KDlbivLleF5+4iFx+PYx
         gwdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820511; x=1797425311;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ISXVGIaDaFxP/W/e5R82qqJBI8rKhmiQJamoLcR2XY=;
        b=LFFI/H3qPBozg3u++bKkWSxSC1V2DP+EtWyNuAxcLeQLUq5zZNNuckJgU91g8Hqnih
         2NOjD1s4twKDFGx3SlyAQZO+0q29LXH0dTu6xeXm+KZwPfrYXUwpxXesE5kNcTXGIWZG
         2ReX0QB+Za3Vzu5MqtNcNeA0y97V5x95u8HbMHr7fqShKh+zfRE0nfhROGxn6XTiGMww
         IltT5qzqBdHWv/WQMFFGIOVrCrzitwH5SB1gMyPoKhs2jVhCPLAw9MGPi0iAEd0I7Is0
         tTYVMSuMvIoZ2Ljz82OC8rkmUa2fb4hk7Lhzr5HlF37hj4b+j/8ongZQOphuLzRHaGHg
         6n+Q==
X-Forwarded-Encrypted: i=1; AL+hErHwhNx9BDsuWugIwRl2+8eXFdcGPjr9IM4mhAzu9A8xBp3jXrxarp5shl7YHgmrwhTKjGoTB51ENVzZg2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0LvRZKUwM2CSzTjbCC0S0Yrd8nypP1UGd5ZJPjf4NZoJZNz3H
	uvGJsU8L8k0aoKiCleeAeW5+8rEM2YVQasfC5U067/7abLywk8UETGZi
X-Gm-Gg: AZFdTZeEHzQsgttGvtI5Q+u1Hy2bcsJxkzOvg/Mn7p1BqMHHwoZrSbYCAz8VfPXpc4F
	y4PRehqm39NM1gHaq0ja9fShB9/gS3wgPOkqtbtwE5rqjFCHorG4Cng7mp1PH1WUVHHIi0UbI9U
	b9DOp6h9Qm9ap+Y79dF+hSiyGjKbd8uTAMRMi3dF15Bz1py5f9p99oL3WVgPQgT/1oWBxSt/Kqu
	JckMGT6gVhRD+Q5o//T4MUyaKERAJ5GTz5el5iN7ZVQLkUumsCnT0Focjk1ZqiLeegwXaz90Mqr
	Ul/uXKklXJJ/+m2KRwc/SqjYGRNCEcH8QFaqFUGhC6IcBsGydT87e6OCfboM1vcEzxSE8CYfulj
	vVWa1UWgQ6Hi+J3jM+swV1gQ0jAOA/sc0VKMqiSNUe6dgrPEDQNQJkpv2pG54I4BOxp9VDYyur6
	FZM/sLr5rTUeny944uBQCvbIRmf6La65jqp5W39hW/gIfsElZEEfP7Zgo8AynQSuCDWXcNFAYqI
	ftmoX10y3WqeHaUm6ctxV3fsfhryfAhC+KumddzyH7trxPDaJyhNcFEHOdCyvPN7ZNVIamA9a+I
	XfCYMmTvaenBttFY6dkEzx4c7r4NNz3FK+mM93I74Q==
X-Received: by 2002:a17:90a:51e6:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3b86f3130fbmr2223988a91.28.1796820510661;
        Wed, 09 Dec 2026 04:48:30 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.136.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8845fa45bsm2133808a91.7.2026.12.09.04.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:48:30 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Linus Walleij <linusw@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	mfd@lists.linux.dev,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] mfd: airoha: add EN7581 GPIO system controller driver
Date: Wed,  9 Dec 2026 20:48:17 +0800
Message-ID: <20261209124817.322096-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The EN7581 GPIO system controller is described as a generic syscon.
The pinctrl, PWM and MDIO children fetch their shared regmap from the
parent DT node. Child probe order therefore determines which driver
creates the regmap.

The pinctrl driver calls device_node_to_regmap() on its parent node.
The IRQ core holds the raw interrupt descriptor lock and then calls
the GPIO irq_chip callbacks. Those callbacks use regmap update, clear
and write helpers, so the access path is:

  raw desc->lock
    -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
      -> regmap helpers
        -> generic syscon regmap lock

The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
regmap only in the pinctrl probe is not robust: any child can create
the generic regmap first, in which case of_syscon_register_regmap()
fails with -EEXIST.

Add a dedicated provider driver registered at subsys_initcall level so
it probes before the OF platform children. It creates one MMIO regmap
with .fast_io and .use_raw_spinlock set, publishes it for the parent
node, and lets pinctrl, PWM and MDIO all consume the same atomic-safe
map regardless of probe order.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/Kconfig                     | 12 ++++
 drivers/mfd/Makefile                    |  1 +
 drivers/mfd/airoha-en7581-gpio-sysctl.c | 83 +++++++++++++++++++++++++
 3 files changed, 96 insertions(+)
 create mode 100644 drivers/mfd/airoha-en7581-gpio-sysctl.c

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c155f0..3db1e379d85d 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -11,6 +11,18 @@ config MFD_CORE
 	select IRQ_DOMAIN
 	default n
 
+config MFD_AIROHA_EN7581
+	bool "Airoha EN7581 GPIO system controller"
+	depends on OF && (ARCH_AIROHA || COMPILE_TEST)
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARCH_AIROHA
+	help
+	  Register the EN7581 GPIO system controller as a regmap provider
+	  before the pinctrl, PWM and MDIO child devices probe. The shared
+	  regmap uses a raw spinlock so it can also be reached from GPIO
+	  interrupt callbacks on PREEMPT_RT kernels.
+
 config MFD_CS5535
 	tristate "AMD CS5535 and CS5536 southbridge core functions"
 	select MFD_CORE
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index f8101d2a9ce9..9579d0bd720f 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_MFD_88PM860X)	+= 88pm860x.o
 obj-$(CONFIG_MFD_88PM800)	+= 88pm800.o 88pm80x.o
 obj-$(CONFIG_MFD_88PM805)	+= 88pm805.o 88pm80x.o
 obj-$(CONFIG_MFD_88PM886_PMIC)	+= 88pm886.o
+obj-$(CONFIG_MFD_AIROHA_EN7581)	+= airoha-en7581-gpio-sysctl.o
 obj-$(CONFIG_MFD_ACT8945A)	+= act8945a.o
 obj-$(CONFIG_MFD_SM501)		+= sm501.o
 obj-$(CONFIG_ARCH_BCM2835)	+= bcm2835-pm.o
diff --git a/drivers/mfd/airoha-en7581-gpio-sysctl.c b/drivers/mfd/airoha-en7581-gpio-sysctl.c
new file mode 100644
index 000000000000..ce457e49ac5d
--- /dev/null
+++ b/drivers/mfd/airoha-en7581-gpio-sysctl.c
@@ -0,0 +1,83 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Airoha EN7581 GPIO system controller
+ *
+ * Copyright (C) 2026 ShanShanZhang <shanshanzhang711@gmail.com>
+ */
+
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/mfd/syscon.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/resource.h>
+
+#define AIROHA_EN7581_GPIO_SYSCTL_SIZE	0xc0
+
+static const struct regmap_config airoha_en7581_regmap_base_config = {
+	.name = "airoha-gpio-sysctl",
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = AIROHA_EN7581_GPIO_SYSCTL_SIZE - 4,
+	.fast_io = true,
+	.use_raw_spinlock = true,
+};
+
+static int airoha_en7581_gpio_sysctl_probe(struct platform_device *pdev)
+{
+	const struct resource *res;
+	struct regmap *regmap;
+	void __iomem *base;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	base = devm_ioremap_resource(&pdev->dev, res);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	if (resource_size(res) != AIROHA_EN7581_GPIO_SYSCTL_SIZE)
+		return -EINVAL;
+
+	regmap = devm_regmap_init_mmio(&pdev->dev, base,
+				       &airoha_en7581_regmap_base_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	/*
+	 * The pinctrl, PWM and MDIO children all fetch the parent regmap.
+	 * Registering it here makes the lock type independent of child probe
+	 * order and lets the GPIO interrupt callbacks run on PREEMPT_RT.
+	 */
+	return of_syscon_register_regmap(pdev->dev.of_node, regmap);
+}
+
+static const struct of_device_id airoha_en7581_gpio_sysctl_of_match[] = {
+	{ .compatible = "airoha,en7581-gpio-sysctl" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, airoha_en7581_gpio_sysctl_of_match);
+
+static struct platform_driver airoha_en7581_gpio_sysctl_driver = {
+	.probe = airoha_en7581_gpio_sysctl_probe,
+	.driver = {
+		.name = "airoha-en7581-gpio-sysctl",
+		.of_match_table = airoha_en7581_gpio_sysctl_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+
+static int __init airoha_en7581_gpio_sysctl_init(void)
+{
+	return platform_driver_register(&airoha_en7581_gpio_sysctl_driver);
+}
+subsys_initcall(airoha_en7581_gpio_sysctl_init);
+
+/*
+ * Register before OF platform device creation so the parent is probed before
+ * the DT-populated children.
+ */
+MODULE_DESCRIPTION("Airoha EN7581 GPIO system controller");
+MODULE_AUTHOR("ShanShanZhang <shanshanzhang711@gmail.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0

