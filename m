Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659913;
	b=vzCcC1uQz4TFdbqqwd7i9ZnMhNwGAbjuCnQK9ng6jhe16Q4L7Xuj0Myx4l0HChB1tWdj
	 +2mpJkeoDXI/ZZ3Ac6N12u9p+zfwj2p+ecwXxNEAZBQHdcDqCNGZiV/0NicdorAk9XdMI
	 fH3l9hLgcdidWntgsONxpY3bS4xKDVxzWHlN1o4Q0bz7NEn1IOw8zbyas7F5WsLheZzsJ
	 HljbsnjNPJEI3kjQz6vrApiK7uEoLgiF6GUic/Jqu+MhN12IjEoO9KRQY1+S5xsqlM13x
	 4mR3iRDBN6Bl9XvP0PhkBGLRYF3qd7Px+bm6nDWmV4ICzz+tvKKJZKgpswoJLlGOnwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nSIms/wz/gF0Vgvj+zYTkbzXytgrL4VXsAzlzp+gj1w=;
	b=H2cCRTUBMwy/0Qq3XZWwG77+NeKqSZ0SaiQBdmPjudAko/tNCwSB1PXUi2exv134gcaf
	 iPmoEGPXkel4d2ihnitJQZPk0QXKDBKo3iWHdFg+dw8BFA7z/4iyxE7V9SBTl3zmM51A4
	 AZZzc7H4/15Vv9+eXqaUj/+gDh1vnMWCS74F7tDqSggI2BFpBdDoscMo41o/MT5j0tK6+
	 Zj6xrVUJD0L+SR+h7RMscHhgue5WEbN/2/ZNpX4Qk5wo9yS//aEBZP9q8TZojNeoSkgTm
	 C9N3whqcuxvomfJot4ftMw51F23oe2+NVzSsZ5Hw0h3CKLVPSHSS7WDBzghyxoyYU7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="P/HZzxsV";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CE8606F0C7
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CE8606F0C7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=P/HZzxsV
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so27862995e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659911; x=1797264711; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nSIms/wz/gF0Vgvj+zYTkbzXytgrL4VXsAzlzp+gj1w=;
        b=P/HZzxsV9UJ3SEE8+K0LYWjQsZ7bz38ojjBm74ktmLr898VvRkjV7lLPFrqQ8nZcgx
         7aD6vb4o0r0cymT/ewXPThL8vcH5YbVwJ5Go+faY2GbacdlvATHGuddiF1u3ARfRD/+g
         Mss2lhGTJIRcnP9Z+rb/vWDEgBmPs7b1enaaVpEP3AmycjaYeNbXDW7iJP2aLBZ5doIl
         K5vM23I/NQ5T7p6sUIPfuAwwbLHeWCEz8+RWK8d4O1QXa6Q59g38snNMO/xh5bV9RkyD
         u6ItRQ1uTf4AD5Ny8QCYPNljar4hCgmhiE3RyYl/P1rqPxUMOgzFuEHbbyGhA/FVGvGP
         IhXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659911; x=1797264711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nSIms/wz/gF0Vgvj+zYTkbzXytgrL4VXsAzlzp+gj1w=;
        b=2cuvK0ryMQUZnwetc253uOeDeDBzVAkif7ad7ADPshOWGIVw4tuxU9pv20SlFpqg6F
         RPqa91h2BKTyB8D2nn51lYBVElOX8LsOc//q0wQ3lDZY/iUi5pbbawCDBVqGBZlUyc6u
         1iANY8QbIsbynW/PM8jVfLl3mGzgtPpUjK1Qr71aMsfbiEENDCnBlxA10LrHP4CiT+0k
         ml13Am7m42Jl0dXCyjlG2sEqS45twbFzFH+dRB9VMIZT9JotYDepEWoP+MdYlyuAKTeu
         AgaVSJIbHZeEhx/WYS1IMQYH8rhCCxglSV1OxW17Q47+kiF8Q1np21mfEcnhu9rlGxPe
         sBkw==
X-Forwarded-Encrypted: i=1; AL+hErF0SejAG24tx8MUcyqTP2LyyWB/MIL0ZIovG1VVM6rsmJFwK8ZrPMMPcL+39kyXHMIHrfnrekncBJSDe5o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8WjvkAdAC1P/uVwG3zw+WBE2RWamWFALysQqWVS5a5Un2UQRO
	xeJtjHkz3sGOSofgmZXF/Ok0BlTTxV+6YKwHyaGkrK7BnsJBa4mYWv7JBHtIHiq2a40=
X-Gm-Gg: AZFdTZeUTaWqOkgwfj1S0wIqI4fEox7oMYAh+LZp3hyUL3CenmsTtmKsY6ctTflhFJU
	wlLV5IyWWRL5Mfy2K9xwR/CbqPGUhdYGPhF19cX6n3Cgz2XJcv4uUoBsNHM3SDF4AX14NJzfijk
	W7tMaM3SwyY/7w0s5wSvLfezQapwwkyFfEDUs/bfI2znr64u73EjQhBTQGEkKw+Sc86cmpmkZvV
	YmYy5RBDu5djD9yXLZ0DX3AquIMy14A9IqLeUk0P63FgajNXtFuzQOByE//gY93iWlLfAzhPR+y
	NuwZcoyqBopgML1gSP8UHXX/JjBdmX4jMhCSvTal/qE50wHB4T6dkH7syCNaxVRDpS8yuIYMGXV
	jokF5lHABIr9uSk5+2e8kRm+6uorD1KLajO9uyClOu456bcuPfpkR7Kd4473CQPHlixz7xfKPEC
	W+nYLmGBhJ5Mw+i/ND03rrpYjJU0bo+yiNiOzj7gyadS/zFG2mgTLZ1ucU3rjxY4OY0bDiDFJ73
	OVm5XoomBEB8ipNFtLSQTFsFxYfClRPVBjKGzaBjBiQ0hUNG5l3BiOHDsz9N81IH+Kt6r/pAlCn
	P6kaxVI2M9itEDbKmDqoQvfjjnCQkTqA1cYcaT+QNVhy63uPB+Q=
X-Received: by 2002:a05:600c:4f84:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bbeb8d0df0mr230448745e9.17.1796659910867;
        Mon, 07 Dec 2026 08:11:50 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:50 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:50 +0100
Subject: [PATCH v5 06/11] drm/meson: select RGB plane registers by OSD
 index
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
Message-Id: <20261207-meson-g12a-osd2-v5-6-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=6791;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=lyHiCctbn5uGj1lHA/bIr/Fi4IrIxYPQwpqIz5SvLZA=;
 b=WK2hGo/VUlYXLKy2yQ+hJXOBOZsd4tUUubGI5AJ/vWHR/WTbXsjSBHWi+bpyo7K5KIA2XgUGR
 83nWKwyBnWACnLiXNaF3mLNecKLUPTHgubLXzURr8bn6Qkuli7iUbiv
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

Pass the OSD index through plane creation and use it to select the scanout
cache, canvas and control registers. Move the common register writes to
meson_crtc_flush_osd() so OSD2 can reuse them.

Keep OSD1 as the only registered RGB plane and preserve its AFBC test and
hardware programming order.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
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
index 583bc2523bf0..9a766993c201 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -379,7 +379,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 			goto exit_afbcd;
 	}
 
-	ret = meson_plane_create(priv);
+	ret = meson_plane_create(priv, 0);
 	if (ret)
 		goto exit_afbcd;
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 224b8936135a..85490a03d707 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -67,6 +67,7 @@
 struct meson_plane {
 	struct drm_plane base;
 	struct meson_drm *priv;
+	unsigned int index;
 	bool enabled;
 };
 #define to_meson_plane(x) container_of(x, struct meson_plane, base)
@@ -269,11 +270,11 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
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
@@ -297,12 +298,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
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
@@ -443,7 +442,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 				    priv->io_base + _REG(VPP_MISC));
 
 	meson_plane->enabled = false;
-	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
@@ -556,7 +555,14 @@ static const uint64_t format_modifiers_default[] = {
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
@@ -569,6 +575,7 @@ int meson_plane_create(struct meson_drm *priv)
 		return -ENOMEM;
 
 	meson_plane->priv = priv;
+	meson_plane->index = index;
 	plane = &meson_plane->base;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -590,7 +597,7 @@ int meson_plane_create(struct meson_drm *priv)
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

