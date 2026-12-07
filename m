Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659914;
	b=kWskP3ASY5Bv5GgNyxrMjAWVasJGlwq/glbovO89bIggtMlpa/rSvFGLt0hcRsVIbeO+
	 H3AIADWPUXdrpsDNW3OuuPNXp6kLO8SAqzruIQPsJCy9cuGx9rCFeG9jiRdp90S5wfAFe
	 u1+4oL+pwBwEdCSERfPmTEL4lca6KGoUouY5+ewoXL69KPaKay/GfLHHVToo0dDSEwFLC
	 gASnWpE5fYk2HwN5URbymSP+bwG4knM42Bo41gRCfN2b+jWW57zTJVZMnT89X4LVZPztS
	 FFTb+sRyG/fgb233FiTBXW/XRByHomAH07AhdKa9cBBBvwkwkl2hWwph9AUPG6vZnUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hMtp67ak0oT0eOlxOYA5GgXLIzZlUj2xT5K7ve/rmv0=;
	b=u0f4UqZ5NAUYrk50OZA2zlkAt+08YAMdAhKbbQKKSLEMioVxNOUXVDcq3NNi4WveSTSR
	 0l2NK9wiMHzyiWkO9qZ4QYFgScHm1+LbGdJh2eRLHN03ayemwCGZTa24I+08EYqy0lNBv
	 63VNtlXenlc4u3XnSgUNCGBroJTf5PrYwiQB0o+bB1Mg3LZ1yB1WXPmsScMeiAKk5856O
	 mObhoJdxpEM++ltmwN5JJn/Kn5w6FvaGaZnK/DTe2C8fyQmL/JVFPQyDcbwhcvrDD4Tbs
	 PSiweM+upuYGMbGoJy+qrMrUZhzsqiJlMY93OaRZNJEY9fVinhM+YBGj2EIj+JSFUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZYT03gLU;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9211C606F0E1
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9211C606F0E1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZYT03gLU
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so26365685e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659912; x=1797264712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMtp67ak0oT0eOlxOYA5GgXLIzZlUj2xT5K7ve/rmv0=;
        b=ZYT03gLUZ+0EN7IfpAb1GGfjBMwuRsfzljLtfnK/aOnqAH9zA16ieDG82nfZKBE1wL
         zPi0LRO8nWwiRyvDPpglqonJvN27IXN7i6bzNaGcKmzUgs6id7N3Cb5mO2IRcsRp/Kyt
         Askt2oLmbiyQW3onteZ/UuVwFrPNqsl0UTY+MmjSBFYUJkGgx8AqifAsEGWKNkENuW8L
         4T8k20WjD/IS0+CBuMRVYbRxIAB7N/tjmIMo1McsafzXRxzKTzyF/0aW9y+lTEaNgRkh
         QJZEeGYR1PFTIjRgkoFQj8lRnnZTQvGOIlnRuPj7n44Mo6D9kQTwm5v2ZK0EG+Rl4Mrn
         uMmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659912; x=1797264712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMtp67ak0oT0eOlxOYA5GgXLIzZlUj2xT5K7ve/rmv0=;
        b=e3r/IHC2buc9VEvIJ4qW1sdHx/oN3IRV00hFfnoOp33Fs0tcvVTr9zIbz4bQe7t1+D
         mh2hYFd3jcADU39CNHA4HcTNDArBp3SOBtti2duC+oKUQojAO/ugFpOiJaajlw/eCcSJ
         6wyQZyDbPo8bzxuv7nfwbtRwMecCmZJoaFg3yJZEzMd03OIbIe+tSlVkz04w6YZ0kR2a
         KyUnSw4yT2dPfjN7+0+f6EeSqHJaafNbql2RebJoIBVWPIwpN52CjjZBJgb68WuGjGz4
         UdmoZMtBx9ZiqIRXw7zLZa6W2Li2SYa+f4V7Oo+ui+zc6gO31VBqHfMRzZxzKQNeLFzR
         XDFA==
X-Forwarded-Encrypted: i=1; AL+hErHn4rpsCi2JhLRlqar01hUYvb3yKUYRbWy7+KhvicLZxWktDKurryAzkSJk9/DzhroIPGcIVjVqqNE1Bds=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XRoHJ+K0n6y0xGuc66WSuR2bpPOhJD3xNirxOmB8wAl6D7PxK
	tgKP+H0mfiYzwqE/0BoBY/HlkMipcl3tE39bpVl5coKEEoUybTARAYVS+1mEfNXBJaA=
X-Gm-Gg: AZFdTZdjb1Z/heJGM4Uyz1OTRHbfWUyqKM58KiXCQp7NOi+VpcCc9k7E1v+eUEFD+ey
	YQu5WuBCc8KJsB73gZ+9QFY6xBWAImit/IJ2vCVxucej+4bpHhXxy7PMPXhyMCzOstOyNdVvv+Y
	dSG9UZLcwX5CxC1Y1J4DxAtYXIPUeDFE2htdvNR8tf6nNE3HiofxSW5hSrI4ARVd/iET0CbnChB
	7cQvJgh9VYIL1/P2XQ/V6il1dVB6Ae+1sIcddbRHcVLb33+znRVpcyCWBZZ+H8Y5TVhagXLb9lZ
	xFJz85j8UskMARqr1vHMKQBKnm2NSrZIn6df+qJ/BRQa8RiT7MoOtrzhTY6Hjp4FGSQZ1XN0HzK
	PaeQakWjGxqc/HKaFCrx1UvfrEUZ7x/wIYgL3S4SzraRH4DTSTsF6A2v3C4A+piHDaOmW/2u5Q9
	RUKMwKx5yZRh/n/JhgJnut/paF2K+O0HsKcSA3wUijZsNFeYhmr95iCZenCbIR0dfDcMBtD2FiV
	NlxAiUc2LU/FZYQrZKama6epMzG0Z52Uf/4EZb15HOVx1KODlvO2Tlxxq6u48v/3wom+Vu1ezGF
	QR/E/Bwz6dExGxAZtA7Dby7xkiAay+/R8nscDAnsyq5L9eZ9aH/KXdPKplqh7FSWh5cOk7X4
X-Received: by 2002:a05:600c:4712:b0:4a2:1a:a120 with SMTP id 5b1f17b1804b1-4bbeb8bd512mr219739155e9.6.1796659911968;
        Mon, 07 Dec 2026 08:11:51 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:51 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:51 +0100
Subject: [PATCH v5 07/11] drm/meson: serialize OSD state updates with the
 IRQ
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
Message-Id: <20261207-meson-g12a-osd2-v5-7-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=4427;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=MdpSt5kOvYF6Dvs0Dwvt3jSzzEgpBD0pCKQ7vdiwEqA=;
 b=g6nB/XyTY8mM5t3xG29mR56KLxb0I4B7IujYC2+1PAVNfSe6Uy+tka3saB3LlvwTJF3MzD6lr
 9751tkwTMCyDx1sIbgRKGSl7U853tKC/FZnCxBb4HfmEa/KYSQ0ZUG4
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

Use event_lock when the IRQ consumes the cached OSD state and when atomic
flush publishes the commit flags, matching the lock held by plane update.

Clear the cached enable state under the same lock before disabling the
primary hardware. This prevents the IRQ from programming it during
teardown and prepares the shared state handling for a second OSD.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 13 +++++++++++++
 drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 71efaa58c183..70acb034b812 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -168,13 +168,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
@@ -193,11 +196,13 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
 
@@ -208,6 +213,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
 			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
 			    priv->io_base + _REG(VPP_MISC));
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
 		spin_lock_irq(&crtc->dev->event_lock);
@@ -239,9 +245,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].commit = true;
 	priv->viu.vd1_commit = true;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
@@ -333,6 +342,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
 	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
 		meson_crtc_flush_osd(priv, 0);
@@ -393,6 +404,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 		priv->viu.osd[0].commit = false;
 	}
 
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 85490a03d707..ffefe5ee1ecf 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -427,6 +427,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 {
 	struct meson_plane *meson_plane = to_meson_plane(plane);
 	struct meson_drm *priv = meson_plane->priv;
+	unsigned long flags;
+
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	meson_plane->enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {
 		priv->afbcd.ops->reset(priv);
@@ -440,9 +446,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	else
 		writel_bits_relaxed(VPP_OSD1_POSTBLEND, 0,
 				    priv->io_base + _REG(VPP_MISC));
-
-	meson_plane->enabled = false;
-	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {

-- 
2.34.1

