Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278210;
	b=c9Wz/exnp7iWnp+tPqXOfAiA/E7u4zWndR6lBout6U7E9y7LkwJ3M25Yi4G5N1LHwlVU
	 rDe4FFj5++z5cawMC6NgKB0DoK5ESBQPWgNCq3abLwsNBFH0BHoMMWRV5v1OkAiKjiJee
	 yxjkdJjMq59D4j6mGE1VncZognvTRB8u27AIrpvVxBoaKEL7iP7QncrQP5twMiURBtx5o
	 kN19y1KRuoXZYsNN0dMRCYVBP12JPzGBx29lu1QYz5ZhX9v4HEAK0jhgX5BeAXUPWn5Oc
	 8m++rcG09v1+8/dwhpXUjSkRQA1BSeIws+OObKi+9YoV1SaObYIBihFURdv15uYq1tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ffG6MqHgDeFFgjrsXMnS2TD5BbTH2tp7iXgD557JC7w=;
	b=qp+m1y7+5lNXXomwBR1fvNzKyXbi9z9gzW+o3D+j6kEhiStlPkG+myebyvcAtKzQBo+/
	 DdWW1YWgp1zd9gLlFvTA8/hpLUaEtoYTmRJUOqTIYa1ExgcABuKf6RNUUF3mfhV6p/Z1M
	 gbZwcYMk9zI4rwDJ9X9pXDgHNq235v+YZ853zRaanHJe1aOw4+/C023xkbgESSHDt83Qh
	 YYiWN8YGLrDn+n/IJXdWjoVQfXMyETto8tJxAKKxTetmyYwiX7bFyJITkJ7VQgiRPMM52
	 IhjEAumenAkHOZclTREW920WIiTAPArFPfC7fBP2m5ICQtNOH1flC56tqck+EWmjkbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ITm1emSR;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952AA606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ITm1emSR
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1975059f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278208; x=1797883008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ffG6MqHgDeFFgjrsXMnS2TD5BbTH2tp7iXgD557JC7w=;
        b=ITm1emSRTBg4X4y+mz8slRGnCQ8bXd47+nh7QYkmSYXcFG4qAWBBF8oOTFHLr7/Z6I
         0jzbSgK31anFlbZ0NRCtdd/g2oMoW9+ND5XuWIgDMOPfRfADVKs7rNCW99Sm8cPNZlJG
         LsEfC9CKSU4PlnXwiwhXP2ppg+G1Ne0F1g+1jIL2MLGi/h0KKbGeFDy5GbnmGn67I2Es
         Jx4WgTOPkj7WBqw0RX5OYTGF3yBn32JFS1kxP/So3Nlkf7JAqpaEJF3FHR6rh34crCtU
         E692Os4sMO1lRvNAE5oGuFTOuKZhMXHJ3KiSxZjMjf9XxC+9SoStjenF0a0Nvq4YDwi0
         s1Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278208; x=1797883008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ffG6MqHgDeFFgjrsXMnS2TD5BbTH2tp7iXgD557JC7w=;
        b=aaLgsaBmLUMkys9H0ZCPNW/xtVM6Ig3EBBzrHlugfKy7xqbI0ygazeCnGrbOr9Qa72
         cHCdTh78iPYhZnUq4P01Fy+EcztEMoztC3b/WSwmWBjr1VHvRQoN9poIKvn+PGHXN5Hb
         OqcGhFcm0XGSWOxMyE3kDaHurwOGfH/VEZ+XKTKMWT78wh+2W0ZOdKvTflv2ZjTsSzEP
         Fvs6AapnOHVYGkgrwnyl699XNgrtyPtqAK0rYCTxO7znjWlWK3EInROv3mxV9RkMahC5
         ZPYCKkwtBmmxFOowgmFK6yhmbpT/UqcBv5gg873AGaxNuTMr0uczF0gx2tBbgSEoLXYJ
         mR3w==
X-Forwarded-Encrypted: i=1; AL+hErGRyv5OvPdi9zr/XEQsWS/mOeL+3Q/8kvR7HKux6wV1p99OCpAX6vmU7cXWN89wwFML8F171E1WSv/hMi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5+3qAkKc+8cnzzIL0MbEWbGOQnQJyF7ClSLjfaMfgqDnlwNuO
	GlvU8hYN9CIcUZfOgzdWADtHYuIlJRQz6SM9pAg3W5QykRl3Okle7SBy
X-Gm-Gg: AZFdTZex6nz4CqsA9V1l44olQF4l+eR3MhGiuw4DFF6k/1g8tWBcL9Uw0vRqDAaV4fQ
	XmHXj7fRjaopqUhgv2kT6B2GjcC3L56tu5yrZ7pl2vk+dGzjpuiw9GUz7TppbxWonWL4KWRXvqv
	Y6xkvLdThH9E2FV/sa+2+Ohhmi+E9N+Lz14cObOtzgiDn2QBfVTwL/AvBCnrBVI04EZf85sWNtm
	NDy/9XgIx3JPQ3gAeSfhMIXQEFXOSShivbMRNz8BLjlEBkHPjL2RuGN8UGghOp38pqDqw2gMI0V
	qHbSmZVcSLb1kTwYMlvOcYlfj9BqtcgVjxhBt4FiLrxIX0SF41ML+e4bUipUKu5R/qCIsU3mh+x
	EQZaze/CRnntzVBeLZv6SNXY9G+Zrw5rY4ZF5650oOuM8+ANFCt91gOrEwpUgL55LZ/LBEWVRrj
	TOkGYUCRJsEgMtWQewvAJNGHaplNpZ+nS6yCdxIxPTipLEPSRkmiXxChGA0ceHaxPrRuV9T5m6a
	+XyBBHjjj8otr0eQmupUaqmuesRNSkW3t8kOZrDqkj4LZv6GwHyCMjav6v0nnzL44Uqgtx3XmeS
	mVmM1/KWL0HuKp5JRqOBPXFU3Pg02PJlyfKEDRs1adrr0hcY
X-Received: by 2002:a5d:5d07:0:b0:4a7:ed95:7c95 with SMTP id ffacd0b85a97d-4e4e87544aemr15072208f8f.51.1797278207825;
        Mon, 14 Dec 2026 11:56:47 -0800 (PST)
Received: from jan-arch-laptop.arnes.si ([2001:1470:f4f7:ee:b75b:fac4:a772:292])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90186e9e9sm121084f8f.2.2026.12.14.11.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:56:47 -0800 (PST)
From: Jan Jager <janjager843@gmail.com>
To: Douglas Anderson <dianders@chromium.org>,
	dri-devel@lists.freedesktop.org
Cc: Jan Jager <janjager843@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Signed-off-by: Jan Jager <janjager843@gmail.com>
Date: Mon, 14 Dec 2026 19:56:38 +0000
Message-ID: <20261214195639.112305-1-janjager843@gmail.com>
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

TODO: Transition away from using deprecated MIPI DSI functions.
Remove the mipi_dsi_shutdown_peripherals() and
mipi_dsi_turn_on_peripheral() functions.
Put their bodies inside the _multi() functions.
This removes an unnecessary function call and makes code more readable.

Signed-off-by: Jan Jager <janjager843@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dsi.c | 70 ++++++++--------------------------
 include/drm/drm_mipi_dsi.h     |  2 -
 2 files changed, 16 insertions(+), 56 deletions(-)

diff --git a/drivers/gpu/drm/drm_mipi_dsi.c b/drivers/gpu/drm/drm_mipi_dsi.c
index 3ac1dd5ad..fb9a177ce 100644
--- a/drivers/gpu/drm/drm_mipi_dsi.c
+++ b/drivers/gpu/drm/drm_mipi_dsi.c
@@ -584,51 +584,6 @@ int mipi_dsi_create_packet(struct mipi_dsi_packet *packet,
 EXPORT_SYMBOL(mipi_dsi_create_packet);
 
 /**
- * mipi_dsi_shutdown_peripheral() - sends a Shutdown Peripheral command
- * @dsi: DSI peripheral device
- *
- * This function is deprecated. Use mipi_dsi_shutdown_peripheral_multi()
- * instead.
- *
- * Return: 0 on success or a negative error code on failure.
- */
-int mipi_dsi_shutdown_peripheral(struct mipi_dsi_device *dsi)
-{
-	struct mipi_dsi_msg msg = {
-		.channel = dsi->channel,
-		.type = MIPI_DSI_SHUTDOWN_PERIPHERAL,
-		.tx_buf = (u8 [2]) { 0, 0 },
-		.tx_len = 2,
-	};
-	int ret = mipi_dsi_device_transfer(dsi, &msg);
-
-	return (ret < 0) ? ret : 0;
-}
-EXPORT_SYMBOL(mipi_dsi_shutdown_peripheral);
-
-/**
- * mipi_dsi_turn_on_peripheral() - sends a Turn On Peripheral command
- * @dsi: DSI peripheral device
- *
- * This function is deprecated. Use mipi_dsi_turn_on_peripheral_multi() instead.
- *
- * Return: 0 on success or a negative error code on failure.
- */
-int mipi_dsi_turn_on_peripheral(struct mipi_dsi_device *dsi)
-{
-	struct mipi_dsi_msg msg = {
-		.channel = dsi->channel,
-		.type = MIPI_DSI_TURN_ON_PERIPHERAL,
-		.tx_buf = (u8 [2]) { 0, 0 },
-		.tx_len = 2,
-	};
-	int ret = mipi_dsi_device_transfer(dsi, &msg);
-
-	return (ret < 0) ? ret : 0;
-}
-EXPORT_SYMBOL(mipi_dsi_turn_on_peripheral);
-
-/*
  * mipi_dsi_set_maximum_return_packet_size() - specify the maximum size of
  *    the payload in a long packet transmitted from the peripheral back to the
  *    host processor
@@ -1771,20 +1726,24 @@ EXPORT_SYMBOL(mipi_dsi_dcs_set_tear_on_multi);
 /**
  * mipi_dsi_turn_on_peripheral_multi() - sends a Turn On Peripheral command
  * @ctx: Context for multiple DSI transactions
- *
- * Like mipi_dsi_turn_on_peripheral() but deals with errors in a way that
- * makes it convenient to make several calls in a row.
  */
 void mipi_dsi_turn_on_peripheral_multi(struct mipi_dsi_multi_context *ctx)
 {
 	struct mipi_dsi_device *dsi = ctx->dsi;
 	struct device *dev = &dsi->dev;
+	struct mipi_dsi_msg msg = {
+		.channel = dsi->channel,
+		.type = MIPI_DSI_TURN_ON_PERIPHERAL,
+		.tx_buf = (u8 [2]) { 0, 0 },
+		.tx_len = 2,
+	};
 	int ret;
 
 	if (ctx->accum_err)
 		return;
 
-	ret = mipi_dsi_turn_on_peripheral(dsi);
+	ret = mipi_dsi_device_transfer(dsi, &msg);
+
 	if (ret < 0) {
 		ctx->accum_err = ret;
 		dev_err(dev, "Failed to turn on peripheral: %d\n",
@@ -1986,20 +1945,23 @@ EXPORT_SYMBOL(mipi_dsi_dcs_set_tear_scanline_multi);
 /**
  * mipi_dsi_shutdown_peripheral_multi() - sends a Shutdown Peripheral command
  * @ctx: Context for multiple DSI transactions
- *
- * Like mipi_dsi_shutdown_peripheral() but deals with errors in a way that
- * makes it convenient to make several calls in a row.
  */
 void mipi_dsi_shutdown_peripheral_multi(struct mipi_dsi_multi_context *ctx)
 {
 	struct mipi_dsi_device *dsi = ctx->dsi;
 	struct device *dev = &dsi->dev;
-	int ret;
+	struct mipi_dsi_msg msg = {
+		.channel = dsi->channel,
+		.type = MIPI_DSI_SHUTDOWN_PERIPHERAL,
+		.tx_buf = (u8 [2]) { 0, 0 },
+		.tx_len = 2,
+	};
+	ssize_t ret;
 
 	if (ctx->accum_err)
 		return;
+	ret = mipi_dsi_device_transfer(dsi, &msg);
 
-	ret = mipi_dsi_shutdown_peripheral(dsi);
 	if (ret < 0) {
 		ctx->accum_err = ret;
 		dev_err(dev, "Failed to shutdown peripheral: %d\n",
diff --git a/include/drm/drm_mipi_dsi.h b/include/drm/drm_mipi_dsi.h
index 7ff439672..5f62cdfa9 100644
--- a/include/drm/drm_mipi_dsi.h
+++ b/include/drm/drm_mipi_dsi.h
@@ -272,8 +272,6 @@ struct mipi_dsi_device *of_find_mipi_dsi_device_by_node(struct device_node *np);
 int mipi_dsi_attach(struct mipi_dsi_device *dsi);
 int mipi_dsi_detach(struct mipi_dsi_device *dsi);
 int devm_mipi_dsi_attach(struct device *dev, struct mipi_dsi_device *dsi);
-int mipi_dsi_shutdown_peripheral(struct mipi_dsi_device *dsi);
-int mipi_dsi_turn_on_peripheral(struct mipi_dsi_device *dsi);
 int mipi_dsi_set_maximum_return_packet_size(struct mipi_dsi_device *dsi,
 					    u16 value);
 int mipi_dsi_compression_mode(struct mipi_dsi_device *dsi, bool enable);
-- 
2.56.1

