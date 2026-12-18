Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566089;
	b=mCXssxUHvSBWzaQeRJ/vAoT6iXQxjK/7tc9dvTj+k1ox6m493VFq/jqPh9lED2brzddD
	 c49YecQGsMIuAo/bHaEkC0JjNeu/KTa3BYEbv1h2VZyyB/9SV/3EBsxbx7mYEw1/f2tpv
	 mNoLDVyaEIQft6ydpxdoEyVTweEQBdcm6TLJwlPsr8CmA7I/4HoGcLUqK9P+vfosE8Xn9
	 FtZ9ebsIH+q9P/YEq/y6R1wOj/BEt5g3kN8rfAIUupPJk1pR52gKaSTP3RICJrHrJIA5I
	 pzVPeBr1XUinS1uQ7uOcOTWbEPscSavXXiu3vIBFRCGRe7HWH8cCClB8US9AvMoeHpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vq0xTzEb82HXt07Pieq1FBjNKIq8l5vge/tKdJWMvl4=;
	b=xgstN2GXZtsVMbOOICF/VWBohISfJaD6ZegDsrt2Ykak5Wu0tZ1D5U4eZEzohX5sqzm5
	 xvTkd1aZsQUxza0Z3BXfXR6RxKu02prkn+e7I24A9Bs3GEDkDmstTn5jOWsg2D39nn69G
	 5tVno6fkF0vq3/73i6ccgkqYbFUy+EaXfgZ3GnSgIQXe4iNe8KXriKXfsx6APa/wlFVYT
	 Q2QsnMZ1q29lMluKofzfia7t2SmueimC8015pVWvHrjtXkwdHDFrk/4gWVEhh03lI2P3j
	 soJVWCZPQkmU9Gn3IEb/goM1NOT0a50DXaNkHlePeyWzJcTio/nVevMMIpaviGTX91w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crGTdR50;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DB8606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DB8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crGTdR50
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c521de65d01so259561866b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566088; x=1798170888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vq0xTzEb82HXt07Pieq1FBjNKIq8l5vge/tKdJWMvl4=;
        b=crGTdR509xypvMGyQnswQc24fQHWPA0WicC8hoTso6kN7a3RftvWUxStQ/L7O8ot0p
         bNsZ0I6iByyAeIQqeo0IeFQbwdmaChZCZW5KzUP+qQUjzVspMSwDJ0G1711RmINgrXW+
         Tb4dVGUbvGmedj5sLvvmoE9ca8g6K1i2hbsc3GPXB6Nl6SbPUkTAlNnF1G1UaiFCsClb
         UGiL+PIfohjoA3eh4kWK0M8ivOFloGZ6Eo2qqeUgHCzNXI/xjgr0snOsQ6Cg7SR2Ezt2
         TJWyLSj/wu/KBKkfCzb2zohu6vuIGQEwt2/+iObE4aI4fX29kRQH/nEezzn70bOy82qc
         cRwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566088; x=1798170888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vq0xTzEb82HXt07Pieq1FBjNKIq8l5vge/tKdJWMvl4=;
        b=LAmIJd82BvKzVny3ElN5N3cb5Z+6BEZ5re1uWWV5ecN5V44tr+EGh3F8lJ0OttcVx4
         shes6xbMQU/js3TzostpnaX1Q5A+qkF2OsH51CUDHkusPPkLrsbsGcXB3z5k38l+E/Hw
         1oZD4dFkULoT4e9nwBXqp8RcykkIOEE83Taoki0pVEzQ7owfwlXvNv4yR6WPIQEuhgMZ
         6ueRDM8bQTdGVMEiq89SybV2O/3bDXnZ08fgyK9N50Ca/5Lgde3SktWj73gSRczAnn+O
         U7Q3nBNT/0/NUG6rxqY12/D/dMAHgTZ48IMVPP9imT/i9f+ChwVS86p0RqbhelGsDKnW
         QZJw==
X-Forwarded-Encrypted: i=1; AL+hErFY5Tn8+Br6dwkNg9wlpXHQkQkwcG99VpK0rt2TN2+IzawrlEZ+Z26xyUYYoD4ItngtwcWWgAek3J/6VCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQIOhzpPJYC92L1OQbFf4yO0yBOEK5QuQ2tol6Q5FxVdECcCE9
	5dzI9VVmh6zEhl0bekuUvujC6MTyXp1/NiZgp7hw7sQ1BaklCAniUZyN
X-Gm-Gg: AZFdTZdjASJvRhLxKtIAFYiYMZIo59KHZ38DfzWsCPcC5GEue1Ztn1y2mQ+LBjGQ+wF
	ygqnOeQJ9uuZRLROEolGe1+X6yhuKPWPkUwK06EmUz/+g+EdETQICNvtmnYXZnpzgACHBdLRtUl
	tq/RLLSXhg1vZ4EVN3P7kaxXVdXSZhl4WIMSVss3N7vflhRX1BMjjZFEyJeXrihqsI9V6LvbGDf
	Snm4JMq2ggfgNVqiJTVA4EQGVj1FbyEKwSG8vhbWnRKkukX+nCcX9YMEFs1oNjHi9Z1wYdTsLsZ
	8tyDllkXFSR9GJW1bi7FUIJQiFtYNHy3qFn5ybc0yB9Zr4/yx7KhJuAophuz49Fj7scwzLPHPr5
	HnLMpJUM+SPfZCBwWMQqrQ2uSl+ovEsRSKUjF72wlOkAnLYaEKUEep7DibN+xAlF5fEOZHyMgCo
	7S9r9L+sN3FHqSgCMxELNWlcCgOG2z6uH77JIdzcrAstcRYEDEnJ8O6JuOogX0P/GJJNOrA7jCM
	c0BW45EaDClOVkI/Uk3BQyoqOUoCCZU+sFBGS2aWNSo7n2TsgeBsbWFy1IvOhilqbdu2XypmkkN
	4qSvPEQkM00611pwioiPBTW5iNrebAYq0k0WC857i2fQKx87jT3mHQAUnbLOOZmtXTs6AS0sJlr
	Otncnk2MxY/rgtFQu7H4+mLOBiY/o1Mxf8iNF5tYv2CKLmfjs9DkbQlDqVwEufA==
X-Received: by 2002:a17:907:3d11:b0:c56:61db:8a5a with SMTP id a640c23a62f3a-c56a3713329mr285631366b.34.1797566087769;
        Thu, 17 Dec 2026 19:54:47 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56ff1c7e6dsm5888666b.76.2026.12.17.19.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:54:47 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 1/1] usb: misc: add openxprinter driver for Xprinter thermal printers
Date: Fri, 18 Dec 2026 06:55:18 +0300
Message-ID: <20261218035518.10129-2-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218035518.10129-1-GermanAizek@yandex.ru>
References: <20261218035518.10129-1-GermanAizek@yandex.ru>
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

Add a native USB driver for Xprinter thermal label and receipt printers
(USB IDs 1fc9:2016, 0483:5743, 0483:070b, 0483:5720, 0fe6:811e,
0416:5011, 2d84:0010, 1a86:7584). The driver registers a /dev/xprinter%d
character device for direct Bulk IN/OUT transfers, provides basic
status/reset ioctls, and exposes bytes_written and serial sysfs
attributes.

Compatible with Linux 6.x and 7.x kernels.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/usb/misc/Kconfig        |  13 ++
 drivers/usb/misc/Makefile       |   1 +
 drivers/usb/misc/openxprinter.c | 407 ++++++++++++++++++++++++++++++++
 3 files changed, 421 insertions(+)
 create mode 100644 drivers/usb/misc/openxprinter.c

diff --git a/drivers/usb/misc/Kconfig b/drivers/usb/misc/Kconfig
--- a/drivers/usb/misc/Kconfig
+++ b/drivers/usb/misc/Kconfig
@@ -300,3 +300,16 @@ config USB_CHAOSKEY
 	  To compile this driver as a module, choose M here: the
 	  module will be called chaoskey.
 
+config USB_OPENXPRINTER
+	tristate "Xprinter USB thermal printer driver"
+	depends on USB
+	help
+	  Say Y here if you want to connect Xprinter thermal label and
+	  receipt printers (XP-58, XP-76, XP-80, XP-235B, XP-350B,
+	  XP-365B, XP-370B, XP-420B, XP-460B, XP-470B, XP-490B, etc.)
+	  using the native OpenXprinter driver (/dev/xprinter0).
+	
+	  To compile this driver as a module, choose M here: the
+	  module will be called openxprinter.
+
diff --git a/drivers/usb/misc/Makefile b/drivers/usb/misc/Makefile
--- a/drivers/usb/misc/Makefile
+++ b/drivers/usb/misc/Makefile
@@ -32,3 +32,4 @@ obj-$(CONFIG_USB_EZUSB_FX2)		+= ezusb.o
 obj-$(CONFIG_USB_FTDI_ELAN)		+= ftdi-elan.o
 obj-$(CONFIG_USB_IDMOUSE)		+= idmouse.o
 obj-$(CONFIG_USB_IOWARRIOR)		+= iowarrior.o
+obj-$(CONFIG_USB_OPENXPRINTER)		+= openxprinter.o
diff --git a/drivers/usb/misc/openxprinter.c b/drivers/usb/misc/openxprinter.c
new file mode 100644
index 000000000000..111111111111
--- /dev/null
+++ b/drivers/usb/misc/openxprinter.c
@@ -0,0 +1,407 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * OpenXprinter - Native Linux USB kernel driver for Xprinter XP-365B (1fc9:2016)
+ */
+
+#include <linux/atomic.h>
+#include <linux/errno.h>
+#include <linux/ioctl.h>
+#include <linux/kernel.h>
+#include <linux/kref.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/slab.h>
+#include <linux/uaccess.h>
+#include <linux/usb.h>
+
+#define USB_OPENXPRINTER_MINOR_BASE	192
+
+#define OPENXPRINTER_CHUNK_SIZE		4096
+#define OPENXPRINTER_WRITE_TIMEOUT_MS	10000
+#define OPENXPRINTER_READ_TIMEOUT_MS	2000
+
+#define XP_IOC_MAGIC		'x'
+#define XP_IOC_RESET		_IO(XP_IOC_MAGIC, 1)
+#define XP_IOC_GET_STATUS	_IOR(XP_IOC_MAGIC, 2, __u8)
+
+static const struct usb_device_id openxprinter_table[] = {
+	/* NXP Semiconductors Printer-80 (XP-365B, XP-350B, XP-370B, XP-235B, XP-420B, XP-460B, XP-470B, XP-490B) */
+	{ USB_DEVICE(0x1fc9, 0x2016) },
+	/* STMicroelectronics Xprinter USB Printer (XP-58, XP-80, XP-365B/370B/420B variants) */
+	{ USB_DEVICE(0x0483, 0x5743) },
+	{ USB_DEVICE(0x0483, 0x070b) },
+	{ USB_DEVICE(0x0483, 0x5720) },
+	/* ICS / WinChipHead Xprinter USB Printer (XP-58, XP-80C) */
+	{ USB_DEVICE(0x0fe6, 0x811e) },
+	/* Winbond / Nuvoton Xprinter USB Printer (XP-58, XP-76, XP-80) */
+	{ USB_DEVICE(0x0416, 0x5011) },
+	/* Xprinter native USB VID (XP-365B, XP-420B, XP-470B, XP-T451B) */
+	{ USB_DEVICE(0x2d84, 0x0010) },
+	/* QinHeng CH340S/CH341S USB Printer (XP-58, XP-80) */
+	{ USB_DEVICE(0x1a86, 0x7584) },
+	{ }
+};
+MODULE_DEVICE_TABLE(usb, openxprinter_table);
+
+struct openxprinter_dev {
+	struct usb_device *udev;
+	struct usb_interface *interface;
+	struct kref kref;
+	struct mutex io_mutex;
+	__u8 bulk_in_endpointAddr;
+	__u8 bulk_out_endpointAddr;
+	size_t bulk_in_size;
+	atomic64_t bytes_written;
+	bool disconnected;
+};
+
+#define to_openxprinter_dev(d) container_of(d, struct openxprinter_dev, kref)
+
+static struct usb_driver openxprinter_driver;
+
+static void openxprinter_delete(struct kref *kref)
+{
+	struct openxprinter_dev *dev = to_openxprinter_dev(kref);
+
+	usb_put_intf(dev->interface);
+	usb_put_dev(dev->udev);
+	kfree(dev);
+}
+
+static ssize_t bytes_written_show(struct device *dev,
+				  struct device_attribute *attr, char *buf)
+{
+	struct usb_interface *intf = to_usb_interface(dev);
+	struct openxprinter_dev *xdev = usb_get_intfdata(intf);
+
+	if (!xdev)
+		return -ENODEV;
+
+	return sysfs_emit(buf, "%lld\n",
+			  (long long)atomic64_read(&xdev->bytes_written));
+}
+static DEVICE_ATTR_RO(bytes_written);
+
+static ssize_t serial_show(struct device *dev,
+			   struct device_attribute *attr, char *buf)
+{
+	struct usb_interface *intf = to_usb_interface(dev);
+	struct openxprinter_dev *xdev = usb_get_intfdata(intf);
+
+	if (!xdev || !xdev->udev->serial)
+		return sysfs_emit(buf, "\n");
+
+	return sysfs_emit(buf, "%s\n", xdev->udev->serial);
+}
+static DEVICE_ATTR_RO(serial);
+
+static int openxprinter_open(struct inode *inode, struct file *file)
+{
+	struct openxprinter_dev *dev;
+	struct usb_interface *interface;
+	int subminor;
+	int retval;
+
+	subminor = iminor(inode);
+	interface = usb_find_interface(&openxprinter_driver, subminor);
+	if (!interface) {
+		pr_err("openxprinter: cannot find device for minor %d\n", subminor);
+		return -ENODEV;
+	}
+
+	dev = usb_get_intfdata(interface);
+	if (!dev)
+		return -ENODEV;
+
+	retval = usb_autopm_get_interface(interface);
+	if (retval)
+		return retval;
+
+	kref_get(&dev->kref);
+	file->private_data = dev;
+
+	return 0;
+}
+
+static int openxprinter_release(struct inode *inode, struct file *file)
+{
+	struct openxprinter_dev *dev = file->private_data;
+
+	if (!dev)
+		return -ENODEV;
+
+	mutex_lock(&dev->io_mutex);
+	if (!dev->disconnected)
+		usb_autopm_put_interface(dev->interface);
+	mutex_unlock(&dev->io_mutex);
+
+	kref_put(&dev->kref, openxprinter_delete);
+	return 0;
+}
+
+static ssize_t openxprinter_read(struct file *file, char __user *user_buf,
+				 size_t count, loff_t *ppos)
+{
+	struct openxprinter_dev *dev = file->private_data;
+	int retval;
+	int actual_len = 0;
+	char *kbuf;
+	size_t to_read;
+
+	if (!count)
+		return 0;
+
+	to_read = min_t(size_t, count, dev->bulk_in_size);
+	kbuf = kmalloc(to_read, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	mutex_lock(&dev->io_mutex);
+	if (dev->disconnected) {
+		retval = -ENODEV;
+		goto out_unlock;
+	}
+
+	retval = usb_bulk_msg(dev->udev,
+			      usb_rcvbulkpipe(dev->udev, dev->bulk_in_endpointAddr),
+			      kbuf, to_read, &actual_len,
+			      OPENXPRINTER_READ_TIMEOUT_MS);
+	if (retval)
+		goto out_unlock;
+
+	if (copy_to_user(user_buf, kbuf, actual_len))
+		retval = -EFAULT;
+	else
+		retval = actual_len;
+
+out_unlock:
+	mutex_unlock(&dev->io_mutex);
+	kfree(kbuf);
+	return retval;
+}
+
+static ssize_t openxprinter_write(struct file *file, const char __user *user_buf,
+				  size_t count, loff_t *ppos)
+{
+	struct openxprinter_dev *dev = file->private_data;
+	size_t written = 0;
+	char *kbuf;
+	int retval = 0;
+
+	if (!count)
+		return 0;
+
+	kbuf = kmalloc(OPENXPRINTER_CHUNK_SIZE, GFP_KERNEL);
+	if (!kbuf)
+		return -ENOMEM;
+
+	mutex_lock(&dev->io_mutex);
+	while (written < count) {
+		size_t chunk = min_t(size_t, count - written, OPENXPRINTER_CHUNK_SIZE);
+		int actual_len = 0;
+
+		if (dev->disconnected) {
+			retval = -ENODEV;
+			break;
+		}
+
+		if (copy_from_user(kbuf, user_buf + written, chunk)) {
+			retval = -EFAULT;
+			break;
+		}
+
+		retval = usb_bulk_msg(dev->udev,
+				      usb_sndbulkpipe(dev->udev, dev->bulk_out_endpointAddr),
+				      kbuf, chunk, &actual_len,
+				      OPENXPRINTER_WRITE_TIMEOUT_MS);
+		if (retval)
+			break;
+
+		if (actual_len <= 0) {
+			retval = -EIO;
+			break;
+		}
+
+		written += actual_len;
+		atomic64_add(actual_len, &dev->bytes_written);
+	}
+	mutex_unlock(&dev->io_mutex);
+	kfree(kbuf);
+
+	return written ? (ssize_t)written : retval;
+}
+
+static long openxprinter_ioctl(struct file *file, unsigned int cmd,
+			       unsigned long arg)
+{
+	struct openxprinter_dev *dev = file->private_data;
+	int retval = 0;
+	int actual_len = 0;
+
+	mutex_lock(&dev->io_mutex);
+	if (dev->disconnected) {
+		retval = -ENODEV;
+		goto out_unlock;
+	}
+
+	switch (cmd) {
+	case XP_IOC_RESET: {
+		static const char cls_cmd[] = "CLS\r\n";
+		char *kbuf = kmemdup(cls_cmd, sizeof(cls_cmd) - 1, GFP_KERNEL);
+
+		if (!kbuf) {
+			retval = -ENOMEM;
+			break;
+		}
+		retval = usb_bulk_msg(dev->udev,
+				      usb_sndbulkpipe(dev->udev, dev->bulk_out_endpointAddr),
+				      kbuf, sizeof(cls_cmd) - 1, &actual_len,
+				      OPENXPRINTER_WRITE_TIMEOUT_MS);
+		kfree(kbuf);
+		if (!retval)
+			atomic64_add(actual_len, &dev->bytes_written);
+		break;
+	}
+	case XP_IOC_GET_STATUS: {
+		static const __u8 query_cmd[] = { 0x1b, 0x21, 0x3f };
+		__u8 *kbuf = kmalloc(8, GFP_KERNEL);
+
+		if (!kbuf) {
+			retval = -ENOMEM;
+			break;
+		}
+		memcpy(kbuf, query_cmd, sizeof(query_cmd));
+		retval = usb_bulk_msg(dev->udev,
+				      usb_sndbulkpipe(dev->udev, dev->bulk_out_endpointAddr),
+				      kbuf, sizeof(query_cmd), &actual_len,
+				      OPENXPRINTER_WRITE_TIMEOUT_MS);
+		if (!retval) {
+			retval = usb_bulk_msg(dev->udev,
+					      usb_rcvbulkpipe(dev->udev, dev->bulk_in_endpointAddr),
+					      kbuf, 1, &actual_len,
+					      OPENXPRINTER_READ_TIMEOUT_MS);
+			if (!retval && actual_len >= 1) {
+				if (copy_to_user((__u8 __user *)arg, &kbuf[0], 1))
+					retval = -EFAULT;
+			} else if (!retval) {
+				retval = -EIO;
+			}
+		}
+		kfree(kbuf);
+		break;
+	}
+	default:
+		retval = -ENOTTY;
+		break;
+	}
+
+out_unlock:
+	mutex_unlock(&dev->io_mutex);
+	return retval;
+}
+
+static const struct file_operations openxprinter_fops = {
+	.owner		= THIS_MODULE,
+	.open		= openxprinter_open,
+	.release	= openxprinter_release,
+	.read		= openxprinter_read,
+	.write		= openxprinter_write,
+	.unlocked_ioctl	= openxprinter_ioctl,
+	.llseek		= noop_llseek,
+};
+
+static struct usb_class_driver openxprinter_class = {
+	.name		= "xprinter%d",
+	.fops		= &openxprinter_fops,
+	.minor_base	= USB_OPENXPRINTER_MINOR_BASE,
+};
+
+static int openxprinter_probe(struct usb_interface *interface,
+			      const struct usb_device_id *id)
+{
+	struct openxprinter_dev *dev;
+	struct usb_endpoint_descriptor *bulk_in, *bulk_out;
+	int retval;
+
+	dev = kzalloc(sizeof(*dev), GFP_KERNEL);
+	if (!dev)
+		return -ENOMEM;
+
+	kref_init(&dev->kref);
+	mutex_init(&dev->io_mutex);
+	atomic64_set(&dev->bytes_written, 0);
+
+	dev->udev = usb_get_dev(interface_to_usbdev(interface));
+	dev->interface = usb_get_intf(interface);
+
+	retval = usb_find_common_endpoints(interface->cur_altsetting,
+					   &bulk_in, &bulk_out, NULL, NULL);
+	if (retval) {
+		dev_err(&interface->dev, "Could not find bulk-in and bulk-out endpoints\n");
+		goto error;
+	}
+
+	dev->bulk_in_size = usb_endpoint_maxp(bulk_in);
+	dev->bulk_in_endpointAddr = bulk_in->bEndpointAddress;
+	dev->bulk_out_endpointAddr = bulk_out->bEndpointAddress;
+
+	usb_set_intfdata(interface, dev);
+
+	retval = usb_register_dev(interface, &openxprinter_class);
+	if (retval) {
+		dev_err(&interface->dev, "Not able to get a minor for this device\n");
+		usb_set_intfdata(interface, NULL);
+		goto error;
+	}
+
+	if (device_create_file(&interface->dev, &dev_attr_bytes_written))
+		dev_warn(&interface->dev, "Failed to create bytes_written sysfs attribute\n");
+	if (device_create_file(&interface->dev, &dev_attr_serial))
+		dev_warn(&interface->dev, "Failed to create serial sysfs attribute\n");
+
+	dev_info(&interface->dev,
+		 "OpenXprinter %s attached to /dev/xprinter%d (serial=%s)\n",
+		 dev->udev->product ? dev->udev->product : "Xprinter",
+		 interface->minor - USB_OPENXPRINTER_MINOR_BASE,
+		 dev->udev->serial ? dev->udev->serial : "unknown");
+	return 0;
+
+error:
+	kref_put(&dev->kref, openxprinter_delete);
+	return retval;
+}
+
+static void openxprinter_disconnect(struct usb_interface *interface)
+{
+	struct openxprinter_dev *dev = usb_get_intfdata(interface);
+	int minor = interface->minor;
+
+	device_remove_file(&interface->dev, &dev_attr_serial);
+	device_remove_file(&interface->dev, &dev_attr_bytes_written);
+
+	usb_set_intfdata(interface, NULL);
+	usb_deregister_dev(interface, &openxprinter_class);
+
+	mutex_lock(&dev->io_mutex);
+	dev->disconnected = true;
+	mutex_unlock(&dev->io_mutex);
+
+	kref_put(&dev->kref, openxprinter_delete);
+
+	dev_info(&interface->dev, "OpenXprinter /dev/xprinter%d disconnected\n",
+		 minor - USB_OPENXPRINTER_MINOR_BASE);
+}
+
+static struct usb_driver openxprinter_driver = {
+	.name		= "openxprinter",
+	.probe		= openxprinter_probe,
+	.disconnect	= openxprinter_disconnect,
+	.id_table	= openxprinter_table,
+	.supports_autosuspend = 1,
+};
+
+module_usb_driver(openxprinter_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Herman Semenoff <GermanAizek@yandex.ru>");
+MODULE_DESCRIPTION("Native USB driver for Xprinter thermal printers");
--
2.47.0
