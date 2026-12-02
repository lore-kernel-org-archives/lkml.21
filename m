Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207951;
	b=GUSHOIm7FwJv0a5HcULGDmtBaPxvcnOeTbsYQT2257rOKLdFbdX95WsIhHYssbFcFxiW
	 CLDpioJkB7P3XcdV6nd0Dm6FW9d62HxgOBVeYER0uS+md00D9WjYd4uZjZ6PIr3zP/DVH
	 04ZHQ6iDG6465/zK7uj4yligtAVhkg3Q+FYFI1pUTSa3bTylf2rrPj9bEAEuF5OhVdvuy
	 e7WJMoTVPQvq/1F+iTm7r9NXoTVbpFFeaNqMoKJmuLoW62D9eqyrYvqmgIpYCv02Y3d5O
	 ws2Q8vmk/vJiX9mAJH5trIYKA5fhsA4Bj/zdbXhB6gEpMHe6zsfw6riPgLMyvBNBj2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
	b=poGYHqGzHmIi9bZa2QHwqzHQUjJxwbrW4hDzsZtY7hYIOn7TxX2SOvjCJRPKhK+lQaM3
	 iUO4qCbMPVa79Cqf6rx2ENBJOxNdAq7eQFXdb5jtp5nk7qIFaaj2pTcFY92ZVXNAfGTlz
	 mHk5sMfcAxZUuXDo6FBRqBwsHIOBOxLSuMgiOWv2B9ZoRDTbrayqKvF4Mrxx05zlgKoY2
	 cutgOSxhtvjhH+go/tuvhxv0EsxQPHiE4zYbBfWJTr9+Uu0D26PKuwx2NcxSplCVcgJLm
	 DnK3t7ukH3axHCcCTs8Fhtng+NNDsV7JtvG1VqfyyMoFt+U+w6/WR/F856X5JoOqq9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=jU2HNiHQ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC57F606A688
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC57F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=jU2HNiHQ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11544414f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207949; x=1796812749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=jU2HNiHQwJSe/YJjADXBEcarIGHvmBTGpf+FPBCMq+R2bLbEL0du9w97cpUgSLiZmD
         Vgw5NGyvs47C9nL9MTb5ZxYtuTWnZdDBZLRWGPdXRzXrrP259JEeo/fGoVUj/XaJWmY7
         I64eRmAUow8NcVkBc8IuB/f/I/VgltYx/U5PM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207949; x=1796812749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=i2POlJaE+q3d9+yPAR6hB1so+hRSWA91DObZ+2UUP2uktu/AZV8aAiiRWi34ptoU+I
         dGiawsTjAbXNevsfYqxgdEqJKPwqVWGyljUS8K8r6gNF0nJ+g8NZZk97CPzgtZqkwABe
         sOX30w3bF4MV4759yNmSPG8+oHBIwp1j5dgWpKS1hSYYig2A8VpaoQxi6DQcIzxFnmid
         XXbzrDlX8UJr3zom5opDzmrooGVd/jh3m6QdN8LD3UIL/eCvRE1G7NX37DYlmVrSj8K3
         lRf0lEJHNzz5s5UaUDfT/VbtzVVudm59/RxaANl3hXzquzZQrIakq+xccsD0DtIqpuhl
         nctw==
X-Forwarded-Encrypted: i=1; AL+hErGVl68PC8hyT1Q9iS/IcyjNdU27AnNXHTlYrR+pE8NRMlM0MiHi6RIDrM/11a2yMnLUZ7VnaY6EBU6UQ5I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KKqXrWZw6Q5cirJIFd5kfS3qBQsgwbplWoqPvtbEAMvrcHkzN
	8LmQpBXNcV1VgdR6BcfVSVf0JXYE8BDtsuVpTR23NrxzrX2B6tYflXpJ0aS1c1tN1NM=
X-Gm-Gg: AZFdTZcXXaqQM3AaV5u2O06Ul9Te4veGj/8gVMSpkt/9OlAk6oFzijwNgiBfGOSz9UB
	vOVlN3ph7WV7tKGKgr2CmW5w2Yw55hSAwmJBYJwmiEzXc8XK9zmrr29o3oBw41ha8bcXGXRdV7y
	gpLYpe2VDycvr3L1b7wKgftXvRPpVEhYx0btk9hXHo2jia6ZJDaUwT4imSy3qPGbxBvVBhzrnMV
	b+2cnf0N8xm/FqexXkkJe63tM+nEd4+m45Zs4y188dOXMa14nRu93y9yo8EvIx/M9zDQTOI4gig
	8MEZ6we9wi6SneycojzXk3zJjDDi4wiNwSibvpbehCqC3Hwaj6Dy8Z2837FDk570tVWvNfCBVrm
	FMTtPEcHFtFNGI79rnUEmq2RswlI3vPW2RqPbR5YgFz1w/Yi3sXlpz01INIL6C97RZZjr0tbs91
	DLZXYW4TC919ZUW880kRdBLRmC+0f7Wa8xC9MWbFYFGrCCMXhyFZHTyA37MRXCu7FO+A6wju8L7
	MtWt9x0meaBmFD/bV0kC3DjaDVg4atz1SzOyVU0Nje3eNm2Hg/ZjzlcDUXY+886CLERUr65fPwC
	YEdA1GAaHIVw1XMOGf5msXWPYnarYVYf3L6IpkcoRT+uRKhrOa3NB48EOeLSGdUDmA194AtCxcs
	sYButSWXbGcCi/oqlfhPs
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id ffacd0b85a97d-4abad5ac73dmr77139276f8f.4.1796207949129;
        Wed, 02 Dec 2026 02:39:09 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:08 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com,
	simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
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
Subject: [RFC PATCH v2 2/6] drm/mxsfb: Use the bridge connector
Date: Wed,  2 Dec 2026 11:38:50 +0100
Message-ID: <20261202103901.577431-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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
The bridges used with this driver have not been checked one by one
for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.

(no changes since v1)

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

