Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517358;
	b=2YdCqqKrSKTxwTixBiZl7wdacY5pf0IsBFbMMt0N45bQHyRBtgx8dhnuXJIx3D4IdNvN
	 CNZg3zNMwZ7yD3IVfJGjjQMTOwDFn4wSy4oZONM9Ue+gj4mkhCNugMnxIGicqVS/4Ocj3
	 fJzp+CsHSL034X1pQsC7Yn9ArCD3iaRrdtVMoozd1/Y38oJuRj6aCuIo2cs8j4l2OAXWA
	 Yz9WEe8rkoKe1tDZQwuhGdjc62iSZoZrR5AmyAcq6eIt1cGO7CcyUfdOnol4Nhl2d8A56
	 EN0CDpap45H2fcJi6N26BiqOt5ogPsAKfWDtgNtOOHh7g4CprvrYugWOozB9FFfBfYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517358;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=b4SL4lCGYHBNshmGu22t4ipVjc8P7oy/hyPRz/RHoBQ=;
	b=C0XGIdhaBJ+jPs27VxK5EY8Ro58Yk1g+nygDGOVJbHK/V5mnegyGYHXxodfvd3EICCR7
	 QdE0eYQxvsakbw5nitjvdh95HZTQcKXI2OedoBVcNyHQ0yeJcSwgCfY6w6DQ65dcxl7JT
	 cfZ6VGz3bRe1ZCqgCZujMXButThCKvsn3epZGUBqWCbay4hC/ZTkYd0alhnlgZQG8ReE2
	 DU0cUypjE6EWC9kHoNxtRxJzGCa39hSmaggAjNMq/XXToUzPtOemK3Vc2/Dam74Wdm7fi
	 MYWIZewzhw7xPfBdGatJsEg8Imhp1SJA8ou1bHDJbH2FViHvIRzSKAMyqaBEfSjsNMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IGH2hPn+;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 344CA606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 344CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IGH2hPn+
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3D307C072A7;
	Thu, 17 Dec 2026 14:22:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A19A5604ED;
	Thu, 17 Dec 2026 14:22:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A4AA3103C1249;
	Thu, 17 Dec 2026 15:22:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517353; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=b4SL4lCGYHBNshmGu22t4ipVjc8P7oy/hyPRz/RHoBQ=;
	b=IGH2hPn+npjKQ+w7ULJZ6iqIg8yGUDLTmthWBm6IbyI0p5Ys3LCgKm6AazkYSgBFVIG1B5
	/mkAYtH4MXeLVhbpfrZQUTqxs4C6dR8+i+YztQicnY52GdSOYrjzCXYxtXetyn8ba7uCK8
	TpUBhQPUfgHiakNevod1fcypRJ+WCdjKETR6CV23AjTRfCtNrijXDtJYKlYhqQKLgMaIZZ
	fean8u8DQooiyIWhjxQxhut1wNgq164M81/Hj8VTAh7DyaJl8rzRsh2oOzTCrgBhKgUmt9
	8DLcUN2Qi5tef6veBr76pDD/bznCsAy7ygmaxhDC8tVcEHW9LrzOX4pM3frKWQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:27 +0100
Subject: [PATCH 08/23] drm/bridge: imx93-pdfc: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-8-ef065e26b301@bootlin.com>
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
returned bridge. Switch to of_drm_get_bridge_by_endpoint(), which allows
avoiding the short window where the returned bridge is not refcounted.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/imx/imx93-pdfc.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/imx/imx93-pdfc.c b/drivers/gpu/drm/bridge/imx/imx93-pdfc.c
index 2e5019ed951a..880b746be4b0 100644
--- a/drivers/gpu/drm/bridge/imx/imx93-pdfc.c
+++ b/drivers/gpu/drm/bridge/imx/imx93-pdfc.c
@@ -16,7 +16,6 @@
 
 #include <drm/drm_atomic_state_helper.h>
 #include <drm/drm_bridge.h>
-#include <drm/drm_panel.h>
 
 #define IMX93_DISPLAY_MUX_REG		0x60
 #define PARALLEL_DISP_FORMAT		GENMASK(10, 8)
@@ -190,14 +189,14 @@ static int imx93_pdfc_bridge_probe(struct platform_device *pdev)
 					     "failed to query bus-width\n");
 	}
 
-	next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
+	next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
 	if (IS_ERR(next_bridge))
 		return dev_err_probe(dev, PTR_ERR(next_bridge),
 				     "failed to get next bridge\n");
 	pdfc->dev = dev;
 	pdfc->bridge.of_node = dev->of_node;
 	pdfc->bridge.type = DRM_MODE_CONNECTOR_DPI;
-	pdfc->bridge.next_bridge = drm_bridge_get(next_bridge);
+	pdfc->bridge.next_bridge = next_bridge;
 
 	return devm_drm_bridge_add(dev, &pdfc->bridge);
 }

-- 
2.56.1

