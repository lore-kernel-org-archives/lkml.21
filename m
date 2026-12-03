Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327919;
	b=G1PjarXYJai6nuSRBgkcmEXq98K1FIKmfC+0FRukM4Jgs2Q3EJtC2MDWk40EHoj024fk
	 jonzCr+6+lTZagL/zsDfZqniyBueM88WCkX5Uy3oZ7hBlGCK0I33X91DfYIH467aH356O
	 1B2EtdbAETpUmH2VDR7COrCTUtFnmSvlcOY3x15h/gzeWMxRs7d7RUFd9/8bynOo8JRRc
	 vrRz7EyXBzcqkE+MaytMEdsnCXBuvtxHjKwVw3wwtz263X9MH1h4GPm/PjBJlyEYR/eX9
	 ipyUKWod06sAJ3KXGnpXDyg9/eEhUblcLrZC8l2RckFwq/7dU/IZ71g9MVjrp/2XrNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=O+O2okQi2dMQ/iw6Iyso4RIDeeQECnePWGCPEoh7hzA=;
	b=3ORQMwy7bgUFTXtI+ffARHGwf8FNPwhgFJRi6XzYLHe5zYzBTjo48vRrK1dy3gAJiabD
	 6C9w1gcQ2QvOH72MffsI9rWHVm+VkYs7IB1yHBE6SuUgtJoOGkv+GlGyDRyKd9b7fiipd
	 gpNlPEUcbfY4felTNd0qP3sSBVrxU3BJkRchNuPvGE+Lk0YNfz4+4JnUW6s+IdnLuHCDZ
	 UieDC8Aycpbj/JYDunQ4Rdanw21K54PH9Ne7bsZEY5NVrjSLRp2rlg5yxX7IQd+jmFHh+
	 jteQTffEcyJeDfvLL7cxv7dXJyvqezgmVsGebK5VermszH1Eyq0zH8rgz1wPi2ltpCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lyosNvoW;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6750E606A69A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6750E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lyosNvoW
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491971ac844so197369f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327918; x=1796932718; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+O2okQi2dMQ/iw6Iyso4RIDeeQECnePWGCPEoh7hzA=;
        b=lyosNvoWyzJYL+KSTx2CjmFHLtiIFYVI88R3mE/vmouLdeeCEn/njjZaThvkZbNdom
         XZra7MjKssQK5g4w0lhHKDW3Cau3vD2pdFMCL+4B5TB1pQv5ccyTGVZeENj/BDg8rz1+
         a2DvpQIoHN1T8Jpf1+REnfeDXEMoZvZtezG7GwXOg0FTlZ6MvsKtyH29eofevMhPc2xk
         BddfXSS3lxUsmNXrGD7E0JFf8ZTZ95wnZW/hkamSWqMYTOFwSGBYnvr0IOpLdBGdZvAT
         5750UQ6N7s0d86KXRX9u2Pwvw0DFLVUqKTbSD07bdfNiwgsLpijTGdjZCtxugHpSXLf9
         JWdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327918; x=1796932718;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+O2okQi2dMQ/iw6Iyso4RIDeeQECnePWGCPEoh7hzA=;
        b=CkEvo4Lw3RmkgSCWSPbrX3vlgMizdngWCy1xHgFNO5rA6EC0pK5TrVnsjyDRgUTAqp
         zIPt0s5mSc4NuWKBbPmolXr3FQs+6CQo3oKc9gknvEfnEC9IOLgyY2B+ywDn+yz7M/gc
         XoqMy9693s8KyxcFI26cHOf+mM8TxS5eZEPbDHW6kWF7LFAOJKbnZDo0PU9szU7o5H86
         JyTArsJHQ9b8IfHtf6ZslTvmp89OZ515wYjRVLJ/ix4eNQ64TaKvxP1Ib1anuU3xlj8p
         QS4UltRI8NxxBiFOwUKK8JJmnNUpDnQd4X0jvMGvUDdJi0LCDk2kIqFL++T4ZvZAYYNV
         YZ3g==
X-Forwarded-Encrypted: i=1; AL+hErFI/YgL5so57zHmATgR9bq9GVwFZ9mFS7F5B2CbNg8jCMkAKPmCeETjbcGhmXo38nGUKSYS839481Sql8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SRkJVkyMz1oDdO4cEAmShoR/QLw6Zi+Eg/aTWKeiYnyl3daGr
	FlBZvXWIyjE5H8Lj4iQ/qn6KNQSkYIlRxZ5Rk45+sq2oyXEvuuDQzomEKMn7YwF/Y64=
X-Gm-Gg: AZFdTZcoTHmCZhVRaiSH0gvZMEXAcRiOAocRmzj7eOQR/ya1dLPytc0InEhv/EAtRmA
	40wBlHKKDwhb1BW2r2qouQPcm2uVSZj0JWsvLL4GtoMlDpUJVkXt+17Vj8M+2ll8taUV5oLIYcq
	G1xzWav/ZKwND0SrQ8356jz+Hwl61z4tnH3LiBwYBfLyOV+ziNAfkTcWNabDSMMc8p1EB0j5DhO
	io1US+jXFII9fBzxO7WRh5Zy1Z1fMRpynjLL1qhV97Nkov0vh/ymwhcgfCy+T5yZjikZ51tJ++B
	ZYzyd/DKJVN9yvSRGIN85RFiFBpA3OomLeoAszDt4mU2u95Ht5icNQJG5hM24Kw4AW5/V2iKrQK
	gU3ZQw6wVeUOqWJVwcaTYiO2+fq1sNoFYK5nVj0RXEjlISkOB9w2ZGwOpAg0odbVKFf2qlAgEK4
	xqpGGO+wAmuCAnWGeqjjJDKS4lGakNkPklpOtCWMW7zyovqaNXb1yTYpds9S0/tzwJhkAVgMTIs
	XaG+91+Dlec1tWYb+fxuBSMUIn2WiD3bzr6c1Ik23AA/BjkQh5+p+dvwonnvIc2htbq4XJpBrFm
	FDPSd4i8Mgy6MvYqLpbIyFdt/xkoYgjUNHc554GYFolm3VEpk+8=
X-Received: by 2002:a05:600c:3ba3:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bb88819940mr1034784855e9.30.1796327917758;
        Thu, 03 Dec 2026 11:58:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:37 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:54 +0100
Subject: [PATCH v3 6/9] drm/meson: select RGB plane registers by OSD index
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
Message-Id: <20261203-meson-g12a-osd2-v3-6-2cf76729b5d5@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=6734;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=aVIV9KKk0P7NvuN+zCFtGRSQVn1106A5CxrAbK+3k38=;
 b=mxWx/Gn0ZNSawY/sOSzx8aq1jrNLz2Y5UQcxamlUYuRYe+YgivTtFB20lOHfRpZlvtbbYrbfy
 wzp1ZXJWSjbBmg6cChfux71gxgY7w1z5ojdGtQnWWcqe10umXuknJRn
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
index f52eefdd19cc..79b86d5338d8 100644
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
@@ -251,11 +252,11 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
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
@@ -279,12 +280,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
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
@@ -424,7 +423,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 				    priv->io_base + _REG(VPP_MISC));
 
 	meson_plane->enabled = false;
-	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
@@ -537,7 +536,14 @@ static const uint64_t format_modifiers_default[] = {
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
@@ -550,6 +556,7 @@ int meson_plane_create(struct meson_drm *priv)
 		return -ENOMEM;
 
 	meson_plane->priv = priv;
+	meson_plane->index = index;
 	plane = &meson_plane->base;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -571,7 +578,7 @@ int meson_plane_create(struct meson_drm *priv)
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

