Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598166;
	b=CVTEYqyj9q50ye+Ckx83jt4Ynnesng84PRaGA2DsjSSuGqQ0UEQATllKe1biZ3C6NaK6
	 WDm9zxGZrfFXZk7eDOTr5GjXRUxox9iNYEvndMWn5kCz8ZUGbxHRUUPPKuyprAMOTcyTb
	 n9dLYevP2o2P5yHoW3sUmHTwE35NPx+KExPOicIUdnMiVraJAcUrQuLGdFgJtTpjUFbjO
	 sBc8uaCxspUj2yHmU7kE1v2IvJOyPNqLDLdaEkKVfWayYcxZwhNArljEpVf2hXp/ZzqaK
	 KLpv9Ngfn719Am/OP0auVyG+s3cbIUUVcNpxVlTV4GoBHfDcaCAZ091YQVp2vmgLarg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LX1P1hekGr4iddLEDJujiMZcW3qexD6p49A3e6u6obI=;
	b=T3awOmYjLdRF36asWwCWbPEOQ1EfBP+XRJMs25mgSXxgJPs5WMtyHVyEOE3mGXwJCcJ/
	 oJOVFj9Rz1/g93Yo91RWrkr1Oz5sRsoPwRBNSz+Y3y68OZNzdU3Dcrc+jBPh8sFb9NCwv
	 kAesAQCycBlzVtAyO8xqRnR0VX24/8AZWQw12wpEmZF/TcvticoE++XFqoBguxwK5pKq1
	 VFIbbVz0nibVNranTkltceqUvVnpo17mH6UgJcJ3fNFBxD2qgzp3gIp+E/GRg/gT7lJ2p
	 EM6eFEn2BTmJadP9Ihsius2DUqe5Z+k2ITHP1ltaM/CxZZR9lM4UUgaAkPiw17B2r9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kneSQemD;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23467606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23467606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kneSQemD
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4b467581b98so22041035e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796598163; x=1797202963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LX1P1hekGr4iddLEDJujiMZcW3qexD6p49A3e6u6obI=;
        b=kneSQemDnQPCgecoug9IR1wNWr8Dvi9ELPEjS3F1hdyLlaYDqppGEcctGaTIBMAfu/
         7KQqGzah7HvpsWzSH8iY45JZGwvlx+Ini7aAeROecy3IU947tQKGb25LraE+cS2y91xO
         7Bc0ID5bUSHaB8iO6/JuVqPrnQYGySuT/yCL7aHtCE4p8Wjznm4UUt+RzgIvn5KIqL2C
         tswODzufiS0uMEtUBYlTHZPwRcyq80lqTTtn45TNrWUeResLEvi5tVJpJziMQncvTZwV
         uE829SWuepwj+ev7kafzcwRZ2aL4Ynya/iuOYSJ7a3Et36AjPOu3uSwfAMv7bKSdrXJL
         WK4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598163; x=1797202963;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LX1P1hekGr4iddLEDJujiMZcW3qexD6p49A3e6u6obI=;
        b=hshUVhYnO5IdyG0o7jmxQ/vRUdwQhSevfFR1cwN7Bb1fMyeO8bAyBCM29LVxhCQCaI
         RktUk0IjdoWtLH2jj+bOEkjpixvCf+mGQUCxzEVjBfhLZrf5kJmTQWrkLrpma9JghvPD
         QCvmUXbXOdqAhKjB+01YLGw2k0KDg72BE7qtRPuzZTjc03uA0ODl2SV73V4i+oYnMzxy
         ZXVwLivVL3qH2tW5uru9GZlKW/UloOpDT8Q8axFjRyZ0nMZtXke3JGk/72KHsZOjDB4i
         nmA87kOG+8aO7UYX4Mglju/iVRJEEOiJljf+5ab+l4YDcQJXXKUSxzRYYaIxh0ny4BX4
         oUjw==
X-Forwarded-Encrypted: i=1; AL+hErFxeudf6cwJjIDwzysKzkS7K1rl2EPtkAkBXw+3uaVtX/Q81iU08jUiu6iYnF1+p8jkH/fYjFMnCrroudU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vfqDWDs1SQre/VfliHhHR3XkqVmR26RCnMJLF8+iQpX9Hfz77
	xRg9ydYLELlHF2yRSk+2fnylZloco8LghJI4eLs7X7XDbIMdxZpN8g5q
X-Gm-Gg: AZFdTZeAcs/5S4mqekxPhbfDF5MStXHjkWEMC88+XnEbU6FFVwGGLVsevbUg47SlP/s
	V9WhzkoU2e+m1pLKlpsf5Hk7YGfr2F4HLuYtEb9MsHUR91ZsBm3IV2rLaWKRVk0J+wcUallcPC6
	HPA0/ZgGgEraMgkUjL5pYA5f9JRc7HImKuGsX6FNiJylU+jVYWg9FAYJkQ0Edw9PxU0G2/jyVr/
	ZrjBEMNQRQzDBFyel7VS+oeCHyLIqTRUIc0xdsDrQhMqBNKED+wZP97XlsBPn/lXCJKvlb+Sp9f
	nEMCK5AAy2DPF/+CsWZ/6Mc6qJPLe6x1NuZacBJqrKjNMA74sCl05BG9fMM2opPYedL2hrdICWG
	ogapmaqee8W99htP7NMNHSfQ/v2hhuAhxmZve7NG1/GaKeHWhzStgJoty5bkphdVMNM35CuGefL
	/o4XIe6HepgbMoF7Q5aKJX5vzYT/XLmXw7KMavcAAcVqgmYqRPfWZt5zYB1m0rowwVKf/8EHXIi
	i6FsLX/LZvzkWqUUpBwrmX2DfnAhK+DNCkzaYlUiWuisZD6wWVYCyYUhorCOzIRouB1DE/R+iQP
	Vp7yzDGiOjCIDVqpY4ekmH5fbhkmTxaB4peHfCeReyF4Vp0d+cAfpKU7gyJLZ1L688IXF/h3RFS
	dQLIjC7VwwiVZ+80=
X-Received: by 2002:a05:600c:34c3:b0:4bb:c483:ecac with SMTP id 5b1f17b1804b1-4bbeb6fcf2bmr173579295e9.3.1796598163380;
        Sun, 06 Dec 2026 15:02:43 -0800 (PST)
Received: from nixos-office (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm456770995e9.1.2026.12.06.15.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:02:42 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: lee@kernel.org,
	aaro.koskinen@iki.fi,
	andreas@kemnade.info,
	khilman@baylibre.com,
	rogerq@kernel.org,
	tony@atomide.com,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-omap@vger.kernel.org
Cc: Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] mfd: remove unused tps65911 comparator driver
Date: Sun,  6 Dec 2026 23:02:39 +0000
Message-ID: <20261206230239.3574694-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tps65911-comparator.c has been dead since it was merged in v3.0 with
commit 6851ad3ab346 ("TPS65911: Comparator: Add comparator driver").

In reviews to add the Kconfig and Makefile entries, it was expected that
its config option TPS65911_COMPARATOR would later be selected [1], but
this has never happened.

Let's remove this dead code.

Link: https://lore.kernel.org/all/BANLkTik7kNzrCs9yv2DxTZykWGLw_QDDnw@mail.gmail.com/ [1]
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 drivers/mfd/Kconfig               |   3 -
 drivers/mfd/Makefile              |   1 -
 drivers/mfd/tps65910.c            |   9 --
 drivers/mfd/tps65911-comparator.c | 175 ------------------------------
 include/linux/mfd/tps65910.h      |   2 -
 5 files changed, 190 deletions(-)
 delete mode 100644 drivers/mfd/tps65911-comparator.c

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c155f0..a86095394d81 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1790,9 +1790,6 @@ config MFD_TPS65086
 	  additional drivers must be enabled in order to use the
 	  functionality of the device.
 
-config TPS65911_COMPARATOR
-	tristate
-
 config MFD_TPS65090
 	bool "TI TPS65090 Power Management chips"
 	depends on I2C=y
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index f8101d2a9ce9..b7d51244a835 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -216,7 +216,6 @@ obj-$(CONFIG_MFD_OMAP_USB_HOST)	+= omap-usb-host.o omap-usb-tll.o
 obj-$(CONFIG_MFD_PM8XXX) 	+= qcom-pm8xxx.o ssbi.o
 obj-$(CONFIG_MFD_QCOM_RPM)	+= qcom_rpm.o
 obj-$(CONFIG_MFD_SPMI_PMIC)	+= qcom-spmi-pmic.o
-obj-$(CONFIG_TPS65911_COMPARATOR)	+= tps65911-comparator.o
 obj-$(CONFIG_MFD_TPS65090)	+= tps65090.o
 obj-$(CONFIG_MFD_AAT2870_CORE)	+= aat2870-core.o
 obj-$(CONFIG_MFD_AT91_USART)	+= at91-usart.o
diff --git a/drivers/mfd/tps65910.c b/drivers/mfd/tps65910.c
index 6243b66b1b6f..736aef8e60fc 100644
--- a/drivers/mfd/tps65910.c
+++ b/drivers/mfd/tps65910.c
@@ -377,7 +377,6 @@ static struct tps65910_board *tps65910_parse_dt(struct i2c_client *client,
 	struct device_node *np = client->dev.of_node;
 	struct tps65910_board *board_info;
 	unsigned int prop;
-	int ret;
 
 	*chip_id  = (unsigned long)device_get_match_data(&client->dev);
 
@@ -386,14 +385,6 @@ static struct tps65910_board *tps65910_parse_dt(struct i2c_client *client,
 	if (!board_info)
 		return NULL;
 
-	ret = of_property_read_u32(np, "ti,vmbch-threshold", &prop);
-	if (!ret)
-		board_info->vmbch_threshold = prop;
-
-	ret = of_property_read_u32(np, "ti,vmbch2-threshold", &prop);
-	if (!ret)
-		board_info->vmbch2_threshold = prop;
-
 	prop = of_property_read_bool(np, "ti,en-ck32k-xtal");
 	board_info->en_ck32k_xtal = prop;
 
diff --git a/drivers/mfd/tps65911-comparator.c b/drivers/mfd/tps65911-comparator.c
deleted file mode 100644
index cc8545a972bc..000000000000
--- a/drivers/mfd/tps65911-comparator.c
+++ /dev/null
@@ -1,175 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * tps65910.c  --  TI TPS6591x
- *
- * Copyright 2010 Texas Instruments Inc.
- *
- * Author: Jorge Eduardo Candelaria <jedu@slimlogic.co.uk>
- */
-
-#include <linux/kernel.h>
-#include <linux/module.h>
-#include <linux/init.h>
-#include <linux/slab.h>
-#include <linux/err.h>
-#include <linux/platform_device.h>
-#include <linux/debugfs.h>
-#include <linux/gpio/consumer.h>
-#include <linux/mfd/tps65910.h>
-
-#define COMP1					0
-#define COMP2					1
-
-/* Comparator 1 voltage selection table in millivolts */
-static const u16 COMP_VSEL_TABLE[] = {
-	0, 2500, 2500, 2500, 2500, 2550, 2600, 2650,
-	2700, 2750, 2800, 2850, 2900, 2950, 3000, 3050,
-	3100, 3150, 3200, 3250, 3300, 3350, 3400, 3450,
-	3500,
-};
-
-struct comparator {
-	const char *name;
-	int reg;
-	int uV_max;
-	const u16 *vsel_table;
-};
-
-static struct comparator tps_comparators[] = {
-	{
-		.name = "COMP1",
-		.reg = TPS65911_VMBCH,
-		.uV_max = 3500,
-		.vsel_table = COMP_VSEL_TABLE,
-	},
-	{
-		.name = "COMP2",
-		.reg = TPS65911_VMBCH2,
-		.uV_max = 3500,
-		.vsel_table = COMP_VSEL_TABLE,
-	},
-};
-
-static int comp_threshold_set(struct tps65910 *tps65910, int id, int voltage)
-{
-	struct comparator tps_comp = tps_comparators[id];
-	int curr_voltage = 0;
-	int ret;
-	u8 index = 0, val;
-
-	while (curr_voltage < tps_comp.uV_max) {
-		curr_voltage = tps_comp.vsel_table[index];
-		if (curr_voltage >= voltage)
-			break;
-		else if (curr_voltage < voltage)
-			index ++;
-	}
-
-	if (curr_voltage > tps_comp.uV_max)
-		return -EINVAL;
-
-	val = index << 1;
-	ret = regmap_write(tps65910->regmap, tps_comp.reg, val);
-
-	return ret;
-}
-
-static int comp_threshold_get(struct tps65910 *tps65910, int id)
-{
-	struct comparator tps_comp = tps_comparators[id];
-	unsigned int val;
-	int ret;
-
-	ret = regmap_read(tps65910->regmap, tps_comp.reg, &val);
-	if (ret < 0)
-		return ret;
-
-	val >>= 1;
-	return tps_comp.vsel_table[val];
-}
-
-static ssize_t comp_threshold_show(struct device *dev,
-				struct device_attribute *attr, char *buf)
-{
-	struct tps65910 *tps65910 = dev_get_drvdata(dev->parent);
-	struct attribute comp_attr = attr->attr;
-	int id, uVolt;
-
-	if (!strcmp(comp_attr.name, "comp1_threshold"))
-		id = COMP1;
-	else if (!strcmp(comp_attr.name, "comp2_threshold"))
-		id = COMP2;
-	else
-		return -EINVAL;
-
-	uVolt = comp_threshold_get(tps65910, id);
-
-	return sprintf(buf, "%d\n", uVolt);
-}
-
-static DEVICE_ATTR(comp1_threshold, S_IRUGO, comp_threshold_show, NULL);
-static DEVICE_ATTR(comp2_threshold, S_IRUGO, comp_threshold_show, NULL);
-
-static int tps65911_comparator_probe(struct platform_device *pdev)
-{
-	struct tps65910 *tps65910 = dev_get_drvdata(pdev->dev.parent);
-	struct tps65910_board *pdata = dev_get_platdata(tps65910->dev);
-	int ret;
-
-	ret = comp_threshold_set(tps65910, COMP1,  pdata->vmbch_threshold);
-	if (ret < 0) {
-		dev_err(&pdev->dev, "cannot set COMP1 threshold\n");
-		return ret;
-	}
-
-	ret = comp_threshold_set(tps65910, COMP2, pdata->vmbch2_threshold);
-	if (ret < 0) {
-		dev_err(&pdev->dev, "cannot set COMP2 threshold\n");
-		return ret;
-	}
-
-	/* Create sysfs entry */
-	ret = device_create_file(&pdev->dev, &dev_attr_comp1_threshold);
-	if (ret < 0)
-		dev_err(&pdev->dev, "failed to add COMP1 sysfs file\n");
-
-	ret = device_create_file(&pdev->dev, &dev_attr_comp2_threshold);
-	if (ret < 0)
-		dev_err(&pdev->dev, "failed to add COMP2 sysfs file\n");
-
-	return ret;
-}
-
-static void tps65911_comparator_remove(struct platform_device *pdev)
-{
-	struct tps65910 *tps65910;
-
-	tps65910 = dev_get_drvdata(pdev->dev.parent);
-	device_remove_file(&pdev->dev, &dev_attr_comp2_threshold);
-	device_remove_file(&pdev->dev, &dev_attr_comp1_threshold);
-}
-
-static struct platform_driver tps65911_comparator_driver = {
-	.driver = {
-		.name = "tps65911-comparator",
-	},
-	.probe = tps65911_comparator_probe,
-	.remove = tps65911_comparator_remove,
-};
-
-static int __init tps65911_comparator_init(void)
-{
-	return platform_driver_register(&tps65911_comparator_driver);
-}
-subsys_initcall(tps65911_comparator_init);
-
-static void __exit tps65911_comparator_exit(void)
-{
-	platform_driver_unregister(&tps65911_comparator_driver);
-}
-module_exit(tps65911_comparator_exit);
-
-MODULE_AUTHOR("Jorge Eduardo Candelaria <jedu@slimlogic.co.uk>");
-MODULE_DESCRIPTION("TPS65911 comparator driver");
-MODULE_LICENSE("GPL v2");
-MODULE_ALIAS("platform:tps65911-comparator");
diff --git a/include/linux/mfd/tps65910.h b/include/linux/mfd/tps65910.h
index 3813fc9c2b55..b52eb9a16bfe 100644
--- a/include/linux/mfd/tps65910.h
+++ b/include/linux/mfd/tps65910.h
@@ -869,8 +869,6 @@ struct tps65910_board {
 	int gpio_base;
 	int irq;
 	int irq_base;
-	int vmbch_threshold;
-	int vmbch2_threshold;
 	bool en_ck32k_xtal;
 	bool en_dev_slp;
 	bool pm_off;
-- 
2.56.1

