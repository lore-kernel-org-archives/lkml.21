Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796414374;
	b=VoYFB64z+jvBzZkhzLw1gemeUkCjbUMQCM7qM5VtH7HEKCR9vCxT4xvKyBHL+LheZXlw
	 SY15Yrj4CLqfXJp0AB+v/cq4PDMhoWRV/lz6PGba14C8eGyB3E+xWcrc00EhV9PTkEs4T
	 Ybbm17PlTQtNomEogJrK3tXLne83mv+Hb0oqU2A+vePx1x0y9El7NFyONfFHjX/cU2raG
	 veEThrO92kdKm1L0EKtGbw+fjGxZgXr0XyhC7+ernPHxTF1cUVxJNS5enY/rhQM8wyTfJ
	 ZhkF5zNpB7Pry2af+UBwUTVBIfFNGTeBBgC9O3xlduAD25jLDUM7Kpm0ANPO3ABD3hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414374;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pb7nphF6w5pEg5beCnnn06dvaEOkV0glRabceh16ZWc=;
	b=mlBUEt8lZ7NbcxRM+P7soHBuy7DJAdLzpg1hTfvpabTP3FRyOHOAUZkGUESVyF0AaM43
	 fRFvlEgSX9tnespJdlHOSh5AaxaInVv+IztYFxQGpJ2GIGGjoZ+Sm6mIbkByN+y3Ns5bO
	 MuVOhX9q0sLYzV7mfkWLBHTeMDY50s5sv6YMUxdrwOoOgOrWZw4weBhOxSvrdePzYeeKU
	 AcFWyGH0/BiBVnNcbwJwWxWSVPAQ91LKnQ+cOeRCuRRV5vDJJ+PEEzMEeYuoRAKjUm26Z
	 9/txEmmDaGvMXzB948MnH2oUzFz5JOO7PnW9H5xViJNc9S2Hg2SzjwjYz4sAGqmPeTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYfgSCxt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E682E606A687;
	Fri,  4 Dec 2026 19:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYfgSCxt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796414373;
	b=DJW4J2pYgACdo6P9Ug4Fcu5oV7rGGucoTkZgPllcAIvIxO9MZ1K9dQFb/HUtsLrhe3vB
	 kR+kLhFQFtTKnnxJgkMNlxH9vZpWc/O47HMxo+fOLAYhC3ygJWKuxVS1UaNiSa5+PrDYl
	 93BU6sRr69sEVSTjEwNoQ7SAuSul8kgRndwmTbTtpPdvKW0IiIcU0/SxMqju2sqKahFnL
	 UylE1gGmfiemLrPOoWsey+/oppu5soZRnH9FesAH1/Gow5ByNC3YAvvTeXKkz3JZdXQY+
	 Q9l7um94NkFCX3l0PjKbAiB4yB0RpL6lkF13v7SMqOlauHiDqogvU9sOUS4F640NQyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796414373;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pb7nphF6w5pEg5beCnnn06dvaEOkV0glRabceh16ZWc=;
	b=iZo0WBBe0fKaeyr3nXT6DQrvz/ekFFb+lAo/teDDPpDOZs1/jvANwRS8hB/piUT2CveV
	 g6UJrQX75l1XCYgaHUJbVWbCzvlJX6nmAadNb2mgdeseojysIxWHb3d5RPnE2JhULKwBm
	 dtiuAukFzQnpMOxQUN+qKuXZA2JwNdweVYwRPfNQtAiiPDxBbcioVFDWNpr/k1nDxYLvj
	 vwaT6uHGxk9tfPotMxUXJROecvEztJGQkaC0JYzBK6jI8dH/U1mxHeWvXepLy3TdLBFnc
	 DoBkhlZFuDq3MqZRiZYU4uSLjurUd60pCHteTavxCRGXe970PX+b90odjUJrqGqRkvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A3FC1F00A07;
	Fri,  4 Dec 2026 19:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414373;
	bh=pb7nphF6w5pEg5beCnnn06dvaEOkV0glRabceh16ZWc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WYfgSCxtmSf8oqjbkVmqMoVnyhOs3a0ZtoDHUfhikjUhJkzy21WoeZ3Y2wki5CFz0
	 3VkfefU4RnD5ed9l48kqLoVq5U/VAkHFQr4cAMFbWViPiyZlH9+gMVhnrZ/33MCiws
	 mHnw6wIKPNX6Z8hJYgwZ+GxiOrD6z20sAltLKJoaPJy3MDLo+6Iy0zbLyr8N9QSDaa
	 xq+8BlrXwITbmXURqLlf1wSrijSKRNxL9Y8f2fXdQhzy/W7tVaeQJBtMwkKX2IkdeK
	 ANOJWR3BeSjKLtM21eShUquVXEdibrEGal97SqPvdPlgWLiCgJojkVlElF5+HMzWhz
	 pUKIvY2I79HFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 94EE350014;
	Fri,  4 Dec 2026 19:59:31 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 22:59:32 +0300
Subject: [PATCH v7 3/3] irqchip: Add Cortina Systems CS75xx peripheral
 interrupt controller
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
Message-Id: <20261204-cs75xx-intc-v7-3-c5e6e23a1a8c@gmail.com>
References: <20261204-cs75xx-intc-v7-0-c5e6e23a1a8c@gmail.com>
In-Reply-To: <20261204-cs75xx-intc-v7-0-c5e6e23a1a8c@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fil Dunsky <filipp.dunsky@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796414369; l=6626;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=+B1kB1+4All2m5L0pz6xHh0mPVyEzgT5kHgwg4rTE78=;
 b=wXsnT09qvYbBYB5nlZ6n8DGKSGZwiK4BLEMgPVLdUMT+Fb08muD7J7nEdsCtgmb/h1oi+6XWZ
 JP/olzubVG1Bo0Wdu/igLnUNUU3HGRIwNiTbE7BRfoJLyuzvM9fQ3lR
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

The timers, GPIO banks, I2C, MDIO, SPI and a few other low speed
peripherals of the Cortina Systems CS75xx SoCs share a single GIC
interrupt. A status register shows the level of the 15 sources and an
enable register masks them; there is nothing to acknowledge, each source
is cleared in its peripheral.

Add a chained driver using a generic chip on a linear domain.
The driver depends on OF and HAS_IOMEM and can be enabled independently
of the CS75xx platform support.

Use irq_domain_instantiate() to allocate and initialize the generic chip
and install the parent handler before the IRQ domain is published.
A consumer can then only map an IRQ once the chip and handler are ready.
Use guard_chained_irq() to pair chained entry and exit.

Link: https://lore.kernel.org/all/87mrqpov7z.ffs@fw13/

Pass the transient register base and parent IRQ through init_data.
Configure the generic chip in its own init callback and install the
parent handler in the domain init callback before publication.

Link: https://lore.kernel.org/r/87zeuoogwp.ffs@fw13
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/irqchip/Kconfig      |  12 ++++
 drivers/irqchip/Makefile     |   1 +
 drivers/irqchip/irq-cs75xx.c | 133 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 146 insertions(+)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index aafd2e625f..afe426e628 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -187,6 +187,18 @@ config BRCMSTB_L2_IRQ
 	select GENERIC_IRQ_CHIP
 	select IRQ_DOMAIN
 
+config CS75XX_INTC
+	bool "Cortina Systems CS75xx peripheral interrupt controller"
+	depends on OF
+	depends on HAS_IOMEM
+	select GENERIC_IRQ_CHIP
+	select IRQ_DOMAIN
+	help
+	  Support for the interrupt controller of the Cortina Systems
+	  CS75xx SoCs that combines the interrupts of the low speed
+	  peripherals (timers, GPIO banks, I2C, MDIO, SPI) into a single
+	  GIC interrupt. Say Y if you have a board with such an SoC.
+
 config DAVINCI_CP_INTC
 	bool
 	select GENERIC_IRQ_CHIP
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index eb539d4125..b37a55d7f7 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -136,3 +136,4 @@ obj-$(CONFIG_MCHP_EIC)			+= irq-mchp-eic.o
 obj-$(CONFIG_SOPHGO_SG2042_MSI)		+= irq-sg2042-msi.o
 obj-$(CONFIG_SUNPLUS_SP7021_INTC)	+= irq-sp7021-intc.o
 obj-$(CONFIG_IRQCHIP_XILINX_SMMU_CSR)	+= irq-xilinx-smmu-csr.o
+obj-$(CONFIG_CS75XX_INTC)		+= irq-cs75xx.o
diff --git a/drivers/irqchip/irq-cs75xx.c b/drivers/irqchip/irq-cs75xx.c
new file mode 100644
index 0000000000..10fd2fafad
--- /dev/null
+++ b/drivers/irqchip/irq-cs75xx.c
@@ -0,0 +1,133 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Cortina Systems CS75xx peripheral interrupt controller
+ *
+ * The low speed peripherals on the register bus (timers, GPIO banks, I2C,
+ * MDIO, SPI, ...) share a single GIC interrupt. A status register shows
+ * the level of the 15 sources and an enable register masks them; there is
+ * nothing to acknowledge, the sources are cleared in the peripherals.
+ */
+
+#include <linux/bitops.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/irq.h>
+#include <linux/irqchip.h>
+#include <linux/irqchip/chained_irq.h>
+#include <linux/irqdomain.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/of_irq.h>
+
+#define CS75XX_INTC_STATUS	0x00
+#define CS75XX_INTC_ENABLE	0x04
+
+#define CS75XX_INTC_NR_IRQS	15
+
+static void cs75xx_intc_handler(struct irq_desc *desc)
+{
+	struct irq_domain *domain = irq_desc_get_handler_data(desc);
+	struct irq_chip *chip = irq_desc_get_chip(desc);
+	struct irq_chip_generic *gc;
+	unsigned long pending;
+	unsigned int hwirq;
+
+	gc = irq_get_domain_generic_chip(domain, 0);
+	guard_chained_irq(chip, desc);
+
+	pending = readl(gc->reg_base + CS75XX_INTC_STATUS) & gc->mask_cache;
+	for_each_set_bit(hwirq, &pending, CS75XX_INTC_NR_IRQS)
+		generic_handle_domain_irq(domain, hwirq);
+}
+
+struct cs75xx_intc_setup {
+	void __iomem *base;
+	unsigned int parent_irq;
+};
+
+static int __init cs75xx_intc_chip_init(struct irq_chip_generic *gc)
+{
+	const struct cs75xx_intc_setup *setup = gc->domain->init_data;
+
+	gc->reg_base = setup->base;
+	gc->chip_types[0].regs.mask = CS75XX_INTC_ENABLE;
+	gc->chip_types[0].chip.irq_mask = irq_gc_mask_clr_bit;
+	gc->chip_types[0].chip.irq_unmask = irq_gc_mask_set_bit;
+
+	return 0;
+}
+
+static int __init cs75xx_intc_domain_init(struct irq_domain *domain)
+{
+	const struct cs75xx_intc_setup *setup = domain->init_data;
+
+	irq_set_chained_handler_and_data(setup->parent_irq, cs75xx_intc_handler, domain);
+	return 0;
+}
+
+static int __init cs75xx_intc_init(struct device_node *np, struct device_node *parent)
+{
+	struct cs75xx_intc_setup setup;
+	struct irq_domain_chip_generic_info gc_info = {
+		.name			= "cs75xx-intc",
+		.handler		= handle_level_irq,
+		.irqs_per_chip		= CS75XX_INTC_NR_IRQS,
+		.num_ct			= 1,
+		.irq_flags_to_clear	= IRQ_NOREQUEST,
+		.irq_flags_to_set	= IRQ_LEVEL | IRQ_NOPROBE,
+		.gc_flags		= IRQ_GC_INIT_MASK_CACHE,
+		.init		= cs75xx_intc_chip_init,
+	};
+	struct irq_domain_info info = {
+		.fwnode		= of_fwnode_handle(np),
+		.size		= CS75XX_INTC_NR_IRQS,
+		.hwirq_max	= CS75XX_INTC_NR_IRQS,
+		.ops		= &irq_generic_chip_ops,
+		.dgc_info	= &gc_info,
+		.init		= cs75xx_intc_domain_init,
+		.init_data	= &setup,
+	};
+	struct irq_domain *domain;
+	struct resource res;
+	void __iomem *base;
+	int ret, parent_irq;
+
+	ret = of_address_to_resource(np, 0, &res);
+	if (ret)
+		return ret;
+
+	base = of_io_request_and_map(np, 0, of_node_full_name(np));
+	if (IS_ERR(base)) {
+		pr_err("%pOF: unable to map registers\n", np);
+		return PTR_ERR(base);
+	}
+
+	/* Mask everything before the chained handler is installed */
+	writel(0, base + CS75XX_INTC_ENABLE);
+
+	parent_irq = irq_of_parse_and_map(np, 0);
+	if (!parent_irq) {
+		pr_err("%pOF: unable to map parent interrupt\n", np);
+		ret = -EINVAL;
+		goto err_unmap;
+	}
+
+	setup.base = base;
+	setup.parent_irq = parent_irq;
+	domain = irq_domain_instantiate(&info);
+	if (IS_ERR(domain)) {
+		ret = PTR_ERR(domain);
+		goto err_dispose;
+	}
+
+	return 0;
+
+err_dispose:
+	irq_dispose_mapping(parent_irq);
+err_unmap:
+	iounmap(base);
+	release_mem_region(res.start, resource_size(&res));
+	return ret;
+}
+
+IRQCHIP_DECLARE(cs7542_intc, "cortina,cs7542-intc", cs75xx_intc_init);

-- 
2.53.0


