Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366075;
	b=qjO/ACGyFNkx3YZu9rARMl34mCc4yojqOMJKsXyACFokIYGV3NWQGsZN7OtTbv3lxLkX
	 eebhGEGWGUHtI/WEnmRsRLoRT1670TWWnyI7Llvmi8c9RcY4ESPZ9Q5dOI89oihwIY7ei
	 mH3DWCOGY3rErMU7bLe03nHmScaXuK89knAB33LL97e8/LhwOAKBc+jXqyZUewAFDupWJ
	 FYbaUjzXhqo/bBuckxRdOIxeElSIHamhMlpQCWR9h4C37kvCkm3M4pJvoB7dgton37LQh
	 EnD2RS+fM2RNrAKpqd8y2xjiKVMkuj2jFRPZoZmUF98kzzGK7ezNXhCvlwkbAeHZKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Zwlr6vjs72nzXpnTCYnXhWeb5X2RxLPNK9SiewKgURY=;
	b=RFl7z0eYO3iHjGdJ0kLa6eYjtzOuDx2VN1w9C8GCH+QZozXuUI+E9hXbL+4Z+ALpodz3
	 8q3Ire+tBYUdrJwYIrr1fEWUkhfW5gUbiIK2sfJqqSFlG715WZ97CIhP5KE0uOZsT9aPD
	 h7EX/Tl4gkME1OWSP/k73/f0+TRm1q2Q4fjHadKrxKzWHF9VHQRR11eIW7Rd5BVJF/YAW
	 ughTDtvu9sFT7hZtmDtD2fKRnnGcWJUHHUZazus1k64kdSC0FsYgfVqc4/aREHAof492m
	 bXrWJh6Ve276cAQvMTrAj8yCyobCzGmZJBETWAQo6I/6pHXPSTtttoqFl99lKS4ej3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8dhEKRC;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2591606A687
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2591606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8dhEKRC
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso4575211fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366073; x=1796970873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zwlr6vjs72nzXpnTCYnXhWeb5X2RxLPNK9SiewKgURY=;
        b=Z8dhEKRC/WZzNc82Bt8VLA+ITir852PBw5jFi74sboz8YYRyuyP29Kl08Wxx6m7G28
         k/Uw7DivIMS+XhdmIhJDoIu7d5rFFpYiUiaYIKygY8zYTa6lO/fq8O7e4rnxo45KRnzg
         wl/2Oqv1eI0/VsWZU9S1nrlZ6aRpVkFpek5X5u/qh7Jf6MIxCD0V5vjMpuaHIoPJ4NLW
         fFpIbaDDSVevS9oJJR9nTN/4VRdiFc+2NgDtDpODWU5Q2BbLBHNIEyKnF55T1OgHXyEa
         z6x7JqGK3IABLc6atXFuT64velEwT7GSImcKs+HXQaksXxDjmY8g13E00k+vZUREMZ8l
         O2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366073; x=1796970873;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zwlr6vjs72nzXpnTCYnXhWeb5X2RxLPNK9SiewKgURY=;
        b=rkvxqFF2oDngkgjhdmiBswtYNSXI3HYEOMGlSr4CVxXkjKWLxqOs55COw4SUyM8ay8
         FikjdS9ospQcSI2nU0oJwj4IwrdXuTlviHkQeV/kesVNAFWjRxWZbsc2sj7hRnP4CC7W
         SAafi4zt+9XSkkdceOlb4zNCIHE/1Fxg5aLOaufm9MPZmIPp/hE2TIonOrqhc7uJwiY6
         plUJwsXR5ONUNk0YahEqeryC74q3o9z8vhhNPMXEJvw+AHPhw+I7wLKDN5VIevnQrlUi
         Q1Sn1c78SbV/6TtXUrfpP5MThGGTFYvnAu5aoMjO69mtuB0p8e6LpnjMgGxfj5nSMivH
         JVBA==
X-Forwarded-Encrypted: i=1; AL+hErHn3aF904OvxiKOa0RVjrvMKIuW2s5rIuIrwH2QCUJ0ov+N56x4/DZT4aziIJsBPGVVVfkc2e1e6rD1RB4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vKWGnr9d2sH0WWz23UQ75DWIhQN3UmXWyqiAwZ+5B570+Mw45
	8Rvqc3gW5FPwEEYT3U8G887YhEzwQyR/XxdwB/DcEBtJmaFnWIzhK2Xs
X-Gm-Gg: AZFdTZdQl6dZbUBpT107VnQ5J+Qbmp7zTFQDTVyXUij0SV2+Ol2+noDc1dv97Eoq+nG
	ZHEPwIExAblCpT8uy0mpd+h45/I1PxWw07VfUv/TS2kPKgxffNbJLkoINR4QUI/jzpca1pnIJyP
	0/R4YpW0ZA0yZEg1tNqlV1kZ7JYe3ob8Lsxaaoh/IkY4+3hQSfmRio11sIVDGs/eVQNHN5iu+vt
	e1Yf74NVg5yFg5Y4szhIR12G4jOhqFsISyxt+k+D0LtZaoQVxaRMAG4REjZlkNWeo1pjJidE3mv
	3oUricpd9+SK8tJ5dBm/O26qsIfyE55ksZBV7j2FItaUu+JumN+RRBhKzhOvFG4iLbIllBsjxWw
	bMlnNVu0wcujE8Wni7bibqSsEqQpWkxuTjgaFb1HKXHsLzu5uVQSq62naYLRP2FlwrqRQBJhcOE
	jqhXaXkLTq50zlMb5G0KOCEKYpkLSBdFOaDxfuAAdfPbtKTpuovkBUsw+T/xhN5LTn+yP/Z3Un7
	8tt4q09yEn/1z1B+iV4XLjKyLp2aWq5XE02Kuuw6v4ECFNYXqZSkgVv2QKu0rkQtTdDBQ3WoKr0
	AJ/kMdx/7WEGOKKllHQXljXATv0hqmjjDhZxJZy0SS4tUSIt63DTjwyqBhAumWAkthgRhESuX1H
	u31+MsOMv5g==
X-Received: by 2002:a05:651c:111b:b0:3af:fe52:1b87 with SMTP id 38308e7fff4ca-3b0045177dbmr2393771fa.28.1796366072846;
        Thu, 03 Dec 2026 22:34:32 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ad2adsm4446611fa.26.2026.12.03.22.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:34:32 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	=?UTF-8?q?Micha=C5=82=20Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] platform/asus: Add driver for ASUS Transformer's Dock of Tegra based devices
Date: Fri,  4 Dec 2026 08:34:14 +0200
Message-ID: <20261204063414.63617-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204063414.63617-1-clamor95@gmail.com>
References: <20261204063414.63617-1-clamor95@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Michał Mirosław <mirq-linux@rere.qmqm.pl>

The ASUS Transformer dock used by Tegra-based devices has an extended I2C
bus where certain devices are hot-pluggable and their presence
is indicated by a GPIO line. The set of hot-pluggable devices must be
predetermined and static.

Signed-off-by: Michał Mirosław <mirq-linux@rere.qmqm.pl>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/platform/asus/Kconfig                 |  12 +
 drivers/platform/asus/Makefile                |   1 +
 drivers/platform/asus/asus-transformer-dock.c | 282 ++++++++++++++++++
 3 files changed, 295 insertions(+)
 create mode 100644 drivers/platform/asus/asus-transformer-dock.c

diff --git a/drivers/platform/asus/Kconfig b/drivers/platform/asus/Kconfig
index 0219418ce3523..04ca3105cf5ed 100644
--- a/drivers/platform/asus/Kconfig
+++ b/drivers/platform/asus/Kconfig
@@ -113,6 +113,18 @@ config ASUS_ARMOURY
 	  To compile this driver as a module, choose M here: the module will
 	  be called asus-armoury.
 
+config ASUS_TRANSFORMER_DOCK
+	tristate "ASUS Transformer Dock for Tegra based devices"
+	depends on GPIOLIB
+	depends on I2C && OF
+	depends on ARCH_TEGRA
+	help
+	  Say Y here if you want support for ASUS Transformer Dock for
+	  Tegra devices.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called asus-transformer-dock.
+
 config ASUS_WMI
 	tristate "ASUS WMI Driver"
 	depends on ACPI_WMI
diff --git a/drivers/platform/asus/Makefile b/drivers/platform/asus/Makefile
index 7bb25cba4853d..f130141dda534 100644
--- a/drivers/platform/asus/Makefile
+++ b/drivers/platform/asus/Makefile
@@ -10,5 +10,6 @@ obj-$(CONFIG_ASUS_ARMOURY)	+= asus-armoury.o
 obj-$(CONFIG_ASUS_WMI)		+= asus-wmi.o
 obj-$(CONFIG_ASUS_NB_WMI)	+= asus-nb-wmi.o
 obj-$(CONFIG_ASUS_TF103C_DOCK)	+= asus-tf103c-dock.o
+obj-$(CONFIG_ASUS_TRANSFORMER_DOCK)	+= asus-transformer-dock.o
 obj-$(CONFIG_EEEPC_LAPTOP)	+= eeepc-laptop.o
 obj-$(CONFIG_EEEPC_WMI)		+= eeepc-wmi.o
diff --git a/drivers/platform/asus/asus-transformer-dock.c b/drivers/platform/asus/asus-transformer-dock.c
new file mode 100644
index 0000000000000..a3f5e5ddcb0c7
--- /dev/null
+++ b/drivers/platform/asus/asus-transformer-dock.c
@@ -0,0 +1,282 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/slab.h>
+
+#define ASUS_TF_DOCK_ATTACHED		0
+
+struct asus_tf_dock_priv {
+	struct i2c_adapter adap;
+	struct i2c_adapter *parent;
+	struct device *dev;
+	struct fwnode_handle *i2c_fwnode;
+	struct gpio_desc *gpio;
+	unsigned long state_flags;
+};
+
+static inline struct i2c_adapter *asus_tf_dock_parent(struct i2c_adapter *adap)
+{
+	struct asus_tf_dock_priv *priv =
+		container_of(adap, struct asus_tf_dock_priv, adap);
+
+	return priv->parent;
+}
+
+static int asus_tf_dock_master_xfer(struct i2c_adapter *adap,
+				    struct i2c_msg msgs[], int num)
+{
+	struct i2c_adapter *parent = asus_tf_dock_parent(adap);
+
+	return __i2c_transfer(parent, msgs, num);
+}
+
+static int asus_tf_dock_smbus_xfer(struct i2c_adapter *adap, u16 addr,
+				   unsigned short flags, char read_write,
+				   u8 command, int protocol,
+				   union i2c_smbus_data *data)
+{
+	struct i2c_adapter *parent = asus_tf_dock_parent(adap);
+
+	return __i2c_smbus_xfer(parent, addr, flags, read_write, command,
+				protocol, data);
+}
+
+static u32 asus_tf_dock_functionality(struct i2c_adapter *adap)
+{
+	u32 parent_func = i2c_get_functionality(asus_tf_dock_parent(adap));
+
+	return parent_func & ~I2C_FUNC_SLAVE;
+}
+
+static const struct i2c_algorithm asus_tf_dock_algo_i2c = {
+	.master_xfer = asus_tf_dock_master_xfer,
+	.functionality = asus_tf_dock_functionality,
+};
+
+static const struct i2c_algorithm asus_tf_dock_algo_smbus = {
+	.smbus_xfer = asus_tf_dock_smbus_xfer,
+	.functionality = asus_tf_dock_functionality,
+};
+
+static const struct i2c_algorithm asus_tf_dock_algo_both = {
+	.master_xfer = asus_tf_dock_master_xfer,
+	.smbus_xfer = asus_tf_dock_smbus_xfer,
+	.functionality = asus_tf_dock_functionality,
+};
+
+static const struct i2c_algorithm *const asus_tf_dock_algo[2][2] = {
+	/* non-I2C */
+	{ NULL, &asus_tf_dock_algo_smbus },
+	/* I2C */
+	{ &asus_tf_dock_algo_i2c, &asus_tf_dock_algo_both }
+};
+
+static void asus_tf_dock_lock_bus(struct i2c_adapter *adap, unsigned int flags)
+{
+	i2c_lock_bus(asus_tf_dock_parent(adap), flags);
+}
+
+static int asus_tf_dock_trylock_bus(struct i2c_adapter *adap,
+				    unsigned int flags)
+{
+	return i2c_trylock_bus(asus_tf_dock_parent(adap), flags);
+}
+
+static void asus_tf_dock_unlock_bus(struct i2c_adapter *adap,
+				    unsigned int flags)
+{
+	i2c_unlock_bus(asus_tf_dock_parent(adap), flags);
+}
+
+static const struct i2c_lock_operations asus_tf_dock_lock_ops = {
+	.lock_bus = asus_tf_dock_lock_bus,
+	.trylock_bus = asus_tf_dock_trylock_bus,
+	.unlock_bus = asus_tf_dock_unlock_bus,
+};
+
+static int asus_tf_dock_recover_bus(struct i2c_adapter *adap)
+{
+	return i2c_recover_bus(asus_tf_dock_parent(adap));
+}
+
+static struct i2c_bus_recovery_info asus_tf_dock_recovery_info = {
+	.recover_bus = asus_tf_dock_recover_bus,
+};
+
+static int asus_tf_dock_activate(struct asus_tf_dock_priv *priv)
+{
+	int ret;
+
+	if (test_bit(ASUS_TF_DOCK_ATTACHED, &priv->state_flags))
+		return 0;
+
+	/*
+	 * Store the dev data in adapter dev, since
+	 * previous i2c_del_adapter might have wiped it.
+	 */
+	priv->adap.dev.parent = priv->dev;
+	device_set_node(&priv->adap.dev, priv->i2c_fwnode);
+
+	dev_dbg(priv->adap.dev.parent, "connection detected");
+
+	ret = i2c_add_adapter(&priv->adap);
+	if (!ret)
+		set_bit(ASUS_TF_DOCK_ATTACHED, &priv->state_flags);
+
+	return ret;
+}
+
+static void asus_tf_dock_deactivate(struct asus_tf_dock_priv *priv)
+{
+	if (!test_bit(ASUS_TF_DOCK_ATTACHED, &priv->state_flags))
+		return;
+
+	dev_dbg(priv->adap.dev.parent, "disconnection detected");
+
+	i2c_del_adapter(&priv->adap);
+	clear_bit(ASUS_TF_DOCK_ATTACHED, &priv->state_flags);
+}
+
+static irqreturn_t asus_tf_dock_interrupt(int irq, void *dev_id)
+{
+	struct asus_tf_dock_priv *priv = dev_id;
+	int state;
+
+	/* debounce */
+	msleep(20);
+
+	state = gpiod_get_value_cansleep(priv->gpio);
+	if (state < 0)
+		return IRQ_NONE;
+
+	if (state)
+		asus_tf_dock_activate(priv);
+	else
+		asus_tf_dock_deactivate(priv);
+
+	return IRQ_HANDLED;
+}
+
+static void wrap_fwnode_handle_put(void *fwnode)
+{
+	fwnode_handle_put(fwnode);
+}
+
+static void wrap_i2c_put_adapter(void *adapter)
+{
+	i2c_put_adapter(adapter);
+}
+
+static void wrap_asus_tf_dock_deactivate(void *priv)
+{
+	asus_tf_dock_deactivate(priv);
+}
+
+static int asus_tf_dock_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *parent_np;
+	struct i2c_adapter *parent;
+	struct asus_tf_dock_priv *priv;
+	bool is_i2c, is_smbus;
+	int irq, err;
+
+	priv = devm_kzalloc_obj(dev, struct asus_tf_dock_priv);
+	if (!priv)
+		return -ENOMEM;
+
+	platform_set_drvdata(pdev, priv);
+	priv->dev = dev;
+
+	priv->i2c_fwnode = device_get_named_child_node(dev, "i2c");
+	if (!priv->i2c_fwnode)
+		return dev_err_probe(dev, -ENODEV, "Failed to parse i2c node\n");
+
+	err = devm_add_action_or_reset(dev, wrap_fwnode_handle_put, priv->i2c_fwnode);
+	if (err)
+		return err;
+
+	parent_np = of_parse_phandle(dev_of_node(dev), "i2c-parent", 0);
+	if (!parent_np)
+		return dev_err_probe(dev, -ENODEV, "Failed to parse i2c-parent\n");
+
+	parent = of_get_i2c_adapter_by_node(parent_np);
+	of_node_put(parent_np);
+	if (!parent)
+		return dev_err_probe(dev, -ENODEV,
+				     "Failed to get parent I2C adapter\n");
+
+	priv->parent = parent;
+
+	err = devm_add_action_or_reset(dev, wrap_i2c_put_adapter, parent);
+	if (err)
+		return err;
+
+	priv->gpio = devm_gpiod_get(dev, "detect", GPIOD_IN);
+	if (IS_ERR(priv->gpio))
+		return dev_err_probe(dev, PTR_ERR(priv->gpio),
+				     "Failed to get detect GPIO\n");
+
+	is_i2c = parent->algo->master_xfer;
+	is_smbus = parent->algo->smbus_xfer;
+
+	priv->adap.algo = asus_tf_dock_algo[is_i2c][is_smbus];
+	if (!priv->adap.algo)
+		return -EINVAL;
+
+	snprintf(priv->adap.name, sizeof(priv->adap.name),
+		 "asus-transformer-dock (master i2c-%d)", i2c_adapter_id(parent));
+	priv->adap.owner = THIS_MODULE;
+	priv->adap.lock_ops = &asus_tf_dock_lock_ops;
+	priv->adap.class = parent->class;
+	priv->adap.retries = parent->retries;
+	priv->adap.timeout = parent->timeout;
+	priv->adap.quirks = parent->quirks;
+	if (parent->bus_recovery_info)
+		priv->adap.bus_recovery_info = &asus_tf_dock_recovery_info;
+
+	err = devm_add_action_or_reset(dev, wrap_asus_tf_dock_deactivate, priv);
+	if (err)
+		return err;
+
+	irq = gpiod_to_irq(priv->gpio);
+	if (irq < 0)
+		return dev_err_probe(dev, irq, "Failed to request IRQ\n");
+
+	err = devm_request_threaded_irq(dev, irq, NULL, asus_tf_dock_interrupt,
+					IRQF_TRIGGER_RISING | IRQF_TRIGGER_FALLING |
+					IRQF_ONESHOT | IRQF_SHARED,
+					"asus-transformer-dock", priv);
+	if (err)
+		return dev_err_probe(dev, err, "Failed to register IRQ %d\n", irq);
+
+	irq_wake_thread(irq, priv);
+
+	return 0;
+}
+
+static const struct of_device_id asus_tf_dock_of_match[] = {
+	{ .compatible = "asus,transformer-dock" },
+	{ },
+};
+MODULE_DEVICE_TABLE(of, asus_tf_dock_of_match);
+
+static struct platform_driver asus_tf_dock_driver = {
+	.driver	= {
+		.name = "asus-transformer-dock",
+		.of_match_table = asus_tf_dock_of_match,
+	},
+	.probe = asus_tf_dock_probe,
+};
+module_platform_driver(asus_tf_dock_driver);
+
+MODULE_DESCRIPTION("ASUS Transformer's Dock for Tegra based devices");
+MODULE_AUTHOR("Michał Mirosław <mirq-linux@rere.qmqm.pl>");
+MODULE_LICENSE("GPL");
-- 
2.53.0

