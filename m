Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689668;
	b=HjyF4Dqsnm4auTe2k9xx2Q4hs9aIXr+8kjuoDcSdS5ctabjcMjivPNu3ntlCuMJOg7o6
	 XmNxdO+jdcvgJyZ6tCTB0BcCMNC2mfjr0YazZZ03b7ccnkYPZHK4gmcfAtUHfFLMEo5So
	 H2DTgyQc42Xx4toxkxEhNcqO6nKxI6JCAhE3G517848wgyLfyolvoBkUPYL/jNQLcOd5K
	 1GW+qnPQ5LDFGnNxP8dj2ly/iJ6nZpY1iskHmzdo1hW6HTviqXlX9JoMPW7zh1Nn7VkR4
	 NQTIBuBAXPpMRCmFQkBXXLSPbhEwkVO5oRYJsIbkcofORNrJDXoj/07bgigkF8jpyMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4Y8HY1YfbLT0OK8KyKMtFCXEDe/8JEDZyuGdiJSR0EM=;
	b=S2prhRr7duWz4vidKgiTbCp3AmA8QAb4y32cih1kpFikBds/5Ckc+uvnuUMtKwXkuRFR
	 bfi6TuMXqMFkrMBLwGpPWmauJ93FvWVcKYJcAzT84uxTEouxqYxHo7ouwvzKKgzj4PRxd
	 uvU11gXK6fkxDxI6qDmjnYWUVRhqdmMK3GMXxO+loov72yh9pdEocC5usnFLVR5FOyFsE
	 B8gARZSkgAh48ftTa5IKASnBo43lvN8pxbRlHRnLewzEhAwuIANXVvBTZklZ+jIRI1w2E
	 4ic6z0gfgTeIVgacC9Igil/njiThcCE5OpbWehX4JvhnGhAq4ab/+4qP8vHq46VFCDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XpwZczLq;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7ED606A68F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7ED606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XpwZczLq
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-458326d2d9aso4577558fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:27:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796689666; x=1797294466; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Y8HY1YfbLT0OK8KyKMtFCXEDe/8JEDZyuGdiJSR0EM=;
        b=XpwZczLqSYN+tXXUDaF4htyWB0511gaG3P+F/bER6nVSzkrRtK8h5jzbx/dvLonuP9
         LsPi5VWUlc7gO516i69Pyq3UvKI3rEkKfzPSOhZ3/uFBWwI40fupxKxuZFV0DG4O3Fp3
         WY40kHM/SrTWYQ5K8yKQkzRXbvlob9fFZn9Z5gfNyhue0a7tMrvlP8/L+3sHAhL3oih9
         vjOl1hPEmzuzUaDVbE3DBcbYEHx7J+BOX/yG7nRnvlweweU6egX3omTL4pajgEtUt1ji
         KuJHnVmP8QZWCRaa0RI+03qEhw7OHF5JlleafTNBNz3GNr36ATtiFhZ3nuR7mCrKz/mD
         GK7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689666; x=1797294466;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Y8HY1YfbLT0OK8KyKMtFCXEDe/8JEDZyuGdiJSR0EM=;
        b=YWNjqckjXaAkHwRN1SHuX0PfVZObgowgGqOzg/2GdD5XMWVVtiUEE9cxYFSlAUWqbk
         XniTjJ7f8ElrRbFyAE2AMvyqi6+5V6tMr7bUOMmA7cC8eLYMY6oD+qegwEsGkr2vMPxs
         NT5zJSH8JOlat5TTVn1J6KCzM3teSy7nNLuk49k2nTE081uuVG+s9SWSOki3+Nboc1M0
         17AStyHpx5j6Q/P9RZ6uO4nN5GAa3DHcumiUyzDMF2oedps6vAslQAvPrRUZpysRGit7
         aLL+O5V0FC3DxVTlETOjFR2Gs3+WyTpadFThPC8vUXAQwv4PGhg8XEm2c4tiTxMfGKpt
         sGGw==
X-Forwarded-Encrypted: i=1; AL+hErFwd3P30WARgC8uS7a+FKVPrkvRZ2D/6upuG3uGP2sww8D11Mrr87Ubvf0V9AQ2TWVXnYeSW9B0eNkZVFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8wLQdgsxDfbT+PkvRMESQgSvVWoezuFxh52ifssgoVMzXxZLn
	S4yKFyjrcrRGbBXs2nuA1S37ZEXVlYQDvlaMLMxLAU5nDI68B3fCcoHjX8vUtkjCgpEwteFIPeH
	8fTU46Xo41Q9Flo/2k2FEL4tK6m41Dg==
X-Received: from oanv14.prod.google.com ([2002:a05:6870:712e:b0:49e:54d:2fd1])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6871:d205:b0:48f:e0f6:bd61 with SMTP id 586e51a60fabf-4e3d72dac9dmr9591937fac.50.1796689666239;
 Mon, 07 Dec 2026 16:27:46 -0800 (PST)
Date: Tue,  8 Dec 2026 00:27:02 +0000
In-Reply-To: <20261208002704.2542659-1-samagazaryan@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208002704.2542659-3-samagazaryan@google.com>
Subject: [PATCH v6 2/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Vitor Soares <vitor.soares@toradex.com>, Frank Li <Frank.Li@nxp.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, 
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>, 
	Bart Van Assche <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jorge Marques <jorge.marques@analog.com>, 
	"=?UTF-8?q?Przemys=C5=82aw=20Gaj?=" <pgaj@cadence.com>, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, netdev@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Vitor Soares <vitor.soares@toradex.com>

Add a character device interface that gives userspace access to
selected I3C targets. It is meant for targets whose protocol is best
handled in userspace, such as OCP Secure Firmware Recovery: the
recovery agent on the management controller decides when to recover a
device and which images to load, and it follows new revisions of the
spec without kernel changes.

I3C targets identify themselves, unlike I2C devices. During dynamic
address assignment (DAA), each target reports a 48-bit Provisioned ID
(PID), a Bus Characteristics Register (BCR) and a Device
Characteristics Register (DCR), and the I3C core matches drivers on the
DCR or the PID. i3cdev is an ordinary I3C device driver in that model:
it binds only to targets that match its ID table, which starts with the
DCR assigned to OCP recovery targets (0xBD), and creates one character
device per bound target. MODULE_DEVICE_TABLE lets the module load when
such a target appears. Where i2c-dev exposes a whole adapter and lets
userspace address any device on it, i3cdev never exposes the
controller, CCCs or DAA, and cannot reach targets bound to other
drivers.

Each bound target gets a /dev/bus/i3c/<bus>-<pid> node in the i3cdev
class, so udev rules can grant access per target. The node supports:

- read() and write(), each a single private SDR transfer.
- I3C_IOC_XFER(N), which issues N SDR or HDR transfers as one sequence,
  with a repeated START between SDR transfers. OCP recovery needs this
  to read a register: a write of the command code, then a read. Reads
  report the number of bytes received in actual_len.
- I3C_IOC_GET_CAPS, which fills in a size-prefixed, extensible
  structure with the supported features, the transfer modes usable
  with the target, the limits of one I3C_IOC_XFER call and the
  longest SDR write and read the target and its controller allow.

One I3C_IOC_XFER call can carry at most 64 transfers and 64 KiB of
data, which bounds the memory a call can allocate. SDR writes longer
than i3c_device_get_max_write_xfer_bytes() allows fail with -EMSGSIZE,
since the target is not required to accept writes longer than its MWL
and the controller cannot move more than its buffers hold. SDR reads
in I3C_IOC_XFER are checked the same way against
i3c_device_get_max_read_xfer_bytes(), while read() asks for at most
that many bytes, since it may return fewer than requested anyway.
write() also fails with -EMSGSIZE above 65535 bytes instead of
sending a truncated message. enum i3c_xfer_mode moves to the UAPI
header so the kernel and userspace share one definition.

When the target goes away, its node is removed and calls on file
descriptors that are still open fail with -ENODEV.

Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
Co-developed-by: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>
Signed-off-by: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>
Co-developed-by: Sam Agazaryan <samagazaryan@google.com>
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---
 .../driver-api/i3c/device-driver-api.rst      |   3 +
 .../userspace-api/ioctl/ioctl-number.rst      |   1 +
 MAINTAINERS                                   |   1 +
 drivers/i3c/Kconfig                           |  16 +
 drivers/i3c/Makefile                          |   1 +
 drivers/i3c/i3cdev.c                          | 550 ++++++++++++++++++
 include/linux/i3c/device.h                    |  17 +-
 include/uapi/linux/i3c/i3cdev.h               | 112 ++++
 8 files changed, 685 insertions(+), 16 deletions(-)
 create mode 100644 drivers/i3c/i3cdev.c
 create mode 100644 include/uapi/linux/i3c/i3cdev.h

diff --git a/Documentation/driver-api/i3c/device-driver-api.rst b/Documentation/driver-api/i3c/device-driver-api.rst
index 85bc3381cd3e..4f0ab70e9a91 100644
--- a/Documentation/driver-api/i3c/device-driver-api.rst
+++ b/Documentation/driver-api/i3c/device-driver-api.rst
@@ -6,4 +6,7 @@ I3C device driver API
 
 .. kernel-doc:: include/linux/i3c/device.h
 
+.. kernel-doc:: include/uapi/linux/i3c/i3cdev.h
+   :identifiers: i3c_xfer_mode
+
 .. kernel-doc:: drivers/i3c/device.c
diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..690262c67951 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -81,6 +81,7 @@ Code  Seq#    Include File                                             Comments
 0x03  all    linux/hdreg.h
 0x04  D2-DC  linux/umsdos_fs.h                                         Dead since 2.6.11, but don't reuse these.
 0x06  all    linux/lp.h
+0x07  40-41  uapi/linux/i3c/i3cdev.h                                   I3C device interface
 0x07  9F-D0  linux/vmw_vmci_defs.h, uapi/linux/vm_sockets.h
 0x09  all    linux/raid/md_u.h
 0x10  00-0F  drivers/char/s390/vmcp.h
diff --git a/MAINTAINERS b/MAINTAINERS
index ba948658a145..536606d75df8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12724,6 +12724,7 @@ F:	Documentation/driver-api/i3c
 F:	drivers/i3c/
 F:	include/dt-bindings/i3c/
 F:	include/linux/i3c/
+F:	include/uapi/linux/i3c/
 
 IBM Operation Panel Input Driver
 M:	Eddie James <eajames@linux.ibm.com>
diff --git a/drivers/i3c/Kconfig b/drivers/i3c/Kconfig
index 7536f3740c94..7684c824f1f0 100644
--- a/drivers/i3c/Kconfig
+++ b/drivers/i3c/Kconfig
@@ -20,6 +20,22 @@ menuconfig I3C
 	  will be called i3c.
 
 if I3C
+
+config I3CDEV
+	tristate "I3C device interface"
+	help
+	  Say Y here to give userspace access to selected I3C targets through
+	  character devices in /dev/bus/i3c/. Userspace can then issue private
+	  SDR and HDR transfers to those targets, for example to run the OCP
+	  Secure Firmware Recovery protocol.
+
+	  The driver only binds to targets that match its ID table, which
+	  currently covers OCP recovery targets (DCR 0xBD). It does not expose
+	  the I3C controller, CCCs or dynamic address assignment.
+
+	  This support is also available as a module.  If so, the module
+	  will be called i3cdev.
+
 source "drivers/i3c/master/Kconfig"
 
 config I3C_HUB
diff --git a/drivers/i3c/Makefile b/drivers/i3c/Makefile
index 9ddee56a6338..f5e783215f87 100644
--- a/drivers/i3c/Makefile
+++ b/drivers/i3c/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 i3c-y				:= device.o master.o
 obj-$(CONFIG_I3C)		+= i3c.o
+obj-$(CONFIG_I3CDEV)		+= i3cdev.o
 obj-$(CONFIG_I3C)		+= master/
 obj-$(CONFIG_I3C_HUB)		+= hub.o
diff --git a/drivers/i3c/i3cdev.c b/drivers/i3c/i3cdev.c
new file mode 100644
index 000000000000..d1531d422afd
--- /dev/null
+++ b/drivers/i3c/i3cdev.c
@@ -0,0 +1,550 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2020 Synopsys, Inc. and/or its affiliates.
+ * Copyright (c) 2026 Google LLC
+ *
+ * Author: Vitor Soares <soares@synopsys.com>
+ * Author: Sam Agazaryan <samagazaryan@google.com>
+ */
+
+#include <linux/bits.h>
+#include <linux/cdev.h>
+#include <linux/cleanup.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/fs.h>
+#include <linux/i3c/device.h>
+#include <linux/idr.h>
+#include <linux/init.h>
+#include <linux/ioctl.h>
+#include <linux/kdev_t.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/overflow.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <linux/sprintf.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <linux/uaccess.h>
+#include <linux/util_macros.h>
+
+#include <uapi/linux/i3c/i3cdev.h>
+
+/* DCR assigned to OCP Secure Firmware Recovery targets (OCP spec 8.4) */
+#define I3C_DCR_OCP_RECOVERY	0xbd
+
+/* Transfer modes that I3C_IOC_XFER accepts */
+#define I3CDEV_XFER_MODES	(BIT(I3C_SDR) | BIT(I3C_HDR_DDR) | \
+				 BIT(I3C_HDR_TSP) | BIT(I3C_HDR_TSL))
+
+/* Limits on one I3C_IOC_XFER call, reported by I3C_IOC_GET_CAPS */
+#define I3CDEV_MAX_XFERS	64
+#define I3CDEV_MAX_TOTAL_LEN	SZ_64K
+
+#define I3C_MINORS		(MINORMASK + 1)
+
+struct i3cdev_data {
+	struct i3c_device *i3c;
+	struct device dev;
+	struct cdev cdev;
+	struct mutex xfer_lock; /* serializes transfers against remove() */
+	int id;
+};
+
+static DEFINE_IDA(i3cdev_ida);
+static dev_t i3cdev_number;
+
+static char *i3cdev_devnode(const struct device *dev, umode_t *mode)
+{
+	return kasprintf(GFP_KERNEL, "bus/i3c/%s", dev_name(dev));
+}
+
+static const struct class i3cdev_class = {
+	.name = "i3cdev",
+	.devnode = i3cdev_devnode,
+};
+
+/*
+ * Reject SDR transfers longer than the target and its controller can handle
+ * in one transfer. The target is not required to accept writes longer than
+ * its maximum write length (MWL), it never sends more than its maximum read
+ * length (MRL), and the controller cannot move more than its buffers hold.
+ * A limit of 0 means neither side reported one.
+ */
+static int i3cdev_check_len(struct i3c_device *i3c,
+			    const struct i3c_xfer *xfers, unsigned int nxfers)
+{
+	u16 max_read = i3c_device_get_max_read_xfer_bytes(i3c);
+	u16 max_write = i3c_device_get_max_write_xfer_bytes(i3c);
+	unsigned int i;
+
+	for (i = 0; i < nxfers; i++) {
+		u16 limit = xfers[i].rnw ? max_read : max_write;
+
+		if (limit && xfers[i].len > limit)
+			return -EMSGSIZE;
+	}
+
+	return 0;
+}
+
+static int i3cdev_do_xfers(struct i3cdev_data *i3cdev, struct i3c_xfer *xfers,
+			   unsigned int nxfers, enum i3c_xfer_mode mode)
+{
+	int ret;
+
+	guard(mutex)(&i3cdev->xfer_lock);
+
+	if (!i3cdev->i3c)
+		return -ENODEV;
+
+	if (mode == I3C_SDR) {
+		ret = i3cdev_check_len(i3cdev->i3c, xfers, nxfers);
+		if (ret)
+			return ret;
+	}
+
+	return i3c_device_do_xfers(i3cdev->i3c, xfers, nxfers, mode);
+}
+
+static ssize_t
+i3cdev_read(struct file *file, char __user *buf, size_t count, loff_t *f_pos)
+{
+	struct i3cdev_data *i3cdev = file->private_data;
+	struct i3c_xfer xfer = {
+		.rnw = true,
+	};
+	u16 max_len;
+	int ret;
+
+	if (!count)
+		return 0;
+
+	/*
+	 * read() may return fewer bytes than requested, so rather than fail a
+	 * read longer than the target and controller allow, ask for no more
+	 * than that, and size the buffer to match.
+	 */
+	scoped_guard(mutex, &i3cdev->xfer_lock) {
+		if (!i3cdev->i3c)
+			return -ENODEV;
+
+		max_len = i3c_device_get_max_read_xfer_bytes(i3cdev->i3c);
+	}
+
+	count = min_t(size_t, count, max_len ?: type_max(xfer.len));
+
+	char *tmp __free(kfree) = kzalloc(count, GFP_KERNEL);
+	if (!tmp)
+		return -ENOMEM;
+
+	xfer.data.in = tmp;
+
+	scoped_guard(mutex, &i3cdev->xfer_lock) {
+		if (!i3cdev->i3c)
+			return -ENODEV;
+
+		/* The limit shrinks if the target rejoins with a smaller one */
+		max_len = i3c_device_get_max_read_xfer_bytes(i3cdev->i3c);
+		xfer.len = min_t(size_t, count, max_len ?: count);
+		ret = i3c_device_do_xfers(i3cdev->i3c, &xfer, 1, I3C_SDR);
+	}
+	if (ret)
+		return ret;
+
+	if (copy_to_user(buf, tmp, xfer.actual_len))
+		return -EFAULT;
+
+	return xfer.actual_len;
+}
+
+static ssize_t
+i3cdev_write(struct file *file, const char __user *buf, size_t count,
+	     loff_t *f_pos)
+{
+	struct i3cdev_data *i3cdev = file->private_data;
+	struct i3c_xfer xfer = {
+		.rnw = false,
+	};
+	int ret;
+
+	if (!count)
+		return 0;
+
+	/* A shortened write would deliver a truncated message to the target */
+	if (count > type_max(xfer.len))
+		return -EMSGSIZE;
+
+	xfer.len = count;
+
+	void *tmp __free(kfree) = memdup_user(buf, count);
+	if (IS_ERR(tmp))
+		return PTR_ERR(tmp);
+
+	xfer.data.out = tmp;
+
+	ret = i3cdev_do_xfers(i3cdev, &xfer, 1, I3C_SDR);
+	if (ret)
+		return ret;
+
+	return count;
+}
+
+static bool i3cdev_xfer_is_read(const struct i3c_ioc_xfer *xfer)
+{
+	if (xfer->mode == I3C_SDR)
+		return xfer->direction == I3C_DEV_DIR_READ;
+
+	return xfer->cmd & I3C_HDR_CMD_RNW;
+}
+
+static void i3cdev_free_bufs(u8 **bufs, unsigned int n)
+{
+	while (n--)
+		kfree(bufs[n]);
+}
+
+/* Validate the transfers passed by userspace before allocating anything */
+static int i3cdev_check_xfers(const struct i3c_ioc_xfer *xfers,
+			      unsigned int nxfers)
+{
+	enum i3c_xfer_mode mode = xfers[0].mode;
+	unsigned int i, total_len = 0;
+
+	switch (mode) {
+	case I3C_SDR:
+	case I3C_HDR_DDR:
+	case I3C_HDR_TSP:
+	case I3C_HDR_TSL:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	for (i = 0; i < nxfers; i++) {
+		const struct i3c_ioc_xfer *xfer = &xfers[i];
+
+		if (xfer->mode != mode || !xfer->len ||
+		    memchr_inv(xfer->pad, 0, sizeof(xfer->pad)) ||
+		    (mode == I3C_SDR && xfer->direction != I3C_DEV_DIR_WRITE &&
+		     xfer->direction != I3C_DEV_DIR_READ))
+			return -EINVAL;
+
+		total_len += xfer->len;
+	}
+
+	if (total_len > I3CDEV_MAX_TOTAL_LEN)
+		return -EMSGSIZE;
+
+	return 0;
+}
+
+/*
+ * Set up the kernel transfers and their buffers. On error, the buffers
+ * allocated so far are freed.
+ */
+static int i3cdev_prep_xfers(const struct i3c_ioc_xfer *xfers,
+			     struct i3c_xfer *k_xfers, u8 **bufs,
+			     unsigned int nxfers)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < nxfers; i++) {
+		const struct i3c_ioc_xfer *xfer = &xfers[i];
+
+		if (i3cdev_xfer_is_read(xfer)) {
+			bufs[i] = kzalloc(xfer->len, GFP_KERNEL);
+			if (!bufs[i]) {
+				ret = -ENOMEM;
+				goto err_free_bufs;
+			}
+			k_xfers[i].data.in = bufs[i];
+		} else {
+			bufs[i] = memdup_user(u64_to_user_ptr(xfer->data),
+					      xfer->len);
+			if (IS_ERR(bufs[i])) {
+				ret = PTR_ERR(bufs[i]);
+				goto err_free_bufs;
+			}
+			k_xfers[i].data.out = bufs[i];
+		}
+
+		/* direction (SDR) and cmd (HDR) share the same byte */
+		k_xfers[i].cmd = xfer->cmd;
+		k_xfers[i].len = xfer->len;
+	}
+
+	return 0;
+
+err_free_bufs:
+	i3cdev_free_bufs(bufs, i);
+	return ret;
+}
+
+static int i3cdev_ioc_xfer(struct i3cdev_data *i3cdev, unsigned int cmd,
+			   struct i3c_ioc_xfer __user *u_xfers)
+{
+	unsigned int nxfers, i;
+	u8 **bufs;
+	int ret;
+
+	if (_IOC_SIZE(cmd) % sizeof(*u_xfers))
+		return -EINVAL;
+
+	nxfers = _IOC_SIZE(cmd) / sizeof(*u_xfers);
+	if (!nxfers || nxfers > I3CDEV_MAX_XFERS)
+		return -EINVAL;
+
+	struct i3c_ioc_xfer *xfers __free(kfree) =
+		memdup_user(u_xfers, nxfers * sizeof(*u_xfers));
+	if (IS_ERR(xfers))
+		return PTR_ERR(xfers);
+
+	ret = i3cdev_check_xfers(xfers, nxfers);
+	if (ret)
+		return ret;
+
+	/* Allocate the kernel transfers and their buffer pointers together */
+	struct i3c_xfer *k_xfers __free(kfree) =
+		kcalloc(nxfers, sizeof(*k_xfers) + sizeof(*bufs), GFP_KERNEL);
+	if (!k_xfers)
+		return -ENOMEM;
+
+	bufs = (u8 **)(k_xfers + nxfers);
+
+	ret = i3cdev_prep_xfers(xfers, k_xfers, bufs, nxfers);
+	if (ret)
+		return ret;
+
+	ret = i3cdev_do_xfers(i3cdev, k_xfers, nxfers, xfers[0].mode);
+	if (!ret) {
+		for (i = 0; i < nxfers; i++) {
+			if (!i3cdev_xfer_is_read(&xfers[i]))
+				continue;
+
+			if (copy_to_user(u64_to_user_ptr(xfers[i].data),
+					 bufs[i], k_xfers[i].actual_len) ||
+			    put_user(k_xfers[i].actual_len,
+				     &u_xfers[i].actual_len)) {
+				ret = -EFAULT;
+				break;
+			}
+		}
+	}
+
+	i3cdev_free_bufs(bufs, nxfers);
+	return ret;
+}
+
+static int i3cdev_ioc_get_caps(struct i3cdev_data *i3cdev,
+			       struct i3c_ioc_caps __user *ucaps)
+{
+	struct i3c_ioc_caps caps = {
+		.features = I3C_CAP_XFER,
+		.max_xfers = I3CDEV_MAX_XFERS,
+		.max_total_len = I3CDEV_MAX_TOTAL_LEN,
+	};
+	u32 usize, modes;
+
+	if (get_user(usize, &ucaps->size))
+		return -EFAULT;
+
+	if (usize < I3C_IOC_CAPS_SIZE_VER0)
+		return -EINVAL;
+
+	if (usize > PAGE_SIZE)
+		return -E2BIG;
+
+	scoped_guard(mutex, &i3cdev->xfer_lock) {
+		struct i3c_device *i3c = i3cdev->i3c;
+
+		if (!i3c)
+			return -ENODEV;
+
+		modes = i3c_device_get_supported_xfer_mode(i3c);
+		caps.max_write_len = i3c_device_get_max_write_xfer_bytes(i3c);
+		caps.max_read_len = i3c_device_get_max_read_xfer_bytes(i3c);
+	}
+
+	caps.xfer_modes = modes & I3CDEV_XFER_MODES;
+	caps.size = min_t(u32, usize, sizeof(caps));
+
+	return copy_struct_to_user(ucaps, usize, &caps, sizeof(caps), NULL);
+}
+
+static long
+i3cdev_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
+{
+	struct i3cdev_data *i3cdev = file->private_data;
+	void __user *uarg = (void __user *)arg;
+
+	/*
+	 * Match on the command number and ignore the size encoded in the
+	 * command: I3C_IOC_XFER(N) encodes the number of transfers there, and
+	 * a newer struct i3c_ioc_caps may be larger, with its size field
+	 * saying how much to fill in.
+	 */
+	if (_IOC_TYPE(cmd) != I3C_DEV_IOC_MAGIC ||
+	    _IOC_DIR(cmd) != (_IOC_READ | _IOC_WRITE))
+		return -ENOTTY;
+
+	if (_IOC_NR(cmd) == _IOC_NR(I3C_IOC_GET_CAPS))
+		return i3cdev_ioc_get_caps(i3cdev, uarg);
+
+	if (_IOC_NR(cmd) == _IOC_NR(I3C_IOC_XFER(0)))
+		return i3cdev_ioc_xfer(i3cdev, cmd, uarg);
+
+	return -ENOTTY;
+}
+
+static int i3cdev_open(struct inode *inode, struct file *file)
+{
+	file->private_data = container_of(inode->i_cdev, struct i3cdev_data,
+					  cdev);
+
+	/* Transfers have no file position, so refuse pread() and pwrite() */
+	return stream_open(inode, file);
+}
+
+static const struct file_operations i3cdev_fops = {
+	.owner		= THIS_MODULE,
+	.read		= i3cdev_read,
+	.write		= i3cdev_write,
+	.unlocked_ioctl	= i3cdev_ioctl,
+	.compat_ioctl	= compat_ptr_ioctl,
+	.open		= i3cdev_open,
+};
+
+static void i3cdev_dev_release(struct device *dev)
+{
+	struct i3cdev_data *i3cdev = container_of(dev, struct i3cdev_data, dev);
+
+	ida_free(&i3cdev_ida, i3cdev->id);
+	kfree(i3cdev);
+}
+
+static int i3cdev_probe(struct i3c_device *i3c)
+{
+	struct device *parent = i3cdev_to_dev(i3c);
+	struct i3cdev_data *i3cdev;
+	int ret;
+
+	i3cdev = kzalloc_obj(*i3cdev, GFP_KERNEL);
+	if (!i3cdev)
+		return -ENOMEM;
+
+	ret = ida_alloc_max(&i3cdev_ida, MINORMASK, GFP_KERNEL);
+	if (ret < 0) {
+		kfree(i3cdev);
+		return ret;
+	}
+
+	i3cdev->id = ret;
+	i3cdev->i3c = i3c;
+	mutex_init(&i3cdev->xfer_lock);
+	cdev_init(&i3cdev->cdev, &i3cdev_fops);
+	i3cdev->cdev.owner = THIS_MODULE;
+
+	device_initialize(&i3cdev->dev);
+	i3cdev->dev.devt = MKDEV(MAJOR(i3cdev_number), i3cdev->id);
+	i3cdev->dev.class = &i3cdev_class;
+	i3cdev->dev.parent = parent;
+	i3cdev->dev.release = i3cdev_dev_release;
+
+	ret = dev_set_name(&i3cdev->dev, "%s", dev_name(parent));
+	if (ret)
+		goto err_put_dev;
+
+	ret = cdev_device_add(&i3cdev->cdev, &i3cdev->dev);
+	if (ret) {
+		/*
+		 * The cdev may have become visible, and been opened, before
+		 * cdev_device_add() failed. Make further calls fail, as
+		 * remove() does.
+		 */
+		mutex_lock(&i3cdev->xfer_lock);
+		i3cdev->i3c = NULL;
+		mutex_unlock(&i3cdev->xfer_lock);
+		goto err_put_dev;
+	}
+
+	i3cdev_set_drvdata(i3c, i3cdev);
+
+	return 0;
+
+err_put_dev:
+	put_device(&i3cdev->dev);
+	return ret;
+}
+
+static void i3cdev_remove(struct i3c_device *i3c)
+{
+	struct i3cdev_data *i3cdev = i3cdev_get_drvdata(i3c);
+
+	/* Wait for any ongoing transfer, then make new ones fail */
+	scoped_guard(mutex, &i3cdev->xfer_lock)
+		i3cdev->i3c = NULL;
+
+	cdev_device_del(&i3cdev->cdev, &i3cdev->dev);
+	put_device(&i3cdev->dev);
+}
+
+static const struct i3c_device_id i3cdev_ids[] = {
+	I3C_CLASS(I3C_DCR_OCP_RECOVERY, NULL),
+	{ }
+};
+MODULE_DEVICE_TABLE(i3c, i3cdev_ids);
+
+static struct i3c_driver i3cdev_driver = {
+	.driver = {
+		.name = "i3cdev",
+	},
+	.probe = i3cdev_probe,
+	.remove = i3cdev_remove,
+	.id_table = i3cdev_ids,
+};
+
+static int __init i3cdev_init(void)
+{
+	int ret;
+
+	ret = alloc_chrdev_region(&i3cdev_number, 0, I3C_MINORS, "i3c");
+	if (ret)
+		return ret;
+
+	ret = class_register(&i3cdev_class);
+	if (ret)
+		goto err_unreg_chrdev;
+
+	ret = i3c_driver_register(&i3cdev_driver);
+	if (ret)
+		goto err_unreg_class;
+
+	return 0;
+
+err_unreg_class:
+	class_unregister(&i3cdev_class);
+err_unreg_chrdev:
+	unregister_chrdev_region(i3cdev_number, I3C_MINORS);
+	return ret;
+}
+
+static void __exit i3cdev_exit(void)
+{
+	i3c_driver_unregister(&i3cdev_driver);
+	class_unregister(&i3cdev_class);
+	unregister_chrdev_region(i3cdev_number, I3C_MINORS);
+}
+
+MODULE_AUTHOR("Vitor Soares <soares@synopsys.com>");
+MODULE_AUTHOR("Sam Agazaryan <samagazaryan@google.com>");
+MODULE_DESCRIPTION("I3C /dev entries driver");
+MODULE_LICENSE("GPL");
+
+module_init(i3cdev_init);
+module_exit(i3cdev_exit);
diff --git a/include/linux/i3c/device.h b/include/linux/i3c/device.h
index 22f51df69cb6..d43702d3a376 100644
--- a/include/linux/i3c/device.h
+++ b/include/linux/i3c/device.h
@@ -14,6 +14,7 @@
 #include <linux/kconfig.h>
 #include <linux/device-id/i3c.h>
 #include <linux/module.h>
+#include <uapi/linux/i3c/i3cdev.h>
 
 /**
  * enum i3c_error_code - I3C error codes
@@ -38,22 +39,6 @@ enum i3c_error_code {
 	I3C_ERROR_M2,
 };
 
-/**
- * enum i3c_xfer_mode - I3C xfer mode ids
- * @I3C_HDR_DDR: DDR mode
- * @I3C_HDR_TSP: TSP mode
- * @I3C_HDR_TSL: TSL mode
- * @I3C_SDR: SDR mode (NOT HDR mode)
- */
-enum i3c_xfer_mode {
-	/* The below 3 value (I3C_HDR*) must match GETCAP1 Byte bit position */
-	I3C_HDR_DDR = 0,
-	I3C_HDR_TSP = 1,
-	I3C_HDR_TSL = 2,
-	/* Use for default SDR transfer mode */
-	I3C_SDR = 31,
-};
-
 /**
  * struct i3c_xfer - I3C data transfer
  * @rnw: encodes the transfer direction. true for a read, false for a write
diff --git a/include/uapi/linux/i3c/i3cdev.h b/include/uapi/linux/i3c/i3cdev.h
new file mode 100644
index 000000000000..931b1a12c141
--- /dev/null
+++ b/include/uapi/linux/i3c/i3cdev.h
@@ -0,0 +1,112 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+/*
+ * Copyright (c) 2020 Synopsys, Inc. and/or its affiliates.
+ * Copyright (c) 2026 Google LLC
+ *
+ * Author: Vitor Soares <vitor.soares@synopsys.com>
+ */
+
+#ifndef _UAPI_I3C_DEV_H_
+#define _UAPI_I3C_DEV_H_
+
+#include <linux/const.h>
+#include <linux/ioctl.h>
+#include <linux/types.h>
+
+/* IOCTL commands */
+#define I3C_DEV_IOC_MAGIC	0x07
+
+#define I3C_DEV_DIR_WRITE	0
+#define I3C_DEV_DIR_READ	1
+
+/**
+ * enum i3c_xfer_mode - I3C xfer mode ids
+ * @I3C_HDR_DDR: DDR mode
+ * @I3C_HDR_TSP: TSP mode
+ * @I3C_HDR_TSL: TSL mode
+ * @I3C_SDR: SDR mode (NOT HDR mode)
+ */
+enum i3c_xfer_mode {
+	/* HDR modes are numbered by their bit position in GETCAPS byte 1 */
+	I3C_HDR_DDR = 0,
+	I3C_HDR_TSP = 1,
+	I3C_HDR_TSL = 2,
+	/* SDR uses a bit no HDR mode can take */
+	I3C_SDR = 31,
+};
+
+/**
+ * struct i3c_ioc_xfer - I3C ioctl transfer
+ * @data: Pointer to the userspace buffer with transmit or receive data.
+ * @len: Length of the data buffer, in bytes.
+ * @actual_len: Number of bytes actually received on a read (output).
+ * @direction: Transfer direction in SDR mode (I3C_DEV_DIR_WRITE or
+ *	       I3C_DEV_DIR_READ).
+ * @cmd: Command code in HDR modes (0x00-0x7f write, 0x80-0xff read).
+ * @mode: Transfer mode (enum i3c_xfer_mode). All transfers passed to one
+ *	  I3C_IOC_XFER call must use the same mode.
+ * @pad: Reserved for future extensions; must be zeroed.
+ */
+struct i3c_ioc_xfer {
+	__u64 data;
+	__u16 len;
+	__u16 actual_len;
+	union {
+		__u8 direction;
+		__u8 cmd;
+	};
+	__u8 mode;
+	__u8 pad[2];
+};
+
+/* Features reported in struct i3c_ioc_caps.features */
+#define I3C_CAP_XFER		_BITULL(0)	/* I3C_IOC_XFER is supported */
+
+/* Size of the first published version of struct i3c_ioc_caps */
+#define I3C_IOC_CAPS_SIZE_VER0	32
+
+/**
+ * struct i3c_ioc_caps - i3cdev capabilities
+ * @size: Size of this structure, in bytes. Userspace sets it before calling
+ *	  I3C_IOC_GET_CAPS; the kernel fills in at most @size bytes and sets
+ *	  @size to the number of bytes it filled in.
+ * @xfer_modes: Bit N is set if I3C_IOC_XFER can use transfer mode N
+ *		(enum i3c_xfer_mode) with this target. (1U << I3C_SDR) is
+ *		always set.
+ * @features: Bitmask of I3C_CAP_* features supported by the kernel.
+ * @max_xfers: Maximum number of transfers in one I3C_IOC_XFER call.
+ * @max_total_len: Maximum total length, in bytes, of the data buffers of
+ *		   all transfers in one I3C_IOC_XFER call.
+ * @max_write_len: Maximum length, in bytes, of one SDR write: the smaller of
+ *		   the target's maximum write length (MWL) and the
+ *		   controller's limit, or 0 if neither reports one. Longer
+ *		   SDR writes are rejected.
+ * @max_read_len: Maximum length, in bytes, of one SDR read: the smaller of
+ *		  the target's maximum read length (MRL) and the controller's
+ *		  limit, or 0 if neither reports one. Longer SDR reads in
+ *		  I3C_IOC_XFER are rejected, and read() asks for at most this
+ *		  many bytes. The target may still end a read early.
+ */
+struct i3c_ioc_caps {
+	__u32 size;
+	__u32 xfer_modes;
+	__u64 features;
+	__u32 max_xfers;
+	__u32 max_total_len;
+	__u32 max_write_len;
+	__u32 max_read_len;
+};
+
+#define __I3C_XFER_SIZE(type)	\
+	((((sizeof(struct i3c_ioc_xfer)) * (type)) < (1 << _IOC_SIZEBITS)) \
+	? ((sizeof(struct i3c_ioc_xfer)) * (type)) : 0)
+
+#define I3C_XFER_SIZE(N)	__I3C_XFER_SIZE(N)
+
+#define I3C_IOC_XFER(N)	\
+	_IOC(_IOC_READ | _IOC_WRITE, I3C_DEV_IOC_MAGIC, 0x40, I3C_XFER_SIZE(N))
+
+#define I3C_IOC_GET_CAPS	\
+	_IOWR(I3C_DEV_IOC_MAGIC, 0x41, struct i3c_ioc_caps)
+
+#endif
-- 
2.56.1.987.g2ec0ab4260-goog

