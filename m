Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999745;
	b=QBPfezoIAaOvooxQBx/BQ/0ujR2I2NIa1XW8M2u0kPRE7ctNgxVBF+X1io2YmAOxESkK
	 v49cXdohSlWzDLCe5UYK+UXyxLgshrEDgozwq21gccy92vyH5axVHGrKBmKjoArCG1+tf
	 qemnHrza3h9zFIGxEuSpaII0ukB2qjvwXWXOF5GFbspNQENGP3TwfUhYyJ/xh04imW2U8
	 g2B9VNDed4yPOybOWXJ0Z8WNx961Bm/g8vvHYMXdnz8JVPqI1u8APGAYfveud5KAnOJj9
	 rNRAPM8jnEczGWdptDp9CFIUjRANGd1gv+HuRZ+7foIBhk+SsqXld89yJMKyLh0k6wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
	b=OlVlveiS4Ie8HM1FWubsIOwW81nWtrvWb04IiTzGtG2RviFcZjdV/wdo80b+2mPFq0/z
	 EgYHC8/xY9P4l/I4LZKuEqgoqfejuWtwVHwHG6SgOxzxGElIfto8D98pYAzIKjajnP9hg
	 lBLbJtH8H9c+0umb2OuPMGV+MPf49KU8uRURl+MwFut/0IPMRGk8qL0+HPhnO8fxclhy+
	 PfDhYhp5FzJkMqxQOgORT4DO3MRhMOSmiEXU9TrrigrIqv3MG4eJn7LKdzRtnJkdkYP3I
	 624/sLvWhMBnWvSSfhs60aU6ojBV4tgFOoEp6tvAsucb5+xsATizjlLDSSwaBfaaQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KL7I0xz+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA887606A68E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA887606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KL7I0xz+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so549269f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796999743; x=1797604543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=KL7I0xz+xSzM92LamLzdsSid7qtgy5w5DpVhPQ8G55SGT64dtMOrD1tKXUO7YFUdxO
         45ASF4QlejiDCcx/k55Y9M6bjHJopI+bTmcbkQhZwjvfMNFE9Nz2v5x2lpgcBM4yRUsM
         YVRcEPcl/qN+NUP1hGQpQABnF7SKrvuf5Rznk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999743; x=1797604543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=ixmPqZcNVQi0JEHMaV1ZZdnkhQHp9VIf0JeSVOJ2utbVKFm0dwfCd0atmj11zq/SOR
         bhVtO6efCuiI8HnwSFmbKvRrXMDcrIBY+N4Vgy50fDkuf3tz8jWmIvGmhVQx6asRbkNF
         pGVrYpsuSqt2D+VqTJxYRpkfCwTai+NOz52kuVAGrJsvSynSTGsCBJXBPM8bvxrd7Kto
         qNkBp+IxwxnxZCW1c06UsHJHWvPak8UwMnTAE7SWzNamu8GR4Ewb0d3px4poOVPTm81c
         XRcw9wMdJIGaPI3KgLDas4ysMduyninAupEaxOlB/AuXfBQK3weYEbzfB9jCxvNMQmll
         EYFg==
X-Forwarded-Encrypted: i=1; AL+hErGCgKU/3xzDCPmEthmBsaOcZeXLBv4r+9z6WsejEdBxBe20mKDG79hJCaOEsFXecH/ndYnl2l3NJQCTTho=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrEr0nOEXGZBW9Q644d2V2Knm0fW1Dzu7r2+yBDVy5KiRBmfiw
	QXBwJnv+WKm7Zcl8wNha60CFgTdShUJ8hrx+WAd7ZZqM0Rs36puHpQzXDqVSPwmVcQQ=
X-Gm-Gg: AZFdTZcqfNBPkyaKYGG7fRoSMCcrumFMDhAlh3vKosWeVp+hiQRMIWVrRni5vNqHM1e
	kGUds7NIE5883/KWdKH9XKdCl5jK/ZbXEN3Jfh5oHw4WVOeMCfUDBM3uqnxPDwJbEkq8mXj/XNE
	3eHje3t2R3a4j/x/7iz9zPfhyETy8xBB4F35Jh3f9J3fU9v8YY26ez/Xvo8uJJvjCBnuYfALCU0
	kj3mFGyKv5jTUA0W/whOzklPR+UdDMuQ0PpHc+fXniGvSQRlzAzxkptEdvI4hMlReUHSTt/7KoM
	WCK8L6hKiEq+RUqEpA+XNtsoABDdEy+6cyKYYSNTmSNP4KaqCqhRKeuPYkB882I+2+407MfYm0Q
	zOuhNE15V9tgZVqHYDpjlzojUIsDNIIiWHJ0X+qDLVyt9UpsOi8FrlAv8kM3T0a4IYr2JlzrxQj
	nrwGWR1UAahYBC6XAQB8Z1AFwurey/LpyG+VbNOZn3GwaNN+IrcyQQPYJ7eAo92nzDX7pDHuZWT
	65oZFwDfduPTk/EM+0nAiwY6P7eLJcy9OsG0lso6aq/9WZBCwaRPi7OANpu4GvnSYMDvVTOr34Z
	lrX627hkt5Bx+uTLzBgATY1fqjfQ59RbMMgIsU1HOCaySt/FoRxbiCT7q9b2ktyT99jx4XtXb8u
	N1szCdC5gaQvJ/Sro5H1xhC93lxXbySljpXBWERi8iVYJbBUvXJo5jAKdx1sdZoPJ72IVca5I07
	xWTVSdhnxGf1cP7LwhZ5Z7lRGwp1WI
X-Received: by 2002:a05:6000:61e:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4e340285476mr5338277f8f.39.1796999743252;
        Fri, 11 Dec 2026 06:35:43 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:35:42 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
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
Subject: [RFC PATCH v3 3/6] drm/mxsfb: Stop the controller in hw_reset
Date: Fri, 11 Dec 2026 15:35:08 +0100
Message-ID: <20261211143522.1625424-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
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

