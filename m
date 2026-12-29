Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562079;
	b=ZnZaprplXSO+/vTtuO+hVeNlDYQMpgyz9xFWbe8Xp7uFpVT9Wty4PhWHrV+vYYdZhG9+
	 x74zUBuHwUwhREFvsNta5TuQcgeLzTksR3vGBd4vjL/aH6epeEPli7KtH4ngXGa1ncUdf
	 TFXWk2I2zTPKfM0QeQo5Xu2IHdz87lottpzAnwdLSoHJtX54anZmFzLJ3QbF+CGksiHvW
	 8XDNzI8N2ah+gPbbALFMES8dP0S4j1rzQD5zzCIkXb50VOhsKTst8s5OOtMnME2EoX3I7
	 e/8NE02jeqS2aO0wRuDReA5TOTmbbc+nj9smUMuA4+DH7FZ5lTAnn47l8+kb5b1+udQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7ZFTokH0AXIj3n6k/W+tsLusxPCN7SmD2soh1yngUJc=;
	b=xbkGpirOtqfy9iyMK+Bo90984fsm3G80/9kO7U+q7Mew01nIEZXBcYLZw7P77KJouY0I
	 22AEEuTNGaXtfdQrbJW2q2IW/iG4TsTFTmoZeg9E4mgG9SvLVwSrom5SrBNHJARC+cXb1
	 cGlftPoKpRx7RrzCNJbrxNnFcLhJa7w4NP8wCjENEAevGBU+DYaqvjtwJmBz/psKZwQwO
	 xxlG40rDzWAEk/vO4bVGczCplEIBpaA/RLjzmQymdH+TUQlovfjrTKWRqQdOnLeF7ykyJ
	 pNc1AduipTwiOEYb8ExmZnJWRpgOfO7qGK1at7IRGRzsltMxooWuGGKUmlfKYsKEnLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NlmeXoIG;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE01606A687
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE01606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NlmeXoIG
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so38118705e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562077; x=1799166877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ZFTokH0AXIj3n6k/W+tsLusxPCN7SmD2soh1yngUJc=;
        b=NlmeXoIGqdiIoSQHGDyNZMNw7N6pTIZXpro4DOySNCyjL1GRP+iPQ8qKdu4pNXVDTA
         D3css3A3ImpnfA16NdeveXKWP0oZ8G6IAut6ApI1knhuRmZL/1F510o3ofDL3JDqUZPP
         9NuarHNAsUM8/+mcp4x2SGKJ3Ur6YkbJIKUck=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562077; x=1799166877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7ZFTokH0AXIj3n6k/W+tsLusxPCN7SmD2soh1yngUJc=;
        b=MoSFYazEnif92vOfjhxufETdkyIdf3nIHcMuuJzErwj8uC452V3gru3ol1gy0LLwNh
         n6h/iUcCHTEM6q7S8u7quj54s24sxJcUzWP40nM91G1SuAc+8vYFeJx8QoeUA+c2QgtH
         KUVC3m3wU4E7N6E/qwt1UGdWZVj/FgqG76n5AjWksGZLQXvvQmq9bri+1PJMIGaioG0r
         nVxj7J0DKO3CFotziywNvcInMJ6lR8iSfsl5Pi0w1uR3x2u4SKCsjSDlNMXi6DCdf0T6
         qD9E6eSP5v/xnP2DjjZN3+TKOPOhZId337x88kB/+AG1uwcsFaAWu40hKGIIOQAynpay
         C9dw==
X-Forwarded-Encrypted: i=1; AL+hErHpVs/jiwnG7P5vU+l8aRaO+POA31b1VNkDDFQxpcxD7IgxJE2NLgt2cWjkk4HUgG673+Z8RpjmCI1FiLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqe71LX5UA3hB2TzytTXMYo7yct0g3UonromWcr+1O46yi9kQM
	zXdefoSFgX6AvwEXiViVXUs663YqL6YakDJHBOqZCqKUOGfiVJjuTci8I9TAlAQZiGg=
X-Gm-Gg: AZFdTZcSS8DJx/cWTw7RfWTNu9OESzrCD1eF6PEQYKyctRFHhNk5sn7cfs31ddP6EsE
	HwuybLruJahZKyuV4bTP5MFcLP4itCf3h/VFH02IbtbgfHZefMSHrey9pmS37txJC8648dSetJi
	Y4TOvk/QwmolfpJKAx1wTO4AaoihheqWuVuO2UHHL8OSazPuTpKmVgIInRRdATMFz6AQcvTeLFf
	Gh2z560l30C4WyXdZVitzerUOiva+qfY+BsfHUPt2AH89wBQNWJlmEpU6ki1hoWYB0qSjIW6dyy
	S7SE+7SjdB9zrIKgSKuOw74i6cgndYfxjCz4N1QLl0Xe6Jtj3z09sONPLE48edKG1erMy5vKVm7
	Sa3VERDosEwo8Z5d0YuWycXJXlIoQBObV15hHgRjll2SGB84rhIt4LIjEkjyMbuhnekuR4SEq4J
	EbMtFrM5y2SsP/0Yrdsq1tTS6IxEefjmTh93cgyl6VDPnf6esGSgBYVl5ALDEq9uhf9uwWCyqKT
	RnpHHeg1mPFYuU8cNqTvi7tJnW+tXkQnx6GLjHqKI1LkE+YqKIJmSk73e9hO3thHHZBqy+33Ah0
	02UkjM2CSlUw96Vyy/FNJYIOk8TOTeDOqFVb3XSNS7xQ0ohQQdu8YLEmNhhrYBvFQ5viZpYiU9D
	XXzdr11pLTSTdu8p/Bxzq0Krw1LXYdf/C1l41W4YHh6GlVEedmlaDi/dbmvQxanvKlLgbY7HrVz
	dHWdymp/5mgXIuyaN78sccU6eBPjYyWzFEEFWYxfWRtnAy
X-Received: by 2002:a05:600c:1990:b0:4bd:cad9:6b39 with SMTP id 5b1f17b1804b1-4bdcf8d76a3mr385321395e9.25.1798562077481;
        Tue, 29 Dec 2026 08:34:37 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:36 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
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
Subject: [RFC PATCH 1/6] drm/lcdif: Enable runtime PM before creating the initial state
Date: Tue, 29 Dec 2026 17:34:08 +0100
Message-ID: <20261229163429.400131-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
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

The hooks called to create the initial state may access the hardware,
which requires runtime PM to be enabled. Enable it before
drm_mode_config_create_initial_state().

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/mxsfb/lcdif_drv.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 2be5a76e936f..8e263e6589e6 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -187,29 +187,34 @@ static int lcdif_load(struct drm_device *drm)
 	drm->mode_config.funcs		= &lcdif_mode_config_funcs;
 	drm->mode_config.helper_private	= &lcdif_mode_config_helpers;
 
+	/* The hardware is accessed when the initial state is created */
+	pm_runtime_enable(drm->dev);
+
 	ret = drm_mode_config_create_initial_state(drm);
 	if (ret)
-		return ret;
+		goto err_pm_disable;
 
 	ret = platform_get_irq(pdev, 0);
 	if (ret < 0)
-		return ret;
+		goto err_pm_disable;
 	lcdif->irq = ret;
 
 	ret = devm_request_irq(drm->dev, lcdif->irq, lcdif_irq_handler, 0,
 			       drm->driver->name, drm);
 	if (ret < 0) {
 		dev_err(drm->dev, "Failed to install IRQ handler\n");
-		return ret;
+		goto err_pm_disable;
 	}
 
 	drm_kms_helper_poll_init(drm);
 
 	drm_helper_hpd_irq_event(drm);
 
-	pm_runtime_enable(drm->dev);
-
 	return 0;
+
+err_pm_disable:
+	pm_runtime_disable(drm->dev);
+	return ret;
 }
 
 static void lcdif_unload(struct drm_device *drm)
-- 
2.43.0

