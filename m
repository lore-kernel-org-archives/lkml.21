Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894438;
	b=YZgu8kE5CusFeli8KKOX7HUm8y2TgoGPvBErsqryr0lu3Sv6b2OzP9tLu0E0yrYt48yR
	 2rKqnLBhTFc0UEJDX2v+lHVsgHmWlnOWP5X9THFIGNf5IAWKjd8QmwQz2CXfar4Hb+NrK
	 UQF6SUVlBRm/JcbWBiNnbV30Ch31Bz0Y/c+csuUxkALXWNq/OYm468dB1kwB+ZsqMcyDq
	 +sENZQaXILh/o49HNzB4MlFL88gOA+p8GhCM5mTzr1bTpLPP5/MKikqnxxOQDI+XxEpn9
	 3rI7EbbP5YrjE3tFtCUu4FeVHARdWMMTUg6j7pzGF8rnpe3pzI/xpuCYKZz6tU7g5oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bemt+1bVgZ2Ap4aYEJb3e5q+rvcpGsyexh1ASidR/Jg=;
	b=0rtlf556CAiEBpIuryFHj87iOTb6g1avXyIn0tvv3r7StP/55Cv2fZxS/oLr+sP7oEEm
	 pUbfZQ9Pm5Ji4TU3a4QkmwLrBpYiL308q7QWMi0Y0UoxSMDOYPHeISqg7K06iNyQsLpCV
	 CLg7QzN66UGLiFFvT2fEOdvKnqwqEi7h48Ttiv/RAZ5Jo7u4B7SRj7l+EPiWuuc6AFPbn
	 E4gRFGKKVu5K+Cj31yiNvSegcuwknFtUnluU4Z0hSfpqDeOFp6B905zWHxMXbw6OyyQI1
	 o4HL8+vC2oUMPBDLX7+NfxNnP+hx+pgdtZ1FC63Xfv3vKRq85Ik9EqxuBA1lU9X472A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rc8vhYBr;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094B2606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094B2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rc8vhYBr
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-89d6bd67045so413212b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894437; x=1797499237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bemt+1bVgZ2Ap4aYEJb3e5q+rvcpGsyexh1ASidR/Jg=;
        b=Rc8vhYBr/DBDE7xg+Br7Mi4R/7zkUXHyq16cSfctqjm5dBgyU/W3LqH4aVmdj1+Pn+
         wt4O3zJ+7N8aYVPXkPo0xz3d4IbHuKNR+LKdKuxthW/wl6IvfyzRzi2dBxfIH9nK0QK5
         pVv5bX19AvHxkbg/qSRkmBVf51LHl/8EX9j2SHK6NWbZYj/g7E9SDWaVI+6NS087ic+s
         OYD8x4oZK/RKgINfoKk/JT2CoaKZNVlQqmfVCRrsifHvc7SERO9lIROVpc1bYLL6+cIv
         QwM2v3ZJbis6IqQ9HAGGWwqLMnUE+bnEDuBEQXVpgiS2SkmRgmB78BdERDxozEvjh244
         4qHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894437; x=1797499237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bemt+1bVgZ2Ap4aYEJb3e5q+rvcpGsyexh1ASidR/Jg=;
        b=cH3ugmNVd/hrWAIIXnGGZNJ8sVGJLsekceb9EbLeZ3S7XbdgsKw3nhMzFyGZrATnOu
         Psb1FqPqcPWUTg2PIMvNigcowehvjdAcx/LeKvVu2I47vfYU5g7mxsrpwglbc3DDWApE
         0njww3xvkLToihbwsuS8Pyjpz8Jl3b4VES6pHrTjXaFsiVv0sHLuUt01Eu8XHE/eaeBr
         w8sr3HYVyixInDdFTU8wTEZBzrhOrq0Bv9I1SAzbeK25rm6eClG1FiUkDoWt7EF5xo6C
         507pIfESO91iEnlW/UvI4hiBiq+TGT7ocxf6QOy8m9PCfhjtUqbyjhWCSlbGmTmcoHhY
         1sAA==
X-Forwarded-Encrypted: i=1; AL+hErHaSy+3DS58+unsVBzXJ1mpWLbb9UWdBBoUy1e7p1NIR7WlfmJMsc/8MLXwfgmVb37j2aKPL3mhhg7rgJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4/15FXlFCqvBBPTFSH8gmCxORu4j77vktI6QCnfM8EqKjzyS+
	3i7arYB2FYHLkJfYQcXuNWXpBS/1bdeFktspyBVGPUx0E7k3X+id5DKi
X-Gm-Gg: AZFdTZc/duFVHINnSKV61lHQMQVX8smmRhD7IsIWm1L8vRL49dkXsAdQCIdVC2FwsHK
	qqsWYKCoCfyix1WG+T0cdlF1gwxC8ym/lryHpo0TQ04JJCUfmnpFQFqa8aJ1NZK0VOBe+8UyE6m
	2yJ11yd1I40+4+EcMBXuBFFaQJiSmVaZIPKkSxdWisnmGnKac+fk6FQf6wzGc0GGufMjnZGkW1R
	mCtNwzNTu5BSEN31aqp5nn1KLaTnjO8oDC4rVFmkoJP7xPTwfWU4ON/sI/Tz2Sl32TwMlcTIsPd
	3TykG0ppJE+s5jMGyz71Wg4A+z6KFJIzW6OyjU8+reUnGlW2JNWjkchyvf00kMRmQA99l6OLfve
	3JV+sjHOG6f3Dk1QIAfohf5Znb+tUjVZDgske+7Pb250Oh6Tm21pf/VaDdhUdUIN5HIAxuJK9FE
	yRTdgURAeXchDQyyQRJKhvIZaOW/bVcuPQstKRAO1Zw+S4AIdL2N63Ybq8WKJzIzj5aog3/aTYJ
	wXWD77hjNpX9gqy4bF3prKAiPstknEYTBNWmYwKnZx5SmJQx31oXVnb8ovFM8iNkKxRuOOyRyBv
	0/q7EAydIvbMVtMuwgBy3b5itfJX3oMb3Z1nQi1XWSUew3cvdHmDMZKU2Ex644t8RAoEu/U=
X-Received: by 2002:a05:6a00:450b:b0:8df:9f99:edee with SMTP id d2e1a72fcca58-8e6678c129emr1617458b3a.16.1796894437367;
        Thu, 10 Dec 2026 01:20:37 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm3367425b3a.54.2026.12.10.01.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:20:37 -0800 (PST)
From: a0282524688@gmail.com
To: Lee Jones <lee@kernel.org>,
	Ming Yu <tmyu0@nuvoton.com>
Cc: Ming Yu <a0282524688@gmail.com>,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v11 10/13] mfd: nct6694: Extract core device management into a separate module
Date: Thu, 10 Dec 2026 17:18:10 +0800
Message-Id: <20261210091813.2572606-11-a0282524688@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210091813.2572606-1-a0282524688@gmail.com>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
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

From: Ming Yu <a0282524688@gmail.com>

Move the IRQ domain and IDA handling, which do not depend on the
transport, from the USB driver into a new nct6694-core module. The
core retrieves struct nct6694 from the driver data of the transport
device, and the transport keeps registering its own MFD cells.

The USB driver now creates the IRQ domain before submitting the
interrupt URB, and kills the URB before the domain is removed.

No functional change.

Signed-off-by: Ming Yu <a0282524688@gmail.com>
---
Changes in v11:
- Rebased on the dummy_irq_chip change in patch 5.

Changes in v10:
- Rebased on top of "mfd: nct6694: Drop the unused IRQ enable mask";
  the irq_chip moved to nct6694-core.c no longer has
  .irq_enable/.irq_disable.

Changes in v9:
- None.

Changes in v8:
- Pass only the transport device to the core and retrieve struct nct6694
  from its driver data.
- Let the transport register its own MFD cells.
- Rename nct6694_core_{probe,remove}() to nct6694_device_{init,exit}().
- Return -ENOMEM when the IRQ domain cannot be created.
- Folded in the v7 patch "Submit the interrupt URB after the core is
  registered", whose issue no longer arises.
- Moved the Kconfig split to a later patch.

Changes in v7:
- None.

Changes in v6:
- Reordered to sit before the transport-abstraction patch; no functional
  change.

Changes in v5:
- Split from the monolithic v4 patch to follow the single logical change
  principle.

 MAINTAINERS                 |  2 +-
 drivers/mfd/Makefile        |  1 +
 drivers/mfd/nct6694-core.c  | 76 +++++++++++++++++++++++++++++++++++++
 drivers/mfd/nct6694-usb.c   | 64 +++++++------------------------
 include/linux/mfd/nct6694.h |  3 ++
 5 files changed, 95 insertions(+), 51 deletions(-)
 create mode 100644 drivers/mfd/nct6694-core.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0177c783dabd..94fe3fdd7427 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20062,7 +20062,7 @@ S:	Supported
 F:	drivers/gpio/gpio-nct6694.c
 F:	drivers/hwmon/nct6694-hwmon.c
 F:	drivers/i2c/busses/i2c-nct6694.c
-F:	drivers/mfd/nct6694-usb.c
+F:	drivers/mfd/nct6694-*.c
 F:	drivers/net/can/usb/nct6694_canfd.c
 F:	drivers/rtc/rtc-nct6694.c
 F:	drivers/watchdog/nct6694_wdt.c
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index af81e00b3573..20a5de726071 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -124,6 +124,7 @@ obj-$(CONFIG_MFD_MC13XXX_I2C)	+= mc13xxx-i2c.o
 
 obj-$(CONFIG_MFD_PF1550)	+= pf1550.o
 
+obj-$(CONFIG_MFD_NCT6694)	+= nct6694-core.o
 obj-$(CONFIG_MFD_NCT6694)	+= nct6694-usb.o
 
 obj-$(CONFIG_MFD_CORE)		+= mfd-core.o
diff --git a/drivers/mfd/nct6694-core.c b/drivers/mfd/nct6694-core.c
new file mode 100644
index 000000000000..288a6960657f
--- /dev/null
+++ b/drivers/mfd/nct6694-core.c
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Nuvoton Technology Corp.
+ *
+ * Nuvoton NCT6694 core driver providing the IRQ domain and IDA pools
+ * shared by all transport drivers.
+ */
+
+#include <linux/device.h>
+#include <linux/idr.h>
+#include <linux/irq.h>
+#include <linux/irqdomain.h>
+#include <linux/mfd/nct6694.h>
+#include <linux/module.h>
+
+static int nct6694_irq_domain_map(struct irq_domain *d, unsigned int irq, irq_hw_number_t hw)
+{
+	irq_set_chip_and_handler(irq, &dummy_irq_chip, handle_simple_irq);
+
+	return 0;
+}
+
+static void nct6694_irq_domain_unmap(struct irq_domain *d, unsigned int irq)
+{
+	irq_set_chip_and_handler(irq, NULL, NULL);
+}
+
+static const struct irq_domain_ops nct6694_irq_domain_ops = {
+	.map	= nct6694_irq_domain_map,
+	.unmap	= nct6694_irq_domain_unmap,
+};
+
+/**
+ * nct6694_device_init() - Set up the resources shared by all transports
+ * @dev: transport device whose driver data points to the struct nct6694
+ *
+ * Return: 0 on success or negative errno on failure.
+ */
+int nct6694_device_init(struct device *dev)
+{
+	struct nct6694 *ddata = dev_get_drvdata(dev);
+
+	ida_init(&ddata->gpio_ida);
+	ida_init(&ddata->i2c_ida);
+	ida_init(&ddata->canfd_ida);
+	ida_init(&ddata->wdt_ida);
+
+	ddata->domain = irq_domain_create_simple(NULL, NCT6694_NR_IRQS, 0,
+						 &nct6694_irq_domain_ops,
+						 ddata);
+	if (!ddata->domain)
+		return -ENOMEM;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(nct6694_device_init);
+
+/**
+ * nct6694_device_exit() - Release the resources set up by nct6694_device_init()
+ * @dev: transport device passed to nct6694_device_init()
+ */
+void nct6694_device_exit(struct device *dev)
+{
+	struct nct6694 *ddata = dev_get_drvdata(dev);
+
+	ida_destroy(&ddata->wdt_ida);
+	ida_destroy(&ddata->canfd_ida);
+	ida_destroy(&ddata->i2c_ida);
+	ida_destroy(&ddata->gpio_ida);
+	irq_domain_remove(ddata->domain);
+}
+EXPORT_SYMBOL_GPL(nct6694_device_exit);
+
+MODULE_DESCRIPTION("Nuvoton NCT6694 core driver");
+MODULE_AUTHOR("Ming Yu <tmyu0@nuvoton.com>");
+MODULE_LICENSE("GPL");
diff --git a/drivers/mfd/nct6694-usb.c b/drivers/mfd/nct6694-usb.c
index 6387e2e49794..8f9c7b7d9471 100644
--- a/drivers/mfd/nct6694-usb.c
+++ b/drivers/mfd/nct6694-usb.c
@@ -11,7 +11,6 @@
 
 #include <linux/bits.h>
 #include <linux/interrupt.h>
-#include <linux/idr.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
 #include <linux/kernel.h>
@@ -283,23 +282,6 @@ static void nct6694_usb_int_callback(struct urb *urb)
 		dev_warn(ddata->dev, "Failed to resubmit urb, status %pe",  ERR_PTR(ret));
 }
 
-static int nct6694_irq_domain_map(struct irq_domain *d, unsigned int irq, irq_hw_number_t hw)
-{
-	irq_set_chip_and_handler(irq, &dummy_irq_chip, handle_simple_irq);
-
-	return 0;
-}
-
-static void nct6694_irq_domain_unmap(struct irq_domain *d, unsigned int irq)
-{
-	irq_set_chip_and_handler(irq, NULL, NULL);
-}
-
-static const struct irq_domain_ops nct6694_irq_domain_ops = {
-	.map	= nct6694_irq_domain_map,
-	.unmap	= nct6694_irq_domain_unmap,
-};
-
 static int nct6694_usb_probe(struct usb_interface *iface,
 			     const struct usb_device_id *id)
 {
@@ -344,26 +326,12 @@ static int nct6694_usb_probe(struct usb_interface *iface,
 		return -ENOMEM;
 
 	ddata = &usb_data->core;
-
-	ddata->domain = irq_domain_create_simple(NULL, NCT6694_NR_IRQS, 0,
-						 &nct6694_irq_domain_ops,
-						 ddata);
-	if (!ddata->domain) {
-		ret = -ENODEV;
-		goto err_urb;
-	}
-
 	ddata->dev = dev;
 	usb_data->usb_dev = usb_dev;
 
-	ida_init(&ddata->gpio_ida);
-	ida_init(&ddata->i2c_ida);
-	ida_init(&ddata->canfd_ida);
-	ida_init(&ddata->wdt_ida);
-
 	ret = devm_mutex_init(dev, &usb_data->access_lock);
 	if (ret)
-		goto err_ida;
+		goto err_free_urb;
 
 	int_pipe = usb_rcvintpipe(usb_dev, NCT6694_INT_IN_EP);
 	usb_fill_int_urb(usb_data->int_urb, usb_dev, int_pipe,
@@ -371,27 +339,27 @@ static int nct6694_usb_probe(struct usb_interface *iface,
 			 nct6694_usb_int_callback, ddata,
 			 usb_pipe_endpoint(usb_dev, int_pipe)->desc.bInterval);
 
-	ret = usb_submit_urb(usb_data->int_urb, GFP_KERNEL);
+	usb_set_intfdata(iface, ddata);
+
+	ret = nct6694_device_init(dev);
 	if (ret)
-		goto err_ida;
+		goto err_free_urb;
 
-	usb_set_intfdata(iface, ddata);
+	ret = usb_submit_urb(usb_data->int_urb, GFP_KERNEL);
+	if (ret)
+		goto err_device_exit;
 
 	ret = mfd_add_hotplug_devices(dev, nct6694_usb_devs, ARRAY_SIZE(nct6694_usb_devs));
 	if (ret)
-		goto err_mfd;
+		goto err_kill_urb;
 
 	return 0;
 
-err_mfd:
+err_kill_urb:
 	usb_kill_urb(usb_data->int_urb);
-err_ida:
-	ida_destroy(&ddata->wdt_ida);
-	ida_destroy(&ddata->canfd_ida);
-	ida_destroy(&ddata->i2c_ida);
-	ida_destroy(&ddata->gpio_ida);
-	irq_domain_remove(ddata->domain);
-err_urb:
+err_device_exit:
+	nct6694_device_exit(dev);
+err_free_urb:
 	usb_free_urb(usb_data->int_urb);
 	return ret;
 }
@@ -403,11 +371,7 @@ static void nct6694_usb_disconnect(struct usb_interface *iface)
 
 	mfd_remove_devices(ddata->dev);
 	usb_kill_urb(usb_data->int_urb);
-	ida_destroy(&ddata->wdt_ida);
-	ida_destroy(&ddata->canfd_ida);
-	ida_destroy(&ddata->i2c_ida);
-	ida_destroy(&ddata->gpio_ida);
-	irq_domain_remove(ddata->domain);
+	nct6694_device_exit(ddata->dev);
 	usb_free_urb(usb_data->int_urb);
 }
 
diff --git a/include/linux/mfd/nct6694.h b/include/linux/mfd/nct6694.h
index 24cfe6a03ef0..26e9034daa53 100644
--- a/include/linux/mfd/nct6694.h
+++ b/include/linux/mfd/nct6694.h
@@ -89,6 +89,9 @@ struct nct6694 {
 	struct irq_domain *domain;
 };
 
+int nct6694_device_init(struct device *dev);
+void nct6694_device_exit(struct device *dev);
+
 int nct6694_usb_read_msg(struct nct6694 *ddata,
 			 const struct nct6694_cmd_header *cmd_hd,
 			 void *buf);
-- 
2.34.1

