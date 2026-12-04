Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371870;
	b=ByzkNUXp4IhTAMXvsjkgRIs6lKIflyrM2nQpYGE0C0dHye+4nciE5RjF+wvCAq0sW+rk
	 1gFW0PXrYU9cwvweS6aAsAvftR/xUoE5BqNpVxXlhFtPOc9ZNk6KEW0Tv9HRcswU2TqSe
	 3gdHnLjpzUs1Fys3M6v+hAFW658iFSPsl5kLXYrgZYQ/aBAs7H/sd9P3A2c1B63CVBEbr
	 jeHuMNPObr+ET75i4aXDkw4uBI3Bz305K25hiG0GqGlHMg4Fa6uZkIe2nCxlBKG5muwws
	 rPqbSHSMv7Cb0ovQIvppDxBxWc8IE36ss/4L4Z47xtY01X3h/2DfixxsBhWpidIoV0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=a8eYUNmr9iU/trGAIXJ06oV0LxgqJZRqzs09IhGoS10=;
	b=ZBGfHZ/qPWwDEUgQ9lSsxkILBId8JW7zbGQtKQVESvs/owUBWpNd9w6dK0wiTzch7Ntf
	 13PP2wys+V/slLkeF8/IWUB67xvRkZ4n3KNsbBr5AX5fcw1Tos2KmWOV4GXGp2tQq02No
	 4t1e4siritBKWBB3n/YZ+b6dacOKj8wEis7yv4vCcLjoCfctJ4CvMlGlUru5dPTTMJYGi
	 CGD8NsZ7sJqFgcJ4BOpJOCRbLGE9GSFs+irebwxxOVu1kd4KcPA8rrbHVytAWCrfUco38
	 f5VE0kOlR70dVKVER0PR4kzCR7/TAq5sdmlzgZVKahsFDVGWRSS+cjrqWT2z3BD5gew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=k565Zjrn;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD09E606A690
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD09E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=k565Zjrn
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so2973995e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371868; x=1796976668; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a8eYUNmr9iU/trGAIXJ06oV0LxgqJZRqzs09IhGoS10=;
        b=k565Zjrnr8BTyalXH9S2EPBHpXAAKfAtUWDQhHCg5BO+ehc6rXW+KebmtNIZ/M79Tx
         lfTYwKFrBtKnjtKbx0k2zSb1U/gsA7KEaEmIlqMHmLBfFpbo5qwxfRaTwilKHxmFr+i0
         XWJyqsbBQr8WsyKefTtFL7vi5UYTZBZKVcROlifT/ThneLPUKW0vI0buG6AQa6BeQrWC
         qmDn71D2+E9uwAztIVgbKtrcmdPYahiM5CkpW3GqMuJro7t69XtkVHkAsqtl/xKARQY6
         +m4IypMavbkDqCboxgQaGNLwxbcA7BKgrFXxztnNzchtyG53q+loNkXleYuBaqXamM/A
         h+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371868; x=1796976668;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a8eYUNmr9iU/trGAIXJ06oV0LxgqJZRqzs09IhGoS10=;
        b=N2PCHyuUeXxBRtMI2RPpJVSZaZSo0YQbV9JzrOJjk25M+d+5yEyPhkqBonYjLfoWt3
         xoeriFuSrftoJAd4DtmqWJZQps1dyQ4SApxUsXF3Bk31TmZc2cPqeuuM1v2+Fc14umdw
         6EVyUxE3z9DmsZyBdbGvvPB2ntOklyAdIy2A5D8VSxgfRp7gMDtNXJLyUsGaUotq15/a
         t1UmI7HjGhntI46IkFweOT1VI6B2vaZvOZrmpf4lsxVPpiXeh2D3N537iSCiphV5Fzw7
         d377Nf6Q6by6QOfIOHAIrxcXDPb4Y7Aas7O85+DJsmLKcpnzAZw5O8EdVmg438YO56ZW
         Ut3g==
X-Forwarded-Encrypted: i=1; AL+hErEtDmPElrhEj0XqtjsERkrCp8DTi+9Qe+prIRlnmII/DKlvEbKUwews3zKsssnOh0O5BoOHjjdHdZI7Nmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IhpvSK61DT32GIXa5ce8pRB3AjONH7z1sR47II96wC3X58ype
	517f26+xYmZuY2TLzeEP/cfRm8U/Hd7at1WZ4H3qNCHxbNMWLx7ktCsW+SjgKGkH3cE=
X-Gm-Gg: AZFdTZfSzcdGXDpxhSYbqt4pyawkKfsG2hy+ZRfz5uGGG16p0W71izoSVQg1obXiP+y
	Nc72FijHKM2asv1dpuoQd2DzI2+0K2mZrKxXdO6rCLpTUMU82UYNTUWkO0VwTN2FIxIaXB7UNRc
	YcM0Ib7Mm61cHIGoL5Ue317htJulp9zx8DdYyhgrgEEMLG/aiS8zpUTucFopSnaZdmM47MCqRfj
	4qYvQdxVVKOfAP/RfY/RwPKXelOHdCRuoCBs5DK7cxOXJ4S0qlBgNIhoeG+n+5zjIrMQtBlqM6n
	KNVky4cN/rmJ8tjyB0IHohqIpNI++O2K069ff/VPVveTM9KWcvZ9ics4ZMO9jAelPpDCmB9Uxoo
	i44Rbn/Kju1Zu77w/hJVA/Z+KbbznbKJFf0R6sPFgiKdRYA1I6T4K4Pp0enSG9HLgROTKCZGN1D
	U+W4l+oPDUQSkzCGqY5w4deyhBK6wYliahtVLqXHbWkMjbuNV9x08apnhKpmstObRy+Mx1viD+d
	hv4tzeZMhP749MMr0Oha0WsLMYa3tdPD42ccQdG1wSpGQNXVyCvQ7zpMyhpEY8eSjwhXgADlDj+
	TfhnxbsZ8RkSMhzAl3Lp7bR0J0GMVkWfOub94DrrEMgjEwXHcNI=
X-Received: by 2002:a05:600c:828e:b0:4a2:392:9de2 with SMTP id 5b1f17b1804b1-4bbeb8ede8dmr20737355e9.28.1796371868253;
        Fri, 04 Dec 2026 00:11:08 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:06 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:07 +0100
Subject: [PATCH v4 6/9] drm/meson: select RGB plane registers by OSD index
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
Message-Id: <20261204-meson-g12a-osd2-v4-6-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=6734;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=XJlZ/5J4LSL2xVKajm3pxoC+tAoWD0jeXLMjiusjCxw=;
 b=WVd82DL1UnD6BMAnpwTIT1QcjbLpLwpzStaq4V/V2+O/CmOvf2A8xuTLVBnRT5MzAw5mVZu5G
 sPFTiHk9ybqCSvRIcMCAMBzE0z1xvHjglFHdamod+xEeIzRkUnCrPtz
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

Pass the OSD index through plane creation and use it to select the scanout
cache, canvas and control registers. Move the common register writes to
meson_crtc_flush_osd() so OSD2 can reuse them.

Keep OSD1 as the only registered RGB plane and preserve its AFBC test and
hardware programming order.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 33 +++++++++++++++++++--------------
 drivers/gpu/drm/meson/meson_drv.c   |  2 +-
 drivers/gpu/drm/meson/meson_plane.c | 25 ++++++++++++++++---------
 drivers/gpu/drm/meson/meson_plane.h |  2 +-
 4 files changed, 37 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 27a10508c56e..71efaa58c183 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -145,6 +145,24 @@ static void meson_crtc_atomic_enable(struct drm_crtc *crtc,
 	drm_crtc_vblank_on(crtc);
 }
 
+static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
+{
+	struct meson_osd_state *osd = &priv->viu.osd[index];
+	u32 ctrl_stat = index ? VIU_OSD2_CTRL_STAT : VIU_OSD1_CTRL_STAT;
+	u32 ctrl_stat2 = index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2;
+	u32 blk0_cfg = index ? VIU_OSD2_BLK0_CFG_W0 : VIU_OSD1_BLK0_CFG_W0;
+	u32 blk0_cfg4 = index ? VIU_OSD2_BLK0_CFG_W4 : VIU_OSD1_BLK0_CFG_W4;
+	unsigned int i;
+
+	writel_relaxed(osd->ctrl_stat, priv->io_base + _REG(ctrl_stat));
+	writel_relaxed(osd->ctrl_stat2, priv->io_base + _REG(ctrl_stat2));
+	for (i = 0; i < 4; i++)
+		writel_relaxed(osd->blk0_cfg[i],
+			       priv->io_base + _REG(blk0_cfg + i));
+
+	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -317,20 +335,7 @@ void meson_crtc_irq(struct meson_drm *priv)
 
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
-		writel_relaxed(priv->viu.osd[0].ctrl_stat,
-			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
-		writel_relaxed(priv->viu.osd[0].ctrl_stat2,
-			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[0],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[1],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[2],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
+		meson_crtc_flush_osd(priv, 0);
 
 		if (priv->viu.osd1_afbcd) {
 			if (meson_crtc->enable_osd1_afbc)
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 4158f2b33ed6..8b5ad1598457 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -328,7 +328,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 			goto exit_afbcd;
 	}
 
-	ret = meson_plane_create(priv);
+	ret = meson_plane_create(priv, 0);
 	if (ret)
 		goto exit_afbcd;
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 466be9b2d169..7e8b87382fff 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -66,6 +66,7 @@
 struct meson_plane {
 	struct drm_plane base;
 	struct meson_drm *priv;
+	unsigned int index;
 	bool enabled;
 };
 #define to_meson_plane(x) container_of(x, struct meson_plane, base)
@@ -268,11 +269,11 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 									   plane);
 	struct drm_rect dest = drm_plane_state_dest(new_state);
 	struct meson_drm *priv = meson_plane->priv;
-	struct meson_osd_state *osd = &priv->viu.osd[0];
 	struct drm_framebuffer *fb = new_state->fb;
 	struct drm_gem_dma_object *gem;
 	unsigned long flags;
-	u8 canvas_id_osd1;
+	unsigned int index = meson_plane->index;
+	struct meson_osd_state *osd = &priv->viu.osd[index];
 
 	/*
 	 * Update Coordinates
@@ -296,12 +297,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 				   OSD_BLK0_ENABLE;
 
 	osd->ctrl_stat2 = readl(priv->io_base +
-					  _REG(VIU_OSD1_CTRL_STAT2));
-
-	canvas_id_osd1 = priv->canvas_id_osd[0];
+					  _REG(index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2));
 
 	/* Set up BLK0 to point to the right canvas */
-	osd->blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
+	osd->blk0_cfg[0] = priv->canvas_id_osd[index] << OSD_CANVAS_SEL;
 
 	if (priv->viu.osd1_afbcd) {
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
@@ -441,7 +440,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 				    priv->io_base + _REG(VPP_MISC));
 
 	meson_plane->enabled = false;
-	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
@@ -554,7 +553,14 @@ static const uint64_t format_modifiers_default[] = {
 	DRM_FORMAT_MOD_INVALID,
 };
 
-int meson_plane_create(struct meson_drm *priv)
+/**
+ * meson_plane_create - Register an RGB plane
+ * @priv: Meson DRM device
+ * @index: Zero-based OSD index
+ *
+ * Return: 0 on success or a negative error code.
+ */
+int meson_plane_create(struct meson_drm *priv, unsigned int index)
 {
 	struct meson_plane *meson_plane;
 	struct drm_plane *plane;
@@ -567,6 +573,7 @@ int meson_plane_create(struct meson_drm *priv)
 		return -ENOMEM;
 
 	meson_plane->priv = priv;
+	meson_plane->index = index;
 	plane = &meson_plane->base;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -588,7 +595,7 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
 	if (ret) {
 		drm_plane_cleanup(plane);
 		return ret;
diff --git a/drivers/gpu/drm/meson/meson_plane.h b/drivers/gpu/drm/meson/meson_plane.h
index 1460e182cd22..6e891d54bb63 100644
--- a/drivers/gpu/drm/meson/meson_plane.h
+++ b/drivers/gpu/drm/meson/meson_plane.h
@@ -13,6 +13,6 @@
 
 #include "meson_drv.h"
 
-int meson_plane_create(struct meson_drm *priv);
+int meson_plane_create(struct meson_drm *priv, unsigned int index);
 
 #endif /* __MESON_PLANE_H */

-- 
2.34.1

