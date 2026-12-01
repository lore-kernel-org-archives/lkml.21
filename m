Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090998;
	b=Tqplj8WsJk+FOG1LcungGvtRZl+yeh58e79DB4FDz7KMzfYq/GFiGUVtWonsNk5JK5Rv
	 iKnHRrrx/c5Zdl6GGhnxokxBrfXOE1lc2jhIBL/7uuuJTZbbZDgnMmTXE2E4s79ecU73T
	 VV4SSWqtmxvgg8JEjNjvxYWjUFOExwY0N4NE/sz6oyTkP2Arr1I9zBgwm4953JiHVsg4/
	 kkKw+hT8ct4bkK/YJOp3Sf7sLpWZtBLyXEOQGY5yWUjqPfL8Qjo0b75golKy/9nMNSH7Z
	 3tMB29QfAynJWMgjxk12/mZGvAJHTIE4PCseTBPguc/Yz38OgblcQkCySpSwFYuHGqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t7Kbq6ssBhkjk2Y3gi158wXIGPZCrEXFEyC0hEXCRRI=;
	b=V4lIKzLWmSkhgjZlG2/CZ3CCNHaYmbtQ3/ZNHEkLPVuD7cyLA/lGPMa/SrgnghUClPfu
	 purD4I4plrd6Jl31/i78pHPpFlxMFgeOlnq1Z8k0RfDNTZ6H/M0MHIImk1xzODxBNScIq
	 S90Inns60Gr73fNck9FkcMmohV9B05NSke9g7sqwXOIbqswGIbneqvr8a8HqB+9sCyxLp
	 Lm6fT67ybersPUPvRMuTmAmcsEunNhiAbz18lLSUwXSqZcRHxXAT2+XKQZeLwfHKZ6PbI
	 30IGJKLRWZFPaqrhJONmavckgLtQvruxEXkja/hcuMSLSYwK0G0Dv00juaJaIjJMLjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woNibphG;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B230606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B230606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woNibphG
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso5540318a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090998; x=1796695798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t7Kbq6ssBhkjk2Y3gi158wXIGPZCrEXFEyC0hEXCRRI=;
        b=woNibphGLYGPefn/T9RTcinpNOsSOyVtMuYuYI0akEgksX8VHm7o1kJGmolNnQpNqC
         fvh5JMjv1jAt0mACESpL7r37rdq/1oDOIOis3IU1kKo42W5tBh2pDXhpS9obeUJmPMYA
         bebIyH4BbQ34h+MXCNiZz0wmD48LBTBZEXXA8edHlflsTeZ9x9PTBJONCaLKUEOuVqxj
         c2GzfkuvmO55FbvVWJ22UC1LGdAdcxMMpYb4j+yyxhNQ0PRz7LBlqpQJgA59WncdoBjb
         zc3auVVlsQKVkZyy3ovzYKMfN+mFVrVdC9ri4SaWuH2sKmlQ0TUF2dIOOchzWtiOsF+G
         OSVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090998; x=1796695798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t7Kbq6ssBhkjk2Y3gi158wXIGPZCrEXFEyC0hEXCRRI=;
        b=MSE+pLAYPzvq+95fyo4n5M7o820dRKJ1GpsZACpY1syuU5bx/BfZHfroYQM9gYeC61
         /iUMGhiP0eElGCkSvGNvkahch1oKgMNmu96otDnM6Gn5OmMucp7lUSY+eAErx+lUT7Og
         ZJvi8ANFW1/1mn+y6eMSEVCqvemPku0tsLUkVRFojiO6lRgKiZvlEXNLXLqpG5XFQNnE
         RXXUUFLm5eCLIWX1f+uKvjDQQOZ2soIM/FW1ITTOKjSPUw9VttBvn2TT21Vne3H46dEw
         WRkPGkO4Ksp4JGW0tWxn6z5WM46HxeptIj5RQhWtVUSzPVbASvnuE/zHPH+ZonrYb26q
         P/Mg==
X-Gm-Message-State: APuU4Z+/1E73Z7zr+FbpzzGX8bYVMhy3VUEj7popah7TzLdrzxmkx/t3
	RWLbBlwEcazB5ns6DS+bwScCwWkIXZfEEZCA5OJrlkL5LCSVDXUVerLqO6Jo9UXqZ7Q=
X-Gm-Gg: AZFdTZf6tvH4C5Db5DGhoTdrMuZC87uOeBtTxv427iWCEPV4v08+Jf4LgotPPb4nGG7
	yatLJKCHDjfAo1PRTSEf8lnfiWZsrVu+gvd93fW6Q1mrwKR4OAjS7sx2r2PLrWnaCpHGwyK2fJS
	HUvK6qCeekoJQW026I5ZHVFSPLJG4rvokv55xBeZ9RoxOJWPFcaos3i5FMexZc7R37muZngfxqZ
	uWaM8Dxi1TZECvJA/pj4P6NwT+RU1SBV3oUwNUKA1Bl3wu5EdvbQLc9JRj7caIFKBGAW0XCzTbm
	G2pK2syvNaNWmCRxbP5tpg5xeIVtGRc5oh1dCblSwlaQKz6DxIsQJ1l87gQuY3szBPPxGPCU0q+
	Uxk21B2pLxXhPM6aCZMHHxtQFd777knxw/c2o+Qym5iyWkqGPjpCtMYxOVPNVBo9HbnvVvPVf+i
	i7XRoCrzMvT4KqSEteTzY7Ugvdn1OY8GrN/Ezbu7+tJFM797eObJE3fOJGrh6yJuWko58f/Y8ai
	z/4kIH9lrVUhbK8kY2r6Q8PJ6/uDLblihCa3uHOYw+upNbtUraj8JS5ZibomQ+d/bdJMgKOzbPU
	BVoP6jJNKvviQVOTenWcnZnrZAIJXYukzZJVPWeR0Z2D4unui2BICm6lZcP92/wMKVhleleDyhk
	8QF+JBoQ201NUwEJn8hqDeuibcolG0H+uDs2EWpmYxzm1nbLurEa3jUyn8smotkxH0as=
X-Received: by 2002:a17:90b:134e:b0:3ac:9a5e:9ce7 with SMTP id 98e67ed59e1d1-3b41c96764dmr36913922a91.49.1796090997698;
        Mon, 30 Nov 2026 18:09:57 -0800 (PST)
Received: from sanjays-pc.govzhome.govindz.co.nz ([139.180.95.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a34asm54705463a91.3.2026.11.30.18.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:09:57 -0800 (PST)
From: Sanjay Govind <sanjay.govind9@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Sanjay Govind <sanjay.govind9@gmail.com>
Subject: [PATCH 3/4] HID: sony: add support for the PDP and MadCatz Rock Band 4 PS4 drums
Date: Tue,  1 Dec 2026 15:09:22 +1300
Message-ID: <20261201020922.3552247-5-sanjay.govind9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201020922.3552247-2-sanjay.govind9@gmail.com>
References: <20261201020922.3552247-2-sanjay.govind9@gmail.com>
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

The PDP (0e6f:0174) and MadCatz (0738:8262) Rock Band 4 drum kits for
PS4 connect over Bluetooth. They send input report 0x01 with the same
layout as the PS4 mode of the Stage Tour drum kit over USB.

Add them using the existing Rock Band 4 drum support. As the length of
their reports is not known to match the 64 bytes sent over USB, only
check that a report is long enough to contain the pad and cymbal
velocities instead of checking for an exact length.

Signed-off-by: Sanjay Govind <sanjay.govind9@gmail.com>
---

Notes:
    IDs and report layout from the PlasticBand PS4 4-lane drums
    documentation:
    https://github.com/TheNathannator/PlasticBand/blob/main/Docs/Instruments/4-Lane%20Drums/PS4.md
    Santroller's Bluetooth host (src/devices/bt/host/ds4_host.cpp) handles
    these kits as third-party DS4 devices and uses their 0x01 reports with
    the USB layout; it does not check the report length, so the length
    check only requires the bytes that are read.
    
    Built hid-sony.ko with W=1 against the 7.3.6 headers, no warnings;
    checkpatch clean. Not tested on hardware.
    
    The patch and changelog were written with the help of an AI coding
    assistant (Claude Opus 5.5).

 drivers/hid/hid-ids.h    |  2 ++
 drivers/hid/hid-quirks.c |  2 ++
 drivers/hid/hid-sony.c   | 18 ++++++++++++++----
 3 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index ae543eb43a6b..08cb8e54770d 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1184,6 +1184,7 @@
 
 #define USB_VENDOR_ID_PDP	0x0e6F
 #define USB_DEVICE_ID_PDP_PS4_JAGUAR	0x0173
+#define USB_DEVICE_ID_PDP_PS4_DRUMS	0x0174
 #define USB_DEVICE_ID_PDP_PS4_RIFFMASTER	0x024a
 #define USB_DEVICE_ID_PDP_PS5_RIFFMASTER	0x0249
 #define USB_DEVICE_ID_PDP_SWITCH_AFTERGLOW	0x018c
@@ -1688,6 +1689,7 @@
 
 #define USB_VENDOR_ID_MADCATZ	0x0738
 #define USB_DEVICE_ID_MADCATZ_PS4_STRATOCASTER	0x8261
+#define USB_DEVICE_ID_MADCATZ_PS4_DRUMS	0x8262
 
 #define USB_VENDOR_ID_MULTIPLE_1781	0x1781
 #define USB_DEVICE_ID_RAPHNET_4NES4SNES_OLD	0x0a9d
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 1ee79d77c917..ed25d9539bc8 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -725,7 +725,9 @@ static const struct hid_device_id hid_have_special_driver[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HARMONIX, USB_DEVICE_ID_HARMONIX_WII_RB3_MUSTANG_GUITAR) },
 	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_LOGITECH, USB_DEVICE_ID_LOGITECH_HARMONY_PS3) },
 	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_MADCATZ, USB_DEVICE_ID_MADCATZ_PS4_STRATOCASTER) },
+	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_MADCATZ, USB_DEVICE_ID_MADCATZ_PS4_DRUMS) },
 	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_PDP, USB_DEVICE_ID_PDP_PS4_JAGUAR) },
+	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_PDP, USB_DEVICE_ID_PDP_PS4_DRUMS) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_PDP, USB_DEVICE_ID_PDP_PS4_RIFFMASTER) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_PDP, USB_DEVICE_ID_PDP_PS5_RIFFMASTER) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE, USB_DEVICE_ID_REDOCTANE_GUITAR_DONGLE) },
diff --git a/drivers/hid/hid-sony.c b/drivers/hid/hid-sony.c
index 8f95df362850..4e68eb11c418 100644
--- a/drivers/hid/hid-sony.c
+++ b/drivers/hid/hid-sony.c
@@ -73,6 +73,7 @@
 #define DJH_TURNTABLE             BIT(22)
 #define RB4_DRUMS_PS4_USB         BIT(23)
 #define RB4_DRUMS_PS5             BIT(24)
+#define RB4_DRUMS_PS4_BT          BIT(25)
 
 #define SIXAXIS_CONTROLLER (SIXAXIS_CONTROLLER_USB | SIXAXIS_CONTROLLER_BT)
 #define MOTION_CONTROLLER (MOTION_CONTROLLER_USB | MOTION_CONTROLLER_BT)
@@ -86,7 +87,7 @@
 #define SONY_BT_DEVICE (SIXAXIS_CONTROLLER_BT | MOTION_CONTROLLER_BT | NAVIGATION_CONTROLLER_BT)
 #define NSG_MRXU_REMOTE (NSG_MR5U_REMOTE_BT | NSG_MR7U_REMOTE_BT)
 #define RB4_GUITAR_PS4 (RB4_GUITAR_PS4_USB | RB4_GUITAR_PS4_BT)
-#define RB4_DRUMS_PS4 (RB4_DRUMS_PS4_USB)
+#define RB4_DRUMS_PS4 (RB4_DRUMS_PS4_USB | RB4_DRUMS_PS4_BT)
 #define RB4_DRUMS (RB4_DRUMS_PS4 | RB4_DRUMS_PS5)
 
 #define MAX_LEDS 4
@@ -1239,9 +1240,6 @@ static int rb4_drums_raw_event(struct sony_sc *sc, u8 *rd, int size)
 	u8 hat;
 	int i;
 
-	if (unlikely(size != 64 || rd[0] != 0x01))
-		return 0;
-
 	if (sc->quirks & RB4_DRUMS_PS5) {
 		hat_offset = 8;
 		velocity_offset = 40;
@@ -1250,6 +1248,14 @@ static int rb4_drums_raw_event(struct sony_sc *sc, u8 *rd, int size)
 		velocity_offset = 43;
 	}
 
+	/*
+	 * Bluetooth kits use the USB report layout, but the report length is
+	 * not known to match, so only check that the velocities are there.
+	 */
+	if (unlikely(rd[0] != 0x01 ||
+		     size < velocity_offset + ARRAY_SIZE(rb4_drums_velocity_absmap)))
+		return 0;
+
 	/* 0 is up, counting clockwise in steps of 45 degrees, 8 is centered */
 	hat = rd[hat_offset] & 0x0f;
 	input_report_key(input, BTN_DPAD_UP, hat == 7 || hat <= 1);
@@ -2726,6 +2732,10 @@ static const struct hid_device_id sony_devices[] = {
 	/* Rock Band 4 PS4 drums */
 	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS4_STAGE_TOUR),
 		.driver_data = RB4_DRUMS_PS4_USB | INSTRUMENT },
+	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_PDP, USB_DEVICE_ID_PDP_PS4_DRUMS),
+		.driver_data = RB4_DRUMS_PS4_BT | INSTRUMENT },
+	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_MADCATZ, USB_DEVICE_ID_MADCATZ_PS4_DRUMS),
+		.driver_data = RB4_DRUMS_PS4_BT | INSTRUMENT },
 	/* Rock Band 4 PS5 drums */
 	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS5_STAGE_TOUR),
 		.driver_data = RB4_DRUMS_PS5 | INSTRUMENT },
-- 
2.56.1

