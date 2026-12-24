Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139648;
	b=CUjQccF3Lb2ppadYpmo+xend4DzvuCF/cpRVHj11eEPlev9lh5rF0Nn2Um511mpVBzvo
	 m4ntOBPZjBw3vZl8nxlmk0YSHekefmv2Trw4cGRuDe6JaLIr8VyG+rIN06N4HVDLxPZen
	 z09DePJrn9a8NOW7cG472r+blCbwWrK4wBd/bQ2rvfmtI6B/mduQ/aza/phacl+yYG7RH
	 DQ5Nhb8lsAwUJxaXa6YSk15eXErERclCFobwW/wQJ947wHrQ5qqiPPHO49RlgFMwcOkgT
	 XFU7fnMsKaDR08ss/+OI/a6/FMiFWKe0CA6TdLMVj3rJ0l76e9ptA6IYA78QX/Sbr2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hVcXpNl8jWDpc3utKEjJo45QJQXwDQ0rLx1VVa2dI+k=;
	b=tQJvbESxtDoXg4eUvpudbYzCigWyXPzpFAWttUUVXxhDkGH+5zmlD7ZtM2KOTFy/YVG8
	 hWocJeFWLgRrOFkQzsmGZIoDDP9ixA9IsXgdkThPtcyUfCPyx5sXWz/hBk2ff5EoTQRIB
	 GjJUnCwJ0+EknhAGzEqeRk4ox6ej6sDfE2DlfVZIel7jrTIe/shZF1vRd9Po1Kaw1vAdt
	 lU3mZ9PXNYDhqd8WLJqy6xNC8db3kydvhoQatMhkt6Vy1cUY5AxECN7gMvzIWzaphDWbg
	 C9PTlw5h2HgJqGUpiH7kDWz651AoEKKXBalQkFK/J4On/sFoHOy6c12MDK4bXT/92kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGfcX47L;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A70606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A70606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGfcX47L
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so2848002eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139647; x=1798744447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hVcXpNl8jWDpc3utKEjJo45QJQXwDQ0rLx1VVa2dI+k=;
        b=DGfcX47LfrNd3S6C9RGB2+NnDMwDW+o+rB9HGFZXArtaMLYnICoVu0MLO4sWf6ogFS
         xmTpkgFLvZxlPMl3wcTatIzi32+wJtsRC96uqJ4mFFBONOarzeqtTTU2sWxgVMH795AC
         YIFTCB224Wzs5SQRAZVuL0BQ4wEIwbLCgzm1SAgzTgnBby0EWUUAlzPYNkKACARx+q0p
         RHCTtSB2s4gqUO10cSX+kbirwL61Mnn5Iu2r+yWlLVLG5cBVqUvQO1B4XTUo5vDz6MMf
         VBLZawX4Uz8FK23O/3AsDnkFpH51qqfz5uckBfibVgiPdYDsplUYQwlDgBXO2WSuC8Mu
         SI4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139647; x=1798744447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hVcXpNl8jWDpc3utKEjJo45QJQXwDQ0rLx1VVa2dI+k=;
        b=d0ulw65uHTgN5PVJxthKC4VNuIeg+jGysTKENIQGwTxQNQp3mkB/Nk/bn8s1xYM48k
         rZrfUkoIJ8ZsBF72TD/zkeh8M7pejlRJZ6DXNB1Ji4D79g5rRtOi99VRbu7opnC3EVWu
         S16kMLT9UuBilEF0zzy2xKERP3wQJoYFRvwNqmXgH3yox9SdDcOhpQQdQ57LFAtysxZ5
         745JNvt8IZbHkKOaED4oiHHMWhAMow1+mxMf3FrsUHM7GYsewEhWwuBr1YOhGf94YHc8
         YGRAL6x0GvnoUv6NAoCpj5iIp80AJizWzmBH/CJPcRO8vE1KuakCs1LtxmI4P0L3FBf4
         9pew==
X-Forwarded-Encrypted: i=1; AL+hErEj17a99w0/Bwz4xmlkr0MkVpboPsAwZ7kZYxGHNhPgFOvJk2r6hg2IFqFiGB8Rc79jw8sdw89QnmofA5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWVfis3tjrQaJz+wbL8EaC8LvYiAeg5/6VK9CiZ3Dg/Y80oU5E
	ybErFPuKftiAS+SGm2jYiRrNQM0AClsMJ3OTWWqTY4ty2po9Mafd5J6J
X-Gm-Gg: AZFdTZcwISzNhk0h0x65/ED1f8KVfJCRSF5dR/lmBhKVwf1UHoAL+03ELF1k99E7W66
	jNfGVjosM2bWF1iiFIYqqQiCDj4laq6Gr/NwsDBFlJSsSI5VjjI7w58tjG2p//wqcDIYThIa0al
	Zm0VJ4NwbFsvsAZqDItXpmk5/aWf8S8+/6Xjo2ywlQpkK+KufjHe5iWrCqkum/wO2nt2N5QA8CS
	AUewhgpgLauWSsCLcEqZoRJZrmtWitOkVGW9o3wC/8qB6dqSNtMrPsbHke0vydXOArVdkcPYr4/
	gingSR29ZoqhX35hpWwuFPPWeEYfrlzeSZBQ7hb1gCmIpejE0XM6HRc+6/jUDMY9gSUPo1XA3Sv
	yEHotOjXQKtkH7+jshBnwMtcAQR2nWpdvVXZXNdAyPGYJOjQzdLHMBiaumodGprImkp8dVcdo+J
	noJJfN6l0PdFLL9Xga96HXNmlALxrvDAfqOU4cCc52SAG+CpcguTYHSp430naKnC+wu2fbP6+Tf
	jgUfolT9pDSDiZrB/wb/dy1+O+2uMFu+ZHQHjOtMJHPaTsQF/R1JUUDXpw0LAyQsuT1e32RLEMf
	EP8CMyyY3d3HY0PMe14OCKFLo6NlwMCUbKfKuF+/pyfxoDtdcyANKRPX5vZlKQ9yTvUnUpme8rE
	hMiWAGTZcpGu/FfUI87deGlu9QhyqZFaC8Ix0vQ6zXH5nwghaTV5zMusu9BGJt18R+1wHHhYvo2
	KhMqxxjIL5n5BpR4EayaF1HOTkGyvdpr1YRQJChVASlgsdUlMgmzwBfsaiBG0wlrZKoef9b4WUY
	R9K0bEMGD3IWQ8QgVQIg28YXXY47SeQlAiy12R63jIO
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr13933222eec.3.1798139646892;
        Thu, 24 Dec 2026 11:14:06 -0800 (PST)
Received: from desktop-murilo ([177.34.164.82])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm52092337c88.7.2026.12.24.11.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:14:06 -0800 (PST)
From: Murilo Scolari <murilo.v.scolari@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] Input: xpad - add GameSir Tegenaria Lite support
Date: Thu, 24 Dec 2026 16:13:56 -0300
Message-ID: <20261224191356.165902-1-murilo.v.scolari@gmail.com>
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

When FLAG_ALWAYS_POLL is set, mirror the XTYPE_XBOX360W lifecycle for the
interrupt IN URB: omit input_dev->open/close callbacks, start polling in
xpad_probe() and xpad_resume(), and stop polling in xpad_disconnect() and
xpad_suspend().

Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
---
Changes in v2:
- Dropped FLAG_RESET_RESUME / udev->quirks mutation from xpad_probe() per
  Sashiko AI review; USB_QUIRK_RESET_RESUME for 0x3537:0x1093 is submitted
  separately to drivers/usb/core/quirks.c.

 drivers/input/joystick/xpad.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b5..f4b9bf9 100644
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
@@ -799,6 +801,7 @@ struct usb_xpad {
 	time64_t mode_btn_down_ts;
 	bool delay_init;		/* init packets should be delayed */
 	bool delayed_init_done;
+	bool always_poll;		/* keep interrupt IN URB active while bound */
 };
 
 static int xpad_init_input(struct usb_xpad *xpad);
@@ -1972,7 +1975,7 @@ static int xpad_init_input(struct usb_xpad *xpad)
 
 	input_set_drvdata(input_dev, xpad);
 
-	if (xpad->xtype != XTYPE_XBOX360W) {
+	if (xpad->xtype != XTYPE_XBOX360W && !xpad->always_poll) {
 		input_dev->open = xpad_open;
 		input_dev->close = xpad_close;
 	}
@@ -2103,6 +2106,8 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 	xpad->name = xpad_device[i].name;
 	if (xpad_device[i].flags & FLAG_DELAY_INIT)
 		xpad->delay_init = true;
+	if (xpad_device[i].flags & FLAG_ALWAYS_POLL)
+		xpad->always_poll = true;
 
 	xpad->packet_type = PKT_XB;
 	INIT_WORK(&xpad->work, xpad_presence_work);
@@ -2225,9 +2230,22 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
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
 	return 0;
 
+err_deinit_input:
+	xpad_deinit_input(xpad);
+	xpad_stop_output(xpad);
 err_deinit_output:
 	xpad_deinit_output(xpad);
 err_free_in_urb:
@@ -2245,6 +2263,8 @@ static void xpad_disconnect(struct usb_interface *intf)
 
 	if (xpad->xtype == XTYPE_XBOX360W)
 		xpad360w_stop_input(xpad);
+	else if (xpad->always_poll)
+		xpad_stop_input(xpad);
 
 	xpad_deinit_input(xpad);
 
@@ -2286,6 +2306,8 @@ static int xpad_suspend(struct usb_interface *intf, pm_message_t message)
 		 */
 		if (auto_poweroff && xpad->pad_present)
 			xpad360w_poweroff_controller(xpad);
+	} else if (xpad->always_poll) {
+		xpad_stop_input(xpad);
 	} else {
 		guard(mutex)(&input->mutex);
 
@@ -2307,6 +2329,9 @@ static int xpad_resume(struct usb_interface *intf)
 	if (xpad->xtype == XTYPE_XBOX360W)
 		return xpad360w_start_input(xpad);
 
+	if (xpad->always_poll)
+		return xpad_start_input(xpad);
+
 	guard(mutex)(&input->mutex);
 
 	if (input_device_enabled(input))
-- 
2.56.1

