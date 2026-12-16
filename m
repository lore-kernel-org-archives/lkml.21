Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415496;
	b=TUQWbPS45gPQ5crTpuqgZ2aKqmjcfpuSUviSqgN7t56ZGD+KTH0/Tsph6gJQOZb6xaPm
	 BEgMJ2Ql5maBDeAjeVUCHf3AWLUcgR7+d5zkr6lNfwkG0B5zU5NNIwAOL1SG3ApaX8tq4
	 uE8TGG5089nLcfuCjPArWENtTrgUBDzPk1GPK7IvXCrvMOc3Q8o+Cur5licaxgae8Wm36
	 Z5z2shb976pCXN61fgw4cBUpPsz9vyi353G0jJ3bWVtXOq+mYQq5e3kJrHFEIxv3Gf5E/
	 BUu00bdodFAqMTan3K7QpZbeRmxrAZTRkDTIwxLUx0xGTrsIuTPunun7rsRu88nDkxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415496;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=aTdGg94eDudTBy/g68tSL0qzQ9QkY8EZ8aso3BSh1lI=;
	b=aHQ7h9r2GcNe7HdiQX3Xi3X3n7rAz8996nNLGF6WZm8cp/3KA2iNrsq5cPkxVK7hDQ5v
	 ibvBAbrC0ZpgJRnSOWKDK4NpUBxNZ/z2UPlj3xkj2JvYYVQDA/lt19eOnSBAk1mfEToRJ
	 fwFTcLLvaVDj2d9kEHNMMQUFf6kM24dvbf+0Em6cbRSEDaFkMB3ge97FwSmfsbf7jW4Us
	 e0/a0gmhSvEEGYgM8cjbdfnH7OjQj/AABW/q8/ols9shW8uZhIlSonvaM6klFRavV2hii
	 ATAC7IgZRO+GfrgH+D2OCUJ23e04Rouje6jcK8Q/Z3gif8i8VqNuZy/3FtYkgZ9oqbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ycigCUOq;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401FE60A5BDE;
	Wed, 16 Dec 2026 10:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401FE60A5BDE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ycigCUOq
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CF9021A1ADD;
	Wed, 16 Dec 2026 10:04:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8626660887;
	Wed, 16 Dec 2026 10:04:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BF8A5103C1EFF;
	Wed, 16 Dec 2026 11:04:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415491; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=aTdGg94eDudTBy/g68tSL0qzQ9QkY8EZ8aso3BSh1lI=;
	b=ycigCUOqpkaE4QmbJy0BRC85ncRRYO3DOJx5kHsVD8MRAIABNdTKMvjIPDtadL/iCH6TZ8
	2r4M85YKvZXHIkDIVOIZyM9bLY1MPWF/cGemEjV+Xtndp9zLvDh5jzf0c6UW3Nco0lnuiN
	/icyZIZxP+KkJfq4nfs6UaTO7S2LFWlVGBOBgX8U/NjxQgn0KJ3q8uHfFPVEk8BfvOYVVN
	DKsbZuDiqYaalQXNkz/WnP02tx1AV2LxJJbsv4LYvUMYR4NisD8Om/tLO8PZ1sBbFlkmf5
	exXPeuzxc1Q5joM56/fc+kpEaWFKNeRFqfXJ/KJ9ukjuWa0h8QVY+XMkBwlBzw==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	George Cherian <gcherian@marvell.com>,
	Sujeet Baranwal <sbaranwal@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v11 2/2] mailbox: marvell-mhu: add Marvell MHU driver
Date: Wed, 16 Dec 2026 11:04:35 +0100
Message-ID: <20261216100435.56135-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216100435.56135-1-paul.cercueil@bootlin.com>
References: <20261216100435.56135-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

From: George Cherian <gcherian@marvell.com>

Add support for Message Handling Units on Marvell OcteonTx and OcteonTx2
platforms. The module uses mailbox controller interface to provide
communication between SCP and AP using SCMI protocol over a single
shared memory communication channel.

Signed-off-by: George Cherian <gcherian@marvell.com>
Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v11:
- Don't dynamically enable_irq() / disable_irq(). Sashiko gets extremely
  annoying with it and now that I found the register to disable IRQ
  generation in the IP, I don't need these anymore.
- Restore sending the ARBITRARY_VALUE, and ignore the content of the
  mailbox register when receiving an alert.
- Flush PCIe writes after disabling IRQs in mrvl_mhu_shutdown()
- Make sure IRQ generation is disabled before requesting the PCI IRQ

v10:
- Use non-relaxed writeq() everywhere. Sashiko was complaining about the
  other ones in v9.
- Clean up register definitions. It should be much more readable now.
- Actually read the mailbox in the SCP->AP0 direction, and pass a
  pointer to the data read to mbox_chan_received_data().
- Disable IRQ generation in the IP block too in mrvl_mhu_shutdown()
- Write data pointer to mailbox instead of arbitrary value
- Make sure the IRQ disable writeq() is flushed before the irq_enable()

v9:
- Use non-relaxed writeq() to clear remaining interrupt flags before
  enabling IRQs
- Drop DT match table. The PCI core does not use it for probing, and PCI
  drivers don't need the DT alias.
- Drop mrvl_mhu_driver.driver.name, since it's overwritten by PCI core
- Move PCI ID table right above the struct pci_driver

v8:
 - Depend on PCI_MSI instead of PCI
 - Clear any remaining interrupt bits before enabling IRQs
 - Do not register devm action for pci_free_irq_vectors(), as
   pcim_enable_device() is used.
 - Set txpoll period to 5ms

v7:
 - (ARM64 || COMPILE_TEST) && 64BIT -> ARM64 || (COMPILE_TEST && 64BIT)
 - Add "ARBITRARY_VALUE" macro for the arbitrary value written to the
   mailbox
 - Add macros to define the register bases
 - Remove useless <include/acpi.h> include
 - Drop some newlines, enforce inverted christmas tree
 - Invert branch in IRQ handler to reduce nesting
 - Add call to pci_set_master(pdev)
 - Probe using "pci177d,a067" compatible string

v6:
 - Probe using the marvell,octeontx-mhu string

v5:
 - Probe driver using the base compatible string

v4:
 - Use readq / writeq instead of ioread64 / iowrite64, which aren't
   available on every arch.

v3:
 - Request an interrupt vector of exactly 3 interrupts
 - Pass IRQF_NO_AUTOEN to devm_request_irq()
 - Invert success condition of mrvl_mhu_last_tx_done()

v2:
 - Add Kconfig dependency on PCI
 - Order includes properly
 - Remove duplicated macros
 - Pass a pointer to the "mhu" variable to mrvl_mhu_setup_irq(), instead
   of getting it from drvdata. Then we don't even need to set drvdata.
 - Use devm functions unconditionally. This fixes an issue where
   pci_free_irq_vectors() was called while IRQs were still in place.
   It also allows to drop mrvl_mhu_remove().
 - Use pcim_iomap_region() instead of pcim_request_region() +
   pcim_iomap().
 - Enable IRQ in .startup(), disable it in .shutdown().
 - ACK the IRQ after calling mbox_chan_received_data()
 - Fix register used for polling TX done
 - Clean up macros
---
 MAINTAINERS                   |   1 +
 drivers/mailbox/Kconfig       |  11 ++
 drivers/mailbox/Makefile      |   2 +
 drivers/mailbox/marvell_mhu.c | 212 ++++++++++++++++++++++++++++++++++
 4 files changed, 226 insertions(+)
 create mode 100644 drivers/mailbox/marvell_mhu.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0d575f85283b..b4c2616d0ff5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16192,6 +16192,7 @@ M:	Sujeet Baranwal <sbaranwal@marvell.com>
 M:	George Cherian <gcherian@marvell.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
+F:	drivers/mailbox/marvell_mhu.c
 
 MARVELL MV643XX ETHERNET DRIVER
 M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
index cd51b05b9ff3..0e88af5a20f8 100644
--- a/drivers/mailbox/Kconfig
+++ b/drivers/mailbox/Kconfig
@@ -218,6 +218,17 @@ config MAILBOX_TEST
 	  Test client to help with testing new Controller driver
 	  implementations.
 
+config MARVELL_MHU
+	tristate "Marvell Message Handling Unit"
+	depends on ARM64 || (COMPILE_TEST && 64BIT)
+	depends on PCI_MSI && OF
+	help
+	  This driver adds support for Marvell MHU controller.
+	  The MHU mailbox is used by SCMI for OcteonTX and OcteonTX2
+	  to control various aspects of platform operation like cpufreq
+	  or sensors. The controller supports single channel to SCP.
+	  Say Y here to build this module. If unsure say N.
+
 config POLARFIRE_SOC_MAILBOX
 	tristate "PolarFire SoC (MPFS) Mailbox"
 	depends on HAS_IOMEM
diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
index e6c69e331003..d93821ca05d5 100644
--- a/drivers/mailbox/Makefile
+++ b/drivers/mailbox/Makefile
@@ -52,6 +52,8 @@ obj-$(CONFIG_BCM_PDC_MBOX)	+= bcm-pdc-mailbox.o
 
 obj-$(CONFIG_BCM_FLEXRM_MBOX)	+= bcm-flexrm-mailbox.o
 
+obj-$(CONFIG_MARVELL_MHU)	+= marvell_mhu.o
+
 obj-$(CONFIG_POLARFIRE_SOC_MAILBOX)	+= mailbox-mpfs.o
 
 obj-$(CONFIG_MCHP_SBI_IPC_MBOX)		+= mailbox-mchp-ipc-sbi.o
diff --git a/drivers/mailbox/marvell_mhu.c b/drivers/mailbox/marvell_mhu.c
new file mode 100644
index 000000000000..b7aec176ce81
--- /dev/null
+++ b/drivers/mailbox/marvell_mhu.c
@@ -0,0 +1,212 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Marvell Message Handling Unit
+ *
+ * Copyright (c) 2023, 2026 Marvell
+ */
+
+#define DRIVER_NAME	"marvell-mhu"
+
+#define pr_fmt(fmt)	DRIVER_NAME ": " fmt
+
+#include <linux/device/devres.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/mailbox_controller.h>
+#include <linux/pci.h>
+
+#define XCP_IS_SCP		0x0
+#define DEV_IS_AP0		0x2
+#define SCP_TO_AP_INTERRUPT	2
+#define INT_VECS		3
+#define ARBITRARY_VALUE		0xff
+
+/* Device->XCP mailbox */
+#define DEV_TO_XCP_MBOX			0xE1000
+
+/* Device->XCP Interrupt status register */
+#define DEV_TO_XCP_MBOX_INT		0xE1C00
+
+/* XCP->Device mailbox */
+#define XCP_TO_DEV_MBOX			0xD1000
+
+/* XCP->Device Interrupt status register */
+#define XCP_TO_DEV_MBOX_INT		0xD1C00
+
+/* XCP->Device Interrupt Enable register */
+#define XCP_TO_DEV_MBOX_INT_EN_W1S	0xD1C40
+
+/* XCP->Device Interrupt Disable register */
+#define XCP_TO_DEV_MBOX_INT_EN_W1C	0xD1CC0
+
+struct mrvl_mhu {
+	/* SCP link information */
+	void __iomem *base; /* tx_reg, rx_reg */
+	struct mbox_controller ctrl;
+	struct mbox_chan chan;
+};
+
+static inline u64 xcp_dev_reg_offset(u64 offt, u64 xcp, u64 dev)
+{
+	return offt | xcp << 36 | dev << 4;
+}
+
+/* Get the register offset used for the AP0 (main processor) <-> SCP co-processor mailbox */
+static inline u64 scp_ap0(u64 offt)
+{
+	return xcp_dev_reg_offset(offt, XCP_IS_SCP, DEV_IS_AP0);
+}
+
+static irqreturn_t mrvl_mhu_rx_interrupt(int irq, void *p)
+{
+	struct mrvl_mhu *mhu = p;
+	u64 val;
+
+	/* Read interrupt status register */
+	val = readq(mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
+	if (!val)
+		return IRQ_NONE;
+
+	/* Poke mbox */
+	mbox_chan_received_data(&mhu->chan, NULL);
+
+	/* Clear the interrupt */
+	writeq(1ul, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
+
+	return IRQ_HANDLED;
+}
+
+static int mrvl_mhu_send_data(struct mbox_chan *chan, void *data)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	/* signal SCP */
+	writeq(ARBITRARY_VALUE, mhu->base + scp_ap0(DEV_TO_XCP_MBOX));
+
+	return 0;
+}
+
+static bool mrvl_mhu_last_tx_done(struct mbox_chan *chan)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	return !readq(mhu->base + scp_ap0(DEV_TO_XCP_MBOX_INT));
+}
+
+static int mrvl_mhu_startup(struct mbox_chan *chan)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	/* Clear any pending interrupt. */
+	writeq(1ul, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
+
+	writeq(1ul, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT_EN_W1S));
+
+	return 0;
+}
+
+static void mrvl_mhu_shutdown(struct mbox_chan *chan)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	writeq(1ul, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT_EN_W1C));
+
+	/* Clear any pending interrupt. */
+	writeq(1ul, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
+
+	/* Flush PCI writes with a readq() */
+	readq(mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
+}
+
+static const struct mbox_chan_ops mrvl_mhu_chan_ops = {
+	.startup = mrvl_mhu_startup,
+	.shutdown = mrvl_mhu_shutdown,
+	.send_data = mrvl_mhu_send_data,
+	.last_tx_done = mrvl_mhu_last_tx_done,
+};
+
+static int mrvl_mhu_setup_irq(struct mrvl_mhu *mhu, struct pci_dev *pdev)
+{
+	struct device *dev = &pdev->dev;
+	int nvec, irq;
+
+	/* Make sure IRQ generation is disabled */
+	mrvl_mhu_shutdown(&mhu->chan);
+
+	nvec = pci_alloc_irq_vectors(pdev, INT_VECS, INT_VECS, PCI_IRQ_MSIX);
+	if (nvec < 0)
+		return nvec;
+
+	irq = pci_irq_vector(pdev, SCP_TO_AP_INTERRUPT);
+	if (irq < 0)
+		return irq;
+
+	return devm_request_irq(dev, irq, mrvl_mhu_rx_interrupt,
+				0, "mvl-mhu", mhu);
+}
+
+static int mrvl_mhu_probe(struct pci_dev *pdev, const struct pci_device_id *id)
+{
+	struct device *dev = &pdev->dev;
+	struct mrvl_mhu *mhu;
+	int ret;
+
+	/* Only support PCI devices with a corresponding OF node. */
+	if (!dev->of_node)
+		return -ENODEV;
+	if (!of_device_is_compatible(dev->of_node, "pci177d,a067"))
+		return -EINVAL;
+
+	mhu = devm_kzalloc(dev, sizeof(*mhu), GFP_KERNEL);
+	if (!mhu)
+		return -ENOMEM;
+
+	mhu->chan = (struct mbox_chan) {
+		.con_priv = mhu,
+	};
+
+	mhu->ctrl = (struct mbox_controller){
+		.chans = &mhu->chan,
+		.num_chans = 1,
+		.txdone_poll = true,
+		.txpoll_period = 5,
+		.ops = &mrvl_mhu_chan_ops,
+		.dev = dev,
+	};
+
+	ret = pcim_enable_device(pdev);
+	if (ret)
+		return ret;
+
+	pci_set_master(pdev);
+
+	mhu->base = pcim_iomap_region(pdev, 0, DRIVER_NAME);
+	if (IS_ERR(mhu->base))
+		return PTR_ERR(mhu->base);
+
+	/* Configure IRQ from SCP to AP */
+	ret = mrvl_mhu_setup_irq(mhu, pdev);
+	if (ret)
+		return ret;
+
+	return devm_mbox_controller_register(dev, &mhu->ctrl);
+}
+
+#define PCI_DEVICE_ID_CAVIUM_OCTEON_MHU	0xa067
+static const struct pci_device_id mrvl_mhu_ids[] = {
+	{ PCI_VDEVICE(CAVIUM, PCI_DEVICE_ID_CAVIUM_OCTEON_MHU) },
+	{ 0 },
+};
+MODULE_DEVICE_TABLE(pci, mrvl_mhu_ids);
+
+static struct pci_driver mrvl_mhu_driver = {
+	.name = DRIVER_NAME,
+	.id_table = mrvl_mhu_ids,
+	.probe = mrvl_mhu_probe,
+};
+module_pci_driver(mrvl_mhu_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Marvell Message Handling Unit");
+MODULE_AUTHOR("Sujeet Baranwal <sbaranwal@marvell.com>");
+MODULE_AUTHOR("George Cherian <gcherian@marvell.com>");
-- 
2.47.3

