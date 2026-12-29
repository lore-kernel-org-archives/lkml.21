Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561098;
	b=UwOmDsU0WscUf5K6rfgclX8c/1c1VfdfHPKB8Uiq69sypTIA7qT298R4mw511Y4HDozf
	 u1ahHDR8UDjzbWYE7NoEe2LLRBbk6sfNZWBD19Tv7ZCZwpDBVSbXSCJnNdJTaumtF5lEx
	 nSzbGBbEOyWacpUJ6gpWUUgFmx+rhksvYbi6GLwe2uYn4fH2ISYOwYjnGLajD5Y3WrfqE
	 J2LwKdaK3GvNlYo3yaPON5gdX9arAVfBXWIq1031ZBTIMBIrMyOt3gQf4VvxpGSxvshLR
	 dRttRRbot4JHKMjiPgVRgORNxyaZCmb03bxAADsQ6fwalLEyFy8+mzoJXMKbtl3uilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/1mCv4Cw1pzUwqmpHyjtJw195I3gHjyz1BimZGjrBM=;
	b=RSedAF60LqmxfqGH0NRK4NIH9nh8pwEFZ2AzXSRbQPaxBOAe2fIl3CWwr88EvzLatBio
	 DCTHKZZa65Qt7OVG3jCWneDFN/gQj/Cnz4yLgUQVY2DUKCDr0oUMr6F5HpIbAS7uSYp0R
	 jH12uBZNTg9T1UG+LUoobNh5Tq6EU6tfpVXKzgu/Y3s2+PRJwhXtJt1OQ2Y8eeXJ8GFHK
	 Z4WKoMwbZU6hlASyiFrysLXBbn6P28/2MJ+7Sp2z9IDkBWpUBJ7hlAV+0q8ZJeHQPERtH
	 DRBvsWce5ez42Kx2IyVW2q7UE2Vjsc9xQbG2cXgwbTDWflngsiVGm8jnUUEsPoOuK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=LkUxFyHg;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6FB606A686
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED6FB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=LkUxFyHg
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso2242236f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561096; x=1799165896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/1mCv4Cw1pzUwqmpHyjtJw195I3gHjyz1BimZGjrBM=;
        b=LkUxFyHgEcyHmDPKQBLp+Hi12CyZ+hNSgZK09D3qCbdBQsUev8x+BOVAV3Hmc23Yyg
         YgURWNV9i3PXldJD2dlJqacIzshkvxLkWiFvfPyVwPStoMw7YizcNwO1hlnVRK3KIfel
         3cIzFTXlUje+B2FpDOkanO614CEXTajmTAEio=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561096; x=1799165896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/1mCv4Cw1pzUwqmpHyjtJw195I3gHjyz1BimZGjrBM=;
        b=LxCbLlYReKGRyf4O0KPIXidt9Wkf4/SOFNJB6E+JbXP67pgsIU0uY9TpWowfPNYyf8
         b3PvH/WoRuvA4lausfmVKqgEpphlcRPMr4XYWjw/x3+T2dtjXZRM7rLRxmPHYsOk01Ln
         JfxeCH+d0Hj0tcUqtUaWLF0rWfSNGD8TleUVXRcxRfh1BmNar61E5pNtPBChN/n2Cx8Z
         KsMt96lY9rSD9e7pHKALLmg5Kznl7a3Ct3ihKibk+szdumoq43IPW42GK3/7Dj7pMLQN
         T7ic25fICKx2GxmDkddNwXo87EP3ECaYmaCnI1Ak3Sg1wXnrDsrBZD9BI0DsYS/+8sEz
         +UrQ==
X-Forwarded-Encrypted: i=1; AL+hErEZ8KJmAXtiW2foZhH8ckpCu1utvGGqpX86uDWlzYGHfaILuegICd0TTDHMTr53GrHNy77FdtR1sASTyL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjULKDEryMN5EW+/TTwz5kf9eWvcQaYBDVMhrQ2x4V8FyzUDpg
	hweOLXuny/8SaXqBhpCWDJtlfJ5nAeH+Ua4ETOOV+ARYSLYVVPeqvDTDhimTZfPj9og=
X-Gm-Gg: AZFdTZcpIiOQzmAeRIOLdPLHjyIKRoiYt0Rx77L2reueB5hD6C6cJ/uiImrx3dCjMEZ
	9FMzIleVsyoD1h6Nd5PrlUPoP0Ak4CZ8STI0VhZu9VUewqf3VMf2mx/LXrG2Qtbhl0tXg5MJVqQ
	OA5oV6xRWMKueNGq2N8cQLuclalbWyVrAyrqz2dt8PVHUg+u/KocDEeGF0ibASSVCLMceiWC3q4
	5r3l7IHW5BnmhHc5Nq4rOr4X80KY/xhbmn1cTrB7ig5zO+OMb8O/fjxinyPDMwhIVGrKUIZOeWG
	1udl+sEPg8JvZfuYc3t2FEBFikj8OAmZaJGunIusbblgEbjRTRvgOFe6Hbx+kGZo02sqf6NK4Uf
	ioiKxD/dkVOig9YXug4E2Mju+yUlv+VUExaMHQ0uf6AIQbQeeuUf9SWC0RFm87mAnpHIU4D7Pxn
	cHvrUpfJNZKATAAKedFyjgchLNzrhjYSQmDbFGBqTLg42YwUo4MXZV7glRzwc+FdfaWXVdVREvk
	Ngf0RSwVf0zrrtHnqtoPeQ6k84S/EDdOx0ippjU+YO8sxraDBCY3bs1pbQ0wItbH25ha4rbaNMr
	sS7cAH+UWpb1d0UmnHAWApTtOru7aaHOAvYU8kz8+LHvMJx+AoBkGfC+h6rWoKTrRonWVMHkGWL
	R24pc0fIN0KMfmWfDqgbjs09Vkm9Gx61XHcoVmAUiPCEqrrjnZHS052m3kEwgo1/W2SDP9zt1GT
	UHWMrfkG1Fp2ukWpcsvRzkap275JvvafSAJbc8hnysNRoclg==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr391971865e9.23.1798561096410;
        Tue, 29 Dec 2026 08:18:16 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Vasut <marex@denx.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 2/6] drm/mxsfb: Use the bridge connector
Date: Tue, 29 Dec 2026 17:17:58 +0100
Message-ID: <20261229161806.384921-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
References: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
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

The state readout of a connector is implemented by the bridge
connector helper. Use it, as the LCDIF driver already does, in place
of the connector each bridge creates on its own.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>


---
From reading the code, all the bridges connected to this driver in the
in-tree DTs handle DRM_BRIDGE_ATTACH_NO_CONNECTOR. Only samsung-dsim
with a panel was tested.

Changes in v4:
- Update the note on the bridges used with this driver

 drivers/gpu/drm/mxsfb/Kconfig     |  2 ++
 drivers/gpu/drm/mxsfb/mxsfb_drv.c | 20 ++++++++++----------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/Kconfig b/drivers/gpu/drm/mxsfb/Kconfig
index 31db7a824a93..78e983b71ec0 100644
--- a/drivers/gpu/drm/mxsfb/Kconfig
+++ b/drivers/gpu/drm/mxsfb/Kconfig
@@ -15,6 +15,8 @@ config DRM_MXSFB
 	select DRM_GEM_DMA_HELPER
 	select DRM_PANEL
 	select DRM_PANEL_BRIDGE
+	select DRM_DISPLAY_HELPER
+	select DRM_BRIDGE_CONNECTOR
 	help
 	  Choose this option if you have an LCDIF or eLCDIF LCD controller.
 	  Those devices are found in various i.MX SoC (including i.MX23,
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index 30eefcc5cfdd..43d5590b1829 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -23,6 +23,7 @@
 #include <drm/clients/drm_client_setup.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
+#include <drm/drm_bridge_connector.h>
 #include <drm/drm_connector.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
@@ -118,7 +119,7 @@ static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
 static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 {
 	struct drm_device *drm = mxsfb->drm;
-	struct drm_connector_list_iter iter;
+	struct drm_connector *connector;
 	struct drm_panel *panel;
 	struct drm_bridge *bridge;
 	int ret;
@@ -138,19 +139,18 @@ static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 	if (!bridge)
 		return -ENODEV;
 
-	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL, 0);
+	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL,
+				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret)
 		return dev_err_probe(drm->dev, ret, "Failed to attach bridge\n");
 
-	mxsfb->bridge = bridge;
+	connector = drm_bridge_connector_init(drm, &mxsfb->encoder);
+	if (IS_ERR(connector))
+		return dev_err_probe(drm->dev, PTR_ERR(connector),
+				     "Failed to init bridge connector\n");
 
-	/*
-	 * Get hold of the connector. This is a bit of a hack, until the bridge
-	 * API gives us bus flags and formats.
-	 */
-	drm_connector_list_iter_begin(drm, &iter);
-	mxsfb->connector = drm_connector_list_iter_next(&iter);
-	drm_connector_list_iter_end(&iter);
+	mxsfb->bridge = bridge;
+	mxsfb->connector = connector;
 
 	return 0;
 }
-- 
2.43.0

