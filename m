Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007983;
	b=TQTTUbzPC6Uyu3j0HvR7Lr5PQYTZHwHfe0hwQbor2ZlJJE6hDo4dCv1VrA27/NrTxH7E
	 VPmZjHOWDbcemB2LdHKGe1hwm5u3y5iZHmve0VA7Qfeav9I722wV3xW4lOcOF33t0e77S
	 F6IY59I1SN9tZTe4jF5Zpo7M+Dzjcjyk4eRwIhjf4XuKr2izh/56kWD6alIZHlnwcF73Q
	 a+K+9PMHLIa1wyFIYAQJqHGrYb2pTH0p9KkF6+2LDryOxf6I+1VAq/vQT2NVfQlDiKN/o
	 M7w3j7+Sxp++7/VWmPGvV8D42MhKhDVjUfHydUuXRvX6BiQpQPu2y4dp5WclSJFM1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iFwEKWix10KPBRh0BpbFMd5EDYzSZsiVCLhBZE+qEiI=;
	b=sV5AuKE4tPN1C/QNfFnW9QR/SxF35oKHzonuM/wPtVVC2FVm4OYfV0BERrMvidBtq02H
	 xPthwkytWdZn/v+1jv3KTAv02+B+0Izi4B9f8AYS2e8Y2Tk9j0zPd0aoWiuDuK2Q+jazx
	 pVi1zJDGnHSpfIs7tTEve72GeBW+cqszxE/sCngTtnrntV6UbM46c3851u+PgJocLv1At
	 /thwG+A8Xe1OLC7kZkbkEfMtOg2jnMMnDfuZc7R0t/Oi0j0/0w4B85LjpjbUkzXk2S0gs
	 rS4D8yp2T1LaW+L0xHLI3P6ZEL1/CVxUc2jK8onbWaMymCmHylHWUwisN52jWYwtZ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=VcUgUKP2;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83302606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83302606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=VcUgUKP2
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86288992de5so628568a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797007981; x=1797612781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFwEKWix10KPBRh0BpbFMd5EDYzSZsiVCLhBZE+qEiI=;
        b=VcUgUKP2C1dtHX1R4G2QIJAacPtW4ALw6b14e7cMe47WOw0jiCCod7UuZ8btnG4kR+
         KwZilexUZ2bbCCkGo9zA0BtmMRwnbqnydPn9z2fctuAZbSQAp/gXRHef8SGjwzsipu+q
         lg1VIylme7sJBXuBhQiqDhGwfUUTZiIlOV9JyAKvwS8AS8uTNe53HcoGbZm7fABIYVoh
         IkgPKGrOG51RG3+V7tgL27JGbQgEfGwDO5FgztCfvWERXeWV83PxCCV1khWaiaKqnMXD
         n9OvnkZX0swaOvl6MfVQQtTIj1g8l5MjfWpfXkaOnxBXF1jU2ww0rBP8WLA0mOexbVGS
         iYLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007981; x=1797612781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iFwEKWix10KPBRh0BpbFMd5EDYzSZsiVCLhBZE+qEiI=;
        b=pkaI8HMpVjVDWq7/NfHoZEYj19kqooAz6pslxz6RYOCK4Sp+LQLK8YqVcHetS7DPUC
         2xmDNdQ2rUSs0tOONQwTLvxH2xD/CANzo9QHYwFpvhEODj4z+QXzt521lVdIxDP4jLWn
         B93juD3XHDg5VAA1MM+9e6JqOZtV7vcO0zBmG3iOqNLX8VS2rrraD+KnI3DaF8YIt/TJ
         8sKOJNN2ZWZIOL9sVJh/qkncCIOShGwxfQ/dfknKtzLYJ23XdHkIsCTx3ky5PNIIh/aS
         7t+X0DmZACJ3rJvJ1VmTsqog4o1qIawqf+xM8i2QNh4PHj/EuJkX1ZZ+2R2Y4FwxbQtb
         PW1A==
X-Forwarded-Encrypted: i=1; AL+hErG9pIIVt0UozZf2mNV7pddKAPIsBnStjH+noqDv2vtom8StkN1DGTm28dqmbj7Ks/vyXFJ+rsG5SRpV9b0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/m+WOHZwa1ryWGt6UIl/hgYgwnc1F5I+WQ+Cu3ayJPdae5z0G
	RHPW3U1KtYZoKzfzEJJgd7Glx9JprnJ9y5ApxpuUXlIybPDBhgW+24hZu3KmDZbLx0A=
X-Gm-Gg: AZFdTZeNRsu//zDAJWcx7SPwLMkJwvmYiAMgiGppYU/HNxM4k2IoGjBSr/TW0CqUPfy
	SZA8pz3l7BdtefQrP70SESREXjCV5mclZ9g856r4QheaE5VKbL39RE1UK3JQo0pq4LLjEVZ1dOS
	KpSvFf7XA8KzE41SbhWvibTtp1oEhnpMVTwTP6FqKEMa5tVcMg/H4mbUpYlUlUfMxqE//VgUTb4
	ufXoCqEFqNPBxTuesEW7bR4p9hdmvF9LHIzmXJ+hUuwoGoU61HLZ+euG8jmmItL06Kc37t53XsL
	OM12YV7BN1hcg2keMguetlwGI/ewnkf6pjGgcfCm1cGYi0ed1T+EP9p872QYRrELebAULEjx7Ba
	v5APtePejwlJmrC8sR6Dm/pDMF5zQvCjqHZ0H8P5DUQBloXVPOhrH6RnIoJGVuahL54OVNRupsS
	16m7s2GiJK+J57Vw+NTdOi3FakUVpqQqSe0hXgxkiwH+p0oqj8k0yG6F3fyOOIYEeC5hT8vihlS
	ylohX/UJ2TeK3vOVXV2n1MnI5WcGr3gKM+Hrbmf/6X2EAm9dJq1fBSJ4jzZi4kkw/lL3ctY7NOV
	4S+1GECbm2q998sDtICb0MssmUoKhDMjUKUn
X-Received: by 2002:a05:6830:264a:b0:847:b333:229f with SMTP id 46e09a7af769-8645fde72f1mr1585149a34.19.1797007981369;
        Fri, 11 Dec 2026 08:53:01 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d577e0sm1824447a34.18.2026.12.11.08.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:53:01 -0800 (PST)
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
Subject: [PATCH v3 2/2] irqchip: introduce TC9564 SoC MSIGEN support
Date: Fri, 11 Dec 2026 10:52:55 -0600
Message-ID: <20261211165256.3050979-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211165256.3050979-1-elder@riscstar.com>
References: <20261211165256.3050979-1-elder@riscstar.com>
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
v3: - Switched from chained IRQ handler to simple hard handler
    - Added a few fields to the tc9564_msigen structore to support
      the new interrupt model
    - Return IRQ_NONE if no interrupts were handled
    - Interrupt initialization and teardown now happens in the
      init and exit IRQ domain callbacks

 MAINTAINERS                         |   1 +
 drivers/irqchip/Kconfig             |  11 ++
 drivers/irqchip/Makefile            |   1 +
 drivers/irqchip/irq-tc9564-msigen.c | 239 ++++++++++++++++++++++++++++
 drivers/misc/Kconfig                |   1 +
 5 files changed, 253 insertions(+)
 create mode 100644 drivers/irqchip/irq-tc9564-msigen.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 5be3b76190aea..ce4b276202d2f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28952,6 +28952,7 @@ M:	Daniel Thompson <danielt@kernel.org>
 M:	Alex Elder <elder@kernel.org>
 S:	Maintained
 F:	Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
+F:	drivers/irqchip/irq-tc9564-msigen.c
 
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 2ac43c21170e1..6f639ff37d680 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -880,4 +880,15 @@ config IRQCHIP_XILINX_SMMU_CSR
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
index b37a55d7f75d1..d54caa57fbeee 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -137,3 +137,4 @@ obj-$(CONFIG_SOPHGO_SG2042_MSI)		+= irq-sg2042-msi.o
 obj-$(CONFIG_SUNPLUS_SP7021_INTC)	+= irq-sp7021-intc.o
 obj-$(CONFIG_IRQCHIP_XILINX_SMMU_CSR)	+= irq-xilinx-smmu-csr.o
 obj-$(CONFIG_CS75XX_INTC)		+= irq-cs75xx.o
+obj-$(CONFIG_TC9564_MSIGEN)		+= irq-tc9564-msigen.o
diff --git a/drivers/irqchip/irq-tc9564-msigen.c b/drivers/irqchip/irq-tc9564-msigen.c
new file mode 100644
index 0000000000000..07ef7eccb4d4b
--- /dev/null
+++ b/drivers/irqchip/irq-tc9564-msigen.c
@@ -0,0 +1,239 @@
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
+static irqreturn_t tc9564_msigen_irq_handler(int irq, void *dev_id)
+{
+	struct tc9564_msigen *msigen = dev_id;
+	void __iomem *ioaddr = msigen->ioaddr;
+	struct irq_domain *irq_domain;
+	unsigned long status;
+	unsigned long hwirq;
+
+	irq_domain = msigen->irq_domain;
+
+	status = readl(ioaddr + MSIGEN_INT_STS_OFFSET);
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
+	struct tc9564_msigen *msigen = irq_domain->host_data;
+	struct pci_dev *pdev = msigen->pdev;
+	char *name;
+	int ret;
+
+	name = devm_kasprintf(&pdev->dev, GFP_KERNEL, "msigen-%s", pci_name(pdev));
+	if (!name)
+		return -ENOMEM;
+
+	ret = pci_alloc_irq_vectors(pdev, 1, 1, PCI_IRQ_MSI);
+	if (ret < 0)
+		return ret;
+
+	/* The handler needs the irq_domain pointer, so initialize that now */
+	msigen->irq_domain = irq_domain;
+	msigen->irq = pci_irq_vector(pdev, 0);
+
+	ret = request_irq(msigen->irq, tc9564_msigen_irq_handler, IRQF_NO_THREAD, name, msigen);
+	if (ret)
+		pci_free_irq_vectors(pdev);
+
+	return ret;
+}
+
+static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
+{
+	struct tc9564_msigen *msigen = irq_domain->host_data;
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
+	struct clk *clk;
+
+	msigen = devm_kzalloc(dev, sizeof(*msigen), GFP_KERNEL);
+	if (!msigen)
+		return -ENOMEM;
+
+	msigen->pdev = tc9564_msigen_find_pci_dev(dev);
+	if (IS_ERR(msigen->pdev))
+		return dev_err_probe(dev, PTR_ERR(msigen->pdev), "failed to find PCI device\n");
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
+	info.host_data = msigen;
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
index c40e89cc57243..61eeca556c0f3 100644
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
-- 
2.53.0

