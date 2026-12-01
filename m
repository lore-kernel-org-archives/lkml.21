Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162806;
	b=aXOmijjXee20zcsN//hN2BvENNl0CeIlZaPkKUC1PJ67MXEinRD3nd1TL/tGrbtNODHY
	 xH0/dRYnSe3PIIXOSulRPaNGw0WdLNADKFISQU7SbYlhm9oOITf/n4IwFHrs9qPTIiZ9u
	 9X1u3KcgXLLsjbkI4FLlkr+AsYrvArY4TwZiEzF+Flnncu8PnlL4FY6UXpJ2+4Xvftr2K
	 GqLk8cjZU3alclWNxfJjqRPkknwyRLliewYWpPhsx0ifB12GSAoqm8HI2aKb/KmQTP/Ia
	 FBl86YKzqK3PdTma/hxfKvfmUNlBECTe7R+xsd4pU82ooRtsrAw+1pE1OneEdDpV7Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IPA9UNa6nWuow+WG55CfOxd4Fs2i3oAGDhFIg780bzU=;
	b=MtgSm9rDFLWP0ipJuocROfMqHrxHE3UP4SZL/Sx0QoD0FthKvrpsJz2+8NddwbqonJmJ
	 K7b3hzP927bwX8tp1TRGjehSdPm5bE/AXcJc4AKYei99OnoG5pV2r0aHXXAPpYKn15aZi
	 KaOl0W5V5Zbqos/2Q2tmRv5USj8S01hNOHEczpm44UMxjdb5uR65h4kEvV3W8fsrUqBlR
	 I/kCqEm6ilWZZlp1teiwQhmymnzFrhUsxHCYsj7x/1py3PZpKVyhYYi8EOM4XtzZxQEsw
	 t/mEvbkvr+OdYg14n3YMx4r6ix75CzDGOpZyjS7vbLtoBRKWpAyUlY3SVUxoQwj8Q8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EEJlx/zH";
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F681606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F681606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEJlx/zH
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so119169611fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162804; x=1796767604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IPA9UNa6nWuow+WG55CfOxd4Fs2i3oAGDhFIg780bzU=;
        b=EEJlx/zHX8RTR2iHT4mkUH1V4XQzLLxj0WFccCih3rKjiYS1NDLqi7LrG9EVrTRWSs
         lCJQEHXLoTn+VsV66ISqOjp7jQSw2bNgIEjwtBs5bY9QP+MFCyK9OUvmzgvSYKMn+zMe
         Flx8dRg5z1bBSdA6bcHPWcLJj7qf33Dd/jZ71LRFPD/0hCXmeBItRAy7hLkKI//06u1z
         IVsniOdaC7tf/guDscDF6Ya9OHhhc4OoAn5eMwbvVOK/9e0qDOJMe0KF36+wsa89/f3i
         DlHo+904kA/frdBOdMnRRYUtwhHyK9bYrAk1MY/qhArq7VwvzkmfjaD1jRhWW0qi8NNV
         LIYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162804; x=1796767604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPA9UNa6nWuow+WG55CfOxd4Fs2i3oAGDhFIg780bzU=;
        b=Vi4s2Um5l/t/PSn4tK2Z/BkxEKvk7+SejHBev0rLCDodhjnXHVIv/e0zhK5dVls4TH
         L8BkydTssG9djPjZXg4aC8975ZVcuhNY86gfLkacZRHNoQiSTRdETrcPNY/zwXTKpO0g
         mjN0AeYvnDaqlNThXWS1V48pdEtVN8huo0LmGyjbKOj1XxL6ENC3MaWFcNSaKJuS+BeA
         /oJOF3tHtYXqTax6x4ym/XOwhhPhw+W0U4/sRrg53bppvze4ubQ/AjjlZwyzyHkcQt83
         BmFvj0YEdBSp8dwa1ADn6qR2mF4D3CvSiJeTjNps2pOVCMZtV0PAsN6sPfWMWBW+anhc
         iLjw==
X-Gm-Message-State: APuU4Z9xzhQKhC3SwolZRApRMfGdkq2QNAqfZW4UeCMXSEpDZn00CmmJ
	IiqJ6+Ah0/2UJcqbBINyQuONnlNUoh7MbxDXIKgm0tgAE732DxOamUz8lBBhOskrW+E=
X-Gm-Gg: AZFdTZcAhAhNshrc059ASH3aRqDLIlLoFncXI5Cc2BrTpYqg8gkk12P1H2n7vkyQiU9
	IEqcZH0jMLLoCJ+tszXFZlJYWuCl8aF3n5eAsw3qjiugIjlegKpuJU3Vclas3Y9zo6Dh2GLOxwS
	sidKmskUufqOyCDEfbfbA7CkgAI3u5Ekq1taFQkJ3R9NBBVpyq6UjjdGGbTsBz6gcCM0LtydmQ1
	YLBO98oxk3sgsL9FkAVDVTn43urgHikubTIlg4Avns75SYo1iQSrJg6CtJdQS6mtIP4P5a+qpsL
	NVt0AkWQlFO995pcWKJbjQL+ckjFb5QguzFs08udscoQoqthD7ETXghViA7qJ9c22sgOBq8YoHq
	EBi7wuo74ANO/+dLH5W1VLz3rzZ/oATBbqY68DmU6gvAmfAcfvJNG9bgC+biKl7dT08JwWKTlEK
	FG4gYdaiuFVIeZt4c5r7H6mGqMGEhQnXjvNFSpoHo+ifeWR6noO7bucRd8XgYv0NrJMrdhkn8Bf
	fEMEQQBwsR1ogSZAYXoGwLTqUGP1sM6dW0coekgcNZSSnO4OCdVhHqgsQfAU3IHLMgFPBo5PNl3
	ppRnKBPvuJnMzpgcpXRT0JdLChu6Z/R4guzQnW3iu+kqUEdOUkXI3SN6
X-Received: by 2002:a05:6512:3f03:b0:5bf:b8f7:656f with SMTP id 2adb3069b0e04-5c1bc7cfa32mr13027681e87.16.1796162804154;
        Tue, 01 Dec 2026 14:06:44 -0800 (PST)
Received: from fargo (0x573d5d96.static.cust.fastspeed.dk. [87.61.93.150])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050ff30sm93363111fa.18.2026.12.01.14.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:06:43 -0800 (PST)
From: "Jesper B. Christensen" <jaytersen@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: linux-input@vger.kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	"Jesper B. Christensen" <jaytersen@gmail.com>
Subject: [PATCH v4] HID: asus: support the Zenbook A14 (UX3407RA) keyboard backlight
Date: Tue,  1 Dec 2026 23:06:08 +0100
Message-ID: <20261201220636.11053-1-jaytersen@gmail.com>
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
 drivers/hid/hid-asus.c | 78 ++++++++++++++++++++++++++++++++++++++----
 drivers/hid/hid-ids.h  |  1 +
 2 files changed, 73 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index f8339740b9ba..d4eec9badf56 100644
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
+#define QUIRK_KBD_REPORT_SIZE		BIT(16)
+#define QUIRK_KBD_OOBE			BIT(17)
 
 #define I2C_KEYBOARD_QUIRKS			(QUIRK_FIX_NOTEBOOK_REPORT | \
 						 QUIRK_NO_INIT_REPORTS | \
@@ -176,6 +179,7 @@ struct asus_drvdata {
 	bool battery_in_query;
 	unsigned long battery_next_query;
 	struct asus_hid_listener listener;
+	struct led_classdev kbd_led_cdev;
 	bool fn_lock;
 	struct asus_xgm_led *xgm_led;
 };
@@ -585,10 +589,19 @@ static int asus_raw_event(struct hid_device *hdev,
 static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t buf_size)
 {
 	int ret;
-	u8 *dmabuf __free(kfree) = kmemdup(buf, buf_size, GFP_KERNEL);
+	size_t alloc_size = buf_size;
+	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
+
+	if (drvdata->quirks & QUIRK_KBD_REPORT_SIZE)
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
@@ -598,8 +611,8 @@ static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t bu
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
@@ -706,7 +719,7 @@ static void asus_kbd_set_fn_lock(struct hid_device *hdev, bool enabled)
 		hid_err(hdev, "Asus failed to set fn lock: %d\n", ret);
 }
 
-static void asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
+static int asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
 {
 	const u8 buf[FEATURE_KBD_REPORT_SIZE] = {
 		FEATURE_KBD_REPORT_ID, 0xba, 0xc5, 0xc4, brightness
@@ -716,6 +729,20 @@ static void asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
 	ret = asus_kbd_set_report(hdev, buf, sizeof(buf));
 	if (ret < 0)
 		hid_err(hdev, "Asus failed to set keyboard backlight: %d\n", ret);
+
+	return (ret < 0) ? ret : 0;
+}
+
+static int asus_kbd_set_brightness_cdev(struct led_classdev *led_cdev,
+				    enum led_brightness brightness)
+{
+	struct asus_drvdata *drvdata = container_of(led_cdev, struct asus_drvdata, kbd_led_cdev);
+	u8 level = (u8)brightness;
+
+	if (level > EC_KBD_MAX_BACKLIGHT)
+		level = EC_KBD_MAX_BACKLIGHT;
+
+	return asus_kbd_set_brightness(drvdata->hdev, level);
 }
 
 static void asus_kbd_wmi_fan(struct hid_device *hdev, struct hid_raw_event_data *data)
@@ -996,7 +1023,7 @@ static int asus_kbd_register_leds(struct hid_device *hdev)
 	if (!(kbd_func & SUPPORT_KBD_BACKLIGHT))
 		return -ENODEV;
 
-	if (dmi_match(DMI_PRODUCT_FAMILY, "ProArt P16")) {
+	if (drvdata->quirks & QUIRK_KBD_OOBE) {
 		ret = asus_kbd_disable_oobe(hdev);
 		if (ret < 0)
 			return ret;
@@ -1012,10 +1039,36 @@ static int asus_kbd_register_leds(struct hid_device *hdev)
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
+		drvdata->kbd_led_cdev.brightness = 1;
+		drvdata->kbd_led_cdev.brightness_set_blocking = asus_kbd_set_brightness_cdev;
+		drvdata->kbd_led_cdev.max_brightness = EC_KBD_MAX_BACKLIGHT;
+		drvdata->kbd_led_cdev.flags = LED_CORE_SUSPENDRESUME;
+
+		ret = asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev,
+			drvdata->kbd_led_cdev.brightness);
+		if (ret < 0) {
+			hid_err(hdev, "Unable to set kbd brightness led: %d\n", ret);
+			drvdata->kbd_led_cdev.brightness_set_blocking = NULL;
+			return ret;
+		}
+
+		ret = led_classdev_register(&hdev->dev, &drvdata->kbd_led_cdev);
+		if (ret < 0) {
+			hid_err(hdev, "Unable to register kbd brightness led: %d\n", ret);
+			drvdata->kbd_led_cdev.brightness_set_blocking = NULL;
+		}
+	}
+
 	return ret;
 }
 
@@ -1636,6 +1689,9 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		}
 	}
 
+	if (dmi_match(DMI_PRODUCT_FAMILY, "ProArt P16"))
+		drvdata->quirks |= QUIRK_KBD_OOBE;
+
 	/* Laptops keyboard backlight is always at 0x5a */
 	if (is_vendor && (drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT) &&
 	    (asus_has_report_id(hdev, FEATURE_KBD_REPORT_ID)) &&
@@ -1676,6 +1732,9 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->kbd_led_cdev.brightness_set_blocking)
+		led_classdev_unregister(&drvdata->kbd_led_cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 	return ret;
@@ -1691,6 +1750,9 @@ static void asus_remove(struct hid_device *hdev)
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->kbd_led_cdev.brightness_set_blocking)
+		led_classdev_unregister(&drvdata->kbd_led_cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 }
@@ -1813,6 +1875,10 @@ static const struct hid_device_id asus_devices[] = {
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

