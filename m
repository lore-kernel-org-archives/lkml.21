Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861897;
	b=psemQYL1HDZWd425j46M1AZAxcCHz4+V5fOf89IQlcIOxhe2OPHEnne60HCALI2Tyebk
	 +6TPqIo4wr2EsbU4j6o6CVL34scXcy4Mhfrk5ahCF6Gbo0GMjb1knqHelpr6awXEeNpuU
	 8xEvtH3NhF3O+M8GTtB4jhihq5QTg+njR0Bx6Sdd3Ph651uUvqPf+/eyTLUg+P9AY46cR
	 2XRaO9qxSYoHJpTCGn9ng1dqIkADmO/FtVBTAJnCPeR7MjR20HUnEmuOoEKtyR54mYLxU
	 kzO5c9ogVKGNe0WuNtK93evjortLBQaueEe4kHiQ3431II2I9IAvbJIcSBcBN3DsbrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pTU5jkIlxNwGAy3y7f2sTwxktZTakjcu2NjOi8v/30=;
	b=FYrK4gqCiorapuLue8yCmClM766HqNWaqKkn3EV2EMbh4uDTAnQaDb+iblMbiTwc90Zs
	 RRJ2vU+qtE5iuLmYm2QCGOchi/3C/GnAmKMz80p4r/y+UYLSA01bjNPuRdnxQy1SX2+VE
	 kf9FQ4U1jNUw+8nHYZzvBQ2s9BeYKtlTDHvaWvtS4FwibaYSs7Lx3+WWsx1oKVxtlgEAU
	 LRR3NCzukMuDpAihdLynHoIaL73/IMX0Md5asRr0DKyinxMqOWA5wnv0PTeujF1VrIop4
	 z62yHvLNzYLQEyqIRm1VNLimyZHtLXZ7Orm7xg4XUcGO7pmqvFV60LLr1wQIGAM+aSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qBPOO/JF";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E9F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBPOO/JF
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so30708635e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861895; x=1798466695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7pTU5jkIlxNwGAy3y7f2sTwxktZTakjcu2NjOi8v/30=;
        b=qBPOO/JFn0cNWMvHu5ZaAuQO1E478gm49ZFveOiWayvbIlGNohJbSu+Fhy/txNiE21
         /qgCLR+ouWH5HJx6k+zlKcpWqmj9VPp5IKHBBjxtaoKNMg96Y58+jITydgi6fmis/FnI
         hXRS+/FcVbslbqZkVumK1HIgcA7cP5GakTjfwCOdMqa/AMLInsKdnGoDesBGSAOWCrkS
         0wKb/YXs3Hw09Ge3bPp8Cu3aOU0E0ovXMSgEvRFAA/NvqF0kmnmcmv1wHe1qjDuIcdRU
         TMYLMt5mnxgpZSkLeY1wQ3PgcrPfBjjxvWuq9VqMSdnK5b96sH67vGNM3Py0zI6MAuPK
         hP0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861895; x=1798466695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7pTU5jkIlxNwGAy3y7f2sTwxktZTakjcu2NjOi8v/30=;
        b=0Wb7Jdnfmkbxex6pqbZShKHUGISXF/OZa7wci+WvdcVNdGW68O2rVEcyVT9wZLkuUa
         Y0/kjQDlMDAi7JgwZZMoczVnGs2PjdChjze09uBAuZRoiunnCIJ0DtL7C4SJWDLFDI+B
         KV8HnB06oBtIAVUFtW6lmwo+YTS6qWqaFFDsdh8H+0G0hZHwxReSSmCnYliFi9B5Ri49
         MYLHXtUMKhaPrssWBp/ZE8E45CPRaVKb3JkEr4ryTc5j3w4MrrIngJFnifUL3tctRgqj
         8Zk4K+M0WLEC9uKIsI9PHp9Y2U6VoK+sqc1LNrVhSeVJUYy5LASG2jb13os/d4v5DjPW
         s1Rg==
X-Forwarded-Encrypted: i=1; AL+hErE3rRUuOZoHQ+MzHsYPfDzW7C1APMBA9x8ISMeDrhXef79zKmhOgu2gvLYCif3/CoOEaaog2tBPWZsugHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs9fF0zy7/BEiuuTdyorJgKCIkNr3tv8Trad5OzzR+wv73Et5q
	nFO2fXnY/NW0MkavksUq8ceOWov1mwToGDc820nMyr7/nouTTF7bJcaFjMXqnA==
X-Gm-Gg: AZFdTZdguWCbMG0Tw04h0dTp2GZyIKBybFy//6x6D+xgtZ53Rc0jCnsOI8kTh1HfP/C
	1RbQ+LMZ24lAeXMMmPxSn1lKqIcP3Dame3DvlyslYOXTDnv6tHvzZ5BsXjOdnW0dU3Rk68qRJjh
	MSUWmN8xajtBbyXXRedCwdPGzn5FUMgHy8v1bCEc4MbH1SE3YIIxHNoKWByU8aY6xguZ2SEcWJz
	kJxKcHFouxrSj6ySixK5d0rvtbJsN1LDmMJRXDtPhyxVvARbszVqnapyWusEv+NYBnZLWzO4mpk
	csR1DOypjoN7AF7JvtZJScpaLCVB48ZtXAaJ2QQ47T4m59vboPb9fPhPRhUxkOq0jn3sB6C4KS5
	aal5YIx5rBp//9GsVmhg0lfxULV99Og7/LrwOIKmcgSBna2btkbBrMP0cCLVZbVHKGlMlhKrlSJ
	zxYj3Yqfo3kYTGBqnxNW3+ja3/txzYxFMJ6n4aLfgvZUQhc0QdTVnZh58aY++VTmlqw800KV6Hu
	65804CRFArmN98H0HKKj86ECLvC7GJTkQb7D7jlNKMKq63QWOMValot52KrVDpaa3Ufx8ZRpX39
	aXW7e27ZJNKA3gWFxv5U2YUsMK2giVmZ55ti+pVrVb4HoZCKUJwtRcewulpo0oZvkJZdJz7cmkr
	3QUNPufWEIA==
X-Received: by 2002:a05:600c:3b20:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdc1d2f0d9mr63875355e9.32.1797861894602;
        Mon, 21 Dec 2026 06:04:54 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm217501895e9.14.2026.12.21.06.04.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:04:53 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Icenowy Zheng <icenowy@aosc.io>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Douglas Anderson <dianders@chromium.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] drm/panel: feixin-k101-im2ba02: Use _multi variants
Date: Mon, 21 Dec 2026 16:04:37 +0200
Message-ID: <20261221140439.916486-3-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221140439.916486-1-michail.tatas@gmail.com>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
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

Convert the mipi_dsi_* calls to their mipi_dsi_*_multi variants, as
listed in the DRM todo. In unprepare, still try to enter sleep mode if
setting the display off fails, as before.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 .../gpu/drm/panel/panel-feixin-k101-im2ba02.c | 43 +++++++++----------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
index ff92cecf65ed..982e1e391e67 100644
--- a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
+++ b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
@@ -304,7 +304,7 @@ static const struct k101_im2ba02_init_cmd timed_cmds[] = {
 static int k101_im2ba02_prepare(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
-	struct mipi_dsi_device *dsi = ctx->dsi;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 	unsigned int i;
 	int ret;
 
@@ -326,11 +326,12 @@ static int k101_im2ba02_prepare(struct drm_panel *panel)
 	for (i = 0; i < ARRAY_SIZE(k101_im2ba02_init_cmds); i++) {
 		const struct k101_im2ba02_init_cmd *cmd = &k101_im2ba02_init_cmds[i];
 
-		ret = mipi_dsi_dcs_write_buffer(dsi, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
-		if (ret < 0)
-			goto powerdown;
+		mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
 	}
 
+	if (dsi_ctx.accum_err)
+		goto powerdown;
+
 	return 0;
 
 powerdown:
@@ -338,45 +339,43 @@ static int k101_im2ba02_prepare(struct drm_panel *panel)
 	msleep(50);
 	regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
 
-	return ret;
+	return dsi_ctx.accum_err;
 }
 
 static int k101_im2ba02_enable(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
 	const struct k101_im2ba02_init_cmd *cmd = &timed_cmds[1];
-	int ret;
-
-	msleep(150);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 
-	ret = mipi_dsi_dcs_set_display_on(ctx->dsi);
-	if (ret < 0)
-		return ret;
+	mipi_dsi_msleep(&dsi_ctx, 150);
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 50);
+	mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
 
-	msleep(50);
-
-	return mipi_dsi_dcs_write_buffer(ctx->dsi, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
+	return dsi_ctx.accum_err;
 }
 
 static int k101_im2ba02_disable(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	return mipi_dsi_dcs_set_display_off(ctx->dsi);
+	return dsi_ctx.accum_err;
 }
 
 static int k101_im2ba02_unprepare(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
-	int ret;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 
-	ret = mipi_dsi_dcs_set_display_off(ctx->dsi);
-	if (ret < 0)
-		dev_err(panel->dev, "failed to set display off: %d\n", ret);
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	ret = mipi_dsi_dcs_enter_sleep_mode(ctx->dsi);
-	if (ret < 0)
-		dev_err(panel->dev, "failed to enter sleep mode: %d\n", ret);
+	/* Attempt to enter sleep mode even if display off failed. */
+	dsi_ctx.accum_err = 0;
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
 	msleep(200);
 
-- 
2.43.0

