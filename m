Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970004;
	b=QXaHPLauMETpLTfDLcUEH1J6qok4f68uH2LZTbBbC/Ah0DLtj2RqnnVMnvD0RFfe5dp3
	 tjUQtK4Vi5PCFJzoClg+9pOrYQ3Ml8T7xNZ5W+nwcYbG6VijnO8rA6A0GbcpQfDokYU6L
	 gLDYKqnEYaEsEbYyZBWh+gllR3m4dqIoSVfZBrz7GEaciONHwiCK3KVKpUKxrJcPne8cI
	 H67RhYknBKuHkT/Yo7xNzsjQkxL4xPMbF0RGDzjYiUWz2Ag90api/LeLY4fCUtjhzg98+
	 ZBmTANbVZ4j8rCKAX29/aZVaCZU2NVLASzak/pi2OdBRVbLGvRa5WPP6qH7e/xA7b3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8sfeznvovWV0UGb5SY3CLewdtB470rPtY+L/KdCLTmE=;
	b=IR5K9dqW5Q2tnp04HwFAjolEN3SjaBsOov6DW5TO5zfxl+cjd6oW/GijeeP7SU17Ga/a
	 gwLzAt5CWIMvBLtbfQ4V8ZOMNTnfNsJTHxqG4GS7w9yn1T+f/PVIcWy5UFuInCKQ4pxXe
	 W3LsaL/sTcju/654WrLHcx7EGdL8CKdR9zdKJ4OxlOmzkRWcCWQ0KZAfHTYogtaYnlCST
	 WwVTFtMXbCV2bsMHJmEDedWqMFMxF15i2VTQgRIJNdTsomfs9E6P7xehrIA2fInXXDu0Q
	 nY64jUiI5WIttA/cy/qnFSJmFTC6Rd0VF9cxhHWISwUMA3Mdhs56VrmZEFO4pOHRmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kuN0tF4P;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE05606A68C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE05606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kuN0tF4P
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef23c94113so1062982f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970002; x=1798574802; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8sfeznvovWV0UGb5SY3CLewdtB470rPtY+L/KdCLTmE=;
        b=kuN0tF4PZmlorCQP28IQfNCWPxqpm6GnECAsT1f4sj0ZNnnhn7zVyRaSPFBmMv+g2v
         mY33K9/Ms55mpNFUDvO0ZdJlpaZ5yOjOPJBppsBvEbB1tqfB68pfmA7H1ceIFRWfTg+/
         nZFgnc0GcePb01QVTGdERfJi3/ffFZRImwMGUBSGyIdNzHcUTQFJITQocEZIuih+FFj9
         ojh5VDaytMuvDCiMgdZiUw1OcEqbstmapnfhU+OJLCL6wZy2HlhDxC3Ozv++uXM/xWSK
         yXBxGZ1MIBLokSqiqSaCz4QzgzOdArS7xdZAT7d/5zrwdWPgLnwENJbUmbrob+jmXY27
         qQIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970002; x=1798574802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8sfeznvovWV0UGb5SY3CLewdtB470rPtY+L/KdCLTmE=;
        b=cf7L83+MVEJWlhIz0IzGleBenOTsDsJQXItYSauSmhNqG7gU9+kEylY7NIA1yQZ2RQ
         9wU1f1dlaGbhQMCUXSLt2Zcl2W6NiC6vIPMjBlWO16z5wPqfx5ux2TgHasd76NgUbLQE
         Rl86Ut9ojl+vKA9zjjceBGBVhlQGW1GkCUK8yDN/tFkr57jiWOUhiT+5BdWj9npQMMMn
         70zcSIF16HnBG1mz9PVOsrFUcnfnN++EI0yMAOSuw2ogdB6fr85LzF1+N911NpetVksj
         odNTpMo+i2tKEmXMBxXvWFwICNFkIZEKe6syec0FXQ36LrrOXJRkNtnvMc7PF+tbI35G
         tDxA==
X-Forwarded-Encrypted: i=1; AL+hErGxscxvfD2oPkcVl0DrovM4OJmLG8DKFf2wSY8tlLeRgpm8WHs9hFOB2brZcyyMYbmE/Py5rN73e5wBRaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrDrPpKmYZlnMMM/GlFAehFejxkK/4bM/JVt0ZjYKjYdX2EMWP
	Ck1fksgN4tayfd1N1eIr7npXxFHPg6N7JbAnp5H6HOBlhes2WcYILC9jbCjJb0jd2UE=
X-Gm-Gg: AZFdTZeAy5q8d/ivqT1Y1HmgdSmTxUR7DaI5g1vOuNiQR5pew2iYIz/XMAAfGAJKLCF
	xSNmQHxS+XzDmiC+AVrNCeyyMNAJCjH6oNVGhGRPPCIiqHSbt5K/MhbtJujYmHDB+LrhuL60XNL
	u3YZjmUtTF7jry4btLGQqTf3t47ShS4uuBSXi3UkHGEHlMRF/5ujJiXeIRuH0wBrxfveMIwKmYO
	bKSz/rwAWhFIbBoK4rqOw591CqgXfDEczhC53cD+B7ZVp2bK+kbZ7oUdOiDmzssGWaWMbkQf/hg
	Gg7iB/Qsr7oZIOQmezGlSEQfVius7p9lsILzey6p3afYWQYDjOh9LVihozcYOQDuM3UgHzcxNAk
	LR+F2sDfxZoFEz9EXHVZsxJFweS6KnyTvIYg7Y6hq8zcWXPJyHlmmoI6hlfz+V04ZbMj6WaO8SL
	FyUii4cBv8duHXHG5rfyiMu/jWHzxzx/LDD6M1UDRp/W6FSrC03qbZAgTDWQFpIMheAhRa5V11q
	fv7Bg7Pk9b1t2UwTmkb7cZue6CLK9MtKvfbQRK6zwKxJ6sUrfd9/L3gXdd0y1f6hxDL+3ZOoKVP
	76VfDFOLoU/t9AHXInVQinUv5nP7QhdrAXuOUxiadR20MuJkwt7UEN0wrp2AL+L+6pH43az9
X-Received: by 2002:a05:6000:4702:b0:4ef:495a:396e with SMTP id ffacd0b85a97d-4eff7a21c2amr9809974f8f.5.1797970002211;
        Tue, 22 Dec 2026 12:06:42 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:41 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:48 +0100
Subject: [PATCH 4/8] drm/meson: stop vsync and planes before completing a
 pending flip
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
Message-Id: <20261222-meson-flip-fixes-v1-4-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=6924;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=90//sFDbXXB8ho3FqJhARSsn8V+Kc8jdfxW4JyCmQrw=;
 b=Vd7516SRfoiJtLUSuH+so+wBOJbTneJZsEfxU/Cz1o9tQDukvvwPzqtL37cCGeBXXTXLZy2pP
 nRFU3xWFG+yBRCrHNLi14yoYW5LtuV+yo1rPshEILBuwR9yMsv9s5DZ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

After a flip timeout, the IRQ can take the pending event and drop
event_lock just before a modeset sends the disable event.

Drain the IRQ and disable the planes before sending either event.
The primary plane disable callback removes OSD1 from the blend but
leaves the block enabled. Clear its enable bits before completing
the flip so the encoder can restart without fetching the old buffer.
Skip the second plane disable in drm_atomic_helper_commit_planes().

Ignore a late IRQ before it can program the planes again. AFBC can
keep vsync running with vblank off, so clear vsync_forced and stop VENC
vsync directly. The vblank callback reads this flag outside event_lock.

On G12A, stop and reset RDMA before plane disable rewrites the AFBC
table. Reset alone leaves the trigger armed on VIM3.

Fixes: 031cb26cef49 ("drm/meson: publish pending plane updates with the flip event")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 64 +++++++++++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_drv.c  |  4 ++-
 2 files changed, 49 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 7756bd0c1a02..b13067fce43a 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -10,6 +10,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/interrupt.h>
 #include <linux/soc/amlogic/meson-canvas.h>
 
 #include <drm/drm_atomic.h>
@@ -64,7 +65,7 @@ static void meson_crtc_disable_vblank(struct drm_crtc *crtc)
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
 
-	if (!meson_crtc->vsync_forced) {
+	if (!READ_ONCE(meson_crtc->vsync_forced)) {
 		WRITE_ONCE(meson_crtc->vsync_disabled, true);
 		meson_venc_disable_vsync(priv);
 	}
@@ -252,6 +253,10 @@ static void meson_crtc_reset_planes(struct drm_crtc *crtc, struct drm_atomic_com
 	vd1 = active && priv->viu.vd1_enabled &&
 	       !drm_atomic_get_new_plane_state(state, priv->overlay_plane);
 
+	drm_atomic_helper_disable_planes_on_crtc(drm_atomic_get_old_crtc_state(state, crtc),
+						 false);
+
+	meson_crtc_disable_osd(priv, 0);
 	priv->viu.osd[0].enabled = osd1;
 	priv->viu.osd[0].commit = false;
 	if (priv->osd2_plane) {
@@ -263,6 +268,33 @@ static void meson_crtc_reset_planes(struct drm_crtc *crtc, struct drm_atomic_com
 	priv->viu.vd1_commit = false;
 }
 
+static void meson_crtc_stop_vsync(struct drm_crtc *crtc)
+{
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct meson_drm *priv = meson_crtc->priv;
+
+	drm_crtc_vblank_off(crtc);
+
+	/* AFBC can keep the VENC interrupt running with vblank off. */
+	spin_lock_irq(&crtc->dev->event_lock);
+	WRITE_ONCE(meson_crtc->vsync_forced, false);
+	if (!READ_ONCE(meson_crtc->vsync_disabled)) {
+		WRITE_ONCE(meson_crtc->vsync_disabled, true);
+		meson_venc_disable_vsync(priv);
+	}
+	readl(priv->io_base + _REG(VENC_INTFLAG));
+	spin_unlock_irq(&crtc->dev->event_lock);
+
+	/* The IRQ may have taken a flip event but not sent it yet. */
+	synchronize_irq(priv->vsync_irq);
+
+	/* Reset any replay already triggered before reusing the AFBC table. */
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
+		meson_rdma_stop(priv);
+		meson_rdma_setup(priv);
+	}
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -272,10 +304,10 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	DRM_DEBUG_DRIVER("\n");
 
-	drm_crtc_vblank_off(crtc);
+	meson_crtc_stop_vsync(crtc);
+	meson_crtc_reset_planes(crtc, state);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	meson_crtc_reset_planes(crtc, state);
 	meson_crtc_send_pending_event(crtc);
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
@@ -297,10 +329,10 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	DRM_DEBUG_DRIVER("\n");
 
-	drm_crtc_vblank_off(crtc);
+	meson_crtc_stop_vsync(crtc);
+	meson_crtc_reset_planes(crtc, state);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	meson_crtc_reset_planes(crtc, state);
 
 	/* Disable VPP Postblend */
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
@@ -438,11 +470,14 @@ static void meson_g12a_crtc_enable_vd1(struct meson_drm *priv)
 void meson_crtc_irq(struct meson_drm *priv)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
-	struct drm_pending_vblank_event *event = NULL;
+	struct drm_pending_vblank_event *event;
 	unsigned long flags;
-	bool vsync_disabled;
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	if (READ_ONCE(meson_crtc->vsync_disabled)) {
+		spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+		return;
+	}
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A) &&
 	    priv->viu.osd[1].commit) {
@@ -464,7 +499,7 @@ void meson_crtc_irq(struct meson_drm *priv)
 				priv->afbcd.ops->reset(priv);
 				priv->afbcd.ops->disable(priv);
 			}
-			meson_crtc->vsync_forced = false;
+			WRITE_ONCE(meson_crtc->vsync_forced, false);
 		}
 
 		writel_relaxed(priv->viu.osd_sc_ctrl0,
@@ -504,7 +539,7 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->reset(priv);
 			priv->afbcd.ops->setup(priv);
 			priv->afbcd.ops->enable(priv);
-			meson_crtc->vsync_forced = true;
+			WRITE_ONCE(meson_crtc->vsync_forced, true);
 		}
 	}
 	priv->viu.osd[0].commit = false;
@@ -778,18 +813,11 @@ void meson_crtc_irq(struct meson_drm *priv)
 	}
 	priv->viu.vd1_commit = false;
 
-	vsync_disabled = READ_ONCE(meson_crtc->vsync_disabled);
 	/* Complete only the event associated with the updates just applied. */
-	if (!vsync_disabled) {
-		event = meson_crtc->event;
-		meson_crtc->event = NULL;
-	}
-
+	event = meson_crtc->event;
+	meson_crtc->event = NULL;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
-	if (vsync_disabled)
-		return;
-
 	drm_crtc_handle_vblank(priv->crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index ed6e45d02231..bbff709b1644 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -151,7 +151,9 @@ static void meson_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	drm_atomic_helper_commit_modeset_disables(dev, state);
 	drm_atomic_helper_commit_modeset_enables(dev, state);
-	drm_atomic_helper_commit_planes(dev, state, DRM_PLANE_COMMIT_ACTIVE_ONLY);
+	drm_atomic_helper_commit_planes(dev, state,
+					DRM_PLANE_COMMIT_ACTIVE_ONLY |
+					DRM_PLANE_COMMIT_NO_DISABLE_AFTER_MODESET);
 	drm_atomic_helper_fake_vblank(state);
 	drm_atomic_helper_commit_hw_done(state);
 	drm_atomic_helper_wait_for_flip_done(dev, state);

-- 
2.34.1

