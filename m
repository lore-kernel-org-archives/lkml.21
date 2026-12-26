Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326791;
	b=lbUNODs4N9hmDb1Gc2aF6oy1hGHla3kfSswd9nHjbUY8TNWe7tkU2NJR2BSl9L8DaV3x
	 sZu/Km7GdUOTx225g5TW8NRt9Q6DLr3MZUofR/TxJVFgUzTk0oFnNXQwkeZg0rug25iFn
	 VMCWuHypVsbfL7e3d0JoyHQwrZe+lguCv5uB9kVxcBLJllGaVDWc8Kj4c4w46vBdR82kq
	 XPJX/IYsVrjr1CscBIixA3xbeQfqvj3RSFBnuMhC7LlA9NoIq2XES3B4fVVXCM2mIRcMk
	 dyP3YeGX0rmVrMXjWDIPVDg3YeQhCeU80tyhhCZIJ6fExoczjU0LnrT0mvWqz9vPVHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=meZA407NYU0PFoNwzOOK9SLarZ3EgamEecwFm6wX3A8=;
	b=0Z64hWjdy9GjmIE70ZHWJGm/gRcPxFJojZ/MNCNSgYwvyDKVwyvQNd2V9Je6yFLqJhvJ
	 kLWemP92TrQryyv0AkeRLNwyoLSfiNnRcayIx2rM6ix252nMKXdTIsmzm7N51GHyLa3UQ
	 pnVk8YxJq5m5bw6/8Rs4FRSbZxERYysQ9OX6E5lnK3/yIfoOUKAdrKaje0oTM8GtZndU0
	 EGNuLsuWfHrME98GL9H2NbyYc5UYf8Yuq10TEhpqF2K9XQ7+juMU7EStYX7Y3UfVwRog+
	 N/HSm36xRT/4H0Js2SaCFJJoL89KgNbzZ83Vc/iQLFkgZbRvmVwXQ0hMLkOJ4qZ74dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w0otld8t;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5007606A334
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5007606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w0otld8t
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d03109f4cso3564887eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326790; x=1798931590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=meZA407NYU0PFoNwzOOK9SLarZ3EgamEecwFm6wX3A8=;
        b=w0otld8tf36T9KGGC0xy/BfYF3EHjlWGEwmAHVZ6UiT/U65pAVygqRmgwXsIaaySpo
         plL2OFc8gLjGc7bJkBPc2Q/4Du7mEVz7sL1N6zpqebPsPYIvJN+8OalT04Iuug/BuQAF
         wZclIjZMAkGI87eAXVkWhNZwIkMj4wNpgfFdmQycHKsPJJKA1Kjco2KM7X9AEL6T5opb
         VW8EuG+I1F6hDTRitATOp/Jt3G/j14nc/HAs25t+4u63BfD8kc+JCwtYd242fYo9SIm7
         IuXJKpuKKeNvbWDLS+2Eze2TBmZqinVL3654FZFyMj3MMpqg6rOCOmexzgwNqgxnk0P9
         OqcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326790; x=1798931590;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meZA407NYU0PFoNwzOOK9SLarZ3EgamEecwFm6wX3A8=;
        b=vR2qo1XeKZpbY0mszI7YZ+cwycIBTKY/WvQkr6E25T/BRhZV2wYdlM1E8vL+bKwKIz
         9azs35EDUldZp+hPWuOrprW5qOnudibaDvSF1HNsPOk9a8xP/IoyylXmPwkN+x+aXZoW
         WZ98Hkr+nDMbqHSYiefypWgVnj+6ib5ofUXOH35t3CVFyFNQywHy7ABYQODKdKJSsxlN
         +GZyCe2jI9socwJAmT9Fi5xSGQ/9EFnrKHkf/JuyLwg3Nz/qhJ+3k3d8OpJs9rV7ETZK
         VsaTXUJN0f29WsudAHOjAFkUv+KbaYp6fc7w7n/zPhVRDqUbLXvi4j41tsP6YRXN5hVh
         Cgtw==
X-Forwarded-Encrypted: i=1; AL+hErGBcUEIMfq6tYrzVzHCXA3IJ1D4U4xMwE8vEJqHG2+hXwJGVtZkl7Pu6K0B7n5KbnUzY9weDMSw0BatuXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa/6Lr5yGLlkn+jrwkmH5+gZ1vLRR9Leqs7uk8Vy9fnmEOKv3u
	U/BKD34kAt8XustYAmA172m4KFQJAvVs/NIf3+L3YTiMJ11Tha5AUmeq
X-Gm-Gg: AZFdTZeg1P9JZRh6CLz0ISn1djYIMjv6BEaJ3OMZgEfhbc99VcKT6oHf2TQNQ0LcQ24
	CkcA35yZCAETp5j25QR6k7tTPW4qILJy2Ni4flsR52160inWoP95RELDxbumYlNop88/jw6h/Va
	lK61ZLgHiWifqg4z9jZwm0fGAXMp2f7qdZmK761HyEyMdqhXWu6yZSwNoFyW7I8tOYtwWi0CD9o
	6GOsDF0u8xEwclPxhYtPOkJnolRvxFbU6cNEFpnmk9UIs03tH86hFKoR0E215egZxPDFDElufu7
	SUgOh98QnDuCBkAYMT3JIChpC6iEnkW1M98etJnv7lLdQwEjyK3+P8KLc8/wfF5FXAFSwmmDAZP
	vfIqCDMYhh18kl8p0sqPiD9I6IaukEvem9yWesFQZAw6BQJNKZ4FaNp6ml3n/dLvi2hMi1Mg3kO
	IOfjoZS5nr0DtrGOv31qqCArJHYF/XxHx7HA5N5w627MO8xpDh858IFiOrFGW60iF1SwlPUb5NI
	btLzclYzfz66gvo3ayRe0zoPBHnb/cQFLO5wP9PGHzfkPJfg9R3Xlf4h3kytAk/YRYkcCZpJCbt
	sTPgu5e+C9JVwVrXsFPHLfP6CSMeuZiGLKS4aBVX+sJhy79I1wAI1b4yyzrVDaRYc3tfyl5Ojwz
	KrBbGD+lqSk5F1EsVWnla+4Uii1jq6HnV42G43z5UyHB8WO3sF0v4xPW5uEt8ReFh5B2hrPkGQl
	EcspvQygMkwhgYNhW8z+gViagbIpl3PEBUwURSBwN9wGxKwtgqS+AraOZE3lMFv0LUnpnY5s9Vg
	8lbcnbGYAAlEacn0uDwxA==
X-Received: by 2002:a05:7300:8c2c:b0:376:a6d7:8f6f with SMTP id 5a478bee46e88-38b182d3a6dmr24043148eec.17.1798326789834;
        Sat, 26 Dec 2026 15:13:09 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (200-149-63-10.user3p.vtal.net.br. [200.149.63.10])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm37063651eec.23.2026.12.26.15.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:13:09 -0800 (PST)
From: Gabriel Aguiar <gabrielaguiar96@gmail.com>
To: Guillaume Casal <guillaume.casal.42@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 20:13:04 -0300
Subject: [PATCH] Input: xpad - support the trigger motors of Xbox One controllers
Message-ID: <20261226-ff-trigger-rumble-xpad-1@gmail.com>
In-Reply-To: <20261226-ff-trigger-rumble-xpad-0@gmail.com>
References: <20260731054159.1982164-1-guillaume.casal.42@gmail.com> <20261226-ff-trigger-rumble-xpad-0@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xbox One and Xbox Series controllers have a motor behind each trigger.
The rumble packet already has a value for them, but xpad always sets it
to 0, because FF_RUMBLE only has the two main motors.

Use the new FF_TRIGGER_RUMBLE effect for them. The packet sets all four
motors, while each effect only has two of them, so keep the last values
of the other two.

As with FF_RUMBLE, all devices of this type advertise the effect, because
xpad doesn't detect which motors they have. The values are scaled like
those of the main motors.

Tested with an Xbox Series X|S controller (045e:0b12) on USB.

Claude (an AI assistant) wrote the code, the test programs and this
message. I reviewed them and tested the patch on my hardware.

Link: https://lore.kernel.org/linux-input/20260731054159.1982164-1-guillaume.casal.42@gmail.com/
Signed-off-by: Gabriel Aguiar <gabrielaguiar96@gmail.com>
---
Depends on "input: force feedback for trigger rumble motors" (v3):
https://lore.kernel.org/linux-input/20260731054159.1982164-1-guillaume.casal.42@gmail.com/

 drivers/input/joystick/xpad.c | 38 ++++++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b522..78494a3e4 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -1550,14 +1550,23 @@ static int xpad_play_effect(struct input_dev *dev, void *data, struct ff_effect
 {
 	struct usb_xpad *xpad = input_get_drvdata(dev);
 	struct xpad_output_packet *packet = &xpad->out_packets[XPAD_OUT_FF_IDX];
-	__u16 strong;
-	__u16 weak;
+	__u16 strong = 0;
+	__u16 weak = 0;
 
-	if (effect->type != FF_RUMBLE)
-		return 0;
+	switch (effect->type) {
+	case FF_RUMBLE:
+		strong = effect->u.rumble.strong_magnitude;
+		weak = effect->u.rumble.weak_magnitude;
+		break;
 
-	strong = effect->u.rumble.strong_magnitude;
-	weak = effect->u.rumble.weak_magnitude;
+	case FF_TRIGGER_RUMBLE:
+		if (xpad->xtype != XTYPE_XBOXONE)
+			return 0;
+		break;
+
+	default:
+		return 0;
+	}
 
 	guard(spinlock_irqsave)(&xpad->odata_lock);
 
@@ -1610,10 +1619,17 @@ static int xpad_play_effect(struct input_dev *dev, void *data, struct ff_effect
 		packet->data[3] = GIP_PL_LEN(9);
 		packet->data[4] = 0x00;
 		packet->data[5] = GIP_MOTOR_ALL;
-		packet->data[6] = 0x00; /* left trigger */
-		packet->data[7] = 0x00; /* right trigger */
-		packet->data[8] = strong / 512;	/* left actuator */
-		packet->data[9] = weak / 512;	/* right actuator */
+		/*
+		 * The packet sets all motors, but an effect only has the main
+		 * ones or the triggers: keep the last values of the others.
+		 */
+		if (effect->type == FF_TRIGGER_RUMBLE) {
+			packet->data[6] = effect->u.trigger_rumble.left_magnitude / 512;
+			packet->data[7] = effect->u.trigger_rumble.right_magnitude / 512;
+		} else {
+			packet->data[8] = strong / 512;	/* left actuator */
+			packet->data[9] = weak / 512;	/* right actuator */
+		}
 		packet->data[10] = 0xFF; /* on period */
 		packet->data[11] = 0x00; /* off period */
 		packet->data[12] = 0xFF; /* repeat count */
@@ -1637,6 +1653,8 @@ static int xpad_init_ff(struct usb_xpad *xpad)
 		return 0;
 
 	input_set_capability(xpad->dev, EV_FF, FF_RUMBLE);
+	if (xpad->xtype == XTYPE_XBOXONE)
+		input_set_capability(xpad->dev, EV_FF, FF_TRIGGER_RUMBLE);
 
 	return input_ff_create_memless(xpad->dev, NULL, xpad_play_effect);
 }
