Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562082;
	b=wiCEbnOYKrlkbpcDHEVvnrKXvUcGKDvSiWna1miQDjb8CXMCmlH2bFKQdUF0MR3G6FeX
	 64A6KJ04TBsqwoiL2tA+fTBhfSBU4YRRRiEZ3bINC2NYpGOs1/3wQgo3F7msXXxuSvvD/
	 JovDzGaJ/2pZa6AMKQn2T8juBK+c1eqEymncGx3XBsSEiIfox1DUXVCeejG7KWfdYdfru
	 IrOESzfbpVdlGsaMYXw2Rsh+W+RQN5hirRzc4mxtsZvirLCjLQdMR+rM2biEQm9ooLI0d
	 dh4hUnR87mgPPyI+iekPZ6Uop6zlbBBNYKa0E4w4sAWFEJ3OjSTKxOeftjG69QjgUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LaWcEPGbCgW0Q48LQgcPWiOHXyZydxvcI3tffeKnM58=;
	b=ZFh9NpOM3lLmhUZX6fggfPyp5+Q71NZJTOR2NUY2w9mMDj3JKlx6Q17JHDqPk9fEebSS
	 k/KC82LXWc5qwSY671SFLJ5Mffh5uEbfBqPhZ517rB0EyoXbpwnLTg1rshFTcTK4Y5Ndk
	 sF/9ND9l2jirTrRr2Cq9Fd3ghpo+mB/tCx5VB1KMTaym6uuNdr/NfvqxgX/2n5aPptgFx
	 8/DMM0wsrIz/vst1rcgR4kiyI09CJa02SExSITXxTkH6l/9dsouGdpdGl4GtrsjguRJZ3
	 HtZ5z7gDOVoczgsFNiEPu1n0wkx+McKQvJGPCGYiV8IC7CqQWnSTb7YsIxC9Na0giqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lKbuDhQp;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942CE606A686
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 942CE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lKbuDhQp
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so56855775e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562080; x=1799166880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaWcEPGbCgW0Q48LQgcPWiOHXyZydxvcI3tffeKnM58=;
        b=lKbuDhQp5Ns4llr+QTRJz5jfL9b0D07I4vPZRlROv1kfOMheM5eOo1Gov6zYsEVxeW
         +OKY/6XAKi7cCWLzlQvFwypswLf7GNrEOJzJMh0FxipehFh8YenbjmhH0ooROilrTSUg
         wHYpgFq/0YHPpr9Pot7teLHlU29jGFjET9hXs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562080; x=1799166880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LaWcEPGbCgW0Q48LQgcPWiOHXyZydxvcI3tffeKnM58=;
        b=xZ7zevtLRZNljvYAA13xM1zFMm8AZ00F8ZlpAhZQOuQNvpStZp72QnAWviEFSQaTaF
         6I9UOopNYeVclxyX2JepJ5xHNDro1ENYRzyjtAN58p7XIsVc5IH7zt1NbpLzRfIEwseX
         TDM3Y04Dc7y7tIz5/XcQF13E7o3wKn2jbeorC3YbkUvElLtONJ/AT3f4hFz8SOMfZnts
         GSFkRc2bDJ1ZKtZ0+WHjX+q3G+vw0KS2qEMac9HlZvMcB6l0CBUN4i34qka9oTkKvhXi
         SlAiWopoD90lmunrNGl2xJ2+K29FCd1VpvF6K9LTqqPlM4PKt8PAoga9iXkohP0UROcB
         HGNw==
X-Forwarded-Encrypted: i=1; AL+hErG9LjsNQRUI4qbKrL+aeIwk9fngo4jJrgq/HI+85v8iCdCYFMRN6iIH/UKPwx/gAGNBu6dRwX81/wD7cJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwJEbXy34CC91q3wnxzS1YzVHpMH4p1HOcT6ff1aojK+OiWAQ4
	v7jZkee2imZKHe+Ik9+GzvsoGf1nufZh8h9QNRJoGkLVb7qQsSSvNHWAQMSPdi/XA6I=
X-Gm-Gg: AZFdTZfuKirzxRCljOtHG1BH/T72m211nwxPt2En7DV8ayOP3fmlm7Ah+xMRr1ECBMB
	/E4J8AS2oKdirp8+FiCuIk9nw5Vj0It5pSTZkNIUPJF892mBQRM5wmKVgpo2HAZZa5IlsqGD/6P
	eVEdNH68OmfTf8bhY3sjrAJODLvXl0yFzAkcdKHgwXVVmYij+aBqgtkPAGgTvbC2rMtcIZsNx6P
	QUAliv8WmGzTlzd7yHKMQy5nXRQlO8Dte2UV3JI9Ovl+pAg23hGIPVX+jynFUe8dlWTdtkgrTdR
	9Y/beUoewhYKIjNN5g0epHowahnYh/i9vUAxltqTzoksbbmwH0oILzaopjYqz0P2iMsoHNwzB85
	g3dkaEy1DrNfhF6Dgor+S2Sk3iNp8cckuATKQKYUqsha91ddvMwTTM0cM9GGnYnBvskYn2UpimS
	vt9BW6KBIG4NbI00g5jU3D57aTNWU6aFEQe2eJoAAVw7BmWfeFN06FpT+Yd50x7gn71BJZIYAB+
	OJswxJLj/2e7V6hTBNOp/nBo83i+MqS8izosVSd9cGY2TQnywPsegDDAc6x1cE+M8lbU8+HkJD1
	Kzqob0eI9ylxwOlq+a7zVdQv50ZSAcGFXpOtaQPhaJ3eAlYl4iFYM2JOfs7Q9CPnIoIfIqItNWr
	qjcBOVOP5w9vIcwqQ2vufe3uWAEckZTnq/SirUSVFQ0tg5qAeYRb37d7bjQwxMhjjWO7EZw3LPB
	S1a/cdc/UNsXzG73oq+4+6L1X8eEixVqoIKNEEkosKmCPN7sCp/CbC1MV++MvsIr3rwQ==
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdcf8aae73mr361382515e9.14.1798562079923;
        Tue, 29 Dec 2026 08:34:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:39 -0800 (PST)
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
Subject: [RFC PATCH 2/6] drm/lcdif: Stop the controller in hw_reset
Date: Tue, 29 Dec 2026 17:34:09 +0100
Message-ID: <20261229163429.400131-3-dario.binacchi@amarulasolutions.com>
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

When the hardware state can't be read out, a controller left running
by the bootloader is reprogrammed while running on the first enable.
Stop it in the hw_reset hook.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/mxsfb/lcdif_drv.c |  2 ++
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 15 +++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 8e263e6589e6..4849326eea61 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -26,6 +26,7 @@
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_managed.h>
 #include <drm/drm_mode_config.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_of.h>
 #include <drm/drm_probe_helper.h>
@@ -38,6 +39,7 @@ static const struct drm_mode_config_funcs lcdif_mode_config_funcs = {
 	.fb_create		= drm_gem_fb_create,
 	.atomic_check		= drm_atomic_helper_check,
 	.atomic_commit		= drm_atomic_helper_commit,
+	.hw_reset		= drm_mode_config_helper_hw_reset,
 };
 
 static const struct drm_mode_config_helper_funcs lcdif_mode_config_helpers = {
diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index c67f58a408d0..f9f72b9cbd8a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -589,6 +589,20 @@ static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
 	pm_runtime_put_sync(drm->dev);
 }
 
+static void lcdif_crtc_hw_reset(struct drm_crtc *crtc)
+{
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
+	struct drm_device *drm = lcdif->drm;
+
+	pm_runtime_get_sync(drm->dev);
+
+	/* The bootloader may have left the controller running */
+	if (readl(lcdif->base + LCDC_V8_DISP_PARA) & DISP_PARA_DISP_ON)
+		lcdif_disable_controller(lcdif);
+
+	pm_runtime_put_sync(drm->dev);
+}
+
 static void lcdif_crtc_atomic_destroy_state(struct drm_crtc *crtc,
 					    struct drm_crtc_state *state)
 {
@@ -655,6 +669,7 @@ static const struct drm_crtc_helper_funcs lcdif_crtc_helper_funcs = {
 	.atomic_flush = lcdif_crtc_atomic_flush,
 	.atomic_enable = lcdif_crtc_atomic_enable,
 	.atomic_disable = lcdif_crtc_atomic_disable,
+	.hw_reset = lcdif_crtc_hw_reset,
 };
 
 static const struct drm_crtc_funcs lcdif_crtc_funcs = {
-- 
2.43.0

