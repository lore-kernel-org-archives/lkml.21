Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336957;
	b=Mi4flqlDshhN+/Xax5UldcVkzxv7D0+mq9nPjEIcsWCEy4yLb9ks6BIe3oJeBQHbXaPC
	 k/73CCacl5W+pyCWxlEP7qmn+L65SohuhbZpjy19pSFM+5z7pWtK24LPCZki3Gr9G5Ie5
	 7qHDKjV5nZPIB9GdC/kDHaP1YaXaVwW+VjNrGgBiXNQxYHrcP8LK6Xuv3+oX7/R3w7JBC
	 LM6mVXIFLA+L6D3bRxAj0d8BFJz65ZAt/6LgHngA9k5oM8EaOtUNAakk3YzD5CCvOM53Q
	 zx0MY169psg4j55fomyxuD/WV3j6u1/Xj4QFASqQmQfZJ/uDbz2DRW8PsGq6uha42NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336957;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=tjq4+nwWNRipz7kZ9B3RPcptjgZiVOpwKpdJ0qMhrqo=;
	b=1cQo/G76V7BB0UOtnvU9dSCtdDfKTPDEJsxWDe+//4ulG+JgExDuTgZsZ4M4P+B0gJ+6
	 uJEpj2prz88BTA8tZ+LrbLjZMxD47AFwENyHfNm9PoBNKfUN20W2vBfcO4GaaP0mSA1+d
	 xEmJQKt04eQ7ddTCJ+wsb/MtQ2MUQhUJ65Lb8q4oSQqGwmq7k9vs8ZuWBXwYCe4FHl33C
	 d02n4LkQXsXMhwoNXRnmraEF6s8jbzyPk5DOlNRFapWR/dzfFk4+N633nuijhv7dxgWdC
	 eTff7MYJd86XnR76US/3/Gn31R9pbnoblcZxDUHg/D83tFnvs2zS2Y+/nIOSJBdpvcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ziHUt4GE;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86D9606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C86D9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ziHUt4GE
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4DEDA1A1AC4;
	Tue, 15 Dec 2026 12:15:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 22A7460080;
	Tue, 15 Dec 2026 12:15:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 70581103C1447;
	Tue, 15 Dec 2026 13:15:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797336950; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=tjq4+nwWNRipz7kZ9B3RPcptjgZiVOpwKpdJ0qMhrqo=;
	b=ziHUt4GEr0vO6fh8nF56ZXdALxXPaEIQkozonZx86wu6riRvFEy7L8UBvJxDaPArBAdlyr
	YtFtD4uRCW6vOYem1zmq8MJgzYoPG9PrV+yaO8S+t4WOpbJmjTslueLv/UlFWj81OHrxv+
	o7JHQbLe36p8NiHPKQowzJIPXDUaMxC5n8XeOqIyAADP9iJGVWXqAJfC9acuDG897GLnHJ
	dAYz6xSkZr/AShZac87yjDbgOwe9EQwZR/WDhYP4mpNBrK1we8zuaUFLzwzQ8G3sKkYXT4
	H4m1XJaZiF27T/0yJZ7KrQwrSqL7K5c9vUnZIDVbd4ADhi8OyVsFgWT2uon49g==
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
Subject: [PATCH v10 2/2] mailbox: marvell-mhu: add Marvell MHU driver
Date: Tue, 15 Dec 2026 13:15:21 +0100
Message-ID: <20261215121521.63446-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215121521.63446-1-paul.cercueil@bootlin.com>
References: <20261215121521.63446-1-paul.cercueil@bootlin.com>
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
 drivers/mailbox/marvell_mhu.c | 208 ++++++++++++++++++++++++++++++++++
 4 files changed, 222 insertions(+)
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
index 000000000000..5a4f47d594bf
--- /dev/null
+++ b/drivers/mailbox/marvell_mhu.c
@@ -0,0 +1,208 @@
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
+	int irq;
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
+	val = readq(mhu->base + scp_ap0(XCP_TO_DEV_MBOX));
+
+	/* Poke mbox */
+	mbox_chan_received_data(&mhu->chan, &val);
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
+	writeq((uintptr_t)data, mhu->base + scp_ap0(DEV_TO_XCP_MBOX));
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
+	/* Clear any pending interrupt. Make sure the write is flushed before the IRQ enable. */
+	writeq(1ul, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
+	readq(mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT));
+
+	writeq(1ul, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT_EN_W1S));
+	enable_irq(mhu->irq);
+
+	return 0;
+}
+
+static void mrvl_mhu_shutdown(struct mbox_chan *chan)
+{
+	struct mrvl_mhu *mhu = chan->con_priv;
+
+	disable_irq(mhu->irq);
+	writeq(1ul, mhu->base + scp_ap0(XCP_TO_DEV_MBOX_INT_EN_W1C));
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

