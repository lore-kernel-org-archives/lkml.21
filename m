Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894040;
	b=uft10jgUzKA/mBF+SPJpYatnT/d2Y4+fK/uWWRdiDOqd3ysQKWkL44u/TihGCKwN7+ur
	 FB3Uly2oq3M8AFP34a75hMFJ8FP9RE/WmigPT/Pytc6Cak7F0fDpRKjqqMNHj78Gen1/2
	 LK3X5+1TIMeDBNUfGDMuqEJkI22q6PLvfZjd0gpnplSDIb5NIuB3pgFHMlXfJ3X09RKWG
	 KEL23UogAPCgNRgN2yb6xecqrTLdJyWwXxv37AWG4zqJrVYO+vJc1CRJpjghzAGmyJHnZ
	 LwyC1+FZQ31ZvO0aaET/WDanDe7oX9EL1D2wx0BHLEK7e83GQaXrjka0v6mXy/Md3Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=igIZwyNoJGRJjGxdv4SEbA1WL6rB1+E2LHQ8Z91D5rY=;
	b=YvGFWAY0e/D3JOvyfuxqTW2/zueIlll7ofYqKxW394xZqoEEppxxupIZGNuBqkFMcemI
	 8HY+EPesluGyQxls+iiht0ZGV4t5MZeDuYYuwirsrm2WmMNRsY1cHWJR0t0d07I9mZQPy
	 eq18VAWKnGGZyIokneOuMZGYDp/aMNICTrp5IQN5KMvw6FnFTSF0YzzoPG2DJ0MXWjh2S
	 6cL0cu1Xh9ImxuhPsNgCk50u6IRskua03cmRXl95Q+JJa9V5Nnz86C6giUESyLACsB+iC
	 jCLcptbXmRW9NyaR67EJUSTq84Snpf8fHIxgPR+2ksH8rNxp6LTt90Dh6CEJHvs/8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oAfO/oDg";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1A3606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAfO/oDg
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f743644693so1579505ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894040; x=1798498840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=igIZwyNoJGRJjGxdv4SEbA1WL6rB1+E2LHQ8Z91D5rY=;
        b=oAfO/oDgCNksb3rFVwl6IGrrEmB8S0dQ/Kl63dHUs8qgTF28aZgGioyqc6xogU53s5
         gJi1HO3Ri+ooTTcSiIBnmnHysVZst7QhDh/UJKntNl4FHoTtRcVFcU8XN9jd6WbhihBP
         DLuxo1heb8OJhgf3LK/GzYhJjeOa06DS6dBSZpGOBoiklhs6OjgiguvSwMYdWOiQULxc
         fcyTvYIYXiDKWYvotwU8UfJ+lV++dkRyiqt89KLej5yDqzK676BU4s8qbEfFkmir4hSr
         2Rb6y4zQgb256lzjdpwDwB589qw3JMtiij8++rdl+dRl2u6Do8qktNUIyAKbKDVW/cDc
         V57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894040; x=1798498840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=igIZwyNoJGRJjGxdv4SEbA1WL6rB1+E2LHQ8Z91D5rY=;
        b=Gk6+ZkXzhLYTSaRa2ubOWoz8jxR6r55n99QX0uXfXmPV8628LlAc46l+WBulmWMbPs
         0KhYh4iBcL1sfkrZ/d0q8ATfto7j9nx1friVsplMwmFAumieGUd2WagIdsH+M1V8o+sS
         z6BmF6I+n/pDgY4ikvHeqLyxH0mizpnie9bj0LhFVf1ISEmJDTqAwCi9asf2QZtHvOBg
         BbUbsQsIROE3RuOg+JU2e96tJD+b4RjoEOmsE3nGt0mqNlqDxzNaM2pB0YA7UnfjMC5B
         zUvOxr1TpsiPIRjA4i9pA/T3XkGRSCMhYZt8xZIhSziwx47hAlLWNmJx/yz2ZVOCQBqA
         EnFg==
X-Forwarded-Encrypted: i=1; AL+hErEo1ZlYM2+CgVRyER49z4Dum5h8WmYl2EZbrO6kH+aDozGtK4Mj6eldifNUgCTlKoZ4STZoYTu1AKC/S2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgVXy7gB+hTUcYGK5lwx+X1iJgZYrcvgfpPR8Wv0eumbhkI2DI
	4S0Oaj8l6pnVRUGlRXDuEEdM9pcCKn92OXUzi+23OzGtMinQxQspRX7w
X-Gm-Gg: AZFdTZeckYgJ1oBZ0DAMaIWMyny96LvTD2N92zhnNxAErOTXKWpU5L45zpar7btzq15
	pN/PF+RWYJxKA/JBqy73SjwXMRjCWexLtkHVWlCcT/JRwAC/CFuAccj3bwBUowKnA8MUZAiL7af
	RHC2EjGNKBsPsBPitrXKMCMBjnoq1oXmYRxH0sHyKQA8AQ2Oyt9/ZsHP9wZFcY+6ZtnYeMZKVft
	xhMBjGeWLUwiAsRa24YId0tWRpaXIHGpCl3ornz9HEKis/hRfIn7PrMCvvdTEOoUmD3qUaavLhM
	FE2MWEwj8++sIq+AAqp+2mnElbGDdktS+XfRgln4leagv6zo6yhWz/IKEVbeazJ1O4LbxyCDtp9
	9M/JxsU7EIPGXZnBO6EPC9SEqVPvUOqVoZkbDHg0Pk2F5Ofgf+YmOOgZQy+0/PGnKqf8C1fFNF0
	xr0ENcnscO1UV0dsiE1TaOCkFBpJLrFbrxcF1zFJXfxIpttd1O7NLcuP1pin7aVleA53O6wIJLw
	eSPSyRmrQoSyxxruoEtL+D2aNLzVPH4NnI+mZdExloIXWDdZ9ife29opgEExn5TRFLES2vasZi6
	mRMEh2wiaE7ZLZD5MpPJmWXyGfG6zaeWIgjGYbvO9WA5wdkMpSblHI+aJJOf40GawzePqyn/z0L
	IIWTE31gaFHMHOPLxUx4jZkyJX8sSvn+5Vbi6EYg5JLMrI6NpgZaJBAiSgDX4xTSo5rSEEP9MpK
	FrtNFdNNpaH0fvaFVsOp/5TB4G+RERxPHvwl/LowWEofuUIDGX7m3+8zhkMA7i3pawrQnbTMnoF
	m8UsU/A6btjareazhCpFIhiEvoS
X-Received: by 2002:a17:903:2391:b0:2f7:6c4b:e07b with SMTP id d9443c01a7336-2f77237335dmr325955ad.52.1797894038211;
        Mon, 21 Dec 2026 15:00:38 -0800 (PST)
Received: from dev-linux (aipl-202-179-69-146.static.ankhnet.net. [202.179.69.146])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19d09asm54927945ad.7.2026.12.21.15.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:00:37 -0800 (PST)
From: Aarav Maloo <aaravmaloo06@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	Thierry Reding <treding@nvidia.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Aarav Maloo <aaravmaloo06@gmail.com>
Subject: [PATCH] drm/panel: sharp-lq101r1sx01: Transition to mipi_dsi_*_multi() functions
Date: Tue, 22 Dec 2026 04:30:22 +0530
Message-ID: <20261221230022.561-1-aaravmaloo06@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Convert the Sharp LQ101R1SX01 panel driver from deprecated MIPI DSI
helpers to the mipi_dsi_*_multi() variants as described in
Documentation/gpu/todo.rst. Errors are now logged by the core MIPI DSI
helpers, simplifying error handling across the write, split-setup,
prepare, and unprepare paths.

In sharp_panel_unprepare(), reset dsi_ctx.accum_err before entering
sleep mode and keep the unconditional msleep(120) so power-down
continues even if display-off fails, matching previous behavior.

Compile-tested only (arm64, W=1).

Signed-off-by: Aarav Maloo <aaravmaloo06@gmail.com>
---
 .../gpu/drm/panel/panel-sharp-lq101r1sx01.c   | 120 +++++-------------
 1 file changed, 33 insertions(+), 87 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-sharp-lq101r1sx01.c b/drivers/gpu/drm/panel/panel-sharp-lq101r1sx01.c
index d159b0e4f..9b4f56104 100644
--- a/drivers/gpu/drm/panel/panel-sharp-lq101r1sx01.c
+++ b/drivers/gpu/drm/panel/panel-sharp-lq101r1sx01.c
@@ -42,28 +42,14 @@ static void sharp_wait_frames(struct sharp_panel *sharp, unsigned int frames)
 	msleep(1000 / (refresh / frames));
 }
 
-static int sharp_panel_write(struct sharp_panel *sharp, u16 offset, u8 value)
+static void sharp_panel_write(struct mipi_dsi_multi_context *dsi_ctx,
+			      u16 offset, u8 value)
 {
 	u8 payload[3] = { offset >> 8, offset & 0xff, value };
-	struct mipi_dsi_device *dsi = sharp->link1;
-	ssize_t err;
-
-	err = mipi_dsi_generic_write(dsi, payload, sizeof(payload));
-	if (err < 0) {
-		dev_err(&dsi->dev, "failed to write %02x to %04x: %zd\n",
-			value, offset, err);
-		return err;
-	}
-
-	err = mipi_dsi_dcs_nop(dsi);
-	if (err < 0) {
-		dev_err(&dsi->dev, "failed to send DCS nop: %zd\n", err);
-		return err;
-	}
 
-	usleep_range(10, 20);
-
-	return 0;
+	mipi_dsi_generic_write_multi(dsi_ctx, payload, sizeof(payload));
+	mipi_dsi_dcs_nop_multi(dsi_ctx);
+	mipi_dsi_usleep_range(dsi_ctx, 10, 20);
 }
 
 static __maybe_unused int sharp_panel_read(struct sharp_panel *sharp,
@@ -85,17 +71,15 @@ static __maybe_unused int sharp_panel_read(struct sharp_panel *sharp,
 static int sharp_panel_unprepare(struct drm_panel *panel)
 {
 	struct sharp_panel *sharp = to_sharp_panel(panel);
-	int err;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = sharp->link1 };
 
 	sharp_wait_frames(sharp, 4);
 
-	err = mipi_dsi_dcs_set_display_off(sharp->link1);
-	if (err < 0)
-		dev_err(panel->dev, "failed to set display off: %d\n", err);
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	err = mipi_dsi_dcs_enter_sleep_mode(sharp->link1);
-	if (err < 0)
-		dev_err(panel->dev, "failed to enter sleep mode: %d\n", err);
+	/* Reset error to continue power-down even if display off failed */
+	dsi_ctx.accum_err = 0;
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
 	msleep(120);
 
@@ -104,43 +88,30 @@ static int sharp_panel_unprepare(struct drm_panel *panel)
 	return 0;
 }
 
-static int sharp_setup_symmetrical_split(struct mipi_dsi_device *left,
-					 struct mipi_dsi_device *right,
-					 const struct drm_display_mode *mode)
+static void sharp_setup_symmetrical_split(struct mipi_dsi_multi_context *dsi_ctx,
+					  struct mipi_dsi_device *right,
+					  const struct drm_display_mode *mode)
 {
-	int err;
+	struct mipi_dsi_multi_context right_ctx = { .dsi = right };
 
-	err = mipi_dsi_dcs_set_column_address(left, 0, mode->hdisplay / 2 - 1);
-	if (err < 0) {
-		dev_err(&left->dev, "failed to set column address: %d\n", err);
-		return err;
-	}
+	mipi_dsi_dcs_set_column_address_multi(dsi_ctx, 0,
+					      mode->hdisplay / 2 - 1);
+	mipi_dsi_dcs_set_page_address_multi(dsi_ctx, 0, mode->vdisplay - 1);
 
-	err = mipi_dsi_dcs_set_page_address(left, 0, mode->vdisplay - 1);
-	if (err < 0) {
-		dev_err(&left->dev, "failed to set page address: %d\n", err);
-		return err;
-	}
+	if (dsi_ctx->accum_err)
+		return;
 
-	err = mipi_dsi_dcs_set_column_address(right, mode->hdisplay / 2,
+	mipi_dsi_dcs_set_column_address_multi(&right_ctx, mode->hdisplay / 2,
 					      mode->hdisplay - 1);
-	if (err < 0) {
-		dev_err(&right->dev, "failed to set column address: %d\n", err);
-		return err;
-	}
-
-	err = mipi_dsi_dcs_set_page_address(right, 0, mode->vdisplay - 1);
-	if (err < 0) {
-		dev_err(&right->dev, "failed to set page address: %d\n", err);
-		return err;
-	}
+	mipi_dsi_dcs_set_page_address_multi(&right_ctx, 0, mode->vdisplay - 1);
 
-	return 0;
+	dsi_ctx->accum_err = right_ctx.accum_err;
 }
 
 static int sharp_panel_prepare(struct drm_panel *panel)
 {
 	struct sharp_panel *sharp = to_sharp_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = sharp->link1 };
 	u8 format = MIPI_DCS_PIXEL_FMT_24BIT;
 	int err;
 
@@ -156,11 +127,7 @@ static int sharp_panel_prepare(struct drm_panel *panel)
 	 */
 	msleep(150);
 
-	err = mipi_dsi_dcs_exit_sleep_mode(sharp->link1);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to exit sleep mode: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
 
 	/*
 	 * The MIPI DCS specification mandates this delay only between the
@@ -172,24 +139,12 @@ static int sharp_panel_prepare(struct drm_panel *panel)
 	*/
 
 	/* set left-right mode */
-	err = sharp_panel_write(sharp, 0x1000, 0x2a);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set left-right mode: %d\n", err);
-		goto poweroff;
-	}
+	sharp_panel_write(&dsi_ctx, 0x1000, 0x2a);
 
 	/* enable command mode */
-	err = sharp_panel_write(sharp, 0x1001, 0x01);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to enable command mode: %d\n", err);
-		goto poweroff;
-	}
+	sharp_panel_write(&dsi_ctx, 0x1001, 0x01);
 
-	err = mipi_dsi_dcs_set_pixel_format(sharp->link1, format);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set pixel format: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_set_pixel_format_multi(&dsi_ctx, format);
 
 	/*
 	 * TODO: The device supports both left-right and even-odd split
@@ -198,28 +153,19 @@ static int sharp_panel_prepare(struct drm_panel *panel)
 	 * put in place to communicate the configuration back to the DSI host
 	 * controller.
 	 */
-	err = sharp_setup_symmetrical_split(sharp->link1, sharp->link2,
-					    sharp->mode);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set up symmetrical split: %d\n",
-			err);
-		goto poweroff;
-	}
+	sharp_setup_symmetrical_split(&dsi_ctx, sharp->link2, sharp->mode);
 
-	err = mipi_dsi_dcs_set_display_on(sharp->link1);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set display on: %d\n", err);
-		goto poweroff;
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
+
+	if (dsi_ctx.accum_err) {
+		regulator_disable(sharp->supply);
+		return dsi_ctx.accum_err;
 	}
 
 	/* wait for 6 frames before continuing */
 	sharp_wait_frames(sharp, 6);
 
 	return 0;
-
-poweroff:
-	regulator_disable(sharp->supply);
-	return err;
 }
 
 static const struct drm_display_mode default_mode = {
-- 
2.56.1

