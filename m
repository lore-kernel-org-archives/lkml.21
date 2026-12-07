Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665904;
	b=R20TlO9L9keRGs+ZWxRkTFMwiDiztm+UwttDiFwfU5L49rOndhrVB3HsTpDVj6NDsPuu
	 eHW1zfTxOkCtrLlE2L9t5GT1cQlNmWS7+wGVdObcnCnpAYp58nENyrJ2hugiFpGtJZNMR
	 7Go8IiCr4AF4W5Eg/MS+4/apgJ/v43VvM3PnNgANUjgkQbwCdBBhstSK2XxcKvh65C/fB
	 6/JS56W8VnFV7fQa8yVEjfuS7h45ICfQ5rVojF9RgMkSDRoq0Wd1dw347RnyitnRhL8r3
	 2LFI/rT2OuXlLKNHd2oPIW7WLtpNetxKbqkFCqFXhVNavuaTNjIPdAvmJ3m8M3/zxOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665904;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=0LmZFZsf6rZDiLTbvLL96wN573xCdUimH5B4Kg2X+mE=;
	b=ODozHGYlAw8SadHj1W7syhkHFMvcuBqKoTAAer8IIvYh1FHadMPGh0Ote/fvHcAENqRh
	 RU0JAgDKKATnO+itepCfOD992fIAYNVP0eFlO+93ZsYa4nL/CGY6gWws994Lv7IJJ0UpD
	 lWrx6+A0iQpQjY6IQ8Xhb3mU9e36rh/LncADmK+lOHe+4/9ETWRTK2muW0uZomoLCOeBf
	 XSCrXsoroNgytRBPLRnk1+cvuQb5AKvV1BUFHwXCKje7DGakQvddw3AeMeudAGt3K+xAw
	 53q4Dkh3WSMesaombZFGH9JSyd16y0cys9Tm30xYT6eaWajIkJZBhcXbeHlFMMT5qPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=x7C+PP3A;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pjM3Vuyn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287B0606A31D;
	Mon,  7 Dec 2026 17:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=x7C+PP3A;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pjM3Vuyn
Date: Mon, 07 Dec 2026 17:51:40 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796665902;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0LmZFZsf6rZDiLTbvLL96wN573xCdUimH5B4Kg2X+mE=;
	b=x7C+PP3ADgBo9oVUNr1G+FbShkU3M6/hiAAtfFgU1/6o00Z3SkOkULOga1TDd9FRYdf9Pj
	QPlolAN2z91VPgejsgV6Qq+kHS7uPVaALeVjUuqmDj3uNbEgpPURm5u3dLMt2sesAUq+Lz
	51zFJzYUzv0T4+0cz+xIW6z/ONCeKiq4quOek/hgDZDFwinjumc/9/QwnS3ywScYXaPw27
	6sehOMaKsFUf4kmZaPkHE3yLbV+Vo9uUkFYVq9w5/UjiduN/d3GpYXWKfvFQhVGzvYWiN8
	oxVwv0+MQEZfkTJJ3ttvhodi0JCYmOXPUlJwCHemzn3pCNKedkGBmzk9GMlx2g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796665902;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0LmZFZsf6rZDiLTbvLL96wN573xCdUimH5B4Kg2X+mE=;
	b=pjM3Vuyn2ioOflJppEr2L0hNiO8kI+PS6t6Oeg0jkL9A8+p33cLt2HFvFKs5Q1syy2Vlf1
	qB2vytomb4USr6Dw==
From: "tip-bot2 for Fil Dunsky" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip: Add Cortina Systems CS75xx peripheral
 interrupt controller
Cc: Fil Dunsky <filipp.dunsky@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261205-cs75xx-intc-v8-3-a8159d212d38@gmail.com>
References: <20261205-cs75xx-intc-v8-3-a8159d212d38@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179666590019.2286038.18193721904284942337.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     a62283039b5cca8dd4b3018b3d8fd032065e9506
Gitweb:        https://git.kernel.org/tip/a62283039b5cca8dd4b3018b3d8fd032065=
e9506
Author:        Fil Dunsky <filipp.dunsky@gmail.com>
AuthorDate:    Sat, 05 Dec 2026 22:59:42 +03:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 18:47:43 +01:00

irqchip: Add Cortina Systems CS75xx peripheral interrupt controller

The low-speed peripherals of the Cortina Systems CS75xx SoCs share one
GIC interrupt. A status register reports the level of 15 sources, and
an enable register masks them. Each source is cleared in its peripheral.

Add a chained driver using a generic chip on a linear domain. The driver
depends on OF and HAS_IOMEM and can be enabled independently of CS75xx
platform support.

Use irq_domain_instantiate() to initialize the generic chip and install
the parent handler before the domain is published. Pass the transient
register base and parent IRQ through init_data.

Take the generic chip lock while reading the interrupt status and mask
cache so a concurrent mask change cannot mix stale status with a new
mask. Release the lock before dispatching child IRQs, which can update
the mask themselves.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261205-cs75xx-intc-v8-3-a8159d212d38@gmail.c=
om
---
 drivers/irqchip/Kconfig      |  12 +++-
 drivers/irqchip/Makefile     |   1 +-
 drivers/irqchip/irq-cs75xx.c | 134 ++++++++++++++++++++++++++++++++++-
 3 files changed, 147 insertions(+)
 create mode 100644 drivers/irqchip/irq-cs75xx.c

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index f616381..ebf6165 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -187,6 +187,18 @@ config BRCMSTB_L2_IRQ
 	select GENERIC_IRQ_CHIP
 	select IRQ_DOMAIN
=20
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
index eb539d4..b37a55d 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -136,3 +136,4 @@ obj-$(CONFIG_MCHP_EIC)			+=3D irq-mchp-eic.o
 obj-$(CONFIG_SOPHGO_SG2042_MSI)		+=3D irq-sg2042-msi.o
 obj-$(CONFIG_SUNPLUS_SP7021_INTC)	+=3D irq-sp7021-intc.o
 obj-$(CONFIG_IRQCHIP_XILINX_SMMU_CSR)	+=3D irq-xilinx-smmu-csr.o
+obj-$(CONFIG_CS75XX_INTC)		+=3D irq-cs75xx.o
diff --git a/drivers/irqchip/irq-cs75xx.c b/drivers/irqchip/irq-cs75xx.c
new file mode 100644
index 0000000..399a42b
--- /dev/null
+++ b/drivers/irqchip/irq-cs75xx.c
@@ -0,0 +1,134 @@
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
+#include <linux/cleanup.h>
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
+	struct irq_domain *domain =3D irq_desc_get_handler_data(desc);
+	struct irq_chip *chip =3D irq_desc_get_chip(desc);
+	struct irq_chip_generic *gc;
+	unsigned long pending;
+	unsigned int hwirq;
+
+	gc =3D irq_get_domain_generic_chip(domain, 0);
+	guard_chained_irq(chip, desc);
+
+	scoped_guard(raw_spinlock, &gc->lock)
+		pending =3D readl(gc->reg_base + CS75XX_INTC_STATUS) & gc->mask_cache;
+	for_each_set_bit(hwirq, &pending, CS75XX_INTC_NR_IRQS)
+		generic_handle_domain_irq(domain, hwirq);
+}
+
+struct cs75xx_intc_setup {
+	void __iomem	*base;
+	unsigned int	parent_irq;
+};
+
+static int __init cs75xx_intc_chip_init(struct irq_chip_generic *gc)
+{
+	const struct cs75xx_intc_setup *setup =3D gc->domain->init_data;
+
+	gc->reg_base =3D setup->base;
+	gc->chip_types[0].regs.mask =3D CS75XX_INTC_ENABLE;
+	gc->chip_types[0].chip.irq_mask =3D irq_gc_mask_clr_bit;
+	gc->chip_types[0].chip.irq_unmask =3D irq_gc_mask_set_bit;
+	return 0;
+}
+
+static int __init cs75xx_intc_domain_init(struct irq_domain *domain)
+{
+	const struct cs75xx_intc_setup *setup =3D domain->init_data;
+
+	irq_set_chained_handler_and_data(setup->parent_irq, cs75xx_intc_handler, do=
main);
+	return 0;
+}
+
+static int __init cs75xx_intc_init(struct device_node *np, struct device_nod=
e *parent)
+{
+	struct cs75xx_intc_setup setup;
+	struct irq_domain_chip_generic_info gc_info =3D {
+		.name			=3D "cs75xx-intc",
+		.handler		=3D handle_level_irq,
+		.irqs_per_chip		=3D CS75XX_INTC_NR_IRQS,
+		.num_ct			=3D 1,
+		.irq_flags_to_clear	=3D IRQ_NOREQUEST,
+		.irq_flags_to_set	=3D IRQ_LEVEL | IRQ_NOPROBE,
+		.gc_flags		=3D IRQ_GC_INIT_MASK_CACHE,
+		.init			=3D cs75xx_intc_chip_init,
+	};
+	struct irq_domain_info info =3D {
+		.fwnode			=3D of_fwnode_handle(np),
+		.size			=3D CS75XX_INTC_NR_IRQS,
+		.hwirq_max		=3D CS75XX_INTC_NR_IRQS,
+		.ops			=3D &irq_generic_chip_ops,
+		.dgc_info		=3D &gc_info,
+		.init			=3D cs75xx_intc_domain_init,
+		.init_data		=3D &setup,
+	};
+	struct irq_domain *domain;
+	struct resource res;
+	int ret, parent_irq;
+	void __iomem *base;
+
+	ret =3D of_address_to_resource(np, 0, &res);
+	if (ret)
+		return ret;
+
+	base =3D of_io_request_and_map(np, 0, of_node_full_name(np));
+	if (IS_ERR(base)) {
+		pr_err("%pOF: unable to map registers\n", np);
+		return PTR_ERR(base);
+	}
+
+	/* Mask everything before the chained handler is installed */
+	writel(0, base + CS75XX_INTC_ENABLE);
+
+	parent_irq =3D irq_of_parse_and_map(np, 0);
+	if (!parent_irq) {
+		pr_err("%pOF: unable to map parent interrupt\n", np);
+		ret =3D -EINVAL;
+		goto err_unmap;
+	}
+
+	setup.base =3D base;
+	setup.parent_irq =3D parent_irq;
+	domain =3D irq_domain_instantiate(&info);
+	if (IS_ERR(domain)) {
+		ret =3D PTR_ERR(domain);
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
