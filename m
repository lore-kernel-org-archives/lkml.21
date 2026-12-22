Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922682;
	b=tSeHDntwsVmOuS95bDIZT71LsUDp4pxaqwtrRNQPVWXlSFSPDBoHXqfqkYrNpeU7EbIo
	 u4DTouDb85cBfy/RFWro62CYSpAOCizVTF0G/jtktEsq/jloKTDjCqWNNu+K3bxxpohpa
	 3uvNO/dSgcY8E1uOA3+bSOclC/AKAQU7b0P1RibcRdP0Y84IifPXkP8lDUMDrpT7IW2o/
	 lcl8aDaBkq0H1jvNYz8JlwXBTIrtxr5Z+dVmuVCwWqz7ydjhZx5qsuVoyQRx6XB+hGs3e
	 y0MeZASdtw1SKUNCNAD8G3o9EzC5+lr2db+wZ+9t9g3TJZRG2NyW45Ni9uFM1fN9/aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922682;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xbHg8YaFTRaUsUA2GrrPWXwCw2PwZ6bGt959M6gTLmk=;
	b=yz5inHsr/flnCkNESK4hb31XIRZgVpWmhUP6z7BlATiUgQ2ibMZy/8xGANjraBTNO8lO
	 jSnii2KwSAP3BctzSkm9O0MAd45yqrG8ChThlttFcfuxyB0j73dghSOpBzD86jS6UOlcZ
	 tkCYGu8wVbiX31t2JaqMcnWizMimAGJtZfSFnpLfg8IMSp7cTkF8l67jDTDbNxLG36Sd2
	 LhaOk/pkJb0KnOIftprnAK5PYukHywW6vvwRb9bEP89lVKC5nMhTy+82uAJBhDIjebP9D
	 WrUZ5aVb37WaQZ+fFdnky+chN8FRYewv8J6gh2ykq7NF/3W96he0WuUAyiXEelwyzRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2988606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2988606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 04826002fdd511f19a56ed5b684f684d-20261222
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:253e2192-d89a-4c45-bd96-e5d15e35a04c,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:3e28af0e5fbcb8cf9a93241206cd883a,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:5,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 04826002fdd511f19a56ed5b684f684d-20261222
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1516231689; Tue, 22 Dec 2026 14:57:57 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jerry Han <hanxu5@huaqin.corp-partner.google.com>,
	Douglas Anderson <dianders@chromium.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH 4/4] drm/panel: samsung-s6e63j0x03: Use mipi_dsi_*_multi() functions
Date: Tue, 22 Dec 2026 14:57:21 +0800
Message-Id: <20261222065721.401338-5-yanglinlin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261222065721.401338-1-yanglinlin@kylinos.cn>
References: <20261222065721.401338-1-yanglinlin@kylinos.cn>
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
mipi_dsi_dcs_set_column_address(), mipi_dsi_dcs_set_page_address(),
mipi_dsi_dcs_exit_sleep_mode(), mipi_dsi_dcs_set_display_brightness(),
mipi_dsi_dcs_set_tear_on() and mipi_dsi_dcs_set_display_on() calls
with their _multi variants, as suggested in Documentation/gpu/todo.rst.

The s6e63j0x03_dcs_write_seq() wrapper and its users now take a
mipi_dsi_multi_context instead of the panel context. The gamma table
update in the backlight path uses the same conversion and keeps
skipping the brightness update when a command fails.

In prepare(), initialization errors stop subsequent transfers and
are propagated through the existing power-off cleanup path. In
disable() and enable(), the backlight power state changes are still
skipped when a command fails, matching the previous behavior.

The _multi helpers log command failures, so the per-call error
checks are removed.

Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
 .../gpu/drm/panel/panel-samsung-s6e63j0x03.c  | 198 +++++++-----------
 1 file changed, 74 insertions(+), 124 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e63j0x03.c b/drivers/gpu/drm/panel/panel-samsung-s6e63j0x03.c
index 1f825d995686..56b1119da6db 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e63j0x03.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e63j0x03.c
@@ -116,32 +116,31 @@ static inline struct s6e63j0x03 *panel_to_s6e63j0x03(struct drm_panel *panel)
 	return container_of(panel, struct s6e63j0x03, panel);
 }
 
-static inline ssize_t s6e63j0x03_dcs_write_seq(struct s6e63j0x03 *ctx,
-					const void *seq, size_t len)
+static inline void s6e63j0x03_dcs_write_seq(struct mipi_dsi_multi_context *dsi_ctx,
+					    const void *seq, size_t len)
 {
-	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
-
-	return mipi_dsi_dcs_write_buffer(dsi, seq, len);
+	mipi_dsi_dcs_write_buffer_multi(dsi_ctx, seq, len);
 }
 
-#define s6e63j0x03_dcs_write_seq_static(ctx, seq...)			\
-	({								\
-		static const u8 d[] = { seq };				\
-		s6e63j0x03_dcs_write_seq(ctx, d, ARRAY_SIZE(d));	\
+#define s6e63j0x03_dcs_write_seq_static(dsi_ctx, seq...)			\
+	({									\
+		static const u8 d[] = { seq };					\
+		s6e63j0x03_dcs_write_seq(dsi_ctx, d, ARRAY_SIZE(d));		\
 	})
 
-static inline int s6e63j0x03_enable_lv2_command(struct s6e63j0x03 *ctx)
+static inline void s6e63j0x03_enable_lv2_command(struct mipi_dsi_multi_context *dsi_ctx)
 {
-	return s6e63j0x03_dcs_write_seq_static(ctx, MCS_LEVEL2_KEY, 0x5a, 0x5a);
+	s6e63j0x03_dcs_write_seq_static(dsi_ctx, MCS_LEVEL2_KEY, 0x5a, 0x5a);
 }
 
-static inline int s6e63j0x03_apply_mtp_key(struct s6e63j0x03 *ctx, bool on)
+static inline void s6e63j0x03_apply_mtp_key(struct mipi_dsi_multi_context *dsi_ctx,
+					    bool on)
 {
 	if (on)
-		return s6e63j0x03_dcs_write_seq_static(ctx,
+		s6e63j0x03_dcs_write_seq_static(dsi_ctx,
 				MCS_MTP_KEY, 0x5a, 0x5a);
-
-	return s6e63j0x03_dcs_write_seq_static(ctx, MCS_MTP_KEY, 0xa5, 0xa5);
+	else
+		s6e63j0x03_dcs_write_seq_static(dsi_ctx, MCS_MTP_KEY, 0xa5, 0xa5);
 }
 
 static int s6e63j0x03_power_on(struct s6e63j0x03 *ctx)
@@ -183,20 +182,17 @@ static int s6e63j0x03_update_gamma(struct s6e63j0x03 *ctx,
 					unsigned int brightness)
 {
 	struct backlight_device *bl_dev = ctx->bl_dev;
+	struct mipi_dsi_multi_context dsi_ctx = {
+		.dsi = to_mipi_dsi_device(ctx->dev),
+	};
 	unsigned int index = s6e63j0x03_get_brightness_index(brightness);
-	int ret;
-
-	ret = s6e63j0x03_apply_mtp_key(ctx, true);
-	if (ret < 0)
-		return ret;
 
-	ret = s6e63j0x03_dcs_write_seq(ctx, gamma_tbl[index], GAMMA_CMD_CNT);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_apply_mtp_key(&dsi_ctx, true);
+	s6e63j0x03_dcs_write_seq(&dsi_ctx, gamma_tbl[index], GAMMA_CMD_CNT);
+	s6e63j0x03_apply_mtp_key(&dsi_ctx, false);
 
-	ret = s6e63j0x03_apply_mtp_key(ctx, false);
-	if (ret < 0)
-		return ret;
+	if (dsi_ctx.accum_err)
+		return dsi_ctx.accum_err;
 
 	bl_dev->props.brightness = brightness;
 
@@ -218,22 +214,21 @@ static const struct backlight_ops s6e63j0x03_bl_ops = {
 static int s6e63j0x03_disable(struct drm_panel *panel)
 {
 	struct s6e63j0x03 *ctx = panel_to_s6e63j0x03(panel);
-	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
-	int ret;
+	struct mipi_dsi_multi_context dsi_ctx = {
+		.dsi = to_mipi_dsi_device(ctx->dev),
+	};
 
-	ret = mipi_dsi_dcs_set_display_off(dsi);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
+	if (dsi_ctx.accum_err)
+		return dsi_ctx.accum_err;
 
 	ctx->bl_dev->props.power = BACKLIGHT_POWER_REDUCED;
 
-	ret = mipi_dsi_dcs_enter_sleep_mode(dsi);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
-	msleep(120);
+	mipi_dsi_msleep(&dsi_ctx, 120);
 
-	return 0;
+	return dsi_ctx.accum_err;
 }
 
 static int s6e63j0x03_unprepare(struct drm_panel *panel)
@@ -250,148 +245,103 @@ static int s6e63j0x03_unprepare(struct drm_panel *panel)
 	return 0;
 }
 
-static int s6e63j0x03_panel_init(struct s6e63j0x03 *ctx)
+static void s6e63j0x03_panel_init(struct mipi_dsi_multi_context *dsi_ctx)
 {
-	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
-	int ret;
-
-	ret = s6e63j0x03_enable_lv2_command(ctx);
-	if (ret < 0)
-		return ret;
-
-	ret = s6e63j0x03_apply_mtp_key(ctx, true);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_enable_lv2_command(dsi_ctx);
+	s6e63j0x03_apply_mtp_key(dsi_ctx, true);
 
 	/* set porch adjustment */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xf2, 0x1c, 0x28);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_dcs_write_seq_static(dsi_ctx, 0xf2, 0x1c, 0x28);
 
 	/* set frame freq */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xb5, 0x00, 0x02, 0x00);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_dcs_write_seq_static(dsi_ctx, 0xb5, 0x00, 0x02, 0x00);
 
 	/* set caset, paset */
-	ret = mipi_dsi_dcs_set_column_address(dsi, FIRST_COLUMN,
-		default_mode.hdisplay - 1 + FIRST_COLUMN);
-	if (ret < 0)
-		return ret;
-
-	ret = mipi_dsi_dcs_set_page_address(dsi, 0, default_mode.vdisplay - 1);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_set_column_address_multi(dsi_ctx, FIRST_COLUMN,
+			default_mode.hdisplay - 1 + FIRST_COLUMN);
+	mipi_dsi_dcs_set_page_address_multi(dsi_ctx, 0, default_mode.vdisplay - 1);
 
 	/* set ltps timming 0, 1 */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xf8, 0x08, 0x08, 0x08, 0x17,
-		0x00, 0x2a, 0x02, 0x26, 0x00, 0x00, 0x02, 0x00, 0x00);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_dcs_write_seq_static(dsi_ctx, 0xf8, 0x08, 0x08, 0x08, 0x17,
+			0x00, 0x2a, 0x02, 0x26, 0x00, 0x00, 0x02, 0x00, 0x00);
 
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xf7, 0x02);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_dcs_write_seq_static(dsi_ctx, 0xf7, 0x02);
 
 	/* set param pos te_edge */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xb0, 0x01);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_dcs_write_seq_static(dsi_ctx, 0xb0, 0x01);
 
 	/* set te rising edge */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xe2, 0x0f);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_dcs_write_seq_static(dsi_ctx, 0xe2, 0x0f);
 
 	/* set param pos default */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xb0, 0x00);
-	if (ret < 0)
-		return ret;
-
-	ret = mipi_dsi_dcs_exit_sleep_mode(dsi);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_dcs_write_seq_static(dsi_ctx, 0xb0, 0x00);
 
-	ret = s6e63j0x03_apply_mtp_key(ctx, false);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_exit_sleep_mode_multi(dsi_ctx);
 
-	return 0;
+	s6e63j0x03_apply_mtp_key(dsi_ctx, false);
 }
 
 static int s6e63j0x03_prepare(struct drm_panel *panel)
 {
 	struct s6e63j0x03 *ctx = panel_to_s6e63j0x03(panel);
+	struct mipi_dsi_multi_context dsi_ctx = {
+		.dsi = to_mipi_dsi_device(ctx->dev),
+	};
 	int ret;
 
 	ret = s6e63j0x03_power_on(ctx);
 	if (ret < 0)
 		return ret;
 
-	ret = s6e63j0x03_panel_init(ctx);
-	if (ret < 0)
-		goto err;
+	s6e63j0x03_panel_init(&dsi_ctx);
+
+	if (dsi_ctx.accum_err) {
+		s6e63j0x03_power_off(ctx);
+		return dsi_ctx.accum_err;
+	}
 
 	ctx->bl_dev->props.power = BACKLIGHT_POWER_REDUCED;
 
 	return 0;
-
-err:
-	s6e63j0x03_power_off(ctx);
-	return ret;
 }
 
 static int s6e63j0x03_enable(struct drm_panel *panel)
 {
 	struct s6e63j0x03 *ctx = panel_to_s6e63j0x03(panel);
-	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
-	int ret;
+	struct mipi_dsi_multi_context dsi_ctx = {
+		.dsi = to_mipi_dsi_device(ctx->dev),
+	};
 
 	msleep(120);
 
-	ret = s6e63j0x03_apply_mtp_key(ctx, true);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_apply_mtp_key(&dsi_ctx, true);
 
 	/* set elvss_cond */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx, 0xb1, 0x00, 0x09);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_dcs_write_seq_static(&dsi_ctx, 0xb1, 0x00, 0x09);
 
 	/* set pos */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx,
-		MIPI_DCS_SET_ADDRESS_MODE, 0x40);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_dcs_write_seq_static(&dsi_ctx,
+			MIPI_DCS_SET_ADDRESS_MODE, 0x40);
 
 	/* set default white brightness */
-	ret = mipi_dsi_dcs_set_display_brightness(dsi, 0x00ff);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_set_display_brightness_multi(&dsi_ctx, 0x00ff);
 
 	/* set white ctrl */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx,
-		MIPI_DCS_WRITE_CONTROL_DISPLAY, 0x20);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_dcs_write_seq_static(&dsi_ctx,
+			MIPI_DCS_WRITE_CONTROL_DISPLAY, 0x20);
 
 	/* set acl off */
-	ret = s6e63j0x03_dcs_write_seq_static(ctx,
-		MIPI_DCS_WRITE_POWER_SAVE, 0x00);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_dcs_write_seq_static(&dsi_ctx,
+			MIPI_DCS_WRITE_POWER_SAVE, 0x00);
 
-	ret = mipi_dsi_dcs_set_tear_on(dsi, MIPI_DSI_DCS_TEAR_MODE_VBLANK);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_set_tear_on_multi(&dsi_ctx, MIPI_DSI_DCS_TEAR_MODE_VBLANK);
 
-	ret = s6e63j0x03_apply_mtp_key(ctx, false);
-	if (ret < 0)
-		return ret;
+	s6e63j0x03_apply_mtp_key(&dsi_ctx, false);
 
-	ret = mipi_dsi_dcs_set_display_on(dsi);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
+
+	if (dsi_ctx.accum_err)
+		return dsi_ctx.accum_err;
 
 	ctx->bl_dev->props.power = BACKLIGHT_POWER_ON;
 
-- 
2.25.1

