Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207955;
	b=g7TKxUjdEW7g7MLNA1y55f4zilev15USfbD0M+NnDgLh3fJ8Rh2/vJv7ORqlV4rlZat6
	 qPiwvweWAc43Fpl+AZNW5QyIr0grk46nWLw4vddWtT11Gy6KwqTRfNnLFnrblmLTVSn7S
	 PXZJ+IViOoRt5Sdo7xZOMlCLFazTQ3qpUshfipqkTt0CkdZnojV6AgEh3N9hoIwN8W++P
	 Nn+/PNeS+ihvGUWGfRgvq5DT4n/YhF9NZdLOI7tBUoxF9A4RkfM02q2GhgOw5YAH+JLNh
	 dbGCmGMitpMlu3Fhx83q1467dkQ1AW2m0kWs+08Ozlq1DmucmG266gbHyrNhzWNJ1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
	b=UmomNlYmFYL2h5gC1ym/MFd+5oI+Vu+wfvqtlXAQIrOHTtaqAjncSMxH2gmFAQ8PcEdB
	 +55JIVwfku9mXs0nwHcbYdgdJzeaMHCb4lc7gHeOmaTPoMvwEyoDmUkWqjroZEGjNJ4OY
	 GZfshCY04XhdKAM/rWW4+7zx82DaXi/kSWXdFoiduHDzNkMkclZmtNUxdkG+GgfumU/Tp
	 VR2atcIe78niNM0xyPAFEujFguuQqFPxMUzSsV1/YwXLFvZZpcfFKoROp4fv2IcUCrWAh
	 fweCZxYJ6qFYsLeBnkLzEOglzIvQXKmqC45rLGT0CXFG5V8EmsJjuhzQXRcVVTcb1xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NREeWldI;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACE3606A699
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACE3606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NREeWldI
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a358881793so6854564f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207952; x=1796812752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=NREeWldI2+Ep0ScjrvjXRdnHHQyT/DYL1+925cdS8pcfTabpYCAxhdaEZ+gEMVZDtl
         vYxTkZFreH6K1iczoMH2osg/Outdw1CJu+6wiVummssPCiR6yUjfHJM6I12MBWOj3Ndw
         UlvEFdVm8RVSklnL7CGJkDxxFabVx5VU8vyw4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207952; x=1796812752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=BcmRdtaE/nmp6ndNeZdnYAqj0zqce5NKWSX2NC5ckB+dSpiDyIcvVAv9dBXxZ3TKku
         CgmfRz1Mf574ANyi7QuWMpCjrlw5IfRMjt1jrJ6kQFP43Tr2usIajlTN4Ac/IAWytkYd
         sLRTc30mBCyBXvy/Fr/9Kzi31XflVjISAhBO6hL99eXWxNySe9gTik78B24ycpE+axay
         bZoSurf0VBKJrbfP6oWW1JePcpWuQXUyQT6bRz7uXacZyzOP98//DUHGLEBa++qmWw/l
         YOxYC9VoKSmv2MXWpe5yIesimrHEZ+LMieR8Yq7Yq7dbQPBgsza0RFIGwJuoJGTPxOl8
         p+oQ==
X-Forwarded-Encrypted: i=1; AL+hErEpgaRXKPT7OwtkhjZeK6u4ASnafbZhPf8Q7OCvvJJXBfc7/2R5R/mRutoza6RvwW20saO9oa1LiTnW1UM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/l2EvDsLBncBTl7k5dfJU/XN1sBwnw4WJCDJCFHpPB9Y0fDtKc
	JBIEMxJkcCnsRJWZe5ofRRWy4l5qjjpFYpqa9E6FEKL7wLMNpMU7tDd2WKMXrwdjQNg=
X-Gm-Gg: AZFdTZfd/CBUN/ZG+wkWf1+WhqAjPXibu2iTsrzX6xZAGGpzTJzJ+VrlyNdHwQLWAtP
	wGUmaNb9uEyqS06GxLShWXbh4zcKYE6+E3TQN0rQU84dkons4hQchuPNjhSnEcNgrH9fMfDJoGs
	3OGlWm+FVDc8cXJ0qQ46BlF17THjWIhfWoZYjSLB/5QbwWFEueOqbe33m8mBpU/KY53xiCmsGPw
	BeVrZwQSaulSPlBoYVlH6NS3NB39u6v/vztiS9Hd2vCjH/nxE6Dic0Qk+dYloQP0fdIqGZlYuMY
	XRnctKyMiDieCn3+ywvebiiP8TNh/9uWJe4+C8S7t+lp+R7esS74KJVVrVOtQ7OB67UIMPF2QvG
	sr7Z5gbbXdMVFJBCkN70FOJ2+C1TTPRf9jU2QzspVrFIL7qG/n7N+DrM4y0lYovHh5ncN3+rUk6
	vM9L+bq9HCx/wcbUVXMH0+UeP4YJEvZzvWRK91HMpDSWnDPg0J0bbGxdTiuJEH7KiNYFUu1bCS5
	gdJkaV08WTMzTFezhdXy/JB6xKM/PVRKFEpVuAXJMP3S24KUIEH9lMN0WCAerrWO7okbh2pqM5W
	F/A5VD9yybnYlcxLbmlXZ1h7zWaGWYoKSpxWpyVgIBS1+ag/ShoPiCC2q4EnHQyyuYfnjUjnz5k
	zyuCnP22y8CEszVFg8xUB
X-Received: by 2002:a05:6000:18ab:b0:488:7787:469d with SMTP id ffacd0b85a97d-4abb47b24dcmr76182671f8f.25.1796207951573;
        Wed, 02 Dec 2026 02:39:11 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com,
	simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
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
Subject: [RFC PATCH v2 3/6] drm/mxsfb: Stop the controller in hw_reset
Date: Wed,  2 Dec 2026 11:38:51 +0100
Message-ID: <20261202103901.577431-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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

