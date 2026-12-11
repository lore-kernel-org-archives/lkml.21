Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966263;
	b=CqhsLGeWBZfk1vJoKXwiCSpbCLJGb/ISpScUiue4SlawlCQ1Gbco/neMxgWnxXSiKHC6
	 CQ5e6EYmSNiMrfYfQG0ah6O7FwTccxlJGI8RVkke0jksWMTRS+/b/1CzBzK4Siob+Gu6a
	 dbw4ZwlUE/ZsQEdHHc5eXYAR2okRfnMWBfHZPUCYmZHxW1PiUuok+aq8qBLzURNXC+MbC
	 3IOd9HLcFpDijaBNrhoLwFINjj+KTpf4OLPF7Y8jzkegzCr0si4Y8+zL4N+TUDP1YbPfW
	 5TqlxoqaMf623tBQcAiwZoGR2/8jMntiv/ZYOAllX34DGvD/UIRXO6h3ccHMQff8ebA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rLeMlzLUyH1B0BgIZOnGAvIKwFQpe46q6zRlnLQ0cXM=;
	b=cnSzIY2UEikntf2TymvfjB5PHLWxIlH7JE8zsnyq9FTv3T+llmPLRSj0YyfBjOipDJx+
	 eyOWTZR8zUjJBgmMIp8qhpYs/PgvzdZ04Qn0039fL2bVSe9XSOUqDld2Fs26Gxivt1/h/
	 d3VIyoagh8CutacAoHRw56oytR4K0UOIWUZM5FtbRrWScWpLsXOSB00be88Naaymt4DYB
	 oAgEiUlpoBwA8VV1IWt4YE5lYW4qmSdkM4epNuHwzRzUK5s5azoc0jbzUgkBJwS7Owv13
	 6xHIvxKum52B2mCA4qtk0FTL2tT91MTWVuR8kVECXlHv0po9V1+ACd6KxNkcwbIuQig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S22rexVv;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9169F606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9169F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S22rexVv
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so161299eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796966262; x=1797571062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rLeMlzLUyH1B0BgIZOnGAvIKwFQpe46q6zRlnLQ0cXM=;
        b=S22rexVvVsFzULPtPSUq+PJPbpCwrBc2K2D/rmEwJMJqjwpSkntAGYe6X5vKQrVI4C
         fjlf9bfz+FlD9SY94nArVWUBZFtfhYcSaiMMhvxD3UY8krurw/VjV7IB/rqAY+Udr/Mi
         Wbq51H8/KgBH8qL+UgFBPxUR2jEGPcZF/7oGy2tmlfJFsQqnWSB6vilZKn9Z14o1+7dP
         97MCShwIykSgGO+xZNSSbDkAPqmzWs6fxQ5yFSkgKl+aqNuoijDevdd62xfcOwH1cg6F
         GVp/z80M8dTCF7DmLEv5VCBLRQsiLfV9qWAaRbC7ijYCkydUgIk9KLyCBwELpuqqmB9U
         Oj5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966262; x=1797571062;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rLeMlzLUyH1B0BgIZOnGAvIKwFQpe46q6zRlnLQ0cXM=;
        b=YzAgHLhpMjDmqnpYWHdV3HjGkgve0HAjUgqQ+Vum9vtS++De5t5DoLs9cIdoW0G7dz
         v+rbdD+Z+46RQZoO4RlOQr2HOyMDq2qrapk9zjNrrimK3RmzvlkYd/MblgTntFjzei+s
         Q0zSWg++itvXRN1SEvktniXqmir0PfzZPYD6T0wUfdYE7Vo676rOmrk3sqva+wZe4cM4
         SqamVg3bNy0XMhi9WIBa8rTDZ8jyGhiwm8eSqPkhlH8izznqLCIxuB/gPz2JY41vY3yD
         wYqFC0kdj18hK5g/zRtxmycpf/pc1QpkghoOLc2qOySJkKK/4KHjxcI8G7p/2XED769w
         sQiQ==
X-Forwarded-Encrypted: i=1; AL+hErGLRoUuOZP24K8OET0+/UxwJfmgdRayFXIrSwFg63/pbbljYepeuRe3uCsDzcWdOj5ntKklxqhBX7BxgQg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Veqqm/8hmXY80p7OVDOeRiEVhNIq2NGL5/f0QHc3xcVfT1ha1
	jyjyv0Rrem+ecs8NmwEgf+SqB8/Qkc2LVbswooUelQ/ELOC1/vhuO+Sx
X-Gm-Gg: AZFdTZdTviHnN0AVe1IJF0to/cE/OO6Cbo10M3ym0O9FvWfm0bgiNI/FeawdrKb+BS9
	piEPcCVpSV38Oq50X443Sxkg8seXju1be6cuRYvZpJ+Fw3Fv5YZ0cxBaYAqX+3+1yVJyf3IPkow
	GeesSIFfKOmYgYvR5cNRnMtaFkuEZhZTkBfruSeFBnyhvgKd5wbBKfjKAFsQj3F3BMdAbErlyP7
	5aOYXcf+qJJh+VNDnKIjRRKd9RSejvihod2wXIEI8cdOodvniV34C5P91me2CWvrA76aNZs5LEQ
	1dllm8y+w6jG++D4n2Jskdp09g/wrNl63qC+iLH4HVGKhZ7jhZPkw85YCcPZr4LFrAc4TIRad+D
	h8NoV1/XouI3SVfqlpHS+wWQGHVKMGUm0AaRk+zo19ugPuj6JUgomB5hM4TwcQhvVuJCm7WgLd6
	WW+GXsJJd1w2abKJEleC89Lo20rFv3RChQdfjEBPis9gq9gXn0fbExUVd7UYikrR1o7Xt1FtjZJ
	6qZ4+5hqqEJ+1Lxa1OvMp71xKr5d9SQiPdP0T42VTogpXaquKIpV5giHLZcmQwEu19xdDie/Kye
	OqNG2dnfyP0foydd3QRc2kqrhyFUxJsQ+ss/TJPpLzpTv0JxB9xcVH4ihzp/PLxo9JzQl1ZEqyA
	Uq3uKZ/lPVFVDbhXQ0Gh5p+/3As20pQ==
X-Received: by 2002:a05:701b:4203:20b0:1b5:49da:b969 with SMTP id a92af1059eb24-1b614e06fbbmr1445234c88.36.1796966261451;
        Thu, 10 Dec 2026 21:17:41 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-46-137-213-216.ap-southeast-1.compute.amazonaws.com. [46.137.213.216])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941210sm2221900c88.2.2026.12.10.21.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:17:41 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodms.org>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	stable@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Fri, 11 Dec 2026 13:17:29 +0800
Message-ID: <20261211051729.542007-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210074442.386124-1-shanshanzhang711@gmail.com>
References: <20261210074442.386124-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The EN7581 GPIO system controller is described as a generic syscon.
The pinctrl and PWM children fetch their shared regmap from the parent
DT node. Child probe order therefore determines which driver creates
the regmap.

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
the generic regmap first, in which case
of_syscon_register_regmap() fails with -EEXIST.

Add a dedicated SoC provider driver and register a raw-spinlock regmap
before the pinctrl and PWM platform drivers probe. Force its probe to
be synchronous and select it from the EN7581 pinctrl so disabling the
provider cannot silently restore the broken generic map. Restrict the
driver to ARM64 Airoha platforms to avoid enabling it for unrelated
32-bit Airoha SoCs.

Keep the generic syscon DT ABI by accepting any reg window of at least
one 32-bit register and deriving max_register from its actual size
instead of requiring exactly 0xc0 bytes.

Cc: stable@vger.kernel.org
Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v3:
- Accept DT reg windows other than 0xc0 bytes and derive max_register
  from the actual resource size.
- Move the regmap-only provider to drivers/soc/airoha/.
- Add HAS_IOMEM to the selected EN7581 pinctrl dependency.
- Include linux/ioport.h directly.

Link: https://lore.kernel.org/all/20261210074442.386124-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-260471@kernel.org/
---
 drivers/pinctrl/airoha/Kconfig                |  2 +
 drivers/soc/Kconfig                           |  1 +
 drivers/soc/Makefile                          |  1 +
 drivers/soc/airoha/Kconfig                    | 13 +++
 drivers/soc/airoha/Makefile                   |  3 +
 .../soc/airoha/airoha-en7581-gpio-sysctl.c    | 87 +++++++++++++++++++
 6 files changed, 107 insertions(+)
 create mode 100644 drivers/soc/airoha/Kconfig
 create mode 100644 drivers/soc/airoha/Makefile
 create mode 100644 drivers/soc/airoha/airoha-en7581-gpio-sysctl.c

diff --git a/drivers/pinctrl/airoha/Kconfig b/drivers/pinctrl/airoha/Kconfig
index 0f0986c81219..172678e65d9f 100644
--- a/drivers/pinctrl/airoha/Kconfig
+++ b/drivers/pinctrl/airoha/Kconfig
@@ -33,7 +33,9 @@ config PINCTRL_AIROHA_AN7563
 config PINCTRL_AIROHA_AN7581
 	tristate "AN7581 pinctrl"
 	depends on ARM64 || COMPILE_TEST
+	depends on HAS_IOMEM
 	depends on PINCTRL_AIROHA
+	select AIROHA_EN7581_SYSCTL
 	help
 	  Say yes here to support pin controller and gpio driver
 	  on Airoha AN7581, AN7566, AN7551 and other compatible SoCs.
diff --git a/drivers/soc/Kconfig b/drivers/soc/Kconfig
index 483cbdcae153..5bf95fb61972 100644
--- a/drivers/soc/Kconfig
+++ b/drivers/soc/Kconfig
@@ -2,6 +2,7 @@
 menu "SOC (System On Chip) specific Drivers"
 
 source "drivers/soc/amlogic/Kconfig"
+source "drivers/soc/airoha/Kconfig"
 source "drivers/soc/apple/Kconfig"
 source "drivers/soc/aspeed/Kconfig"
 source "drivers/soc/atmel/Kconfig"
diff --git a/drivers/soc/Makefile b/drivers/soc/Makefile
index 5a3efd68355c..af315899dfed 100644
--- a/drivers/soc/Makefile
+++ b/drivers/soc/Makefile
@@ -4,6 +4,7 @@
 #
 
 obj-y				+= apple/
+obj-y				+= airoha/
 obj-y				+= aspeed/
 obj-$(CONFIG_ARCH_AT91)		+= atmel/
 obj-y				+= bcm/
diff --git a/drivers/soc/airoha/Kconfig b/drivers/soc/airoha/Kconfig
new file mode 100644
index 000000000000..587f805026fa
--- /dev/null
+++ b/drivers/soc/airoha/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config AIROHA_EN7581_SYSCTL
+	bool "Airoha EN7581 GPIO system controller"
+	depends on OF && HAS_IOMEM && ((ARM64 && ARCH_AIROHA) || COMPILE_TEST)
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARM64 && ARCH_AIROHA
+	help
+	  Register the EN7581 GPIO system controller as a regmap provider
+	  before the pinctrl and PWM child drivers probe. The shared regmap
+	  uses a raw spinlock so it can also be reached from GPIO interrupt
+	  callbacks on PREEMPT_RT kernels.
diff --git a/drivers/soc/airoha/Makefile b/drivers/soc/airoha/Makefile
new file mode 100644
index 000000000000..2173aa01d0ff
--- /dev/null
+++ b/drivers/soc/airoha/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0
+
+obj-$(CONFIG_AIROHA_EN7581_SYSCTL) += airoha-en7581-gpio-sysctl.o
diff --git a/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c
new file mode 100644
index 000000000000..0223d2c28b3e
--- /dev/null
+++ b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Airoha EN7581 GPIO system controller
+ *
+ * Copyright (C) 2026 ShanShanZhang <shanshanzhang711@gmail.com>
+ */
+
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+static int airoha_en7581_gpio_sysctl_probe(struct platform_device *pdev)
+{
+	const struct resource *res;
+	struct regmap *regmap;
+	void __iomem *base;
+	resource_size_t size;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -EINVAL;
+
+	size = resource_size(res);
+	if (size < sizeof(u32))
+		return -EINVAL;
+
+	base = devm_ioremap_resource(&pdev->dev, res);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	const struct regmap_config config = {
+		.name = "airoha-gpio-sysctl",
+		.reg_bits = 32,
+		.reg_stride = 4,
+		.val_bits = 32,
+		.max_register = size - sizeof(u32),
+		.max_register_is_0 = size == sizeof(u32),
+		.fast_io = true,
+		.use_raw_spinlock = true,
+	};
+
+	regmap = devm_regmap_init_mmio(&pdev->dev, base, &config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	/*
+	 * The pinctrl and PWM children fetch the parent regmap. Registering
+	 * it here makes the lock type independent of child probe order and
+	 * lets the GPIO interrupt callbacks run on PREEMPT_RT.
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
+		.probe_type = PROBE_FORCE_SYNCHRONOUS,
+		.of_match_table = airoha_en7581_gpio_sysctl_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+
+/*
+ * Register before the pinctrl and PWM platform drivers probe. The forced
+ * synchronous probe type keeps the provider ahead of any child that can
+ * create a generic regmap for the same node.
+ */
+static int __init airoha_en7581_gpio_sysctl_init(void)
+{
+	return platform_driver_register(&airoha_en7581_gpio_sysctl_driver);
+}
+subsys_initcall(airoha_en7581_gpio_sysctl_init);
+
+MODULE_DESCRIPTION("Airoha EN7581 GPIO system controller");
+MODULE_AUTHOR("ShanShanZhang <shanshanzhang711@gmail.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0

