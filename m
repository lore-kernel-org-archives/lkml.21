Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611145;
	b=djnN1nDh5ibiY1e6QCZmUBW7SigM3ZrgkznyTBlYEQ2xg2BItGkwot5q0de91IahMmph
	 EYn6Z+YMCgZWAMnsp9ATdPIUi0KEvIVOhN4dmSlDLg0gEcC0ZyhYWMAmMeqib6bv6WlkQ
	 x0uqXz34KZ8Wmx8ez2vqhIaMeHpjoGLCqh8/E7n9u1cMBAtmDc8E0/HAZmVYs7kjSWA4I
	 aBoz/O2wahYah9SFj8amCmzLo/hvl8BbyoAkHnqlNQh4CWy7SMMDoXjrm+hz0tlq4IQng
	 FVmlkQmyGTAwyrtInXeodhi9QY6KrWl9AoyTbKlHrj4tSeWC1pfWFLMvsKJf6tlH1yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YXLtC/oejyCZdMmMzGXmVJbbT00sgINHVoVH3pP+Psw=;
	b=gjyqpC9Ceaz60wqNtxXFF6wQSAg3Tf+xLPZo397Z9LWU1fZvQJ4y10CO+CH84J6Is0rq
	 +I9hGSLczyGCphsjm6x/IfWIwaN3xGlCJ2hIe7AlT9pIv0eEemilQ7c57eFDZBS9pdQdy
	 dgQLJ49teTTuy4l3Dx+iKtnLuiD/M9iaD1SIq1a09umbrKoOyAM5nMIjMC8GIsdGW1+/Q
	 5NLyV9on3UtwZgdlfTZ9AofXqGUhcnH/rb4Xvc7mZi53UtvkMbJ3+WiN2unOiLOYjI+P3
	 Tjk8CAcOeQsS6hLwEIPxzSCaMYDrPFkiJBzG87MFVjx4Pr3/cbHmZ7Otsmo6zLzt9UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZPeDsPU;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C05A606A691
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C05A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZPeDsPU
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b471f641e1so21936311fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611143; x=1798215943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YXLtC/oejyCZdMmMzGXmVJbbT00sgINHVoVH3pP+Psw=;
        b=wZPeDsPUzI6L4PbyfXrS1MZkUcuW7dMGhhpDVIGnL6EsssWj2lACe0ddCMJS8vesyl
         BbnsJkoqc1fKJv68WgYfd0dFkwfx2gKH9KvX01Ra7J7b+UzxkXAozwic1Bswz6ntnRhP
         OJfmydpFaoJFAwjnolytoZ4i1Zp/7m9PkmEo/SnaQqTp+RYkEovMCdwNlMG57yBaYhuc
         RwOkC39+Ctn7Fa7zfux3f4fYm2clmLV/dI6rjZH5gpFUgjpAUiHSFZgaxkyNsXOs+S47
         SS+37D39FqJsB+hWus4UvVGzudUbnhGEKZEMD1nkqWBG3z9RNI5ytnLDvjs/REeiYNez
         zNWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611143; x=1798215943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YXLtC/oejyCZdMmMzGXmVJbbT00sgINHVoVH3pP+Psw=;
        b=Ki7lsLRM3Mp+pi+H70pY2XA/LOmPf0EgXdhBBMYdogkkVZg+zYvFzmmGWq/xHCbHwc
         KkjpVP+8G4C799kK1WnC4ydULye1Ng9V3mlxabotSJ9VjQ84vtSaz8N/VuoKDNCKqGlG
         iYbyKPReJzJwaiRI7AH+b+9JBh58AbyIJlRFvZp1NgkAIJ8RwjB2UmVAV4jXFX9kDpZe
         PSf7wxnSoYkuC73jUjCEHNKBY/Q1/jnV617APtFxRIinpMU2l7lRSgP6OQZMDbPEm38a
         SFWMb3oKXULe5hUC2GBqF0wyawTBAGZg1LYzBgHG420EZ/0MDSh49VGM3KH8wFHo81i8
         1PDg==
X-Forwarded-Encrypted: i=1; AL+hErFuMqvG3C+cG1jUprMqmsUX71zwfg+OnhqthbHOWl3geoLyZGH4U5JXavWnFrxJxS9EADxxMHDMi36TEW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYfF5OF3+685x6+LAasdc67EZxsZPCRFYYV9HMAtlgS2a3UDaj
	p5edcOjzBL8kTi/cfpI6EvMF2wgrIZIVBipFSF9UgaxLCMrmTRIWiyUG
X-Gm-Gg: AZFdTZe4/rwK9Lgcu4piHr6R0lFvPsazHkiegRXMKt1eFMyQOTqqc5n/P3GueTqw6uj
	JNu0/tsnS0CBKOXY4dl2qIimhv46JQvyZxSxi10UoDLpLtbRN4FlkeoqUBJxfYm7mtte8kdqm9q
	UFLV0HwSmvOQtQjsQD+NDaC25PKxg/ux4MEHPox/7pFuNocO19B+4DwMGEfYKIs4D+DPWk7XVlT
	gvB05O+sp2M1usmF7qp15XB4c532eszvKEeNRLxarAoP3yrQN9d8Wc0zcbJlmqoPDdXPNxWfkps
	uTESosD1ZKheI/qBEqceKbyndyavULosHAtkKOfUNvkAoDHViVJIDCf/jGxStmDZxrvlLPcRHk3
	A11GehWei9uH8LNhQpdm0+iLfo5rxXAxCe60dsdFG5KVay8WKpAruzZF6ewnasPywYhcMkU8ONH
	XsZpmrJCcjm+14PnvKueIuhudQCIN/X1sI0kmGQkrqO601orYjXYC9pQcd9gxOGRF0jP1DnajS5
	VKmRGvVUjTs8bTy2Am5byl0gh/PkRqwAB0GyT7SzAkNUKVdlDgb5cp5H7aXu9/xYQKm65WAierL
	URNNoYvkAxACHHbRd4+aCSKlx1mAN5cxXsmEwiTBDZXBGNBRdaPPeBDZZcq56lHrh2RC8tmwepg
	NQi4MJnhJtAS54fvhw+iI3lDknW5iDsY=
X-Received: by 2002:a2e:a802:0:b0:3b0:2508:20bc with SMTP id 38308e7fff4ca-3bba5cf3dfemr13281391fa.15.1797611142500;
        Fri, 18 Dec 2026 08:25:42 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:40 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 04/13] drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
Date: Fri, 18 Dec 2026 18:24:58 +0200
Message-ID: <20261218162507.144870-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Switch from a generic platform driver to a dedicated MIPI DBI Type B
driver.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/panel/Kconfig             |  2 +-
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
 2 files changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index a156341c86817..d040b0985df9d 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -588,8 +588,8 @@ config DRM_PANEL_LG_LG4573
 config DRM_PANEL_LG_LH400WV3
 	tristate "LG LH400WV3 MIPI DBI Type B panel"
 	depends on OF
+	depends on DRM_MIPI_DBI_BUS
 	depends on BACKLIGHT_CLASS_DEVICE
-	select DRM_MIPI_DBI
 	select VIDEOMODE_HELPERS
 	help
 	  Say Y here if you want to enable support for the LG LH400WV3 MIPI
diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 557bcb6f2ca70..6fe9654a7c3e8 100644
--- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
+++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
@@ -6,16 +6,14 @@
 #include <linux/gpio/consumer.h>
 #include <linux/media-bus-format.h>
 #include <linux/module.h>
-#include <linux/of_platform.h>
-#include <linux/platform_device.h>
-#include <linux/property.h>
+#include <linux/of.h>
 #include <linux/regulator/consumer.h>
 
 #include <video/mipi_display.h>
 
 #include <drm/drm_mipi_dbi.h>
+#include <drm/drm_mipi_dbi_bus.h>
 #include <drm/drm_modes.h>
-#include <drm/drm_of.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
 
@@ -25,7 +23,7 @@ static const struct regulator_bulk_data lg_lh400wv3_supplies[] = {
 
 struct lg_lh400wv3 {
 	struct drm_panel panel;
-	struct mipi_dbi *dbi;
+	struct mipi_dbi_device *dbidev;
 
 	struct regulator_bulk_data *supplies;
 	struct gpio_desc *reset_gpio;
@@ -40,9 +38,10 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struct drm_panel *panel)
 ({ \
 	const u8 d[] = { seq }; \
 	struct drm_panel *panel = &(priv)->panel; \
+	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
 	struct device *dev = panel->dev; \
 	int ret; \
-	ret = mipi_dbi_command_stackbuf((priv)->dbi, cmd, d, ARRAY_SIZE(d)); \
+	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
 	if (ret) \
 		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
 	ret; \
@@ -54,10 +53,6 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	struct device *dev = panel->dev;
 	int ret;
 
-	priv->dbi = dev_get_drvdata(dev->parent);
-	if (!priv->dbi)
-		return -ENODEV;
-
 	gpiod_set_value_cansleep(priv->reset_gpio, 1);
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(lg_lh400wv3_supplies), priv->supplies);
@@ -73,7 +68,7 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_enable(struct drm_panel *panel)
 {
@@ -129,7 +124,7 @@ static int lg_lh400wv3_disable(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_unprepare(struct drm_panel *panel)
 {
@@ -182,9 +177,9 @@ static const struct drm_panel_funcs lg_lh400wv3_panel_funcs = {
 	.get_modes = lg_lh400wv3_get_modes,
 };
 
-static int lg_lh400wv3_probe(struct platform_device *pdev)
+static int lg_lh400wv3_probe(struct mipi_dbi_device *dbidev)
 {
-	struct device *dev = &pdev->dev;
+	struct device *dev = &dbidev->dev;
 	struct lg_lh400wv3 *priv;
 	int ret;
 
@@ -203,6 +198,9 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
 				     "Failed to get reset gpio\n");
 
+	priv->dbidev = dbidev;
+	mipi_dbi_set_drvdata(dbidev, priv);
+
 	ret = drm_panel_of_backlight(&priv->panel);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
@@ -211,9 +209,7 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add panel\n");
 
-	platform_set_drvdata(pdev, priv);
-
-	return 0;
+	return devm_mipi_dbi_attach(dev, dbidev);
 }
 
 static const struct of_device_id lg_lh400wv3_of_match[] = {
@@ -222,14 +218,14 @@ static const struct of_device_id lg_lh400wv3_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, lg_lh400wv3_of_match);
 
-static struct platform_driver lg_lh400wv3_driver = {
+static struct mipi_dbi_driver lg_lh400wv3_driver = {
 	.driver = {
 		.name = "panel-lg-lh400wv3",
 		.of_match_table = lg_lh400wv3_of_match,
 	},
 	.probe = lg_lh400wv3_probe,
 };
-module_platform_driver(lg_lh400wv3_driver);
+module_mipi_dbi_driver(lg_lh400wv3_driver);
 
 MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
 MODULE_DESCRIPTION("LG LH400WV3-SD04 MIPI DBI Type B panel driver");
-- 
2.53.0

