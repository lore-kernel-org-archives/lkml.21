Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847843;
	b=I99VFFwmt+jiLPpL0j8sV7i+CzUnSK+VZeGfW5nBJlAVpH5reWqfnt6VfyU4dMYQCuba
	 tKZ0YkzngM/eDk2LNSdcsgRA58v9tLj+hS2SXPPbgLUmUJhKsbyz9P8tynBWIxM1zc69U
	 Zal3G3b6fpVJ8PPgiVSgUDqw4k18y2SjoX3si/ddfD4NNFg3t0lmVkPq9cOsEIDdENyJG
	 fU7S0B6QYyR0JdkOGknS4IsXIQ9oqrwqWTxm2bjKLXk1O3AERb58G9qZPcfhW0ZGj1wJM
	 c0kX3vTIuaZt65ORnfPfqeYydxhZn7Gse38V3/TT9VfskwldsaZE77Za6OBUvNSbheQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TbieEdQuAZnS7mWPOjXs4QUV78ES2dNaf79ZOASCnug=;
	b=fC1qMNY5KktP5ktelT7RglGDm0FE+n8glo9j1rr1FitKnsaOXI3S2SPV0YLW6So+T7qM
	 Gs4GhWJVQ+mxa7Vhfm+pLocZwHm7jmG9PoX7gnWYW3pikjBi/l3J4P7sBeCxqDRAwKmMD
	 rxpBBeMi22rczs1+9uhTETFerGdgZZyN8BF9BcdTM+sNDYW0Pwglhjutk6rIL3U/2rrq1
	 qFZCGCHIb7C6lS/ZGW2rffSoJAL6JTQy/LoxPMwVrnmEFybz2AofrTVH6nPB50DwrsQ3r
	 Qp+F57L0JAdDSVsWJPa4w6akGbzumcNYsNNRMIOGCgtW8fO7eAbJ/U8bc3AAPuW7rzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=GSAMiCbj;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B940606A692
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B940606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=GSAMiCbj
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4911df1e196so818668fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796847839; x=1797452639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbieEdQuAZnS7mWPOjXs4QUV78ES2dNaf79ZOASCnug=;
        b=GSAMiCbjC+ndwRoQU7dxuR8zPRV/rV5jC3af+7nkjilgDeoPCLE3E4Ql9awcB0L8sX
         213a0BUI5AzWFAjs1TYjAF2B74uIObteWVoVBposs8WROxqRk3cj6zlErYSKEa7+DReS
         3BbXQrLq0IS/NgSRUkgbCSswFPMlGW6SzfuIim41LKTy2hcsmCv1+OJmhLRSpXLVR5uA
         lT7tJt2Pb4n/a0EgcZVu60Vk6divJdv8KcjHNM6Zsye74bv+5oIW/1kbhjqDLniaWobo
         Eh4/vYV08WYCt4taJnYBqN88yyfF87EKLt0+suL9AhJa455HZvra7hwVuh2osnPhko0I
         PErA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847839; x=1797452639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TbieEdQuAZnS7mWPOjXs4QUV78ES2dNaf79ZOASCnug=;
        b=osErYS/HQLsSZy3cDwYxMT3eTHB1NSR6XnUlzoAG1yoFwo6BY5VrCfDxcp97hbK7m6
         BmW4QcB9QZW53OUTrOhzhe+vVHfp9xNFW2B4XGdVJp4MU7W5CLiG8NMcpujYXWjNJgHg
         UGwH4Q+X+NUCXNVud0sE8uezBvH0tbGwQuDCTxiOZT92picr49+Pq56rz+6iH8nA2AoS
         ll7HlIgu5a3w8nmeyib1xOHbs47Sghvcuw4mUsa4xjN9Bq6Gcg6I7Z0KsCkqYhi51mv4
         p1M2Xs8tPlCSoGMH4RS6eN26I2k90mWWe/AzHrTNeEYIbW3BAsGP/f45J18ZrmTlMRwy
         AceA==
X-Forwarded-Encrypted: i=1; AL+hErGKJcV7HQvsstX53IBdCdvynWM3tLKVqC4Ut7VdZfnRENt3Zh82HwJD2WH8net95G5hq+13uSIjmyO+tlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uECTL1lM5WeSQEYbVwgOVsm0kCYtI6nT2DY81LCDpnzfVb8gHki
	nDjhIYxfRmCKdCA06SbW/5q39PwUgGIDgWBGl7WcTDr7TpetrvoqUNe1qOHIeKcfmig=
X-Gm-Gg: AZFdTZdHEszrcio7eQf+SEMnO+qOPEP48M5ay8ILqFrE4EOUbq8TBsC+MhBPsxIXjxm
	ZlG2qaOBsJhfcXTh7xNKk4cDUgWa+JyBAWJK6gjTQ3+efYKwleJda3U/3GEp92ivAB6BbIC2TUJ
	7PXBYgKD56fV+CzG9h5aRw7GlY0NjGCGVHLnvZaSPPhLfOdgC5+F30OvKf3bwUbhEfsKecuGPX8
	4lQf0bfGaE/vZDc5fiQl8EHchrTkhjpJecWzCOrW/PdIl6IeQWSlAb81PEngAPx8MPawvzUSeCd
	firhrzYUD5ieOb3zcY9P4lCUOD+1laLj+ybIbCy+bEzeYSxcgohgjbmXpGsHdtEnDBA4NoQKInw
	XIN5zgrSFlXZMegVIiURsSS0B5nybSXIvIdyMgrqmUBw/K4M20xbcXomhkepPLOVMw/SkcP5kNO
	bBj4cqYB7L/abRaQSrnaPuU15EbSJ32uIIzdGEYWk8ByuAspVO5btaXwuE0hwDlcuYfkFOrARYG
	pfwTwTI0gfwKGJJA0/EMYcGuD/P2nsoNTgBcEbwHr2hmydQyi4ppDK6/2jQ52TgAQCgpD5BW1DR
	wyeu3GGX8ecvsMUPfV+3/iH5+h0EeYaX5z6o
X-Received: by 2002:a05:6871:c7c3:b0:4d3:723b:72e4 with SMTP id 586e51a60fabf-4f515a29f62mr2986619fac.62.1796847839402;
        Wed, 09 Dec 2026 12:23:59 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0647f2bsm2743147fac.8.2026.12.09.12.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:23:59 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: tglx@kernel.org,
	radu@rendec.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>,
	p.zabel@pengutronix.de,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	danielt@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] irqchip: introduce TC9564 SoC MSIGEN support
Date: Wed,  9 Dec 2026 14:23:53 -0600
Message-ID: <20261209202354.2239914-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209202354.2239914-1-elder@riscstar.com>
References: <20261209202354.2239914-1-elder@riscstar.com>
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

From: Daniel Thompson <daniel@riscstar.com>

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

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Co-developed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 MAINTAINERS                         |   1 +
 drivers/irqchip/Kconfig             |  11 ++
 drivers/irqchip/Makefile            |   1 +
 drivers/irqchip/irq-tc9564-msigen.c | 234 ++++++++++++++++++++++++++++
 drivers/misc/Kconfig                |   1 +
 5 files changed, 248 insertions(+)
 create mode 100644 drivers/irqchip/irq-tc9564-msigen.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 9c0dc4d77bd46..89571000c5067 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28892,6 +28892,7 @@ M:	Daniel Thompson <danielt@kernel.org>
 M:	Alex Elder <elder@kernel.org>
 S:	Maintained
 F:	Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
+F:	drivers/irqchip/irq-tc9564-msigen.c
 
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index f2b0e8a64863e..b6719a2161215 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -868,4 +868,15 @@ config IRQCHIP_XILINX_SMMU_CSR
 	  ZynqMP-class platforms where a vendor CSR block mediates SMMU
 	  interrupts.
 
+# Selecting GENERIC_IRQ_CHIP for irq_generic_chip_ops leads to a recursive
+# dependency, so we depend on it here instead.
+config TC9564_MSIGEN
+	tristate "Toshiba TC9564 MSI distributor"
+	depends on GENERIC_IRQ_CHIP
+	depends on PCI_MSI
+	help
+	  This enables support for the "MSIGEN" MSI distributor embedded
+	  in the Toshiba TC9564.  This device receives wired interrupts
+	  within the TC9564 and raises them to the host using MSI.
+
 endmenu
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index eb539d41251e2..b2de0da289899 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -136,3 +136,4 @@ obj-$(CONFIG_MCHP_EIC)			+= irq-mchp-eic.o
 obj-$(CONFIG_SOPHGO_SG2042_MSI)		+= irq-sg2042-msi.o
 obj-$(CONFIG_SUNPLUS_SP7021_INTC)	+= irq-sp7021-intc.o
 obj-$(CONFIG_IRQCHIP_XILINX_SMMU_CSR)	+= irq-xilinx-smmu-csr.o
+obj-$(CONFIG_TC9564_MSIGEN)		+= irq-tc9564-msigen.o
diff --git a/drivers/irqchip/irq-tc9564-msigen.c b/drivers/irqchip/irq-tc9564-msigen.c
new file mode 100644
index 0000000000000..80cac0d56b4e1
--- /dev/null
+++ b/drivers/irqchip/irq-tc9564-msigen.c
@@ -0,0 +1,234 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/clk.h>
+#include <linux/irqchip/chained_irq.h>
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
+ * the grandparent of the devices attached to that bus.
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
+ * @ioaddr:	Pointer to mapped MSIGEN memory
+ * @irq:	IRQ number for MSIGEN
+ */
+struct tc9564_msigen {
+	void __iomem	*ioaddr;
+	unsigned int	irq;
+};
+
+#ifdef CONFIG_SMP
+/* Mask the IRQ in case it gets redirected; it will be unmasked once handled */
+static void tc9564_irq_pre_redirect(struct irq_data *data)
+{
+	irq_gc_mask_clr_bit(data);
+}
+#endif
+
+static int tc9564_msigen_irq_chip_init(struct irq_chip_generic *gc)
+{
+	struct tc9564_msigen *msigen = gc->domain->host_data;
+
+	gc->reg_base = msigen->ioaddr;
+	gc->chip_types[0].regs.mask = MSIGEN_MSI_OUT_EN_OFFSET;
+	gc->chip_types[0].chip.irq_mask = irq_gc_mask_clr_bit;
+	gc->chip_types[0].chip.irq_unmask = irq_gc_mask_set_bit;
+#ifdef CONFIG_SMP
+	gc->chip_types[0].chip.irq_pre_redirect = tc9564_irq_pre_redirect;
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
+static void tc9564_msigen_irq_handler(struct irq_desc *desc)
+{
+	struct irq_domain *irq_domain = irq_desc_get_handler_data(desc);
+	struct irq_chip *chip = irq_desc_get_chip(desc);
+	struct irq_chip_generic *gc;
+	unsigned long status;
+	unsigned long hwirq;
+
+	gc = irq_get_domain_generic_chip(irq_domain, 0);
+
+	guard_chained_irq(chip, desc);
+
+	status = irq_reg_readl(gc, MSIGEN_INT_STS_OFFSET);
+	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
+		generic_handle_demux_domain_irq(irq_domain, hwirq);
+
+	/*
+	 * Unmask the MSI vector.  If any interrupts are still asserted
+	 * then this will cause the MSI to be regenerated.
+	 */
+	irq_reg_writel(gc, MSI_MASK_VALUE, MSIGEN_MSI_MASK_CLR_OFFSET);
+}
+
+static int tc9564_msigen_irq_domain_init(struct irq_domain *irq_domain)
+{
+	struct tc9564_msigen *msigen = irq_domain->host_data;
+
+	irq_set_chained_handler_and_data(msigen->irq, tc9564_msigen_irq_handler, irq_domain);
+	return 0;
+}
+
+static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
+{
+	struct tc9564_msigen *msigen = irq_domain->host_data;
+	unsigned int irq = msigen->irq;
+
+	irq_set_chained_handler_and_data(irq, NULL, NULL);
+	synchronize_irq(irq);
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
+	for (ancestor = dev->parent; ancestor; ancestor = ancestor->parent) {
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
+static void tc9564_msigen_free_irq_vectors(void *pci_dev)
+{
+	pci_free_irq_vectors(pci_dev);
+}
+
+static int tc9564_msigen_probe(struct platform_device *pdev)
+{
+	struct irq_domain_chip_generic_info dgc_info = {
+		.name		= "tc9564-msigen",
+		.handler	= handle_level_irq,
+		.irqs_per_chip	= MSIGEN_HWIRQ_COUNT,
+		.num_ct		= 1,
+		.init		= tc9564_msigen_irq_chip_init,
+		.exit		= tc9564_msigen_irq_chip_exit,
+	};
+	struct irq_domain_info info = {
+		.fwnode		= of_fwnode_handle(pdev->dev.of_node),
+		.domain_flags	= IRQ_DOMAIN_FLAG_DESTROY_GC,
+		.size		= MSIGEN_HWIRQ_COUNT,
+		.hwirq_max	= MSIGEN_HWIRQ_COUNT,
+		.ops		= &irq_generic_chip_ops,
+		.dgc_info	= &dgc_info,
+		.init		= tc9564_msigen_irq_domain_init,
+		.exit		= tc9564_msigen_irq_domain_exit,
+	};
+	struct device *dev = &pdev->dev;
+	struct irq_domain *irq_domain;
+	struct tc9564_msigen *msigen;
+	struct reset_control *reset;
+	struct pci_dev *pci_dev;
+	struct clk *clk;
+	int ret;
+
+	pci_dev = tc9564_msigen_find_pci_dev(dev);
+	if (IS_ERR(pci_dev))
+		return dev_err_probe(dev, PTR_ERR(pci_dev), "failed to find PCI device\n");
+
+	msigen = devm_kzalloc(dev, sizeof(*msigen), GFP_KERNEL);
+	if (!msigen)
+		return -ENOMEM;
+
+	msigen->ioaddr = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(msigen->ioaddr))
+		return dev_err_probe(dev, PTR_ERR(msigen->ioaddr), "failed to map registers\n");
+
+	clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to get/enable clock\n");
+
+	reset = devm_reset_control_get_shared_deasserted(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "failed to get/deassert reset\n");
+
+	ret = pci_alloc_irq_vectors(pci_dev, 1, 1, PCI_IRQ_MSI);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "failed to alloc irq vector\n");
+
+	ret = devm_add_action_or_reset(dev, tc9564_msigen_free_irq_vectors, pci_dev);
+	if (ret)
+		return ret;
+
+	msigen->irq = pci_irq_vector(pci_dev, 0);
+	info.host_data = msigen;
+
+	irq_domain = devm_irq_domain_instantiate(dev, &info);
+	if (IS_ERR(irq_domain))
+		return dev_err_probe(dev, PTR_ERR(irq_domain),
+				     "failed to instantiate IRQ domain\n");
+
+	return 0;
+}
+
+static const struct of_device_id tc9564_msigen_of_match[] = {
+	{ .compatible	= "toshiba,tc9564-msigen" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, tc9564_msigen_of_match);
+
+static struct platform_driver tc9564_msigen_driver = {
+	.probe	= tc9564_msigen_probe,
+	.driver	= {
+		.name		= KBUILD_MODNAME,
+		.of_match_table	= tc9564_msigen_of_match,
+	},
+};
+module_platform_driver(tc9564_msigen_driver);
+
+MODULE_AUTHOR("Daniel Thompson <danielt@kernel.org>");
+MODULE_DESCRIPTION("TC9564 MSIGEN IRQ Controller Driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index 391d0ba79c96f..50efeb4762b2f 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -575,6 +575,7 @@ config TC9564_PCI
 	depends on PCI_DYNAMIC_OF_NODES
 	depends on PCI_QUIRKS
 	imply COMMON_CLK_TC9564
+	imply TC9564_MSIGEN
 	default m
 	help
 	  This enables support for two PCI functions implemented by the
-- 
2.53.0

