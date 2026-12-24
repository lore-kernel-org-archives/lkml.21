Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137502;
	b=3p17Anfmvb3o0dWxn85nS0G4JsJTAMxqFJ67yqOmdx6jGoCHAQ9UIteYGG3JmyMURSGK
	 oa9FlFyrqbBsgZlwWUEYG8bDjpoR2Z/R+OefuQV8tjxsOLwn0F+MRTvDMiP801FOmJsI4
	 lAMB7Bq6LPS0tLWbbTZh+v5+cAhqKyjLMUQW5wI2Jas7MhEeNV8uVP3XcloOTzJLo5ZH+
	 x5YrsbwciDacRlV+SbDcKlrpGHNIqm3lA7gGtkmEDKTMpiLHL1DUsOWxYT6Y1367QKIAV
	 XshT7xumZ/Y5APTn0xjB7OGSx4PywWGpdMQtBzWXHdpjFbfRmcBh+d37O5col8Z+0Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o42BSVqxrDJVymwk0EohfR6U/CQY7BZpKARb6yoNj6o=;
	b=NkJ5tfBBs/VNKDWqR+7oSoGjkcN2YgVJLFDOa3d3qdMUnUDilomWxUeC33hs7Z5Jz/gL
	 SXsPjzxP2To4b1Nx3Nco0Ef6j/3n9FWsD3IdTmbJNwENWH83WvcvtBbvSFKmR03NMmIO2
	 xUAC+88Rq/I43QU3AENuPvLYO0KGykPF46HJYEWJuq1cetDcsKRA5ljpa96A8pw7FYniT
	 1KMJ2FtDGCSc9e21oKF87D7TQrx9lZgq7pPwjEI/vMsQK2ORTsN/aUhCnxYcxxjDVKswb
	 SeKZP6Lrng7bCAlm3bqeELmol3V3tvpEFysmGYeJhL3kH8HnJbjc6YHqR/HB8fUMJFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkNJONPR;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E9F606A336
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E9F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkNJONPR
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38abd922fc3so4717197eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137501; x=1798742301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o42BSVqxrDJVymwk0EohfR6U/CQY7BZpKARb6yoNj6o=;
        b=EkNJONPRqeT34bJeeRg8U1U0QcbSwgwaWpqVUq+gwqo/Cu6mpHIt/WZ+oiiO9f09FG
         jbT6rbX3JiMzgwWJW/YC5KBFAa9I0QKcD6/PW/gQwMsRPhW9UpYdxI7PgYloVfAJstXb
         hc6LexxZ3ig+QUapbgu8zw9k7gVsZi0gRn9Uj1hlBXRk/5sa/QwVJTxRPgI9iSKckKik
         78mDKnc4IesRwfGxGRx6ctjJEHtXRrAcazgesv2BlhQonNRgbfhjQ+2TGIoU0AFnviQm
         F4UyfJDfhJJs03tBT3q3EQk8LfQo4fmZYp6jbynrm1F7msRYbxGj5kUf3Jg94wrHSldE
         DIyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137501; x=1798742301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o42BSVqxrDJVymwk0EohfR6U/CQY7BZpKARb6yoNj6o=;
        b=WKtMP+BUuRbUYw7f+Vhpo5Xa9rG/CnP/yi67CwwUQw//DwUwNv13QgNgyT10/rNSBT
         R53uMgMasdBpmzpgo/Xhz0ru0kAn4U5PwtsOxCFqSclWUS1lZuUHnn4psGqkSECP7yXg
         TGWGV8MGO/GiZ1obSoJR+RgCMKr7vo8le6DJUcui56ei9PQP9u5cABPeBr8Fyz5MQp90
         3dkyk+Q1KEq4SCICYAkmsTUtvr2iVJb4is7/V31ok2dL/ZG24erPsxn97WRpUYZb1KD9
         ynZx9O1Cx+z6yMdvAwCwE1CF02MF+miiaQCUCcuxFchAPAz7amtnNwFPMzNCmBW50j7i
         L4YA==
X-Forwarded-Encrypted: i=1; AL+hErEOmQLr1e8mvLWt7IVhD6zzGifZoknvtz4svPGqLPl/63iph60QTjvxHHvzuz6owydDnEREmMOIq7ID9ns=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUDOSYUDVSD6dghh1s6rfklMPaDu+FuzHZu6hn+Aif41mOVCaG
	rxZev8VHnazk48ZU4uUQ2Ha2F+BdQwU8iOfREUZaeOxYhO+vV5OZnBm9
X-Gm-Gg: AZFdTZfYXju2VXyVPiBFZgP0qfJwwJYUJcaOWSvlih4cQyIR3yERGvFSOqeuvkT5juE
	7Rb1x97ULIlh9F7cr3DHNOa7YYeOXDM4zGjZFLEbxd8704uf4iFD4bZZgxecjNyQYcDCEyXTqyn
	MOTsPH0YoyI19C9PcKnhTJjTK3sjEKrFRklbOZYIFXouDww52OPx38KmKj8HRCtmSc6By7edsKa
	5QvixqAxcTo6G0S8TozmAK4U022DxFIZw+I92pgYElLxVUUvKGFJGIt4RQz8lv2e0NYWSwGGB7P
	k2vJpzkOk0+D4094F4bspMHSUtY7cs55SactOkAUdFI0C8soMKUvayAhV5FB1xnl9mkT+mYqvMG
	6lbksAt6KJ3bTyK1qGdsLUgsePmu5SCh6PQtCWWpvrjFCH1JPY5XH72OgGG6wT5uEDivBFIARGW
	aR+GIO1jutYHO/cGD9nEEZejRYN7xUKWHfrowZPgh4/bs7aI5gde8sxOVz5/YaqV9rEmrQCPPUr
	D7T0xqHZs3fbXqGalqNHW9HpZwdCEYsG4YwHX2+BDkQoTuE1Y1VroX6nNMED5DwU69+PvNyXPNu
	3q/ptn3YbxG5OcKr9rauUY/hdjunkpv3Pyfnr2t4vUk+mlPbswiX8sFuWNHZcb8RjNXEFYQHz6E
	HTFcdzqUFTqTLmzAFdrBbN9BIhC5U7rX+te08VxxpPFevVRI4AweLUbuICVMokU4Y+I40hPnMTB
	oBLQd9/2/dXeqO70zR2HBNiVLSENo6lB9jMMWaFmXGtOyGzk/aD1d58/yOMiptgoWa5Wl4/S1rx
	K4tFMcufGj9n6NMzXyZJ9j+vb1m9DPrjAaAYdfIT4GD
X-Received: by 2002:a05:7300:fd09:b0:38d:185e:880 with SMTP id 5a478bee46e88-38d185e0cdemr5294368eec.25.1798137501423;
        Thu, 24 Dec 2026 10:38:21 -0800 (PST)
Received: from desktop-murilo ([177.34.164.82])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm20382182eec.16.2026.12.24.10.38.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:38:21 -0800 (PST)
From: Murilo Scolari <murilo.v.scolari@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Input: xpad - add GameSir Tegenaria Lite support
Date: Thu, 24 Dec 2026 15:38:10 -0300
Message-ID: <20261224183810.124646-1-murilo.v.scolari@gmail.com>
X-Mailer: git-send-email 2.56.1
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
xpad_device[] and introduce FLAG_ALWAYS_POLL and FLAG_RESET_RESUME.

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

In addition, after system suspend/resume (S3), the controller stops
sending interrupt IN reports on both interfaces unless a USB port reset is
performed on resume, so set USB_QUIRK_RESET_RESUME via FLAG_RESET_RESUME.

When FLAG_ALWAYS_POLL is set, mirror the XTYPE_XBOX360W lifecycle for the
interrupt IN URB: omit input_dev->open/close callbacks, start polling in
xpad_probe() and xpad_resume(), and stop polling in xpad_disconnect() and
xpad_suspend().

Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
---
 drivers/input/joystick/xpad.c | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b5..caee38b 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -72,6 +72,8 @@
 #define PKT_XBE2_FW_5_11    4
 
 #define FLAG_DELAY_INIT BIT(0)
+#define FLAG_ALWAYS_POLL BIT(1)
+#define FLAG_RESET_RESUME BIT(2)
 
 static bool dpad_to_buttons;
 module_param(dpad_to_buttons, bool, S_IRUGO);
@@ -414,6 +416,8 @@ static const struct xpad_device {
 	{ 0x3537, 0x100f, "GameSir Nova 2 Lite", 0, XTYPE_XBOX360 },
 	{ 0x3537, 0x1010, "GameSir G7 SE", 0, XTYPE_XBOXONE },
 	{ 0x3537, 0x1040, "GameSir Nova Lite", 0, XTYPE_XBOX360 },
+	{ 0x3537, 0x1093, "GameSir Tegenaria Lite", 0, XTYPE_XBOX360,
+	  FLAG_ALWAYS_POLL | FLAG_RESET_RESUME },
 	{ 0x3537, 0x109c, "GameSir G7 Pro", MAP_SHARE_BUTTON, XTYPE_XBOXONE },
 	{ 0x3651, 0x1000, "CRKD SG", 0, XTYPE_XBOX360 },
 	{ 0x366c, 0x0005, "ByoWave Proteus Controller", MAP_SHARE_BUTTON, XTYPE_XBOXONE, FLAG_DELAY_INIT },
@@ -799,6 +803,7 @@ struct usb_xpad {
 	time64_t mode_btn_down_ts;
 	bool delay_init;		/* init packets should be delayed */
 	bool delayed_init_done;
+	bool always_poll;		/* keep interrupt IN URB active while bound */
 };
 
 static int xpad_init_input(struct usb_xpad *xpad);
@@ -1972,7 +1977,7 @@ static int xpad_init_input(struct usb_xpad *xpad)
 
 	input_set_drvdata(input_dev, xpad);
 
-	if (xpad->xtype != XTYPE_XBOX360W) {
+	if (xpad->xtype != XTYPE_XBOX360W && !xpad->always_poll) {
 		input_dev->open = xpad_open;
 		input_dev->close = xpad_close;
 	}
@@ -2065,6 +2070,7 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	struct usb_device *udev = interface_to_usbdev(intf);
 	struct usb_xpad *xpad;
 	struct usb_endpoint_descriptor *ep_irq_in, *ep_irq_out;
+	bool reset_resume;
 	int i, error;
 
 	if (intf->cur_altsetting->desc.bNumEndpoints != 2)
@@ -2103,6 +2109,9 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	xpad->name = xpad_device[i].name;
 	if (xpad_device[i].flags & FLAG_DELAY_INIT)
 		xpad->delay_init = true;
+	if (xpad_device[i].flags & FLAG_ALWAYS_POLL)
+		xpad->always_poll = true;
+	reset_resume = xpad_device[i].flags & FLAG_RESET_RESUME;
 
 	xpad->packet_type = PKT_XB;
 	INIT_WORK(&xpad->work, xpad_presence_work);
@@ -2225,9 +2234,26 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 		error = xpad_init_input(xpad);
 		if (error)
 			goto err_deinit_output;
+
+		if (xpad->always_poll) {
+			/*
+			 * Some controllers reset their USB stack if the host
+			 * stops polling the interrupt IN endpoint.
+			 */
+			error = xpad_start_input(xpad);
+			if (error)
+				goto err_deinit_input;
+		}
 	}
+
+	if (reset_resume)
+		udev->quirks |= USB_QUIRK_RESET_RESUME;
+
 	return 0;
 
+err_deinit_input:
+	xpad_deinit_input(xpad);
+	xpad_stop_output(xpad);
 err_deinit_output:
 	xpad_deinit_output(xpad);
 err_free_in_urb:
@@ -2245,6 +2271,8 @@ static void xpad_disconnect(struct usb_interface *intf)
 
 	if (xpad->xtype == XTYPE_XBOX360W)
 		xpad360w_stop_input(xpad);
+	else if (xpad->always_poll)
+		xpad_stop_input(xpad);
 
 	xpad_deinit_input(xpad);
 
@@ -2286,6 +2314,8 @@ static int xpad_suspend(struct usb_interface *intf, pm_message_t message)
 		 */
 		if (auto_poweroff && xpad->pad_present)
 			xpad360w_poweroff_controller(xpad);
+	} else if (xpad->always_poll) {
+		xpad_stop_input(xpad);
 	} else {
 		guard(mutex)(&input->mutex);
 
@@ -2307,6 +2337,9 @@ static int xpad_resume(struct usb_interface *intf)
 	if (xpad->xtype == XTYPE_XBOX360W)
 		return xpad360w_start_input(xpad);
 
+	if (xpad->always_poll)
+		return xpad_start_input(xpad);
+
 	guard(mutex)(&input->mutex);
 
 	if (input_device_enabled(input))
-- 
2.56.1

