Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588790;
	b=d3cxfzKRCtvHDRu51tjOiWSndKxTo0ksN8+D8cqCAr+t3bztlOUQEdi/QJgYIxVwEYpp
	 wrP6wi81FCA76tzHQYJTkF2DDmO0HpQuQrFMYEiNi15wSqh+iaLrerhXk6vmo9MF2/M08
	 nxOs8+FHxlIKbO8hj+yqf+ZhjjaUn4M7RTt+/MchIOw3fTB8sUDjE+w24SSQ/4nMuye2O
	 v+GaLRP/+kc0mdJMEH7mcVxeY5qjhJanmQb3PRvdcN7pstGgWgsI1ICc1xMutMEZK5/a0
	 em2lengtsAZn48J99Y3/2g/tQLhGExJznavoc8GK35rBYfW2p4FHecowsAZBkm07UWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=6q5B+GbFGSpQWJHHB3vn3dl7DLpLZOWIynVKVisIBhY=;
	b=I3y+H2PSWPTqz6Raam0aXq14W93pcniyuVeeyEw9BQLI2Cku6csd1BYRi8KERQRjaGiL
	 sWCNWiDT2SlUCv4bccQsMsYx1Zo/Ok3eTOJjWoL9N15sgiC/7cZbb6+lLozAVfXlZ/rmo
	 YnS220oNyRICmmI0n19KLZbZsFjJg84FWqwjWHC1yrxWWytMF1CxH6FJ0BRj5g9TfYNyt
	 uCmjFoCgx4w5sD4/1ysutxLVtAe+bx0UZq0FFU40P6RiED9Tv4qXrkzf0sI94DtVe1Kqy
	 m4UpG4bvbqE7RgB2+x99LiN9PxboQZyDxMFusFYQwr6u1ha0oWOyRw29z98u4STuZOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lE1HVi1K;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEA7606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDEA7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lE1HVi1K
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55995a9ca3so237989866b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588788; x=1798193588; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6q5B+GbFGSpQWJHHB3vn3dl7DLpLZOWIynVKVisIBhY=;
        b=lE1HVi1KvZHW3gOo0nLlZ8Q/45eVxTic9gi6d9bYkqZoGw6kqMpc6v9bBnmoOHKkg7
         REw9ZHzemMvpbC7bbPRoKlUBXBWWh80i9LozfDumoMLEPTV2B2EB8xsH8bXV/3VQbMZl
         KU/sj1RGxFiAHalE47Qjhru7KMUoOiFZdLZsQkxXneDgY4ycltqAEw0CMcSRRQIcvKBn
         x5ixgVhf8guypjT97tpz7rddd2bDHPKn2gWGQ7siRdD6qOsFeRv3v485V9n0waCF0DxH
         RunzkIAPCrseJzAcanWOKiNIhXEBW28R/ZpxFuO5eK+17frbGBbAVfnn8M2wH1CltWLj
         PzYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588788; x=1798193588;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6q5B+GbFGSpQWJHHB3vn3dl7DLpLZOWIynVKVisIBhY=;
        b=KgbOX8120o/vuI7dSK7eGQuA7uQYhrG9bM7oyEEOMOR7a/ybhY/1sbqkq2BpigYSBU
         1OL2e40cNM6k9LKzCZ18kpPD8xXs0PgoHl9EhxAl/GqXvNH7LqiM89+NbrrfHmiRRwqW
         D/SqnLCsU8r3M5cNd7W8QN+72Ui8Ll6vdaekrkpG731bLZepo7y8m6G33UgbHMqvjf8t
         bwhA0fmuVVrsRqBOrizohijV5Ux2A9ZIEwofRTvCkAkXF7n+1dNpgBoikBV8n2tyQddX
         +FGtm6689CJsIcct+KgF2EqzZo/WXqW7rV3LOpJNaOdxh59N0CycqPOzZ5mq/ub85F7K
         z3JA==
X-Forwarded-Encrypted: i=1; AL+hErHbndBOTJdOtkWm/85NTDsGs1xRYtI37F/DV8g2Vqe+1BzOfhvnNsvWRf26zxz4SdFk1XrWzX/m6XQqUIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGke1cYFKV6UMola8HPDoXBy9JQ/YnUbScfKDmhhNB6bKd+zOUp
	Mi+Yf+lT8Drs/MB83hlcQfROtjIqrcU3pj/uxOyBr3BgUHdGAcQrFfg2
X-Gm-Gg: AZFdTZeXxQSGiQmFumW9b3msQYqIFnaGk5n7kA4zvbM/G2OeSZpu4BqYda8M6XY94v0
	l/DvFmsAjofPwPH2Dm87R5WIJpIWgnrMYqYxFYDIv7InDwd0Oj+a3ZCnmgCp+VhrwrZxEqTVv/A
	PcFJRXDcl7NFSfa3npN8M5wBEAI7azahYWIvbypHQEsatwa4uKve8vZCaZoSfnrMRb6H2W02QDI
	tSArm5AYcXqv1yhw2ftBYfUsjGXhAfs+S4yafvFRnSOcIlNGmKlOi1Qj6ByAGzZFx95mrOoOqfK
	iP846GFx9l/hUDFnq3hpwK0NpWDyKmQiObufuJlSd0OyzXhig/KGlj2fRj9vfrI/9PNRiXzkXm0
	pi5Q3SUXGhEvADUUTRNO4ncA7mH0yLl3xPo9mEOl7reHrFiFe4T+mob7a9BplL6fARsphZglGCS
	TxeyknImmRPeEegEeXxGqfod7V/raHcImKRYXZroRSHhCVsVa1Y8KDYt4jOKPJjUyZ8ILAmE4bI
	oTROBnEIBBUTQCeCAqdaASGBaiX3Vg9leuPX9PV3Lv6ywEnDnD5jFJZUnGkK6QxXJA0g3zdGwLH
	A1Pf0w3zFxT1VO361FJDLJRJcBS317+jQMlD81tCf8RED8TGJUzIqzAg3pE=
X-Received: by 2002:a17:907:3f1e:b0:c56:7855:1f42 with SMTP id a640c23a62f3a-c56a3532fcamr331578566b.14.1797588787511;
        Fri, 18 Dec 2026 02:13:07 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm13568852f8f.34.2026.12.18.02.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:13:06 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Fri, 18 Dec 2026 11:12:55 +0100
Subject: [PATCH] drm/vkms: fix CPU lockup when a commit spans two CRTCs
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-lock-scope-v1-1-f01390694a12@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrDtgopjiVaSLGic6Wo1kqgji3
 Y26/Hi8fwehwCRQJjsEWlnYTxHqlYDtvlNLyE006FQXSqs3rsMo+PN2QLF+JjTGmdzpTMUV4ms
 O5Hi7i9XnsSx1T/Z/ZeA4TpBLbzJzAAAA
X-Change-ID: 20261218-vkms-lock-scope-77f74f231121
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Joel Winarske <joel.winarske@gmail.com>, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

Move vkms_output->lock from vkms_crtc_atomic_begin() to the
composer_state update in vkms_crtc_atomic_flush(), and drop the now
empty atomic_begin hook.  With two CRTCs in one commit, the old
begin/flush pairing re-enabled interrupts while the second output lock
was still held and the vblank hrtimer could deadlock on it.

Also take event_lock with spin_lock_irq()/spin_unlock_irq() in
atomic_flush(), as it is no longer acquired with interrupts disabled.

Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders via configfs")
Cc: stable@vger.kernel.org # v6.19+
Reported-by: Joel Winarske <joel.winarske@gmail.com>
Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLrMk9E5V8jMf5Q@mail.gmail.com/
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Joel's reproducer creates a two-CRTC vkms device through configfs.
Lockdep reports the nested vkms_output->lock acquisition as possible
recursive locking; without lockdep the CPU stalls in the vblank hrtimer
interrupt.

Stable backport note: v6.19 uses struct drm_atomic_state * in
atomic_flush(), so context adaptation is needed there.
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index ab8ef23d93c4..3aa6d4f59bda 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -159,45 +159,32 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 	return 0;
 }
 
-static void vkms_crtc_atomic_begin(struct drm_crtc *crtc,
-				   struct drm_atomic_commit *state)
-	__acquires(&vkms_output->lock)
-{
-	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
-
-	/* This lock is held across the atomic commit to block vblank timer
-	 * from scheduling vkms_composer_worker until the composer is updated
-	 */
-	spin_lock_irq(&vkms_output->lock);
-}
-
 static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
 				   struct drm_atomic_commit *state)
-	__releases(&vkms_output->lock)
 {
 	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
 
 	if (crtc->state->event) {
-		spin_lock(&crtc->dev->event_lock);
+		spin_lock_irq(&crtc->dev->event_lock);
 
 		if (drm_crtc_vblank_get(crtc) != 0)
 			drm_crtc_send_vblank_event(crtc, crtc->state->event);
 		else
 			drm_crtc_arm_vblank_event(crtc, crtc->state->event);
 
-		spin_unlock(&crtc->dev->event_lock);
+		spin_unlock_irq(&crtc->dev->event_lock);
 
 		crtc->state->event = NULL;
 	}
 
+	/* Publish composer_state under the same lock the vblank timer takes. */
+	spin_lock_irq(&vkms_output->lock);
 	vkms_output->composer_state = to_vkms_crtc_state(crtc->state);
-
 	spin_unlock_irq(&vkms_output->lock);
 }
 
 static const struct drm_crtc_helper_funcs vkms_crtc_helper_funcs = {
 	.atomic_check	= vkms_crtc_atomic_check,
-	.atomic_begin	= vkms_crtc_atomic_begin,
 	.atomic_flush	= vkms_crtc_atomic_flush,
 	.atomic_enable	= drm_crtc_vblank_atomic_enable,
 	.atomic_disable	= drm_crtc_vblank_atomic_disable,

---
base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
change-id: 20261218-vkms-lock-scope-77f74f231121

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

