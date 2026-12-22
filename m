Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970005;
	b=vpRX18n0+EyrZwRJ+6wbsP5ZSpvzsKJpKqKNjmHaZHjzQIGY/QYLlevRyO1pF6rc9GGI
	 v1LB3vbr/GvBOtuVwjko0EtlFYzN2B1jbKS41hDxMZMPyt7Oyvdl9F03BDO1AYGRTKm9x
	 O/TmJitVSNjedMjboDcqZEbzkvOgog3ExVOEy/db/lz9/mDK8iNJWQIiKRldO+Sh1ch5/
	 BCwj0q7p3gMAYtB+wM9SxJ7eD6sJK6jClycHP05LlmWuSyYAJKs+NgH0LTP9PqPikasAq
	 7zelk/uCb+P+YP93DXy9r3d1brwNVNWttoOniDf3dGyJkHpiATtuQ+eUhbamNaCWG/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=5XvAHlY95iNizqJBJXxVKodoR7i7YZqsDNkuAZDxqnM=;
	b=MwO1G4Z8y+icA3bO/u/zpAGhy2C705pF0WyfHpZyTdvjjKfvW/a0qQ4UoCAIn5pp3ecf
	 oCLDaC4oERbH0/N96dpXBxBwaPLyQAelrEYsULoa1EvGqf8k48H5JcVKCOolbH91eYi3S
	 0oEPq1fWrmuxbkwCBFaTJNcnGc6pIzpyGmpekUttA3Uw9/yFQWWXMr+fO2fq/QXd10o4Z
	 FMpdS8oFNbORIMsQ9FRyuEHcTHYbMEaLtAusFeY8kSA0Rx7mXnovQNk+eX9+qwI2wpy2F
	 69pXtEBhVaatAQoozDkgdgeE3dccgMULohL/R7oQBBEKjX8g03zPNVec/34J63nq3ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pZhRn23r;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3535606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3535606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pZhRn23r
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso8168665e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970003; x=1798574803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XvAHlY95iNizqJBJXxVKodoR7i7YZqsDNkuAZDxqnM=;
        b=pZhRn23rrKCiJjY7oAU1fUlsTT+AdrelXVtQjntOcVCZbO0+LXnV+29cank2YaUubz
         RTC+Ele2CRoAe7rfKeJ4kUwosFV0LgTbGDCDg633CW1OxpLMUzfSmQutT2qGcEMcgA1f
         g4tnTUwut7jnt6/UT4NsI7ofqgD68q13pYqIkhbdTcUcluiDAcBfvEHCMh16eMdnuiyX
         x4hma7QVVHR0ooLAo4L7w4xX3CK52XUy/9eg5GEvlF4nuC3igkA6dusPDOmf9kl3D0KU
         mjMl4BDHp+ncq2HqURk53aq3Zv7gKjXm+nUud7bqsGwuaNCaBL0fn6THc+d9BjAvPMlg
         lryg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970003; x=1798574803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5XvAHlY95iNizqJBJXxVKodoR7i7YZqsDNkuAZDxqnM=;
        b=XqVP1DsFWa4wM+2TQgGHRsK1vyC0vgL2kgTZGE8jxVKbW07+oMWByvVv071sjVoHZL
         l4cJpjBbInKv3WOEDhtpxDmiCGH32ik3T1Zt8CzkiB+ccdJMpY1/pjZaylNAoTFWw5IB
         po7eosB5bgR45jm7Kp1p+yxRooO5hJJIsApsdjs83QlBq2dWQd0sLFyvYckjc34PFBDD
         3TCyNPuZ1rukQpLbNUjmJEIkQHQ+scMEC1dPncnEm8J08ArzWRpXeHa1hkrKgTmZESOq
         PQxVAsVQSZfq/gRnyWP7aEV3BsKo1wjm199EWSD7mGSNb6N4Veep/GrShIi8ukrajUjE
         Q92A==
X-Forwarded-Encrypted: i=1; AL+hErExTVqkRK0unl4tHB3hfkP/+5hG4wzTn2kFuGgri100r2xDrDacmtBVjxmXHjZI8gfJvcZ0l29M1f+17rA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8kf+TeeEYKeZ816edAYVKf4ESrQcfhkSg0ziqXUVBp6M1ZxzP
	zwK/wVxXmjILpzwOMouAVxJVCQsq1aQViFrgj4hftt+B6LYnNm6xvrN1DPiV9clcwixAMUvCsFo
	hLFFG
X-Gm-Gg: AZFdTZdRGhoT6P3V3Rykr+eKqJ2k6TDYVdxpwUeNYQdrFN2zyAlS0jM/UmKvbrMVYdr
	z5Trj3lLQ2V3xKKdXivcvbrGKrqzNd+ydYW/PAmyDHiZldK1o9eVFTigd/73uhMre3YbvQFawZu
	vaW7xTu0AWUnprPDNoLlBqgUVwvu1lodo2RjVncxUvPXD4ilR/hnPHwWDnAzQgbvp73n2vdLy8d
	N6K6i8Nns/IE7mTCVWA8rLUgrsX0Ur8RPA2mYbCQKh7iGg8iHk0he4Trq9UeExnwRrv/LBjmgrF
	6/u14RxnW1WkyfewA9r9ZxrDpRMB9x+2JbuUnZ71eMHpa3ynnO7WHDIotwFCclB7UiFDuaXq2wT
	TOtVD2LnCQMiJfisN25EFIDBCTY2wZvHEcwclZJmW07Kh5ujEB2ItKQMEyBXPzLUxWarUwhxarR
	9YbcAY9mKqw8gKHfH9kv6s0Qz68mzv/DeTmTuOUUpplnXpaISzusKo5hdJyw4SIbkW+31rfg0Lf
	OrjL4CeKXIZes6u8GAzug1Mr2vcbp9kvCDOeEmymAInrASxIDceJBK6T9oVzpJlbvO6EurFcQ/T
	hdTqPkDudAwO2i4A7Zgn4BFrx6rRIiZzuBvwEiXdQZsIhrWy1CLwiQBZXLF5ROFTNFAfFKcm
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdcf8cb7demr63174495e9.13.1797970003088;
        Tue, 22 Dec 2026 12:06:43 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:42 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:49 +0100
Subject: [PATCH 5/8] drm/meson: keep the CRTC and planes alive until DRM
 device release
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
Message-Id: <20261222-meson-flip-fixes-v1-5-888a015f0f3c@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=9215;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=9sBUBTPCfgRrpyYnLguEaj+qJLCJRK+OH2B3x+IK1Q8=;
 b=CqRqu8+7+I+eINhBMOe6sLZUtE/SRfJXSazm3KCMuVIIprkbH/CVQkBg2/uGp/Lj8Cj86VGOr
 IxmHcizPmVMB0dwHeWGQqJlavIvIpq9FVtCmZaRVwiTgsQjQ5w1f7xm
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

An open DRM file can keep the DRM device alive after unbind. By the
time drm_mode_config_cleanup() runs, devres may already have freed
the CRTC and planes.

Allocate the CRTC with drmm_kzalloc() before drmm_mode_config_init()
so it outlives mode config cleanup. If CRC setup fails, the CRTC is
already on the list. The managed CRTC helper only registers its
cleanup action after CRC setup succeeds.

Use drmm_universal_plane_alloc() for OSD and VD1. The modifier
callback runs before the allocator returns, so use the plane type and
DRM device there.

Fixes: bd9ff7b521a6 ("drm/meson: Drop explicit drm_mode_config_cleanup call")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c    | 21 +++++++++-----
 drivers/gpu/drm/meson/meson_crtc.h    |  1 +
 drivers/gpu/drm/meson/meson_drv.c     |  5 ++++
 drivers/gpu/drm/meson/meson_overlay.c | 20 ++++++--------
 drivers/gpu/drm/meson/meson_plane.c   | 52 ++++++++++++++---------------------
 5 files changed, 49 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index b13067fce43a..6cd0b9eed6c8 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -16,6 +16,7 @@
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_device.h>
+#include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_vblank.h>
@@ -828,18 +829,26 @@ void meson_crtc_irq(struct meson_drm *priv)
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
-int meson_crtc_create(struct meson_drm *priv)
+int meson_crtc_alloc(struct meson_drm *priv)
 {
 	struct meson_crtc *meson_crtc;
-	struct drm_crtc *crtc;
-	int ret;
 
-	meson_crtc = devm_kzalloc_obj(priv->drm->dev, *meson_crtc);
+	meson_crtc = drmm_kzalloc(priv->drm, sizeof(*meson_crtc), GFP_KERNEL);
 	if (!meson_crtc)
 		return -ENOMEM;
 
 	meson_crtc->priv = priv;
-	crtc = &meson_crtc->base;
+	priv->crtc = &meson_crtc->base;
+
+	return 0;
+}
+
+int meson_crtc_create(struct meson_drm *priv)
+{
+	struct drm_crtc *crtc = priv->crtc;
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	int ret;
+
 	ret = drm_crtc_init_with_planes(priv->drm, crtc,
 					priv->primary_plane, NULL,
 					&meson_crtc_funcs, "meson_crtc");
@@ -869,7 +878,5 @@ int meson_crtc_create(struct meson_drm *priv)
 		drm_crtc_helper_add(crtc, &meson_crtc_helper_funcs);
 	}
 
-	priv->crtc = crtc;
-
 	return 0;
 }
diff --git a/drivers/gpu/drm/meson/meson_crtc.h b/drivers/gpu/drm/meson/meson_crtc.h
index 8e3998cabf14..4ae35690d446 100644
--- a/drivers/gpu/drm/meson/meson_crtc.h
+++ b/drivers/gpu/drm/meson/meson_crtc.h
@@ -13,6 +13,7 @@
 
 #include "meson_drv.h"
 
+int meson_crtc_alloc(struct meson_drm *priv);
 int meson_crtc_create(struct meson_drm *priv);
 
 void meson_crtc_irq(struct meson_drm *priv);
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index bbff709b1644..910dc3b5be46 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -384,6 +384,11 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	if (ret)
 		goto free_canvas_vd1_2;
 
+	/* Keep CRTC storage valid through drm_mode_config_cleanup(). */
+	ret = meson_crtc_alloc(priv);
+	if (ret)
+		goto free_canvas_vd1_2;
+
 	ret = drmm_mode_config_init(drm);
 	if (ret)
 		goto free_canvas_vd1_2;
diff --git a/drivers/gpu/drm/meson/meson_overlay.c b/drivers/gpu/drm/meson/meson_overlay.c
index 8a13b4ee3332..9c8f53f76320 100644
--- a/drivers/gpu/drm/meson/meson_overlay.c
+++ b/drivers/gpu/drm/meson/meson_overlay.c
@@ -804,7 +804,6 @@ static bool meson_overlay_format_mod_supported(struct drm_plane *plane,
 static const struct drm_plane_funcs meson_overlay_funcs = {
 	.update_plane		= drm_atomic_helper_update_plane,
 	.disable_plane		= drm_atomic_helper_disable_plane,
-	.destroy		= drm_plane_cleanup,
 	.atomic_create_state = drm_atomic_helper_plane_create_state,
 	.atomic_duplicate_state = drm_atomic_helper_plane_duplicate_state,
 	.atomic_destroy_state	= drm_atomic_helper_plane_destroy_state,
@@ -842,20 +841,17 @@ int meson_overlay_create(struct meson_drm *priv)
 
 	DRM_DEBUG_DRIVER("\n");
 
-	meson_overlay = devm_kzalloc_obj(priv->drm->dev, *meson_overlay);
-	if (!meson_overlay)
-		return -ENOMEM;
+	meson_overlay = drmm_universal_plane_alloc(priv->drm, struct meson_overlay, base,
+						   0xFF, &meson_overlay_funcs,
+						   supported_drm_formats,
+						   ARRAY_SIZE(supported_drm_formats),
+						   format_modifiers, DRM_PLANE_TYPE_OVERLAY,
+						   "meson_overlay_plane");
+	if (IS_ERR(meson_overlay))
+		return PTR_ERR(meson_overlay);
 
 	meson_overlay->priv = priv;
 	plane = &meson_overlay->base;
-
-	drm_universal_plane_init(priv->drm, plane, 0xFF,
-				 &meson_overlay_funcs,
-				 supported_drm_formats,
-				 ARRAY_SIZE(supported_drm_formats),
-				 format_modifiers,
-				 DRM_PLANE_TYPE_OVERLAY, "meson_overlay_plane");
-
 	drm_plane_helper_add(plane, &meson_overlay_helper_funcs);
 
 	/* For now, VD Overlay plane is always on the back */
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index a99aca2fff2a..4fed797916ae 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -486,8 +486,7 @@ static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
 static bool meson_plane_format_mod_supported(struct drm_plane *plane,
 					     u32 format, u64 modifier)
 {
-	struct meson_plane *meson_plane = to_meson_plane(plane);
-	struct meson_drm *priv = meson_plane->priv;
+	struct meson_drm *priv = plane->dev->dev_private;
 	int i;
 
 	if (modifier == DRM_FORMAT_MOD_INVALID)
@@ -496,7 +495,7 @@ static bool meson_plane_format_mod_supported(struct drm_plane *plane,
 	if (modifier == DRM_FORMAT_MOD_LINEAR)
 		return true;
 
-	if (meson_plane->index)
+	if (plane->type != DRM_PLANE_TYPE_PRIMARY)
 		return false;
 
 	if (!meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) &&
@@ -525,7 +524,6 @@ static bool meson_plane_format_mod_supported(struct drm_plane *plane,
 static const struct drm_plane_funcs meson_plane_funcs = {
 	.update_plane		= drm_atomic_helper_update_plane,
 	.disable_plane		= drm_atomic_helper_disable_plane,
-	.destroy		= drm_plane_cleanup,
 	.atomic_create_state = drm_atomic_helper_plane_create_state,
 	.atomic_duplicate_state = drm_atomic_helper_plane_duplicate_state,
 	.atomic_destroy_state	= drm_atomic_helper_plane_destroy_state,
@@ -613,14 +611,6 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 				   BIT(DRM_MODE_BLEND_COVERAGE);
 	int ret;
 
-	meson_plane = devm_kzalloc_obj(priv->drm->dev, *meson_plane);
-	if (!meson_plane)
-		return -ENOMEM;
-
-	meson_plane->priv = priv;
-	meson_plane->index = index;
-	plane = &meson_plane->base;
-
 	if (!index) {
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
 			format_modifiers = format_modifiers_afbc_gxm;
@@ -628,36 +618,40 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 			format_modifiers = format_modifiers_afbc_g12a;
 	}
 
-	ret = drm_universal_plane_init(priv->drm, plane, BIT(0),
-				       &meson_plane_funcs,
-				       index ? supported_drm_formats_osd2 : supported_drm_formats,
-				       index ? ARRAY_SIZE(supported_drm_formats_osd2) :
-					       ARRAY_SIZE(supported_drm_formats),
-				       format_modifiers,
-				       index ? DRM_PLANE_TYPE_OVERLAY : DRM_PLANE_TYPE_PRIMARY,
-				       index ? "meson_osd2_plane" : "meson_primary_plane");
-	if (ret) {
-		devm_kfree(priv->drm->dev, meson_plane);
-		return ret;
-	}
+	meson_plane = drmm_universal_plane_alloc(priv->drm, struct meson_plane, base,
+						 BIT(0), &meson_plane_funcs,
+						 index ? supported_drm_formats_osd2 :
+							 supported_drm_formats,
+						 index ? ARRAY_SIZE(supported_drm_formats_osd2) :
+							 ARRAY_SIZE(supported_drm_formats),
+						 format_modifiers,
+						 index ? DRM_PLANE_TYPE_OVERLAY :
+							 DRM_PLANE_TYPE_PRIMARY,
+						 index ? "meson_osd2_plane" :
+							 "meson_primary_plane");
+	if (IS_ERR(meson_plane))
+		return PTR_ERR(meson_plane);
 
+	meson_plane->priv = priv;
+	meson_plane->index = index;
+	plane = &meson_plane->base;
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
 	if (ret)
-		goto cleanup;
+		return ret;
 
 	if (index) {
 		ret = drm_plane_create_alpha_property(plane);
 		if (ret)
-			goto cleanup;
+			return ret;
 
 		blend_modes |= BIT(DRM_MODE_BLEND_PREMULTI);
 	}
 
 	ret = drm_plane_create_blend_mode_property(plane, blend_modes);
 	if (ret)
-		goto cleanup;
+		return ret;
 
 	if (index)
 		priv->osd2_plane = plane;
@@ -665,8 +659,4 @@ int meson_plane_create(struct meson_drm *priv, unsigned int index)
 		priv->primary_plane = plane;
 
 	return 0;
-
-cleanup:
-	drm_plane_cleanup(plane);
-	return ret;
 }

-- 
2.34.1

