Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377029;
	b=rLEQpnHQarynbmZCnJCV4iFietlw0RnvNFXFvYwsWwdX6JQQNB8xevmd8ZFDEgZtPD2o
	 rVbMFV8qOefQJYkQLM50qp84OVsE/Nfbykn80/aV7fgAMuhAnK6xaAxZM2ZT59kDMnVJ4
	 TAPm0aKGNb36T6p3tHkcYfkb7Yb+Ax8fECe7fk6MUWe7ATUZx6OGx6+O0mecrM4PYAx4M
	 s3MHsUOUPey5aMbQJ3gEsImsesJGT9nwYUrKA4bWPoIABE5aBP08ZAHVzm3kYc72jBr/y
	 xti5oR8B4cMfn3BHLKDgYBd51n+GqVxkYmnGFSMcuwJQ6rhRQ6Six0+Y6jRqw1xE6GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xieLXcIdBJXmhJ3PsuCArE4bDfFgcJ9sMJuMz+rwU2A=;
	b=5WzaZTrw7Di+84xBE+nbWVetfOe2+dL6g9iQLOFg1FPiQukTQxvBHRQAz2xRohDOcKIz
	 yg9nSTeVIxpuOxltIbIqgjO/pODdyjOADWkOr9XJ0FeFgZAdus1u+7hzrVRg0NiGTw5h4
	 bqGNU4hFaTts37KMYq/+gnN1SsgXOFHdHSkp6yNlNpVI8P5YiHFU/1BNEw/yi27JIule7
	 Jfrj3fofWYvTamdYs122/K3WPYJB3DrMCiumXZdRSurrX4sQdEM2yDUz/MczQPORQegMI
	 ODcHSY0jczX8PieTZ1ATTWb1lMj4G/Orqh+93i3pSttq57YnxduSj5dGOY//rhSEGNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twaja0E8;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD43C606A684
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD43C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twaja0E8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso12169435e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377027; x=1797981827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xieLXcIdBJXmhJ3PsuCArE4bDfFgcJ9sMJuMz+rwU2A=;
        b=twaja0E8Nh/b/NiTWEPHKvgT7oOhbHe1ipGSn5FVCYnSoM6x0YR22u0NwwSq/dCFX4
         p1wYrCtGH1AqjTfv0jb+MEi2sUWlQytlHzYZ3lWBthqzQHfpcJAbdnI6AiJASSJa6C5L
         VJVyIrXAqY4WlRhZLelEJNULOyKdJZssTFT/pB6p8IdQwDgaNvD8G8drnZFoN5q3N1Vr
         2uBPrOJSy59LZBZBYb6DbfVg1L4z4r36iiMnQ3dvSM1AGkQHbfGzwr4bmjFNBCAP03pM
         H1ShOlA7LwogHmfHrG9rxw1+w56osmGMi2igor3pTUp/PsAfZHAamz5zJzk98OsbSkpa
         ePAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377027; x=1797981827;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xieLXcIdBJXmhJ3PsuCArE4bDfFgcJ9sMJuMz+rwU2A=;
        b=0ZhlPRWvLH05RBbQPTdSJ4xuDKsBumTNAuX8Qt02YUcWcGGI31E1CEbbD1MI8YjgZm
         ur/DBk0Z/5jDFRsJTGkpsK8F2yC4bYn5Fc9PbeMZNrJvGXTriGGKuBStV9mxYDZDRX47
         UcUP6dzj5cce97G2jgLyiKIZbnE0INdQKBorgYYHtr9IlVRviDP4xEBWfuAIdXmKJdSb
         Nedb6rNM3Ju5BccDKT1J2Tzote2XGOdN1wqP1jZndY3kQgnRYTrZXcOECM4cz+LQ63Z2
         nstzizosGh1TzIIgqxbc+aHbYmYG0jSclOrqHeiD7OoouhenLVGb29X9m5VuXfy6UzuE
         ws1A==
X-Forwarded-Encrypted: i=1; AL+hErHbyUN0+qIbyOudLdTSzLqxEWduQkM+KJvYj04sGqenM+ZwQyQDHgmnNLuHMibVDGgqDd6iG4QRNnvLn6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ+RgNgQNntQhiYFgfZ16aIjyfUL8cCyIlRbM8ht5M3oVnKb14
	e+kxbIyasWfuPehuKVg+3GPaizdmFF+NOhVeByhIuCtAe0g92s5+iUa3
X-Gm-Gg: AZFdTZdKaRd1vrywwEirvdP0fsc1d521skolhrfGsGUKqmIBrGWIS3jcEFriC/Lj+E7
	0o1LL5/P7pNkow6ZmgdfnutKY9MA9zELL/FZ68S+K0WY/+XjaCQV0CXSg2xdKxe7ncbeBtKe0cf
	34FT2eALjCugLdjE9mov6nK1o4I5vsTvk6LrfVRc+QIIDlIJc6wQPutJaUXgPO+OBxoQgEslWKN
	tXhYCRgyZ/IoFj5QwkuyYXYznps6nPfwgClgLxAXXNzvtGflT31+NnYKrudv21XvLJjodZJxQ00
	7R5v0cwHZ9m03j5c52DaJxLL/lGEDvODjUFqIjLz4CfBOdld6ydV5Yuihs2cDYJ+dYhEavXBNeA
	wzkMKC80hbdCsfV3h9QqsEniQ7/OAihss93BvRWoBnaukmEn52q7qcbvYwqcILcIr/CHs/N48SL
	+zZ/2dLTv35++6j4v76t56PtyEVBcDC/ADhjzizUT86UGVSZI2QSQyM2wR6g9rGWMcAuaomMNd2
	r0yPEZctyknZlBTr72dHYubDf3+5nzxYM3KtSExJq5E1SyKAbgHOVmHa4JjypSjZRllotVk9WIt
	DfAe7SBWuVMmcesNByxAyOZPragIUqnmasf7mJyieiRBJIzfT34X2fR5RxOLGbq11orVfXF5Llm
	z2QoxRJH//5xPvFZBX87L7xE1dR+gk2s/rXi1vDEYmu7DYKE6igPRd4+Y1aYU7T77/+5FrtSrDJ
	NL5BWfq0wxmmertrLM+hVYrkrsic0CuMDLuMB5dHqN5etBWg==
X-Received: by 2002:a05:600c:3496:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bd92d1b471mr12578975e9.16.1797377027063;
        Tue, 15 Dec 2026 15:23:47 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:46 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 3/5] platform/x86: huawei-wmi: Add fan speed support for MateBook 16s
Date: Wed, 16 Dec 2026 00:23:39 +0100
Message-ID: <20261215232341.2420890-4-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215232341.2420890-1-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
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

The Huawei MateBook 16s (CREF-XX) has two fans, but the ACPI fan device
reports the speed of the first one only. The speeds of both can be read
with the WMI command 0x0802, so add a hwmon device for them.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/Kconfig      |  5 ++-
 drivers/platform/x86/huawei-wmi.c | 65 +++++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 84cb73e66131..f804e751ecaf 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -21,6 +21,7 @@ config HUAWEI_WMI
 	depends on ACPI_BATTERY
 	depends on ACPI_EC
 	depends on ACPI_WMI
+	depends on HWMON || HWMON=n
 	depends on INPUT
 	depends on SERIO_I8042 || SERIO_I8042=n
 	select INPUT_SPARSEKMAP
@@ -28,8 +29,8 @@ config HUAWEI_WMI
 	select NEW_LEDS
 	help
 	  This driver provides support for Huawei WMI hotkeys, battery charge
-	  control, fn-lock, mic-mute LED, keyboard backlight, and other extra
-	  features.
+	  control, fn-lock, mic-mute LED, keyboard backlight, fan speeds, and
+	  other extra features.
 
 	  To compile this driver as a module, choose M here: the module
 	  will be called huawei-wmi.
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index f406cec86f12..7bf36165025b 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -11,6 +11,7 @@
 #include <linux/delay.h>
 #include <linux/devm-helpers.h>
 #include <linux/dmi.h>
+#include <linux/hwmon.h>
 #include <linux/i8042.h>
 #include <linux/input.h>
 #include <linux/input/sparse-keymap.h>
@@ -21,6 +22,7 @@
 #include <linux/power_supply.h>
 #include <linux/serio.h>
 #include <linux/sysfs.h>
+#include <linux/unaligned.h>
 #include <linux/wmi.h>
 #include <linux/workqueue.h>
 #include <acpi/battery.h>
@@ -44,6 +46,7 @@ enum {
 	FN_LOCK_SET			= 0x00000704, /* \SFRS */
 	KBD_BACKLIGHT_GET		= 0x00000602, /* \GLIV */
 	KBD_BACKLIGHT_SET		= 0x00000702, /* \SLIV */
+	FAN_SPEED_GET			= 0x00000802, /* \GFNS */
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
 };
 
@@ -58,6 +61,7 @@ struct quirk_entry {
 	bool report_brightness;
 	bool battery_off_stale;
 	bool kbd_backlight;
+	bool fans;
 };
 
 static struct quirk_entry *quirks;
@@ -139,6 +143,7 @@ static struct quirk_entry quirk_matebook_x = {
 static struct quirk_entry quirk_matebook_16s = {
 	.battery_off_stale = true,
 	.kbd_backlight = true,
+	.fans = true,
 };
 
 static const struct dmi_system_id huawei_quirks[] = {
@@ -461,6 +466,62 @@ static int huawei_wmi_kbd_backlight_setup(struct device *dev)
 	return devm_add_action_or_reset(dev, huawei_wmi_i8042_filter_remove, NULL);
 }
 
+/* Fans */
+
+#define FAN_SPEED_INVALID	0xffff
+
+static int huawei_wmi_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
+				 u32 attr, int channel, long *val)
+{
+	union hwmi_arg arg;
+	u8 ret[0x100] = { 0 };
+	u16 speed;
+	int err;
+
+	arg.cmd = FAN_SPEED_GET;
+	arg.args[2] = channel;
+
+	err = huawei_wmi_cmd(arg.cmd, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	speed = get_unaligned_le16(&ret[1]);
+	if (speed == FAN_SPEED_INVALID)
+		return -ENODATA;
+
+	*val = speed;
+
+	return 0;
+}
+
+static const struct hwmon_ops huawei_wmi_hwmon_ops = {
+	.visible = 0444,
+	.read = huawei_wmi_hwmon_read,
+};
+
+static const struct hwmon_channel_info * const huawei_wmi_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT, HWMON_F_INPUT),
+	NULL
+};
+
+static const struct hwmon_chip_info huawei_wmi_hwmon_chip_info = {
+	.ops = &huawei_wmi_hwmon_ops,
+	.info = huawei_wmi_hwmon_info,
+};
+
+static int huawei_wmi_hwmon_setup(struct device *dev)
+{
+	struct device *hwmon;
+
+	if (!IS_ENABLED(CONFIG_HWMON) || !quirks || !quirks->fans)
+		return 0;
+
+	hwmon = devm_hwmon_device_register_with_info(dev, "huawei_wmi", NULL,
+						     &huawei_wmi_hwmon_chip_info, NULL);
+
+	return PTR_ERR_OR_ZERO(hwmon);
+}
+
 /* Battery protection */
 
 static int huawei_wmi_battery_get(int *start, int *end)
@@ -1081,6 +1142,10 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 		if (err)
 			dev_warn(&pdev->dev, "Failed to set up keyboard backlight: %d\n", err);
 
+		err = huawei_wmi_hwmon_setup(&pdev->dev);
+		if (err)
+			dev_warn(&pdev->dev, "Failed to set up hwmon: %d\n", err);
+
 		huawei_wmi_fn_lock_setup(&pdev->dev);
 		huawei_wmi_battery_setup(&pdev->dev);
 		huawei_wmi_debugfs_setup(&pdev->dev);
-- 
2.56.1

