Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924083;
	b=5JMG4Sxyh7JJRkdVAH8LwKhCVATLTkcSOWwg/kZ7vQoatPjfEJWaNY/oyYBHjmYjcv+a
	 tBKuyRKTS8iy9xqB9OwGUUVtqvoS2Uqf/AYTo5NoTdOTCezADbs/VCJOWSewTp64P6Mtx
	 EY0so/2oFAgPAoU0GJRJtWMl6pO/fMl3aEt+RZbZyDlKEjYDlSJ0jzhZ8W3B4B9kOyY2V
	 gxwYlKdt9n4BZJ8wLw0+5vShj1hXLSScln8ptGbGUOM4ZBNg30qs8cu2huFlo7ZUDEQbl
	 PWYdnTpqGJxsxevTLzGsqaSm6kaex2V4ucXm4/7Ve57YTlS7GUdQIze0wQVqkK0EA4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924083;
	h=DMARC-Filter:X-UUID:X-CID-CACHE:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9SXSauxVUIprElt931XG7zg+S0vEoT8pYkYDxKrvU6c=;
	b=EwtFjAbX3bBTYVW2jo6H27nhFIzaceDfhlhhKgU2jhWx83vaDZnglQIQ2lAsVQfzpYEV
	 PxLNWn4aCOiUaC6k1vb0HXWk4+A8+svInf5Ixc73bZORyd7M/7R5SWiGpdVjAeE2txqD1
	 LPuhYJvm0XNR/VmvybBQDheR2PCTovpXf1GOxoZDCDo5wmcZQ17+8H3vdF1ySQ3CW3z2O
	 9OrXDpXDCvjX8UQQhW/XGvfHaJGNtLTTxNNevrBs5QXpgbLE+TslhluT7oSFFHQTp8Wqq
	 GqoA/8KnhptxaezI+YO9h9eJxNAwzq2EcDNteOSmAjBXW8eLORtzL6YxQBLKkXP3OmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5FE606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5FE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 469d2a3cfdd811f19a56ed5b684f684d-20261222
X-CID-CACHE: Type:Local,Time:202612221457+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b8cfcdf1-a6a8-4ad5-b24a-bb04cd3598f4,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:90f11f1f30750e54be3adbbc6e84f45a,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:5,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 469d2a3cfdd811f19a56ed5b684f684d-20261222
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 875563238; Tue, 22 Dec 2026 15:21:16 +0800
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
Subject: [PATCH v2 1/4] drm/panel: innolux-p079zca: Use mipi_dsi_*_multi() functions
Date: Tue, 22 Dec 2026 15:21:04 +0800
Message-Id: <20261222072107.436570-2-yanglinlin@kylinos.cn>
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

Replace the deprecated mipi_dsi_dcs_set_display_off(),
mipi_dsi_dcs_enter_sleep_mode(), mipi_dsi_dcs_exit_sleep_mode() and
mipi_dsi_dcs_set_display_on() calls with their _multi variants, as
suggested in Documentation/gpu/todo.rst.

In prepare(), the first failed DCS command prevents subsequent
transfers and its error is propagated through the existing poweroff
path.

In unprepare(), clear accum_err between commands so that
ENTER_SLEEP_MODE is still attempted if SET_DISPLAY_OFF fails,
preserving the original error handling behavior. The power-off
sequence (GPIO and regulators) now always runs to completion: it
previously returned early when ENTER_SLEEP_MODE failed, which left
the panel powered because drm_panel_unprepare() does not clear
panel->prepared when the callback returns an error.

The _multi helpers log command failures, so the per-call dev_err()
messages are removed.

Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
 drivers/gpu/drm/panel/panel-innolux-p079zca.c | 36 ++++++++-----------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-innolux-p079zca.c b/drivers/gpu/drm/panel/panel-innolux-p079zca.c
index a061d548ff0d..355910f1feb7 100644
--- a/drivers/gpu/drm/panel/panel-innolux-p079zca.c
+++ b/drivers/gpu/drm/panel/panel-innolux-p079zca.c
@@ -54,17 +54,15 @@ static inline struct innolux_panel *to_innolux_panel(struct drm_panel *panel)
 static int innolux_panel_unprepare(struct drm_panel *panel)
 {
 	struct innolux_panel *innolux = to_innolux_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = innolux->link };
 	int err;
 
-	err = mipi_dsi_dcs_set_display_off(innolux->link);
-	if (err < 0)
-		dev_err(panel->dev, "failed to set display off: %d\n", err);
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	err = mipi_dsi_dcs_enter_sleep_mode(innolux->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to enter sleep mode: %d\n", err);
-		return err;
-	}
+	/* ENTER_SLEEP_MODE is still attempted if SET_DISPLAY_OFF fails. */
+	dsi_ctx.accum_err = 0;
+
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
 	if (innolux->desc->sleep_mode_delay)
 		msleep(innolux->desc->sleep_mode_delay);
@@ -85,6 +83,7 @@ static int innolux_panel_unprepare(struct drm_panel *panel)
 static int innolux_panel_prepare(struct drm_panel *panel)
 {
 	struct innolux_panel *innolux = to_innolux_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = innolux->link };
 	int err;
 
 	gpiod_set_value_cansleep(innolux->enable_gpio, 0);
@@ -108,23 +107,18 @@ static int innolux_panel_prepare(struct drm_panel *panel)
 			goto poweroff;
 	}
 
-	err = mipi_dsi_dcs_exit_sleep_mode(innolux->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to exit sleep mode: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
 
 	/* T6: 120ms - 1000ms*/
-	msleep(120);
+	mipi_dsi_msleep(&dsi_ctx, 120);
 
-	err = mipi_dsi_dcs_set_display_on(innolux->link);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set display on: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 
 	/* T7: 5ms */
-	usleep_range(5000, 6000);
+	mipi_dsi_usleep_range(&dsi_ctx, 5000, 6000);
+
+	if (dsi_ctx.accum_err)
+		goto poweroff;
 
 	return 0;
 
@@ -132,7 +126,7 @@ static int innolux_panel_prepare(struct drm_panel *panel)
 	gpiod_set_value_cansleep(innolux->enable_gpio, 0);
 	regulator_bulk_disable(innolux->desc->num_supplies, innolux->supplies);
 
-	return err;
+	return err < 0 ? err : dsi_ctx.accum_err;
 }
 
 static const char * const innolux_p079zca_supply_names[] = {
-- 
2.25.1

