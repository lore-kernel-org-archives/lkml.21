Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327917;
	b=X1I77JLB9gfxceKcSwsPbRQS+0gSgivQt6CjJsLwSL7TeeSn8IeBgZ3IMoL7L9fxRCUd
	 380Y8XnnmGgeKQQU1PuNbI4lK3nSkHgK/ne3c9Z8+q0KK+0AWv99lOb9WvNeBKqkuQDw8
	 hrth5PH2V8NEetDdsAdFeK+5eAHU5LMFZUGC89rvIAdwAfN/2hMgxE46cvz1rLT0EgK/5
	 OeLO2Y4Ssc/oqB9JsfpBUxDlmprE23jMnY/k4Tz2pmDkOn4C6Sk+a+pDeE4kgfv8elBoq
	 2nwa6gUsZ+Sv5G/lzPKpdraAnYzzOpaE/5hnRXsy+UIkRlvz3jK1fUDBkKsOd55F+1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=THI1WvwhhS/HQZr74ULBdRP9hA4bYR6dgt7TMKmFEhs=;
	b=Iti2Dzw5swIkDh91vuE2rUHoRYDCEe4OTA6VT1pNJcJYRoei+f+L17ICUoukdjE7DZxj
	 Y7OFDe6Uzwy+2x9G7UyZ43+uydFmOImd4j88bMONZ/iRrVXUQzKvtpNbfLLY0KgMkSVqM
	 +GElHd1OS3spekpGrZAxX9QsWqX0VW4nMnTQAdzIytEqOTiASgFsafA8Lvj3MaGMM0Xu+
	 DWY1uKpUz/l7a3ZFifQ22RMW05li3R8tQvpUpHCWsxH1DqJIC7aZq6472yjGSS9GndBsR
	 HJ0JILEnt/zt2Dpv/g14/fh6SysAuLq7GhYM/y4ftPDOX7TeM1j/AAKOT7LfpJeut/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QDdUFpT6;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A72606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A72606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QDdUFpT6
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso1099155e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327915; x=1796932715; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=THI1WvwhhS/HQZr74ULBdRP9hA4bYR6dgt7TMKmFEhs=;
        b=QDdUFpT68v9kA/NXqgF9GY044QBPM3TQHYiYrTeDojnqcBfoooc/f4Z+L3FDmS89Ts
         PfCyYQF3bjsXKbMsIHG8UWhxXRQBlnhGohfNSwojFbrUcAoQrkeBSjPctnaAiZfWWGQs
         WVmj1enGb2S+FyQxB1Q49bSkOVpxy53dfI34OWS0TovrMmMewgl4pd+ErCKyAW1weLLA
         wVXPM5EyLkKABIljXkBqXKwn/EbDCSfc07zjtMiZ+04LPzJHTcgurMv6NW1zHHiuwn9p
         6e0ww/NXGOQcPK4LMmTKPO2AvNw78yaezqkfdtqKRVD6eBhZL+5ue7izSFEbDQFe6h4B
         CcSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327915; x=1796932715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=THI1WvwhhS/HQZr74ULBdRP9hA4bYR6dgt7TMKmFEhs=;
        b=OijT2eyJ6fbTf/EGGQW80mYAau5XrlOWyqN1w/RyLVjUuSZOTdAiEXt3Ronx22OOn5
         ZwLvwLw66eLBURNJ2UvadoeUFsyp13KHQmm5jkHXD5sexwhR4IsZvO0HmYjWiErXEa1K
         BHlF9Dnl1pWTSUwK56Qd3KD2OmlrjrpikDvLa4pncFBbh7hibph6OR1066y5b+GwB5uK
         jVAlwBntMYt8hUI3GRXuY9xdvLNCLQ6TZ26rL9o6e12T1urNeF4crUugJVq4UocnYQib
         UlfQTg34y42UCEAHJu7Oxwdjg99VcTQV+K6un57rrkwdPLoLnOGDEUDZNo3Ki+++YLp1
         U50A==
X-Forwarded-Encrypted: i=1; AL+hErHHnbG0y/db5JLQCy8yHqVAxOStj0f0+emUoVm/3P3Os8ePHSM8D94c1EMWbxF9r9vXXzlgWIkhKdXLv1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nzrJufxkGlNB2SltfSPZAmz49eP0Bh4mkpLqTmgoQWVGHb4nm
	M1nQZtV1zRvaBF1nTXYUMeRi1YFoICrvjCs6OqzWfWEmZXM+5usVBy5x/bajEd+DLDU=
X-Gm-Gg: AZFdTZc9TEDPrWuCCRY0Sk4f4gRCFSZ5ZWVUkFVlclnJZj5EjDOxuj8TJ5Va4HclRjE
	Fs+aJfNHbJhKrbDNMO7pKC6hPByTnY0cSU4pbglbiifw/gOrFcv4iTeJUi80cI4lIvWZLoahfTK
	BzHlngpRj+mWc8opTdZrQPMNqWtCFewylYkWjohyHG/GT6s3TXp9Gq+mCmNvxD6+T+/tkBkmfv5
	iPSnawNmdgwvveLRLZDsLhvaahujBeTalrysRWpImWb8/VPLvSY2bDjg9dOrEyvONRl5mfUSsC3
	azrsFnx+fmNYylCkjRiOLn0BOSIe0RHvpGbw1AYEG6ymygZ7qK6f00ryd4c+Yk8iWKX7hRnFP0n
	ARwhHICQqdNpxySJ3LGuMnFnwpvevhov+RABzqihdCrU046spGjVHInXgCyy/hS57ET0DgW6Iri
	rs6qnItDJ+uybwWS6x9HETIrrSzZKf3esGvbTWSDYz23lBdZrSqmxm1j+6XEXJ7BXxCMx7ehwZO
	m9Lz5W5J1RGauf9zbic1+/QIcqoEyWTpspx+0lAvM7aYmVjcPPTY2Ej0+Hhzd5n3QWS+zNX9Aen
	+8oOHqLyFJhsfZSUX38Ihxd4WX/7pmGgeIcXSxuI52Ckn7M9b6zWWL6NrYTjKnP7KlI3gq0H
X-Received: by 2002:a05:600c:1115:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bbabcd428bmr377146855e9.19.1796327915455;
        Thu, 03 Dec 2026 11:58:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:35 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:51 +0100
Subject: [PATCH v3 3/9] drm/meson: keep RGB scanout state per OSD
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
Message-Id: <20261203-meson-g12a-osd2-v3-3-2cf76729b5d5@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=20494;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=QLOjXqhCZ3HyZP0cu8ZSsoeoDi+0LNZwJADTrYm+bDQ=;
 b=2ogPAWG5fVUgX14GobilG91HRrUR+5VjHULpx2YvFmf0lUtU5YeqFsYWTGBSc8WRzWP8VJkYD
 VeIFJpF32iXDCHhKznsNxMhX32ylES1icKXMfFeLZwC4FMYuTDwA57S
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

Group the register cache and framebuffer parameters per RGB plane. Keep
the primary scaler and AFBC controls separate so each OSD can own its
scanout state.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c      | 58 ++++++++++++++--------------
 drivers/gpu/drm/meson/meson_drv.c       |  6 +--
 drivers/gpu/drm/meson/meson_drv.h       | 42 +++++++++++++-------
 drivers/gpu/drm/meson/meson_osd_afbcd.c | 36 ++++++++---------
 drivers/gpu/drm/meson/meson_plane.c     | 68 ++++++++++++++++-----------------
 drivers/gpu/drm/meson/meson_viu.c       |  4 +-
 6 files changed, 113 insertions(+), 101 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index d1317ddcdfab..27a10508c56e 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -155,8 +155,8 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	drm_crtc_vblank_off(crtc);
 
-	priv->viu.osd1_enabled = false;
-	priv->viu.osd1_commit = false;
+	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[0].commit = false;
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
@@ -180,8 +180,8 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	drm_crtc_vblank_off(crtc);
 
-	priv->viu.osd1_enabled = false;
-	priv->viu.osd1_commit = false;
+	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[0].commit = false;
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
@@ -222,7 +222,7 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
 
-	priv->viu.osd1_commit = true;
+	priv->viu.osd[0].commit = true;
 	priv->viu.vd1_commit = true;
 }
 
@@ -268,16 +268,16 @@ static void meson_crtc_g12a_enable_osd1_afbc(struct meson_drm *priv)
 
 static void meson_g12a_crtc_enable_osd1(struct meson_drm *priv)
 {
-	writel_relaxed(priv->viu.osd_blend_din0_scope_h,
+	writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
 		       priv->io_base +
 		       _REG(VIU_OSD_BLEND_DIN0_SCOPE_H));
-	writel_relaxed(priv->viu.osd_blend_din0_scope_v,
+	writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
 		       priv->io_base +
 		       _REG(VIU_OSD_BLEND_DIN0_SCOPE_V));
-	writel_relaxed(priv->viu.osb_blend0_size,
+	writel_relaxed(priv->viu.osd[0].blend_size,
 		       priv->io_base +
 		       _REG(VIU_OSD_BLEND_BLEND0_SIZE));
-	writel_relaxed(priv->viu.osb_blend1_size,
+	writel_relaxed(priv->viu.osd[0].blend_size,
 		       priv->io_base +
 		       _REG(VIU_OSD_BLEND_BLEND1_SIZE));
 	writel_bits_relaxed(3 << 8, 3 << 8,
@@ -316,21 +316,21 @@ void meson_crtc_irq(struct meson_drm *priv)
 	unsigned long flags;
 
 	/* Update the OSD registers */
-	if (priv->viu.osd1_enabled && priv->viu.osd1_commit) {
-		writel_relaxed(priv->viu.osd1_ctrl_stat,
-				priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
-		writel_relaxed(priv->viu.osd1_ctrl_stat2,
-				priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
-		writel_relaxed(priv->viu.osd1_blk0_cfg[0],
-				priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
-		writel_relaxed(priv->viu.osd1_blk0_cfg[1],
-				priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
-		writel_relaxed(priv->viu.osd1_blk0_cfg[2],
-				priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
-		writel_relaxed(priv->viu.osd1_blk0_cfg[3],
-				priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
-		writel_relaxed(priv->viu.osd1_blk0_cfg[4],
-				priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
+	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
+		writel_relaxed(priv->viu.osd[0].ctrl_stat,
+			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
+		writel_relaxed(priv->viu.osd[0].ctrl_stat2,
+			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
+		writel_relaxed(priv->viu.osd[0].blk0_cfg[0],
+			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
+		writel_relaxed(priv->viu.osd[0].blk0_cfg[1],
+			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
+		writel_relaxed(priv->viu.osd[0].blk0_cfg[2],
+			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
+		writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
+			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
+		writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
+			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
 
 		if (priv->viu.osd1_afbcd) {
 			if (meson_crtc->enable_osd1_afbc)
@@ -367,10 +367,10 @@ void meson_crtc_irq(struct meson_drm *priv)
 				priv->io_base + _REG(VPP_OSD_VSC_CTRL0));
 
 		if (!priv->viu.osd1_afbcd)
-			meson_canvas_config(priv->canvas, priv->canvas_id_osd1,
-					    priv->viu.osd1_addr,
-					    priv->viu.osd1_stride,
-					    priv->viu.osd1_height,
+			meson_canvas_config(priv->canvas, priv->canvas_id_osd[0],
+					    priv->viu.osd[0].addr,
+					    priv->viu.osd[0].stride,
+					    priv->viu.osd[0].height,
 					    MESON_CANVAS_WRAP_NONE,
 					    MESON_CANVAS_BLKMODE_LINEAR, 0);
 
@@ -385,7 +385,7 @@ void meson_crtc_irq(struct meson_drm *priv)
 			meson_crtc->vsync_forced = true;
 		}
 
-		priv->viu.osd1_commit = false;
+		priv->viu.osd[0].commit = false;
 	}
 
 	/* Update the VD1 registers */
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 920e43b93d09..4158f2b33ed6 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -247,7 +247,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 		goto free_drm;
 	}
 
-	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_osd1);
+	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_osd[0]);
 	if (ret)
 		goto free_drm;
 	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_vd1_0);
@@ -372,7 +372,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 free_canvas_vd1_0:
 	meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
 free_canvas_osd1:
-	meson_canvas_free(priv->canvas, priv->canvas_id_osd1);
+	meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
 free_drm:
 	drm_dev_put(drm);
 
@@ -397,7 +397,7 @@ static void meson_drv_unbind(struct device *dev)
 	struct drm_device *drm = priv->drm;
 
 	if (priv->canvas) {
-		meson_canvas_free(priv->canvas, priv->canvas_id_osd1);
+		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_1);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_2);
diff --git a/drivers/gpu/drm/meson/meson_drv.h b/drivers/gpu/drm/meson/meson_drv.h
index be4b0e4df6e1..77a5c5e792e9 100644
--- a/drivers/gpu/drm/meson/meson_drv.h
+++ b/drivers/gpu/drm/meson/meson_drv.h
@@ -40,6 +40,32 @@ struct meson_drm_soc_limits {
 	unsigned long long max_hdmi_phy_freq;
 };
 
+/**
+ * struct meson_osd_state - RGB plane registers applied at vblank
+ * @enabled: Whether the plane is visible
+ * @commit: Whether the register cache is ready to be applied
+ * @ctrl_stat: OSD control and global alpha
+ * @ctrl_stat2: Pixel alpha replacement control
+ * @blk0_cfg: Format and source/destination rectangles
+ * @addr: Framebuffer DMA address, including its plane offset
+ * @stride: Framebuffer pitch in bytes
+ * @height: Framebuffer height in pixels
+ * @width: Framebuffer width in pixels
+ * @blend_size: OSD blender input size
+ */
+struct meson_osd_state {
+	bool enabled;
+	bool commit;
+	u32 ctrl_stat;
+	u32 ctrl_stat2;
+	u32 blk0_cfg[5];
+	u32 addr;
+	u32 stride;
+	u32 height;
+	u32 width;
+	u32 blend_size;
+};
+
 struct meson_drm {
 	struct device *dev;
 	enum vpu_compatible compat;
@@ -48,7 +74,7 @@ struct meson_drm {
 	int vsync_irq;
 
 	struct meson_canvas *canvas;
-	u8 canvas_id_osd1;
+	u8 canvas_id_osd[2];
 	u8 canvas_id_vd1_0;
 	u8 canvas_id_vd1_1;
 	u8 canvas_id_vd1_2;
@@ -63,19 +89,11 @@ struct meson_drm {
 
 	/* Components Data */
 	struct {
-		bool osd1_enabled;
+		struct meson_osd_state osd[2];
 		bool osd1_interlace;
-		bool osd1_commit;
 		bool osd1_afbcd;
-		uint32_t osd1_ctrl_stat;
-		uint32_t osd1_ctrl_stat2;
-		uint32_t osd1_blk0_cfg[5];
 		uint32_t osd1_blk1_cfg4;
 		uint32_t osd1_blk2_cfg4;
-		uint32_t osd1_addr;
-		uint32_t osd1_stride;
-		uint32_t osd1_height;
-		uint32_t osd1_width;
 		uint32_t osd_sc_ctrl0;
 		uint32_t osd_sc_i_wh_m1;
 		uint32_t osd_sc_o_h_start_end;
@@ -86,10 +104,6 @@ struct meson_drm {
 		uint32_t osd_sc_h_phase_step;
 		uint32_t osd_sc_h_ctrl0;
 		uint32_t osd_sc_v_ctrl0;
-		uint32_t osd_blend_din0_scope_h;
-		uint32_t osd_blend_din0_scope_v;
-		uint32_t osb_blend0_size;
-		uint32_t osb_blend1_size;
 
 		bool vd1_enabled;
 		bool vd1_commit;
diff --git a/drivers/gpu/drm/meson/meson_osd_afbcd.c b/drivers/gpu/drm/meson/meson_osd_afbcd.c
index 0cdbe899402f..8f6e9bb73a30 100644
--- a/drivers/gpu/drm/meson/meson_osd_afbcd.c
+++ b/drivers/gpu/drm/meson/meson_osd_afbcd.c
@@ -133,28 +133,28 @@ static int meson_gxm_afbcd_setup(struct meson_drm *priv)
 	writel_relaxed(mode, priv->io_base + _REG(OSD1_AFBCD_MODE));
 
 	writel_relaxed(FIELD_PREP(OSD1_AFBCD_HREG_VSIZE_IN,
-				  priv->viu.osd1_width) |
+				  priv->viu.osd[0].width) |
 		       FIELD_PREP(OSD1_AFBCD_HREG_HSIZE_IN,
-				  priv->viu.osd1_height),
+				  priv->viu.osd[0].height),
 		       priv->io_base + _REG(OSD1_AFBCD_SIZE_IN));
 
-	writel_relaxed(priv->viu.osd1_addr >> 4,
+	writel_relaxed(priv->viu.osd[0].addr >> 4,
 		       priv->io_base + _REG(OSD1_AFBCD_HDR_PTR));
-	writel_relaxed(priv->viu.osd1_addr >> 4,
+	writel_relaxed(priv->viu.osd[0].addr >> 4,
 		       priv->io_base + _REG(OSD1_AFBCD_FRAME_PTR));
 	/* TOFIX: bits 31:24 are not documented, nor the meaning of 0xe4 */
-	writel_relaxed((0xe4 << 24) | (priv->viu.osd1_addr & 0xffffff),
+	writel_relaxed((0xe4 << 24) | (priv->viu.osd[0].addr & 0xffffff),
 		       priv->io_base + _REG(OSD1_AFBCD_CHROMA_PTR));
 
-	if (priv->viu.osd1_width <= 128)
+	if (priv->viu.osd[0].width <= 128)
 		conv_lbuf_len = 32;
-	else if (priv->viu.osd1_width <= 256)
+	else if (priv->viu.osd[0].width <= 256)
 		conv_lbuf_len = 64;
-	else if (priv->viu.osd1_width <= 512)
+	else if (priv->viu.osd[0].width <= 512)
 		conv_lbuf_len = 128;
-	else if (priv->viu.osd1_width <= 1024)
+	else if (priv->viu.osd[0].width <= 1024)
 		conv_lbuf_len = 256;
-	else if (priv->viu.osd1_width <= 2048)
+	else if (priv->viu.osd[0].width <= 2048)
 		conv_lbuf_len = 512;
 	else
 		conv_lbuf_len = 1024;
@@ -164,12 +164,12 @@ static int meson_gxm_afbcd_setup(struct meson_drm *priv)
 
 	writel_relaxed(FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_BGN_H, 0) |
 		       FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_END_H,
-				  priv->viu.osd1_width - 1),
+				  priv->viu.osd[0].width - 1),
 		       priv->io_base + _REG(OSD1_AFBCD_PIXEL_HSCOPE));
 
 	writel_relaxed(FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_BGN_V, 0) |
 		       FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_END_V,
-				  priv->viu.osd1_height - 1),
+				  priv->viu.osd[0].height - 1),
 		       priv->io_base + _REG(OSD1_AFBCD_PIXEL_VSCOPE));
 
 	return 0;
@@ -359,23 +359,23 @@ static int meson_g12a_afbcd_setup(struct meson_drm *priv)
 	meson_rdma_writel_sync(priv, format,
 			       VPU_MAFBC_FORMAT_SPECIFIER_S0);
 
-	meson_rdma_writel_sync(priv, priv->viu.osd1_addr,
+	meson_rdma_writel_sync(priv, priv->viu.osd[0].addr,
 			       VPU_MAFBC_HEADER_BUF_ADDR_LOW_S0);
 	meson_rdma_writel_sync(priv, 0,
 			       VPU_MAFBC_HEADER_BUF_ADDR_HIGH_S0);
 
-	meson_rdma_writel_sync(priv, priv->viu.osd1_width,
+	meson_rdma_writel_sync(priv, priv->viu.osd[0].width,
 			       VPU_MAFBC_BUFFER_WIDTH_S0);
-	meson_rdma_writel_sync(priv, ALIGN(priv->viu.osd1_height, 32),
+	meson_rdma_writel_sync(priv, ALIGN(priv->viu.osd[0].height, 32),
 			       VPU_MAFBC_BUFFER_HEIGHT_S0);
 
 	meson_rdma_writel_sync(priv, 0,
 			       VPU_MAFBC_BOUNDING_BOX_X_START_S0);
-	meson_rdma_writel_sync(priv, priv->viu.osd1_width - 1,
+	meson_rdma_writel_sync(priv, priv->viu.osd[0].width - 1,
 			       VPU_MAFBC_BOUNDING_BOX_X_END_S0);
 	meson_rdma_writel_sync(priv, 0,
 			       VPU_MAFBC_BOUNDING_BOX_Y_START_S0);
-	meson_rdma_writel_sync(priv, priv->viu.osd1_height - 1,
+	meson_rdma_writel_sync(priv, priv->viu.osd[0].height - 1,
 			       VPU_MAFBC_BOUNDING_BOX_Y_END_S0);
 
 	meson_rdma_writel_sync(priv, MESON_G12A_AFBCD_OUT_ADDR,
@@ -383,7 +383,7 @@ static int meson_g12a_afbcd_setup(struct meson_drm *priv)
 	meson_rdma_writel_sync(priv, 0,
 			       VPU_MAFBC_OUTPUT_BUF_ADDR_HIGH_S0);
 
-	meson_rdma_writel_sync(priv, priv->viu.osd1_width *
+	meson_rdma_writel_sync(priv, priv->viu.osd[0].width *
 			       (meson_g12a_afbcd_bpp(priv->afbcd.format) / 8),
 			       VPU_MAFBC_OUTPUT_BUF_STRIDE_S0);
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 0506e29b6ef3..1698aaecee88 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -117,14 +117,14 @@ static u32 meson_g12a_afbcd_line_stride(struct meson_drm *priv)
 
 	switch (priv->afbcd.format) {
 	case DRM_FORMAT_RGB565:
-		line_stride = ((priv->viu.osd1_width << 4) + 127) >> 7;
+		line_stride = ((priv->viu.osd[0].width << 4) + 127) >> 7;
 		break;
 	case DRM_FORMAT_RGB888:
 	case DRM_FORMAT_XRGB8888:
 	case DRM_FORMAT_ARGB8888:
 	case DRM_FORMAT_XBGR8888:
 	case DRM_FORMAT_ABGR8888:
-		line_stride = ((priv->viu.osd1_width << 5) + 127) >> 7;
+		line_stride = ((priv->viu.osd[0].width << 5) + 127) >> 7;
 		break;
 	}
 
@@ -251,6 +251,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 									   plane);
 	struct drm_rect dest = drm_plane_state_dest(new_state);
 	struct meson_drm *priv = meson_plane->priv;
+	struct meson_osd_state *osd = &priv->viu.osd[0];
 	struct drm_framebuffer *fb = new_state->fb;
 	struct drm_gem_dma_object *gem;
 	unsigned long flags;
@@ -273,65 +274,65 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 		priv->viu.osd1_afbcd = false;
 
 	/* Enable OSD and BLK0, set max global alpha */
-	priv->viu.osd1_ctrl_stat = OSD_ENABLE |
+	osd->ctrl_stat = OSD_ENABLE |
 				   (0x100 << OSD_GLOBAL_ALPHA_SHIFT) |
 				   OSD_BLK0_ENABLE;
 
-	priv->viu.osd1_ctrl_stat2 = readl(priv->io_base +
+	osd->ctrl_stat2 = readl(priv->io_base +
 					  _REG(VIU_OSD1_CTRL_STAT2));
 
-	canvas_id_osd1 = priv->canvas_id_osd1;
+	canvas_id_osd1 = priv->canvas_id_osd[0];
 
 	/* Set up BLK0 to point to the right canvas */
-	priv->viu.osd1_blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
+	osd->blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
 
 	if (priv->viu.osd1_afbcd) {
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 			/* This is the internal decoding memory address */
 			priv->viu.osd1_blk1_cfg4 = MESON_G12A_AFBCD_OUT_ADDR;
-			priv->viu.osd1_blk0_cfg[0] |= OSD_ENDIANNESS_BE;
-			priv->viu.osd1_ctrl_stat2 |= OSD_PENDING_STAT_CLEAN;
-			priv->viu.osd1_ctrl_stat |= VIU_OSD1_CFG_SYN_EN;
+			osd->blk0_cfg[0] |= OSD_ENDIANNESS_BE;
+			osd->ctrl_stat2 |= OSD_PENDING_STAT_CLEAN;
+			osd->ctrl_stat |= VIU_OSD1_CFG_SYN_EN;
 		}
 
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM)) {
-			priv->viu.osd1_blk0_cfg[0] |= OSD_ENDIANNESS_LE;
-			priv->viu.osd1_ctrl_stat2 |= OSD_DPATH_MALI_AFBCD;
+			osd->blk0_cfg[0] |= OSD_ENDIANNESS_LE;
+			osd->ctrl_stat2 |= OSD_DPATH_MALI_AFBCD;
 		}
 	} else {
-		priv->viu.osd1_blk0_cfg[0] |= OSD_ENDIANNESS_LE;
+		osd->blk0_cfg[0] |= OSD_ENDIANNESS_LE;
 
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
-			priv->viu.osd1_ctrl_stat2 &= ~OSD_DPATH_MALI_AFBCD;
+			osd->ctrl_stat2 &= ~OSD_DPATH_MALI_AFBCD;
 	}
 
 	/* On GXBB, Use the old non-HDR RGB2YUV converter */
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB))
-		priv->viu.osd1_blk0_cfg[0] |= OSD_OUTPUT_COLOR_RGB;
+		osd->blk0_cfg[0] |= OSD_OUTPUT_COLOR_RGB;
 
 	if (priv->viu.osd1_afbcd &&
 	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
-		priv->viu.osd1_blk0_cfg[0] |= OSD_MALI_SRC_EN |
+		osd->blk0_cfg[0] |= OSD_MALI_SRC_EN |
 			priv->afbcd.ops->fmt_to_blk_mode(fb->modifier,
 							  fb->format->format);
 	} else {
 		switch (fb->format->format) {
 		case DRM_FORMAT_XRGB8888:
 		case DRM_FORMAT_ARGB8888:
-			priv->viu.osd1_blk0_cfg[0] |= OSD_BLK_MODE_32 |
+			osd->blk0_cfg[0] |= OSD_BLK_MODE_32 |
 						OSD_COLOR_MATRIX_32_ARGB;
 			break;
 		case DRM_FORMAT_XBGR8888:
 		case DRM_FORMAT_ABGR8888:
-			priv->viu.osd1_blk0_cfg[0] |= OSD_BLK_MODE_32 |
+			osd->blk0_cfg[0] |= OSD_BLK_MODE_32 |
 						OSD_COLOR_MATRIX_32_ABGR;
 			break;
 		case DRM_FORMAT_RGB888:
-			priv->viu.osd1_blk0_cfg[0] |= OSD_BLK_MODE_24 |
+			osd->blk0_cfg[0] |= OSD_BLK_MODE_24 |
 						OSD_COLOR_MATRIX_24_RGB;
 			break;
 		case DRM_FORMAT_RGB565:
-			priv->viu.osd1_blk0_cfg[0] |= OSD_BLK_MODE_16 |
+			osd->blk0_cfg[0] |= OSD_BLK_MODE_16 |
 						OSD_COLOR_MATRIX_16_RGB565;
 			break;
 		}
@@ -340,10 +341,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	if (!fb->format->has_alpha ||
 	    new_state->pixel_blend_mode == DRM_MODE_BLEND_PIXEL_NONE)
 		/* Ignore the pixel's alpha */
-		priv->viu.osd1_ctrl_stat2 |= OSD_REPLACE_EN;
+		osd->ctrl_stat2 |= OSD_REPLACE_EN;
 	else
 		/* Use the pixel's alpha */
-		priv->viu.osd1_ctrl_stat2 &= ~OSD_REPLACE_EN;
+		osd->ctrl_stat2 &= ~OSD_REPLACE_EN;
 
 	meson_plane_setup_scaler(priv, new_state, &dest);
 
@@ -352,14 +353,14 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	 * where x2 is exclusive.
 	 * e.g. +30x1920 would be (1919 << 16) | 30
 	 */
-	priv->viu.osd1_blk0_cfg[1] =
+	osd->blk0_cfg[1] =
 				((fixed16_to_int(new_state->src.x2) - 1) << 16) |
 				fixed16_to_int(new_state->src.x1);
-	priv->viu.osd1_blk0_cfg[2] =
+	osd->blk0_cfg[2] =
 				((fixed16_to_int(new_state->src.y2) - 1) << 16) |
 				fixed16_to_int(new_state->src.y1);
-	priv->viu.osd1_blk0_cfg[3] = ((dest.x2 - 1) << 16) | dest.x1;
-	priv->viu.osd1_blk0_cfg[4] = ((dest.y2 - 1) << 16) | dest.y1;
+	osd->blk0_cfg[3] = ((dest.x2 - 1) << 16) | dest.x1;
+	osd->blk0_cfg[4] = ((dest.y2 - 1) << 16) | dest.y1;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 		int dst_w = new_state->crtc_w;
@@ -368,19 +369,16 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 		if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
 			dst_h /= 2;
 
-		priv->viu.osd_blend_din0_scope_h = ((dest.x2 - 1) << 16) | dest.x1;
-		priv->viu.osd_blend_din0_scope_v = ((dest.y2 - 1) << 16) | dest.y1;
-		priv->viu.osb_blend0_size = dst_h << 16 | dst_w;
-		priv->viu.osb_blend1_size = dst_h << 16 | dst_w;
+		osd->blend_size = dst_h << 16 | dst_w;
 	}
 
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
-	priv->viu.osd1_stride = fb->pitches[0];
-	priv->viu.osd1_height = fb->height;
-	priv->viu.osd1_width = fb->width;
+	osd->addr = gem->dma_addr + fb->offsets[0];
+	osd->stride = fb->pitches[0];
+	osd->height = fb->height;
+	osd->width = fb->width;
 
 	if (priv->viu.osd1_afbcd) {
 		priv->afbcd.modifier = fb->modifier;
@@ -401,7 +399,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 		meson_plane->enabled = true;
 	}
 
-	priv->viu.osd1_enabled = true;
+	osd->enabled = true;
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
@@ -426,7 +424,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 				    priv->io_base + _REG(VPP_MISC));
 
 	meson_plane->enabled = false;
-	priv->viu.osd1_enabled = false;
+	priv->viu.osd[0].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
index cd399b0b7181..2716d970fe8c 100644
--- a/drivers/gpu/drm/meson/meson_viu.c
+++ b/drivers/gpu/drm/meson/meson_viu.c
@@ -500,7 +500,7 @@ void meson_viu_init(struct meson_drm *priv)
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
 		meson_viu_gxm_disable_osd1_afbc(priv);
 
-	priv->viu.osd1_enabled = false;
-	priv->viu.osd1_commit = false;
+	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[0].commit = false;
 	priv->viu.osd1_interlace = false;
 }

-- 
2.34.1

