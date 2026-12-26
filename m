Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308353;
	b=mBBSAwwYQ2nYKByULlfQ+Iltq505z9ge+YVTzF7lLIuA81asJ/Y0iFTXJnjXUI/QeoZB
	 xHKZhD7L9KQif/9v8GK+MwTR9pbVvgqkI09HBeGSZiZarAbx9peI+dfsxgAzoHAp0pvcz
	 DiDIwjEKK5qql25YUgE+H/0MTIFZHkqlwT4WjgpnDJj+/1fBhOq/uwr5xjX2b1Q4RNQRT
	 zII/scYz2l3TZEe86KxKg5ws/CVk/AcdIYKotZMly8jo/vWQAhUQCxDEvc3fsbqCpjTjy
	 6OSfTNX1enkjtM1Qq6IREkG5IQR+yYw5o3pYXVNikJ0VDJakq6k2HIcUwRb4cSSl69g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9jtbyVUfaEx2hqRQW8V8N/XL5llbreD1Je0t9GrhBog=;
	b=nVWSBVtcA9D/eYQ6PGSMpVTcSodYqIzu+/w9s4+rY4fXEaf6KBRmbzIoavDWQFms9Qrj
	 bQPqi6TpbZXZFHFOufpt8xM3OakXulXsmtbs9Rme8E4iul8pVLFzJFWG5FPJWX/x/2hrW
	 cdoqq0pxH1sVOQnJp87JQGYmCCKEFXZSwITO9R2tNdOEiKw9PRbydF6V3ZsJCtnUPTdCr
	 WH09M8XjMg+ItCOikKO7wFzhJwQJZSLYs5V8Yu3KqOSStf7D48oTUar9dOMnW1LpZSCqK
	 4CGYsENkUYw1X7umrnG3igbl4APE0CFmtAi5toLmQQGRniSm78myBNXOsv/5tOcnqSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPVbtxbA;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C12606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPVbtxbA
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6995043eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308352; x=1798913152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jtbyVUfaEx2hqRQW8V8N/XL5llbreD1Je0t9GrhBog=;
        b=iPVbtxbAmM8QXG99X73RkjzPhd8F54fG5I7iSQ4S/TyxNJT3eL/PVtawUdw35MBZ2W
         a4c6Ij83ybR0ZxAKpqvwZENfeK+bBq465glprd/NgXXNzSbANjGkHPkNxhhIe04A/7XS
         nRWU+6G5teSxt+xjG0JaNRpxarJhc3eHrdLafV2fN6/rHY+/8ZzHE6JoROCr/SM47G9G
         dc+1Cyz6Naou9HsSzQwqxBGRgLH1BJvSezPzxsasEXPnKnPOag53dEQ21obMipyjQMRp
         nkAIRfDE9Qufsi0rm5Kaere83+JfwJuiIaksTo8ex56ofTEkeVWvQJRmj8A3xnsL+6pK
         KMeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308352; x=1798913152;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jtbyVUfaEx2hqRQW8V8N/XL5llbreD1Je0t9GrhBog=;
        b=nVsfohOWZ+057+9/sMpTfbZz6YORDPs5MWjUeZOmCgUz8hjgE03Tb/BDYVNNr9Sxd1
         H7Hwr41t02eVqRfk/wtDoTv0BF7PbCK0vCO67MCkMM3KYKpJGGJ1UxXHYwzcveS9dlWO
         cFevQOcKPMelLqZ2V9VxnJl+gGsPG3zgoe5TL+PyjyD69LE/xUJ3XoFPEz2EZcYiZkac
         9l0SKUlbtYc/+51BXpvlYaN/eNIGbN4CmBRMM6upQI5+YPiUPhdNzcQhxlWB9Q9p8T5/
         2hEL12P8d1dhRsq6lrH2ni3Sk4J7fUlOe8XCZrl5f7nrqDbBFBZKS4S8/t3xXBp3/g9d
         Q2Gw==
X-Forwarded-Encrypted: i=1; AL+hErGAU9nJneFDDtVPRPR3GaksD0TI8ohKypv9tXl4Gw1lFQ5m2c1iZ6vo+kKxDjKLCHChpDZmM4vq4vy9Ek0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCwkBN8QC5nd0l35GYd4NsG/oWYCkU7DC7lRNgVQ0EKLYjYBCN
	+/hA6ewDjIO9ySnCNeGdQWEm2CGkYg2q9p35xWS5wMRyARlYk/4xF/b2
X-Gm-Gg: AZFdTZeWy9qgVVhqbOZe9xVgBvSyED467cqbBTkqzZk0W/cZFi1PJ5LWrcVpSi/oqiP
	9JhhZKrfnbQKeNZb+gTXaEII0xQ4glnwTKLsrsUI6kt/+kOQucolghRprNc0yfJA4fxQ0izW0Sl
	Er1xHI/HuTj1q65pqsAbqGZU94blWfaYdbt4xgi7E8QsAW6EJMoH2iyYjIm/15w9N4vUnsP/Jvr
	cUjK1jlW/PcYtmiMotE8D2p+5iWdul0dg8L5K/ugU9NkL9qdo2YlhbxTsscjan/2HwRgqLuNdcU
	PddOX3fou0W5u++Aq7//UqffX1uNorNAsTsaLgPGo0nhV0K15Q2tn3msCKWhXt6iur7RDvIT4/6
	GqBLcppnFs2FtLxPy9KdlATPY6uwG/jpTmmNa9Un63TPoSyWFkQaGp16V2cjHq2unx2JcD5vg7D
	H/T0MogCbp7dO3+5UepLI5La2vBgtO1BfDzQvrNypSwDpNeOyaXYYCvIEo50muEg/v2QWB4H+bR
	u4aq4LhhcZoBE0v/qIYKzpbPdcEz4UCPwd3y9n8u91dUZhkkOAfcjrEFZcOD7wPDmEvnzjfJBMm
	ANfgSAZv/EQY86ggfXQnGB9cgZ06pscAQq5BwRcz6LUoaSxM038imyO6GzbwmCChKSQ8xgFrJP+
	OR4ADn4qRwdbBeqS7H/kqwzF3T2DK/GQiece7yQkhV8EtEvrFYApw51sebsu3JUuOxIlgmuthsN
	xhExr2Xd3c9ITOdIJZ/+T4I0v+iwlVNwQeamFaZ3p8+t/O9JtPcDhdfn4ANYjGugPQTF8SoIwJT
	ZusELAbYkesFv1xAnt+lgOkJF1PpKBCP7vwfPZ9BZXh9oy+tSeJ0rlFFohUWvqq2aM=
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr19524891eec.24.1798308351590;
        Sat, 26 Dec 2026 10:05:51 -0800 (PST)
Received: from desktop-murilo ([177.34.164.82])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm36695907eec.25.2026.12.26.10.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:05:51 -0800 (PST)
From: Murilo Scolari <murilo.v.scolari@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] Input: xpad - add GameSir Tegenaria Lite support
Date: Sat, 26 Dec 2026 15:05:40 -0300
Message-ID: <20261226180540.67453-1-murilo.v.scolari@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Add the GameSir Tegenaria Lite wired controller (0x3537:0x1093) to
xpad_device[] and introduce FLAG_ALWAYS_POLL for devices whose firmware
requires continuous polling of the interrupt IN endpoint.

Unlike standard Xbox 360 controllers, the GameSir Tegenaria Lite firmware
resets its USB stack and enters a disconnect/reconnect loop every ~2-3
seconds whenever the host stops polling the interrupt IN endpoint
(EP 2 IN). Testing with usbmon confirmed that:
- Sending the Xbox 360 vendor init control message (bRequest 0x01,
  wValue 0x0100) and LED output packet alone does not prevent the reset.
- Keeping xpad->irq_in submitted continuously prevents resets even without
  any userspace process holding the input device open.
- Killing xpad->irq_in (as happens in xpad_close()) triggers a USB
  disconnect ~2 seconds later.

Store xpad_device[].flags directly in struct usb_xpad (converting
delay_init to use FLAG_DELAY_INIT). When FLAG_ALWAYS_POLL is set, omit
input_dev->open/close callbacks, start polling in xpad_init_input()
after input_register_device() and in xpad_resume(), and stop polling in
xpad_deinit_input() and xpad_suspend().

Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
---
Changes in v4:
- Call xpad_start_input() in xpad_init_input() after
  input_register_device() succeeds (and unregister on failure) instead of
  before it, avoiding a potential NULL dev->absinfo dereference if
  input_alloc_absinfo() failed and an unlocked dev->evbit/keybit data race
  during input_register_device() (Sashiko).

Changes in v3:
- Store u8 flags directly in struct usb_xpad and convert delay_init to
  check FLAG_DELAY_INIT instead of adding per-flag booleans.
- Move xpad_start_input() into xpad_init_input() and xpad_stop_input()
  into xpad_deinit_input() before input_unregister_device(), leaving
  xpad_probe() and xpad_disconnect() untouched.
- Fold FLAG_ALWAYS_POLL checks into the existing wired branches of
  xpad_suspend() and xpad_resume().

Changes in v2:
- Dropped FLAG_RESET_RESUME / udev->quirks mutation from xpad_probe() per
  Sashiko AI review; USB_QUIRK_RESET_RESUME for 0x3537:0x1093 is submitted
  separately to drivers/usb/core/quirks.c.

 drivers/input/joystick/xpad.c | 38 +++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b5..c446b7d 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -72,6 +72,7 @@
 #define PKT_XBE2_FW_5_11    4
 
 #define FLAG_DELAY_INIT BIT(0)
+#define FLAG_ALWAYS_POLL BIT(1)
 
 static bool dpad_to_buttons;
 module_param(dpad_to_buttons, bool, S_IRUGO);
@@ -414,6 +415,7 @@ static const struct xpad_device {
 	{ 0x3537, 0x100f, "GameSir Nova 2 Lite", 0, XTYPE_XBOX360 },
 	{ 0x3537, 0x1010, "GameSir G7 SE", 0, XTYPE_XBOXONE },
 	{ 0x3537, 0x1040, "GameSir Nova Lite", 0, XTYPE_XBOX360 },
+	{ 0x3537, 0x1093, "GameSir Tegenaria Lite", 0, XTYPE_XBOX360, FLAG_ALWAYS_POLL },
 	{ 0x3537, 0x109c, "GameSir G7 Pro", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x3651, 0x1000, "CRKD SG", 0, XTYPE_XBOX360 },
 	{ 0x366c, 0x0005, "ByoWave Proteus Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE, FLAG_DELAY_INIT },
@@ -797,7 +799,7 @@ struct usb_xpad {
 	const char *name;		/* name of the device */
 	struct work_struct work;	/* init/remove device from callback */
 	time64_t mode_btn_down_ts;
-	bool delay_init;		/* init packets should be delayed */
+	u8 flags;			/* device quirk flags */
 	bool delayed_init_done;
 };
 
@@ -1091,7 +1093,7 @@ static void xpadone_process_packet(struct usb_xpad *xpad, u16 cmd, unsigned char
 	} else if (data[0] == GIP_CMD_ANNOUNCE) {
 		int error;
 
-		if (xpad->delay_init && !xpad->delayed_init_done) {
+		if ((xpad->flags & FLAG_DELAY_INIT) && !xpad->delayed_init_done) {
 			xpad->delayed_init_done = true;
 			error = xpad_start_input(xpad);
 			if (error)
@@ -1282,7 +1284,7 @@ static bool xpad_prepare_next_init_packet(struct usb_xpad *xpad)
 	 * controller connects. In these cases, we need to wait until we get
 	 * an announce packet from them to send the init packet sequence.
 	 */
-	if (xpad->delay_init && !xpad->delayed_init_done)
+	if ((xpad->flags & FLAG_DELAY_INIT) && !xpad->delayed_init_done)
 		return false;
 
 	/* Perform initialization sequence for Xbox One pads that require it */
@@ -1945,6 +1947,9 @@ static void xpad_deinit_input(struct usb_xpad *xpad)
 	if (xpad->input_created) {
 		xpad->input_created = false;
 		xpad_led_disconnect(xpad);
+		if (xpad->xtype != XTYPE_XBOX360W &&
+		    (xpad->flags & FLAG_ALWAYS_POLL))
+			xpad_stop_input(xpad);
 		input_unregister_device(xpad->dev);
 	}
 }
@@ -1972,7 +1977,8 @@ static int xpad_init_input(struct usb_xpad *xpad)
 
 	input_set_drvdata(input_dev, xpad);
 
-	if (xpad->xtype != XTYPE_XBOX360W) {
+	if (xpad->xtype != XTYPE_XBOX360W &&
+	    !(xpad->flags & FLAG_ALWAYS_POLL)) {
 		input_dev->open = xpad_open;
 		input_dev->close = xpad_close;
 	}
@@ -2048,9 +2054,25 @@ static int xpad_init_input(struct usb_xpad *xpad)
 	if (error)
 		goto err_disconnect_led;
 
+	if (xpad->xtype != XTYPE_XBOX360W &&
+	    (xpad->flags & FLAG_ALWAYS_POLL)) {
+		/*
+		 * Some controllers reset their USB stack if the host
+		 * stops polling the interrupt IN endpoint.
+		 */
+		error = xpad_start_input(xpad);
+		if (error)
+			goto err_unregister_input;
+	}
+
 	xpad->input_created = true;
 	return 0;
 
+err_unregister_input:
+	xpad_led_disconnect(xpad);
+	input_unregister_device(input_dev);
+	return error;
+
 err_disconnect_led:
 	xpad_led_disconnect(xpad);
 err_destroy_ff:
@@ -2101,8 +2123,7 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	xpad->mapping = xpad_device[i].mapping;
 	xpad->xtype = xpad_device[i].xtype;
 	xpad->name = xpad_device[i].name;
-	if (xpad_device[i].flags & FLAG_DELAY_INIT)
-		xpad->delay_init = true;
+	xpad->flags = xpad_device[i].flags;
 
 	xpad->packet_type = PKT_XB;
 	INIT_WORK(&xpad->work, xpad_presence_work);
@@ -2289,7 +2310,8 @@ static int xpad_suspend(struct usb_interface *intf, pm_message_t message)
 	} else {
 		guard(mutex)(&input->mutex);
 
-		if (input_device_enabled(input))
+		if ((xpad->flags & FLAG_ALWAYS_POLL) ||
+		    input_device_enabled(input))
 			xpad_stop_input(xpad);
 	}
 
@@ -2309,7 +2331,7 @@ static int xpad_resume(struct usb_interface *intf)
 
 	guard(mutex)(&input->mutex);
 
-	if (input_device_enabled(input))
+	if ((xpad->flags & FLAG_ALWAYS_POLL) || input_device_enabled(input))
 		return xpad_start_input(xpad);
 
 	if (xpad->xtype == XTYPE_XBOXONE) {
-- 
2.98.0

