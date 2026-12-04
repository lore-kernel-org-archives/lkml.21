Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371871;
	b=TDtSTwzEDOdUEF5v0G+hGLkmMvnx5ZZn/eB6B1PHge9LTWIj55ESOPuOIhHUzksb3g1a
	 bl6PTv1djJirXkA1hs+r2mJc9heYnKHpgI8SiJ+ysTRR2CRDY6QK++Sh0rpuYtXwUrToz
	 kJZP4leuYtzJjDZpGeArDrqG1tdtlNNlHMWavaSogBHRLqW19zw97x9URUipmIqpHS/Tg
	 GVmyU+n9eTwCX5UE807aZHSER4q7881f2crgqUyF0OM2A+V0fSEax4dsqI3QRYIDd4NZ8
	 GVftMIsAvMZSjS13OnIUYGMHofCaC7AYMs/oCmbVovMuZFlOkAN+xVacI+KdCHl/UYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=zgljJlON4X8udBo5qQ5mH8uIc+jLIazzC+CjfgoIp1A=;
	b=fgrWozKtrJVdUcH7zeMyB67+GEysX6OKqjIloS3KK9LG4BnccsUBKt7Nno/fH3dyU+Zo
	 NYDNk2ux+FHPVtTmWnTjx4chwnKwWziNKHfwEEOjnyi85vgPkI8Oq8JuKDbz7ZgVhNHEa
	 OkgbcWLp2wFsatvn6j37XIhkgPh3aXk57ei3NJQtEuuYIXFkMtk2wp//fe4BF3x8kTWo8
	 qX5S+MLZDM3vX2Qzelu3QSvosaiG+7w7b5ye5v4HFbF86A9M22Q72hYMULOVVvHouRkpI
	 rlKA2P3fxwMr7PjF2eXFSWLJRiFibuU1pkv14jcgooZVGj3WL5F1lPjKBaxFEQLv7Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="aF8sbie/";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5647E606A69A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5647E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aF8sbie/
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3edaso393340f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371870; x=1796976670; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zgljJlON4X8udBo5qQ5mH8uIc+jLIazzC+CjfgoIp1A=;
        b=aF8sbie/aVGdK8xy55zWf66MaCzifVoUqSONk980zmxEvXfDvGXWrdWLQKOvvHdiUI
         JtIqko0mhSveO/EM9Qehjj8lzVx/pp8Sfi32PZmiSA0q6Gh5jhF5YsH/nuKcTkK54wqA
         lTsmha5Kcu9UdUxDCGugGBiTpZDVfmlOYQ9yzF63n+CLoqQV9asANDnoPA36rqiB+/fw
         /5QCqeivWH4XboWqp0lxCOjSshNJzJ+Ed9WNb0Dc+9zOw5BjD6tqcHfDppd+kSMk5nPJ
         BZmLPwYMnRZZmNM4jhk52VZkYKb2ThEahhP0tzxR18mk597sV2DsdoTnncaPuVuIbnXd
         N8WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371870; x=1796976670;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zgljJlON4X8udBo5qQ5mH8uIc+jLIazzC+CjfgoIp1A=;
        b=MvO4gIK95FB9Dip5+rjioJ8oRg+YQ46RpTY+Jk8Vud4GWWtxwdajqbWAPVmIfNxq6d
         3g643kIukYZyjeBx7oVmUYqrpT3f5pW8rA6EOHDABJ0JLYVG+d/ylB/H24WsfboN/giv
         HTPr+XciW9uMoGaCAe1EirpRp1jFeqK7iHNYKayjos+zpw+U1jaHklC5qbRD/5PFjp3w
         7zCUvXnkIc38n7S4/gC/FUZpl4Doj/YHHO2v7cCnW3oZWH5AFk+3N3ijXxgJfhqKlgBh
         BUAhsW7j6QoLDqfdCdKaLKOLCJAa3rMWT//B4ZOgpqOvvFrV8qs7Z7bI0L0HAhdNa5UM
         vSSA==
X-Forwarded-Encrypted: i=1; AL+hErFmkXlHf+T2SKH8oFZfBMcEcqr6tpuAuBer0Ioxhga47OZICGw+azqgMA4A6CHnWzcBcADapKurHlTVFI0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aa4YWf+MAM66BKfBtySu5McB6fW02Zodswp+5s8/j25dnP8J/
	lH6dDu2ZUhercgSbJu2eKWSNOEiqN9Ncw7eQiVVD9MOW0EpUnuOaTOJQs97whb+MqKw=
X-Gm-Gg: AZFdTZcJFQqY3PvxEABbw8+dJRZ27G2KhyUPrdT7pdrvgi7lyEhQyeGXEuuFKf3HYiM
	N0orLM7lxctznWg/2lwOD/ufN6fncZowx2xuIGFzdX+YFolaH4iVyjeU57YNYtmdu/gDZwlxdj5
	Mci+/Ic117xk4cPCUeIrkB/pTXdYL05eeaMKELeKsV5ggs/c7ijS6hFcWEOtEeDj14wQe6JFJor
	kmvPwQ/AijuXIu/3MdMOCF3+HISIQtc7Dix07dLUnbgATAUsJcT7H/w2H+W26nenfG+cd5zJY1v
	qpZeqyM2FS7MonhmRQFcKVW5uMTUWSbVpRpUnuzFS5yRRxYUPCyLYIAoCja0ivICk4/AjX/zRpt
	hcvacR5g2/B1qlNYoEtkwxxFTzZQ8F4BxQIDceGGDyoxWgg2IDHPYRycDsVYvI6e3P8e9FH6hWh
	Tv32rE8do6Nl4PXu3EKYdMORjJB+yalpT8Q5aWeYKOpMD/oSQvvYNsYsGQNutnJ/5Feqrdl9ASo
	L0434rn0sfd/Ljna03Qn6cQgcy/uRp9VQnNofSzZHknzwjd8PW0+x3rTgRgO7U8RWHt5qv6pxBq
	49ne6dxOf7j6yk0DjzRZbLVa7dB/H9Nf/jCgZ3xZR+AT66N6ATZsKGBUBuYkjthwnsrNLh8I
X-Received: by 2002:a05:6000:27c9:10b0:491:cd7:e96b with SMTP id ffacd0b85a97d-4cf498bbb1dmr6779648f8f.15.1796371869888;
        Fri, 04 Dec 2026 00:11:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:09 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:09 +0100
Subject: [PATCH v4 8/9] drm/meson: publish pending OSD updates with the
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
Message-Id: <20261204-meson-g12a-osd2-v4-8-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=4705;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=zxopF4ffN/KXbc2T+gkwxEKZPAtYCpPg0kfm8pzekG4=;
 b=LhayPKykLAJ39lnVCopl0GgFmKQdjAjArpZwSHqYIu62eS1ni/2iDveBW0nilTuiWfG9Sw7gt
 JP6LsWqWjqpBhXtDFINeEqhhrFJ7A2Xpz33bLCcmUL2YdDxHTA2smJL
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

atomic_begin exposes the flip event before atomic_flush publishes the
plane updates. An IRQ can complete the commit early and leave a pending
OSD1 update behind while the plane is disabled.

Publish the event and pending updates together under event_lock. Take
the matching event when the IRQ consumes the register cache, so an event
published later waits for the next IRQ. Clear the primary pending flag
on disable and leave it clear while the plane is disabled.

Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 38 ++++++++++++++++---------------------
 drivers/gpu/drm/meson/meson_plane.c |  1 +
 2 files changed, 17 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..6fefae538766 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -224,44 +224,33 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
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
+	priv->viu.vd1_commit = true;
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
@@ -340,6 +329,7 @@ static void meson_g12a_crtc_enable_vd1(struct meson_drm *priv)
 void meson_crtc_irq(struct meson_drm *priv)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
+	struct drm_pending_vblank_event *event = NULL;
 	unsigned long flags;
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
@@ -400,8 +390,13 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
+	}
+	priv->viu.osd[0].commit = false;
 
-		priv->viu.osd[0].commit = false;
+	/* Complete only the event associated with the updates just applied. */
+	if (!meson_crtc->vsync_disabled) {
+		event = meson_crtc->event;
+		meson_crtc->event = NULL;
 	}
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
@@ -681,10 +676,9 @@ void meson_crtc_irq(struct meson_drm *priv)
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
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 2a45f5653f48..694c54fa52d8 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -430,6 +430,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	meson_plane->enabled = false;
 	priv->viu.osd[meson_plane->index].enabled = false;
+	priv->viu.osd[meson_plane->index].commit = false;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {

-- 
2.34.1

