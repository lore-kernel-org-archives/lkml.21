Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562084;
	b=lY4/KpuYL9lq/pUm29j1jWeClvoOk7iLU3GRiqRXhnC1/Ny7x+WoY6xFA6S6wp8X+dqz
	 FrajowHgKd77zC+e8qbJOsppp/EniZYQVgdsEkLsw26J23ngSQJCtu05BKxruKAun4W4E
	 109a/z4JvJV5E7+sm17iOEBrDHGBbmeki295F4osh0JIkQrOqH+7sZITEinhPEB2FrUjZ
	 0mr1R4stCNvjwp3mB9B2DMZ28JHpfRM55fMm3h1LtQnbLalDHVIV+aO8isKjedH4C423v
	 VKu69pmRV2GdEVdqeUl3Iy1uiUsKMfz73LPnUFBvxiBTCy91/qz1IrccD7xoHMs1OMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NOlKTPvMDP7MLVpjrJdWs4KwCzBdAmsIxBSW96WsoDw=;
	b=cV7AKRykOLoG9teczgIiLpmFppFWucTIMSuWMpUvZ73n5C/R2AU66/MTfaJqmhSN8LSZ
	 He4Ktz/nWt/Urqw3uTWtB5LVyJReIJ8Lsj5/7oWsIQCnB5iBdxhn3hD1Y2hzAvSGSE+Vk
	 +lB7Ohvvqh9FSzObVVidxvYNMGFi24aYCeYq1G2Cqf2Met0KsXFKF5TZnrR/1TczIvtqn
	 h5CSO3iwTxRPkVpiPZkw5w95i/oaGC8uxDgXRhDASM3+48US4+TWWPLl/XGHJWOLfisBe
	 KhAshpPG7nNowe4HQcWCca4zG297Os3Eryfq/lSGGcfjYQeWCODuTcs4wMHhe6nefaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=SJzsix5e;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5879D606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5879D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=SJzsix5e
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so45282495e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562082; x=1799166882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NOlKTPvMDP7MLVpjrJdWs4KwCzBdAmsIxBSW96WsoDw=;
        b=SJzsix5eLGsZPY0vJkaNjsqMWStiToKuaJRlNX6wVJ3xjDKuPln9RX2MPZV/PIKwNP
         JwjYxgwpr4VuynR/1Bz23kw53+Z8ntLfiHJdCMMXUi2ahbG7HdXrqgC47/DCzHR0F6NR
         oamS5Ei5c6nZlKrhIyroQkD3pDecxJ9/Xg5j4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562082; x=1799166882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NOlKTPvMDP7MLVpjrJdWs4KwCzBdAmsIxBSW96WsoDw=;
        b=jbzSZqY15uRKqIJs/ws3SvqVssacYfrL4GR7p8Rg8gLIEVApMsQD84chTmyqDwv2LR
         6MFdR+CIHjZJqAkA88EFvRHeodvMQupjSBIkN8go8OfshSh6QiK74szSYMDO13Br1Ro/
         PHNxs2xFXcyWA/GUcCrJN7kToTfGoCFgbS9yaTpDov2FlqsGH/mq/2It+6J6VxPi9Xqx
         gxOtgyY9fZSZooYH8xz0eD/TC8Qu/ZXFhrV1sOOvnCrZ/d7Rwe0gjBdXmj8jW+PyXhPM
         VSGTHXfYH0W1O4FMCA04NdptCEe2RY2sRSNJcUSHI8/KQi4EzW5uRtGET7CY+rMZBSvg
         bJVA==
X-Forwarded-Encrypted: i=1; AL+hErGZwZ7SucUmHHPlPbwpMXYqeSfk8iEt7beZd7h9Y/9WtRknNZF1FxBv67q9A6Ir5R97isO/rTOq4s/h9FU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLQxaLQnBwUOBebmYLqbctTOcYPk8O/cc73S9b4JdIyLsCHb4h
	gvfWWWN1fSdN+IVrinRIW70FzbMxl57K5ht6d6KUgX7j0sPonNt6ievIn3rZ6R2H+cQ=
X-Gm-Gg: AZFdTZcCOB0yS5FctTvr2KJ3j/jnJeG1jYT/0YwD+6Fx4NpULGP2fyq4p0Wl/T7GUna
	eltqJmsmFZL78fjSWnDjLMYfvldT5i2G7ytdQarHcNq/Bppknh6UQk+5yAUyQZMvAzY7fkhfzet
	zQb2H/AzhwBgz0J3b49QR0mGryS5RxMCAHugv98Nb56kl3gWeOzLu3h5FNX7MTlvwAUCBrrsVn3
	uUEESHAU1LNnfZ9SYl5XFcXXtsI73UiRvUH2koAKFocx47pXq6FJrjNx5H2C4MKELPia/T+qzun
	dLQw6ygxwhUb13obOpCC+vC89JsehfRbF8kjsHGi9R7I8TSEAcEd2OAW/BAZ8Nr2f9yJdWO4GcB
	Eb4a8CZjWdCm8/ecSIriojr/uGo4u+wggirXP9tek2uGrmexHMg9e879ypys1yUj+wXY9CEI1Ao
	0CWzM+/IOgxfn2blnz428rnmsmouyTlVroAoTK1G8qzLT+qDUyotXTEUrnXZe/2euNEaDKsGEvJ
	xCDAYM71KoU3vSnEuMt48MEdxj1f/ga45gLQlC1B/gXv81fNwSCrAIBETGNXRb9omcqeBdZ47ep
	m/mAcoto5+qO4+Yo9MnypygwWTKBI3Tfg8EzZnN0yEfzWJBfA1AsKE4+e3Qpc9Qo0adsShOMRUy
	VtvLO5A3Ti05ybFnvqjsOKwz2dViCx0JjfngTgtceNsC9ZTxlgW0cWgelPLb4foqVyu2h50fMCl
	B8VBICbnQHwUGSqUI3INnhis0iZ5WuaKEqJt9xsoJ2pYLO
X-Received: by 2002:a05:600c:8b6c:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bdcf8e8545mr367016485e9.34.1798562081707;
        Tue, 29 Dec 2026 08:34:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:41 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Vasut <marex@denx.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/6] drm/lcdif: Implement hw state readout
Date: Tue, 29 Dec 2026 17:34:10 +0100
Message-ID: <20261229163429.400131-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Read out the state of the CRTC and of the primary plane from the
hardware, so that the first modeset can be skipped when the bootloader
has already set up the display.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/mxsfb/lcdif_drv.c |  19 +-
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 293 ++++++++++++++++++++++++++++++
 2 files changed, 311 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 4849326eea61..3b3276b01364 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -17,6 +17,7 @@
 
 #include <drm/clients/drm_client_setup.h>
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_state_readout_helper.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_drv.h>
@@ -40,10 +41,25 @@ static const struct drm_mode_config_funcs lcdif_mode_config_funcs = {
 	.atomic_check		= drm_atomic_helper_check,
 	.atomic_commit		= drm_atomic_helper_commit,
 	.hw_reset		= drm_mode_config_helper_hw_reset,
+	.atomic_sro_readout_state = drm_atomic_helper_sro_readout_state,
 };
 
 static const struct drm_mode_config_helper_funcs lcdif_mode_config_helpers = {
 	.atomic_commit_tail = drm_atomic_helper_commit_tail_rpm,
+	.atomic_sro_build_state = drm_atomic_helper_sro_build_state,
+	.atomic_sro_install_state = drm_atomic_helper_sro_install_state,
+};
+
+static struct drm_crtc *
+lcdif_encoder_get_current_crtc(struct drm_encoder *encoder)
+{
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(encoder->dev);
+
+	return &lcdif->crtc;
+}
+
+static const struct drm_encoder_funcs lcdif_encoder_funcs = {
+	.atomic_sro_get_current_crtc = lcdif_encoder_get_current_crtc,
 };
 
 static int lcdif_attach_bridge(struct lcdif_drm_private *lcdif)
@@ -73,7 +89,8 @@ static int lcdif_attach_bridge(struct lcdif_drm_private *lcdif)
 					     "Failed to get bridge for endpoint%u\n",
 					     of_ep.id);
 
-		encoder = drmm_plain_encoder_alloc(lcdif->drm, NULL,
+		encoder = drmm_plain_encoder_alloc(lcdif->drm,
+						   &lcdif_encoder_funcs,
 						   DRM_MODE_ENCODER_NONE, NULL);
 		if (IS_ERR(encoder))
 			return dev_err_probe(dev, PTR_ERR(encoder),
diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index f9f72b9cbd8a..d784486848da 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -11,10 +11,14 @@
 #include <linux/iopoll.h>
 #include <linux/media-bus-format.h>
 #include <linux/pm_runtime.h>
+#include <linux/slab.h>
 #include <linux/spinlock.h>
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_state_readout.h>
+#include <drm/drm_atomic_state_readout_helper.h>
+#include <drm/drm_atomic_uapi.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_color_mgmt.h>
 #include <drm/drm_connector.h>
@@ -25,6 +29,7 @@
 #include <drm/drm_framebuffer.h>
 #include <drm/drm_gem_atomic_helper.h>
 #include <drm/drm_gem_dma_helper.h>
+#include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_plane.h>
 #include <drm/drm_print.h>
 #include <drm/drm_vblank.h>
@@ -44,6 +49,14 @@ to_lcdif_crtc_state(struct drm_crtc_state *s)
 	return container_of(s, struct lcdif_crtc_state, base);
 }
 
+/* The bus flags that can be read out from the hardware */
+#define LCDIF_BUS_FLAGS_MASK	(DRM_BUS_FLAG_DE_LOW | \
+				 DRM_BUS_FLAG_PIXDATA_DRIVE_NEGEDGE)
+
+static const struct drm_framebuffer_funcs lcdif_readout_fb_funcs = {
+	.destroy = drm_gem_fb_destroy,
+};
+
 /* -----------------------------------------------------------------------------
  * CRTC
  */
@@ -603,6 +616,173 @@ static void lcdif_crtc_hw_reset(struct drm_crtc *crtc)
 	pm_runtime_put_sync(drm->dev);
 }
 
+static bool lcdif_is_running(struct lcdif_drm_private *lcdif)
+{
+	return (readl(lcdif->base + LCDC_V8_DISP_PARA) & DISP_PARA_DISP_ON) &&
+	       (readl(lcdif->base + LCDC_V8_CTRLDESCL0_5) & CTRLDESCL0_5_EN);
+}
+
+static int lcdif_readout_mode(struct lcdif_drm_private *lcdif,
+			      struct drm_display_mode *mode)
+{
+	u16 hfront_porch, hback_porch, vfront_porch, vback_porch;
+	u16 hsync_len, vsync_len;
+	unsigned long pixel_clock;
+	u32 ctrl, reg;
+
+	reg = readl(lcdif->base + LCDC_V8_DISP_SIZE);
+	mode->hdisplay = FIELD_GET(DISP_SIZE_DELTA_X_MASK, reg);
+	mode->vdisplay = FIELD_GET(DISP_SIZE_DELTA_Y_MASK, reg);
+
+	reg = readl(lcdif->base + LCDC_V8_HSYN_PARA);
+	hfront_porch = FIELD_GET(HSYN_PARA_FP_H_MASK, reg);
+	hback_porch = FIELD_GET(HSYN_PARA_BP_H_MASK, reg);
+
+	reg = readl(lcdif->base + LCDC_V8_VSYN_PARA);
+	vfront_porch = FIELD_GET(VSYN_PARA_FP_V_MASK, reg);
+	vback_porch = FIELD_GET(VSYN_PARA_BP_V_MASK, reg);
+
+	reg = readl(lcdif->base + LCDC_V8_VSYN_HSYN_WIDTH);
+	hsync_len = FIELD_GET(VSYN_HSYN_WIDTH_PW_H_MASK, reg);
+	vsync_len = FIELD_GET(VSYN_HSYN_WIDTH_PW_V_MASK, reg);
+
+	if (!mode->hdisplay || !mode->vdisplay || !hsync_len || !vsync_len)
+		return -EINVAL;
+
+	mode->hsync_start = mode->hdisplay + hfront_porch;
+	mode->hsync_end = mode->hsync_start + hsync_len;
+	mode->htotal = mode->hsync_end + hback_porch;
+	mode->vsync_start = mode->vdisplay + vfront_porch;
+	mode->vsync_end = mode->vsync_start + vsync_len;
+	mode->vtotal = mode->vsync_end + vback_porch;
+
+	/* The clock rate is rounded and may not match the one of the mode */
+	if (!drm_atomic_helper_sro_find_refresh_rate(lcdif->drm, lcdif->clk,
+						     mode->htotal, mode->vtotal,
+						     &pixel_clock))
+		return -EINVAL;
+
+	mode->clock = pixel_clock / 1000;
+
+	/* An active high sync signal can't be told from an unspecified one */
+	ctrl = readl(lcdif->base + LCDC_V8_CTRL);
+	if (ctrl & CTRL_INV_HS)
+		mode->flags |= DRM_MODE_FLAG_NHSYNC;
+	if (ctrl & CTRL_INV_VS)
+		mode->flags |= DRM_MODE_FLAG_NVSYNC;
+
+	mode->type |= DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(mode);
+	drm_mode_set_crtcinfo(mode, 0);
+
+	return 0;
+}
+
+static int lcdif_readout_bus(struct lcdif_drm_private *lcdif,
+			     struct lcdif_crtc_state *lcdif_crtc_state)
+{
+	u32 ctrl = readl(lcdif->base + LCDC_V8_CTRL);
+	u32 para = readl(lcdif->base + LCDC_V8_DISP_PARA);
+
+	switch (para & DISP_PARA_LINE_PATTERN_MASK) {
+	case DISP_PARA_LINE_PATTERN_RGB565:
+		lcdif_crtc_state->bus_format = MEDIA_BUS_FMT_RGB565_1X16;
+		break;
+	case DISP_PARA_LINE_PATTERN_RGB888:
+		lcdif_crtc_state->bus_format = MEDIA_BUS_FMT_RGB888_1X24;
+		break;
+	case DISP_PARA_LINE_PATTERN_UYVY_H:
+		lcdif_crtc_state->bus_format = MEDIA_BUS_FMT_UYVY8_1X16;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (ctrl & CTRL_INV_DE)
+		lcdif_crtc_state->bus_flags |= DRM_BUS_FLAG_DE_LOW;
+	if (ctrl & CTRL_INV_PXCK)
+		lcdif_crtc_state->bus_flags |= DRM_BUS_FLAG_PIXDATA_DRIVE_NEGEDGE;
+
+	return 0;
+}
+
+static int lcdif_crtc_readout_state(struct drm_crtc *crtc,
+				    struct drm_atomic_sro_state *state,
+				    struct drm_crtc_state *crtc_state)
+{
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
+	struct drm_device *drm = lcdif->drm;
+	struct drm_display_mode mode = {};
+	int ret = 0;
+
+	pm_runtime_get_sync(drm->dev);
+
+	if (!lcdif_is_running(lcdif))
+		goto out;
+
+	ret = lcdif_readout_mode(lcdif, &mode);
+	if (ret)
+		goto out;
+
+	ret = lcdif_readout_bus(lcdif, to_lcdif_crtc_state(crtc_state));
+	if (ret)
+		goto out;
+
+	ret = drm_atomic_set_mode_for_crtc(crtc_state, &mode);
+	if (ret)
+		goto out;
+
+	drm_mode_copy(&crtc_state->adjusted_mode, &mode);
+	crtc_state->active = true;
+
+out:
+	pm_runtime_put_sync(drm->dev);
+	return ret;
+}
+
+static void lcdif_crtc_install_state(struct drm_crtc *crtc,
+				     struct drm_crtc_state *crtc_state)
+{
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
+
+	if (!crtc_state->active)
+		return;
+
+	/* Take the reference lcdif_crtc_atomic_enable() would have taken */
+	pm_runtime_get_sync(lcdif->drm->dev);
+
+	drm_crtc_vblank_on(crtc);
+}
+
+static bool lcdif_crtc_compare_state(struct drm_crtc *crtc,
+				     struct drm_printer *p,
+				     struct drm_crtc_state *expected,
+				     struct drm_crtc_state *actual)
+{
+	struct lcdif_crtc_state *l_expected = to_lcdif_crtc_state(expected);
+	struct lcdif_crtc_state *l_actual = to_lcdif_crtc_state(actual);
+	bool ret = drm_atomic_helper_crtc_compare_state(crtc, p, expected,
+							actual);
+	u32 bus_flags = l_expected->bus_flags & LCDIF_BUS_FLAGS_MASK;
+
+	/* The bus configuration of a disabled CRTC is not read out */
+	if (!expected->active && !actual->active)
+		return ret;
+
+	STATE_CHECK_U32_X(ret, p, crtc->name, l_expected, l_actual, bus_format);
+
+	if (bus_flags != l_actual->bus_flags) {
+		drm_atomic_helper_print_state_mismatch(p, crtc->name,
+						       "bus_flags",
+						       "expected %08x, got %08x",
+						       bus_flags,
+						       l_actual->bus_flags);
+		ret = false;
+	}
+
+	return ret;
+}
+
 static void lcdif_crtc_atomic_destroy_state(struct drm_crtc *crtc,
 					    struct drm_crtc_state *state)
 {
@@ -681,6 +861,9 @@ static const struct drm_crtc_funcs lcdif_crtc_funcs = {
 	.atomic_destroy_state = lcdif_crtc_atomic_destroy_state,
 	.enable_vblank = lcdif_crtc_enable_vblank,
 	.disable_vblank = lcdif_crtc_disable_vblank,
+	.atomic_sro_readout_state = lcdif_crtc_readout_state,
+	.atomic_sro_install_state = lcdif_crtc_install_state,
+	.atomic_sro_compare_state = lcdif_crtc_compare_state,
 };
 
 /* -----------------------------------------------------------------------------
@@ -721,6 +904,114 @@ static void lcdif_plane_primary_atomic_update(struct drm_plane *plane,
 	}
 }
 
+static int lcdif_plane_primary_readout_state(struct drm_plane *plane,
+					     struct drm_atomic_sro_state *state,
+					     struct drm_plane_state *plane_state)
+{
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(plane->dev);
+	struct drm_device *drm = lcdif->drm;
+	struct drm_crtc *crtc = &lcdif->crtc;
+	struct drm_crtc_state *crtc_state;
+	struct drm_gem_dma_object *dma_obj;
+	struct drm_framebuffer *fb;
+	dma_addr_t dma_addr;
+	u32 reg, format;
+	size_t size;
+	int ret = 0;
+
+	crtc_state = drm_atomic_sro_get_crtc_state(state, crtc);
+	if (!crtc_state)
+		return -ENODEV;
+
+	pm_runtime_get_sync(drm->dev);
+
+	if (!lcdif_is_running(lcdif))
+		goto out;
+
+	reg = readl(lcdif->base + LCDC_V8_CTRLDESCL0_5);
+	switch (reg & CTRLDESCL0_5_BPP_MASK) {
+	case CTRLDESCL0_5_BPP_16_RGB565:
+		format = DRM_FORMAT_RGB565;
+		break;
+	case CTRLDESCL0_5_BPP_16_ARGB1555:
+		format = DRM_FORMAT_XRGB1555;
+		break;
+	case CTRLDESCL0_5_BPP_16_ARGB4444:
+		format = DRM_FORMAT_XRGB4444;
+		break;
+	case CTRLDESCL0_5_BPP_24_RGB888:
+		format = DRM_FORMAT_RGB888;
+		break;
+	case CTRLDESCL0_5_BPP_32_ARGB8888:
+		format = DRM_FORMAT_XRGB8888;
+		break;
+	case CTRLDESCL0_5_BPP_32_ABGR8888:
+		format = DRM_FORMAT_XBGR8888;
+		break;
+	default:
+		/* The YCbCr formats are not supported */
+		ret = -EINVAL;
+		goto out;
+	}
+
+	fb = kzalloc_obj(*fb);
+	if (!fb) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	/* The plane can be neither scaled nor positioned */
+	reg = readl(lcdif->base + LCDC_V8_CTRLDESCL0_1);
+
+	fb->dev = plane->dev;
+	fb->format = drm_format_info(format);
+	fb->width = FIELD_GET(CTRLDESCL0_1_WIDTH_MASK, reg);
+	fb->height = FIELD_GET(CTRLDESCL0_1_HEIGHT_MASK, reg);
+
+	reg = readl(lcdif->base + LCDC_V8_CTRLDESCL0_3);
+	fb->pitches[0] = FIELD_GET(CTRLDESCL0_3_PITCH_MASK, reg);
+
+	reg = readl(lcdif->base + LCDC_V8_CTRLDESCL_HIGH0_4);
+	dma_addr = (u64)FIELD_GET(CTRLDESCL_HIGH0_4_ADDR_HIGH_MASK, reg) << 32 |
+		   readl(lcdif->base + LCDC_V8_CTRLDESCL_LOW0_4);
+
+	size = (size_t)fb->pitches[0] * fb->height;
+	dma_obj = drm_atomic_helper_sro_create_gem_dma_object(plane->dev,
+							      dma_addr, size);
+	if (IS_ERR(dma_obj)) {
+		kfree(fb);
+		ret = PTR_ERR(dma_obj);
+		goto out;
+	}
+
+	fb->obj[0] = &dma_obj->base;
+
+	ret = drm_framebuffer_init(plane->dev, fb, &lcdif_readout_fb_funcs);
+	if (ret) {
+		drm_gem_object_put(fb->obj[0]);
+		kfree(fb);
+		goto out;
+	}
+
+	plane_state->fb = fb;
+	plane_state->crtc = crtc;
+	plane_state->visible = true;
+	plane_state->crtc_w = fb->width;
+	plane_state->crtc_h = fb->height;
+	plane_state->src_w = fb->width << 16;
+	plane_state->src_h = fb->height << 16;
+	plane_state->src.x2 = plane_state->src_w;
+	plane_state->src.y2 = plane_state->src_h;
+	plane_state->dst.x2 = plane_state->crtc_w;
+	plane_state->dst.y2 = plane_state->crtc_h;
+
+	crtc_state->plane_mask |= drm_plane_mask(plane);
+
+out:
+	pm_runtime_put_sync(drm->dev);
+	return ret;
+}
+
 static bool lcdif_format_mod_supported(struct drm_plane *plane,
 				       uint32_t format,
 				       uint64_t modifier)
@@ -741,6 +1032,8 @@ static const struct drm_plane_funcs lcdif_plane_funcs = {
 	.atomic_create_state = drm_atomic_helper_plane_create_state,
 	.atomic_duplicate_state	= drm_atomic_helper_plane_duplicate_state,
 	.atomic_destroy_state	= drm_atomic_helper_plane_destroy_state,
+	.atomic_sro_readout_state = lcdif_plane_primary_readout_state,
+	.atomic_sro_compare_state = drm_atomic_helper_plane_compare_state,
 };
 
 static const u32 lcdif_primary_plane_formats[] = {
-- 
2.43.0

