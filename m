Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600381;
	b=C5T6K0fV9cWfr2WjyrTiVQD7ug+aTTOFZyrDAq62lLlzK9QKXZ1N4cFliHUsEBaSAwrt
	 JQpa/jawz9hdSd6CKjvYguCpq+4haaxfh0ghX07a9SfYiB9D9i+GyhPThqXYuzB2t1mJd
	 xZSJjMnU/ZquDDSRcOpjTiOc+Kd3TgLjzzKzcTuqd7f4d3H1CkF5uQHoDxPPtZBMk7l5L
	 2xXiQ5mS4NnJsuhh4GGzMEG0DjkwsJqCOqG32iOKYFSyACi3gtZWTh+bv3V5xC3lM1Pb6
	 77C2y7adIf06bOmT5HHCz9stF/GJgUDCvKcGbmnKSa5bJOe0swAsa63ND8SQxO1gnxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=v0ufro9YyxHFxn/69kKDLJykhDukDvCbUMJCLrpk1OQ=;
	b=L2HnTdUKulpV+aCYEM13JEmvg1jpE4BhNTn58BUZvVvVYqVmUuY2865ZHXQ5rd5QI5M1
	 5dV1qlBnqtIMbSbo/sNeX4onyT8+vpOm3Bs3KeVm9Rqx+lXQqPgy/1S10DDRurqEoR2ls
	 QHIFUxnc04OowLxnhRGg7TAFd06smoC6T+Y48LleSZ69hfdksFjBsP4DpLqiGuYH09cJd
	 FG8MdCjl8PPmmQoVTYPW7PTGAihyHo2GQS95+o+kAqKsnOMtSFUGYxi/MeE5bx4BITvik
	 ZWEWjtihxNLommcWA+qKxFsAuop0vMPbD3fv4bktAyuhb++DCXMbl3I3aVT1gf91JrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0NLPT7n;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC7C606A681
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC7C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0NLPT7n
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so421550f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600380; x=1798205180; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v0ufro9YyxHFxn/69kKDLJykhDukDvCbUMJCLrpk1OQ=;
        b=o0NLPT7nYZb68QQtLl/ADxQdjiyyls1xSb+Q0UjkPfP39HAzxax2JrO9KaPTMg1WyL
         ddFptaXDPzgs6rFYTiwNMNpdGf0KbIpizC7kKpqkZX0da7uBE/UEEvY2egaXp0+NeQBn
         C32kQt2bCVN9cXXYpsSWxKK/kfpUAkzXE6GcsPoMemlT7iAvFB/JVryhC5xFVwyYB8e1
         LJejZOIUBTl9WckKszWAZXY1E0o/Gt+DoT0IV48znWjqLihXxrIrTvfFoX6KlyY4ugr7
         63nh3rMe9If79RB15/6k6L12zsRSSr4ZejrTRXb2UMz5+fxhaiAyC18w1tBm/YGwfIk0
         q4/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600380; x=1798205180;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v0ufro9YyxHFxn/69kKDLJykhDukDvCbUMJCLrpk1OQ=;
        b=bhatqeWYrWGp3xjK8TiHVTv/Zc2MiSEoTOMystOwf/2gFHYBOD/siDf8fly/Fvd7Ss
         ajlirZ5KAWgOKFmZjqibSPaXzuk+j3Vwhsr34qO+oOGp0vC+bq+HlZDtNHbCT4VyGYbS
         a/3wenAbr+tKSVpmo8zvjZfeb87wgjJJ6uJWCHER+XzddiZcv7RRJlBIMiJxiQVwu53x
         vSY6tyOQp4t8OwG2NBHUSa3SXkzSwTZdnLl+2JeflRG+Y1pUG6VPyr6gJP9HohhEOrqL
         YiryqNRzO7wK57K7B1TkvBV6Je2q38GEFkwdqjxgs7HPlEy/J/UP0OWtxd7HbLe1RQwL
         Y4Bw==
X-Forwarded-Encrypted: i=1; AL+hErHZPplcHa9y7xxZ7/WJitNbn6zn1wn6FjsucuOxHjWDp1nLnYVW/DmscBk+HkgUbpqrJxrJR1wjXErEYBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEspbCIbOiAzZZ03yrIptczNsMtQVDKJiCDFnNL6xlUEbGPWKjN
	clxg2CW+ibFQYoqrQ56+/cfnzYJfIJccyfSQqIu1gJInSHD1n/7VBr/E
X-Gm-Gg: AZFdTZfWgJaS9/WmzdD3SEgYwCcks6UpegElppfAwTBWLE5Z6ywAbE4jft1Lk2ll0S3
	dcAtv8nI8Iqwzn+mnqSQe2msxoCThHS0QgGMjDkpbCFe7Fd5J9nLNHJXRKedS0E/wjvaHOVzrg+
	VWMeXlpzC8bVf/xromNQSmUZ3UDR70GWnnXeYYlLWX86Q5AkGLOcCcn5X0qXiH2p5uhK3wiBvfj
	yfj8UZVkTxbaVTvW7ErW0ZPdqQyz9bJ/EVxid7o77Qvt8irF0SFw0TW8utoj2i0jwYkAkhDG7OP
	TNfCwzqQ+/S6qXhgFPffs2CZWMENjIEWl1ai4R19i1JYMtWsK6Dn43PY0cZ8ZWQQsDEw5PqqQgQ
	SJTx8ukpddhApLAHjvS77db6DVYvTmDcReJEM/fvGGL1o02xJIWmGfVZmY9iPgTaL388P1c2fPJ
	FIVkGayyl9PhPjvPe5cf3C4AmycSVv3urmQWV8VHpq9uX6/Lmxu15fwRVqNtOZhSP8nfucAb53q
	aQYqKypXQ6zR6UsvQ2b6VB3DLpi6S9Rv/Fl5R/KP+mxDC2ZPXve3fXXVZFrkIS3aEJrzrNFBxta
	ApnLsIgygeJes8C+vrrqqVwzxtsuJYyKBqObSEOrohcKQTl15ak8fSouSmI=
X-Received: by 2002:a05:600c:3492:b0:4bd:9727:14a3 with SMTP id 5b1f17b1804b1-4bd9e0bb97cmr87954495e9.15.1797600379371;
        Fri, 18 Dec 2026 05:26:19 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm20395300f8f.35.2026.12.18.05.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:26:18 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Fri, 18 Dec 2026 14:26:06 +0100
Subject: [PATCH v2] drm/vkms: fix CPU lockup when a commit spans two CRTCs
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
Message-Id: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBBEf4Xs2TVsISCe/A/DAesWVoSSFhsN4
 d8tePb4MjNvFvDshD2ckwUcB/FixwjqkIDumrFllHtkUKkqSNEJQz94fFrdo9d2YixLU+ZGZRR
 TiKvJsZH3brzWP/av24P1vGm2Rid+tu6zXwbaev/tgZDQpJRVaVHlDalLOzTyPGo7QL2u6xePk
 rFQwAAAAA==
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

Hold vkms_output->lock across event handling and the composer_state
update in vkms_crtc_atomic_flush(), drop the now empty
vkms_crtc_atomic_begin() hook, and keep event_lock under the output
lock.  With two CRTCs in one commit this avoids the old begin/flush
split re-enabling interrupts while the second output lock was held and
deadlocking the vblank hrtimer.

Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders via configfs")
Cc: stable@vger.kernel.org # v6.19+
Reported-by: Joel Winarske <joel.winarske@gmail.com>
Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLrMk9E5V8jMf5Q@mail.gmail.com/
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Joel's configfs two-CRTC reproducer triggers lockdep on
vkms_output->lock, or a CPU stall in the vblank hrtimer without lockdep.

Stable backport note: v6.19 uses struct drm_atomic_state * in
atomic_flush(), so context adaptation is needed there.
---
Changes in v2:
- Also hold vkms_output->lock across event handling in atomic_flush(),
  keeping event_lock under it.
- Link to v1: https://patch.msgid.link/20261218-vkms-lock-scope-v1-1-f01390694a12@gmail.com
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index ab8ef23d93c4..42c278760f4b 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -159,23 +159,13 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 	return 0;
 }
 
-static void vkms_crtc_atomic_begin(struct drm_crtc *crtc,
+static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
 				   struct drm_atomic_commit *state)
-	__acquires(&vkms_output->lock)
 {
 	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
 
-	/* This lock is held across the atomic commit to block vblank timer
-	 * from scheduling vkms_composer_worker until the composer is updated
-	 */
+	/* Keep event handling and composer_state update atomic for vblank. */
 	spin_lock_irq(&vkms_output->lock);
-}
-
-static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
-				   struct drm_atomic_commit *state)
-	__releases(&vkms_output->lock)
-{
-	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
 
 	if (crtc->state->event) {
 		spin_lock(&crtc->dev->event_lock);
@@ -191,13 +181,11 @@ static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
 	}
 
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

