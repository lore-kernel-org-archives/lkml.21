Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072595;
	b=DTqHdGArbJrVeJnNWn0jTF4qdOpR1XZ3BO82tinLM6t7fmRIYFU3PQlG68txLFMdtGnS
	 a8ipzi5Se+u12WJZkc8R5BKPwjQPzKD4acu/cIae1rtbXnjxZQh5UB1kB8DxPqdaLzh+C
	 7SAaA33cw7alVJWqms8HYR91VXudW7ywzG/X2+yEuZAS5DhqbIgOZLhk+qABOmW1ivzLL
	 wof5xe5lnU9NDM92SNuPjnI4ZHBn/Y/CanLIdjvCz0+rZSc0uD4F0UMHE5l1vecU6Devy
	 dbUdrw0WrY34jij/1FbFoYCwooAfgooxSfuK7e3J/nuWIoVTTT3l7Fhf3EWVJEUOJUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bNWFML4rpH1QyYyfUGyGSaeyKZ5qo3dnkbajRTBVGak=;
	b=GpHR0RZqZ8q8MBBCuqcrRFQ0xWF2ggUw4EnwVYOveV/jslGlE/Scl6w8fICak3gIeUWt
	 5faiD2S08pRRjUA2p5asDiACb3AeAcv90QMbKGVZDFAMvaDTLApTtIEX+iLygE5fZj6St
	 ncIbCO83odCQhXmRllKTvNyoOUsyKcoEDFKeYIVHWwz8lPVp8Vq+00CmHw2kdgSGruJOg
	 Hx1wyOngFQt96rQkhVUpU64T2XstPgs5OSw8vr9xHSVMXPCsm7eO5kTe38KG2UHEA02x4
	 w8X7fQw/v7lRayJ7Xjb6cVXSpBR5wGhTr1pzSeKrRZRpiN87l2Sq2QN/xydhet7i/gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u41mQeL7;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A998606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A998606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u41mQeL7
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a192844so227953566b.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072594; x=1797677394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bNWFML4rpH1QyYyfUGyGSaeyKZ5qo3dnkbajRTBVGak=;
        b=u41mQeL7gGZtwRFlebhvAO6HcBCjgK9fkLqQo/9hEpqremoQdA+2zE8it81MCoMRwN
         7ZeESE6YmNwJBGRPB53Cfw0ctd+8c8v3dQA5cmtUfc/gaJ7UNzlL7GSXfE+GyLlhLMMI
         yWuhhno2erkE3A/7op0om08MGcrqAnRV8FXA+CxJMdiuX9K/oZXOzTloYNSchiZ/idP1
         zAEY9NTdFNVh8dQZz8biRX1rdVbD7+aZrl2uueUL8DulFDr2qs9Pz4BBZLySkjdcx0qs
         iLdWKGC1mln+5AQXXZhn/oClLTGLDVt8iaK4z1TulA8pU4GMKsRGmc3YnMsRrRyvjYnS
         NbKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072594; x=1797677394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bNWFML4rpH1QyYyfUGyGSaeyKZ5qo3dnkbajRTBVGak=;
        b=zxa+jA/Qybjd1ZCZ5STBCbKBgTzq46SFZ+xlQEz3Gz3OnBxnjs++QSYDhgOW+rrB6c
         U9/fkOdg0okrDoGAbiTq13eafpOSoKNm1JffJ/3T1n3LjOgXJvOlG9ERuNlWpE14iTb+
         +vCMCn6YzehoKWOu+4uQUXLYEUszz7o2w8BU8Ctqouc+f+6eOgXZWVS+Y50BEVbb4bVl
         hJmmLPrtaTIHL9O/sK0KGYobAdekuKi4ng//VXG80m7NeQ54tBIAUkEoK+FqDKddrbYf
         x+OlTk2Ta4ALURQgPfolkQQQykow+GUDvGJrEis+QeUUNguH7gQ+iPmMpgg8DxaKIgUu
         ZOnQ==
X-Forwarded-Encrypted: i=1; AL+hErE56NgNOCbaNF+fd9E51yN9onqVHxvqubq5yws452F1PRRfnajiS8W8skK37wb2BokUjD1n18VUf7V7RPI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NDRuflzYSs2GRWYczyWFxPRYb/N4OOPXjr8ZOILmaBYQFUc3Z
	7KhsTgIOuzFUPnPuJX7S730wb80+Ns+eIpxcBS9cvjiNMKoZsi9Hzmzt
X-Gm-Gg: AZFdTZdiUmTdt9GH0H3+y5whVykAm2HDJaabqAGw4jbNYExcV+85CxKmOld3JjAisqX
	A4K1lvnZ6M3v0DStfBsrJQO/UsvM2URuMY87dYzDz6VeXKMd3IVCnEpXCfU4tSGbqR6KX9RAOoU
	ESkGdWY2k07UW5Mle6x4nhCX34QT5iz5HbkRspTiQagUfqAsONxV2Q5D8uINaUy9mQJv46ryzaP
	Z0z0rB6UDgdlx+YVq7Fe7haUH+RnWCkHt2kN0eREVQdPl561+pyylR4xXajG7QgrkCzVIaRqDqi
	r8ZKspfzdcypgbicWDFESf6uy6N+5VCHgcJRLL30MXyK8BJWD/GYAN66BS5XP+nPW0vbLcN77s0
	z4OmUBhwf+kP+UJzv9DRTrpEYrYgomFeksFjnLHzJ7jrn9kTPZr2DAdTefEeKfHronnLtyWB+lw
	TLO915knng+5tXvZ84Ple0KeuqSg/WegYT9lbspSXV2QPN4QdWXD3Mi2oV9aVHuEIDoGmZ78+zU
	dB/9vptu1vvLIZi7G1AgedFwRjjiNaSq+fZVE1/sdp4ig+jvQCI8LVCVp3Tua8Arc0vU733SRIO
	PmfhjUxSgzdIgYyUjN6QX7mLbVz4aHud
X-Received: by 2002:a17:907:60ce:b0:c55:66c3:72 with SMTP id a640c23a62f3a-c55edb1a964mr65913066b.11.1797072593394;
        Sat, 12 Dec 2026 02:49:53 -0800 (PST)
Received: from ubuntu.lan ([91.122.61.222])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55de9c1b6dsm138575866b.4.2026.12.12.02.49.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:49:52 -0800 (PST)
From: yakovlevjunior@gmail.com
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v4 2/4] platform/x86: huawei-wmi: add keyboard backlight LED and timeout
Date: Sat, 12 Dec 2026 13:49:48 +0300
Message-ID: <20261212104950.222459-1-yakovlevjunior@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212080021.182584-1-mfthesun@vivaldi.net>
References: <20261212080021.182584-1-mfthesun@vivaldi.net>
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

From: Denis Yakovlev <mfthesun@vivaldi.net>

HONOR MagicBook laptops such as the MagicBook Pro 16 (2024, DRA-XX)
control keyboard backlight via the HWMI methods \GKBM (0x1306), \SKBM
(0x1406), \GKBT (0x1206) and \SKBT (0x1106), and emit WMI events
0x2b1-0x2b4 when Fn+Space cycles modes (off, low, high, auto).

Register a platform::kbd_backlight LED class device with max_brightness=2
(0=off, 1=low, 2=high) using LED_BRIGHT_HW_CHANGED when \GKBM/\SKBM
are present and report a known mode, and expose stop_timeout when
\GKBT/\SKBT are present.

Raw EC modes, including AUTO, are preserved across suspend/resume using
driver PM callbacks. The stop_timeout ABI accepts decimal values with
s/m/h/d suffixes and reads back in seconds with an s suffix.

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 drivers/platform/x86/huawei-wmi.c             | 340 +++++++++++++++++-
 2 files changed, 344 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

diff --git a/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
new file mode 100644
index 000000000..11757daa7
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
@@ -0,0 +1,12 @@
+What:		/sys/class/leds/platform::kbd_backlight/stop_timeout
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	platform-driver-x86@vger.kernel.org
+Description:
+		Read/write keyboard backlight auto-off timeout, provided by
+		the huawei-wmi driver. Accepted values are 0..65535 seconds,
+		with an optional suffix: 's' (seconds), 'm' (minutes),
+		'h' (hours), or 'd' (days). Values are parsed in decimal.
+		Writing 0 or 0s disables automatic turn-off. Reading returns
+		the timeout in seconds followed by 's' (for example, "30s").
+		Exposed only when the ACPI \GKBT and \SKBT methods are present.
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 6671bdca1..19c3bcbf3 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -39,6 +39,10 @@ enum {
 	FN_LOCK_GET			= 0x00000604, /* \GFRS */
 	FN_LOCK_SET			= 0x00000704, /* \SFRS */
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
+	KBDLIGHT_TIMEOUT_SET		= 0x00001106, /* \SKBT */
+	KBDLIGHT_TIMEOUT_GET		= 0x00001206, /* \GKBT */
+	KBDLIGHT_MODE_GET		= 0x00001306, /* \GKBM */
+	KBDLIGHT_MODE_SET		= 0x00001406, /* \SKBM */
 };
 
 union hwmi_arg {
@@ -65,9 +69,15 @@ struct huawei_wmi {
 
 	struct huawei_wmi_debug debug;
 	struct led_classdev cdev;
+	struct led_classdev kbd_cdev;
+	bool kbd_available;
+	bool kbd_suspended;
+	u8 kbd_saved_mode;
 	struct device *dev;
 
 	struct mutex wmi_lock;
+	/* Serializes keyboard backlight changes with suspend/resume. */
+	struct mutex kbd_lock;
 };
 
 static struct huawei_wmi *huawei_wmi;
@@ -94,6 +104,11 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
 	/* Touchpad disabled by the EC, see 0x283 */
 	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
+	/* Keyboard backlight mode changed by the EC (Fn+Space) */
+	{ KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
+	{ KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
+	{ KE_IGNORE, 0x2b3, { KEY_KBDILLUMTOGGLE } },
+	{ KE_IGNORE, 0x2b4, { KEY_KBDILLUMTOGGLE } },
 	// Ignore Ambient Light Sensoring
 	{ KE_KEY,    0x2c1, { KEY_RESERVED } },
 	{ KE_END,	 0 }
@@ -311,6 +326,248 @@ static int huawei_wmi_micmute_led_set(struct led_classdev *led_cdev,
 	}
 }
 
+#define HWMI_KBD_MODE_OFF	0x02
+#define HWMI_KBD_MODE_LOW	0x03
+#define HWMI_KBD_MODE_HIGH	0x04
+#define HWMI_KBD_MODE_AUTO	0x10
+
+static int huawei_wmi_kbd_mode_to_brightness(u8 mode)
+{
+	switch (mode) {
+	case HWMI_KBD_MODE_OFF:
+		return 0;
+	case HWMI_KBD_MODE_LOW:
+	case HWMI_KBD_MODE_AUTO:
+		return 1;
+	case HWMI_KBD_MODE_HIGH:
+		return 2;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int huawei_wmi_kbd_mode_get(u8 *mode)
+{
+	u8 ret[0x100] = { 0 };
+	int err;
+
+	err = huawei_wmi_cmd(KBDLIGHT_MODE_GET, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	*mode = ret[1];
+	return 0;
+}
+
+static int huawei_wmi_kbd_mode_set(u8 mode)
+{
+	union hwmi_arg arg;
+
+	arg.cmd = KBDLIGHT_MODE_SET;
+	arg.args[2] = mode;
+	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+}
+
+static enum led_brightness huawei_wmi_kbd_led_get(struct led_classdev *led_cdev)
+{
+	u8 mode;
+	int b;
+
+	if (huawei_wmi_kbd_mode_get(&mode))
+		return 0;
+
+	b = huawei_wmi_kbd_mode_to_brightness(mode);
+	return b < 0 ? 0 : b;
+}
+
+static int huawei_wmi_kbd_led_set(struct led_classdev *led_cdev,
+				  enum led_brightness brightness)
+{
+	static const u8 modes[] = {
+		HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW, HWMI_KBD_MODE_HIGH,
+	};
+	int err;
+
+	if (brightness >= ARRAY_SIZE(modes))
+		return -EINVAL;
+
+	mutex_lock(&huawei_wmi->kbd_lock);
+	if (huawei_wmi->kbd_suspended)
+		err = 0;
+	else
+		err = huawei_wmi_kbd_mode_set(modes[brightness]);
+	mutex_unlock(&huawei_wmi->kbd_lock);
+
+	return err;
+}
+
+static int huawei_wmi_kbd_timeout_get(u16 *seconds)
+{
+	u8 ret[0x100] = { 0 };
+	int err;
+
+	err = huawei_wmi_cmd(KBDLIGHT_TIMEOUT_GET, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	*seconds = ret[1] | (ret[2] << 8);
+	return 0;
+}
+
+static int huawei_wmi_kbd_timeout_set(u16 seconds)
+{
+	union hwmi_arg arg;
+
+	arg.cmd = KBDLIGHT_TIMEOUT_SET;
+	arg.args[2] = seconds & 0xff;
+	arg.args[3] = (seconds >> 8) & 0xff;
+	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+}
+
+static ssize_t stop_timeout_show(struct device *dev,
+				 struct device_attribute *attr, char *buf)
+{
+	u16 seconds = 0;
+	int err;
+
+	err = huawei_wmi_kbd_timeout_get(&seconds);
+	if (err)
+		return err;
+
+	return sysfs_emit(buf, "%us\n", seconds);
+}
+
+static ssize_t stop_timeout_store(struct device *dev,
+				  struct device_attribute *attr,
+				  const char *buf, size_t count)
+{
+	u32 multiplier = 1;
+	u32 seconds = 0;
+	size_t len = count;
+	u32 max;
+	int err;
+	size_t i;
+
+	if (len && buf[len - 1] == '\n')
+		len--;
+
+	if (len) {
+		switch (buf[len - 1]) {
+		case 's':
+			len--;
+			break;
+		case 'm':
+			multiplier = 60;
+			len--;
+			break;
+		case 'h':
+			multiplier = 3600;
+			len--;
+			break;
+		case 'd':
+			multiplier = 86400;
+			len--;
+			break;
+		}
+	}
+
+	if (!len)
+		return -EINVAL;
+
+	max = U16_MAX / multiplier;
+	for (i = 0; i < len; i++) {
+		u32 digit;
+
+		if (buf[i] < '0' || buf[i] > '9')
+			return -EINVAL;
+
+		digit = buf[i] - '0';
+		if (seconds > max / 10 ||
+		    (seconds == max / 10 && digit > max % 10))
+			return -ERANGE;
+		seconds = seconds * 10 + digit;
+	}
+
+	err = huawei_wmi_kbd_timeout_set(seconds * multiplier);
+	if (err)
+		return err;
+
+	return count;
+}
+
+static DEVICE_ATTR_RW(stop_timeout);
+
+static umode_t huawei_wmi_kbd_attr_is_visible(struct kobject *kobj,
+					      struct attribute *attr, int n)
+{
+	if (!acpi_has_method(NULL, "\\GKBT") || !acpi_has_method(NULL, "\\SKBT"))
+		return 0;
+
+	return attr->mode;
+}
+
+static struct attribute *huawei_wmi_kbd_attrs[] = {
+	&dev_attr_stop_timeout.attr,
+	NULL
+};
+
+static const struct attribute_group huawei_wmi_kbd_group = {
+	.is_visible = huawei_wmi_kbd_attr_is_visible,
+	.attrs = huawei_wmi_kbd_attrs,
+};
+
+static const struct attribute_group *huawei_wmi_kbd_groups[] = {
+	&huawei_wmi_kbd_group,
+	NULL
+};
+
+static void huawei_wmi_kbd_led_setup(struct device *dev)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	u8 mode = 0;
+	int err;
+
+	huawei->kbd_available = false;
+
+	if (!acpi_has_method(NULL, "\\GKBM") || !acpi_has_method(NULL, "\\SKBM"))
+		return;
+
+	err = huawei_wmi_kbd_mode_get(&mode);
+	if (err || huawei_wmi_kbd_mode_to_brightness(mode) < 0)
+		return;
+
+	huawei->kbd_cdev.name = "platform::kbd_backlight";
+	huawei->kbd_cdev.max_brightness = 2;
+	huawei->kbd_cdev.brightness_set_blocking = huawei_wmi_kbd_led_set;
+	huawei->kbd_cdev.brightness_get = huawei_wmi_kbd_led_get;
+	huawei->kbd_cdev.flags = LED_BRIGHT_HW_CHANGED;
+	huawei->kbd_cdev.groups = huawei_wmi_kbd_groups;
+
+	if (!devm_led_classdev_register(dev, &huawei->kbd_cdev))
+		huawei->kbd_available = true;
+}
+
+static void huawei_wmi_kbd_led_notify(int code)
+{
+	static const u8 modes[] = {
+		HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW,
+		HWMI_KBD_MODE_HIGH, HWMI_KBD_MODE_AUTO,
+	};
+	int b;
+
+	if (!huawei_wmi || !huawei_wmi->kbd_available)
+		return;
+
+	b = huawei_wmi_kbd_mode_to_brightness(modes[code - 0x2b1]);
+	if (b < 0)
+		return;
+
+	mutex_lock(&huawei_wmi->kbd_cdev.led_access);
+	huawei_wmi->kbd_cdev.brightness = b;
+	led_classdev_notify_brightness_hw_changed(&huawei_wmi->kbd_cdev, b);
+	mutex_unlock(&huawei_wmi->kbd_cdev.led_access);
+}
+
 static void huawei_wmi_leds_setup(struct device *dev)
 {
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
@@ -827,6 +1084,9 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 		kfree(response.pointer);
 	}
 
+	if (code >= 0x2b1 && code <= 0x2b4)
+		huawei_wmi_kbd_led_notify(code);
+
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
 		dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x\n", code);
@@ -902,28 +1162,47 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, huawei_wmi);
 	huawei_wmi->dev = &pdev->dev;
 
+	if (wmi_has_guid(HWMI_METHOD_GUID)) {
+		mutex_init(&huawei_wmi->wmi_lock);
+		mutex_init(&huawei_wmi->kbd_lock);
+
+		huawei_wmi_leds_setup(&pdev->dev);
+		huawei_wmi_kbd_led_setup(&pdev->dev);
+		huawei_wmi_fn_lock_setup(&pdev->dev);
+		huawei_wmi_battery_setup(&pdev->dev);
+		huawei_wmi_debugfs_setup(&pdev->dev);
+	}
+
 	while (*guid->guid_string) {
 		if (wmi_has_guid(guid->guid_string)) {
 			err = huawei_wmi_input_setup(&pdev->dev, guid->guid_string);
 			if (err) {
 				dev_err(&pdev->dev, "Failed to setup input on %s\n", guid->guid_string);
-				return err;
+				goto err_input;
 			}
 		}
 
 		guid++;
 	}
 
-	if (wmi_has_guid(HWMI_METHOD_GUID)) {
-		mutex_init(&huawei_wmi->wmi_lock);
+	return 0;
 
-		huawei_wmi_leds_setup(&pdev->dev);
-		huawei_wmi_fn_lock_setup(&pdev->dev);
-		huawei_wmi_battery_setup(&pdev->dev);
-		huawei_wmi_debugfs_setup(&pdev->dev);
+err_input:
+	while (guid > huawei_wmi_events_id_table) {
+		guid--;
+		if (wmi_has_guid(guid->guid_string))
+			huawei_wmi_input_exit(&pdev->dev, guid->guid_string);
 	}
 
-	return 0;
+	huawei_wmi->kbd_available = false;
+
+	if (wmi_has_guid(HWMI_METHOD_GUID)) {
+		huawei_wmi_debugfs_exit(&pdev->dev);
+		huawei_wmi_battery_exit(&pdev->dev);
+		huawei_wmi_fn_lock_exit(&pdev->dev);
+	}
+
+	return err;
 }
 
 static void huawei_wmi_remove(struct platform_device *pdev)
@@ -937,6 +1216,8 @@ static void huawei_wmi_remove(struct platform_device *pdev)
 		guid++;
 	}
 
+	huawei_wmi->kbd_available = false;
+
 	if (wmi_has_guid(HWMI_METHOD_GUID)) {
 		huawei_wmi_debugfs_exit(&pdev->dev);
 		huawei_wmi_battery_exit(&pdev->dev);
@@ -944,9 +1225,52 @@ static void huawei_wmi_remove(struct platform_device *pdev)
 	}
 }
 
+static int huawei_wmi_suspend(struct device *dev)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	int err;
+
+	if (!huawei->kbd_available)
+		return 0;
+
+	mutex_lock(&huawei->kbd_lock);
+	err = huawei_wmi_kbd_mode_get(&huawei->kbd_saved_mode);
+	if (!err) {
+		huawei->kbd_suspended = true;
+		err = huawei_wmi_kbd_mode_set(HWMI_KBD_MODE_OFF);
+		if (err)
+			huawei->kbd_suspended = false;
+	}
+	mutex_unlock(&huawei->kbd_lock);
+
+	flush_work(&huawei->kbd_cdev.set_brightness_work);
+	return err;
+}
+
+static int huawei_wmi_resume(struct device *dev)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	int err;
+
+	if (!huawei->kbd_available)
+		return 0;
+
+	mutex_lock(&huawei->kbd_lock);
+	err = huawei_wmi_kbd_mode_set(huawei->kbd_saved_mode);
+	huawei->kbd_suspended = false;
+	mutex_unlock(&huawei->kbd_lock);
+
+	flush_work(&huawei->kbd_cdev.set_brightness_work);
+	return err;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(huawei_wmi_pm_ops,
+				huawei_wmi_suspend, huawei_wmi_resume);
+
 static struct platform_driver huawei_wmi_driver = {
 	.driver = {
 		.name = "huawei-wmi",
+		.pm = &huawei_wmi_pm_ops,
 	},
 	.probe = huawei_wmi_probe,
 	.remove = huawei_wmi_remove,
-- 
2.53.0

