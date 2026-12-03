Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321780;
	b=UHdBJGGDA6tSgf96Grmky4Wzk5vIRhFlFN4yQV/7CrQU0I4BcaxfaIs4KayeRBRHsgjU
	 TsS/apZnBG1iN4ba6LjnqoU57A5+i7No/7DyKqTP84MomrlWwrFn2O0jHaV3c0I86ecBI
	 tOgsyeWKBfmcVa1ptTamY3bl4dWRAlmUYZkC8LntEBmHxkAVAoejm4Z2789MyxA8ROPaR
	 eeyalHjfHBINh9sQ+WmOMn6WXLUYtd8uqrrWlN54jFyeOg0LfSvVQfXo/MkwOYMa4eqat
	 7gOmyzxpOHVFylw4dwwkKqVLOrZxappd5hZu4SqF2+74bK/dAhfyNKyzS6OgplmZoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321780;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=QLb42a7AbywK4cwIJ3tcV1uf1dS4gwWXLwnc/XZ97YI=;
	b=sQl3whFOl4IqvqiQiZZmy5BB0YT222nOJ3ggw6XjJUlZRTRfQRZ2iYPhP85Ng7OSxw+D
	 fkWKBlcLbuheTl89981lDWDAJ6lLMCHPyoCrZJ2Si4FiDsh9Ikt3B8KuY+TDVxFWYWEob
	 +FkAwJM6X+fLkGijfyNTxJXzArcYZl8cuFmdKsRjU1Dut8+OzfsUe1yzh3QFa9yNZzKfS
	 h7BliJpuHWO15FvhzeFcN+j6Fau9Mk4SK3q2jcrBuJd2ctGoBwvIXEKbJZySD5fV2ALfC
	 pVLsdv9kDsxM8ZOg4Dco/Vcs+e8917x8aTelBIXbbVej98We+9M3mbAdr8ayjQLQubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=N1TwlkW7;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F018606A68E;
	Thu,  3 Dec 2026 18:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F018606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=N1TwlkW7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796321780; x=1827857780;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=OWK3kVFZw1BcCYpzF27Oe6TLaFJWtAFhg2/qDWMak8M=;
  b=N1TwlkW7Yd85MSwbG9nl4UVgFAqY9lDBSzm3mUYH8/dudV6K9vF0oNlD
   NI/e8fmjg/5luEW0eSVMFNJLPtYVFyjFmAqXZxJJGcu07iGW4ctJLofph
   f4iTIXsG4rauTevqe4AAr8CzqRcNVFS+V2SxGT6Bp4/gm7qgX4F8A2E/V
   H4ud3xZ8sJvCUCFc7XaMwtnEjl9PFfyhMklaW3B59pdc9OnmdeQrepqdA
   sHECmFs+BrvgJDUjFsLUe2/Ivdra7hM5ilOwBR/TRpGly8z5gw0z9swz9
   V2flao/1mwjEZ3ubAN8qn+ORX0vk6n7a4z2jr4vOrjZ/0q46MTunFf2/E
   A==;
X-CSE-ConnectionGUID: HF9tbhxrQMi5MdXra1eueA==
X-CSE-MsgGUID: 9EYTfXdQQOGuFm6dIBsF/Q==
X-IronPort-AV: E=Sophos;i="6.29,77,1794898800"; 
   d="scan'208";a="78318351"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:16:20 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 11:16:19 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Thu, 3 Dec 2026 11:16:18 -0700
From: Charles Perry <charles.perry@microchip.com>
Date: Thu, 3 Dec 2026 13:15:17 -0500
Subject: [PATCH v2 2/2] irqchip: Add Microchip PIC64-HPSC/HX NVM interrupt
 controller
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
Message-ID: <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-2-a2621f8147bd@microchip.com>
References: <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-0-a2621f8147bd@microchip.com>
In-Reply-To: <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-0-a2621f8147bd@microchip.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, "Rob
 Herring" <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>
CC: Romain Caritey <romain.caritey@microchip.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>, Charles Perry
	<charles.perry@microchip.com>
X-Mailer: b4 0.14.3

From: Romain Caritey <romain.caritey@microchip.com>

Microchip PIC64-HPSC features 4 NVM subsystems, each composed of a NAND,
xSPI and pflash controller. PIC64-HX features 2 NVM subsystems, each
composed of the same controllers as for PIC64-HPSC, with the addition of an
eMMC/SD controller.

For each of these SoCs, the interrupts of each of the NAND, xSPI and
eMMC/SD controllers go through a local NVM interrupt controller which then
connects to the APLIC.

All source interrupts in a subsystem share a single APLIC line, so their
affinity cannot be set individually. The driver therefore registers a
regular IRQ handler rather than a chained handler. This lets userspace set
the affinity of the parent NVM interrupt, which then applies to all the
sources behind it.

Signed-off-by: Romain Caritey <romain.caritey@microchip.com>
Signed-off-by: Charles Perry <charles.perry@microchip.com>
---
Changes in v2:
 - Use tabular formatting and 100 char columns
 - Remove irqsave from the mask/unmask spinlocks
 - cache the enable state instead of reading it back everytime
 - drop the unneeded ->irq_disable() callback
- don't ack the interrupt in p64h_nvm_intc_handler(), let the ->irq_ack()
handler do it.
 - don't mask pending with VALUE in p64h_nvm_intc_handler()
 - use devm_irq_domain_create_linear()
 - grab and enable the clock in p64h_nvm_intc_probe()
---
 MAINTAINERS                                   |   2 +
 drivers/irqchip/Kconfig                       |   8 ++
 drivers/irqchip/Makefile                      |   1 +
 drivers/irqchip/irq-mchp-pic64hpsc-nvm-intc.c | 199 ++++++++++++++++++++++++++
 4 files changed, 210 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 7ddbb8e52f77..a747047bf1ac 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18405,7 +18405,9 @@ F:	drivers/tty/serial/8250/8250_pci1xxxx.c
 MICROCHIP PIC64-HPSC/HX DRIVERS
 M:	Charles Perry <charles.perry@microchip.com>
 S:	Supported
+F:	Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml
 F:	Documentation/devicetree/bindings/net/microchip,pic64hpsc-mdio.yaml
+F:	drivers/irqchip/irq-mchp-pic64hpsc-nvm-intc.c
 F:	drivers/net/mdio/mdio-pic64hpsc.c
 
 MICROCHIP POLARFIRE FPGA DRIVERS
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index f2b0e8a64863..6e44c4280a82 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -837,6 +837,14 @@ config MCHP_EIC
 	help
 	  Support for Microchip External Interrupt Controller.
 
+config PIC64HPSC_NVM_INTC
+	bool "Microchip PIC64-HPSC/HX NVM interrupt controller"
+	depends on OF
+	depends on ARCH_MICROCHIP || COMPILE_TEST
+	select IRQ_DOMAIN
+	help
+	  Support for Microchip PIC64-HPSC/HX NVM interrupt controller.
+
 config SOPHGO_SG2042_MSI
 	bool "Sophgo SG2042 MSI Controller"
 	depends on ARCH_SOPHGO || COMPILE_TEST
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index eb539d41251e..8e8e3b96cbd0 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -133,6 +133,7 @@ obj-$(CONFIG_WPCM450_AIC)		+= irq-wpcm450-aic.o
 obj-$(CONFIG_IRQ_IDT3243X)		+= irq-idt3243x.o
 obj-$(CONFIG_APPLE_AIC)			+= irq-apple-aic.o
 obj-$(CONFIG_MCHP_EIC)			+= irq-mchp-eic.o
+obj-$(CONFIG_PIC64HPSC_NVM_INTC)	+= irq-mchp-pic64hpsc-nvm-intc.o
 obj-$(CONFIG_SOPHGO_SG2042_MSI)		+= irq-sg2042-msi.o
 obj-$(CONFIG_SUNPLUS_SP7021_INTC)	+= irq-sp7021-intc.o
 obj-$(CONFIG_IRQCHIP_XILINX_SMMU_CSR)	+= irq-xilinx-smmu-csr.o
diff --git a/drivers/irqchip/irq-mchp-pic64hpsc-nvm-intc.c b/drivers/irqchip/irq-mchp-pic64hpsc-nvm-intc.c
new file mode 100644
index 000000000000..2dd6577aa604
--- /dev/null
+++ b/drivers/irqchip/irq-mchp-pic64hpsc-nvm-intc.c
@@ -0,0 +1,199 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Microchip PIC64-HPSC/HX NVM interrupt controller.
+ *
+ * Copyright (C) 2026 Microchip Technology Inc. All rights reserved.
+ * Author: Romain Caritey <romain.caritey@microchip.com>
+ */
+
+#include <linux/bitops.h>
+#include <linux/clk.h>
+#include <linux/device.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/irq.h>
+#include <linux/irqdomain.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/seq_file.h>
+#include <linux/spinlock.h>
+
+#define P64H_NVM_INTC_STATUS	0x500
+#define P64H_NVM_INTC_ENABLE	0x504
+
+#define P64H_NVM_INTC_NUM_IRQS		7
+#define P64H_NVM_INTC_VALID_MASK	GENMASK(P64H_NVM_INTC_NUM_IRQS - 1, 0)
+
+struct p64h_nvm_intc {
+	struct device		*dev;
+	void __iomem		*base;
+	struct irq_domain	*domain;
+	raw_spinlock_t		lock;
+	u32			enable;
+};
+
+static inline bool p64h_nvm_intc_hwirq_is_valid(irq_hw_number_t hwirq)
+{
+	return hwirq < P64H_NVM_INTC_NUM_IRQS;
+}
+
+static void p64h_nvm_intc_irq_ack(struct irq_data *d)
+{
+	struct p64h_nvm_intc *intc = irq_data_get_irq_chip_data(d);
+
+	writel(BIT(d->hwirq), intc->base + P64H_NVM_INTC_STATUS);
+}
+
+static void p64h_nvm_intc_irq_mask(struct irq_data *d)
+{
+	struct p64h_nvm_intc *intc = irq_data_get_irq_chip_data(d);
+
+	guard(raw_spinlock)(&intc->lock);
+	WRITE_ONCE(intc->enable, READ_ONCE(intc->enable) & ~BIT(d->hwirq));
+	writel(intc->enable, intc->base + P64H_NVM_INTC_ENABLE);
+}
+
+static void p64h_nvm_intc_irq_unmask(struct irq_data *d)
+{
+	struct p64h_nvm_intc *intc = irq_data_get_irq_chip_data(d);
+
+	guard(raw_spinlock)(&intc->lock);
+	WRITE_ONCE(intc->enable, READ_ONCE(intc->enable) | BIT(d->hwirq));
+	writel(intc->enable, intc->base + P64H_NVM_INTC_ENABLE);
+}
+
+static int p64h_nvm_intc_irq_set_type(struct irq_data *d, unsigned int type)
+{
+	if ((type & IRQ_TYPE_SENSE_MASK) != IRQ_TYPE_LEVEL_HIGH)
+		return -EINVAL;
+
+	return 0;
+}
+
+static void p64h_nvm_intc_irq_print_chip(struct irq_data *d, struct seq_file *p)
+{
+	struct p64h_nvm_intc *intc = irq_data_get_irq_chip_data(d);
+
+	seq_printf(p, "nvm-intc-%s", dev_name(intc->dev));
+}
+
+static const struct irq_chip p64h_nvm_intc_irq_chip = {
+	.irq_print_chip	= p64h_nvm_intc_irq_print_chip,
+	.irq_ack	= p64h_nvm_intc_irq_ack,
+	.irq_mask	= p64h_nvm_intc_irq_mask,
+	.irq_unmask	= p64h_nvm_intc_irq_unmask,
+	.irq_set_type	= p64h_nvm_intc_irq_set_type,
+};
+
+static int p64h_nvm_intc_domain_map(struct irq_domain *domain, unsigned int virq,
+				    irq_hw_number_t hwirq)
+{
+	if (!p64h_nvm_intc_hwirq_is_valid(hwirq))
+		return -EINVAL;
+
+	irq_set_chip_data(virq, domain->host_data);
+	irq_set_chip_and_handler(virq, &p64h_nvm_intc_irq_chip, handle_level_irq);
+	irq_set_noprobe(virq);
+
+	return 0;
+}
+
+static void p64h_nvm_intc_domain_unmap(struct irq_domain *domain, unsigned int virq)
+{
+	irq_set_chip_and_handler(virq, NULL, NULL);
+	irq_set_chip_data(virq, NULL);
+}
+
+static int p64h_nvm_intc_domain_xlate(struct irq_domain *domain, struct device_node *controller,
+				      const u32 *intspec, unsigned int intsize,
+				      unsigned long *out_hwirq, unsigned int *out_type)
+{
+	if (intsize != 1 || !p64h_nvm_intc_hwirq_is_valid(intspec[0]))
+		return -EINVAL;
+
+	*out_hwirq = intspec[0];
+	*out_type = IRQ_TYPE_LEVEL_HIGH;
+
+	return 0;
+}
+
+static const struct irq_domain_ops p64h_nvm_intc_domain_ops = {
+	.map	= p64h_nvm_intc_domain_map,
+	.unmap	= p64h_nvm_intc_domain_unmap,
+	.xlate	= p64h_nvm_intc_domain_xlate,
+};
+
+static irqreturn_t p64h_nvm_intc_handler(int irq, void *data)
+{
+	struct p64h_nvm_intc *intc = data;
+	unsigned long pending;
+	unsigned int hwirq;
+
+	pending = readl(intc->base + P64H_NVM_INTC_STATUS) & READ_ONCE(intc->enable);
+	if (!pending)
+		return IRQ_NONE;
+
+	for_each_set_bit(hwirq, &pending, P64H_NVM_INTC_NUM_IRQS)
+		generic_handle_domain_irq(intc->domain, hwirq);
+
+	return IRQ_HANDLED;
+}
+
+static int p64h_nvm_intc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct p64h_nvm_intc *intc;
+	struct clk *clk;
+	int parent_irq;
+	int ret;
+
+	intc = devm_kzalloc(dev, sizeof(*intc), GFP_KERNEL);
+	if (!intc)
+		return -ENOMEM;
+
+	intc->dev = dev;
+	raw_spin_lock_init(&intc->lock);
+
+	intc->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(intc->base))
+		return PTR_ERR(intc->base);
+
+	parent_irq = platform_get_irq(pdev, 0);
+	if (parent_irq < 0)
+		return parent_irq;
+
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get or enable the clock\n");
+
+	writel(0, intc->base + P64H_NVM_INTC_ENABLE);
+	writel(P64H_NVM_INTC_VALID_MASK, intc->base + P64H_NVM_INTC_STATUS);
+
+	intc->domain = devm_irq_domain_create_linear(dev, dev_fwnode(dev), P64H_NVM_INTC_NUM_IRQS,
+						     &p64h_nvm_intc_domain_ops, intc);
+	if (!intc->domain)
+		return dev_err_probe(dev, -ENOMEM, "failed to create IRQ domain\n");
+
+	ret = devm_request_irq(dev, parent_irq, p64h_nvm_intc_handler, IRQF_NO_THREAD,
+			       dev_name(dev), intc);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to request IRQ %d\n", parent_irq);
+
+	return 0;
+}
+
+static const struct of_device_id p64h_nvm_intc_of_match[] = {
+	{ .compatible = "microchip,pic64hpsc-nvm-intc" },
+	{}
+};
+
+static struct platform_driver p64h_nvm_intc_driver = {
+	.probe	= p64h_nvm_intc_probe,
+	.driver	= {
+		.name			= "pic64hpsc-nvm-intc",
+		.of_match_table		= p64h_nvm_intc_of_match,
+		.suppress_bind_attrs	= true,
+	},
+};
+builtin_platform_driver(p64h_nvm_intc_driver);

-- 
2.53.0

