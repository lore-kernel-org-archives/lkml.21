Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924086;
	b=AcsIwVkkeHJgLkgb/Q9KtMjFbrHkR4cLQV1laWlAgolVyvqRoh8tGfgEPtRimhIG2H4l
	 GbhRT8rgRCAHRZhR1y08aP+3l8O2clWQMcwmmPpq/YWZIFGBJHj3KKtCwgDbbKuOYSrY9
	 KOi2RyiKA17Bn4uDzjV7XstNdMD45i5gqsXEIKk6rieViAk5XDq6c2fOLmL3T/N173GdX
	 jDnVaAokw1RbgWB+9XY5cMIFzJlFU7YKypaDMZbvCHOFWjRyZEpWWpSZHTtNlNDeHfNBy
	 KiickOqP+ddwxfErpN1NraeRZz7WPOjb7d0B4H4+hMs7ANsF8GbsqlEbFZAmb+xFMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924086;
	h=DMARC-Filter:X-UUID:X-CID-CACHE:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mplp1rS/+MpTXwq9UbccCkCnFvisq0cd6L9RPF+wIw0=;
	b=f8N05tNVa13ENJl8eBefycQPevIVNwFIU+5qPXSIfJH4DhE9LNaMwz8zW2LjZP4qOyG8
	 ohycJd82I7vqqqNbmKe5h5dvouU+VNszc5dG3oFhn6gnofUGzWnoj6GTMkK+CB0BFRe0+
	 y0eOM4bdy1cLh9bAr/RItMXsSGLV6IPa6+iqkzYagAjHzrUdKVphtSZadh+UGFoYBYNaK
	 le/i0fXGfHnOoKQXnb9IxK14ABk9J7TezXhM0rQou0OouVwSwoe4HLHHsBZitAY/EzQ5+
	 hsMvvgF8wUpELIPUXVwBSvo9NBH1oksGctTvwj1Yi2DQUoVAnewzyDmc0c6t7FKHjow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64469606A689
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64469606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 487ae3eefdd811f19a56ed5b684f684d-20261222
X-CID-CACHE: Type:Local,Time:202612221457+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:27f27125-4588-4378-9706-a87a04f12aaf,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:fbc4258c6a4a2859a1ac52490dfde20d,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:5,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 487ae3eefdd811f19a56ed5b684f684d-20261222
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2144764587; Tue, 22 Dec 2026 15:21:19 +0800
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
Subject: [PATCH v2 3/4] drm/panel: khadas-ts050: Use mipi_dsi_*_multi() functions
Date: Tue, 22 Dec 2026 15:21:06 +0800
Message-Id: <20261222072107.436570-4-yanglinlin@kylinos.cn>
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

Replace the deprecated mipi_dsi_dcs_write(),
mipi_dsi_dcs_exit_sleep_mode(), mipi_dsi_dcs_set_tear_on() and
mipi_dsi_dcs_set_display_on() calls with their _multi variants, as
suggested in Documentation/gpu/todo.rst.

The fixed init commands use mipi_dsi_dcs_write_seq_multi(). The init
code table loop keeps sending each entry as a single DCS transaction
through mipi_dsi_dcs_write_buffer_multi(); after the first failure
no further commands are issued, matching the previous early error
return. In prepare(), the first failed command stops subsequent
transfers and its error is propagated through the existing poweroff
path.

unprepare() and disable() keep logging DCS errors without returning
them, as before, and still complete their power-off sequence.

Use mipi_dsi_msleep() and mipi_dsi_usleep_range() in prepare() to
skip delays after a failed command.

Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
 drivers/gpu/drm/panel/panel-khadas-ts050.c | 65 +++++++++-------------
 1 file changed, 27 insertions(+), 38 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-khadas-ts050.c b/drivers/gpu/drm/panel/panel-khadas-ts050.c
index 67ca055f06f3..90059633361b 100644
--- a/drivers/gpu/drm/panel/panel-khadas-ts050.c
+++ b/drivers/gpu/drm/panel/panel-khadas-ts050.c
@@ -636,6 +636,7 @@ struct khadas_ts050_panel *to_khadas_ts050_panel(struct drm_panel *panel)
 static int khadas_ts050_panel_prepare(struct drm_panel *panel)
 {
 	struct khadas_ts050_panel *khadas_ts050 = to_khadas_ts050_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = khadas_ts050->link };
 	unsigned int i;
 	int err;
 
@@ -656,51 +657,42 @@ static int khadas_ts050_panel_prepare(struct drm_panel *panel)
 	gpiod_set_value_cansleep(khadas_ts050->reset_gpio, 0);
 
 	/* Select CMD2 page 4 (Undocumented) */
-	mipi_dsi_dcs_write(khadas_ts050->link, 0xff, (u8[]){ 0x05 }, 1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x05);
 
 	/* Reload CMD1: Don't reload default value to register */
-	mipi_dsi_dcs_write(khadas_ts050->link, 0xfb, (u8[]){ 0x01 }, 1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
 
-	mipi_dsi_dcs_write(khadas_ts050->link, 0xc5, (u8[]){ 0x01 }, 1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc5, 0x01);
 
-	msleep(100);
+	mipi_dsi_msleep(&dsi_ctx, 100);
 
 	for (i = 0; i < khadas_ts050->panel_data->len; i++) {
-		err = mipi_dsi_dcs_write(khadas_ts050->link,
-						khadas_ts050->panel_data->init_code[i].cmd,
-						&khadas_ts050->panel_data->init_code[i].data,
-						khadas_ts050->panel_data->init_code[i].size);
-		if (err < 0) {
-			dev_err(panel->dev, "failed write cmds: %d\n", err);
-			goto poweroff;
-		}
-	}
+		const struct khadas_ts050_panel_cmd *cmd =
+			&khadas_ts050->panel_data->init_code[i];
+		u8 buf[1 + sizeof(cmd->data)];
 
-	err = mipi_dsi_dcs_exit_sleep_mode(khadas_ts050->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to exit sleep mode: %d\n", err);
-		goto poweroff;
+		buf[0] = cmd->cmd;
+		memcpy(&buf[1], cmd->data, cmd->size);
+
+		mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, buf, cmd->size + 1);
 	}
 
-	msleep(120);
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
+
+	mipi_dsi_msleep(&dsi_ctx, 120);
 
 	/* Select CMD1 */
-	mipi_dsi_dcs_write(khadas_ts050->link, 0xff, (u8[]){ 0x00 }, 1);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x00);
 
-	err = mipi_dsi_dcs_set_tear_on(khadas_ts050->link,
+	mipi_dsi_dcs_set_tear_on_multi(&dsi_ctx,
 				       MIPI_DSI_DCS_TEAR_MODE_VBLANK);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set tear on: %d\n", err);
-		goto poweroff;
-	}
 
-	err = mipi_dsi_dcs_set_display_on(khadas_ts050->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set display on: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 
-	usleep_range(10000, 11000);
+	mipi_dsi_usleep_range(&dsi_ctx, 10000, 11000);
+
+	if (dsi_ctx.accum_err)
+		goto poweroff;
 
 	return 0;
 
@@ -710,17 +702,16 @@ static int khadas_ts050_panel_prepare(struct drm_panel *panel)
 
 	regulator_disable(khadas_ts050->supply);
 
-	return err;
+	return dsi_ctx.accum_err;
 }
 
 static int khadas_ts050_panel_unprepare(struct drm_panel *panel)
 {
 	struct khadas_ts050_panel *khadas_ts050 = to_khadas_ts050_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = khadas_ts050->link };
 	int err;
 
-	err = mipi_dsi_dcs_enter_sleep_mode(khadas_ts050->link);
-	if (err < 0)
-		dev_err(panel->dev, "failed to enter sleep mode: %d\n", err);
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
 	msleep(150);
 
@@ -737,11 +728,9 @@ static int khadas_ts050_panel_unprepare(struct drm_panel *panel)
 static int khadas_ts050_panel_disable(struct drm_panel *panel)
 {
 	struct khadas_ts050_panel *khadas_ts050 = to_khadas_ts050_panel(panel);
-	int err;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = khadas_ts050->link };
 
-	err = mipi_dsi_dcs_set_display_off(khadas_ts050->link);
-	if (err < 0)
-		dev_err(panel->dev, "failed to set display off: %d\n", err);
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
 	usleep_range(10000, 11000);
 
-- 
2.25.1

