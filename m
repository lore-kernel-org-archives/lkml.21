Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394225;
	b=36Q1kAYZkSUy3vUYgCmMfSOTyKj2NDZ91L4DaxtpS3o6FX6sc0WFSH4KQkPjhmCzcB2j
	 ZdH4sdf8E1q0jnprkB6dmjHMV+vYIpdkAAZWuq2q/tUXlJyYHxh0Jiiq5UpXrp9hrAaWQ
	 URvtixrNBy6qg4vzwTfK5WqtObMlZdjLXv+X6SMn1eJG0z5OiJzP2GckplKhYyagjM0TX
	 yIbbRm1v9OwK0TgqYt5buEwbiiWBycnZrwcr7VaEniaR0sDlT/099aWHuolHBabiAH8RV
	 IzM3DD2o1Gu42Vlq2M1bfvzwygIGEOmVwnGz5VQ2N9afPZzyGFGPb5kpxDseEqhJWDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QT21r+qCgiPRh+apcp3S8pifXC8vycFKfl5AZtmQ5R0=;
	b=aQDtd7jMEqCHTLDYUI5ZFWKYIrt71di1SZ+EJ9s7ndx7dpWGqHOM5Cwynq+jbFuPUk2t
	 /fw63LunE2iEnodsNLMSSbvRdKUmfcWunmPe3TXCo++0W+1nvkH8pPlQAMYwhAwJx9p/G
	 6NG67ZocXweMeul4ZxRbUN1Zj7G1skIG7S73jBeO48eA+k4w9A8+A9tY1gp43rMBco4NV
	 YsKVXD8AwokdyR/50Zaw1Jmen0Ec5yq109hvVy1R+mroKisKxrrfTMIGFYNgWOXNRXT5n
	 dXQGAGeMEWQiLnIWorjVuoiaA/dw7e/rigQeKcCff1kBWpCSMUECXCEY8y2f9w/m0rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYV+p8t6;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88E4606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYV+p8t6
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so641051a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394224; x=1796999024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QT21r+qCgiPRh+apcp3S8pifXC8vycFKfl5AZtmQ5R0=;
        b=FYV+p8t6LP0Cp5n3RJ6AEikm429ZOlZD300bBaZJdgHrKuIKmLyOG2pM2L0H2T9lcY
         VdsytGgRwdQ9jd886S+y+lER3+lsIh3vSlQ6fXKA0xrNqTPDm20/sXy8m82+N7SmQfZp
         m67ncfcuVUpwPApeK72iYnlhqMYO+vHIfM+rf74TRgABQVB6vw/ppIQfy4wx6McUrZVz
         rgNVlEo8eDrPEwyMICgwsi1ly/iSO6+1d0qZDmGR84dyxh+bZ98EKa64r7wzwsZh8YZQ
         g+4LjMcBUBEcEdy3iQe+saPGYDxnSO6JQiqCfVRUyz3Golx9+nKxmZ+T4TZuLgJU5uyn
         1omQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394224; x=1796999024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QT21r+qCgiPRh+apcp3S8pifXC8vycFKfl5AZtmQ5R0=;
        b=W7DNNnfKv4pthotcMt6GVnRL/otiiyQAB3bO+hflo8KRKJHeN0eTkOsjQkKx2iLI48
         tl8TJ4oZzV664GeBYH6ZZb++Kn6K35FH7ctA+1Mf9pWphobW6S+B6A3dalJvItW0VMtp
         /c1LwEE2GQJzTDmmN108JFn/EH3XNJ60HR0gyM/jmCdfFEAldfToUbFPhN92f8uocX15
         9bHYniIne7Fd75TqKbP08vqmVAGHip4iA1VwAF5qpZ78DSc09lxkvcGXyIe7UeGsJCBW
         LceMU1jovrbJYJc5fBVZG6c2pD3O6arLu5PLZY1KilXqYsngPA5RI1tjlX4h1zzByLCs
         EFkw==
X-Forwarded-Encrypted: i=1; AL+hErEmsPV0/2hGLk4J6QD+o8qhFLUec8ibmMyodD8IvxtefXllxpk3LCY7qgM4WW/qbbPUFwQ0c5iHBc6prWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsZH31LeSJTSAt+sR86dr+YI5gJn3B9kDgkCFdwJxku+CLJzFP
	qSoPuodFoVQFVk+LtoMS2GY1bsQKj62Kq+5SNLEVXQ9Lxj0bJH15YZwN
X-Gm-Gg: AZFdTZdQEoxheJnUDQVCHBbmvVqoi3fTNUFrEaL2+03tgzcQTouaKvhTLaqBXfohLmg
	G7otgN3Sw5+8Tv4qB/yIiJ1fYSKldS6gEbJXXG0ZcM67U3OXxhyCbvd6PaNFYkSk14S2KUAy+jS
	D8nBzKYcbcAcGcfsaxkbSpfWzAGaLqlGXwz9DGK/FjL25cdAAFoBsYE+DJGZ7CEwRCmnVz2uoX0
	P+cHFHugvWGGIERnLSd5SGosRUoArSihQK2iWYj8hTucFqygGl6deFUyXAkfr0hNWCs1KLleWou
	w/GayAFnZj3xqyZAdo48jLOULwtehBdE2gwQ9pVJvJzZcurlOBLJ00uD/CTkC5IJ41iIwpsWZz0
	E0wlC3ozaaXnXJza/MUmEfpWn4Tazkj+1xI2sQZg6tkhNgq1DEm3R7VMr8wjMf+EP5Gs0JXaxYs
	h6F8zq7Bk36ew1hiPRp/DF5qPyblUysPGoQ1neaBSwPKrSrZw5kUs6guIGxTJ6mOrH9bQxtGT/T
	4/a2Zm4qyprgCoJcTAiec9uFMQS9cIUTJRYcT0K9PQ9+nPFMW7fLOd5BXV6UuZbiUF70Vyv0lbN
	ZEnm3IDGw0H2JQ9JwGJNW17X1/yG4SQ=
X-Received: by 2002:a17:90b:3d45:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b5e0653c21mr1917719a91.15.1796394224071;
        Fri, 04 Dec 2026 06:23:44 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:43 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	ipedrosa@redhat.com,
	aurelien@aurel32.net,
	srini@kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature sensor support
Date: Fri,  4 Dec 2026 22:23:11 +0800
Message-ID: <20261204142313.137015-3-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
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

Add temperature readings for the seven on-die sensors in the K3 SoC
through the thermal and hwmon interfaces.

Serialize channel selection and reads of the shared data register, waiting
for the sample to settle after each selection. Convert the 12-bit sample
to millidegrees Celsius and use polling for temperature updates.

Read voltage reference calibration through NVMEM, using the backup cell
if the primary value is below 8, or 0xd8 if both values are below 8.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 MAINTAINERS                           |   1 +
 drivers/thermal/spacemit/Kconfig      |  11 ++
 drivers/thermal/spacemit/Makefile     |   1 +
 drivers/thermal/spacemit/k3_tsensor.c | 224 ++++++++++++++++++++++++++
 4 files changed, 237 insertions(+)
 create mode 100644 drivers/thermal/spacemit/k3_tsensor.c

diff --git a/MAINTAINERS b/MAINTAINERS
index b852a90873a0..d21b0bd475b0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26535,6 +26535,7 @@ SPACEMIT K3 THERMAL DRIVER
 M:	Jiayu Du <duge1256@gmail.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
+F:	drivers/thermal/spacemit/k3_tsensor.c
 
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
diff --git a/drivers/thermal/spacemit/Kconfig b/drivers/thermal/spacemit/Kconfig
index de7b5ece5af2..00b19029916c 100644
--- a/drivers/thermal/spacemit/Kconfig
+++ b/drivers/thermal/spacemit/Kconfig
@@ -16,4 +16,15 @@ config SPACEMIT_K1_TSENSOR
 	  Say Y here if you want to enable thermal monitoring on SpacemiT K1.
 	  If compiled as a module, it will be called k1_tsensor.
 
+config SPACEMIT_K3_TSENSOR
+	tristate "SpacemiT K3 thermal sensor driver"
+	depends on THERMAL_OF && NVMEM
+	help
+	  Support the multiplexed on-die temperature sensors on SpacemiT K3.
+	  This driver reads calibration data through NVMEM and provides
+	  temperature readings using polling thermal zones. Hardware threshold
+	  interrupts are not supported.
+
+	  If compiled as a module, it will be called k3_tsensor.
+
 endmenu
diff --git a/drivers/thermal/spacemit/Makefile b/drivers/thermal/spacemit/Makefile
index 82b30741e4ec..8ea3b3a6a96a 100644
--- a/drivers/thermal/spacemit/Makefile
+++ b/drivers/thermal/spacemit/Makefile
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 obj-$(CONFIG_SPACEMIT_K1_TSENSOR)	+= k1_tsensor.o
+obj-$(CONFIG_SPACEMIT_K3_TSENSOR)	+= k3_tsensor.o
diff --git a/drivers/thermal/spacemit/k3_tsensor.c b/drivers/thermal/spacemit/k3_tsensor.c
new file mode 100644
index 000000000000..59bfb07a10a4
--- /dev/null
+++ b/drivers/thermal/spacemit/k3_tsensor.c
@@ -0,0 +1,224 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Thermal sensor driver for SpacemiT K3 SoC
+ *
+ * Copyright (C) 2026 Jiayu Du <duge1256@gmail.com>
+ */
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/nvmem-consumer.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+#include <linux/slab.h>
+#include <linux/thermal.h>
+
+#include "../thermal_hwmon.h"
+
+#define K3_TSENSOR_CFG_REG		0x00
+#define K3_TSENSOR_CFG_ENABLE		BIT(0)
+#define K3_TSENSOR_CFG_DIV		GENMASK(3, 2)
+#define K3_TSENSOR_CFG_DIV_4		0
+#define K3_TSENSOR_CFG_VREF		GENMASK(14, 7)
+
+#define K3_TSENSOR_SELECT_REG		0x04
+#define K3_TSENSOR_INT_EN_REG		0x08
+#define K3_TSENSOR_INT_CLR_REG		0x10
+#define K3_TSENSOR_INT_MASK_ALL		GENMASK(31, 0)
+
+#define K3_TSENSOR_DATA_REG		0x18
+#define K3_TSENSOR_DATA_MASK		GENMASK(11, 0)
+
+#define MAX_SENSOR_NUMBER		8
+#define K3_TSENSOR_UNUSED_CHANNEL	1
+#define K3_TSENSOR_SETTLE_MIN_US	1000
+#define K3_TSENSOR_SETTLE_MAX_US	2000
+#define TEMPERATURE_OFFSET_C		274
+#define TEMP_RAW_PER_C			8
+#define CALIB_VREF_MIN			8
+#define CALIB_VREF_DEFAULT		0xd8
+
+struct k3_tsensor_channel {
+	struct k3_tsensor *ts;
+	int id;
+};
+
+struct k3_tsensor {
+	void __iomem *base;
+	/* Protects channel selection and sample reads. */
+	struct mutex lock;
+	struct k3_tsensor_channel ch[MAX_SENSOR_NUMBER];
+};
+
+static int k3_tsensor_read_calibration(struct device *dev, u8 *trim)
+{
+	u32 val;
+	int ret;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, "soc_rtemp_trim", &val);
+	if (ret)
+		return ret;
+
+	if (val < CALIB_VREF_MIN) {
+		ret = nvmem_cell_read_variable_le_u32(dev, "soc_rtemp_trim1", &val);
+		if (ret)
+			return ret;
+	}
+
+	if (val < CALIB_VREF_MIN) {
+		val = CALIB_VREF_DEFAULT;
+		dev_warn(dev, "Using default temperature calibration\n");
+	}
+
+	*trim = val;
+
+	return 0;
+}
+
+static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
+{
+	u32 val;
+
+	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
+	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
+
+	val = readl(ts->base + K3_TSENSOR_CFG_REG);
+	val &= ~(K3_TSENSOR_CFG_ENABLE | K3_TSENSOR_CFG_DIV | K3_TSENSOR_CFG_VREF);
+	val |= FIELD_PREP(K3_TSENSOR_CFG_DIV, K3_TSENSOR_CFG_DIV_4) |
+	       FIELD_PREP(K3_TSENSOR_CFG_VREF, trim);
+	writel(val, ts->base + K3_TSENSOR_CFG_REG);
+
+	val |= K3_TSENSOR_CFG_ENABLE;
+	writel(val, ts->base + K3_TSENSOR_CFG_REG);
+}
+
+static int k3_tsensor_get_temp(struct thermal_zone_device *tz, int *temp)
+{
+	struct k3_tsensor_channel *ch = thermal_zone_device_priv(tz);
+	struct k3_tsensor *ts = ch->ts;
+	u32 val;
+
+	mutex_lock(&ts->lock);
+	writel(ch->id, ts->base + K3_TSENSOR_SELECT_REG);
+	usleep_range(K3_TSENSOR_SETTLE_MIN_US, K3_TSENSOR_SETTLE_MAX_US);
+	val = readl(ts->base + K3_TSENSOR_DATA_REG);
+	mutex_unlock(&ts->lock);
+
+	*temp = FIELD_GET(K3_TSENSOR_DATA_MASK, val);
+	*temp *= 1000;
+	*temp /= TEMP_RAW_PER_C;
+	*temp -= TEMPERATURE_OFFSET_C * 1000;
+
+	return 0;
+}
+
+static const struct thermal_zone_device_ops k3_tsensor_ops = {
+	.get_temp = k3_tsensor_get_temp,
+};
+
+static void k3_tsensor_shutdown(struct k3_tsensor *ts)
+{
+	u32 val;
+
+	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
+
+	val = readl(ts->base + K3_TSENSOR_CFG_REG);
+	val &= ~K3_TSENSOR_CFG_ENABLE;
+	writel(val, ts->base + K3_TSENSOR_CFG_REG);
+}
+
+static void k3_tsensor_shutdown_action(void *data)
+{
+	k3_tsensor_shutdown(data);
+}
+
+static int k3_tsensor_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct k3_tsensor *ts;
+	struct reset_control *reset;
+	struct thermal_zone_device *tzd;
+	struct clk *clk;
+	u8 trim;
+	int i, ret;
+
+	ts = devm_kzalloc(dev, sizeof(*ts), GFP_KERNEL);
+	if (!ts)
+		return -ENOMEM;
+
+	ts->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(ts->base))
+		return PTR_ERR(ts->base);
+
+	ret = k3_tsensor_read_calibration(dev, &trim);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read calibration\n");
+
+	ret = devm_mutex_init(dev, &ts->lock);
+	if (ret)
+		return ret;
+
+	reset = devm_reset_control_get_exclusive_deasserted(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "Failed to get/deassert reset control\n");
+
+	clk = devm_clk_get_enabled(dev, "core");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get core clock\n");
+
+	clk = devm_clk_get_enabled(dev, "bus");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get bus clock\n");
+
+	k3_tsensor_init(ts, trim);
+
+	/* Unregister polling zones before stopping sampling */
+	ret = devm_add_action_or_reset(dev, k3_tsensor_shutdown_action, ts);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < MAX_SENSOR_NUMBER; ++i) {
+		if (i == K3_TSENSOR_UNUSED_CHANNEL)
+			continue;
+
+		ts->ch[i].id = i;
+		ts->ch[i].ts = ts;
+		tzd = devm_thermal_of_zone_register(dev, i, ts->ch + i, &k3_tsensor_ops);
+		if (IS_ERR(tzd)) {
+			ret = PTR_ERR(tzd);
+			if (ret == -ENODEV)
+				continue;
+
+			return ret;
+		}
+
+		devm_thermal_add_hwmon_sysfs(dev, tzd);
+	}
+
+	return 0;
+}
+
+static const struct of_device_id k3_tsensor_dt_ids[] = {
+	{ .compatible = "spacemit,k3-tsensor" },
+	{ }
+};
+
+MODULE_DEVICE_TABLE(of, k3_tsensor_dt_ids);
+
+static struct platform_driver k3_tsensor_driver = {
+	.driver = {
+		.name		= "k3_tsensor",
+		.of_match_table = k3_tsensor_dt_ids,
+	},
+	.probe	= k3_tsensor_probe,
+};
+module_platform_driver(k3_tsensor_driver);
+
+MODULE_DESCRIPTION("SpacemiT K3 Thermal Sensor Driver");
+MODULE_AUTHOR("Jiayu Du <duge1256@gmail.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0

