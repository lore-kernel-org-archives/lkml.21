Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517372;
	b=2I7ca7O2IphDq52/EqyUy6/5NuPWFbqtbk51C2sLR5VImtXItZ2jvMuRrKt1M1j/3HSN
	 wCclFOb4q7nc+CUHNtbtwx2zkMBaVjeMENDP9nz4nt9scrOH5vtJTTkRrPqQuRBuuBMso
	 PVMGQMIz1gEbvdbN7NtpY1MwVUMyai/aeOVpKohqDblgz2POHj+AoTeqPM3uUpVIuRl91
	 biu9Q77KgasMIDa+25+kdBisqLKc85Q8sU55pJEyVSkItkfy7zqkk+pjxsb6qoOsxSF0z
	 jxt8FBGRmH1RvKqHdrcEp97mv6ZW3P/54U3i7YD2nzctd/LkJ8TJ/mKtwov4SRxV4Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517372;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=uXNbOZ4BlqHT3Z7Wn3sMTFhLz3dOVW6jqthVrAGfWa4=;
	b=ib7d/ZLtRmLyDWLXGaOOo8vkfwFsukxFjR3G56HSZc7hAW8DDtJXBgSJfVUfQXs+Ukgx
	 mNKvfVrRcHWyn3IoWhHjSmj43FFluXSUpEKA/IsqJA29whKYEBRu5XbsnqH3/GN2mbjmb
	 2yknyRx7N4TSshNySdQo//9blO0UBnKLN8NuqDhzAeeIc6spgUSwZyf2BL03TBrZGiCNZ
	 mzzxqK9xZR5F/DoMZ4WP90rNvQReGK00BWiD+SbntglCwSryujjsRhB+TwhFPgV9cnRWL
	 wlbzsHGdI5VMjlyFnwyBqtCKuuhH1hWVU21XC4voJ9wgy7BdUmHweJM7izCpiucgxhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="1Fwoa2/a";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC178606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC178606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1Fwoa2/a
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5ACA81A1AFA;
	Thu, 17 Dec 2026 14:22:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 267F0604ED;
	Thu, 17 Dec 2026 14:22:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 02AE5103C110D;
	Thu, 17 Dec 2026 15:22:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517368; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=uXNbOZ4BlqHT3Z7Wn3sMTFhLz3dOVW6jqthVrAGfWa4=;
	b=1Fwoa2/ayTQwNN5eBUtpTfKqS/gJuDxXCHC/vq+6iJfyBAGqKamSwT8BGaw8vl9tKR3eoe
	/QaQvS0uUL1ejd1X3J079zQSS1MbPmU8AmXDhdFd3VqkDcMOcBMpa/HQx+QVGCudlz6L3p
	c7UnP3zBYxexbOPGLIWSGXz+zZXDAjBEozW3L+Hf4fGEowfYxJe5ouevudrp+T4cHrkzz0
	kTkfDBxsjXC20blK6p8F0zzU8OLBcYu9oTHnns5DvK+WSYn1HqJKdj5hFImMvg+8vLFF9R
	WtAyvqXxAUr8+1yf2d7O5KuRb/zrWihcLBnNrPVEdzidYM0dkcrLzQuJ9b3gKw==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:30 +0100
Subject: [PATCH 11/23] drm/bridge: microchip-lvds: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-11-ef065e26b301@bootlin.com>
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
 drivers/gpu/drm/bridge/microchip-lvds.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/bridge/microchip-lvds.c b/drivers/gpu/drm/bridge/microchip-lvds.c
index 8b28dbde1178..69508553440d 100644
--- a/drivers/gpu/drm/bridge/microchip-lvds.c
+++ b/drivers/gpu/drm/bridge/microchip-lvds.c
@@ -58,7 +58,6 @@ struct mchp_lvds {
 	void __iomem *regs;
 	struct clk *pclk;
 	struct drm_bridge bridge;
-	struct drm_bridge *panel_bridge;
 };
 
 static inline struct mchp_lvds *bridge_to_lvds(struct drm_bridge *bridge)
@@ -121,9 +120,7 @@ static int mchp_lvds_attach(struct drm_bridge *bridge,
 			    struct drm_encoder *encoder,
 			    enum drm_bridge_attach_flags flags)
 {
-	struct mchp_lvds *lvds = bridge_to_lvds(bridge);
-
-	return drm_bridge_attach(encoder, lvds->panel_bridge,
+	return drm_bridge_attach(encoder, bridge->next_bridge,
 				 bridge, flags);
 }
 
@@ -199,10 +196,9 @@ static int mchp_lvds_probe(struct platform_device *pdev)
 		return dev_err_probe(lvds->dev, PTR_ERR(lvds->pclk),
 				"could not get pclk_lvds\n");
 
-	lvds->panel_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
-
-	if (IS_ERR(lvds->panel_bridge))
-		return PTR_ERR(lvds->panel_bridge);
+	lvds->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
+	if (IS_ERR(lvds->bridge.next_bridge))
+		return PTR_ERR(lvds->bridge.next_bridge);
 
 	lvds->bridge.of_node = dev->of_node;
 	lvds->bridge.type = DRM_MODE_CONNECTOR_LVDS;

-- 
2.56.1

