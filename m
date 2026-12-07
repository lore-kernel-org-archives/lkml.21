Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659915;
	b=p7NEJMNmNw8/aknhj6N/PhKSS+3EcMlSO/+LykHhmR2758jinZWSywQ6zUnGoPto1Acn
	 T/E2dat84SZ4YA9i14IG7lv+OtPyv42Q1qvDyYw9JFX1A69wWOiTWZj94fij4YBqZOtsb
	 tngHLxWsuU8Wfa20VQWEPd3XmfiA+0cAbKiQNUc6hTw+Z6G2589ExvWKLdtYWZS1hY1Ll
	 uQnc7gqHPg6oqL7paEEC2DcVRzRI/ld9Jvgm0ai6xyzVvjs9/fy58DZD94rWEMsD6VKku
	 G3mnT4SATgIuh9acFX9soaWu0LsW4wsl3v3ysNHunBL1tqwZ74WPBEywrGY9kaUrrjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=h++gukVaqFh5cb2ZNJl/dz2QFzSrxpnggR1PDyTGGB0=;
	b=B4ysWnCkBOTk0BYFXBL1VHQD/XkFolvfFkoX0SUtDfQfpc+y9W6U+cxRiJf1J/C9o9mW
	 jt5wcR+rrYg8ISP8+N8KnqWNReymOHsmswrLaFEt41CsEHo9moSxIjJ4nB335+dgACjTY
	 n+ixqwZjbdmv1imUoHe4NCbRLPn9qXYdCPSdoKPCJXleSvJlQ+OTHM/Qt1WRVIYrzuDlo
	 QgKd4SIeUE2cWFjZ4oEcAz4Mc1HKAJUp8mWAW7okl7cUCLgQQQtzt8/gpo4XQowgpcGvj
	 HdjiFFohpC2e+BllJtxe0zlVbMqEhGOIuBsDXUn6JdIFOsIVWd+3NgbV9rh0KAH13Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DSXDc8jD;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2427F606FC43
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2427F606FC43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DSXDc8jD
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso29900295e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659913; x=1797264713; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h++gukVaqFh5cb2ZNJl/dz2QFzSrxpnggR1PDyTGGB0=;
        b=DSXDc8jDKs4NIW161gCJ7xJ+x4eQh8e7lJ48owhEEbM7z2x2mdXtgK3aMintUjjA2l
         Bsn/DtnHpcoxdYMn6XQwgN0glF2Yx9Mw51x1p7kEFSrW4FZR24T/RrzUw5P9E50R5+78
         panmMVRrl5zwG/AkwJy6o9EZLhtM9G5bxXYwx7yB4VLX1fyiKEACfGk9E1JSfUNbjn8p
         sfyQNmc2EQ0tdY8cMrhzgjIOjB0GS68jPDBPM4L4Exl9UIiNwQxvNLeZgDWOA7lR80cB
         RrpZ5iDqitqyqTjisnvUChijRAwd2bNTBuQCDPtWxSHJctWBj05Y6Q0n7R0I+/ihTD6M
         RyVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659913; x=1797264713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h++gukVaqFh5cb2ZNJl/dz2QFzSrxpnggR1PDyTGGB0=;
        b=Epqx3+dzErvPYAT3/568p0asIIluWZEhiIzHeMXWOlh0xIN6klZ5ppHJltcKdiyZED
         lmpIG59ZZeme7RKa91saIV2JbV1ZmiqZT0q96AaRT67kuXuU7XmVHq/NIknepug6ozRI
         fLlft3D3vrPMgISI3PfrlLoquK9CUxZz5axeXXZ0ktFfcKZBSjx55upO5GW33CJJysAL
         TkBipfpehYMRkTQ1+haPC2RZP95cXRJU9MrB8Y61wZ88q4m7qtgdPG0BlOFDKrvjOIIN
         E7Lmfa5D5PRlCjymMVPXOV06zmFXqzslbfc6YRCczYWs6WQwnvSsIdV32R2nbpVYySoI
         5r+A==
X-Forwarded-Encrypted: i=1; AL+hErGgijHK7T/0stMQWTMFVHUJ9bNyszd4UanWXe3o5IllHEa/0OoY6pUciw5qJdqscXWODqx0aDB4MidRLOY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QjqomGvKikpws/QnS3ZiH7HrcF4/8A+84dP8o/J9wS3fTnaVh
	o8r95EFDOqNSzROgfwcGjml8SKDJqb698WkW1ERKBvWnX7Lw/aitWRQygSrLTUE4RTI=
X-Gm-Gg: AZFdTZeiLiRtY77+rXlz9nUGz3+yly+Kr+pzBgI0+ChsdnSxrsaKtqlkjXgG3IQEfAO
	gmwlCBtLoNWECEg2Tnfwem7JZW51P0jsfASk6PpRE2T8HwDfZmRSoKe2UCuixJ5tBF/EM8ai4tl
	5kyEKlPmB2YWRx7P4B4SlHsrHC7wkkoajibSf2Kv97ZoJgzNd75Uipz0pVlNHu2gDycmGeX2gV6
	ojBzPNGX4RsSM/n6bePNXnOXWyRBvz8xOpvaeGnD93EqzfETfXy4u1erbRxVwc3hYi+C8bJXuOI
	Fzyg873xI73UbayeNvKrQAq5mmDhNLSrQ4KG6Dk2cWUFwjGFqqiDcuQob+m/FmWxwWuLBoAvPup
	NPM2cKdkQORJE4NLcNmsvoscqQ4QzgGn7Ke1T39tNKjrqSb8odq9IZf7ri8tL0y6rgjoQAM43C7
	uJnYsFrcdT6qxr3JvGZnKWfj5EM8fzfRM0FW6+v+hmR7Fnxxok7c87JKgXI8X3vtpzFn0bcmawg
	ZpRxHJrADYYvSqYRcSMD3oU7JLXv7p9dI2XgU2KTYzPEgPfiJdtL6rSHIatxfDaeRKE6gxx8ZY9
	c55K2wq/C1wq6sXXRg6JBk/fAUg5094HoSy0xBqiNwb6brgWA6U=
X-Received: by 2002:a05:600c:1988:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bbfb6ebb72mr97622675e9.24.1796659913415;
        Mon, 07 Dec 2026 08:11:53 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:52 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:52 +0100
Subject: [PATCH v5 08/11] drm/meson: publish pending plane updates with the
 flip event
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
Message-Id: <20261207-meson-g12a-osd2-v5-8-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=11492;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=WRgUe76p2e213P+1rYAD8l1LsHDKcHLRGnKNHhmlB4g=;
 b=jcOU4/XYAMcopNWK5579UW0JE8JB4nMqqt4ZBJOTMtFus2v1ZvJh1vmqIMtpA1DkpxlZ8Cdxf
 jfNHHgz8DtQCd4WNauKg96U2xWgSNpwi1JVLrx8Vo8MruWNC4Olmv05
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

A vblank between atomic_begin and atomic_flush can send the flip event
while the hardware is still scanning out the old framebuffer.

Queue the event with the plane updates in atomic_flush and send it
after the IRQ programs OSD and VD1. Wait for flip completion before
reusing the register cache or releasing the old framebuffer. On CVBS
disable, stop ENCI before completing the pending flip.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c         | 70 +++++++++++++++++-------------
 drivers/gpu/drm/meson/meson_drv.c          | 47 +++++++++++++++++++-
 drivers/gpu/drm/meson/meson_encoder_cvbs.c |  3 ++
 drivers/gpu/drm/meson/meson_overlay.c      |  5 ++-
 drivers/gpu/drm/meson/meson_plane.c        |  1 +
 5 files changed, 93 insertions(+), 33 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..b92fed015c39 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -52,7 +52,7 @@ static int meson_crtc_enable_vblank(struct drm_crtc *crtc)
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
 
-	meson_crtc->vsync_disabled = false;
+	WRITE_ONCE(meson_crtc->vsync_disabled, false);
 	meson_venc_enable_vsync(priv);
 
 	return 0;
@@ -64,7 +64,7 @@ static void meson_crtc_disable_vblank(struct drm_crtc *crtc)
 	struct meson_drm *priv = meson_crtc->priv;
 
 	if (!meson_crtc->vsync_forced) {
-		meson_crtc->vsync_disabled = true;
+		WRITE_ONCE(meson_crtc->vsync_disabled, true);
 		meson_venc_disable_vsync(priv);
 	}
 }
@@ -163,6 +163,18 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
 }
 
+static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
+{
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+
+	if (!meson_crtc->event)
+		return;
+
+	drm_crtc_send_vblank_event(crtc, meson_crtc->event);
+	drm_crtc_vblank_put(crtc);
+	meson_crtc->event = NULL;
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -177,10 +189,11 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
-	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
+	meson_crtc_send_pending_event(crtc);
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
 		spin_lock_irq(&crtc->dev->event_lock);
@@ -213,6 +226,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
 			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
 			    priv->io_base + _REG(VPP_MISC));
+	meson_crtc_send_pending_event(crtc);
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
@@ -224,44 +238,33 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 }
 
-static void meson_crtc_atomic_begin(struct drm_crtc *crtc,
+static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 				    struct drm_atomic_commit *state)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct meson_drm *priv = meson_crtc->priv;
 	unsigned long flags;
 
-	if (crtc->state->event) {
+	if (crtc->state->event)
 		WARN_ON(drm_crtc_vblank_get(crtc) != 0);
 
-		spin_lock_irqsave(&crtc->dev->event_lock, flags);
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	priv->viu.osd[0].commit = priv->viu.osd[0].enabled;
+	priv->viu.vd1_commit = priv->viu.vd1_enabled;
+	if (crtc->state->event) {
 		meson_crtc->event = crtc->state->event;
-		spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
 		crtc->state->event = NULL;
 	}
-}
-
-static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
-				    struct drm_atomic_commit *state)
-{
-	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
-	struct meson_drm *priv = meson_crtc->priv;
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	priv->viu.osd[0].commit = true;
-	priv->viu.vd1_commit = true;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_crtc_atomic_enable,
 	.atomic_disable	= meson_crtc_atomic_disable,
 };
 
 static const struct drm_crtc_helper_funcs meson_g12a_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_g12a_crtc_atomic_enable,
 	.atomic_disable	= meson_g12a_crtc_atomic_disable,
@@ -340,7 +343,9 @@ static void meson_g12a_crtc_enable_vd1(struct meson_drm *priv)
 void meson_crtc_irq(struct meson_drm *priv)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
+	struct drm_pending_vblank_event *event = NULL;
 	unsigned long flags;
+	bool vsync_disabled;
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 
@@ -400,11 +405,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
-
-		priv->viu.osd[0].commit = false;
 	}
-
-	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+	priv->viu.osd[0].commit = false;
 
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
@@ -672,19 +674,27 @@ void meson_crtc_irq(struct meson_drm *priv)
 		if (meson_crtc->enable_vd1)
 			meson_crtc->enable_vd1(priv);
 
-		priv->viu.vd1_commit = false;
 	}
+	priv->viu.vd1_commit = false;
 
-	if (meson_crtc->vsync_disabled)
+	vsync_disabled = READ_ONCE(meson_crtc->vsync_disabled);
+	/* Complete only the event associated with the updates just applied. */
+	if (!vsync_disabled) {
+		event = meson_crtc->event;
+		meson_crtc->event = NULL;
+	}
+
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
+	if (vsync_disabled)
 		return;
 
 	drm_crtc_handle_vblank(priv->crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	if (meson_crtc->event) {
-		drm_crtc_send_vblank_event(priv->crtc, meson_crtc->event);
+	if (event) {
+		drm_crtc_send_vblank_event(priv->crtc, event);
 		drm_crtc_vblank_put(priv->crtc);
-		meson_crtc->event = NULL;
 	}
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 9a766993c201..0f1552cd1875 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -17,6 +17,7 @@
 #include <linux/soc/amlogic/meson-canvas.h>
 
 #include <drm/clients/drm_client_setup.h>
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
@@ -109,14 +110,56 @@ meson_fb_create(struct drm_device *dev, struct drm_file *file,
 	return ERR_PTR(ret);
 }
 
+static int meson_atomic_commit(struct drm_device *dev,
+			       struct drm_atomic_commit *state, bool nonblock)
+{
+	struct drm_crtc_state *old, *new;
+	struct drm_crtc *crtc;
+	int i, ret;
+
+	/* A running CRTC has one register cache and one pending event. */
+	for_each_oldnew_crtc_in_state(state, crtc, old, new, i) {
+		if (!old->active || drm_atomic_crtc_needs_modeset(new) ||
+		    !old->commit || completion_done(&old->commit->flip_done))
+			continue;
+
+		if (nonblock)
+			return -EBUSY;
+
+		/* Input fences can delay programming the previous flip. */
+		ret = wait_for_completion_interruptible(&old->commit->hw_done);
+		if (ret)
+			return ret;
+
+		ret = drm_crtc_commit_wait(old->commit);
+		if (ret)
+			return ret;
+	}
+
+	return drm_atomic_helper_commit(dev, state, nonblock);
+}
+
 static const struct drm_mode_config_funcs meson_mode_config_funcs = {
 	.atomic_check        = drm_atomic_helper_check,
-	.atomic_commit       = drm_atomic_helper_commit,
+	.atomic_commit       = meson_atomic_commit,
 	.fb_create           = meson_fb_create,
 };
 
+static void meson_atomic_commit_tail(struct drm_atomic_commit *state)
+{
+	struct drm_device *dev = state->dev;
+
+	drm_atomic_helper_commit_modeset_disables(dev, state);
+	drm_atomic_helper_commit_modeset_enables(dev, state);
+	drm_atomic_helper_commit_planes(dev, state, DRM_PLANE_COMMIT_ACTIVE_ONLY);
+	drm_atomic_helper_fake_vblank(state);
+	drm_atomic_helper_commit_hw_done(state);
+	drm_atomic_helper_wait_for_flip_done(dev, state);
+	drm_atomic_helper_cleanup_planes(dev, state);
+}
+
 static const struct drm_mode_config_helper_funcs meson_mode_config_helpers = {
-	.atomic_commit_tail = drm_atomic_helper_commit_tail_rpm,
+	.atomic_commit_tail = meson_atomic_commit_tail,
 };
 
 static irqreturn_t meson_irq(int irq, void *arg)
diff --git a/drivers/gpu/drm/meson/meson_encoder_cvbs.c b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
index cdb84d2283f8..f5de3d5c2dfb 100644
--- a/drivers/gpu/drm/meson/meson_encoder_cvbs.c
+++ b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
@@ -204,6 +204,9 @@ static void meson_encoder_cvbs_atomic_disable(struct drm_bridge *bridge,
 		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 0);
 		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 8);
 	}
+
+	writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
+	priv->venc.current_mode = MESON_VENC_MODE_NONE;
 }
 
 static const struct drm_bridge_funcs meson_encoder_cvbs_bridge_funcs = {
diff --git a/drivers/gpu/drm/meson/meson_overlay.c b/drivers/gpu/drm/meson/meson_overlay.c
index bb48cdf846bc..8a13b4ee3332 100644
--- a/drivers/gpu/drm/meson/meson_overlay.c
+++ b/drivers/gpu/drm/meson/meson_overlay.c
@@ -728,10 +728,13 @@ static void meson_overlay_atomic_disable(struct drm_plane *plane,
 {
 	struct meson_overlay *meson_overlay = to_meson_overlay(plane);
 	struct meson_drm *priv = meson_overlay->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.vd1_enabled = false;
+	priv->viu.vd1_commit = false;
 
 	/* Disable VD1 */
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
@@ -742,7 +745,7 @@ static void meson_overlay_atomic_disable(struct drm_plane *plane,
 	} else
 		writel_bits_relaxed(VPP_VD1_POSTBLEND | VPP_VD1_PREBLEND, 0,
 				    priv->io_base + _REG(VPP_MISC));
-
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_plane_helper_funcs meson_overlay_helper_funcs = {
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index ffefe5ee1ecf..a45255e6567d 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -432,6 +432,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	meson_plane->enabled = false;
 	priv->viu.osd[meson_plane->index].enabled = false;
+	priv->viu.osd[meson_plane->index].commit = false;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {

-- 
2.34.1

