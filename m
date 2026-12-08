Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743385;
	b=NRsuPUOz2KzIJ1cNQFb7dsE1OsguvmT/qdh6/ZCcjeLu8zQOLyh4FLB2kpwegIaracZ9
	 xY1W1huoNweMFI98j5A1WF3kL/tV9JQesdF719x3Q5f0Fcqvp6KyalRy1PT+fqfT9Zz/s
	 gpLcwBU/KC0PnMbjsoDiRe1rgbs1WYFtHqIEFoJGVzj8fpoPIBD9CK0/PKdkdBLSV0a4O
	 gDH49i/jPAmA+oNlzgBnoMt1lMy56IJ/NoGZyWs+HAykjUPVhL43iq+KF4MasmIHWv/qx
	 PhV5BH76HJ8COz+z0ZHoZvZchXIroxHMKPfQbh/aQSzVqEfce41v6sSjhhUV4Sp4QEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743385;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=qBNRVuNJMv26CNk5pCxuaSNF9qnUItx3TFN45epSG8g=;
	b=L/Hf3KjFflIMKkViquRmsUTvBRfJZs70UF0CyizzCdPGmvxrKMk2ibg//nAaas5WHzBv
	 6Wb4nNQhS80RBtRp2uEI3v6wfIYg7z0h1JR0e/VZC1X0/aq5tPveIqavp1pU6w2+lxcpr
	 B05KiX6UdOImX7iLrrzEyxabzn+r6FezPHlg6wTuD+QWv9qKTYAEFyb3jRYsHaX9PrqZX
	 562Rib3soXYkVOUwxITQWqgbSifkzSWjrFxrUwqmaFyKDfTiBCsqzvtqjOpjw0BQ9TRRV
	 buVBfA8xIsHwF6iOAmT2pzyQG+DxXZWaW39MZeyCRbBCXrdGMRs2xjO2AYvZSjI2B2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Nt15WnvA;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE0260A383C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE0260A383C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Nt15WnvA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 608121A19CE;
	Tue,  8 Dec 2026 15:23:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2F48560259;
	Tue,  8 Dec 2026 15:23:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3F96A11EA162F;
	Tue, 08 Dec 2026 16:23:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796743382; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qBNRVuNJMv26CNk5pCxuaSNF9qnUItx3TFN45epSG8g=;
	b=Nt15WnvAoXaxoRPTQO/x0C3IDWjZ7E0ZVJzu03T431wBg8gxyqLgPLajSPJiPXHCLXqIZz
	kCddHlY5hCHTpWlrWe4mm8RYeG2riqb7dDyrySvz3L8QANAMVlFNILnoyfzqdW6w8FXvzD
	8U5ccWVb6hHgdd3Cl3f0oV5//cSGDIGIIjqZ2nqZ/9bKOAqVQN7EJ36nsTJoxpk8PHpOlN
	O03m8Eu0ZkafeaBt96KqiFK03herLBxFkFHHSUtaCbWQIhxsdAaO9HpqOvWP75DSTrBNTR
	kLvTP8Zlw9iZRLBKItCWIPkYL3yRPU1j+BvdBr0nhUdIXUI9cxA236V98YrXSg==
From: Kory Maincent <kory.maincent@bootlin.com>
Date: Tue, 08 Dec 2026 16:22:41 +0100
Subject: [PATCH v4 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
In-Reply-To: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kory Maincent <kory.maincent@bootlin.com>, luca.ceresoli@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Enable support for two-lane configuration which is done by setting the
LANSEL_SW_EN and LANSEL_SW bits in the Pad Control register.

Configure the number of DSI data lanes from the data-lanes property of
the remote (DSI host side) endpoint.  This property takes priority over
the panel descriptor value, which is now only used as a fallback.

Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
---

Changes in v4:
- Prefer the data-lanes property of the remote endpoint over the panel
  descriptor value.
---
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
index 0854c4cf7ebd7..f0fa2f995bbdc 100644
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
@@ -2612,6 +2612,16 @@ static void ili9881c_send_cmd_data(struct mipi_dsi_multi_context *mctx, u8 cmd,
 	mipi_dsi_dcs_write_buffer_multi(mctx, buf, sizeof(buf));
 }
 
+static void ili9881c_set_lanes_cfg(struct mipi_dsi_multi_context *mctx)
+{
+	if (mctx->dsi->lanes != 2)
+		return;
+
+	ili9881c_switch_page(mctx, 1);
+
+	ili9881c_send_cmd_data(mctx, 0xB7, 0x3);
+}
+
 static int ili9881c_prepare(struct drm_panel *panel)
 {
 	struct ili9881c *ctx = panel_to_ili9881c(panel);
@@ -2652,6 +2662,8 @@ static int ili9881c_prepare(struct drm_panel *panel)
 					       instr->arg.cmd.data);
 	}
 
+	ili9881c_set_lanes_cfg(&mctx);
+
 	ili9881c_switch_page(&mctx, 0);
 
 	if (ctx->address_mode)
@@ -3012,14 +3024,20 @@ static int ili9881c_dsi_probe(struct mipi_dsi_device *dsi)
 	if (ret)
 		return ret;
 
+	dsi->mode_flags = ctx->desc->mode_flags;
+	dsi->format = MIPI_DSI_FMT_RGB888;
+	ret = drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2, 4);
+	if (ret < 0 || ret == 3) {
+		dev_info(&dsi->dev, "No or wrong devicetree lanes number\n");
+		dsi->lanes = ctx->desc->lanes;
+	} else {
+		dsi->lanes = ret;
+	}
+
 	ret = devm_drm_panel_add(&dsi->dev, &ctx->panel);
 	if (ret)
 		return ret;
 
-	dsi->mode_flags = ctx->desc->mode_flags;
-	dsi->format = MIPI_DSI_FMT_RGB888;
-	dsi->lanes = ctx->desc->lanes;
-
 	return devm_mipi_dsi_attach(&dsi->dev, dsi);
 }
 

-- 
2.43.0

