Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288752;
	b=W2osYN+tu3N32R+i1bv+yep1rU7YfJRrezKFv8lLK6+ClUxdFN2nKiJMnLsEX8TNtPwJ
	 qT77PJCANG1sJhmgf58msVfvmxygA8bXGL3iH6jFgBm0rklQu643bKGfFFGTKWymwLixJ
	 3sZr7teTjR2V9QbG8iScRzJ/rCJeif6JZdIXLLAbVAOUNPsaK8hK4MW0Z4G+lWVvGlXOo
	 zv5HZ+Ta5sGjV4onjx0A/0Se+YfamVvbp7GCZN4e8IAi7R8P2sFaqGKAc55S0krmx95Sa
	 a9DLt3ZvzosTKEFuB8CWfzOoXooI2ocWamQBFYDuWZe/zWUgYd6BfJyIrp+0RcV4IGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YxWa3VVWDJX32USOOg2C2P9CbRZDMI8kb7rFWcFKbjE=;
	b=C2CHdi8GhbGyQXAqg48DOU1qrsIKjkW93Jldg+XvzzP2J+Pt9p07mLIFZvAkVDF+Hb82
	 +xpecrxwy+NRYGSJI7wlm4FqsyG5pSUAWM7t/5Ev1l9IOD+z+H95qOgCUgcr11VPP69zV
	 k49hy74ef3n2PNaFHk00YKD3ZIAzPj0joj3oaY2QAadSFKEmW1F+2xhGGgxvH2v7RKL9g
	 +U/blNbElgA2btfNwmnEat5CSk7mVFGi2Sy0I7BVs0oMT6WYlesgAU5NSyVa+PRUN2YYf
	 6k8IfHk4VDPJJSaJOrpHZVlor8jJU9jFW4ZrtAWvp/kBERGCdp/46d9Hy78tHJo9tmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYB1+8HI;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D88606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D88606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYB1+8HI
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b6202bd026so1261530c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288751; x=1798893551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YxWa3VVWDJX32USOOg2C2P9CbRZDMI8kb7rFWcFKbjE=;
        b=tYB1+8HILDg9KISRG5hMoTCjBgEYPw1WorxiypA0Wib8ttitxDR+OBZPSka+vIJi4F
         nS/1gzWQgwh+3IuTesHw710bvt8IK8p1Subsbou9qsmqMCXOGM8/91Sd/1il73vDYv8j
         81qn/wIDcCDeBMMSUXW396dzs9YWAjrp9ZcsCHRe/oMnS0vf8cN8sUIaOWrmNGcSuOnf
         8mHHzzr+nsew0M8ESTA/8JnS7+VwDltrJDAzObS1RryfSgztjgz+YPIFgmEoL8BVyeg1
         cpSOvCUYlo+es3Su9tI2hLUcL7b17vt4RUqBNPS0gtlOd86RpG9HRymzchA3xfReCC37
         uK9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288751; x=1798893551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YxWa3VVWDJX32USOOg2C2P9CbRZDMI8kb7rFWcFKbjE=;
        b=bHufk4IAUElHrep5IAmHNt2rDwyEglCVsXilGYi6hriVyQXjqYsEM0wrLOiDMrydSR
         qeZ1oMXpQtswmNNJuTrNh4NNIkDneoM1AW3BkRNEDsWIv0EQna04Iz0Km6TLxwcgISWj
         9+pZhQykZ6nzD2h7wJYx/26nPr06O1PdO1WkdiAVLjgZsPKbnIF1lKyZ5ug0jCfIuL17
         4pPNH0wJVIJLn7UFADHjxyh07NaE8YcYkBvOUmMGD0+lXDHwojqoXfuLbPgniaXFy+i7
         HIQ5Zbcn338i1+uTyx1UshBX2bpUH9l8sqZz5TuM1rS/0SsRvPV97DOTn0qY9fgyNr9H
         kJBw==
X-Forwarded-Encrypted: i=1; AL+hErEJyMn5FSo7G6BI/XC8fKpVz6v5k6D527rIgUSVq3Bmwjnxo+aaOEJLqtCRWYA99kKa4/7vbv9sNGc8VWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyBGrF4LsbRMOurHNtA8guX5FuWDrVPqjTWzLpKTwX799LFwiO
	Rap2muoEc0lALsdz1JRoaNTB6DhHFA34TR+3Qgrpy/0IJ/q9rKEGlQLm
X-Gm-Gg: AZFdTZdKNk6wm0vacXimwtX80r/Ijoq9SjeMShEqzitTjQXhIo3ukCa39l/4UvLqpG5
	n3qu4ZqhkHid2cPhKK9tQs5tHTOh5QLoBpvMRH4alNHcJ581SnxrSdpF5hD7tZ7HcR+WcKVROdp
	fShtjBma9vmnVQ1EwQGKg7PIM3vzfd142ZCchotFV3HSzZNGvp5eVpJKdFPW4j2vN+XwzUuFzew
	8NwPsFSA7rsQoRP8MEfyi6MG8siPV+vzUHPn0i+ahicPcJCows63h3I3Z7P59W6zPVymHZ8iScq
	K907E9JtKML7YY45JPVh3X9L7Cnavr+X32MMxNZ2N7jH6ix0tIgT4TLew9suOIIjXRjfXxNJM2Z
	0DZq9pOqQzepY3P4/gsx6cEJzpy3Q5OrFjSlpZZhOIsHnhueO9PoClfDSL/9Tb5jnu94DST5PKz
	KkWJOpQ7RPy9qRijJlj2GrwI/1QsAg9xGwaUjVG84P5h8IBRv8VfYx03usBV5Pk9zBzCRtGJkLB
	rlXZXXeZLmb1+sYF2aXch+sgN5m+RV6ctFF75cdyFvB91FuxbREFDv1/DOKk05+FO5QjzftoqLi
	UrUpU2/b5sDHRXHZ1NAhfsOhLT+v3WNN6G6nWj+CLzvLEbCRnCyPSHPmaJgaNacnutuziZAx6SJ
	1Vn/RtsH1LVA+OGqpuDdAgjNnSvWIHMUKhKXITxBxk2h1lRwcSmvJ5pXHovh5tZAUiYIhfU2LVe
	cFz7lqixTFn7JNS/Z12yh5A8s=
X-Received: by 2002:a05:701a:6999:20b0:159:f192:5290 with SMTP id a92af1059eb24-1c8b752562dmr15099927c88.13.1798288750946;
        Sat, 26 Dec 2026 04:39:10 -0800 (PST)
Received: from localhost.localdomain ([118.69.116.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm76772181c88.11.2026.12.26.04.39.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 04:39:10 -0800 (PST)
From: Adrian Nguyen <thenguyen1024@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Casey Connolly <casey.connolly@linaro.org>,
	Adrian Nguyen <thenguyen1024@gmail.com>
Subject: [PATCH v4 2/2] power: supply: Add Qualcomm SMB1351 charger driver
Date: Sat, 26 Dec 2026 19:38:26 +0700
Message-ID: <20261226123826.63923-3-thenguyen1024@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226123826.63923-1-thenguyen1024@gmail.com>
References: <20261226123826.63923-1-thenguyen1024@gmail.com>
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

The Qualcomm SMB1351 is a battery charger that some phones use in
parallel with the charger in their PMIC.

On the Vsmart Active 1 (SDM660, PM660) it has power only while VBUS is
present, and it restarts from its OTP defaults each time VBUS returns.
Those defaults enable charging, with a 4.5 V float voltage on a 4.4 V
battery. So when qcom_smbx suspends the PM660 USB input to stop
charging, the SMB1351 keeps charging the battery on its own.

Add a driver that keeps the chip from charging. Each time the PMIC
charger reports a change, it moves the charge enable control to I2C with
charging disabled and sets the float voltage from the monitored battery.
The chip can also reset without such a change, so reading the status or
the charge type checks the enable control and configures the chip again
if needed. If the chip does not answer for about two seconds, it is
reported as offline.

Parallel charging needs the PMIC charger to split the current, so it is
left for later.

smb347-charger does not fit: the command and status registers differ,
and it configures charging only once, in probe, which fails while the
chip has no VBUS.

The chip on this board identifies as an SMB1350 (version 0xb2), which
shares the registers used here. The register definitions come from the
downstream driver:
https://github.com/LineageOS/android_kernel_xiaomi_sdm660/blob/49688d8750f2fca28271f936cfcfec5d97c0d7a4/drivers/power/supply/qcom/smb1351-charger.c

The cause was found with an LLM coding assistant, which compared the
chip's registers with the stock devicetree and the downstream driver.

Signed-off-by: Adrian Nguyen <thenguyen1024@gmail.com>
---

Notes:
    Changes in v4:
    - Fix races between status reads, the retry work and probe (Sashiko).
    - Read the battery info in a power_supply_desc.init callback and keep
      the work enabled during probe (Sebastian).
    - Use guard(), scoped_guard() and devm_kzalloc_obj() (Sebastian, Markus).
    - Include <linux/mod_devicetable.h>.

    Changes in v3:
    - Set the retry deadline and queue the work under a spinlock (Sashiko).
    - Drop the Assisted-by tag.

 drivers/power/supply/Kconfig        |  14 +
 drivers/power/supply/Makefile       |   1 +
 drivers/power/supply/qcom_smb1351.c | 476 ++++++++++++++++++++++++++++
 3 files changed, 491 insertions(+)
 create mode 100644 drivers/power/supply/qcom_smb1351.c

diff --git a/drivers/power/supply/Kconfig b/drivers/power/supply/Kconfig
index 4e2e862f8a49..bc4614fa69ec 100644
--- a/drivers/power/supply/Kconfig
+++ b/drivers/power/supply/Kconfig
@@ -1237,6 +1237,20 @@ config CHARGER_QCOM_SMB2
 	  adds support for the SMB2 switch mode battery charger found
 	  in PMI8998 and related PMICs.
 
+config CHARGER_QCOM_SMB1351
+	tristate "Qualcomm SMB1351 parallel charger driver"
+	depends on I2C
+	select REGMAP_I2C
+	help
+	  Say Y here to enable the driver for the Qualcomm SMB1351 charger
+	  and the register-compatible SMB1350, which some phones use in
+	  parallel with the charger in their PMIC. The driver keeps the
+	  charger from charging the battery on its own and reports whether
+	  it has input power.
+
+	  This driver can also be built as a module. If so, the module will
+	  be called qcom_smb1351.
+
 config FUEL_GAUGE_MM8013
 	tristate "Mitsumi MM8013 fuel gauge driver"
 	depends on I2C
diff --git a/drivers/power/supply/Makefile b/drivers/power/supply/Makefile
index a28b3ffe5b4c..6b9f5ec4877c 100644
--- a/drivers/power/supply/Makefile
+++ b/drivers/power/supply/Makefile
@@ -138,6 +138,7 @@ obj-$(CONFIG_CHARGER_SURFACE)	+= surface_charger.o
 obj-$(CONFIG_BATTERY_CHARGER_SURFACE_RT) += surface-rt-ec.o
 obj-$(CONFIG_BATTERY_UG3105)	+= ug3105_battery.o
 obj-$(CONFIG_CHARGER_QCOM_SMB2)	+= qcom_smbx.o
+obj-$(CONFIG_CHARGER_QCOM_SMB1351)	+= qcom_smb1351.o
 obj-$(CONFIG_FUEL_GAUGE_MM8013)	+= mm8013.o
 obj-$(CONFIG_MACSMC_POWER)	+= macsmc-power.o
 obj-$(CONFIG_CHARGER_MAX77759)	+= max77759_charger.o
diff --git a/drivers/power/supply/qcom_smb1351.c b/drivers/power/supply/qcom_smb1351.c
new file mode 100644
index 000000000000..abd4ea56917e
--- /dev/null
+++ b/drivers/power/supply/qcom_smb1351.c
@@ -0,0 +1,476 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Qualcomm SMB1351 charger driver
+ *
+ * The SMB1351 is a switch-mode battery charger that some phones use in
+ * parallel with the charger in their PMIC. On some of them, such as the
+ * Vsmart Active 1, it is powered from VBUS only: without VBUS it does not
+ * answer on I2C, and when VBUS returns it starts over from its OTP
+ * configuration. This driver supports only that wiring and treats a chip
+ * that answers as having VBUS. It keeps charging disabled, and reapplies
+ * its configuration whenever the PMIC charger reports a change or a status
+ * read finds the chip reset. Parallel charging, interrupts and OTG are not
+ * supported yet.
+ *
+ * Copyright (c) 2016-2020, The Linux Foundation. All rights reserved.
+ * Copyright (c) 2026 Adrian Nguyen <thenguyen1024@gmail.com>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/i2c.h>
+#include <linux/jiffies.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/power_supply.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <linux/spinlock.h>
+#include <linux/workqueue.h>
+
+#define SMB1351_VFLOAT_REG		0x03
+#define SMB1351_VFLOAT_MASK		GENMASK(5, 0)
+
+#define SMB1351_CHG_PIN_EN_CTRL_REG	0x06
+#define SMB1351_EN_PIN_CTRL_MASK	GENMASK(6, 5)
+#define SMB1351_EN_BY_I2C_0_DISABLE	0x00
+
+#define SMB1351_VERSION_REG		0x2e
+#define SMB1351_VERSION_SMB1350		BIT(1)
+
+#define SMB1351_CMD_I2C_REG		0x30
+#define SMB1351_CMD_BQ_CFG_ACCESS	BIT(6)
+
+#define SMB1351_CMD_CHG_REG		0x32
+#define SMB1351_CMD_CHG_EN		BIT(1)
+
+#define SMB1351_STATUS_4_REG		0x3a
+#define SMB1351_STATUS_HOLD_OFF		BIT(3)
+#define SMB1351_STATUS_CHG_MASK		GENMASK(2, 1)
+#define SMB1351_STATUS_CHG_NONE		0
+#define SMB1351_STATUS_CHG_PRE		1
+#define SMB1351_STATUS_CHG_FAST		2
+#define SMB1351_STATUS_CHG_TAPER	3
+
+#define SMB1351_CHG_REVISION_REG	0x3f
+
+#define SMB1351_VFLOAT_MIN_UV		3500000
+#define SMB1351_VFLOAT_MAX_UV		4500000
+#define SMB1351_VFLOAT_STEP_UV		20000
+
+/* Let VBUS settle after the PMIC charger reports a change */
+#define SMB1351_SETTLE_MS		300
+/* Right after VBUS appears the chip may not answer yet */
+#define SMB1351_RETRY_MS		200
+#define SMB1351_RETRY_TIMEOUT_MS	2000
+
+struct smb1351 {
+	struct device *dev;
+	struct regmap *regmap;
+	struct power_supply *psy;
+	struct delayed_work work;
+	spinlock_t lock;		/* protects busy, recheck, retry_until */
+	bool busy;			/* work queued or running */
+	bool recheck;			/* a status read failed while busy */
+	unsigned long retry_until;	/* jiffies, when to stop retrying */
+	unsigned int vfloat_code;	/* set before the work can run */
+	bool online;			/* written by the work, under lock */
+	bool identified;		/* only used by the work */
+};
+
+static const enum power_supply_property smb1351_properties[] = {
+	POWER_SUPPLY_PROP_STATUS,
+	POWER_SUPPLY_PROP_CHARGE_TYPE,
+	POWER_SUPPLY_PROP_ONLINE,
+	POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE,
+};
+
+static int smb1351_status(unsigned int stat)
+{
+	if (stat & SMB1351_STATUS_HOLD_OFF)
+		return POWER_SUPPLY_STATUS_NOT_CHARGING;
+
+	if (FIELD_GET(SMB1351_STATUS_CHG_MASK, stat) != SMB1351_STATUS_CHG_NONE)
+		return POWER_SUPPLY_STATUS_CHARGING;
+
+	return POWER_SUPPLY_STATUS_NOT_CHARGING;
+}
+
+static int smb1351_charge_type(unsigned int stat)
+{
+	switch (FIELD_GET(SMB1351_STATUS_CHG_MASK, stat)) {
+	case SMB1351_STATUS_CHG_PRE:
+		return POWER_SUPPLY_CHARGE_TYPE_TRICKLE;
+	case SMB1351_STATUS_CHG_FAST:
+	case SMB1351_STATUS_CHG_TAPER:	/* constant voltage phase */
+		return POWER_SUPPLY_CHARGE_TYPE_FAST;
+	default:
+		return POWER_SUPPLY_CHARGE_TYPE_NONE;
+	}
+}
+
+/*
+ * Read the charger status, provided the chip is still configured. The driver
+ * only ever selects the I2C enable control, so any other setting means that
+ * the chip has been reset and is no longer kept from charging.
+ */
+static int smb1351_read_status(struct smb1351 *chip, unsigned int *stat)
+{
+	unsigned int en;
+	int ret;
+
+	ret = regmap_read(chip->regmap, SMB1351_CHG_PIN_EN_CTRL_REG, &en);
+	if (ret)
+		return ret;
+
+	if ((en & SMB1351_EN_PIN_CTRL_MASK) != SMB1351_EN_BY_I2C_0_DISABLE)
+		return -EIO;
+
+	return regmap_read(chip->regmap, SMB1351_STATUS_4_REG, stat);
+}
+
+static int smb1351_get_property(struct power_supply *psy,
+				enum power_supply_property psp,
+				union power_supply_propval *val)
+{
+	struct smb1351 *chip = power_supply_get_drvdata(psy);
+	bool online = READ_ONCE(chip->online);
+	unsigned int stat, vfloat;
+	int ret;
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_ONLINE:
+		val->intval = online;
+		return 0;
+	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE:
+		/* -ENODATA leaves the property out of a uevent */
+		if (!online)
+			return -ENODATA;
+		ret = regmap_read(chip->regmap, SMB1351_VFLOAT_REG, &vfloat);
+		if (ret)
+			return -ENODATA;
+		val->intval = SMB1351_VFLOAT_MIN_UV +
+			      FIELD_GET(SMB1351_VFLOAT_MASK, vfloat) *
+			      SMB1351_VFLOAT_STEP_UV;
+		return 0;
+	case POWER_SUPPLY_PROP_STATUS:
+		if (!online) {
+			val->intval = POWER_SUPPLY_STATUS_DISCHARGING;
+			return 0;
+		}
+		break;
+	case POWER_SUPPLY_PROP_CHARGE_TYPE:
+		if (!online) {
+			val->intval = POWER_SUPPLY_CHARGE_TYPE_NONE;
+			return 0;
+		}
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	/*
+	 * The chip can lose VBUS, and with it its configuration, without the
+	 * PMIC charger reporting a change. If it has been reset or does not
+	 * answer, run the work again, or have the queued or running work check
+	 * the chip once more before it stops, unless it has found the chip gone
+	 * in the meantime. Report "Unknown" rather than an error, which would
+	 * drop the whole uevent.
+	 */
+	ret = smb1351_read_status(chip, &stat);
+	if (ret) {
+		guard(spinlock)(&chip->lock);
+
+		if (chip->online && chip->busy) {
+			chip->recheck = true;
+		} else if (chip->online) {
+			chip->busy = true;
+			chip->retry_until = jiffies +
+				msecs_to_jiffies(SMB1351_RETRY_TIMEOUT_MS);
+			queue_delayed_work(system_freezable_wq, &chip->work, 0);
+		}
+	}
+
+	if (psp == POWER_SUPPLY_PROP_STATUS)
+		val->intval = ret ? POWER_SUPPLY_STATUS_UNKNOWN :
+				    smb1351_status(stat);
+	else
+		val->intval = ret ? POWER_SUPPLY_CHARGE_TYPE_UNKNOWN :
+				    smb1351_charge_type(stat);
+
+	return 0;
+}
+
+static int smb1351_configure(struct smb1351 *chip)
+{
+	struct regmap *map = chip->regmap;
+	unsigned int cmd, en, vfloat;
+	int ret;
+
+	/* The configuration registers can only be written with this bit set */
+	ret = regmap_set_bits(map, SMB1351_CMD_I2C_REG,
+			      SMB1351_CMD_BQ_CFG_ACCESS);
+	if (ret)
+		return ret;
+
+	/* Clear the command first, so that I2C control starts out disabled */
+	ret = regmap_clear_bits(map, SMB1351_CMD_CHG_REG, SMB1351_CMD_CHG_EN);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(map, SMB1351_CHG_PIN_EN_CTRL_REG,
+				 SMB1351_EN_PIN_CTRL_MASK,
+				 SMB1351_EN_BY_I2C_0_DISABLE);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(map, SMB1351_VFLOAT_REG, SMB1351_VFLOAT_MASK,
+				 FIELD_PREP(SMB1351_VFLOAT_MASK,
+					    chip->vfloat_code));
+	if (ret)
+		return ret;
+
+	ret = regmap_read(map, SMB1351_CMD_CHG_REG, &cmd);
+	if (ret)
+		return ret;
+	ret = regmap_read(map, SMB1351_CHG_PIN_EN_CTRL_REG, &en);
+	if (ret)
+		return ret;
+	ret = regmap_read(map, SMB1351_VFLOAT_REG, &vfloat);
+	if (ret)
+		return ret;
+
+	if ((cmd & SMB1351_CMD_CHG_EN) ||
+	    (en & SMB1351_EN_PIN_CTRL_MASK) != SMB1351_EN_BY_I2C_0_DISABLE ||
+	    FIELD_GET(SMB1351_VFLOAT_MASK, vfloat) != chip->vfloat_code)
+		return -EIO;
+
+	return 0;
+}
+
+static void smb1351_work(struct work_struct *work)
+{
+	struct smb1351 *chip = container_of(to_delayed_work(work),
+					    struct smb1351, work);
+	unsigned int version;
+	bool online, changed;
+	int ret;
+
+	/* This run answers the status reads that failed before it */
+	scoped_guard(spinlock, &chip->lock)
+		chip->recheck = false;
+
+	/* The chip only answers while it has VBUS */
+	ret = regmap_read(chip->regmap, SMB1351_VERSION_REG, &version);
+	online = !ret;
+
+	if (online && !chip->identified) {
+		bool smb1350 = version & SMB1351_VERSION_SMB1350;
+
+		dev_info(chip->dev, "found %s (version %#04x)\n",
+			 smb1350 ? "SMB1350" : "SMB1351", version);
+		chip->identified = true;
+	}
+
+	if (online)
+		ret = smb1351_configure(chip);
+
+	scoped_guard(spinlock, &chip->lock) {
+		if (ret && time_before(jiffies, chip->retry_until)) {
+			queue_delayed_work(system_freezable_wq, &chip->work,
+					   msecs_to_jiffies(SMB1351_RETRY_MS));
+			return;
+		}
+
+		changed = online != chip->online;
+		WRITE_ONCE(chip->online, online);
+
+		if (online && chip->recheck &&
+		    !delayed_work_pending(&chip->work)) {
+			/* A status read failed in the meantime, check again */
+			chip->retry_until = jiffies +
+				msecs_to_jiffies(SMB1351_RETRY_TIMEOUT_MS);
+			queue_delayed_work(system_freezable_wq, &chip->work,
+					   msecs_to_jiffies(SMB1351_RETRY_MS));
+		} else {
+			/* Stay busy if the work was queued again while it ran */
+			chip->busy = delayed_work_pending(&chip->work);
+		}
+	}
+
+	if (!online) {
+		/* Without VBUS the chip does not acknowledge its address */
+		if (ret != -ENXIO)
+			dev_warn_ratelimited(chip->dev,
+					     "failed to read version: %pe\n",
+					     ERR_PTR(ret));
+	} else if (ret) {
+		dev_err_ratelimited(chip->dev,
+				    "failed to disable charging: %pe\n",
+				    ERR_PTR(ret));
+	}
+
+	if (changed) {
+		dev_dbg(chip->dev, "VBUS %s\n", online ? "present" : "absent");
+		power_supply_changed(chip->psy);
+	}
+}
+
+static void smb1351_external_power_changed(struct power_supply *psy)
+{
+	struct smb1351 *chip = power_supply_get_drvdata(psy);
+
+	guard(spinlock)(&chip->lock);
+
+	chip->busy = true;
+	chip->retry_until = jiffies + msecs_to_jiffies(SMB1351_SETTLE_MS +
+						       SMB1351_RETRY_TIMEOUT_MS);
+	mod_delayed_work(system_freezable_wq, &chip->work,
+			 msecs_to_jiffies(SMB1351_SETTLE_MS));
+}
+
+/* Runs during registration, before the device is added */
+static int smb1351_psy_init(struct power_supply *psy)
+{
+	struct smb1351 *chip = power_supply_get_drvdata(psy);
+	struct power_supply_battery_info *info;
+	int vfloat_uv;
+	int ret;
+
+	ret = power_supply_get_battery_info(psy, &info);
+	if (ret)
+		return dev_err_probe(chip->dev, ret,
+				     "failed to get battery info\n");
+
+	if (power_supply_battery_info_has_prop(info,
+					       POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX))
+		vfloat_uv = info->constant_charge_voltage_max_uv;
+	else if (power_supply_battery_info_has_prop(info,
+						    POWER_SUPPLY_PROP_VOLTAGE_MAX_DESIGN))
+		vfloat_uv = info->voltage_max_design_uv;
+	else
+		vfloat_uv = 0;
+
+	power_supply_put_battery_info(psy, info);
+
+	if (!vfloat_uv)
+		return dev_err_probe(chip->dev, -EINVAL,
+				     "battery has no maximum voltage\n");
+
+	if (vfloat_uv < SMB1351_VFLOAT_MIN_UV ||
+	    vfloat_uv > SMB1351_VFLOAT_MAX_UV)
+		return dev_err_probe(chip->dev, -EINVAL,
+				     "unsupported float voltage %d uV\n",
+				     vfloat_uv);
+
+	chip->vfloat_code = (vfloat_uv - SMB1351_VFLOAT_MIN_UV) /
+			    SMB1351_VFLOAT_STEP_UV;
+
+	/*
+	 * The work uses chip->psy, and external_power_changed() can queue it
+	 * as soon as the power supply is registered, before
+	 * devm_power_supply_register() returns.
+	 */
+	chip->psy = psy;
+
+	return 0;
+}
+
+static const struct power_supply_desc smb1351_psy_desc = {
+	.name = "smb1351-charger",
+	.type = POWER_SUPPLY_TYPE_USB,
+	.properties = smb1351_properties,
+	.num_properties = ARRAY_SIZE(smb1351_properties),
+	.get_property = smb1351_get_property,
+	.external_power_changed = smb1351_external_power_changed,
+	.init = smb1351_psy_init,
+};
+
+static const struct regmap_config smb1351_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	/* 0x40-0x47 are interrupt status registers that clear on read */
+	.max_register = SMB1351_CHG_REVISION_REG,
+	/* The chip forgets its configuration whenever it loses VBUS */
+	.cache_type = REGCACHE_NONE,
+};
+
+static void smb1351_disable_work(void *data)
+{
+	struct smb1351 *chip = data;
+
+	disable_delayed_work_sync(&chip->work);
+}
+
+static int smb1351_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct power_supply_config psy_cfg = {};
+	struct power_supply *psy;
+	struct smb1351 *chip;
+	int ret;
+
+	chip = devm_kzalloc_obj(dev, *chip);
+	if (!chip)
+		return -ENOMEM;
+
+	chip->dev = dev;
+	spin_lock_init(&chip->lock);
+	INIT_DELAYED_WORK(&chip->work, smb1351_work);
+
+	chip->regmap = devm_regmap_init_i2c(client, &smb1351_regmap_config);
+	if (IS_ERR(chip->regmap))
+		return dev_err_probe(dev, PTR_ERR(chip->regmap),
+				     "failed to initialize regmap\n");
+
+	psy_cfg.drv_data = chip;
+	psy_cfg.fwnode = dev_fwnode(dev);
+
+	psy = devm_power_supply_register(dev, &smb1351_psy_desc, &psy_cfg);
+	if (IS_ERR(psy))
+		return dev_err_probe(dev, PTR_ERR(psy),
+				     "failed to register power supply\n");
+
+	/*
+	 * Added after the power supply, so this runs before the power supply
+	 * is unregistered. Unlike devm_delayed_work_autocancel(), disabling
+	 * the work also turns later requeues into no-ops.
+	 */
+	ret = devm_add_action_or_reset(dev, smb1351_disable_work, chip);
+	if (ret)
+		return ret;
+
+	/* Leave the chip to the work, it does not answer without VBUS */
+	smb1351_external_power_changed(psy);
+
+	return 0;
+}
+
+static const struct of_device_id smb1351_of_match[] = {
+	{ .compatible = "qcom,smb1351" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, smb1351_of_match);
+
+static const struct i2c_device_id smb1351_i2c_id[] = {
+	{ .name = "smb1351" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, smb1351_i2c_id);
+
+static struct i2c_driver smb1351_driver = {
+	.driver = {
+		.name = "qcom-smb1351",
+		.of_match_table = smb1351_of_match,
+	},
+	.probe = smb1351_probe,
+	.id_table = smb1351_i2c_id,
+};
+module_i2c_driver(smb1351_driver);
+
+MODULE_AUTHOR("Adrian Nguyen <thenguyen1024@gmail.com>");
+MODULE_DESCRIPTION("Qualcomm SMB1351 charger driver");
+MODULE_LICENSE("GPL");
-- 
2.43.0

