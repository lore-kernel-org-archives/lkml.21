Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924085;
	b=a0unyCk/++GglH2a2cB17P8EQ1GksSeWjBphPtoGBtKbN2j7wAFdtnD9RLPcfJrDHf9n
	 4BQEEPgBJpDVft/clHZ3zwn/emRKmwLOgNsTWTF+lWh7VOfRUvFkmeqs7S3VKnKkGZojY
	 PwNXhBp1FqViShGXE1yI4mXdUZYKBucdufMV4ZT6c3WEsVCGcaLdQdYUmbbmgvOrqvW/T
	 BwXs3U9M1OvEQXVoAwUGPDsb7n7tQTR2//5FaDcDAZM7LH5GY70gBfsy8SQExA5LudbvU
	 TatAOG1gp/p4ubmHSjZhjfhXh3c+mbQuQmgAUDHKMK4PnJRk71TVzmXJov4CqEJy97Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924085;
	h=DMARC-Filter:X-UUID:X-CID-CACHE:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pzepToam8fhxGE41EpBCTibQjp2xcySHMtzt3nRmLfQ=;
	b=mtevcfUMHeahPwak2heuBenqmk4/YODb2mCJ2bFKjwbswxMoI+WkXR3VcRfX0i2yXYxf
	 Mt5TmVKcbfoffgRpL5DZ+7kgkUUCgnWwzlJatArubAVSpZMkrYmuS0kkmxRGnO9fZd3CM
	 q1gFF6310dVgqXIhcFJZGJ76klViA3JP4DlkgTJzcBsWRmH4L0RvIBfiavgJ7GHLNjA5s
	 TOScLkLKtkxR3MTe0s+ZFj3HWW2mb0vRLnpEQLaJAN3kGi+R+/2wPXA5bCyWKhB7+xIJ2
	 W7chXSOACJg2VZ2YP4gdGvDekcbARNbp6lw9mSfDI1L7tWHdxvinMPpN68aR3+hPgTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAAF606A33F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAAF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 4761646afdd811f19a56ed5b684f684d-20261222
X-CID-CACHE: Type:Local,Time:202612221457+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1ab395eb-4264-4cf1-ad9a-08230a8c7181,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:afd47e9ae93133833d4f3881e8c6c757,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:5,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4761646afdd811f19a56ed5b684f684d-20261222
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 833178290; Tue, 22 Dec 2026 15:21:17 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Douglas Anderson <dianders@chromium.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH v2 2/4] drm/panel: boe-himax8279d: Use mipi_dsi_*_multi() functions
Date: Tue, 22 Dec 2026 15:21:05 +0800
Message-Id: <20261222072107.436570-3-yanglinlin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261222072107.436570-1-yanglinlin@kylinos.cn>
References: <20261222072107.436570-1-yanglinlin@kylinos.cn>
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

Replace the deprecated mipi_dsi_dcs_write_buffer(),
mipi_dsi_dcs_set_display_off(), mipi_dsi_dcs_enter_sleep_mode(),
mipi_dsi_dcs_exit_sleep_mode() and mipi_dsi_dcs_set_display_on()
calls with their _multi variants, as suggested in
Documentation/gpu/todo.rst.

The send_mipi_cmds() helper now takes a mipi_dsi_multi_context and
issues the init commands through it. In prepare(), the first failed
command stops subsequent transfers and its error is propagated
through the existing poweroff path.

In unprepare(), clear accum_err between commands so that
ENTER_SLEEP_MODE is still attempted if SET_DISPLAY_OFF fails,
preserving the original error handling behavior. The GPIO power-off
still always runs and unprepare() continues to return 0.

The _multi helpers log command failures, so the per-call dev_err()
messages are removed.

Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
 drivers/gpu/drm/panel/panel-boe-himax8279d.c | 80 +++++++-------------
 1 file changed, 28 insertions(+), 52 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-boe-himax8279d.c b/drivers/gpu/drm/panel/panel-boe-himax8279d.c
index 4a8560b4b899..a161f2faa3e9 100644
--- a/drivers/gpu/drm/panel/panel-boe-himax8279d.c
+++ b/drivers/gpu/drm/panel/panel-boe-himax8279d.c
@@ -61,49 +61,38 @@ static void disable_gpios(struct panel_info *pinfo)
 	gpiod_set_value(pinfo->pp18_gpio, 0);
 }
 
-static int send_mipi_cmds(struct drm_panel *panel, const struct panel_cmd *cmds)
+static void send_mipi_cmds(struct mipi_dsi_multi_context *ctx,
+			   struct panel_info *pinfo)
 {
-	struct panel_info *pinfo = to_panel_info(panel);
-	unsigned int i = 0;
-	int err;
+	const struct panel_cmd *cmds = pinfo->desc->on_cmds;
+	unsigned int i;
 
-	for (i = 0; i < pinfo->desc->on_cmds_num; i++) {
-		err = mipi_dsi_dcs_write_buffer(pinfo->link, &cmds[i],
+	for (i = 0; i < pinfo->desc->on_cmds_num; i++)
+		mipi_dsi_dcs_write_buffer_multi(ctx, &cmds[i],
 						sizeof(struct panel_cmd));
-
-		if (err < 0)
-			return err;
-	}
-
-	return 0;
 }
 
 static int boe_panel_disable(struct drm_panel *panel)
 {
 	struct panel_info *pinfo = to_panel_info(panel);
-	int err;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = pinfo->link };
 
-	err = mipi_dsi_dcs_set_display_off(pinfo->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set display off: %d\n", err);
-		return err;
-	}
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	return 0;
+	return dsi_ctx.accum_err;
 }
 
 static int boe_panel_unprepare(struct drm_panel *panel)
 {
 	struct panel_info *pinfo = to_panel_info(panel);
-	int err;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = pinfo->link };
 
-	err = mipi_dsi_dcs_set_display_off(pinfo->link);
-	if (err < 0)
-		dev_err(panel->dev, "failed to set display off: %d\n", err);
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	err = mipi_dsi_dcs_enter_sleep_mode(pinfo->link);
-	if (err < 0)
-		dev_err(panel->dev, "failed to enter sleep mode: %d\n", err);
+	/* ENTER_SLEEP_MODE is still attempted if SET_DISPLAY_OFF fails. */
+	dsi_ctx.accum_err = 0;
+
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
 	/* sleep_mode_delay: 1ms - 2ms */
 	usleep_range(1000, 2000);
@@ -116,7 +105,7 @@ static int boe_panel_unprepare(struct drm_panel *panel)
 static int boe_panel_prepare(struct drm_panel *panel)
 {
 	struct panel_info *pinfo = to_panel_info(panel);
-	int err;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = pinfo->link };
 
 	gpiod_set_value(pinfo->pp18_gpio, 1);
 	/* T1: 5ms - 6ms */
@@ -140,51 +129,38 @@ static int boe_panel_prepare(struct drm_panel *panel)
 	usleep_range(5000, 6000);
 
 	/* send init code */
-	err = send_mipi_cmds(panel, pinfo->desc->on_cmds);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to send DCS Init Code: %d\n", err);
-		goto poweroff;
-	}
+	send_mipi_cmds(&dsi_ctx, pinfo);
 
-	err = mipi_dsi_dcs_exit_sleep_mode(pinfo->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to exit sleep mode: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
 
 	/* T6: 120ms - 121ms */
-	usleep_range(120000, 121000);
+	mipi_dsi_usleep_range(&dsi_ctx, 120000, 121000);
 
-	err = mipi_dsi_dcs_set_display_on(pinfo->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set display on: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 
 	/* T7: 20ms - 21ms */
-	usleep_range(20000, 21000);
+	mipi_dsi_usleep_range(&dsi_ctx, 20000, 21000);
+
+	if (dsi_ctx.accum_err)
+		goto poweroff;
 
 	return 0;
 
 poweroff:
 	disable_gpios(pinfo);
-	return err;
+	return dsi_ctx.accum_err;
 }
 
 static int boe_panel_enable(struct drm_panel *panel)
 {
 	struct panel_info *pinfo = to_panel_info(panel);
-	int ret;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = pinfo->link };
 
 	usleep_range(120000, 121000);
 
-	ret = mipi_dsi_dcs_set_display_on(pinfo->link);
-	if (ret < 0) {
-		dev_err(panel->dev, "failed to set display on: %d\n", ret);
-		return ret;
-	}
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 
-	return 0;
+	return dsi_ctx.accum_err;
 }
 
 static int boe_panel_get_modes(struct drm_panel *panel,
-- 
2.25.1

