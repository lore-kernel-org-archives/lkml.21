Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327920;
	b=Tk9KyYqrDqk8+bshKizlWhhKDyZVgo0J8ORD1YhT5jHldvEGnucT+taPdGmeje3g727V
	 LlVpuCjsjCsSJyXfvdyKzr4LHtKVlGQaP0T7hUj6MPBhQxAjxs/SXpdHL6kZDhYKmHpca
	 sJCX+dOq53zGpelM6D9WK/uMaCSt4pO7wXQrpSPNkeJqldLDIt3wZz77JawsPujzEWLWj
	 iPKSMUilkShHSDPVdd8/zG1YUQUZI4knQzqKc/4ZsnUOfqRU5AddBtsp1+1aw05hcZBnX
	 pSHSiPVnbfViluj2D7JiQDXezYe21Izo0owpSLLWhf2lFcKIgfPL8KHqpyQfqwzNZtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fIryBjok8Z1U25bjySLEKg4s6zT70qYo1QBEXsg1EUs=;
	b=M4/b+pq7adH31N2Z/shEo+G1X9Gwaa7wXQnIUfTGhhRIi/8pxzatLMxul+ftIQPqOOLH
	 H1HDQtuhFGxHc1PI+LyZ+8yy027SKSS8gGENDUo3tUumxoXeApeOpvK0JhxKLQQ1rqj+2
	 ox4/KkLQdsdKPnF74QeBoIkW89lvEuZfz5YbHbTmarvPluQPdCs0V1jvt3u1DE5ge7fUZ
	 G3ovXLCl7leZ/eSYzmdMwTwrK/KJvpORARHbw99W5P4KtvrFpYHQl6Ag/Y+lN7BtburL+
	 lp57mjNKmbViabBLlZCJXoxyFI7FVg9orVz3fkVnz5sjXX7UvP7G03bnveHgT562mdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nUuLo+Og;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10456606A6A2
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10456606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nUuLo+Og
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so1218305e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327918; x=1796932718; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fIryBjok8Z1U25bjySLEKg4s6zT70qYo1QBEXsg1EUs=;
        b=nUuLo+OgmajNMiH4pcIA4nHKRqagQ0ZLjuw2n5XTGfLpKpYuta8oOGu7c02uCUBgb+
         MYSs5SVjIY0xwvnoAw2eYpCJKBmc2iNcyPM17PdmL5BHbbPYbERFYRHzyUeJpSlncI8t
         3HFerdXHOcI+1CZ2FA8ERUX80SO56fGdfrCn3DcUf4qTCFDPK5LeJDqjHuyRD/8eGywY
         NFt5uomFFecTbsehZQ19beqpfcHdPcnOYlTORN1r4tTVJngivMGwN5E/BAtDKqyuQvXV
         8nLa+mrOKOr6bz2KwD1E2EWc/BTvCY3Pgxs5gUxoC7u/kFkeR1VwYkh1Zltcp4rAJaLb
         6DRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327918; x=1796932718;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fIryBjok8Z1U25bjySLEKg4s6zT70qYo1QBEXsg1EUs=;
        b=xDG+AMMajyfpW+6d70a/i0jBoiI0kI+krfBHdmrV4V6hoPmEIylZ8JSzW+EpihmWlC
         LG60wl3KspyhHl5svOw9WYlP3G4fWYMbNeJHMEVprGIBTUjWX9j2wOBjoJi/OlyTaC9+
         RaR5pBHI6TCOKEOZrype7ZGXpBPTcORV7l2dy8jbxXTlI/9RliVMCzUCEqkBVi9E74M5
         CetcWCZQ+4DMPwXp6LBOWA7/+1a/yXgV5lHXVCowaAbx/NzZWyP2HRQZDL7BIDbXZMaU
         5GqDFFZybFnkTC0U8vnoK44TVFJI2I8wKoZldyzOSlc2D8L3Wg8FmtlmmTfhUbYJUXW3
         SMLQ==
X-Forwarded-Encrypted: i=1; AL+hErEy/ZMRtqNt9HKe6E0sYeBLpF2Wt49kPo4iDerz9BuKlMpATmGVx/neres6wzeWJj+d2xRIBxQEyIIhxqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EVvU911Jiq3zvZQRNF2PiOu6Kzhy6UzdRRbGApxgmWnkgJ+aC
	koX0nbSqyx2THmqXkyiRnh8E5Xt4O99wwa1cJa3x+ftJZ9fmYjSFaWONuciAj4kp12o=
X-Gm-Gg: AZFdTZeJZS1ShgAPimNAOsufKlnnvQ4TFlGIq7UAuLLVdOyTU9nGrX5Xui0OwHN0uVA
	tXiYpWM5N4uJGFggPxL5omEBMP6+v/ms4IJzLQm3TSN8Rg3+QJ0reK8LyLimAkWwfPK+lAdl1BP
	oHm3xZx/CocjTlyoilV29tTQ4fFa3ukKMnu0jkKz8IeNYY6vOv9rb9L1yQO/kGQt1EJl1GmWF8Q
	6B5uqGTD3FZtH4TEK1ec8n8D3IWolSbvQdGAjq7O6n6QAaBjXo6zfGl88AwJ9adTqlUyFt8RlUT
	yDqLwv7pVZrhSMoazdLS2ZdAjMQCFxfEuMZA3dMP/qjddQTBTTvMLijPHuQmTzakZ74qtff2cWQ
	Lhh4drKIOvyyUrgLREUKMHPAsxXzM/RQYbd1hUZL80WPMKkKln2cHiQflo2KogiDARYlGvRfExt
	hN0NTY1eQEcK0ybvpyIE5EAS+ND3yxRWIWdTGVnhQUWg3Y69HQQCFQlY+lfsLVhi466lq3rNrvV
	7famu7Xv1XZQGy/4SZy8XgegYqagg6B2rdw/VTuSQCs0z5XVdIqsyEHPnDHzwByZ3UJKODhYWOx
	rsMi8fx6v1qUjoTNpzTrTI6s/smOVVQ051Ui+LpkpVN9bNRecNc=
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr906871585e9.34.1796327918549;
        Thu, 03 Dec 2026 11:58:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:38 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:55 +0100
Subject: [PATCH v3 7/9] drm/meson: serialize OSD state updates with the IRQ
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
Message-Id: <20261203-meson-g12a-osd2-v3-7-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=4291;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=fqjC388oyBOIEjX8YSzN/fhx/4Pv/oPRyFtLqpEN9ko=;
 b=TbDM/hLGTceB4d8T6VBv2+ZYmr2n41laBRx+yeP13DjOipmBDZaEBbWvykfelWJncTNVksOH2
 gJ0G8/bl1dWA53XGtGxsqQ6fmAauMRpK7kTh1wMPbki7P0G2GjhJINe
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

Use event_lock when the IRQ consumes the cached OSD state and when atomic
flush publishes the commit flags, matching the lock held by plane update.

Clear the cached enable state under the same lock before disabling the
primary hardware. This prevents the IRQ from programming it during
teardown and prepares the shared state handling for a second OSD.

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
index 79b86d5338d8..ab3faa8d5226 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -408,6 +408,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
@@ -421,9 +427,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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

