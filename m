Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090992;
	b=1kLW3psIb1pxy6RITH0tLo4GqJSF6TUCvbrLE+8K+F5coSazZIXcSPw8g+DMmu4ZRXzl
	 NjR4aIc1fXPvcVKH69zHqV3/7pEsXZ5tD0Op9YtRXjcuZe7921zkZWQL7tipOaQmc284D
	 qPRG/U3dYEyc/LB4kUMOobikbZOPVX5m7E+o3UttAGI4x9myzoJIZjhRrGufQz6/X9EHG
	 jNnm9xZaLUbggEoCJKTD0K69rFyuAJubxWeBmZn8ZIvAx+0KihrisQKpT3G3egSgflRuD
	 oUK9+LcsSZzwQvHys+4Zn7EDucYMeCVWMJQ31q+ZLd0LyP8veZrrSHNFou49YRT4uPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BTpLebPo9oKB9w41JYYpHujBWkDoJFLm/UUL6mC8jLk=;
	b=hIYjRODUB89d1xQB8NZF+Jvc/Gdurh4J9suDopk3t5fa3ZYA0ErX+xBPncN3yQZL7Jbs
	 O6ToZrrZaz2XhiR4HqM2yKjpB6OY1Yn6wsOm4RZhH+Gxr0z9TL4WgwuvqufNkhX76Ho0/
	 BKn/jzCmxPZ658JBnxBHqkY7lO+Ra2sP+LkOxliAOrW+h0lMgnPrvxalrymMXeArFyBdS
	 13udtAaTmrJX3iGjuQNbx0opaJUngUDHJsSGwO5TyoAyh9exmdVk3gotrb9MxPOWrbHq2
	 mMB4ly0C68q+5x/gtQ9jqeNdK5hxhQ9wZjTl3wUQinKOe00wTYQkvqotRrnIHECST2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p56BVygI;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA7E606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA7E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p56BVygI
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so5216570a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090991; x=1796695791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BTpLebPo9oKB9w41JYYpHujBWkDoJFLm/UUL6mC8jLk=;
        b=p56BVygIYJWVLRZfd9GNXgVCY1KUzL5CVCMw+ulrET9HYKi7cQRpqBY8ySghBDELee
         G6RZU+rVBVpZQqr4qjQAXh7Cm7JbhyY+YSRogKKiTzQ71IVr+gF+V9bnGX2uai6FCd8g
         m37wB0C51RohSvagCFs1bM75bZ9CWVlBUhK9Cs+tuL6ZC2dh8ubc7r4m5H2X+d6w4d/n
         m1jyBEPzUqgUYP4kmrMuFlpDpiBpGwteB/ZkqmYsOceS2pkUjiwZHbjyBGV42M9/IyqQ
         xlkBu5krti5+u7YMIA7koFTxGR7xYXsv8gd37uYXB8NFmrOrXtNKmWncY2V5wkApXdfC
         9RYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090991; x=1796695791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BTpLebPo9oKB9w41JYYpHujBWkDoJFLm/UUL6mC8jLk=;
        b=04Xmg64ZUkyJBw8628o7Gs3Atv42Pfr2iOOqM9FHPU5Lu9mHxhrIcffHuRR8Cap9F+
         jSX6tY4WbQQtWVz9CEGQl1W2N/S/Qtgktj6b27M9gE7xrPOcMq6zI9FT347wkmU7n2Hc
         YwWcyShSzfCCdGPzICCKk0OXgGAoeZ/0N+1HJud5GqWBgmbNBlosn7+nrwjH7/HRrJst
         uenIoQ51jw1NbRZ04l7kDJTkbd0F75xMuggFxpl2Vh4lBoz29J+3ha02V6NZ++SlC4WP
         8b4y/4ThfxrYcfPHzk00EwGwqL07tsW7qMU9Ap5SC5fgEUmBVSBuQ8gaHvvvM9UYooHH
         YB7A==
X-Gm-Message-State: APuU4Z8gRZ0Gb/QrFQ95+H4V113bfJka5C5wGfzYFZCJwDoCTSLMPyj5
	NPmsNFe+lvWEgxzauOxUHa5xRDaaVaqkkoho6qj5PwLDRoCZCqoyjjAsx9VM2YrsvhY=
X-Gm-Gg: AZFdTZdOMSSUrcxcF0O07zcS0TSdyrdUUO7oJXioU8+HCNrLgQaGi/KyA0Vc6S6CRlH
	km0mykNAPOxrErp1TfTAU2R87fQYyWxiHjf4G83MjRZGZ4YjVB6EhjmUL4RhUH815AIQSu3hoQ4
	1/92Vc7p3J/z3/ac9ajAUnQZxJVt3Dw9DzUL/z7Jd//wWgBn/Y4qvt8Tp9CAbjxDCboIoe9jUQ/
	5t6UEdHbgCrvnA87QtqGort0tfl1sfrute0D25TQs22vJKiov9WrqVjx410PTbRgWK3ajVKZGo2
	c/tDnIjON4/N9xo6sK5wJPQMbf28mvJtLoYQsm8tK5ec2NWn1KmCDnN6xkzGZGyZGXqpNZXiPTg
	P5W5TKffdKoq6bBbJwSTMMijrNsLDn9G68MI8BrYS7lc7TAykRnEtWxUxReGCiossD2Wd9dvz8r
	L5XDLv4w3UnSK9LcpxeLuiPMQlzar9S+MvBYwgsAjIri26YuEo0+tMLUAysDl1pOi0/TMfs0nSm
	lGoo6MvvfiwA1fDDWEEb4DiIimaMDvYFk3hOsdFoPxefN75zy4aprfu/jK70B+bNryCUnK4H3x3
	Kh2a6EqQGIpOKogWHz+PPvlYm+D/zZbfU0eQY+zeuV8Yp93iqWgaOdwWYd6wRJr+4SgyUZ95LfC
	Qxmvx1Y1wJEbutOo1n3UTwVBNnBv/c8eKWO0wKatkHa/KlJ4KPf8jQU2k0ZQ3SadeXg==
X-Received: by 2002:a17:90b:53c6:b0:3b5:834a:e1d6 with SMTP id 98e67ed59e1d1-3b5834ae2eemr5359989a91.63.1796090991055;
        Mon, 30 Nov 2026 18:09:51 -0800 (PST)
Received: from sanjays-pc.govzhome.govindz.co.nz ([139.180.95.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a34asm54705463a91.3.2026.11.30.18.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:09:50 -0800 (PST)
From: Sanjay Govind <sanjay.govind9@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Sanjay Govind <sanjay.govind9@gmail.com>
Subject: [PATCH 1/4] HID: sony: add IDs for the 2026 CRKD Gibson SG and Gibson Kramer guitars
Date: Tue,  1 Dec 2026 15:09:20 +1300
Message-ID: <20261201020922.3552247-3-sanjay.govind9@gmail.com>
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

Add the PlayStation mode USB IDs of two new guitars:

  - CRKD Gibson SG (2026): 3651:8500 (PS4) and 3651:8600 (PS5), plus
    3651:8510 and 3651:8610 when connected through the wireless dongle.
  - RedOctane Games Gibson Kramer: 3958:5500 (PS4) and 3958:5600 (PS5).

Both guitars emulate Rock Band 4 guitars in these modes, so handle them
the same way as the existing CRKD Gibson SG.

Signed-off-by: Sanjay Govind <sanjay.govind9@gmail.com>
---

Notes:
    Built hid-sony.o and hid-quirks.o with W=1, no warnings; checkpatch
    clean.
    
    Tested:
    - Gibson Kramer, PS5 mode (3958:5600): the report descriptor is
      identical to the Stage Tour drum kit's in PS5 mode. The frets report
      BTN_SOUTH/EAST/NORTH/WEST/TL, strum reports ABS_HAT0Y, whammy (byte
      41) reports ABS_Z, tilt (byte 42) reports ABS_RZ, and the battery is
      reported through the power supply class.
    - Gibson Kramer, PS4 mode (3958:5500): input report 0x01 is 64 bytes.
      The frets and strum report the same events as in PS5 mode, whammy
      (byte 44) reports ABS_Z over its full 0-255 range and tilt (byte 45)
      reports ABS_RZ.
    - Gibson SG, PS5 mode, wired (3651:8600): same descriptor and events as
      the Gibson Kramer in PS5 mode, with whammy and tilt at bytes 41 and
      42.
    - Gibson SG, PS4 mode, wired (3651:8500): same descriptor and events as
      the Gibson Kramer in PS4 mode, with whammy (0-255) and tilt at bytes
      44 and 45.
    - Gibson SG through its dongle, PS4 mode (3651:8510) and PS5 mode
      (3651:8610): same descriptors and events as when wired. In PS5 mode
      the dongle also sends 0x0c for the battery level.
    
    The patch and changelog were written with the help of an AI coding
    assistant (Claude Opus 5.5).

 drivers/hid/hid-ids.h    |  8 ++++++++
 drivers/hid/hid-quirks.c |  6 ++++++
 drivers/hid/hid-sony.c   | 12 ++++++++++++
 3 files changed, 26 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 91319aa6516d..9678145c4a6a 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -389,6 +389,10 @@
 #define USB_DEVICE_ID_CRKD_PS4_GIBSON_SG_DONGLE 0x5500
 #define USB_DEVICE_ID_CRKD_PS5_GIBSON_SG        0x1600
 #define USB_DEVICE_ID_CRKD_PS5_GIBSON_SG_DONGLE	0x5600
+#define USB_DEVICE_ID_CRKD_PS4_GIBSON_SG_2026	0x8500
+#define USB_DEVICE_ID_CRKD_PS4_GIBSON_SG_2026_DONGLE	0x8510
+#define USB_DEVICE_ID_CRKD_PS5_GIBSON_SG_2026	0x8600
+#define USB_DEVICE_ID_CRKD_PS5_GIBSON_SG_2026_DONGLE	0x8610
 
 #define USB_VENDOR_ID_CVTOUCH		0x1ff7
 #define USB_DEVICE_ID_CVTOUCH_SCREEN	0x0013
@@ -1269,6 +1273,10 @@
 #define USB_DEVICE_ID_REDOCTANE_GUITAR_DONGLE	0x474c
 #define USB_DEVICE_ID_REDOCTANE_PS4_GHLIVE_DONGLE	0x07bb
 
+#define USB_VENDOR_ID_REDOCTANE_GAMES	0x3958
+#define USB_DEVICE_ID_REDOCTANE_PS4_KRAMER	0x5500
+#define USB_DEVICE_ID_REDOCTANE_PS5_KRAMER	0x5600
+
 #define USB_VENDOR_ID_RETROUSB		0xf000
 #define USB_DEVICE_ID_RETROUSB_SNES_RETROPAD	0x0003
 #define USB_DEVICE_ID_RETROUSB_SNES_RETROPORT	0x00f1
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 793db001a62b..a0a41dbe3545 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -705,6 +705,12 @@ static const struct hid_device_id hid_have_special_driver[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS4_GIBSON_SG_DONGLE) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS5_GIBSON_SG) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS5_GIBSON_SG_DONGLE) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS4_GIBSON_SG_2026) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS4_GIBSON_SG_2026_DONGLE) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS5_GIBSON_SG_2026) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS5_GIBSON_SG_2026_DONGLE) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS4_KRAMER) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS5_KRAMER) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HARMONIX, USB_DEVICE_ID_HARMONIX_WII_RB1_DRUMS) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HARMONIX, USB_DEVICE_ID_HARMONIX_WII_RB1_GUITAR) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HARMONIX, USB_DEVICE_ID_HARMONIX_WII_RB2_DRUMS) },
diff --git a/drivers/hid/hid-sony.c b/drivers/hid/hid-sony.c
index 1f1152575ae4..a59470f80645 100644
--- a/drivers/hid/hid-sony.c
+++ b/drivers/hid/hid-sony.c
@@ -2611,6 +2611,12 @@ static const struct hid_device_id sony_devices[] = {
 		.driver_data = RB4_GUITAR_PS4_USB | INSTRUMENT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS4_GIBSON_SG_DONGLE),
 		.driver_data = RB4_GUITAR_PS4_USB | INSTRUMENT },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS4_GIBSON_SG_2026),
+		.driver_data = RB4_GUITAR_PS4_USB | INSTRUMENT },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS4_GIBSON_SG_2026_DONGLE),
+		.driver_data = RB4_GUITAR_PS4_USB | INSTRUMENT },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS4_KRAMER),
+		.driver_data = RB4_GUITAR_PS4_USB | INSTRUMENT },
 	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_PDP, USB_DEVICE_ID_PDP_PS4_JAGUAR),
 		.driver_data = RB4_GUITAR_PS4_BT | INSTRUMENT },
 	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_MADCATZ, USB_DEVICE_ID_MADCATZ_PS4_STRATOCASTER),
@@ -2622,6 +2628,12 @@ static const struct hid_device_id sony_devices[] = {
 		.driver_data = RB4_GUITAR_PS5 | INSTRUMENT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS5_GIBSON_SG_DONGLE),
 		.driver_data = RB4_GUITAR_PS5 | INSTRUMENT },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS5_GIBSON_SG_2026),
+		.driver_data = RB4_GUITAR_PS5 | INSTRUMENT },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_CRKD, USB_DEVICE_ID_CRKD_PS5_GIBSON_SG_2026_DONGLE),
+		.driver_data = RB4_GUITAR_PS5 | INSTRUMENT },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_REDOCTANE_GAMES, USB_DEVICE_ID_REDOCTANE_PS5_KRAMER),
+		.driver_data = RB4_GUITAR_PS5 | INSTRUMENT },
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, sony_devices);
-- 
2.56.1

