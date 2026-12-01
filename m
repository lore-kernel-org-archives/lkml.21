Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151099;
	b=R5VSYQZBYAhVlMwap4538j+fTsvytEwVs1C1xyjq8uFS3iron2MmNlUjs4sIG8x4mnqj
	 MF3lKNFd2lkluTYV5hsw/XE5ByF/YI3BuJsJHutffMm9VBsdoV66Diu+bYwlWm+QrDzej
	 NsSDZ1DYPFtGj8F1jJ+IhN+iAEs/5z6+ut7sHyuVkpK922tMGhDUllSsh8PY1Fq4MC6Cr
	 Ln6J0yGbhpMx3RgcXJXs83m+KYwcYHmE3i26+G89K5Lm8FsO6E1dZ4afPie5Oh4Xhbimi
	 yPWmF1cVKKNIknUM9Y3fwflT93GwBKK0Xi0eocvMs+F64K4cMMsU8Y3YECr3arZv0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BkJAhfYaB5G8skBP0GitRKTf6bRiGIQgV33AsSrdPYk=;
	b=hbhNki0xnKirCoxMZlngFEwwFNRPC9Y0bBHmbLCulmNwPpeUvcObUHDyrExLNOTKaNoV
	 f0F1Up8DJdtSNtauu3Eyw9glqmsLEwK6kqLMwvnCW1lYU7aEIU2RmeiRKm0y2qZZob8yl
	 GEcgaJPvyHSJM1lmR7H4cs3cIde5N6g0jXS6FObs+g4kc8PNq3sockdrD/9FFFKl+TpV5
	 zbbJqZu7t1mlQc3AUD9EkbT9kvN6nPob3o5Vf7l7ibPU3DwRXIiXV+g9nVDP/ko6EID1l
	 QCOxXH3uTCzZG6Utw6MTQwL48ma5mJbE7KiZL+1xTXr/HFJvndneMmRxKD0YTEZ5fVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYiUZIyb;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56711606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56711606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYiUZIyb
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso11134267e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151097; x=1796755897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BkJAhfYaB5G8skBP0GitRKTf6bRiGIQgV33AsSrdPYk=;
        b=sYiUZIybD06ynKMWIIhhk9AaY0IHV15oGK5cglm3u8q6RYYBCMWwd3OVqMozVHfGbr
         TEJohOhjdHWu+MvU72ckb0B58oc1sXAyROFeaeNu8SnKZue5CcK9miZK15vjxClk4jXf
         7fSep0qGXGNwZur7wrRaMqnbkR+YzU8xJWdLerVjn6CEFZu2fbGmrhHMgKX4ByqX/4Tu
         5XxK4+ruogitEfAd8LAVDXz6+hI3+2FZL0eetzGO7YjfVhNozsDKWHBJerxNMEQ1uBSs
         Q7XW22FD1G1DL4sv2pfuANweDPr6CpzG76Z+Hu2UWIaUs39w26BeGx9ZzCOpyUrJ0YMx
         QVoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151097; x=1796755897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BkJAhfYaB5G8skBP0GitRKTf6bRiGIQgV33AsSrdPYk=;
        b=yHI0G7tpzCgUKD4LlVR7w7GHAvh4bHXJ4eFQ1lTwjzZCguYkn8gVo0ZQoto7v1pOlt
         5yA2fiMNgSfNsKbZZMhhgQuI70AHYzbO9V/00PVQq4o9gGyORoRPuiuPZ/OrXLU+uAs4
         Tn4pJIYDfHfiRqLXq7Bbu5UF/IH0JSK5UfQljtDbZUDE02uNZI1NJ4obEcaxc+o7vPwx
         wqkmwY0GAFTbgrJqJKkUT/b6gLox6nD0/3Bs9SnCY41fkvo4gYB7u+8pTvk8yB21m6x/
         L3oF7FPbj2uLTNUnk6/frRnNibQviS8DqH49J4hB0GAzQ4oYWAT5jPdU5Uk0nAxyNt06
         aO1g==
X-Gm-Message-State: APuU4Z9N28elRFFfUF3yjuPEaWlrlGr8NRUEWoKJAI20Yp8JYsLZUuJ3
	iw8djSBDs+jTHbD6nhCZQ4i+9BvHvW6o5eDIsNBIQjQtY82ENHQxeqj1EnpW0HBK0ag=
X-Gm-Gg: AZFdTZd+kL4Qwb/MEgu18/jrqHC2hQBr2A53wE49KuJVIFElv9nf0UfGtmQGYU5wtz0
	9SfIXC/ujGMm7U0/qTaviD38yRJaduOazFIxEAes1WM9IXW4NKJT1X31/W5iUutoun1InUxaf4+
	40NJ0mqO4gcxwnO6UaPE26iFbJVyUSH1c12TtOPYNmGZtpfU1RlQkXWWeGOvU3OK0whKhXpE/11
	xbsAQpLmn0Ih1XkEykH53bbEPEpT+RHWhsFIdrjgg/+MZQ/6Ailv8C6tDw4Qo4pVZ9r62gMuSXB
	pGw9cVj5mo7GtxY0WpTySVxrU7hfGr4v3sbVDEAZepwvsocK/OPCADgFVs+A9DqKuA3LIZ9+EdX
	UxYoZDW8ZAA7MFbxjhGDuFi0oyHd5EKtEjqqRBWfVS/WCoyHCVTOdLZ91YNdBp+QSW5L3BWgIIb
	3GFrJsJaFM+jVZAdi4kHyCbKLM8X7C1jxgxAmLkFf+IN2JQOY1yZDLwax08pjipLDD0nT762IWp
	S6zM8fw2JNrl4qtqM7UAhCaOVlfLqletvI+JEp4g4n34xbAIj4Rfe+SaX0H6rUdHOW7YSAI7/cJ
	yHW+Dcx6DC0dSQ0fbVvxuhWtcSw/G5B2VQ337pF/dhQRBqN+ilTWcXd8
X-Received: by 2002:a05:6512:1596:b0:5c1:4e6b:6491 with SMTP id 2adb3069b0e04-5c32da32175mr5982869e87.59.1796151097191;
        Tue, 01 Dec 2026 10:51:37 -0800 (PST)
Received: from fargo (0x573d5d96.static.cust.fastspeed.dk. [87.61.93.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c33a3a1630sm3697677e87.10.2026.12.01.10.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:51:35 -0800 (PST)
From: "Jesper B. Christensen" <jaytersen@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: linux-input@vger.kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	"Jesper B. Christensen" <jaytersen@gmail.com>
Subject: [PATCH v2] HID: asus: support the Zenbook A14 (UX3407RA) keyboard backlight
Date: Tue,  1 Dec 2026 19:50:25 +0100
Message-ID: <20261201185118.342672-1-jaytersen@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The ASUS Zenbook A14 (UX3407RA), a Qualcomm Snapdragon X2 Elite
(Hamoa)-based laptop, carries its main keyboard on an I2C-HID device
with the ID 0B05:0220. Its Fn/media hotkeys are emitted as vendor-page
(HID_UP_ASUSVENDOR) usages on report 0x5A.

In addition to the the standard I2C keyboard quirks and the keyboard
backlight quirk, a few new have been added:

  QUIRK_KBD_REPORT_SIZE: The UX3407RA seems to only accept 64 byte
   reports
  QUIRK_KBD_OOBE: Refactor existing Out-Of-Box mitigation into a
   quirk.

The keyboard backlight is software controlled. Since WMI is not
available on Snapdragon based platforms this change registers a
separate led device that sends hid reports to the Embedded Controller
(EC).

Signed-off-by: Jesper B. Christensen <jaytersen@gmail.com>
---
 drivers/hid/hid-asus.c | 90 +++++++++++++++++++++++++++++++++++++++---
 drivers/hid/hid-ids.h  |  1 +
 2 files changed, 86 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index f8339740b9ba..c932b624dba5 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -68,6 +68,7 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 #define ASUS_FAN_CTRL_KEY_CODE 0xae
 
 #define SUPPORT_KBD_BACKLIGHT BIT(0)
+#define EC_KBD_MAX_BACKLIGHT 3
 
 #define MAX_TOUCH_MAJOR 8
 #define MAX_PRESSURE 128
@@ -102,6 +103,8 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 #define QUIRK_ROG_ALLY_XPAD		BIT(13)
 #define QUIRK_HID_FN_LOCK		BIT(14)
 #define QUIRK_FILTER_CAMERA_COMPANION	BIT(15)
+#define QUIRK_KBD_REPORT_SIZE           BIT(16)
+#define QUIRK_KBD_OOBE			BIT(17)
 
 #define I2C_KEYBOARD_QUIRKS			(QUIRK_FIX_NOTEBOOK_REPORT | \
 						 QUIRK_NO_INIT_REPORTS | \
@@ -176,11 +179,13 @@ struct asus_drvdata {
 	bool battery_in_query;
 	unsigned long battery_next_query;
 	struct asus_hid_listener listener;
+	struct led_classdev kbd_led_cdev;
 	bool fn_lock;
 	struct asus_xgm_led *xgm_led;
 };
 
 static int asus_report_battery(struct asus_drvdata *, u8 *, int);
+static void asus_kbd_illum_toggle(struct asus_drvdata *);
 
 static const struct asus_touchpad_info asus_i2c_tp = {
 	.max_x = 2794,
@@ -477,6 +482,7 @@ static int asus_event(struct hid_device *hdev, struct hid_field *field,
 		case KEY_KBDILLUMDOWN:
 			return !asus_hid_event(ASUS_EV_BRTDOWN);
 		case KEY_KBDILLUMTOGGLE:
+			asus_kbd_illum_toggle(drvdata);
 			return !asus_hid_event(ASUS_EV_BRTTOGGLE);
 		case KEY_FN_ESC:
 			if (drvdata->quirks & QUIRK_HID_FN_LOCK) {
@@ -585,10 +591,18 @@ static int asus_raw_event(struct hid_device *hdev,
 static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t buf_size)
 {
 	int ret;
-	u8 *dmabuf __free(kfree) = kmemdup(buf, buf_size, GFP_KERNEL);
+	size_t alloc_size = buf_size;
+
+	if (QUIRK_KBD_REPORT_SIZE)
+		alloc_size = (buf_size > FEATURE_KBD_REPORT_SIZE) ?
+			buf_size : FEATURE_KBD_REPORT_SIZE;
+
+	u8 *dmabuf __free(kfree) = kzalloc(alloc_size, GFP_KERNEL);
 	if (!dmabuf)
 		return -ENOMEM;
 
+	memcpy(dmabuf, buf, buf_size);
+
 	/* The device may be runtime suspended, e.g. for a deferred backlight change */
 	ret = hid_hw_power(hdev, PM_HINT_FULLON);
 	if (ret < 0)
@@ -598,8 +612,8 @@ static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t bu
 	 * The report ID should be set from the incoming buffer due to LED and key
 	 * interfaces having different pages
 	 */
-	ret = hid_hw_raw_request(hdev, buf[0], dmabuf, buf_size, HID_FEATURE_REPORT,
-				 HID_REQ_SET_REPORT);
+	ret = hid_hw_raw_request(hdev, buf[0], dmabuf, alloc_size, HID_FEATURE_REPORT,
+				  HID_REQ_SET_REPORT);
 	hid_hw_power(hdev, PM_HINT_NORMAL);
 	return ret;
 }
@@ -718,6 +732,38 @@ static void asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
 		hid_err(hdev, "Asus failed to set keyboard backlight: %d\n", ret);
 }
 
+static void asus_kbd_set_brightness_cdev(struct led_classdev *led_cdev,
+				    enum led_brightness brightness)
+{
+	struct asus_drvdata *drvdata = container_of(led_cdev, struct asus_drvdata, kbd_led_cdev);
+	u8 level = (u8)brightness;
+
+	if (level > EC_KBD_MAX_BACKLIGHT)
+		level = EC_KBD_MAX_BACKLIGHT;
+
+	asus_kbd_set_brightness(drvdata->hdev, level);
+	drvdata->kbd_backlight_brightness = level;
+}
+
+static enum led_brightness asus_kbd_get_brightness_cdev(struct led_classdev *led_cdev)
+{
+	struct asus_drvdata *drvdata = container_of(led_cdev, struct asus_drvdata, kbd_led_cdev);
+
+	return (enum led_brightness)drvdata->kbd_backlight_brightness;
+}
+
+static void asus_kbd_illum_toggle(struct asus_drvdata *drvdata)
+{
+	if (!drvdata->kbd_led_cdev.brightness_set)
+		return;
+
+	u8 current_level = drvdata->kbd_backlight_brightness;
+	u8 max_level = EC_KBD_MAX_BACKLIGHT;
+	u8 next_level = (current_level + 1) % (max_level + 1);
+
+	asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev, next_level);
+}
+
 static void asus_kbd_wmi_fan(struct hid_device *hdev, struct hid_raw_event_data *data)
 {
 	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -996,7 +1042,7 @@ static int asus_kbd_register_leds(struct hid_device *hdev)
 	if (!(kbd_func & SUPPORT_KBD_BACKLIGHT))
 		return -ENODEV;
 
-	if (dmi_match(DMI_PRODUCT_FAMILY, "ProArt P16")) {
+	if (drvdata->quirks & QUIRK_KBD_OOBE) {
 		ret = asus_kbd_disable_oobe(hdev);
 		if (ret < 0)
 			return ret;
@@ -1012,10 +1058,28 @@ static int asus_kbd_register_leds(struct hid_device *hdev)
 	drvdata->listener.brightness_set = asus_kbd_backlight_set;
 	ret = asus_hid_register_listener(&drvdata->listener);
 	if (ret < 0) {
-		hid_err(hdev, "Unable to register kbd brightness listener: %d\n", ret);
+		if (ret != -ENODEV) {
+			hid_err(hdev, "Unable to register kbd brightness listener: %d\n", ret);
+		}
 		drvdata->listener.brightness_set = NULL;
 	}
 
+	// Non-x86 architectures do not have WMI, just register a led
+	// device directly
+	if (ret == -ENODEV) {
+		drvdata->kbd_led_cdev.name = "asus::kbd_backlight";
+		drvdata->kbd_led_cdev.brightness_set = asus_kbd_set_brightness_cdev;
+		drvdata->kbd_led_cdev.brightness_get = asus_kbd_get_brightness_cdev;
+		drvdata->kbd_led_cdev.max_brightness = EC_KBD_MAX_BACKLIGHT;
+		ret = led_classdev_register(&hdev->dev, &drvdata->kbd_led_cdev);
+		if (ret < 0) {
+			hid_err(hdev, "Unable to register kbd brightness led: %d\n", ret);
+			drvdata->kbd_led_cdev.brightness_set = NULL;
+		}
+
+		asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev, 1);
+	}
+
 	return ret;
 }
 
@@ -1499,6 +1563,9 @@ static int __maybe_unused asus_resume(struct hid_device *hdev)
 	if (drvdata->listener.brightness_set)
 		asus_kbd_backlight_set(&drvdata->listener, drvdata->kbd_backlight_brightness);
 
+	if (drvdata->kbd_led_cdev.brightness_set)
+		asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev, drvdata->kbd_backlight_brightness);
+
 	return 0;
 }
 
@@ -1636,6 +1703,9 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		}
 	}
 
+	if (dmi_match(DMI_PRODUCT_FAMILY, "ProArt P16"))
+		drvdata->quirks |= QUIRK_KBD_OOBE;
+
 	/* Laptops keyboard backlight is always at 0x5a */
 	if (is_vendor && (drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT) &&
 	    (asus_has_report_id(hdev, FEATURE_KBD_REPORT_ID)) &&
@@ -1676,6 +1746,9 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->kbd_led_cdev.brightness_set)
+		led_classdev_unregister(&drvdata->kbd_led_cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 	return ret;
@@ -1691,6 +1764,9 @@ static void asus_remove(struct hid_device *hdev)
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->kbd_led_cdev.brightness_set)
+		led_classdev_unregister(&drvdata->kbd_led_cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 }
@@ -1813,6 +1889,10 @@ static const struct hid_device_id asus_devices[] = {
 	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD),
 	  I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION },
+	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
+		USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_A14_KEYBOARD),
+	  I2C_KEYBOARD_QUIRKS | QUIRK_USE_KBD_BACKLIGHT | QUIRK_KBD_REPORT_SIZE |
+	  QUIRK_KBD_OOBE},
 	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD), I2C_TOUCHPAD_QUIRKS },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 61c1c6673de1..fc6d93338fec 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -222,6 +222,7 @@
 #define USB_DEVICE_ID_ASUSTEK_T304_KEYBOARD	0x184a
 #define USB_DEVICE_ID_ASUSTEK_I2C_KEYBOARD	0x8585
 #define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD	0x4b42
+#define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_A14_KEYBOARD	0x0220
 #define USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD	0x0101
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1 0x1854
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD2 0x1837
-- 
2.53.0

