Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999743;
	b=3JZQm+V5gVoYmHEcd//ATLsUPjcymWu/HP0n5h2hRdgvx0C3h8rmbkq8kT5LwTF8KXv0
	 bDE0PcckbabJVnXsJTZkvGLPwZxjGz1k30YZ8HdjmKTeWHJNmvww+nJsS+eQQFmWfv6An
	 UBBWGlV9+aG1owXp3NhFDaVXF/FoWTegUYs7IVXgvJmJjXBfG3lC/jc18hkmdwHmr2RtW
	 mlxBR3gz+SwN/pkLywxD3oVOv4az9USW3xcxvftTC8rbHaHghcM6+ksg9WrHLwPYbwJvN
	 VLovS3vQA3X4+aD1fh0ApMrPYNyFtObbKWhgfveEJnR85qmYhGS8MpKMt+cLA+rPwsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
	b=DaJDCE97vJ+A3PvMAVQArulxUZgDJn6M18IjOhsWqdjXMAx25oy0V3Ro95UkJhFSg7b4
	 WlRGTQGLXvVvcZULZw4qwrrnry5Kc5CPP7a5F+M4gDfUhUbB5BKBjpRc2eNb1BjLNqL/Z
	 iakA3X1lWf3/kfZGprsRfHXTjanjCassPPnGKPw2jeqkFOHctrLupUTEuPL+CkJCvxpxa
	 gm4pTmOgIywUVCZR+MmlXrShkwIEPb7kE2T4cTGT6GfYatX+YF59UGg37gtIhifHHkmJ3
	 NthPFVTeOyD9i+U5j9FOtsZPyGvLqtcGU9l7WyCJYH0Ghhpf7zNREoh0Lg2ECHh2kSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=W+YdxQML;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA15F606A6B7
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA15F606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=W+YdxQML
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so8925435e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796999741; x=1797604541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=W+YdxQML5O0O35q82Q4nZYxc5z1p/wdYGwy9AHUVguKMoOGTiFuBfgwbJYX7hHk1Fu
         o7S4KYE68xzFAIxM0LJhGjF1Wdqxwm6QIScK+sPBH6jAcLEofFZICyTEMSw2Y1mo7LGO
         wRvIHh3JTLw5c+2svPRTTP302/JAn7xpot37Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999741; x=1797604541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=2UsJlXIXr374gm7bKx7SsXGyA/A5V0ODIsv0dKdyjkgfiaU5UqiRsmZqSlCwWBYjNH
         GVvlhNeDKs+tHX+X/Bdglq3/2nxO3iKa8ZAUSR7+ct1RsoRF7k1NH4LllLr1oTcr0QdQ
         Z08/lfMHOxQOwXM7AEmHJpD8Tfkf3Xi2wo8ABagZ/eO0e+8snbpb35WD8D0ois/9cP16
         xDrFDudrCP7CvimqHdO/BS9rz/UwOH5fcEv/1/0RYSbZP6343O415m25WXB/AxLJCQek
         aCw36APDTOP0ITDHSzXab/QWM6gJAqHJt6fW64LTsJlbZCqmT+zOi9EwFLp6K3H/2KU9
         0q/w==
X-Forwarded-Encrypted: i=1; AL+hErHBJGAkm2vaysb/RCfxyVJw8V/dR7Ssys8nT5MZPXfd6c2QwXds97eTGxyCAxgSmBJkHXzw/tYUWxWi+D0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RNNuvSUXh53e+RiHrxa4B5bZGzSx+RFYZsN7EEXXgoHxncu47
	/wCwdZuuinBQMi8CjkpdkD85NMSUR4XnAV51Pk7jMatu48T9rTcoku/lJRFBiI8vOtw=
X-Gm-Gg: AZFdTZcZPTtiMBT+CUTn4eCFzaTVbxTGJ9WWULubBLkbGWZQp4UgAiKp0LJLcCZXABt
	AX6WDgrCOx3QwYXwf0hsa6xoCs0xi9Yw6h+RLUC5FpvCDTPIOqXZfZJCIMnxyhFegZERROL3Yd8
	hHGcyANgMIEq+mLmT8Sty0eC+mCm3mVysSZFtGqtqlu93fmpeJNLtfw1aeSmlJJxRaxM521m6kR
	9v6p0VuNPmMvARt3FUq5Zuq5XkrOuxcXVUxxT6Nh1hquSDZDZs3RgnuwU6D+j4F4kg9B5QcMAWl
	hEUMSuyNeg/tkNqmqsjxfHfwZSHfOA+kX+PLmHhpywUXeYxnuzjt4HA4Ddfxv9f+Gfvo+6tR4fl
	wmPtyT0GuGPH+ZmDMPNeRjOs10IHwQoRQ7phcu0vK4vpGx1w6DY10K9K82XfQe5eHwSnn7an4WO
	RbS+yP0E00ErCVC57c39Fcm7UFKv70TQD3KoHowaS81GBkRnUtM/bx0W+jv9B5CbU9aiOlTuqRs
	2aKuqC0j+okstffF5AyLOE11qwPX8b296zxXlwA4vRHgnjmLUf5f9zHxp+mAW24+krthCOCoIbj
	RSdChXhThzXYiDTelG2TqGvNW/uLXv+WM1l7GbCI6KTSSyyyExYUmKJmwYKK1rceB6Z3WmI5AjY
	9g4zGZiz3nSlcWxTPzaE19ru3vKExPvieKicwlEwGS0hXEG4s3ksRbaPnMk8oPa43tAnmmgMhXU
	zPYdZ+CoSDjchS20fVF23TRGFuXiOG
X-Received: by 2002:a05:600c:8715:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc27b5273amr60302885e9.34.1796999741164;
        Fri, 11 Dec 2026 06:35:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:35:40 -0800 (PST)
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
Subject: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
Date: Fri, 11 Dec 2026 15:35:07 +0100
Message-ID: <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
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

The state readout of a connector is implemented by the bridge
connector helper. Use it, as the LCDIF driver already does, in place
of the connector each bridge creates on its own.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---
The bridges used with this driver have not been checked one by one
for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.

(no changes since v1)

 drivers/gpu/drm/mxsfb/Kconfig     |  2 ++
 drivers/gpu/drm/mxsfb/mxsfb_drv.c | 20 ++++++++++----------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/Kconfig b/drivers/gpu/drm/mxsfb/Kconfig
index 31db7a824a93..78e983b71ec0 100644
--- a/drivers/gpu/drm/mxsfb/Kconfig
+++ b/drivers/gpu/drm/mxsfb/Kconfig
@@ -15,6 +15,8 @@ config DRM_MXSFB
 	select DRM_GEM_DMA_HELPER
 	select DRM_PANEL
 	select DRM_PANEL_BRIDGE
+	select DRM_DISPLAY_HELPER
+	select DRM_BRIDGE_CONNECTOR
 	help
 	  Choose this option if you have an LCDIF or eLCDIF LCD controller.
 	  Those devices are found in various i.MX SoC (including i.MX23,
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index 30eefcc5cfdd..43d5590b1829 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -23,6 +23,7 @@
 #include <drm/clients/drm_client_setup.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
+#include <drm/drm_bridge_connector.h>
 #include <drm/drm_connector.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
@@ -118,7 +119,7 @@ static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
 static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 {
 	struct drm_device *drm = mxsfb->drm;
-	struct drm_connector_list_iter iter;
+	struct drm_connector *connector;
 	struct drm_panel *panel;
 	struct drm_bridge *bridge;
 	int ret;
@@ -138,19 +139,18 @@ static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 	if (!bridge)
 		return -ENODEV;
 
-	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL, 0);
+	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL,
+				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret)
 		return dev_err_probe(drm->dev, ret, "Failed to attach bridge\n");
 
-	mxsfb->bridge = bridge;
+	connector = drm_bridge_connector_init(drm, &mxsfb->encoder);
+	if (IS_ERR(connector))
+		return dev_err_probe(drm->dev, PTR_ERR(connector),
+				     "Failed to init bridge connector\n");
 
-	/*
-	 * Get hold of the connector. This is a bit of a hack, until the bridge
-	 * API gives us bus flags and formats.
-	 */
-	drm_connector_list_iter_begin(drm, &iter);
-	mxsfb->connector = drm_connector_list_iter_next(&iter);
-	drm_connector_list_iter_end(&iter);
+	mxsfb->bridge = bridge;
+	mxsfb->connector = connector;
 
 	return 0;
 }
-- 
2.43.0

