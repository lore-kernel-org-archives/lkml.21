Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989693;
	b=FEc/IgXIBF10xu8oy3gndfioQR8oSL5uhXidiISdg2dJR+e5BuWELKNtJvpVnE5EyoCO
	 FZYmj7AbQTr1dnTCB+/Y29vdWfWgWIJlbRFn4lRWYdIlG+sFbuHfzFO/pRGO3Gu/Rtm7x
	 42qMvpqYc13ZSj3ibJW+fBudu+5cukTOuRZpuYxKYRiLf2tZhXa7GbXkjQSK2mktFqMns
	 6V5qFwM49EkqNr0YgPr7EnANg4QvE+nKgv2Liz+nUnp+FpS/vTY9KwhT/JFlsj7UXGLho
	 EmD1xC+p1kl0GZWm27WHwY67hM9agUVbs2ShN41yTfY3WsWP/E5D2BHf2GYhyGPtE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989693;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=OC9NGglDcGi8i0nb5Wgl24lKkq69sVyfjBzAGupYkbo=;
	b=4n5tafdilcMu2IAMyOVIPcLSzfxcuy2B7aFIf+WtTLeLC9/oaS+tIn9QG3zbgMYR4jdu
	 KPgWSECEnBXNOEOQAX4SzVyHnjlcO/9uQHcwUNaPBheHNKCfe+tgoUJClGXuYIO10iDuP
	 G0AbmubUBUyuBT+mlu5zwWBV/9Hn7WyCKCFTcY3ED7JNg/tp8ClYZIvvsTYQMTlL3G7b8
	 eGZnateaeLhjw4K2guTtoQoQnc/9DPo3KkTr4IhdIXNraV2PKNdSOsG0czrAQ5JjYG1Tj
	 0plR0NT+IDxaWVWIaSrv3hEcp7TaRDB4Q2EieJSt5TnfcBjJJFMzpHIlt/5aLDP9bNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FYhpMQNy;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F8A606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F8A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FYhpMQNy
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1AED3C000A4;
	Fri, 11 Dec 2026 11:48:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2F38260223;
	Fri, 11 Dec 2026 11:48:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 72D7511ED00B3;
	Fri, 11 Dec 2026 12:48:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796989686; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=OC9NGglDcGi8i0nb5Wgl24lKkq69sVyfjBzAGupYkbo=;
	b=FYhpMQNytlKAGKt77O9R79MWqLIFJx+0KSjNXIo+FDmzreaJAtRjV7Mi6AmjK8Nk2VP6la
	2Mu7MefVxpf+fp4aO7cCJQMuVqrIDNUpfqij5GQ36SoH6L9q+E7i4Tb6v+rD/tO50UbcK5
	kioIp/rGeDPMS5/BImMlSvazMepMy3PvJhF3PYMbMDdtSXraEb5VCL0WP6kWfKeYdfl5pJ
	8JRegjMUTxVouRbIsyFoPYlpSCXccIs4afUn2Ue76qP/QIxx+jzbFfrBTxFbpXuvVEpKyr
	WoykDrJD0OMDXgUaQQGVRTu+i9HSAV2ajWb+e1dAV+QtJlp6UqPMK8DWnkD+Ng==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	George Cherian <gcherian@marvell.com>,
	Sujeet Baranwal <sbaranwal@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v8 2/2] mailbox: marvell-mhu: add Marvell MHU driver
Date: Fri, 11 Dec 2026 12:47:50 +0100
Message-ID: <20261211114750.102115-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211114750.102115-1-paul.cercueil@bootlin.com>
References: <20261211114750.102115-1-paul.cercueil@bootlin.com>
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
 drivers/mailbox/marvell_mhu.c | 230 ++++++++++++++++++++++++++++++++++
 4 files changed, 244 insertions(+)
 create mode 100644 drivers/mailbox/marvell_mhu.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 8f6f98acc8fc..06c49bef8390 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15830,6 +15830,7 @@ M:	Sujeet Baranwal <sbaranwal@marvell.com>
 M:	George Cherian <gcherian@marvell.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
+F:	drivers/mailbox/marvell_mhu.c
 
 MARVELL MV643XX ETHERNET DRIVER
 M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
index ab869769e278..554bb8adbf71 100644
--- a/drivers/mailbox/Kconfig
+++ b/drivers/mailbox/Kconfig
@@ -195,6 +195,17 @@ config MAILBOX_TEST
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
index 45dc59bb3e7f..83b26e7bbd27 100644
--- a/drivers/mailbox/Makefile
+++ b/drivers/mailbox/Makefile
@@ -49,6 +49,8 @@ obj-$(CONFIG_BCM_PDC_MBOX)	+= bcm-pdc-mailbox.o
 
 obj-$(CONFIG_BCM_FLEXRM_MBOX)	+= bcm-flexrm-mailbox.o
 
+obj-$(CONFIG_MARVELL_MHU)	+= marvell_mhu.o
+
 obj-$(CONFIG_POLARFIRE_SOC_MAILBOX)	+= mailbox-mpfs.o
 
 obj-$(CONFIG_MCHP_SBI_IPC_MBOX)		+= mailbox-mchp-ipc-sbi.o
diff --git a/drivers/mailbox/marvell_mhu.c b/drivers/mailbox/marvell_mhu.c
new file mode 100644
index 000000000000..bbf135323808
--- /dev/null
+++ b/drivers/mailbox/marvell_mhu.c
@@ -0,0 +1,230 @@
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
+#define SCP_INDEX		0x0
+#define DEV_AP0			0x2
+#define SCP_TO_AP_INTERRUPT	2
+#define INT_VECS		3
+#define ARBITRARY_VALUE		0xff
+
+#define XCP_TO_DEV_MBOX_RINT_BASE	0x000D1C00
+#define XCP_TO_DEV_XCP_MBOX_RINT_BASE	0x000D1C40
+#define DEV_TO_XCP_MBOX_BASE		0x000E1000
+#define DEV_TO_XCP_MBOX_LINT_BASE	0x000E1C00
+
+#define XCP_ADDR(offt, xcp_core, device_id) \
+	((offt) | ((uint64_t)(xcp_core) << 36) | ((uint64_t)(device_id) << 4))
+
+#define DEV_TO_XCP_MBOX_LINT(xcp_core, device_id)  \
+	XCP_ADDR(DEV_TO_XCP_MBOX_LINT_BASE, xcp_core, device_id)
+
+/* The transmit interrupt status register */
+#define AP0_TO_SCP_MBOX_LINT    DEV_TO_XCP_MBOX_LINT(SCP_INDEX, DEV_AP0)
+
+/*
+ * Doorbell-Register: XCP(0..1)_DEV(0..7)_XCP_MBOX
+ * Communication data from devices to XCP. When written, sets
+ * XCP(0..1)_DEV(0..7)_XCP_MBOX.
+ * PS: it doesn't matter what is written into this register,
+ * Attempting to writing 'anything' would cause an interrupt
+ * to the target!
+ */
+#define DEV_TO_XCP_MBOX(xcp_core, device_id) \
+	XCP_ADDR(DEV_TO_XCP_MBOX_BASE, xcp_core, device_id)
+
+/* AP0-to-SCP doorbell */
+#define AP0_TO_SCP_MBOX         DEV_TO_XCP_MBOX(SCP_INDEX, DEV_AP0)
+
+/*  Register offset: Enable interrupt from SCP to AP */
+#define XCP_TO_DEV_XCP_MBOX_RINT_ENA_W1S(xcp_core, device_id) \
+	XCP_ADDR(XCP_TO_DEV_XCP_MBOX_RINT_BASE, xcp_core, device_id)
+
+#define SCP_TO_AP0_MBOX_RINT_ENA_W1S XCP_TO_DEV_XCP_MBOX_RINT_ENA_W1S(SCP_INDEX, DEV_AP0)
+
+/* Rx interrupt from SCP to Non-secure AP (linux kernel) */
+#define XCP_TO_DEV_MBOX_RINT(xcp_core, device_id) \
+	XCP_ADDR(XCP_TO_DEV_MBOX_RINT_BASE, xcp_core, device_id)
+
+/* The receive interrupt status register */
+#define SCP_TO_AP0_MBOX_RINT  XCP_TO_DEV_MBOX_RINT(SCP_INDEX, DEV_AP0)
+
+struct mrvl_mhu {
+	/* SCP link information */
+	void __iomem *base; /* tx_reg, rx_reg */
+	int irq;
+	struct mbox_controller ctrl;
+	struct mbox_chan chan;
+};
+
+static irqreturn_t mrvl_mhu_rx_interrupt(int irq, void *p)
+{
+	struct mrvl_mhu *mhu = p;
+	u64 val;
+
+	/* Read interrupt status register */
+	val = readq_relaxed(mhu->base + SCP_TO_AP0_MBOX_RINT);
+	if (!val)
+		return IRQ_NONE;
+
+	/* Poke mbox */
+	mbox_chan_received_data(&mhu->chan, (void *)&val);
+
+	/* Clear the interrupt */
+	writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT);
+
+	return IRQ_HANDLED;
+}
+
+static int mrvl_mhu_send_data(struct mbox_chan *chan, void *data)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	/* signal SCP */
+	writeq(ARBITRARY_VALUE, mhu->base + AP0_TO_SCP_MBOX);
+
+	return 0;
+}
+
+static bool mrvl_mhu_last_tx_done(struct mbox_chan *chan)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	return !readq(mhu->base + AP0_TO_SCP_MBOX_LINT);
+}
+
+static int mrvl_mhu_startup(struct mbox_chan *chan)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	/* Clear any pending interrupt */
+	writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT);
+
+	/* Enable interrupts only if there is client for data */
+	writeq_relaxed(1ul, mhu->base + SCP_TO_AP0_MBOX_RINT_ENA_W1S);
+
+	enable_irq(mhu->irq);
+
+	return 0;
+}
+
+static void mrvl_mhu_shutdown(struct mbox_chan *chan)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	/* Could be using SCP_TO_AP0_MBOX_RINT_DIS_W1S if we knew where it was */
+	disable_irq(mhu->irq);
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
+	int nvec;
+
+	nvec = pci_alloc_irq_vectors(pdev, INT_VECS, INT_VECS, PCI_IRQ_MSIX);
+	if (nvec < 0)
+		return nvec;
+
+	mhu->irq = pci_irq_vector(pdev, SCP_TO_AP_INTERRUPT);
+	if (mhu->irq < 0)
+		return mhu->irq;
+
+	return devm_request_irq(dev, mhu->irq, mrvl_mhu_rx_interrupt,
+				IRQF_NO_AUTOEN, "mvl-mhu", mhu);
+}
+
+static const struct of_device_id mrvl_mhu_dt_ids[] = {
+	{ .compatible = "pci177d,a067" },
+	{ },
+};
+MODULE_DEVICE_TABLE(of, mrvl_mhu_dt_ids);
+
+#define PCI_DEVICE_ID_CAVIUM_OCTEON_MHU	0xa067
+static const struct pci_device_id mrvl_mhu_ids[] = {
+	{ PCI_VDEVICE(CAVIUM, PCI_DEVICE_ID_CAVIUM_OCTEON_MHU) },
+	{ 0 },
+};
+MODULE_DEVICE_TABLE(pci, mrvl_mhu_ids);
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
+	if (!of_match_node(mrvl_mhu_dt_ids, dev->of_node))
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
+static struct pci_driver mrvl_mhu_driver = {
+	.name = DRIVER_NAME,
+	.id_table = mrvl_mhu_ids,
+	.probe = mrvl_mhu_probe,
+	.driver = {
+		.name = DRIVER_NAME,
+		.of_match_table = mrvl_mhu_dt_ids,
+	},
+};
+module_pci_driver(mrvl_mhu_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Marvell Message Handling Unit");
+MODULE_AUTHOR("Sujeet Baranwal <sbaranwal@marvell.com>");
+MODULE_AUTHOR("George Cherian <gcherian@marvell.com>");
-- 
2.47.3

