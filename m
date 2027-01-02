Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888962;
	b=VcoEv7Yu8lVmcLfSCI1Y3iozQ7loxB/cQ0Pcnzb0FiLDm0lGE9ROi19ZHsnZIeOkb6G6
	 GKNYF65OntIczft/XvbTx/DEwKWZaC+rbTtgdpn4vodg4FRmKROjWcHfBzk2ae9CEnAXQ
	 duGyD7AeC93nW0wuhWMGn6hTk2O59BVltTEax/jQqI/kEeqTzx4SsQsEfnyy2n37oJRG1
	 UySGEmJSWov0KhvrX1gMXVtx8LGneWkrQ0BUGA8QYFJjWt14sL2m0C0v1H0/wo3oE7Flj
	 iKaCQWP/UMcZnClsPqnQrNbKlxuqjWtMdAjYls/mXMIJT1l4USHgpml4HnnpjQmLpqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XLmBQJdCpiu2nPSkDVq0r4joRAYMidq1puQiDArFVdM=;
	b=46IeVgaeKbO7Y4l9nWK2NhcxhtTd7viHFmyOFcL4PlzlwqDLA+tQsWkDUv+j1miFC7c2
	 GXBpqT99kbGGDjoslMANYIIgqUo8QqHz/kwCv0qlIu7aMmnt8ZrSqhD0NV9OqEyZaTI3/
	 O9P+RivresmO7ZytwQDUFLjG9VvO7e+ao9Qzg/0PQiL9VKRtlW9mzRk3E81m5U3bWIZyJ
	 k2WJSupgZj/uQjU2i+V/41fPCRT2AVsf4eb4naIfL9lYa4xGlpaVCZQ5ofihTN1cS/E8/
	 Y50YQ4XySzv1ITwbBQLs4/w6Uy1rzYbJxMTEXmVdMAKiH1PZ78s04UPX8PGarcDyCSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elZp1+CM;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BB7606A686
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4BB7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elZp1+CM
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf4c07bef1so8449935e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888959; x=1799493759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XLmBQJdCpiu2nPSkDVq0r4joRAYMidq1puQiDArFVdM=;
        b=elZp1+CMPz8vVtHdgWoNwNYYU7zdWvUE1ehGQXOQaVYEG3NfRoCatt5Dqo4QE0sQcG
         uz5M0XmyLhJJsdF0BNBDb8YyTSnuz5NwH5jgz4IMBRkSXeU3mgeUwac3yTPCZ3tCdicg
         /ior6pYbwhO0Sq4Yl0N5q/pwtEP69vrlF1rLjdbgZHqd3vryTMh5tZ5Dqi0zQ2zI664J
         uoHaxUo2Md/AfsEeHuwHP/OW03aEdSnBhcX/l4/7a3MREW2CtX797KBcaw2II4jpuLvb
         2ZlEqyYjlGs/RbjtCNy8B5Nl01Ns0Bmi/epuwSx0n+aQ2b25H1lSJL770y/jfjMFLusk
         KIrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888959; x=1799493759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XLmBQJdCpiu2nPSkDVq0r4joRAYMidq1puQiDArFVdM=;
        b=n736w3czVCj13YxKHXioTtOX2jOZ9fn5brpayx2W9i/IKnbTHNMBzcMHYRwHyeyFYI
         U6+cl22dB/3pUOgY+i1Vk72DqG0kJVOc76sUchM0ajjaQQ3QLf7C6XYC42e7mav5BFmD
         6dbyJlThUAA30OyjOadWz1pyGjQzwXFAu6ZztXAaBV/Hjue1bhtOacfQn1/yqBpE3uGx
         4sWJQ6jNW4Cxwy+40/B96f6FtWsYjBFnq0Jcw8zijC8Qkxpxq1ai2+ocDsMMEYT0/+vi
         1MWDd0HxdidAFBVPW1/+izQoTNP+IQfCoYnVTf9ElBdQ0+KhGrmBReBGtD6ZCj7wBXCY
         haQA==
X-Forwarded-Encrypted: i=1; AL+hErEXYPpKxliXTUo55pITnqTXSg7CTGcOGvbBbmMZXFjUTmDXr+bPH+/9Tiadezag87MoMlSz6oGdoHazIn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjVbtiD4jisdHheqUCkhKKD1PdcZ3RB2pe2CNjKRQqnTafUgwW
	fTlcIzQ6Rp0OPHxTL+Y1xUC9+cqkF64f6KLVb6sUIwPMuSzm4WndAkgfAarihpWVwicA7Q==
X-Gm-Gg: AZFdTZdFXZ506yvWZxSVSo/Y6cYxjglNDA3dTCZ61pmk/fRYUS9mnEb8rX3ilKiyF82
	PG2D5CwoV7/rAKr9neT4T97ILE0juhfw+Xg0NXXt/W+fTCn6RKyOMJMDQMyvJo6jrcKE3jzQkeh
	In3YK2LJMKNHcxfGpQ5Sb54tI9gZMi3g9oGkGDLpYXqy5kDUxLyPKRYzH3wYmYG1LhGzJzkxRCm
	j0GzwEmwYaJcgOZEr3/D1ucE6rZliAgG1c3tWFKq+jk3717Mju+vJUzx9CusSLvHPw5H9ayq8Iq
	bGlLDDouTKjLEd0+kSle4cOEdwIxtBg090fn/uAY27dJxS0XSvIfwTjsHqfDyp6bIuXwMd/OaXj
	dXI5teVjVKHKupAnzoZWscORW2umPzMjVDgZPupVcnGyWt+mBeWEQKAYuMsXCp57BJ89sHEaVCB
	R6avVQSpGj3tBw54p/Mh6ytNxR1m//m7tFTRPPcno85hotuP2K9NHMmGzLpYN2XD/D8CJ5X0Glq
	rRmW3vqBoign1MbJ100w1+mlRCQzwVVrySWobGCDSyUtGzmFRxHyACheCU6ZniL6LzftQNlvYC1
	iqLEslJjRbLm/JZs5LJYWoWhsYeqaRIIEsjlzoEYNJM6
X-Received: by 2002:a05:600d:2:b0:4bd:d38b:41f5 with SMTP id 5b1f17b1804b1-4bdd38b44c4mr379746735e9.35.1798888959059;
        Sat, 02 Jan 2027 03:22:39 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1350394675e9.2.2027.01.02.03.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:22:38 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] drm/panel: novatek-nt36532: Add support for Xiaomi Pad 6 panel
Date: Sat,  2 Jan 2027 11:22:20 +0000
Message-ID: <20270102112221.5509-3-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102112221.5509-1-illania22@gmail.com>
References: <20270102112221.5509-1-illania22@gmail.com>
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

Add support for the Xiaomi Pad 6 1800x2880 dual-DSI NT36532 panel. The
panel uses DSC v1.1 with two 450x20 slices and requires separate vddio,
dvddbuck and dvddldo supplies together with panel-specific reset and
power-off timing.

Extend struct panel_info with panel-specific regulator supplies, reset
GPIO flags, reset, enable and off callbacks so the existing CSOT panel
and the Xiaomi Pad 6 panel can share the driver.

The panel supports 120 Hz, 90 Hz and 60 Hz refresh modes. It uses a
constant compressed link clock; 60 Hz extends the vertical front porch,
while 90 Hz extends the horizontal front porch and changes the panel
scan-sync registers. The 120 Hz mode is preferred.

Based on the downstream Pipa panel driver by Luka Panio.

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 drivers/gpu/drm/panel/panel-novatek-nt36532.c | 468 +++++++++++++++++-
 1 file changed, 449 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36532.c b/drivers/gpu/drm/panel/panel-novatek-nt36532.c
index 41d2721e0..e7b36ef62 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36532.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36532.c
@@ -3,6 +3,7 @@
  * Novatek NT36532 DriverIC panels driver
  * Based on the template generated by linux-mdss-dsi-panel-driver-generator
  *
+ * Copyright (c) 2024 Luka Panio <lukapanio@gmail.com>
  * Copyright (c) 2025, 2026 Junjie Cao <junjie.cao@linux.dev>
  */
 
@@ -18,6 +19,8 @@
 
 #include <drm/display/drm_dsc.h>
 #include <drm/display/drm_dsc_helper.h>
+#include <drm/drm_connector.h>
+#include <drm/drm_crtc.h>
 #include <drm/drm_mipi_dsi.h>
 #include <drm/drm_modes.h>
 #include <drm/drm_panel.h>
@@ -25,6 +28,7 @@
 
 struct nt36532 {
 	struct drm_panel panel;
+	struct drm_connector *connector;
 	struct mipi_dsi_device *dsi[2];
 	const struct panel_info *panel_info;
 	struct drm_dsc_config dsc;
@@ -37,16 +41,24 @@ struct panel_info {
 	enum mipi_dsi_pixel_format format;
 	unsigned long mode_flags;
 
-	const struct drm_display_mode display_mode;
+	const struct drm_display_mode *modes;
+	unsigned int num_modes;
 
 	const struct drm_dsc_config *dsc_cfg;
 
+	const struct regulator_bulk_data *supplies;
+	unsigned int num_supplies;
+
+	enum gpiod_flags reset_gpio_flags;
+	void (*reset)(struct nt36532 *ctx);
 	int (*init_sequence)(struct nt36532 *ctx);
+	int (*enable)(struct nt36532 *ctx);
+	int (*off)(struct nt36532 *ctx);
 
 	bool is_dual_dsi;
 };
 
-static const struct regulator_bulk_data nt36532_supplies[] = {
+static const struct regulator_bulk_data csot_supplies[] = {
 	{ .supply = "vddio" }, /* 1.8v */
 };
 
@@ -76,17 +88,17 @@ static int nt36532_prepare(struct drm_panel *panel)
 	struct nt36532 *ctx = to_nt36532(panel);
 	int ret;
 
-	ret = regulator_bulk_enable(ARRAY_SIZE(nt36532_supplies),
+	ret = regulator_bulk_enable(ctx->panel_info->num_supplies,
 				    ctx->supplies);
 	if (ret < 0)
 		return ret;
 
-	nt36532_reset(ctx);
+	ctx->panel_info->reset(ctx);
 
 	ret = ctx->panel_info->init_sequence(ctx);
 	if (ret < 0) {
 		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-		regulator_bulk_disable(ARRAY_SIZE(nt36532_supplies),
+		regulator_bulk_disable(ctx->panel_info->num_supplies,
 				       ctx->supplies);
 		return ret;
 	}
@@ -113,28 +125,71 @@ static int nt36532_unprepare(struct drm_panel *panel)
 	struct device *dev = &ctx->dsi[0]->dev;
 	int ret;
 
-	ret = nt36532_off(ctx);
+	ret = ctx->panel_info->off(ctx);
 	if (ret < 0)
 		dev_err(dev, "Failed to un-initialize panel: %d\n", ret);
 
 	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-	regulator_bulk_disable(ARRAY_SIZE(nt36532_supplies), ctx->supplies);
+	regulator_bulk_disable(ctx->panel_info->num_supplies, ctx->supplies);
 
 	return 0;
 }
 
+static unsigned int nt36532_get_refresh(struct nt36532 *ctx)
+{
+	if (ctx->connector && ctx->connector->state &&
+	    ctx->connector->state->crtc && ctx->connector->state->crtc->state)
+		return drm_mode_vrefresh(&ctx->connector->state->crtc->state->mode);
+
+	return 120;
+}
+
 static int nt36532_get_modes(struct drm_panel *panel,
 			     struct drm_connector *connector)
 {
 	struct nt36532 *ctx = to_nt36532(panel);
 	const struct panel_info *panel_info = ctx->panel_info;
+	unsigned int i;
+	int count = 0;
+
+	ctx->connector = connector;
+
+	for (i = 0; i < panel_info->num_modes; i++) {
+		struct drm_display_mode *mode;
+
+		mode = drm_mode_duplicate(connector->dev,
+					  &panel_info->modes[i]);
+		if (!mode)
+			return count ? count : -ENOMEM;
+
+		if (!i)
+			mode->type |= DRM_MODE_TYPE_PREFERRED;
+		drm_mode_set_name(mode);
+		drm_mode_probed_add(connector, mode);
+		count++;
+	}
+
+	if (panel_info->modes[0].width_mm)
+		connector->display_info.width_mm = panel_info->modes[0].width_mm;
+	if (panel_info->modes[0].height_mm)
+		connector->display_info.height_mm = panel_info->modes[0].height_mm;
 
-	return drm_connector_helper_get_modes_fixed(connector,
-						    &panel_info->display_mode);
+	return count;
+}
+
+static int nt36532_enable(struct drm_panel *panel)
+{
+	struct nt36532 *ctx = to_nt36532(panel);
+
+	if (!ctx->panel_info->enable)
+		return 0;
+
+	return ctx->panel_info->enable(ctx);
 }
 
 static const struct drm_panel_funcs nt36532_panel_funcs = {
 	.prepare = nt36532_prepare,
+	.enable = nt36532_enable,
 	.unprepare = nt36532_unprepare,
 	.get_modes = nt36532_get_modes,
 };
@@ -302,6 +357,10 @@ static const struct drm_display_mode csot_display_mode = {
 	.height_mm = 177,
 };
 
+static const struct drm_display_mode csot_modes[] = {
+	csot_display_mode,
+};
+
 static const struct drm_dsc_config csot_dsc_cfg = {
 	.dsc_version_major = 1,
 	.dsc_version_minor = 2,
@@ -330,22 +389,23 @@ static int nt36532_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
-	ret = devm_regulator_bulk_get_const(&dsi->dev,
-					    ARRAY_SIZE(nt36532_supplies),
-					    nt36532_supplies, &ctx->supplies);
+	ctx->panel_info = of_device_get_match_data(dev);
+	panel_info = ctx->panel_info;
+	if (!panel_info)
+		return -ENODEV;
+
+	ret = devm_regulator_bulk_get_const(dev, panel_info->num_supplies,
+					    panel_info->supplies,
+					    &ctx->supplies);
 	if (ret < 0)
 		return ret;
 
-	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
+	ctx->reset_gpio = devm_gpiod_get(dev, "reset",
+					 panel_info->reset_gpio_flags);
 	if (IS_ERR(ctx->reset_gpio))
 		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
 				     "Failed to get reset-gpios\n");
 
-	ctx->panel_info = of_device_get_match_data(dev);
-	panel_info = ctx->panel_info;
-	if (!panel_info)
-		return -ENODEV;
-
 	ctx->dsc = *panel_info->dsc_cfg;
 
 	if (panel_info->is_dual_dsi) {
@@ -400,19 +460,389 @@ static int nt36532_probe(struct mipi_dsi_device *dsi)
 	return 0;
 }
 
+static int pipa_init_sequence(struct nt36532 *ctx)
+{
+	struct mipi_dsi_device *dsi = to_primary_dsi(ctx);
+	struct drm_dsc_picture_parameter_set pps;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x27);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xd0, 0x31);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xd1, 0x20);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xd2, 0x38);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xde, 0x43);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xdf, 0x02);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x23);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_NOP, 0x80);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SOFT_RESET, 0x84);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x05, 0x2d);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x06, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x11, 0x03);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x12, 0x2a);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x15, 0xd0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x16, 0x16);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_DISPLAY_ON, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_PARTIAL_ROWS, 0xff);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_PARTIAL_COLUMNS, 0xfe);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x32, 0xfd);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_SCROLL_AREA, 0xfb);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_TEAR_OFF, 0xf8);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_TEAR_ON, 0xf5);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_ADDRESS_MODE, 0xf3);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_SCROLL_START, 0xf2);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_EXIT_IDLE_MODE, 0xf2);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_ENTER_IDLE_MODE, 0xf2);
+
+	mipi_dsi_dcs_set_pixel_format_multi(&dsi_ctx, 0xef);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x3b, 0xec);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_3D_CONTROL, 0xe9);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_GET_3D_CONTROL, 0xe5);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_VSYNC_TIMING, 0xe5);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x41, 0xe5);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_COLUMN_ADDRESS, 0x13);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_GET_SCANLINE, 0xff);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x46, 0xf4);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x47, 0xe7);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x48, 0xda);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x49, 0xcd);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4a, 0xc0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4b, 0xb3);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4c, 0xb1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4d, 0xb1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4e, 0xb1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4f, 0x95);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x50, 0x79);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_DISPLAY_BRIGHTNESS, 0x5c);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_GET_DISPLAY_BRIGHTNESS, 0x58);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_WRITE_CONTROL_DISPLAY, 0x58);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_GET_CONTROL_DISPLAY, 0x58);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_PAGE_ADDRESS, 0x0e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x58, 0xff);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x59, 0xfb);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5a, 0xf7);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5b, 0xf3);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5c, 0xef);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5d, 0xe3);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5e, 0xd8);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x5f, 0xd6);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x60, 0xd6);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x61, 0xd6);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x62, 0xc8);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x63, 0xb7);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x64, 0xaa);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x65, 0xa8);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x66, 0xa8);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x67, 0xa8);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x20);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x17, 0x02);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x32, 0x72);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x22);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9f, 0x57);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb0, 0x1f, 0x1f, 0x1f, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb1, 0x4d, 0x4d, 0x4d, 0x4d);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb2, 0x1e, 0x1e, 0x1e, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb3, 0x6c, 0x6c, 0x6c, 0x6c);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb4, 0x1f, 0x1f, 0x1f, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb5, 0x44, 0x44, 0x44, 0x44);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb8, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb9, 0x6e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xba, 0x6e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xbb, 0x6e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xbe, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xbf, 0x6e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc1, 0x6e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc3, 0x6e);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x23);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xba, 0x7a, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xbb, 0x77, 0x60);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x24);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1c, 0x80);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x92, 0x45, 0x00, 0xc0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xdb, 0x33);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x25);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_GET_ERROR_COUNT_ON_DSI, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x23, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x24, 0x16);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_COLUMN_ADDRESS, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_PAGE_ADDRESS, 0x16);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x42, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc5, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf6, 0x02);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf7, 0x48);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x26);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x04, 0x75);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x19, 0x10, 0x12, 0x12, 0x12);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1a, 0xc5, 0xa3, 0xa3, 0xa3);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1b, 0x0f, 0x11, 0x11, 0x11);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1c, 0xe8, 0xc6, 0xc6, 0xc6);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1e, 0x45);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1f, 0x45);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x2a, 0x10, 0x12, 0x12, 0x12);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x2b, 0xc0, 0x9e, 0x9e, 0x9e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x2f, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x30, 0x45);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x32, 0x45);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x33, 0x22);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x34, 0x92);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x35, 0x78);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x36, 0x96);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x37, 0x78);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x38, 0x06);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x3a, 0x45);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_VSYNC_TIMING, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x41, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x42, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x45, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x46, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x48, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x4a, 0x47);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x84, 0x16, 0x16, 0x16);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x85, 0x26, 0x26, 0x26);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x8b, 0xaa);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x99, 0x26, 0x26, 0x26, 0x26);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9a, 0xb6, 0xb6, 0xb6, 0xb6);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9b, 0x25, 0x25, 0x25, 0x25);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9c, 0xd4, 0xd4, 0xd4, 0xd4);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9d, 0x26, 0x26, 0x26, 0x26);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x9e, 0xac, 0xac, 0xac, 0xac);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x27);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x01, 0xc1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x07, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x08, 0x3c, 0x0d);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x0a, 0xeb, 0x40);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x0c, 0x4b, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x0e, 0xeb, 0x40);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x10, 0x4b, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x14, 0x11);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x76, 0xf0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x77, 0x02);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x79, 0x29);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x7e, 0x4e);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x80, 0xc9, 0x0c);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x81, 0x3d, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x82, 0xcb, 0xc0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x84, 0x92, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x85, 0x36, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x86, 0xcb, 0xc0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x88, 0x92, 0x00);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x2a);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x14, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1e, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x1f, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xa3, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc5, 0x09);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc6, 0x16);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x10);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb3, 0x40);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb2, 0x91);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x90, 0x03);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x91,
+				     0x89, 0x28, 0x00, 0x14, 0xd2, 0x00, 0x01, 0xf4,
+				     0x01, 0xab, 0x00, 0x06, 0x05, 0x7a, 0x06, 0x1a);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x92, 0x10, 0xf0);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x35, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x3b, 0x03, 0xd8, 0x1a, 0x0a, 0x0a, 0x00);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x51, 0x0f, 0xff);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x53, 0x24);
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 70);
+
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 40);
+
+	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
+	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
+	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
+	mipi_dsi_msleep(&dsi_ctx, 120);
+
+	return dsi_ctx.accum_err;
+}
+
+static int pipa_enable(struct nt36532 *ctx)
+{
+	struct mipi_dsi_device *dsi = to_primary_dsi(ctx);
+	struct drm_dsc_picture_parameter_set pps;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
+	unsigned int refresh = nt36532_get_refresh(ctx);
+
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
+	mipi_dsi_usleep_range(&dsi_ctx, 10000, 10100);
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x10);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
+	if (refresh == 90) {
+		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb3, 0x80);
+		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb2, 0x00);
+	} else {
+		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb3, 0x40);
+		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb2, 0x91);
+	}
+	if (dsi_ctx.accum_err)
+		return dsi_ctx.accum_err;
+
+	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
+	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
+	mipi_dsi_msleep(&dsi_ctx, 28);
+
+	return dsi_ctx.accum_err;
+}
+
+static void pipa_reset(struct nt36532 *ctx)
+{
+	msleep(120);
+
+	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
+	usleep_range(12000, 13000);
+	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	usleep_range(12000, 13000);
+	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
+	usleep_range(12000, 13000);
+	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	usleep_range(12000, 13000);
+	msleep(120);
+}
+
+static int pipa_off(struct nt36532 *ctx)
+{
+	struct mipi_dsi_device *dsi = to_primary_dsi(ctx);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
+
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 20);
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 120);
+
+	return dsi_ctx.accum_err;
+}
+
+/*
+ * The Xiaomi Pad 6 panel uses a constant compressed link clock
+ * (167.838720 MHz). 60 Hz extends the vertical front porch; 90 Hz extends
+ * the horizontal front porch and changes the panel scan sync registers.
+ * Horizontal timing covers both DSI links and the two DSC slices.
+ */
+static const struct drm_display_mode pipa_modes[] = {
+	{
+		.clock = 785246,
+		.hdisplay = 1800,
+		.hsync_start = 1800 + 200,
+		.hsync_end = 1800 + 200 + 4,
+		.htotal = 1800 + 200 + 4 + 92,
+		.vdisplay = 2880,
+		.vsync_start = 2880 + 26,
+		.vsync_end = 2880 + 26 + 2,
+		.vtotal = 2880 + 26 + 2 + 214,
+		.width_mm = 148,
+		.height_mm = 237,
+		.type = DRM_MODE_TYPE_DRIVER,
+	},
+	{
+		.clock = 785246,
+		.hdisplay = 1800,
+		.hsync_start = 1800 + 200,
+		.hsync_end = 1800 + 200 + 4,
+		.htotal = 1800 + 200 + 4 + 92,
+		.vdisplay = 2880,
+		.vsync_start = 2880 + 3148,
+		.vsync_end = 2880 + 3148 + 2,
+		.vtotal = 2880 + 3148 + 2 + 214,
+		.width_mm = 148,
+		.height_mm = 237,
+		.type = DRM_MODE_TYPE_DRIVER,
+	},
+	{
+		.clock = 673042,
+		.hdisplay = 1800,
+		.hsync_start = 1800 + 498,
+		.hsync_end = 1800 + 498 + 4,
+		.htotal = 1800 + 498 + 4 + 92,
+		.vdisplay = 2880,
+		.vsync_start = 2880 + 26,
+		.vsync_end = 2880 + 26 + 2,
+		.vtotal = 2880 + 26 + 2 + 214,
+		.width_mm = 148,
+		.height_mm = 237,
+		.type = DRM_MODE_TYPE_DRIVER,
+	},
+};
+
+static const struct drm_dsc_config pipa_dsc_cfg = {
+	.dsc_version_major = 1,
+	.dsc_version_minor = 1,
+	.slice_height = 20,
+	.slice_width = 450,
+	.slice_count = 2,
+	.bits_per_component = 8,
+	.bits_per_pixel = 8 << 4,
+	.block_pred_enable = true,
+};
+
+static const struct regulator_bulk_data pipa_supplies[] = {
+	{ .supply = "vddio" },
+	{ .supply = "dvddbuck" },
+	{ .supply = "dvddldo" },
+};
+
+static const struct panel_info pipa_panel_info = {
+	.lanes = 4,
+	.format = MIPI_DSI_FMT_RGB888,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_CLOCK_NON_CONTINUOUS |
+		      MIPI_DSI_MODE_LPM | MIPI_DSI_MODE_DSC_ALL_SLICES_IN_PKT,
+	.modes = pipa_modes,
+	.num_modes = ARRAY_SIZE(pipa_modes),
+	.dsc_cfg = &pipa_dsc_cfg,
+	.supplies = pipa_supplies,
+	.num_supplies = ARRAY_SIZE(pipa_supplies),
+	.reset_gpio_flags = GPIOD_OUT_HIGH,
+	.reset = pipa_reset,
+	.init_sequence = pipa_init_sequence,
+	.enable = pipa_enable,
+	.off = pipa_off,
+	.is_dual_dsi = true,
+};
+
 static const struct panel_info csot_panel_info = {
 	.lanes = 4,
 	.format = MIPI_DSI_FMT_RGB888,
 	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_CLOCK_NON_CONTINUOUS |
 		      MIPI_DSI_MODE_LPM | MIPI_DSI_MODE_DSC_ALL_SLICES_IN_PKT,
-	.display_mode = csot_display_mode,
+	.modes = csot_modes,
+	.num_modes = ARRAY_SIZE(csot_modes),
 	.dsc_cfg = &csot_dsc_cfg,
+	.supplies = csot_supplies,
+	.num_supplies = ARRAY_SIZE(csot_supplies),
+	.reset_gpio_flags = GPIOD_OUT_LOW,
+	.reset = nt36532_reset,
 	.init_sequence = csot_init_sequence,
+	.off = nt36532_off,
 	.is_dual_dsi = true,
 };
 
 static const struct of_device_id nt36532_of_match[] = {
 	{ .compatible = "csot,ppc100hb1-1", .data = &csot_panel_info },
+	{ .compatible = "xiaomi,pipa-nt36532", .data = &pipa_panel_info },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, nt36532_of_match);
-- 
2.98.0

