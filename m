Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309268;
	b=44SJavQ41e2xQkT483yCLMc5d+g94vkhEkAi+MoawP6iR+GgCuiiiXhSu+HRxwOddUCH
	 kFIXleZ8H5iWuZiC52bbbBQrVEp7x1xhRMVI6O7XBzLO84+K3WdOHQ8JHvnMCbX9FXqao
	 l3YQQSbXUslKVkv1udmfyCIv5+/BTc6oQcDa9gtk5DI90bvY4flDMtWuQa7tq7KTKLjUt
	 C5lfd9req9wUzGKt6wFXLTrTSCOfWIxoHvt/vs2Z9z+69yOVAx/zAIA3NRek6MgJj25hY
	 dcmPPf5BBQ6rfku2ImpT/n3KwuexLmYgAoTBvU6ji7JS7HdVCc6cogW044hnTHELiFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Q89t96tL/iYwVLOmO4ni5hN1NHDrEpGCZzDtdYTM7o=;
	b=jMVC/Kvy2H7Yk6HrecrpgSrnqbh/pPcLv7H1OOEX4h+U+9DO8mG0e6/ugsI8tbFYfBkW
	 kn8sd7gmmxS/EorR+ODIhF+FROJFiiuVmJImqw636qLEVbetDWEYuxElzQ2LtC5EsbwM9
	 mw/pYLrGp66C5RZRtsaRbbEqFb6BfC9mLhCK4oCU+eXxQTCMG1kUDBERDufDYXpP//K6t
	 IUKj2Tbu6rYqyO0JmCHRn44nv4ChQTkjQhS13azDV3LLgphZ1MoXEIUVjmRUCYUuKuomD
	 24SSK6PVE3hLDVKwvoLkbj47Mih40KUafFW1dpmqyWDzinkO4uRO7EZic+lfquWY1lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVxxbpr1;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C83606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVxxbpr1
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38abd922fc3so6396625eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309267; x=1798914067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Q89t96tL/iYwVLOmO4ni5hN1NHDrEpGCZzDtdYTM7o=;
        b=gVxxbpr1usvJyaywJWb0is/VmoWnVi+1tzSsmd7dRet/qMiQEf0mwhNMkPHJdatWBH
         QH2pdKrtN72+Ctt+uNReC6l63WaEDu2KRW0rtANxPZicpRM5SPIA9j8OlQvOQWATigww
         L+Ojd0OfA2cqhzz7s3nBBUuk9/DD9deVSrkSKz624u6ahnVy5RiW3Jveu76fyEWCuln9
         ltKUqA/cUnu4cvXT92+sXZBCbc5SSYu7MgCtGjtDZ35Qs4FYdS+VMCNpEegLXkC4t8kW
         rqyFrOsHdqfCzFX+NzsPDTLCqzVg1v8KrV7AVd7x30AbBEtIFn89VwM4ubtrfHz3j5fw
         3aNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309267; x=1798914067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Q89t96tL/iYwVLOmO4ni5hN1NHDrEpGCZzDtdYTM7o=;
        b=IbvHspl3lFiGEEIVHamJN1Na4j0QUxzoCd6L7yofaZNj6z78eA/jIdkDijbc9XWSdg
         L1lIHa1GIEoEwInTFYWEQCp8QojrRzLvKDDZ8ruAxJ1t5EnLFhHmhLuqILBQBIgSXKWs
         JKa2xWcHVSd/9IaduzA0jMhVwTCW9s8kBMRu64GWAoqgTeQX/1uAXLN8lOrhH5E4qNX1
         X0kRaTdvG1QKCRqckg2uxhGwZhnsAIaqnQySQe9BFMIAvSiZOL6pYHMOq61NXTWf+nck
         CH5OQN1l9ttg2I4eN/6W+3BfKu/ohgrkMV5IIQYhoiqj4fzbUTfht4Sk1o89hM+zIdlE
         YUHw==
X-Forwarded-Encrypted: i=1; AL+hErHUgBERiXl3Z8IJuD8n0YytPiV1jmC+1Z6o1ZS1q7kIeXFTkIgbdSi2x3uq4RDGhBbYoCN1V9gz6YnuBYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbGMNK72ssLwiT3F6BguEMIrRh6837NbAyw0yJguXpaWEPA1nT
	sJIyUOkl/8UVCGc+uNlIHKWz4IIunTtdZlEJS9l2zpypinBhvdIFDS82elMf3CD2cQWEIA==
X-Gm-Gg: AZFdTZcKYu3yJrY2A+ngzBneIUKnq7i6l05IwOTME+LXj3Wt6eegnYTEUzFBMuqII8X
	Czi0AwqgRQfnkzLeYNAnDx8jOvIOLCoYSMX1PiBsLqPspOEEYz4ut5vRUUgvt2SFFNit9H6LsuV
	A8VSvahSo7/UiKc8NYfFgbT4uKFHt+kWrq12dhj0P+norPCip2rzWq7uSpN4LdS7ZulWVz1jMwa
	3umFgvSHnrfq6RzY2g69SgDSc/iAETaA1iN4uIJD/ydv4/AUVfXyC5iyeBYzuuX26Tu9jQHFRW+
	5UdQqX6czRyQwj3U7cdN9pAsf41Gab/T2aIqsgg8Rw7IvtwcFXAcMMVNERvUJPoIp4voHnH0sbS
	rUKaznf0n92e1nVyikCkI1NIR3NW6eZt3sjcim9fUNEFNbqvtm0OcT0C4qyG39HKQbbKdIRJgUZ
	ahtUTFLZpFHW6gsjUstvBkq+ZPGDJaUHI+v+zkAqQFGhP+Kurvl734WkJScoEUQMiG6/EjTPJMn
	GwerkzupwSwzeHS9AE8Qpn5mpTygojNVSJfNizPxjnv/OGzg/kfcjp266omZSWTsFGr+j1dF52N
	ljLGIEp6Qsxjw7ZiulT2ygLlj+jZWcigWHaIPpYN3VPqBm50CmihwtFoh0H55OgqJWl3F06jnsb
	vlD6vo3j2DKYxn909QApY8UYHDk6OMTWrnrnoQdV55wvHNbHVmdmeIVPElG1CD6CaoIJwVrHYpr
	F/qvt531qisEgH0SKAitRtsL44kTboiRUmAisAKrlqsK7ZXcesytSy767knzdtmGYce6vsvcGaC
	AXzY3WB2stMIXzaHqX+YUdiUoZFjkQmWkuRds70bcKLqap5AXwooCVq2DFJB9sFZFE=
X-Received: by 2002:a05:693c:23c9:b0:38d:74:dba3 with SMTP id 5a478bee46e88-38d0074dde9mr21701816eec.14.1798309267185;
        Sat, 26 Dec 2026 10:21:07 -0800 (PST)
Received: from desktop-murilo ([177.34.164.82])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm19626953eec.13.2026.12.26.10.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:21:06 -0800 (PST)
From: Murilo Scolari <murilo.v.scolari@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] Input: xpad - add GameSir Tegenaria Lite support
Date: Sat, 26 Dec 2026 15:20:55 -0300
Message-ID: <20261226182055.78294-1-murilo.v.scolari@gmail.com>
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
xpad_deinit_input() and xpad_suspend(). Also call xpad_stop_output() on
the xpad_probe() error path before freeing the output URB.

Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
---
Changes in v5:
- Call xpad_stop_output() before xpad_deinit_output() on the xpad_probe()
  error path so an in-flight LED/output URB submitted during
  xpad_led_probe() / xpad_led_disconnect() is stopped before freeing
  xpad->irq_out, xpad->odata, and xpad (Sashiko).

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
  into xpad_deinit_input() before input_unregister_device().
- Fold FLAG_ALWAYS_POLL checks into the existing wired branches of
  xpad_suspend() and xpad_resume().

Changes in v2:
- Dropped FLAG_RESET_RESUME / udev->quirks mutation from xpad_probe() per
  Sashiko AI review; USB_QUIRK_RESET_RESUME for 0x3537:0x1093 is submitted
  separately to drivers/usb/core/quirks.c.

 drivers/input/joystick/xpad.c | 39 ++++++++++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b5..b5fe127 100644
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
@@ -2229,6 +2250,7 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	return 0;
 
 err_deinit_output:
+	xpad_stop_output(xpad);
 	xpad_deinit_output(xpad);
 err_free_in_urb:
 	usb_free_urb(xpad->irq_in);
@@ -2289,7 +2311,8 @@ static int xpad_suspend(struct usb_interface *intf, pm_message_t message)
 	} else {
 		guard(mutex)(&input->mutex);
 
-		if (input_device_enabled(input))
+		if ((xpad->flags & FLAG_ALWAYS_POLL) ||
+		    input_device_enabled(input))
 			xpad_stop_input(xpad);
 	}
 
@@ -2309,7 +2332,7 @@ static int xpad_resume(struct usb_interface *intf)
 
 	guard(mutex)(&input->mutex);
 
-	if (input_device_enabled(input))
+	if ((xpad->flags & FLAG_ALWAYS_POLL) || input_device_enabled(input))
 		return xpad_start_input(xpad);
 
 	if (xpad->xtype == XTYPE_XBOXONE) {
-- 
2.98.0

