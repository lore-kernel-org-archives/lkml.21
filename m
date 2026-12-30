Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629086;
	b=uft0AqEEfnXg+8j20U7Qt+2vlfPWoWQZrbXKY5pjEVCsedZ1V7mKRL1dGkRIJEHXvfQ9
	 EYDTMz6db838Fo4L2btWWJEqjeAGkAQZQuM7woCyK5D2qHxnmzppsrCBuO3tmhFwnQ21t
	 y/2USGBEPwr49A23YkXQjmnIqlzti/IMh5DoGHDTvbiOLneffTSE4RHzdFmA7M77Z50EL
	 ThZyZ6lQqhfIIQwH8h+rw8gnaPqZNwGeNGk8/hsTypSXQ/+muljWiet5P4kFQNkXJ8To6
	 zQ+Y0Lc3OPIGtYONDjO8G+tFtmBYynGPi2v3ezU8m+VErP9cIQIeH86/OvM1/gyILNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=v8CU5gy7gaLZbk53BsSC46xiElnkP2ullI/9GetMM6E=;
	b=UeAuBAJtdSwfLysvCkNR7nDxjU+OM7Swh0eJhipq5AtfBdjUseyor++KryLUTjbX2eO4
	 h2d4dSsHRrPCUozfxpGyF9B3XHsy9JPk953skgH69QHxtqvtBOUTVBa1OIwZO1IYAXZZC
	 fVIkXEJTZqnZGJN0zhyyZjq/17d1pxYhifxABMdrR2R4K+42InE0o2z/iRMTZGpvy9byo
	 z2xVSzl+Hany683MiXD34vLQy8oWeDN68PKPXp1hqIqa77uofZUH+c0eau+TRTs9caKoe
	 8nSf/tCy1HYCLjSOmB3Off4Ypy0R1B8EfYsrLjfddd96W8WsJexa/4OuxO89OlJ2rTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKh+kKoO;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402B8606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 402B8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKh+kKoO
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1d6231bbce7so2116822c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798629085; x=1799233885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8CU5gy7gaLZbk53BsSC46xiElnkP2ullI/9GetMM6E=;
        b=kKh+kKoOQ6CetR2X58VsEu9fjEgRM2YbmTkbQn+vgj34kfTn31DJ18pxZXOPJCbiaa
         n1ZhifoW7U/iouNneFhoHB0vF7g2W0ODYTGwHW9T7apjV/3SFkkoutJoIcGxoegznOZ1
         vklokuvQFTDw6chqA7C5bDHjO5EgbokYkoWNbWZwWCA6IGG97r6WTgNYrBv2BM063Nx0
         fDlarkKoXDoHrrZnmLs1eWzvnWuA4DZc0XlVJYCKz5TO1WaqnDUQiQSMzjHF27ZrxED2
         ka7xcdH0UEpHyPHpNXc3UuHZwMpkrAIvdbGijY6B2RnaOzaoD1EXndczKVtgR/ynlv3L
         P17A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629085; x=1799233885;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v8CU5gy7gaLZbk53BsSC46xiElnkP2ullI/9GetMM6E=;
        b=C9R5aO6FcYFKPO+4m2VJV+hRtjpiqljg6oJrVT9AKyGR1Ky9MREvgl5uyHHg/zGpcF
         /7xVy/4/LMEMRb2ZlmGUt9DOcf7xtfmUSBYZm/OvIL3IVC1bM4vVXkZO+aBUMZPyX8LX
         GP2cr06ie2QlTSHvVxKRNLrarf2i58DmYXPNbGFusomLIi5XbOvDlyRG9S8MtQk03CWS
         vJln483uDM5ihgbSvRqJJVDeELwaQN66M2ipVHffza4rMwaF7UkMIpKw0LsIaZMzoEc9
         X+07ACwgw/2ErGmkWxv0bKU6LbmOqN8CkV+mLcxE0O6BGJcc2waglK4WfOfbh1Y0SD8a
         M60A==
X-Forwarded-Encrypted: i=1; AL+hErEVSvhp2gslcvSbR3oxp5rz6l1XgywyjELG02zRx+hdUsKjWlE2Amg9F/m3WcAiEtGVX+anzDyU7fhIUSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoSs/sZo8emN2yNVbi8FANfLna8ogZHzdjNjKLB5Y7TWylAW2o
	joCAUqPdH8O2fwbF3LeBs7u7wJ6UFl0sXYcnZFC2XYYCbgfBTTZMBezlbBlj5IJHQ6GOYA==
X-Gm-Gg: AZFdTZfyHm2ovzDsXv8jkwNpvp1duxScvzq3DPv9yScLCoKQaV3gHyHUIt23O2GxE55
	JT0YgArbt4t5fvoMQUQtzDDivFrKMzddoyzIUuFsOiX79BP+mSWRDGoSUZ/dFichcER7Q/1L96h
	+3xthSQdPf42gGjvJ++ei3YZCzkuP8RIW//rzKthx5dItie1rLX3TM1Zs5dBI2b0r8outtpf4e2
	568O7QLJCeAEY5Mj2uNczdp3V55fQSTrPg17WA8T/0a/NZbvLa8qg1QXHhpBq29azrGxPsPEyBt
	8a1E7wahYbgGp762InMzTWiHfvXslrv9fFEfMBReCNsMwtLBu7NGgp7MpiGLD3/znbGN3lbCzR/
	fNbY/09PALKrnkGweJ54P6mb9pkVX/uoAmoeKwQyeVof4V2sQ1mF5x3dnPbW9IXhaJDxMIOAsO9
	2Hs0IH9Gbd3hGTtpCKTTbq3DenAVstE6RHM47aqMw86ztE9kS/jUkY2lNjS6xmPDhQuPghmLuhO
	S3CMdDYdZgRAE8Bs0h67HZrkRrcYyyXfQ6LQPgwsBmnyneqQDsXtG1RrIp3icgOwdDaSLoZe2md
	R1kTfechDW7XsecRIy07/u6jryUoXpmz7EkZC68THGqJCTGbqh2tMvMwVL/c/gTRy6Y0YH04ioj
	35jP12gsgePlH8qpafjvKziBm6TY8VZfguMMGZpk6HQdSppUglwxgPcEwKNTzSjDQEPrn95bMrR
	5uNy9flfPBorRE4QX/nRFDDbjgzp+OPLcqCwLmAkYWqLglCQN+Kzy+M0FVJXoZy2LnbFXv060zm
	0hUdiivVeU7rwsicMmeuGaw0pV9BZEKTOHslA==
X-Received: by 2002:a05:701b:4586:20b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1c9b94df411mr24582443c88.31.1798629085189;
        Wed, 30 Dec 2026 03:11:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (200-149-63-10.user3p.vtal.net.br. [200.149.63.10])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm95302880c88.3.2026.12.30.03.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:11:24 -0800 (PST)
From: Gabriel Aguiar <gabrielaguiar96@gmail.com>
Date: Wed, 30 Dec 2026 08:11:21 -0300
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Guillaume Casal <guillaume.casal.42@gmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] Input: xpad - support the trigger motors of Xbox One controllers
Message-ID: <20261230-ff-trigger-rumble-xpad-v2-1@gmail.com>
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
The rumble packet already has fields for them, but xpad always sets them
to 0, because FF_RUMBLE only has the two main motors.

Use the new FF_TRIGGER_RUMBLE effect for them. The packet sets all four
motors, while each effect only has two of them, so keep the last values
of the other two.

As with FF_RUMBLE, all devices of this type advertise the effect, because
xpad does not detect which motors they have.

Tested with an Xbox Series X|S controller (045e:0b12) on USB.

Claude (an AI assistant) wrote the code, the test programs and this
message. I reviewed them and tested the patch on my hardware.

Signed-off-by: Gabriel Aguiar <gabrielaguiar96@gmail.com>
---
Changes in v2:
- Rebased onto dtor-input/for-linus, which now scales the main motors to
  0-100, so the trigger levels are 0-100 too.
- Read the trigger magnitudes in the switch, like the main ones.
- Added the base commit and prerequisites for the build bots.

v1: https://lore.kernel.org/linux-input/20261226-ff-trigger-rumble-xpad-1@gmail.com/

This depends on "input: force feedback for trigger rumble motors" (v3),
which adds FF_TRIGGER_RUMBLE:
https://lore.kernel.org/linux-input/20260731054159.1982164-1-guillaume.casal.42@gmail.com/

 drivers/input/joystick/xpad.c | 44 ++++++++++++++++++++++++++---------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 06a68f7a9..a9a1213ce 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -1561,14 +1561,27 @@ static int xpad_play_effect(struct input_dev *dev, void *data, struct ff_effect
 {
 	struct usb_xpad *xpad = input_get_drvdata(dev);
 	struct xpad_output_packet *packet = &xpad->out_packets[XPAD_OUT_FF_IDX];
-	__u16 strong;
-	__u16 weak;
+	__u16 strong = 0;
+	__u16 weak = 0;
+	__u16 left_trigger = 0;
+	__u16 right_trigger = 0;
+
+	switch (effect->type) {
+	case FF_RUMBLE:
+		strong = effect->u.rumble.strong_magnitude;
+		weak = effect->u.rumble.weak_magnitude;
+		break;
 
-	if (effect->type != FF_RUMBLE)
-		return 0;
+	case FF_TRIGGER_RUMBLE:
+		if (xpad->xtype != XTYPE_XBOXONE)
+			return 0;
+		left_trigger = effect->u.trigger_rumble.left_magnitude;
+		right_trigger = effect->u.trigger_rumble.right_magnitude;
+		break;
 
-	strong = effect->u.rumble.strong_magnitude;
-	weak = effect->u.rumble.weak_magnitude;
+	default:
+		return 0;
+	}
 
 	guard(spinlock_irqsave)(&xpad->odata_lock);
 
@@ -1621,11 +1634,18 @@ static int xpad_play_effect(struct input_dev *dev, void *data, struct ff_effect
 		packet->data[3] = GIP_PL_LEN(9);
 		packet->data[4] = 0x00;
 		packet->data[5] = GIP_MOTOR_ALL;
-		packet->data[6] = 0x00; /* left trigger */
-		packet->data[7] = 0x00; /* right trigger */
-		/* GIP actuator levels range from 0 to 100 */
-		packet->data[8] = strong * 100 / U16_MAX;	/* left actuator */
-		packet->data[9] = weak * 100 / U16_MAX;		/* right actuator */
+		/*
+		 * The packet sets all motors, but an effect only has the main
+		 * ones or the triggers: keep the last values of the others.
+		 * GIP actuator levels range from 0 to 100.
+		 */
+		if (effect->type == FF_TRIGGER_RUMBLE) {
+			packet->data[6] = left_trigger * 100 / U16_MAX;
+			packet->data[7] = right_trigger * 100 / U16_MAX;
+		} else {
+			packet->data[8] = strong * 100 / U16_MAX; /* left actuator */
+			packet->data[9] = weak * 100 / U16_MAX; /* right actuator */
+		}
 		packet->data[10] = 0xFF; /* on period */
 		packet->data[11] = 0x00; /* off period */
 		packet->data[12] = 0xFF; /* repeat count */
@@ -1649,6 +1669,8 @@ static int xpad_init_ff(struct usb_xpad *xpad)
 		return 0;
 
 	input_set_capability(xpad->dev, EV_FF, FF_RUMBLE);
+	if (xpad->xtype == XTYPE_XBOXONE)
+		input_set_capability(xpad->dev, EV_FF, FF_TRIGGER_RUMBLE);
 
 	return input_ff_create_memless(xpad->dev, NULL, xpad_play_effect);
 }

base-commit: 66636b9305904d97a0bb8ef9bbee2a8619f80947
prerequisite-patch-id: 07121ab05803ed19df76e29050e876ad5622c3f5
prerequisite-patch-id: 6b0b7bd93395f01e6c62790385cad98fb0b13ee7
prerequisite-patch-id: 98fabcfeec5d980f9e9c65c03f0ce1850d6c79e8
prerequisite-patch-id: ab91a5397f4878c34bbeb6c00c64dc867cc88ff5
-- 
2.43.0

