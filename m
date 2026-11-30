Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019765;
	b=WVuyvm49mF78GrCqA9+glZ4yYrhCOy0aBGPHtQlgnngUeMi38YQsJ7vg4fN8QhzU4Gdd
	 wqXRX+H9hK0F9bQ03OPDlwggfx0Ua+ByenSuRQXj3M0tHQkvgvU/IpcIr1KKbGUCiN6TK
	 LpJatsVbonrqds+feeIQ32cjz23RxzD949yYsJ/XcE1R4R9s6VgAkABQFu4Hv5/dM8TjM
	 1kncUgtak0OPHMwfyx56kPHdle/g3R7LhKnPi0B32AlcionwNK1J7WlMqEjwrr97NHW8M
	 2nVREKuQbKwXSL4j2jS4kR6ZE1JHSOBboYxTSzkgtHfAt/SSSGdGS5KeGaqNMhwfsDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yR7FebbHrkXDf4WIFR4oFvDUn2J6n44s7jWk7zIxaFk=;
	b=dkOCIwNVmbLBz9WIeLmUDurLTBeHOalBUKe9+gLAmJ5+ajBZorIgIo6rQY4r6pG0aCZa
	 1iYUcITVYy478Nemug+tPe5PtRgmt16rgNEJ7dom8LxZsXfahbmkgcjeORNz9h81S1x3X
	 1TlVcs+Xh8jWf2acK7xETGr9C2i8fFgg5gFwWcHdVX8kg246UWOV8buURHUgebheqk7LV
	 Rmh6jVJB1al+UUp1ntxUE9quwgrNc9ZyhwcxMvBZBR/mqK2WXCo7/YKhKAgk0OfbvTEQS
	 PJ6orgRoc0rcN2mStW3fAE8A4t2XYptZ+6mMQrDxuX2sBVbU4A7/bTgUwR1hkHSNbDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vO7F+Jsx;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB172606A334
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB172606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vO7F+Jsx
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso4089238a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019764; x=1796624564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yR7FebbHrkXDf4WIFR4oFvDUn2J6n44s7jWk7zIxaFk=;
        b=vO7F+Jsx0JhYFf5RFvzDy0xqfuI1mVfxBMuC0hyxxxYXhlOT3oNdU/iCUgBsnuTNWC
         +ijCBPwKUjzH6OIZ7G54cdSgzRHt+RjnrKAOpgekaeCz5oOhgFhwDZgF7oYrsE5M7w+4
         xRIRW/NnrQJh3hwEoHo88YfxpXCba+tOCAl6hpbH4i35EeAH5C44RI0B5I2Dk8bZeqmQ
         emgK5YTIpBgEhL5xxsK5J6i5auunabm5QUHiIEfj5AHRTh+KVa977QpkaY0qc6OhP1TM
         KE/ck/IEhsR26SJmwyFJfGHSV3bUtMJYqZIJDtmVBwFQv8cQ+J/yGfid9NW6mFkBSBSl
         GpFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019764; x=1796624564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yR7FebbHrkXDf4WIFR4oFvDUn2J6n44s7jWk7zIxaFk=;
        b=cqYbXYDe021m0zWFwXXqNYwrazyaNAm3o7fmX4xwlNcBfS609ZCjZODK+xuCK86Pzy
         EYFXlIAp+7miIwoQ3qAo4rr5LxNVW9rTIekHssD/Ip1bBypNtu+/jdTkB7PHduDyGbFl
         iFkYxEa3nHU4QmrIrLHLK50AHA6wS7/ZBSzh020v7rOVPzGZ21FNALEjAszV9Jl0FP/V
         i3ZmHlKoxRIUy/KLGGMbDx8fWh/VU16rp0y2ywx0tdGpTReNyxmDbNYE/Od9ZIscuaOi
         4Ay5XmBGYksmyC08Q6+F8fDYFtX+bbJPW9mG1yUvlKGWu3NHiKNRTymvQweMHJ0IhM0o
         fKYw==
X-Forwarded-Encrypted: i=1; AL+hErHP+haxVGfaxmD3JUz+rfSoT47BpISgJAqqEJREWpykCokKIJsPsGXSH9dgSiT59yWoL8Z5jlMdEKodIYo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wbn3mlhOBKqXNqQieR80PCZ2s9Esj4SxClp5J4i7G3UKBozcJ
	PzRR4Md0XqTzcjW9iubV0QtuYdNqYW/dj7fZ6jfe9g7oBfv1wQKJjA6kii8VnsW5
X-Gm-Gg: AZFdTZeaDz775qjB6HQ6i5qnLGqtWCkqVgxfz/34xpukK6+ek5Ool/c8Vi62MXWAzlG
	7PRItKGLlDBHT+DU+mCIrEpPYXPQ8THPPRGPCZqi/OjjmXZBVt84bQUlmXn17JSDlPqkUNlxtkM
	KQOtYq4Wc2HKuHt8/CrcIKwh2aP8hxw6bWgLA4Qb00RjQGoTbKXzJURR4DghFM12+rS6z3yVXdP
	dAKhWhjFIP4GtmlXWzZLlPDU+gkRHh9uniFgC1QI5Nd/xX3jdSwBlQgXyBUi4XiA8JTCxXT4heV
	5dOxI3Kn92/g1FwYTGh/HYdF++4Nr0gboS7UeAjZrj7wSyuQ95HUwIWPg6aPRGUTVjpz1q+cqVj
	lHgRL/Kq4LxR43qsHoLgY3PBfilMtTIWxEESe4dnns/lTSB5GtrjyoS/amsQ1fWKSHlNQBxydDR
	ES1Gy0sGGpPYXivedjKbxukPrk5G8T2d1q0bg96zyxIlKn7mRpQICCk6NdmxjqBC8S73Fp9LcKB
	rIRLNs+6XZ4UsU45IyZi3fAcFotJuqMAaPn61x9YZ5uOIwR2xtBH6wVlMxNOSdykqtB7/BDAzmn
	Q7DqhzsKqWMN5AbHLU/ykS0NwAaKun9yA+9Xaxr/M3337Pv6ioxClWk/nPzP/3J02x2o8xEQNUQ
	Hjyx2USU=
X-Received: by 2002:a17:90b:2d8a:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3b41c952eefmr32691240a91.41.1796019763921;
        Sun, 29 Nov 2026 22:22:43 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm50524640a91.9.2026.11.29.22.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:22:43 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: multitouch: Add report ID mismatch quirk for Hotlotus touchscreen
Date: Mon, 30 Nov 2026 14:22:40 +0800
Message-ID: <20261130062240.830426-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

The Hotlotus touchscreen (0712:0010, sold with some small HDMI displays)
answers a GET_REPORT for its Win8 certification blob, feature report 3,
with report ID 5 as the first byte. The rest of the buffer is the usual
blob. The driver then logs on every probe:

  hid-multitouch 0003:0712:0010.0001: Returned feature report did not match the request

The device works otherwise. Use the quirk added for the ASUS ROG Z13
Folio, in a Win8 class that keeps the quirks this device gets today.
Add the class to the MT_CLS_WIN_8 checks for Confidence and haptic
touchpads too, so it behaves like MT_CLS_WIN_8 apart from the quirk.

Tested on a Raspberry Pi 5 by rebinding the device: the message is gone,
the quirks only gain MT_QUIRK_IGNORE_FEATURE_ID_MISMATCH and the input
device has the same capabilities.

This patch was written with the help of an AI coding assistant (Claude).
I tested it on hardware and reviewed the change.

Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
Changes in v2:
- Add the new class to the MT_CLS_WIN_8 checks in
  mt_touch_input_mapping() and mt_input_configured(), as the Sashiko
  review bot pointed out. This device has no Confidence usage and is
  not a touchpad, so it behaves the same as with v1; retested on the
  Pi with the same results.
- Use my full name.

v1: https://lore.kernel.org/all/20261130030838.822718-1-rongh7426@gmail.com/

 drivers/hid/hid-ids.h        |  3 +++
 drivers/hid/hid-multitouch.c | 22 ++++++++++++++++++++--
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 91319aa..ec03df9 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -700,6 +700,9 @@
 #define USB_VENDOR_ID_HORI			0x0f0d
 #define USB_DEVICE_ID_HORI_WIRELESS_SWITCH_PAD	0x00f6
 
+#define USB_VENDOR_ID_HOTLOTUS		0x0712
+#define USB_DEVICE_ID_HOTLOTUS_TOUCHSCREEN	0x0010
+
 #define USB_VENDOR_ID_HP		0x03f0
 #define USB_PRODUCT_ID_HP_HYPERX_QUADCAST_2			0x07b4
 #define USB_PRODUCT_ID_HP_ELITE_PRESENTER_MOUSE_464A		0x464a
diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index 3afca07..495f1e3 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -216,6 +216,7 @@ static void mt_post_parse(struct mt_device *td, struct mt_application *app);
 #define MT_CLS_WIN_8_NO_STICKY_FINGERS		0x0017
 #define MT_CLS_WIN_8_FORCE_MULTI_INPUT_NSMU	0x0018
 #define MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE	0x0019
+#define MT_CLS_WIN_8_IGNORE_FEATURE_ID_MISMATCH	0x001a
 
 /* vendor specific classes */
 #define MT_CLS_3M				0x0101
@@ -347,6 +348,15 @@ static const struct mt_class mt_classes[] = {
 			MT_QUIRK_WIN8_PTP_BUTTONS |
 			MT_QUIRK_KEEP_LATENCY_ON_CLOSE,
 		.export_all_inputs = true },
+	{ .name = MT_CLS_WIN_8_IGNORE_FEATURE_ID_MISMATCH,
+		.quirks = MT_QUIRK_ALWAYS_VALID |
+			MT_QUIRK_IGNORE_DUPLICATES |
+			MT_QUIRK_HOVERING |
+			MT_QUIRK_CONTACT_CNT_ACCURATE |
+			MT_QUIRK_STICKY_FINGERS |
+			MT_QUIRK_WIN8_PTP_BUTTONS |
+			MT_QUIRK_IGNORE_FEATURE_ID_MISMATCH,
+		.export_all_inputs = true },
 
 	/*
 	 * vendor specific classes
@@ -894,7 +904,8 @@ static int mt_touch_input_mapping(struct hid_device *hdev, struct hid_input *hi,
 			     cls->name == MT_CLS_WIN_8_FORCE_MULTI_INPUT ||
 			     cls->name == MT_CLS_WIN_8_FORCE_MULTI_INPUT_NSMU ||
 			     cls->name == MT_CLS_WIN_8_DISABLE_WAKEUP ||
-			     cls->name == MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE) &&
+			     cls->name == MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE ||
+			     cls->name == MT_CLS_WIN_8_IGNORE_FEATURE_ID_MISMATCH) &&
 				(field->application == HID_DG_TOUCHPAD ||
 				 field->application == HID_DG_TOUCHSCREEN))
 				app->quirks |= MT_QUIRK_CONFIDENCE;
@@ -1956,7 +1967,8 @@ static int mt_input_configured(struct hid_device *hdev, struct hid_input *hi)
 
 	if (td->is_haptic_touchpad && (td->mtclass.name == MT_CLS_WIN_8 ||
 	    td->mtclass.name == MT_CLS_WIN_8_FORCE_MULTI_INPUT ||
-	    td->mtclass.name == MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE)) {
+	    td->mtclass.name == MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE ||
+	    td->mtclass.name == MT_CLS_WIN_8_IGNORE_FEATURE_ID_MISMATCH)) {
 		if (hid_haptic_input_configured(hdev, td->haptic, hi) == 0)
 			td->is_haptic_touchpad = false;
 	} else {
@@ -2495,6 +2507,12 @@ static const struct hid_device_id mt_devices[] = {
 		HID_DEVICE(BUS_I2C, HID_GROUP_MULTITOUCH_WIN_8,
 			0x35cc, 0x0104) },
 
+	/* Hotlotus touchscreen */
+	{ .driver_data = MT_CLS_WIN_8_IGNORE_FEATURE_ID_MISMATCH,
+		HID_DEVICE(BUS_USB, HID_GROUP_MULTITOUCH_WIN_8,
+			USB_VENDOR_ID_HOTLOTUS,
+			USB_DEVICE_ID_HOTLOTUS_TOUCHSCREEN) },
+
 	/* Ilitek dual touch panel */
 	{  .driver_data = MT_CLS_NSMU,
 		MT_USB_DEVICE(USB_VENDOR_ID_ILITEK,
-- 
2.51.1.windows.1

