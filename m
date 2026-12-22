Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970002;
	b=Pwxi52/mUBxOQOjVJjzNF6xp1XiZPJQCiOF2c7IYpXk/zH7Ggsg6LbcWLTCCFqGUOLmT
	 Ny2Q8QrUg+wEftbnGQmKAtT1dymA/ykYiXQdcjKwVO3Z4iQHTWummvTinZ2dt4xoL69Br
	 zgkIm15Kt0TbJuZh1NgOhzQmzqlilT/l416f2iXTl1qizyU79X6tFh0N4B/wmkhQbsknv
	 LjCkBwWW7S8wftue3FoVHM5f8ONFi5jbXX2r2/zO0OrElYOV6XNh+N+32PZRfwR2U6L71
	 5KIScl/Zb2bUEP2Whcg+apSW0UtbIwzZMTXFOQ3TF03hpXHNmbrBV6rCQbKgVCij9Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XO5ZRPXuyU33zmeWLtMVuyxNaHzwMgnwEUdhumsVepw=;
	b=lM2EBWgpyrjGTGKhPeJs5YcBAycjIqG8OXeec6vr5Dg65fo1d/ZT3kMqx7Oo9MLwzABo
	 NYQ8jpsB6y6dxDs810YbEGK/vUNP/euYjVI1sN12CzMeViS/w+ZIOv4oS3PknKGglbmqr
	 gOTwBZGRVyM4zZWEN6QYMuYwubwY5OQHl5GOF0EKNxzdEN5+ncl5bSzQRG6cEubEPtwfC
	 k3zqynKliE+pftLt4SIF2bljebQiJX/BbN0Y4sMgNvpR8MhHbvfvUmMsiZiju+GGvNQvf
	 +T/RyrLIWgM2khgspkqezfTa+Hvn+P9CdxiI0hHkq0wN+T7aNUReAv0PxwxS6AiE8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jEDvqQlh;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3891606A683
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3891606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jEDvqQlh
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso721523f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970000; x=1798574800; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XO5ZRPXuyU33zmeWLtMVuyxNaHzwMgnwEUdhumsVepw=;
        b=jEDvqQlhGFFLDTbpDrCwKKfQz5H9Z0Aa2+SzRpaInigni7xI6R0HHYrHL98zC7oZ3a
         haiABwwWRKb/cs4NfMaIs3CaoAe0Lh+KbXm3SL1FPPtq52ax0FJ8UAJgHEtWu7FyF3pG
         /X6uY2TPrFpEkriYiR1eAu4wz3razVE+WJt7b+3o3XTIL/R1rlEhNTgdaVVU7TXm+Nv1
         ZiL3mPCp8GLh+iZULclFtq8tJBtyk3yIV5B2JSxPN6mLwaVOjK80r44KyLIoOCZXHlaM
         Igpf0pFJ8q8/pI4PrqtXiUBLaGas+T1LeeYw4HfdH5PhVJlrQCHbYiE+aelYG59o6slw
         0OJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970000; x=1798574800;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XO5ZRPXuyU33zmeWLtMVuyxNaHzwMgnwEUdhumsVepw=;
        b=nuY62XiqwNo1zuRuJMjg/kfJXoHA1tlZYqSZH1l+FeN30Hca0UmZ2buDdd4UjiH2VY
         65yBcGFHYisn81QI+Vny8s2VxHnz60d6DsYIRBT/UxxMYdsOPiNnQ6P34zlNAPGgLfMm
         2X95loUGENXiy5ywlXn7tL+Dw7LczOIE5Nan450dW1jMWBhhs6XnH3TRO/34TxkMsfle
         5o+z861XnGpBqe050iyPm3BDf0UZt/ou+RYLVn8eK7ymvRY/L1JqXq91kJYe/AyAoEod
         011rCofjvEYp73sMbVLpuXeR31k/KUFfytcF78FsxWtDCOnlxTjI1V6IQdCMTMYEMGhx
         G9Ng==
X-Forwarded-Encrypted: i=1; AL+hErHSyK1UtsO3H/3i+mghPK+ugFoLWkq48buODMu8CYywnpotaBzZmfQOUhHGAklHwbESx8Xy2KsmhZbVUKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+iXsiGJEG4q6Ud8VlU6BfZK0TI/7bVKtg1j8hOQIfiLeZDm15
	nZ5ZKuTFNpSnF/xu3Cbnyh7hqFk+bLK/Hhex5x2eRrWrBGWG55GwuCmwQ0p9Rh0Lrhg=
X-Gm-Gg: AZFdTZfQrnIqdHjrHXci9FLAyDBgj8fw3zrIYdMtRjxzDVNdd11B/AW5WWMy16WS2PO
	o+Uc5I/tDTD2WP+NiRwGx31uufKh8PpBoxPEvNmYCTY9+gCOXFSyMXMWoPtkHa5GhG2mWjeuwdT
	Q+uTbvdbX5HFCX1mHdPp+oGV/vl9dCHpiikM4jMqkCqNzlVL/sMerqa0yyu+rdxl3OPeotsgXoD
	qkUUC/ox0H+/H/MOsI8ev6CwwsYx9NaCz4V/ey1nh3AOLeFjR+kbgRaeuoLZIS079jeoJG+7S5f
	UuuffNCWSsEYeP+eqvQnEnicLKc0e0TGrAUN0eJv7gThYukD2JM1/y+Tuk2Yea75bZL0Wq9MCWc
	PzDDfWy67MZxaQdu0RI+jhrASpvSE/tBhAcKTFqH/lcg5bnLWPK0d798+LM2PXUQm6ZiajgPJhC
	H4hXd1QP0u44/3eqeGNTNoH+cSjwKGEAZsAdE601VVsia5FgHygc+IcqYEdAYKSsASzNMYmpSdx
	T8PFavqQ24llaXaipyBveduDhjOE8xgOtDhEFdMyXFW7xMEvQdSVhXIBpcuOp1NPt7VUcj+MLif
	eVwtl0zoVEWTl+MQQrqsFww4/ZEuFz01iFMsWkj03v70ezxidb32F8QumuIaluhlgDeoOLzI
X-Received: by 2002:a05:6000:2584:b0:4f0:e9f:901b with SMTP id ffacd0b85a97d-4f00e9f9094mr5490644f8f.55.1797970000021;
        Tue, 22 Dec 2026 12:06:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:39 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:46 +0100
Subject: [PATCH 2/8] drm/meson: restore planes after an HDMI HDR metadata
 change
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
Message-Id: <20261222-meson-flip-fixes-v1-2-888a015f0f3c@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=7455;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=WH5LBREUc9eOgN8mAhqX9qoPU51vNx6zCcwOqK8JdlA=;
 b=ciQP60e8ahAMZuBqA3yPKa8alYcrAY0nvchJCoLC4V1cLxTuR4eb9tWAXg8b6hVcKh53M24Cw
 0/82UwsYXhKCW6toQW2y8+BqkOgXNqgQ9789JNvIuX16GZNBB+irVYH
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

Changing HDR_OUTPUT_METADATA alone turns off OSD2 on VIM3. The HDMI
bridge requests a modeset after the helpers have collected the planes.
On SoCs before G12A, disabling the CRTC also clears the OSD1 and VD1
postblend bits.

On GXL and GXM, move the OSD1 reset to flush so it also runs when
a modeset restores OSD1 without a plane update.

Replay unchanged planes at the first vsync. After a flip timeout,
drm_atomic_helper_commit_cleanup_done() removes the commit from the
CRTC list but the planes can still reference it. Adding them to the
modeset would make a nonblocking commit fail with -EBUSY or a blocking
one wait for the same flip again for each plane.

Fixes: 0af5e0b41110 ("drm/meson: encoder_hdmi: switch to bridge DRM_BRIDGE_ATTACH_NO_CONNECTOR")
Fixes: 1fc19b058007 ("drm/meson: add a linear RGB overlay on G12A OSD2")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 81 ++++++++++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.c | 11 -----
 2 files changed, 57 insertions(+), 35 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index ad25a2d0cf83..7756bd0c1a02 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -146,6 +146,20 @@ static void meson_crtc_atomic_enable(struct drm_crtc *crtc,
 	drm_crtc_vblank_on(crtc);
 }
 
+static void meson_crtc_disable_osd(struct meson_drm *priv, unsigned int index)
+{
+	u32 ctrl_stat = index ? VIU_OSD2_CTRL_STAT : VIU_OSD1_CTRL_STAT;
+
+	writel_bits_relaxed(OSD_ENABLE | OSD_BLK0_ENABLE, 0,
+			    priv->io_base + _REG(ctrl_stat));
+	if (index) {
+		writel_bits_relaxed(OSD_BLEND_POSTBLD_SRC_MASK, 0,
+				    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
+		writel_bits_relaxed(VIU_OSD_BLEND_DIN_EN(8), 0,
+				    priv->io_base + _REG(VIU_OSD_BLEND_CTRL));
+	}
+}
+
 static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 {
 	struct meson_osd_state *osd = &priv->viu.osd[index];
@@ -156,14 +170,7 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 	unsigned int i;
 
 	if (!osd->enabled) {
-		writel_bits_relaxed(OSD_ENABLE | OSD_BLK0_ENABLE, 0,
-				    priv->io_base + _REG(ctrl_stat));
-		if (index) {
-			writel_bits_relaxed(OSD_BLEND_POSTBLD_SRC_MASK, 0,
-					    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
-			writel_bits_relaxed(VIU_OSD_BLEND_DIN_EN(8), 0,
-					    priv->io_base + _REG(VIU_OSD_BLEND_CTRL));
-		}
+		meson_crtc_disable_osd(priv, index);
 		return;
 	}
 
@@ -228,6 +235,34 @@ static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
 	meson_crtc->event = NULL;
 }
 
+static void meson_crtc_reset_planes(struct drm_crtc *crtc, struct drm_atomic_commit *state)
+{
+	struct meson_drm *priv = to_meson_crtc(crtc)->priv;
+	bool active = crtc->state->active;
+	bool osd1, osd2, vd1;
+
+	/*
+	 * The HDMI bridge can request a modeset for HDR metadata alone.
+	 * Planes outside this commit won't get an atomic_update().
+	 */
+	osd1 = active && priv->viu.osd[0].enabled &&
+		!drm_atomic_get_new_plane_state(state, priv->primary_plane);
+	osd2 = active && priv->osd2_plane && priv->viu.osd[1].enabled &&
+		!drm_atomic_get_new_plane_state(state, priv->osd2_plane);
+	vd1 = active && priv->viu.vd1_enabled &&
+	       !drm_atomic_get_new_plane_state(state, priv->overlay_plane);
+
+	priv->viu.osd[0].enabled = osd1;
+	priv->viu.osd[0].commit = false;
+	if (priv->osd2_plane) {
+		meson_crtc_disable_osd(priv, 1);
+		priv->viu.osd[1].enabled = osd2;
+		priv->viu.osd[1].commit = false;
+	}
+	priv->viu.vd1_enabled = vd1;
+	priv->viu.vd1_commit = false;
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -240,14 +275,7 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 	drm_crtc_vblank_off(crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	priv->viu.osd[0].enabled = false;
-	priv->viu.osd[0].commit = false;
-	priv->viu.osd[1].enabled = false;
-	priv->viu.osd[1].commit = false;
-	meson_crtc_flush_osd(priv, 1);
-
-	priv->viu.vd1_enabled = false;
-	priv->viu.vd1_commit = false;
+	meson_crtc_reset_planes(crtc, state);
 	meson_crtc_send_pending_event(crtc);
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
@@ -272,13 +300,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	drm_crtc_vblank_off(crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	priv->viu.osd[0].enabled = false;
-	priv->viu.osd[0].commit = false;
-	priv->viu.osd[1].enabled = false;
-	priv->viu.osd[1].commit = false;
-
-	priv->viu.vd1_enabled = false;
-	priv->viu.vd1_commit = false;
+	meson_crtc_reset_planes(crtc, state);
 
 	/* Disable VPP Postblend */
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
@@ -301,15 +323,26 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	struct drm_crtc_state *old = drm_atomic_get_old_crtc_state(state, crtc);
 	unsigned long flags;
 
 	if (crtc->state->event)
 		WARN_ON(drm_crtc_vblank_get(crtc) != 0);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
+
+	/* A modeset may restore OSD1 without a plane update. */
+	if (priv->viu.osd[0].enabled &&
+	    (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
+	     meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL)) &&
+	    (drm_atomic_crtc_needs_modeset(crtc->state) ||
+	     !(old->plane_mask & drm_plane_mask(priv->primary_plane))))
+		meson_viu_osd1_reset(priv);
+
 	priv->viu.osd[0].commit = priv->viu.osd[0].enabled;
 	if (priv->osd2_plane &&
-	    drm_atomic_get_new_plane_state(state, priv->osd2_plane))
+	    (drm_atomic_get_new_plane_state(state, priv->osd2_plane) ||
+	     (crtc->state->mode_changed && priv->viu.osd[1].enabled)))
 		priv->viu.osd[1].commit = true;
 	priv->viu.vd1_commit = priv->viu.vd1_enabled;
 	if (crtc->state->event) {
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index e9f3ff3755fb..a99aca2fff2a 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -69,7 +69,6 @@ struct meson_plane {
 	struct drm_plane base;
 	struct meson_drm *priv;
 	unsigned int index;
-	bool enabled;
 };
 #define to_meson_plane(x) container_of(x, struct meson_plane, base)
 
@@ -444,15 +443,6 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 				meson_g12a_afbcd_line_stride(priv);
 	}
 
-	if (!index && !meson_plane->enabled) {
-		/* Reset OSD1 before enabling it on GXL+ SoCs */
-		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
-		    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
-			meson_viu_osd1_reset(priv);
-
-		meson_plane->enabled = true;
-	}
-
 	osd->enabled = true;
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
@@ -466,7 +456,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	unsigned long flags;
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	meson_plane->enabled = false;
 	priv->viu.osd[meson_plane->index].enabled = false;
 	priv->viu.osd[meson_plane->index].commit = false;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);

-- 
2.34.1

