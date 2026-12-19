Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697309;
	b=5iskQkTd90uJXMd9+PLRqKqjyrE+iLFtK4wRcAkniuskuiajPKpEu3f0fuHt8Kt9RJ97
	 uoR8rmxyTvvvAHvdME5yLMzlP1KQOMCpqeLO/Mbr+iCV23w3Yygb01WmvGOJvE7I1hFOk
	 F1GRIJyeOQk3z+Rfq8ACqMYInqw5MvLiUGLxYQREKWNTudEHNqL88AZBaT9IOw5HTXai7
	 z7nSDFjsG/+spaDkj9TKozUgjs5THiLULh3DvgII5mX0bdYhR4jNPjknZN6+Iz2rRHziM
	 /jPQzzSWUmYpMRewepGEvmoezJRwVZIOU9Qt9VvhQruHOyPFG0VSFnlcgyBsDwaeWvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wf4Y7G0FGHjVxmiJNu0NKENflgzDNMMmE8ly/zzSvJc=;
	b=HowkMyNyDjbztNY/ulj014hJj1gkzecub6JY0TD+KBkvhYRiLxDdWFXd++dBTJzLxHXu
	 gu+6ssesYs6KLSllu/gSQXqx0zQWESXY3Ylyth2ox7l754BYVutKv9S73SQ+ZOVwzkbND
	 yU6JY4xHdGIJ/wEss+xijrUjl4pKXJxKXQd3cligUgu58ZPYkwi8PbzP+LrIG2FH7p+k3
	 ONuc4TV5Kp8VkH0XmSTUydckOwAdTSh74rN0DZa09MtZ2mmZ6dE7YEw/nb+7mSgp++hvW
	 QFQ5oOPCVoQl4Pj4S4RkRqCrwKQnDUVGhMGrkbGYtr4qqbD8XHteOHT1K5rp5ReOiVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lpo6eHmT;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EAD606A33C
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40EAD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lpo6eHmT
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94cae523e11so292555685a.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697308; x=1798302108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wf4Y7G0FGHjVxmiJNu0NKENflgzDNMMmE8ly/zzSvJc=;
        b=Lpo6eHmTzr3aD6IJiLrr/HvNpSSujlmUB6zyWFkJQc81WitEP8Z/D6HM+fYhw3PZdq
         Tu+EDd8AJIzEE9jFMWPoL2Ymvqry8BvNiuXd/7/I9phkRPsdVei5h/Y6oJZFaw4uNcpv
         zVDJAK2EnBZX2RVpHdAZsp+S63SUIUD6QFD+d4nuiUgXMK9JkiRPfFrlqfU1oqmNVWDj
         pXh3CPlmzEoUWlG7Yhkz3AeTzU1Ty3rU9CJnUsz7fy6dHuyV9eEjodMOJoohbLB7lJ8a
         ouAhQkq+XDL4ffA+TuGpxfvjJ4zVFShphk78PPsc8AOhSDc+JdCM0ZQ80QnRXmMf7IHO
         cnYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697308; x=1798302108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wf4Y7G0FGHjVxmiJNu0NKENflgzDNMMmE8ly/zzSvJc=;
        b=r+XTMTrB25rsrsxbPeAuD2eKJhOw109fse3bgyonLy8CdXh3kgya8hhyVdKjvrFjtu
         1BzrOaIA0coDJOFRnSkBX0RIiwgwlVm2VvVygXpl+Qit0ittKvoxtE0R/EtZgugiCmve
         uLMbg1FKxyPLYdNyw2yX18xLJfgOhHhiEDRLJ8elnUQ/PbOxJEcjFvKz/32C6gmbRe60
         4EfUX1P9O3NPNAM9E2nW+DxY11hFKYdIw8JasAEE65/UKiw8qWH5g9GtGGApe4M6aO8U
         Do3MPCp5kIXpcSBR84qEe9bxkJeKl376JoP6wiuVjxYI7vGSxBjCtbxsokcOWYDK+4p3
         mCbw==
X-Forwarded-Encrypted: i=1; AL+hErEpYgwj7kxOrXhA1MGztFCXXtBWbAXmHOv0K/FRr6FlfkQm7Rbu6088WPSDF+PpL9YLcPay1bzrooEBOvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCET2gK0WNU86fickJQ/bBOoFhI0uqSuvBn+RMTRdxcKIBcJGr
	L/08QD2aICuqIPlZkJgXzHZ9KbvjIvIKpxzTk+c2QMy3vJ7V2AwQ8loq
X-Gm-Gg: AZFdTZcKX2XkMELobgnwVuMVL5UIdCgJ8UN3td2lHxTjgkfad1CP4B3jzK5pIkm7pA+
	2eTJsLq2N4veUk9zOm1cAMmTqquXCQAmPPAKdLCJzB+O1STjbnrwXgd2qL24FdVA17BH8Qq1X/R
	iHkcEyvSQrxTdwcK+YSdekLJ3yP4K6hMmVgKLMZGHUQ/JEE4qdRZZXTLdCKNFg6/l902EqSxLc9
	A5pLwoRPWnof2QJZlX6btbws8qidSyylrsfXL1fYBNozNpaqtFrScA07rJ0+CqJOiwM7wSJjceV
	3YCV1o7fREHldWqC78SvtBBLVR8wzVME9YSbhEtKVm210Ercg3sjxxPVY+H55U5VGELFrOCRwRH
	zF2sn0W+9HsouPnPYhFXpGfVZWH7ozcREOt0RvxAW8Wa+201FDkFzL8K2cbHUQhPcfTjE9IsC0W
	VUG1eBhJSoX9W21iROSkdPE8zpl0rl44KUW7YZ0z2VByq+GT2Bq+ZrAUGZm24j87S4bZFbi2WSg
	9A5VZIilDDOHjuE16KZeMIR55BPCT2z4CzmeLy4QotmAnaewJRCu6U6uilsFkFuJFVJSrkgaL+E
	K+g95pP7otoN3pGneXLb65twgsYMHCNRWdgZQNTkoOj6LdX82fNEkMJOTt6Fsurf7MZNBSJ6zsi
	g
X-Received: by 2002:a05:620a:44d4:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-951de27c94bmr372710385a.78.1797697308148;
        Sat, 19 Dec 2026 08:21:48 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:47 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/3] hwmon: register inputs as IIO channels
Date: Sat, 19 Dec 2026 16:21:01 +0000
Message-ID: <20261219162102.25791-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

There is no API for kernel drivers to read hardware monitoring sensors,
so a driver that needs one, such as an e-paper display driver needing
the panel temperature from its PMIC, has to look up a thermal zone by
name.

With CONFIG_HWMON_IIO, register the voltage, current, temperature and
humidity inputs of a device whose devicetree node has #io-channel-cells
as IIO channels, so that consumers can read them with the IIO consumer
API and reference them with io-channels. Using the property rather than
a driver flag lets a board use any hwmon driver without changing it.
These sensor types have the same units in both subsystems, and reads go
through the driver's read callback under the hwmon lock, as sysfs reads
do.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For hwmon.

 Documentation/hwmon/hwmon-kernel-api.rst |   7 ++
 drivers/hwmon/Kconfig                    |   9 ++
 drivers/hwmon/hwmon.c                    | 138 +++++++++++++++++++++++
 3 files changed, 154 insertions(+)

diff --git a/Documentation/hwmon/hwmon-kernel-api.rst b/Documentation/hwmon/hwmon-kernel-api.rst
index c3eb433a78f6..cc84ed4707f6 100644
--- a/Documentation/hwmon/hwmon-kernel-api.rst
+++ b/Documentation/hwmon/hwmon-kernel-api.rst
@@ -105,6 +105,13 @@ the sensor is attached to a thermal zone, it also notifies the thermal
 subsystem to update the thermal zone. hwmon_notify_event() returns 0 on
 success or a negative error code on failure.
 
+There is no API for other kernel drivers to read hardware monitoring
+attributes directly. With CONFIG_HWMON_IIO, if the devicetree node of the
+device has an ``#io-channel-cells`` property, its voltage, current,
+temperature and humidity inputs are also registered as processed IIO
+channels, in the order of the chip description, so that other drivers can
+read them with the IIO consumer API through an ``io-channels`` property.
+
 Using devm_hwmon_device_register_with_info()
 --------------------------------------------
 
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 247507a4ddde..8a550f106aba 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -36,6 +36,15 @@ config HWMON_DEBUG_CHIP
 	  a problem with I2C support and want to see more of what is going
 	  on.
 
+config HWMON_IIO
+	bool "Register hardware monitoring inputs as IIO channels"
+	depends on IIO=y || IIO=HWMON
+	help
+	  Say Y here to register the voltage, current, temperature and
+	  humidity inputs of a hardware monitoring device as IIO channels
+	  when its devicetree node has an #io-channel-cells property, so
+	  that other drivers can read them with the IIO consumer API.
+
 comment "Native drivers"
 
 config SENSORS_ABITUGURU
diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 73a818806d3d..9fad19a7e52e 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -16,10 +16,12 @@
 #include <linux/hwmon.h>
 #include <linux/i2c.h>
 #include <linux/idr.h>
+#include <linux/iio/iio.h>
 #include <linux/kstrtox.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
 #include <linux/pci.h>
 #include <linux/property.h>
 #include <linux/slab.h>
@@ -311,6 +313,133 @@ static void hwmon_thermal_notify(struct device *dev, int index)
 	}
 }
 
+/* IIO channel handling */
+
+#if IS_ENABLED(CONFIG_HWMON_IIO)
+
+/* sensor types whose input attribute has the same unit as the IIO channel */
+static const struct hwmon_iio_type {
+	enum hwmon_sensor_types type;
+	u32 input;
+	enum iio_chan_type iio_type;
+} hwmon_iio_types[] = {
+	{ hwmon_in, hwmon_in_input, IIO_VOLTAGE },
+	{ hwmon_curr, hwmon_curr_input, IIO_CURRENT },
+	{ hwmon_temp, hwmon_temp_input, IIO_TEMP },
+	{ hwmon_humidity, hwmon_humidity_input, IIO_HUMIDITYRELATIVE },
+};
+
+static const struct hwmon_iio_type *hwmon_iio_find_type(enum hwmon_sensor_types type)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(hwmon_iio_types); i++)
+		if (hwmon_iio_types[i].type == type)
+			return &hwmon_iio_types[i];
+
+	return NULL;
+}
+
+static int hwmon_iio_read_raw(struct iio_dev *indio_dev,
+			      struct iio_chan_spec const *chan,
+			      int *val, int *val2, long mask)
+{
+	struct device *hdev = iio_device_get_drvdata(indio_dev);
+	struct hwmon_device *hwdev = to_hwmon_device(hdev);
+	const struct hwmon_iio_type *t = &hwmon_iio_types[chan->address];
+	long v;
+	int ret;
+
+	if (mask != IIO_CHAN_INFO_PROCESSED)
+		return -EINVAL;
+
+	guard(mutex)(&hwdev->lock);
+
+	ret = hwdev->chip->ops->read(hdev, t->type, t->input, chan->channel, &v);
+	if (ret < 0)
+		return ret;
+
+	*val = v;
+
+	return IIO_VAL_INT;
+}
+
+static const struct iio_info hwmon_iio_info = {
+	.read_raw = hwmon_iio_read_raw,
+};
+
+/*
+ * Register an IIO channel for each visible input of the supported sensor
+ * types, in the order of the chip info, so that in-kernel consumers can
+ * read them with the IIO consumer API.
+ */
+static int hwmon_iio_register(struct device *hdev)
+{
+	struct hwmon_device *hwdev = to_hwmon_device(hdev);
+	const struct hwmon_channel_info * const *info = hwdev->chip->info;
+	const struct hwmon_ops *ops = hwdev->chip->ops;
+	void *drvdata = dev_get_drvdata(hdev);
+	struct iio_chan_spec *channels;
+	struct iio_dev *indio_dev;
+	int i, j, n = 0;
+
+	for (i = 0; info[i]; i++) {
+		const struct hwmon_iio_type *t = hwmon_iio_find_type(info[i]->type);
+
+		for (j = 0; t && info[i]->config[j]; j++)
+			if ((info[i]->config[j] & BIT(t->input)) &&
+			    hwmon_is_visible(ops, drvdata, t->type, t->input, j))
+				n++;
+	}
+
+	if (!n)
+		return 0;
+
+	channels = devm_kcalloc(hdev, n, sizeof(*channels), GFP_KERNEL);
+	if (!channels)
+		return -ENOMEM;
+
+	n = 0;
+	for (i = 0; info[i]; i++) {
+		const struct hwmon_iio_type *t = hwmon_iio_find_type(info[i]->type);
+
+		for (j = 0; t && info[i]->config[j]; j++) {
+			if (!(info[i]->config[j] & BIT(t->input)) ||
+			    !hwmon_is_visible(ops, drvdata, t->type, t->input, j))
+				continue;
+
+			channels[n].type = t->iio_type;
+			channels[n].indexed = 1;
+			channels[n].channel = j;
+			channels[n].address = t - hwmon_iio_types;
+			channels[n].info_mask_separate = BIT(IIO_CHAN_INFO_PROCESSED);
+			n++;
+		}
+	}
+
+	indio_dev = devm_iio_device_alloc(hdev, 0);
+	if (!indio_dev)
+		return -ENOMEM;
+
+	indio_dev->name = hwdev->name;
+	indio_dev->info = &hwmon_iio_info;
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->channels = channels;
+	indio_dev->num_channels = n;
+	iio_device_set_drvdata(indio_dev, hdev);
+
+	return devm_iio_device_register(hdev, indio_dev);
+}
+
+#else
+
+static int hwmon_iio_register(struct device *hdev)
+{
+	return 0;
+}
+
+#endif /* IS_ENABLED(CONFIG_HWMON_IIO) */
+
 static int hwmon_attr_base(enum hwmon_sensor_types type)
 {
 	if (type == hwmon_in || type == hwmon_intrusion)
@@ -1028,6 +1157,15 @@ __hwmon_device_register(struct device *dev, const char *name, void *drvdata,
 		}
 	}
 
+	if (chip && chip->ops->read &&
+	    of_property_present(hdev->of_node, "#io-channel-cells")) {
+		err = hwmon_iio_register(hdev);
+		if (err) {
+			device_unregister(hdev);
+			goto ida_remove;
+		}
+	}
+
 	return hdev;
 
 free_hwmon:
-- 
2.53.1

