Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008125;
	b=c+zyf7DEsIbFxMH87Y70nrjrXd1lR4aQ1XwOCmyDtP7JOR2URKt69vcKysyffZdtjaF9
	 29Wx+0YpJHeKxrfcD9wvyr6Q3Grfxap1GvqzJkG1xzhWgBdEr2Ip1g4UcthaJnaXoXjXz
	 Lu/UsySgiZPj6wcw+yDKJUevniYYacVa6mCIqVymd9DjUnbDIHo3ZWhOYuEcFkeULWqrJ
	 gVTSMkfdPZ8+nqgEEuWNpb8kVry6iNYviy0wbBTVX6mI2/qEqcBsr8q4KYddDL5bXBjQv
	 a4Wg7gpyFttoxjc5Ezp1GLJZyBuhSaBrLwjwNBhWWuAHhEbDYfZHTEzRMAToAp/YlCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y+6ZJYb13zxa98LeZJS3sd4LDK4bylzB4m5Kr4istUc=;
	b=1rGqCUXx9SBvVPUJXhqIiVsg9yj14fnyo6fAgTGYfUtIRYQQn7ZmSWM2XH63TwlbbK8/
	 TCUnYfjGFF2IjBRWi6/eiqoUp06hsX1a965wSwBz0E243eL182shrNqUKcxYbpL4DyqsC
	 dXoVyZPgslN3aZihYHRec8F+aUrKlPx1uENWaEbqHQ3W1Wb8Ota4qbOlZX0VV2M/R0D7z
	 ntW7NDSvj47Fu7p7L6gX09wUdlVUACoCbxGu3QPBvt8DWlYJ++8+mwjvTrpx7/RD/9gE+
	 T+G79iA8yiAQQbhpvuTOdn2Ln6+1H4hGAGHYMKT3ADpEXmV9eAZef7fUNU78bPdtHdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Itydy/fL";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8D0606A69F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A8D0606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Itydy/fL
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386d1859e1cso4172380eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008122; x=1796612922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y+6ZJYb13zxa98LeZJS3sd4LDK4bylzB4m5Kr4istUc=;
        b=Itydy/fLnDLJn+73xubR9OoaU7VhGovnTvXAQxnveEbFpuDGUI5kMIsXEwqCC6zl35
         GGZo9EXgJlU/aef4Z92JrWQUR4kHqLSCCo0KbkScc0hBb+d3feh5PzrQ4ARWnPP6QNpr
         qQt+I+KLTPNukaYy0VpGbx4I9xwW/HavKh4w77Cb8GxbUbRnWWalsbKNYZQ7IetYI09p
         lOLWBL/F7dwbXwtLk3xxvw4cmNvAFnA7ZfqtT2xP62Yf3uIxoUqt1emjMIGhbmriL1BE
         PTuWfeeY/sINdNWBrDobP9X4rL6jzLUvC3gJkyHcdUBfUOOsTxbOD7u4YI9txUtCvFCe
         Uk8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008122; x=1796612922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+6ZJYb13zxa98LeZJS3sd4LDK4bylzB4m5Kr4istUc=;
        b=1v9ZT2TUinSivIV+xQQLf4BPsCM7xDBpJVRK3I6SGFhe/C6hqAOPmBGMuTtwQJV4TQ
         w1eLbGMkOL7VBhobGKlXJVB4NPobQiSEj/ZSKrRok3/APtLa2tghiz4HE1KHRo+kj7ki
         ORndS926nwcu0rRd41Rd9voXUEqCBr7CY3QgtcTTehpFFXJupMZXHwjXr70NFd+rLtBQ
         NX5Qarj8g9LWJlhh1e38P7bkvYeGreZe/wxcxbIfRNw8m/HOL6vlH4PkFwgssPtTWm5V
         WrSdyhBIcGM0Ox/S4ORq7RXzFyVml0vyR6FhFlKpIGzOEEvrdgiFDFjVNUoB7/dGUv1X
         39qg==
X-Forwarded-Encrypted: i=1; AL+hErH7HA+1Eq/DdmW6Ql27VEbEvOty13OgXFDIaA/r3x7BThM7varxpDGoZy5Vk2hO814Q3FqsP1H0uT5ZoMU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9j4jsoDcFflFl7zixB3MdS0FllF4pY49hHb6TNudQdonKTMoVX
	o+M8eri7YkwLS5YyquAky/jG4ak26uq3SI0bRzNQH5SoDDZ3CfZUc5QRYsXp3iGW
X-Gm-Gg: AZFdTZefh/rD+U9w57SsNMNX4wEumJz4kgrxhCtQkUnVRQCkdVnYa0qHV5O97khqO0t
	PyVUwr3VNQ3tK1c2hcF6v1kyKhB4YC2PTZLyffZiG4EUH0o5ElB3RLQUXLu9SgQlxYU0TCLkR7S
	uEn8oOtoBGjjKyAV3j+QTDTNWHofv5qhu5jVzvN7SQHuK8dNTX7kR/B2NXaov1P330b0IKLY0xz
	0OucyfBUkchQdfqiBgtatvVGeN5ze1VaiKDuD5llAUl2TJK/cUehAESLU5SiyaBei3FFrSsezGa
	b2nUlHLbb+MTr/7MYq27tste9f9nIfc3i9IInczbzlkkM7ZOPvKGrTp/JzTTxakfjIGFW0CufXm
	b1jT7bTxBGfB08WxRYERWkFjDYW8YmDSzehiLuV76J54ymMQBNlc3evhA3ZAlECZ02gbKixrRrE
	Z4VczaaMFkXKL/gy5RbRHWXqaPG1Urg1R5fWUZrgMi6Fc5o0yJI/3roFf1cHG1Z0gIMmd4pQcTb
	/FXdxOILuUFSr9J2QLV6q6w65AZKKQ7O3YRaqi4wSK9RzFw84ZyEqqXF+9YcsFFoviTD1AezV7/
	TwqRki5tRhg5Wsw1acljarjdbkwt04nfmxtAyaOWkqVQQyWIlM/+1NFRm/PUm8EPwxfgGlktGMv
	OVWS76NYXSX2Z24d1mgRzpryhBmuj
X-Received: by 2002:a05:7300:51d4:b0:384:fef7:5876 with SMTP id 5a478bee46e88-384fef75c78mr35648908eec.24.1796008122034;
        Sun, 29 Nov 2026 19:08:42 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm115317918eec.10.2026.11.29.19.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:08:41 -0800 (PST)
From: Roy <rongh7426@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Roy <rongh7426@gmail.com>
Subject: [PATCH] HID: multitouch: Add report ID mismatch quirk for Hotlotus touchscreen
Date: Mon, 30 Nov 2026 11:08:38 +0800
Message-ID: <20261130030838.822718-1-rongh7426@gmail.com>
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

Tested on a Raspberry Pi 5 by rebinding the device: the message is gone,
the quirks only gain MT_QUIRK_IGNORE_FEATURE_ID_MISMATCH and the input
device has the same capabilities.

This patch was written with the help of an AI coding assistant (Claude).
I tested it on hardware and reviewed the change.

Signed-off-by: Roy <rongh7426@gmail.com>
---
 drivers/hid/hid-ids.h        |  3 +++
 drivers/hid/hid-multitouch.c | 16 ++++++++++++++++
 2 files changed, 19 insertions(+)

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
index 3afca07..de0d76a 100644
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
@@ -2495,6 +2505,12 @@ static const struct hid_device_id mt_devices[] = {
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

