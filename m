Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517380;
	b=K2SEn/dGTi0CXt5frAhFc4SCGMfYBoDv3Y0XI1RJl9gvV4EUOjnui2d/6A3wgPI9M9br
	 NTnSOFYpqilvfXiQQ6QYUYjRYt07eyBOlu3e/EU5W9ClOzRpD7e0oxfx1srROOOow99kR
	 lSx2fo793sdKlSSEaiQ32qU50fbYI/kzdQDkSNTor9tZmaxZlWnOvRH6Ppv9OeUkah2aB
	 n4SA8O+O2SMjFLDsyeLQZfq4LkPysOMifDIb6nzdoOQqU1S117lXp5MDby8VRybrVz80U
	 H/U8xcRPjCWgIy4u95tSbOkuvjEcZAhJzMm+shGb5n+wzX8tYJvE6d/Lf0LKm+SpVXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517380;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=8bpr5PQp7vtgEJsgitbkrrycwaj+ciVNNj2a4b6Fl68=;
	b=xkVEWAaLAN/1AkSlR9ihWSZB3E2dht/6vwZClVvA+s8nLFi48FkIa5w0LlUzbN9b9bmG
	 RmIl0Yj6LPp5d5JO7PcP9hRNjw6Dhl+pSCe3MbF/NCZB7vXmLum3TCavfTxfFDSDOHXHk
	 49D8ECaNKNRqhLBZ/3SkhvB/OshopZlUnGbPmW/cI/u5wNHJS1L+irg6VxzJY8tQsrhUo
	 H7l6OLIdKZ0RLFUwUvkPlsKRa1Hqk/K2bK1UXw9JMbnbADvc4zVrjzQGvp01jmKhsx5cx
	 ufuLnjy8BHlwFquM2f5SJcMbtKQ1/Z22nIbUggxOZBVrIzzFG6qm2lW2ZEvCVduVPYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="cjtJ0N/E";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA04606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA04606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cjtJ0N/E
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C6F19C072A5;
	Thu, 17 Dec 2026 14:23:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3917A604ED;
	Thu, 17 Dec 2026 14:22:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D5055103C1249;
	Thu, 17 Dec 2026 15:22:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517372; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8bpr5PQp7vtgEJsgitbkrrycwaj+ciVNNj2a4b6Fl68=;
	b=cjtJ0N/EGjTXT+pJFk7Ou8ckXJmlYveySL61ki61axD9wcCWT8Zb/Vn10LcZIlctDgaKHS
	HL8btdKZzgNQfkivdsy5nvc9c/oY1bzbg9aw/GKyshitmppWzo1M+jI2egy2a0bv73g213
	Bv1DWyYvc9kN1OnFfG/1WyfdfXZPrDB9Poml4plq71p3bYzWR4ApngbnHkiwhJUPaw+dtR
	UERKXRbPNa8S3jx0zWUzhZ9JwybDfQgN+5n6eCv0lkyfEUu3zinIQiHdlrDXfUnD3hOZcO
	PmkSmLUREr0M270CJLla95t29DYU+lRoxtT+ZDlRS4MQA/oknKYI9ZnJ/aKoMQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:31 +0100
Subject: [PATCH 12/23] drm/bridge: nwl-dsi: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-12-ef065e26b301@bootlin.com>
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
returned bridge is put, which can be done simply using a cleanup action
because the bridge pointer is just a local variable.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/nwl-dsi.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/bridge/nwl-dsi.c b/drivers/gpu/drm/bridge/nwl-dsi.c
index f748908d09e0..86171fc3abbf 100644
--- a/drivers/gpu/drm/bridge/nwl-dsi.c
+++ b/drivers/gpu/drm/bridge/nwl-dsi.c
@@ -919,13 +919,13 @@ static int nwl_dsi_bridge_attach(struct drm_bridge *bridge,
 				 enum drm_bridge_attach_flags flags)
 {
 	struct nwl_dsi *dsi = bridge_to_dsi(bridge);
-	struct drm_bridge *panel_bridge;
 
-	panel_bridge = devm_drm_of_get_bridge(dsi->dev, dsi->dev->of_node, 1, 0);
-	if (IS_ERR(panel_bridge))
-		return PTR_ERR(panel_bridge);
+	struct drm_bridge *next_bridge __free(drm_bridge_put) =
+		of_drm_get_bridge_by_endpoint(dsi->dev->of_node, 1, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
 
-	return drm_bridge_attach(encoder, panel_bridge, bridge, flags);
+	return drm_bridge_attach(encoder, next_bridge, bridge, flags);
 }
 
 static u32 *nwl_bridge_atomic_get_input_bus_fmts(struct drm_bridge *bridge,

-- 
2.56.1

