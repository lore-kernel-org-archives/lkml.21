Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036401;
	b=cz2Ay+mcwycRX/z/K2sAVFxC/OtwbD++72q8QnphQ2AmgI6QqNoV2eHPYyVGAny9HZh8
	 zGWFUHZo8+jNcXw2obKUlaVhKAs+xY105U45Ps9JkTvyWMwb9Y1ob7PF+NlpE8ozeIgTH
	 byaJS0GqJi5VsjwC6IZpjbsey89hd8q6+4LC2eXPkJ9koX3ex8U7MenIkgu1akb/XTzA/
	 PsXibzaiiy7827aWT1JCnxItuqlR8pA1B3ieTrWkgav9niI8Qj4vZYLrak5TWTkGzn99r
	 uXucq8mayspVqgGcy8AzKcqFbJtwI0oTihdwnZomKSODToMNvLjwAXyrfJxt4RsPVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036401;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ZQY1WbCcEu2i0F6ss0EXo9AOMS70EKpHiJ6v1qNx05o=;
	b=4/IUB3q/AP6T/BcNrksXUB9jfoV/kT0idXteCehuCBPljEAzLas9FmyH1EAGmzdAjLCY
	 +8cJN2JBqVGCk7UGFQn1QpKc/jqJVoeXO7ouywenLPtEXYjlyYFZQPzqtsuMfd5r0ZH2v
	 eb2wMJsYJJ7CZNZ6tMl5sgRACAD6rjUZfA12LkaGsHP64WZeVtDO/JS3ki0bvtRj04CJN
	 AHFpLlvpd/vvdha9Znk4DRlMYnkiImUmbUV3lFI653wK4wW+xmInDUJIrdBniOrbqzWoM
	 ZPXbP1uibSzoANa4Gn9737ZTN81jBjvar22+utZUgCqjYGgg1MwdML+7oaZmtcgUs3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=shp4Cx7i;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="cVD/P2kQ";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14505606A31A;
	Sat, 12 Dec 2026 00:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14505606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=shp4Cx7i;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cVD/P2kQ
Date: Sat, 12 Dec 2026 00:46:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797036397;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZQY1WbCcEu2i0F6ss0EXo9AOMS70EKpHiJ6v1qNx05o=;
	b=shp4Cx7i445geXTcM1+jJ6jYWVqaiXq9d69EOnFx4r8RDerU7WVkEQa3b/r4jxkJx5eC3j
	WgxkgXNG+HujHJNtLrQ6rJKmTuFrFxihTBAvd+BaW9wXNf8Gc84xhGltcRZm1gsNXiJUfk
	iqtlk8NzcfTfOPQtakyiAjx8hr91CFYyxtqVJiE1Wz5QIf2T0Tl1BgfDej7t7c8KaRQatD
	AJmNegRmtkyno4GM4ekX+fCLms2vDbGN78bz+uqNbArlFlo0GUQNsOz1mDk1BtUFB2RV62
	AyHqU424f+bZJTvcRyrtY/+ZbfzQj+n3EeUv9By2xCDkWa9EVcb+RRMp1oESjQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797036397;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZQY1WbCcEu2i0F6ss0EXo9AOMS70EKpHiJ6v1qNx05o=;
	b=cVD/P2kQ+XeUtya/NqtyughHDIHm3dbth+1oH81K+QsgCNDT0U/PStTCM+2rUTw3ZZH5z0
	Iq6dea8rxuJD+OAQ==
From: "tip-bot2 for Daniel Thompson" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip: Introduce TC9564 SoC MSIGEN support
Cc: Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@riscstar.com>,
 Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261211165256.3050979-3-elder@riscstar.com>
References: <20261211165256.3050979-3-elder@riscstar.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179703639723.3159326.3937968485217609927.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     50116671ec4397e3d1cc6b90599b32afc8c2de33
Gitweb:        https://git.kernel.org/tip/50116671ec4397e3d1cc6b90599b32afc8c=
2de33
Author:        Daniel Thompson <daniel@riscstar.com>
AuthorDate:    Fri, 11 Dec 2026 10:52:55 -06:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sat, 12 Dec 2026 01:41:53 +01:00

irqchip: Introduce TC9564 SoC MSIGEN support

Define a new irqchip platform driver that represents the MSIGEN
interrupt aggregators present the Toshiba TC9564 SoC.

The Toshiba TC9564 is small and highly-specialized SoC that implements
a PCIe switch as well as an Ethernet AVB/TSN bridge.  An embedded PCI
endpoint attached to one of the switch's downstream points has two PCI
functions, each of which implements a 10 Gbps capable Ethernet interface.
The SoC implements other functions in addition to these, including a
reset and clock controller, a UART, an embedded MCU, SRAM, and others.

Each Ethernet MAC has one general interrupt and 16 interrupts related
to DMA channels.  The MSIGEN unit arbitrates internal events and sends
indications about them the host using MSIs.

PCIe BARs provide access to registers that manage these internal functions.
The SoC is modeled using a PCI endpoint bus in devicetree.  This allows the
IP blocks to be bound to platform drivers that do MMIO via the PCI BARs.

The MSIGEN driver should normally be present whenever the TC9564 PCI
driver is enabled, so have TC9564_PCI *imply* the MSIGEN driver's config
option, TC9564_MSIGEN.

Co-developed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261211165256.3050979-3-elder@riscstar.com
---
 MAINTAINERS                         |   1 +-
 drivers/irqchip/Kconfig             |  12 +-
 drivers/irqchip/Makefile            |   1 +-
 drivers/irqchip/irq-tc9564-msigen.c | 238 +++++++++++++++++++++++++++-
 drivers/misc/Kconfig                |   1 +-
 5 files changed, 253 insertions(+)
 create mode 100644 drivers/irqchip/irq-tc9564-msigen.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 4682047..899a5bd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28338,6 +28338,7 @@ M:	Daniel Thompson <danielt@kernel.org>
 M:	Alex Elder <elder@kernel.org>
 S:	Maintained
 F:	Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msi=
gen.yaml
+F:	drivers/irqchip/irq-tc9564-msigen.c
=20
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index ebf6165..639c4c2 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -880,4 +880,16 @@ config IRQCHIP_XILINX_SMMU_CSR
 	  ZynqMP-class platforms where a vendor CSR block mediates SMMU
 	  interrupts.
=20
+# Selecting GENERIC_IRQ_CHIP for irq_generic_chip_ops leads to a recursive
+# dependency, so we depend on it here instead.
+config TC9564_MSIGEN
+	tristate "Toshiba TC9564 MSI distributor"
+	depends on ARM64
+	depends on GENERIC_IRQ_CHIP
+	depends on PCI_MSI
+	help
+	  This enables support for the "MSIGEN" MSI distributor embedded
+	  in the Toshiba TC9564.  This device receives wired interrupts
+	  within the TC9564 and raises them to the host using MSI.
+
 endmenu
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index b37a55d..d54caa5 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -137,3 +137,4 @@ obj-$(CONFIG_SOPHGO_SG2042_MSI)		+=3D irq-sg2042-msi.o
 obj-$(CONFIG_SUNPLUS_SP7021_INTC)	+=3D irq-sp7021-intc.o
 obj-$(CONFIG_IRQCHIP_XILINX_SMMU_CSR)	+=3D irq-xilinx-smmu-csr.o
 obj-$(CONFIG_CS75XX_INTC)		+=3D irq-cs75xx.o
+obj-$(CONFIG_TC9564_MSIGEN)		+=3D irq-tc9564-msigen.o
diff --git a/drivers/irqchip/irq-tc9564-msigen.c b/drivers/irqchip/irq-tc9564=
-msigen.c
new file mode 100644
index 0000000..7b1fe55
--- /dev/null
+++ b/drivers/irqchip/irq-tc9564-msigen.c
@@ -0,0 +1,238 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/clk.h>
+#include <linux/interrupt.h>
+#include <linux/irqdesc.h>
+#include <linux/irqdomain.h>
+#include <linux/irq.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/pci.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+
+/*
+ * The MSIGEN interrupt controller collects events within the
+ * TC9564 chip and signals them as MSIs to the host.  Each of
+ * the two PCI functions within the TC9564 has an MSIGEN unit.
+ *
+ * The TC9564 is a fairly complex chip that attaches to a host
+ * via the upstream port of a PCIe switch it implements.  That
+ * switch has three downstream ports, and one of those has an
+ * embedded PCI endpoint.  The PCI endpoint implements two PCI
+ * functions, and a 10 Gbps-capable XGMAC interface is attached
+ * to each.
+ *
+ * PCIe BARs provide access to registers that manage these
+ * internal functions.  The SoC is modeled using a PCI endpoint
+ * bus in devicetree.  IP blocks (like MSIGEN) are then bound
+ * to platform drivers that do MMIO via the PCI BARs.  A PCI
+ * endpoint device is the parent of each endpoint bus, and
+ * the grandparent of the devices attached to each bus.
+ */
+
+/* 23 actual IRQs; IRQ bits 22 and 23 are reserved */
+#define MSIGEN_HWIRQ_COUNT		25
+
+#define MSIGEN_MSI_OUT_EN_OFFSET	0x0000
+#define MSIGEN_MSI_MASK_CLR_OFFSET	0x000c
+#define MSI_MASK_VALUE			BIT(0)
+#define MSIGEN_INT_STS_OFFSET		0x0010
+
+/**
+ * struct tc9564_msigen - Context for MSIGEN IRQ domain
+ * @pdev:	Pointer PCI device this MSIGEN is associated with
+ * @ioaddr:	Pointer to MSIGEN registers
+ * @irq_domain:	IRQ domain for events represented by an MSI interrupt
+ * @irq:	IRQ number for MSIGEN
+ */
+struct tc9564_msigen {
+	struct pci_dev		*pdev;
+	void __iomem		*ioaddr;
+	struct irq_domain	*irq_domain;
+	unsigned int		irq;
+};
+
+#ifdef CONFIG_SMP
+/* Mask the IRQ before redirection; it will be unmasked once handled */
+static void tc9564_irq_pre_redirect(struct irq_data *data)
+{
+	irq_gc_mask_clr_bit(data);
+}
+#endif
+
+static int tc9564_msigen_irq_chip_init(struct irq_chip_generic *gc)
+{
+	struct tc9564_msigen *msigen =3D gc->domain->host_data;
+
+	gc->reg_base =3D msigen->ioaddr;
+	gc->chip_types[0].regs.mask =3D MSIGEN_MSI_OUT_EN_OFFSET;
+	gc->chip_types[0].chip.irq_mask =3D irq_gc_mask_clr_bit;
+	gc->chip_types[0].chip.irq_unmask =3D irq_gc_mask_set_bit;
+#ifdef CONFIG_SMP
+	gc->chip_types[0].chip.irq_pre_redirect =3D tc9564_irq_pre_redirect;
+#endif
+	/* Disable all interrupts */
+	irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
+
+	return 0;
+}
+
+static void tc9564_msigen_irq_chip_exit(struct irq_chip_generic *gc)
+{
+	irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
+}
+
+static irqreturn_t tc9564_msigen_irq_handler(int irq, void *dev_id)
+{
+	struct tc9564_msigen *msigen =3D dev_id;
+	void __iomem *ioaddr =3D msigen->ioaddr;
+	struct irq_domain *irq_domain;
+	unsigned long status;
+	unsigned long hwirq;
+
+	irq_domain =3D msigen->irq_domain;
+
+	status =3D readl(ioaddr + MSIGEN_INT_STS_OFFSET);
+	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
+		generic_handle_demux_domain_irq(irq_domain, hwirq);
+
+	/*
+	 * Signal EOI to MSIGEN.  If any interrupts are still asserted
+	 * then this will cause the MSI to be regenerated.  This needs
+	 * to be done even if no bits were set in the INT_STS register.
+	 */
+	writel(MSI_MASK_VALUE, ioaddr + MSIGEN_MSI_MASK_CLR_OFFSET);
+
+	return status ? IRQ_HANDLED : IRQ_NONE;
+}
+
+static int tc9564_msigen_irq_domain_init(struct irq_domain *irq_domain)
+{
+	struct tc9564_msigen *msigen =3D irq_domain->host_data;
+	struct pci_dev *pdev =3D msigen->pdev;
+	char *name;
+	int ret;
+
+	name =3D devm_kasprintf(&pdev->dev, GFP_KERNEL, "msigen-%s", pci_name(pdev)=
);
+	if (!name)
+		return -ENOMEM;
+
+	ret =3D pci_alloc_irq_vectors(pdev, 1, 1, PCI_IRQ_MSI);
+	if (ret < 0)
+		return ret;
+
+	/* The handler needs the irq_domain pointer, so initialize that now */
+	msigen->irq_domain =3D irq_domain;
+	msigen->irq =3D pci_irq_vector(pdev, 0);
+
+	ret =3D request_irq(msigen->irq, tc9564_msigen_irq_handler, IRQF_NO_THREAD,=
 name, msigen);
+	if (ret)
+		pci_free_irq_vectors(pdev);
+
+	return ret;
+}
+
+static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
+{
+	struct tc9564_msigen *msigen =3D irq_domain->host_data;
+
+	free_irq(msigen->irq, msigen);
+	pci_free_irq_vectors(msigen->pdev);
+}
+
+/*
+ * This device sits on a PCI endpoint bus.  We know the device is a
+ * descendent of a PCI function, but it is not one of its direct
+ * children.  Follow parent links up until we find the PCI device
+ * ancestor.
+ */
+static struct pci_dev *tc9564_msigen_find_pci_dev(struct device *dev)
+{
+	struct device *ancestor;
+
+	for (ancestor =3D dev->parent; ancestor; ancestor =3D ancestor->parent) {
+		if (dev_is_pci(ancestor)) {
+			/* We currently only support physical functions */
+			if (!dev_is_pf(ancestor))
+				return ERR_PTR(-EINVAL);
+
+			return to_pci_dev(ancestor);
+		}
+	}
+
+	return ERR_PTR(-ENXIO);
+}
+
+static int tc9564_msigen_probe(struct platform_device *pdev)
+{
+	struct irq_domain_chip_generic_info dgc_info =3D {
+		.name		=3D "tc9564-msigen",
+		.handler	=3D handle_level_irq,
+		.irqs_per_chip	=3D MSIGEN_HWIRQ_COUNT,
+		.num_ct		=3D 1,
+		.init		=3D tc9564_msigen_irq_chip_init,
+		.exit		=3D tc9564_msigen_irq_chip_exit,
+	};
+	struct irq_domain_info info =3D {
+		.fwnode		=3D of_fwnode_handle(pdev->dev.of_node),
+		.domain_flags	=3D IRQ_DOMAIN_FLAG_DESTROY_GC,
+		.size		=3D MSIGEN_HWIRQ_COUNT,
+		.hwirq_max	=3D MSIGEN_HWIRQ_COUNT,
+		.ops		=3D &irq_generic_chip_ops,
+		.dgc_info	=3D &dgc_info,
+		.init		=3D tc9564_msigen_irq_domain_init,
+		.exit		=3D tc9564_msigen_irq_domain_exit,
+	};
+	struct device *dev =3D &pdev->dev;
+	struct irq_domain *irq_domain;
+	struct tc9564_msigen *msigen;
+	struct reset_control *reset;
+	struct clk *clk;
+
+	msigen =3D devm_kzalloc(dev, sizeof(*msigen), GFP_KERNEL);
+	if (!msigen)
+		return -ENOMEM;
+
+	msigen->pdev =3D tc9564_msigen_find_pci_dev(dev);
+	if (IS_ERR(msigen->pdev))
+		return dev_err_probe(dev, PTR_ERR(msigen->pdev), "failed to find PCI devic=
e\n");
+
+	msigen->ioaddr =3D devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(msigen->ioaddr))
+		return dev_err_probe(dev, PTR_ERR(msigen->ioaddr), "failed to map register=
s\n");
+
+	clk =3D devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to get/enable clock\n");
+
+	reset =3D devm_reset_control_get_shared_deasserted(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "failed to get/deassert reset\n"=
);
+
+	info.host_data =3D msigen;
+	irq_domain =3D devm_irq_domain_instantiate(dev, &info);
+	if (IS_ERR(irq_domain))
+		return dev_err_probe(dev, PTR_ERR(irq_domain), "failed to instantiate IRQ =
domain\n");
+
+	return 0;
+}
+
+static const struct of_device_id tc9564_msigen_of_match[] =3D {
+	{ .compatible	=3D "toshiba,tc9564-msigen" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, tc9564_msigen_of_match);
+
+static struct platform_driver tc9564_msigen_driver =3D {
+	.probe	=3D tc9564_msigen_probe,
+	.driver	=3D {
+		.name		=3D KBUILD_MODNAME,
+		.of_match_table	=3D tc9564_msigen_of_match,
+	},
+};
+module_platform_driver(tc9564_msigen_driver);
+
+MODULE_AUTHOR("Daniel Thompson <danielt@kernel.org>");
+MODULE_DESCRIPTION("TC9564 MSIGEN IRQ Controller Driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index c40e89c..61eeca5 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -574,6 +574,7 @@ config TC9564_PCI
 	tristate "Toshiba TC9564 PCI function support"
 	depends on PCI_DYNAMIC_OF_NODES
 	depends on PCI_QUIRKS
+	imply TC9564_MSIGEN
 	default m
 	help
 	  This enables support for two PCI functions implemented by the
