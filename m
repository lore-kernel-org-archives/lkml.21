Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517427;
	b=uCm743lMsOexBwZ91BRqfZil62rVQ+SgrmSNmfKYhd59msS8AMUtmnvfaaKvL/Zao+vs
	 CTFmu2fHKYQOy1/GBbEAUaP1kCqEL8afZi4eO+sL3w0jjQLxUGPDRkxKpk3DTC7OkXbL0
	 dVqdHkEtN/rmdsK1ReBo4YdNTHlZIy7f73gSRO5USo5rAcp70s0cXE3fC6UcBwAXp2Ddg
	 4ivx81YFKzjlwvKSJKqhwtb5VTNE8/TEg7O4pqXZ978RVOd/z9A//ZT5znG2gFrssU+le
	 hV78mcL8LT+IA0l5Ck6nWzzuBaJuM1sAWxzw422G4+Q2m7LKm+JkJuopbjT7piH+yDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517427;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=C3WHhe7U22MS2oeUmigGZDeriGJBVQ8bpm2xib+HxiY=;
	b=DQyKysq7Y4tpuNC7WmrKjpqhJrLhqrrxTO4WZzj9esYeziJWnZ4z+eUgP9S0oBClwtlI
	 NOl+mlDEF5I3Fu4juYDVmy0Kc7WkFV2VR5FzzlfhkjgFyiecGTL3H+fx7L0drC4TxwtAG
	 yQjZK0cdZLm+4RwbhehbGm/sB3ChTh9XOmJ00TAqBdeH2+CCKi5kEAfbMNQJ6H5RinkP6
	 XX6EeUHDwaV9zpD/Aqzr0xefYMe3Vgfgr6ft9H/QnGYPxkmH0yqVFxp5Fai+CNpxNnwrW
	 jnb+BpXnVGSohR8+7LqVK/3YkHXKhvBpUhaoO/x68o8foH0lqWFt/IukSIykh/eIwyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aHKuByCg;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A91D606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A91D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aHKuByCg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F3AE74E419FE;
	Thu, 17 Dec 2026 14:23:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C6897604ED;
	Thu, 17 Dec 2026 14:23:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D66E6103C1167;
	Thu, 17 Dec 2026 15:23:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517423; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=C3WHhe7U22MS2oeUmigGZDeriGJBVQ8bpm2xib+HxiY=;
	b=aHKuByCgaNNLS3AnuTrlH3mVur7rCSPOzcmtXGfHpOZUANxod0c6EGvY8sozyfSAhZZmmo
	STwV5+uphhkH0DJ0H/J4Yfxh9sfQsWi+Kq+rBcpjFDCEt+xD2g0DfLSLz5lfzs3fEZFPQA
	ppjO5qgA+WmLNFvbkNrgM+mxIyZPm1cgY371RlJ4fS0+o68390yfpuDvbc1rhpz8LTXFT8
	ff//ehJhIK6WudjFyEKtXizPkvJuisVt/S29O49F1mNEn2iez5+jhqOR+wTZqEW4PNuHeK
	FOoDYx8lyfriEM4o3e5NV3vnqFlZJViGG/3L+kMllV/6qymRZNIYTVaeLZI5mQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:37 +0100
Subject: [PATCH 18/23] drm/bridge: tc358762: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-18-ef065e26b301@bootlin.com>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Jagan Teki <jagan@amarulasolutions.com>, Liu Ying <victor.liu@nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Manikandan Muralidharan <manikandan.m@microchip.com>, 
 Dharma Balasubiramani <dharma.b@microchip.com>, 
 Hari Prasath Gujulan Elango <hari.prasathge@microchip.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Douglas Anderson <dianders@chromium.org>
Cc: Hui Pu <Hui.Pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

devm_drm_of_get_bridge() is deprecated and does not get a reference to the
returned bridge. Switch to of_drm_get_bridge_by_endpoint() and ensure the
returned bridge is put by using bridge.next_bridge.

This allows to remove the @panel_bridge field, whose name is obsolete
because the panel bridge abstraction is now gone.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/tc358762.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
index 4e9da4bf41d2..746032b6d0f6 100644
--- a/drivers/gpu/drm/bridge/tc358762.c
+++ b/drivers/gpu/drm/bridge/tc358762.c
@@ -96,7 +96,6 @@ struct tc358762 {
 	struct device *dev;
 	struct drm_bridge bridge;
 	struct regulator *regulator;
-	struct drm_bridge *panel_bridge;
 	struct gpio_desc *reset_gpio;
 	bool pre_enabled;
 	int error;
@@ -279,9 +278,7 @@ static int tc358762_attach(struct drm_bridge *bridge,
 			   struct drm_encoder *encoder,
 			   enum drm_bridge_attach_flags flags)
 {
-	struct tc358762 *ctx = bridge_to_tc358762(bridge);
-
-	return drm_bridge_attach(encoder, ctx->panel_bridge,
+	return drm_bridge_attach(encoder, bridge->next_bridge,
 				 bridge, flags);
 }
 
@@ -297,14 +294,14 @@ static const struct drm_bridge_funcs tc358762_bridge_funcs = {
 
 static int tc358762_parse_dt(struct tc358762 *ctx)
 {
-	struct drm_bridge *panel_bridge;
+	struct drm_bridge *next_bridge;
 	struct device *dev = ctx->dev;
 
-	panel_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
-	if (IS_ERR(panel_bridge))
-		return PTR_ERR(panel_bridge);
+	next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
 
-	ctx->panel_bridge = panel_bridge;
+	ctx->bridge.next_bridge = next_bridge;
 
 	/* Reset GPIO is optional */
 	ctx->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW);

-- 
2.56.1

