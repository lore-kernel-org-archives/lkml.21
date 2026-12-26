Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798273488;
	b=MtKFgh8f5qY0EV3NsfBkcFEHL02X/EXuOROAYoCROZQFP2rZQyZPZAQSgwXgPNXOuaAb
	 MWL3/wJj28UtfZiMuKxcWKTnoFPStFyduRKP4iCHMrjXloRvfEK+BkHtVxUXCtvU6KAmw
	 FAsi/23TOtbl+6XMVLuennrI1Fz+JlcyVeppag3YFjTRbFhPIcHlxiijoYH0yQnIToOR+
	 pVyV8HDgl4D89gEwOiDMTgrnXzjaNMRc+M/fU3quziYe1vp7B6cbZjTESztCnzdv23x4r
	 MwhK8o2sWa42bxPqaGNxNPoZYS+SMWkC577iZtqRzFpLTixXmcwTkJJGpO+ermXY7KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273488;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VutDV+IntVwdkeVc3tr3j/kp5VWrIrBfYK/h16cypdo=;
	b=ivDNk8JOpVRLRyYUTUwiL2MQgkGMpIBoONPtxLf3ckTu6u/OgpkpKTRwBmljAH2PjVBb
	 WdVEbRJWQkQYzaCrEunG8ztNa/fChGUdRHKSGOqik1Qbn13AGrLkJHpUEjeMOIofCEukM
	 Zks9UFMNn8f3R6LMUG/dhTotvtwB8GB3GKrVZ1a97QyQMDYLe98FayZ3UTxS3quSSVZhW
	 VwZBzUHPh0nm7+Tz/8PilYMnJx2/HslybuPzsMbEsjHROca6bpR1qHK5j7B84RFRxYbIF
	 EgHO3XIuj3xcK6/VBXU+KWDm9kqSk7h9od1wBAI5hnpZGvy1PHA8OnRwRn8n2C8urGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcJ6CWIS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F404606A333;
	Sat, 26 Dec 2026 08:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcJ6CWIS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798273488;
	b=LFGA6CPp4bcgPp8F3X+RjDDLqbsA9XuUM4+0dQV4llKUaN8QQzXIoLpL+yYrCYC1Nt7Z
	 Cp3uSQr69BaFjvnh+PBScSItVP6hud6PZRbd/qrSPGec/9MWSFc80JE6qD7nMwFk5wako
	 EUUxn2mS0GJwzAXyHAhUYqgr1s877Cd4tBMKzqpYZyQ+mhdhkUDhu0QyJfrWenE/JgBUJ
	 ZolCYlq1JH9F5YoaedWfn8R3IEe7iz1RLovXhlthL/Pe5gUZh++UnQ/2Db63DtT/bWM0J
	 GXMcmF4jmkP4kyZlUqxw4qF3LlERPvWf5dM3+WXFYJUHryKMqmuq9A+1oHa8QYDt3ZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798273488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VutDV+IntVwdkeVc3tr3j/kp5VWrIrBfYK/h16cypdo=;
	b=Lf3sQhlK7h02XgeCL4IJffZXeH4UDWpc0Z7pv2vMfAdqkCEwIMwDYOp8HWf/mAtmrBF1
	 lt+CrCtHgGlUHF4AKD6Q5k3pvNReqfioZUymUppxgmtnRQGMod1ssscepB1mxlpBTdT/h
	 /eJcXcRI6LdR0uAfiTwxPlpkmrjTSYR259lQ1jAWK8cWTt0YnyTSTfOVp6l0rnb9aT0LB
	 /+9hi0PQYlICxYWj/sNhKUpOYcHvEKV48S0zE6o43Scga34v8P2fIWhfM6odivuiN1GQ4
	 YLAlBJCs1c4hOmHTgzZtB6EjxZppsfnm43ZtkK1WemD9r27q70r5y+NwOpFP96hM01A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 07E9D1F000DC;
	Sat, 26 Dec 2026 08:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273488;
	bh=VutDV+IntVwdkeVc3tr3j/kp5VWrIrBfYK/h16cypdo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NcJ6CWIS++PlyU7PWTrI/fbinjSKNjaUn6b4IsBH43bAYshNbIltnXX/mr7vh2CB2
	 8FlBwUya5wy4qmGPOI2Hf7nPG/On4kT1K3+oJp+o1eB0cWI+PAn22h0WLDc1oLx5Ts
	 Tf2g6YQuA2dCiJBkqvIUVOQrADPxCr2nHk9sCVrB7CyYdO+UDx5qMd++KFPIpSi9D1
	 xz+ZDG6rGNxwvKH+nboTnKyLdb3dBvlkZoSYvjY4EY64r8XgCrxZSjIPOJ5Uq3mpzQ
	 pdCy77ip+s2WMpivA7MrgscvyTtNjz6cFulDmrcLB/R57DT0zU1SbVu0qhDtUI/4DZ
	 93ScvQ8qLd6Rw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87AEC57B9D;
	Sat, 26 Dec 2026 08:24:46 +0000 (UTC)
From: Vyacheslav Yurkov via B4 Relay <devnull+V.Yurkov.EXT.bruker.com@kernel.org>
Date: Sat, 26 Dec 2026 08:24:37 +0000
Subject: [PATCH v5 2/2] bus: Add Altera AXI Timeout Bridge driver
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
Message-Id: <20261226-feature-timeout-ip-v5-2-8bdfccb30891@bruker.com>
References: <20261226-feature-timeout-ip-v5-0-8bdfccb30891@bruker.com>
In-Reply-To: <20261226-feature-timeout-ip-v5-0-8bdfccb30891@bruker.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Vyacheslav Yurkov <uvv.mail@gmail.com>, 
 Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798273485; l=10328;
 i=V.Yurkov.EXT@bruker.com; s=20260318; h=from:subject:message-id;
 bh=Psbn0XguQgMSkkzyZDD/9mIHuECt1t21lkO0H8wlBiY=;
 b=qvfQOVyGu9gIAAvyPQusSX1EU62Lg4BYcZtV0MJeI2EosUmwORJ+uxhdpLJUPIdcWza0zCUAA
 EORqt5/MVo7D5iHeAN42hDGuCiOyarJeXJPBRQIHJj8EmQH32Ao3gwV
X-Developer-Key: i=V.Yurkov.EXT@bruker.com; a=ed25519;
 pk=snJmgYVOKlp7aQtK9tWnEI7QTYxpPpJJvxdVsnxA7Fk=
X-Endpoint-Received: by B4 Relay for V.Yurkov.EXT@bruker.com/20260318 with
 auth_id=686
X-Original-From: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Reply-To: V.Yurkov.EXT@bruker.com
Content-Transfer-Encoding: 8bit

From: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>

The Altera AXI Timeout Bridge sits between an AXI host and peripherals
in the FPGA fabric. When a peripheral fails to respond, the bridge
completes the transaction with an error response instead of letting
the host hang, raises an interrupt, and latches the address of the
timed-out transaction.

Add a driver that populates the peripherals behind the bridge as child
devices and handles the timeout interrupt. On each timeout, the driver
logs the address, clears the interrupt, and notifies user space through
sysfs:

  irq_count             number of timeouts since the driver was bound
  last_timeout_address  address of the most recent timed-out transaction

last_timeout_address supports poll(), so a monitoring application can
wait for timeouts without busy-polling.
The sysfs group is registered manually in order to get the kernfs node
in probe, .dev_groups would register it after the probe is already done.

On the host, the error response is reported as an external abort.

Signed-off-by: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
---
 .../ABI/testing/sysfs-driver-altera-timeout-bridge |  21 +++
 MAINTAINERS                                        |   7 +
 drivers/bus/Kconfig                                |  13 ++
 drivers/bus/Makefile                               |   1 +
 drivers/bus/altera-timeout-bridge.c                | 183 +++++++++++++++++++++
 5 files changed, 225 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-driver-altera-timeout-bridge b/Documentation/ABI/testing/sysfs-driver-altera-timeout-bridge
new file mode 100644
index 000000000000..7af69e74668f
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-driver-altera-timeout-bridge
@@ -0,0 +1,21 @@
+What:       /sys/bus/platform/devices/<dev>/irq_count
+Date:       October 2026
+KernelVersion:  7.5
+Contact:    Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
+Description:
+        (RO) Number of transaction timeouts reported by the
+        Altera AXI Timeout Bridge since the driver was bound.
+
+What:       /sys/bus/platform/devices/<dev>/last_timeout_address
+Date:       October 2026
+KernelVersion:  7.5
+Contact:    Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
+Description:
+        (RO) Address of the most recent transaction that timed
+        out, reported as the translated CPU address, formatted as
+        a hexadecimal number with a 0x prefix. Reads 0x0 until
+        the first timeout occurs.
+
+        The attribute supports poll(): user space can wait for
+        POLLPRI | POLLERR to be notified of each new timeout,
+        re-reading the attribute from offset 0 afterwards.
diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..80c1f374bcc3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1004,6 +1004,13 @@ ALPS PS/2 TOUCHPAD DRIVER
 R:	Pali Rohár <pali@kernel.org>
 F:	drivers/input/mouse/alps.*
 
+ALTERA AXI TIMEOUT BRIDGE DRIVER
+M:	Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
+S:	Maintained
+F:	Documentation/ABI/testing/sysfs-driver-altera-timeout-bridge
+F:	Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-1.0.yaml
+F:	drivers/bus/altera-timeout-bridge.c
+
 ALTERA MAILBOX DRIVER
 M:	Tien Sung Ang <tiensung.ang@altera.com>
 S:	Maintained
diff --git a/drivers/bus/Kconfig b/drivers/bus/Kconfig
index e4b1db809187..e0c8c0a6a932 100644
--- a/drivers/bus/Kconfig
+++ b/drivers/bus/Kconfig
@@ -247,6 +247,19 @@ config DA8XX_MSTPRI
 	  configuration. Allows to adjust the priorities of all master
 	  peripherals.
 
+config ALTERA_TIMEOUT_BRIDGE
+	tristate "Altera AXI Timeout Bridge bus"
+	depends on ARCH_INTEL_SOCFPGA || COMPILE_TEST
+	depends on OF && HAS_IOMEM
+	help
+	  Driver for the Altera AXI Timeout Bridge, an FPGA IP core that
+	  sits between an AXI host and peripherals in the FPGA fabric.
+	  When a peripheral does not respond in time, the bridge
+	  terminates the transaction with an error response and raises
+	  an interrupt. This driver populates the peripherals behind the
+	  bridge and reports the address of each timed-out transaction
+	  through sysfs.
+
 source "drivers/bus/fsl-mc/Kconfig"
 source "drivers/bus/mhi/Kconfig"
 
diff --git a/drivers/bus/Makefile b/drivers/bus/Makefile
index a01f97fef3e8..ad4e6d7b1e49 100644
--- a/drivers/bus/Makefile
+++ b/drivers/bus/Makefile
@@ -39,6 +39,7 @@ obj-$(CONFIG_UNIPHIER_SYSTEM_BUS)	+= uniphier-system-bus.o
 obj-$(CONFIG_VEXPRESS_CONFIG)	+= vexpress-config.o
 
 obj-$(CONFIG_DA8XX_MSTPRI)	+= da8xx-mstpri.o
+obj-$(CONFIG_ALTERA_TIMEOUT_BRIDGE)	+= altera-timeout-bridge.o
 
 # MHI
 obj-y				+= mhi/
diff --git a/drivers/bus/altera-timeout-bridge.c b/drivers/bus/altera-timeout-bridge.c
new file mode 100644
index 000000000000..61d49b4023a7
--- /dev/null
+++ b/drivers/bus/altera-timeout-bridge.c
@@ -0,0 +1,183 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Altera AXI Timeout Bridge Bus Driver
+ *
+ * Copyright (C) 2026 Bruker Corporation
+ */
+
+#include <linux/atomic.h>
+#include <linux/interrupt.h>
+#include <linux/io-64-nonatomic-lo-hi.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/spinlock.h>
+#include <linux/sysfs.h>
+
+#define ALTERA_TIMEOUT_BRIDGE_REG_IRQ_STATUS_RESET 0x00
+#define ALTERA_TIMEOUT_BRIDGE_REG_TIMED_OUT_ADDRESS_LO 0x08
+#define ALTERA_TIMEOUT_BRIDGE_REG_TIMED_OUT_ADDRESS_HI 0x0C
+
+struct altera_timeout_bridge_data {
+	struct device *dev;
+	void __iomem *bridge_registers;
+	atomic_t irq_count;
+	u64 last_timeout_address;
+	struct of_range range;
+	spinlock_t lock;
+	struct kernfs_node *irq_node;
+};
+
+static ssize_t last_timeout_address_show(struct device *dev,
+					 struct device_attribute *attr,
+					 char *buf)
+{
+	struct altera_timeout_bridge_data *driver_data = dev_get_drvdata(dev);
+	u64 addr;
+
+	scoped_guard(spinlock_irqsave, &driver_data->lock) {
+		addr = driver_data->last_timeout_address;
+	}
+
+	return sysfs_emit(buf, "0x%016llx\n", addr);
+}
+
+static ssize_t irq_count_show(struct device *dev,
+			      struct device_attribute *attr,
+			      char *buf)
+{
+	struct altera_timeout_bridge_data *driver_data = dev_get_drvdata(dev);
+
+	return sysfs_emit(buf, "%u\n", atomic_read(&driver_data->irq_count));
+}
+
+static DEVICE_ATTR_RO(last_timeout_address);
+static DEVICE_ATTR_RO(irq_count);
+
+static struct attribute *altera_timeout_bridge_sysfs_attrs[] = {
+	&dev_attr_last_timeout_address.attr,
+	&dev_attr_irq_count.attr,
+	NULL /* sentinel */
+};
+
+static const struct attribute_group altera_timeout_bridge_sysfs_group = {
+	.attrs = altera_timeout_bridge_sysfs_attrs,
+};
+
+static irqreturn_t altera_timeout_bridge_isr(int irq, void *data)
+{
+	struct altera_timeout_bridge_data *driver_data = data;
+	u64 raw, addr;
+
+	atomic_inc(&driver_data->irq_count);
+
+	/* Read and print the timed-out address. If the ADDRESS_WIDTH of more
+	 * than 32 bits, two CSR reads (from addresses 0x8 and 0xc) are
+	 * required to get the complete address, given that the data width
+	 * of the CSR interface is only 32 bits wide.
+	 */
+	raw = lo_hi_readq(driver_data->bridge_registers +
+		ALTERA_TIMEOUT_BRIDGE_REG_TIMED_OUT_ADDRESS_LO);
+	addr = driver_data->range.cpu_addr +
+		(raw - driver_data->range.bus_addr);
+
+	spin_lock(&driver_data->lock);
+	driver_data->last_timeout_address = addr;
+	spin_unlock(&driver_data->lock);
+
+	dev_err_ratelimited(driver_data->dev, "timeout at 0x%llx\n", addr);
+
+	/* Reset IRQ status in the bridge */
+	writel(0x1,
+		driver_data->bridge_registers +
+		ALTERA_TIMEOUT_BRIDGE_REG_IRQ_STATUS_RESET);
+	/* notify the user space */
+	sysfs_notify_dirent(driver_data->irq_node);
+
+	return IRQ_HANDLED;
+}
+
+static void altera_timeout_bridge_put_dirent(void *data)
+{
+	sysfs_put(data);
+}
+
+static int altera_timeout_bridge_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct altera_timeout_bridge_data *driver_data;
+	struct of_range_parser parser;
+	int ret;
+	int irq;
+
+	driver_data = devm_kzalloc_obj(dev, *driver_data);
+	if (!driver_data)
+		return -ENOMEM;
+
+	spin_lock_init(&driver_data->lock);
+	driver_data->dev = dev;
+	platform_set_drvdata(pdev, driver_data);
+
+	driver_data->bridge_registers = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(driver_data->bridge_registers))
+		return PTR_ERR(driver_data->bridge_registers);
+
+	ret = of_range_parser_init(&parser, dev->of_node);
+	if (ret)
+		return dev_err_probe(dev, ret, "invalid ranges\n");
+
+	if (!of_pci_range_parser_one(&parser, &driver_data->range))
+		return dev_err_probe(dev, -EINVAL, "missing ranges entry\n");
+
+	if (driver_data->range.cpu_addr == OF_BAD_ADDR)
+		return dev_err_probe(dev, -EINVAL, "untranslatable ranges entry\n");
+
+	ret = devm_device_add_group(dev, &altera_timeout_bridge_sysfs_group);
+	if (ret)
+		return ret;
+
+	driver_data->irq_node = sysfs_get_dirent(dev->kobj.sd, "last_timeout_address");
+	if (!driver_data->irq_node)
+		return -ENOENT;
+
+	ret = devm_add_action_or_reset(dev, altera_timeout_bridge_put_dirent,
+				       driver_data->irq_node);
+	if (ret)
+		return ret;
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return irq;
+
+	ret = devm_request_irq(dev, irq,
+			       altera_timeout_bridge_isr,
+			       0,
+			       dev_name(dev),
+			       driver_data);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to request IRQ\n");
+
+	return devm_of_platform_populate(dev);
+}
+
+static const struct of_device_id altera_timeout_bridge_of_match[] = {
+	{ .compatible = "altr,axi-timeout-bridge-22.2", },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, altera_timeout_bridge_of_match);
+
+static struct platform_driver altera_timeout_bridge_driver = {
+	.probe = altera_timeout_bridge_probe,
+	.driver = {
+		.name = "axi-timeout-bridge",
+		.of_match_table = altera_timeout_bridge_of_match,
+	},
+};
+
+module_platform_driver(altera_timeout_bridge_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Altera AXI Timeout Bridge Bus");
+MODULE_AUTHOR("Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>");

-- 
2.34.1


