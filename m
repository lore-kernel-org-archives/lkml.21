Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561100;
	b=DDOjlIxTmXvTsyZ9c2978OuQ+2IASBoxQdoy39WHoWBd8U0WhBzb2/34fMiMbLwJpvdK
	 6hjTBhf0q1s08TeiThygHjakv1uWlxX1JuQAJYl/y2J9CY+/LQxPVtwFhJ6lRQB7m8UcC
	 z9z59Af70rjcHMmIfGSN9COvVj4W0QwnwnqdapFG7zUY+gyXYdK9sVYMxfMGcziTCgG3q
	 Wxpn10tnw15RrAQV3acYk5DIrYP1q6HtIt2gltJrxyNU81P7+0UpvB+8vCrDJ9/R6OGd9
	 Bl3pjbT0kn5SAO2cWUtbI8of+WANmr8C18Sn7KIDgjpZ2QYkfcUl27fbVzA6dsutfQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
	b=hKnOJ0yv39gjBQV4en+Ye3esO26FezQxBnFQUMx16dGBhWE2UQP3x6bDYuN3AZI08baX
	 itgnGesXHgD+Sik7ae18GjMgQiWhXGkYXsMW1DAZXmITizfi3raDafwLtPdw23KbFknvk
	 40DOsWcdeMb5WiOyjIaoTgMbBbFFVQPLUGaFB0r4emOAdGLsMINtaueBRWOekQuqz3Yff
	 BDGaFnZVCI0YuwE5OFjAeuSr9z4A9NmGv+9Rn71q2hYn4TdSB8Uj9ahCptl/3FHryp6P0
	 8n67Q21cAKl5CyZDvtxeVdjFKyeAzEDFFioAdQrKWWu0wJ2oPznNfIEvf56IrbbqSGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="g6/rMgAo";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD56B606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD56B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=g6/rMgAo
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso56221895e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561098; x=1799165898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=g6/rMgAoeE/hRBgDcbIqw2VNA5SjxgOpHatvZaEUgpDx0ppQq3axnIEtF0ALyVmH8Y
         8eJnfn3T+kQ4tRY8zpbSfl6pC1rQDvwq1LphA2VnbKPfHBTeBKV9I2RdIRpo5/iailG/
         S9DB2DN4GCtbdUFGgmVpMgfv7d1ZqQCtJCHFU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561098; x=1799165898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=YfE9gM9fNCa5dpUqRus2+/dDvDDh0vHTUMpPKKx1MXAWZq6cioTIprnsg2vJfsWC+J
         T9H+jmxi1iV0XcebzwndEuuntaO85VvpGUGPMJjw7fuAPoDyLQjpuErzcdUomCMrrTbM
         wZeMRCv3GJQgAFASFxXxVIVwu2EWbHwQbuOfRuF8IoWot0V/tjo95dRSxh+m3iLDiANq
         374dF0oko1PSfTiQaeWhuqgvxANczYLoL89FxeBvrxEm1mpUQ8SIdxCQIPadZFC87Xrc
         iK92MoOG46QUaZql8x+07UUWMvnPnVxEeaEmVQPwq90eKvPJQomDb/FViNn7gUrgEvVx
         dGGA==
X-Forwarded-Encrypted: i=1; AL+hErHntQIHH2LSBx4g7YfVEvdq5XwFz8j6R7BwdVPdCAJMaGHPKUp18GMjy1xHUHngBVMON13UXnE1yl3dXGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPYk0FP2iJkkoGrIliehDQrzH/2+e0JtdCAIx+Pw3TGoF0WX73
	MXIitAOEpmhGIACRL+wbz4zDEXDA7ueZgszH0V7WglFD7KLY70DbbeKuo7mgmlR+gIQ=
X-Gm-Gg: AZFdTZeP8ED0pmo9QEaqQbKZmKUnf7nobeP2aZRwjQukvYbtPacpvPCzFigDGULH4IK
	U2hWO3/56QsCEjs5cAJxhbENzeoI0ZK8cNeL3w3/UhHd+iSsxH8EiEsS8yxpNp1F/ICBgAAqFfU
	n181p9yNQEk7ja0pyxv9l+qTyvg7wrhjaT4Q0dguy7cjsv2VLsGwFdwEr8JT4Zgoj6yP/uEW82Q
	lcRt/OyVqj5Y+McwVOoFTFSZet5InNOSM8pLgNaExsLEbXtRElV1flvzO8MddkwA9GNg+KOjFoq
	I/6bGtGPUejK1VhXYcF8cMqfKet1WdOEE43vN3tDDdrvBRtq+BsyeaGOC+MvIBJw0aZYfmFCWBj
	I38w7rhR6pA9b4vXmoVUYrA7GXHeVazc5srcZzrSDyqDAAD9fXRqxmsROfCk18IWZSJH8RBwXA9
	GoCpv6aGAcU0gi5x+ej1ghTratr0cZlvP7VYndRE6cF2q+Rq3MdmC8D9K5p6mKJFxT4QoA34nvp
	d8+gEvRQV2twIwwqTEtDnRZIU8ABYODdRaYHzxLiYaQI9cMF8VuSgt3dNY+arVNHLiPuVupgdQ5
	wSooIsWfegVykIfWi/5sbmo2bsFOuCAARJc9mPzXj8bGm99bFp16X0yLatV0GojuQQCQGY5yfsc
	sAFitcR8FasjNy0Gj0+WceHjly8F1L5QGFhV0M0wYqNL31GwsVbTyhp5Xa/Xcn4rDh+6339SFfF
	ZO+gb23bUaeAJWRxeM8QmplAvRZrRNKHjOfi7UKy7rxStl
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr358812845e9.24.1798561098181;
        Tue, 29 Dec 2026 08:18:18 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:17 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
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
Subject: [RFC PATCH v4 3/6] drm/mxsfb: Stop the controller in hw_reset
Date: Tue, 29 Dec 2026 17:17:59 +0100
Message-ID: <20261229161806.384921-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
References: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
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

When the hardware state can't be read out, a controller left running
by the bootloader is reprogrammed while running on the first enable.
Stop it in the hw_reset hook.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/gpu/drm/mxsfb/mxsfb_drv.c |  2 ++
 drivers/gpu/drm/mxsfb/mxsfb_kms.c | 33 ++++++++++++++++++++++++++++++-
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index 43d5590b1829..f0d4739f860f 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -31,6 +31,7 @@
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_mode_config.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_of.h>
 #include <drm/drm_panel.h>
@@ -110,6 +111,7 @@ static const struct drm_mode_config_funcs mxsfb_mode_config_funcs = {
 	.fb_create		= mxsfb_fb_create,
 	.atomic_check		= drm_atomic_helper_check,
 	.atomic_commit		= drm_atomic_helper_commit,
+	.hw_reset		= drm_mode_config_helper_hw_reset,
 };
 
 static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_kms.c b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
index bbc2a2df9f16..96cd80c6e76c 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
@@ -35,6 +35,18 @@
 /* 1 second delay should be plenty of time for block reset */
 #define RESET_TIMEOUT		1000000
 
+static void mxsfb_hw_get(struct mxsfb_drm_private *mxsfb)
+{
+	pm_runtime_get_sync(mxsfb->drm->dev);
+	mxsfb_enable_axi_clk(mxsfb);
+}
+
+static void mxsfb_hw_put(struct mxsfb_drm_private *mxsfb)
+{
+	mxsfb_disable_axi_clk(mxsfb);
+	pm_runtime_put_sync(mxsfb->drm->dev);
+}
+
 /* -----------------------------------------------------------------------------
  * CRTC
  */
@@ -205,7 +217,7 @@ static void mxsfb_enable_controller(struct mxsfb_drm_private *mxsfb)
 	writel(CTRL_RUN, mxsfb->base + LCDC_CTRL + REG_SET);
 }
 
-static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
+static void mxsfb_stop_controller(struct mxsfb_drm_private *mxsfb)
 {
 	u32 reg;
 
@@ -221,6 +233,11 @@ static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
 	reg = readl(mxsfb->base + LCDC_VDCTRL4);
 	reg &= ~VDCTRL4_SYNC_SIGNALS_ON;
 	writel(reg, mxsfb->base + LCDC_VDCTRL4);
+}
+
+static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
+{
+	mxsfb_stop_controller(mxsfb);
 
 	clk_disable_unprepare(mxsfb->clk);
 	if (mxsfb->clk_disp_axi)
@@ -433,6 +450,19 @@ static void mxsfb_crtc_atomic_disable(struct drm_crtc *crtc,
 	pm_runtime_put_sync(drm->dev);
 }
 
+static void mxsfb_crtc_hw_reset(struct drm_crtc *crtc)
+{
+	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
+
+	mxsfb_hw_get(mxsfb);
+
+	/* The bootloader may have left the controller running */
+	if (readl(mxsfb->base + LCDC_CTRL) & CTRL_RUN)
+		mxsfb_stop_controller(mxsfb);
+
+	mxsfb_hw_put(mxsfb);
+}
+
 static int mxsfb_crtc_enable_vblank(struct drm_crtc *crtc)
 {
 	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
@@ -493,6 +523,7 @@ static const struct drm_crtc_helper_funcs mxsfb_crtc_helper_funcs = {
 	.atomic_flush = mxsfb_crtc_atomic_flush,
 	.atomic_enable = mxsfb_crtc_atomic_enable,
 	.atomic_disable = mxsfb_crtc_atomic_disable,
+	.hw_reset = mxsfb_crtc_hw_reset,
 };
 
 static const struct drm_crtc_funcs mxsfb_crtc_funcs = {
-- 
2.43.0

