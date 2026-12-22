Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970005;
	b=L038qvzAI6+LycVNuF5GOo4205bI0XxuPDaPtZ+Z3ezA81qsgSa9qBjpaEuAb3zRep7+
	 vEJazNn337FT5ZQud4sSGkXu9moLwmfydHudlJNMdQkO2lTvzzO1pJzyCyY+XbDuzcThQ
	 QUEPeGfpbXeRm7Dk0UxJAiFD00j9KsoF6yxkE75wsDSyjXjodvU9a4OXlaLECsYqPFH49
	 Kf0Xiz5aJMS7yHkdaiF5fkjYKFUq0MNpx0JBTtBlEl/PL0ScFZ/XG/murDjsgsWGiMLFw
	 YQvvtoBzRpvK64xfCIo5aim1ZWTngd4E1edKI4bt2TVXaqt5I95H9VxufcKQeHomgFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=a0gxND4NbPNMVOq9peGmt33OYj4Z1C+2mA74UYaZrDw=;
	b=aGKlKw9TtGunURAc+5FfLEX958A4+pLfjpDbVcBrqJrUFwzyT/lLfA3OqT819SF9tfxS
	 atIuNOLlOnQKPNVtNEQk04KsRPrTVY/pkmOBAbc5FDAX5FQjNTApI87tgG7VDoej45uGK
	 Gee499PosUV+Yiqvj4n8GnSs/wHtaIC+CT0aeLyxGemBLmZGCTNh1BdNZz95TJPY/IUu4
	 77ZAhyPJk91p79IzRVk1CdBNTzpDxW0Ap3yWFcq6xV1LoOXhofo71vsFc68XeoaeFCN8t
	 mLVO8gPwfYnrfAyaAIokoDJpo6tAI29Oz4YKvBVqconA0bEQjGCfQJijFpM/1u1+wGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TfK3rV4U;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AEC606A6A6
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75AEC606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TfK3rV4U
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so675269f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970004; x=1798574804; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0gxND4NbPNMVOq9peGmt33OYj4Z1C+2mA74UYaZrDw=;
        b=TfK3rV4UCM6cC2qau2mqmjA5nqvtghCKHvjhT8N6Vy1/jzvwtzXuJxzizLMhzPRnGW
         GdNVa9LuIvhhSNpntsT/Lapdli+uiw0Q7MuJOb0s4yE4Kcdotj2zGMXASdRoZV3lmdQz
         HkWX2W7t0iokV3kHwv8ysmZBuRuPxVYD165Qt+mUyiH1q7CTbyTZOZFnoZTLatoTCNmW
         sUMaQGt26p8K2ZpB4n/idkn2K5VyyeJriVFAZo7eKSIvxMuibfA4QqSTKrjDWKd1QAV0
         6OtW8E7pB8IbvBcTT7TGzpmFOYpzwCiZc5BoXPiJnLqpZq6JajpjK9KPYOYnM9ChcofV
         biEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970004; x=1798574804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0gxND4NbPNMVOq9peGmt33OYj4Z1C+2mA74UYaZrDw=;
        b=T6fpHWfrTPSmufqQAEplxpfad5Rwv9o4bGDQDJc/wkH8crB5s6hf75uu/sd0OtNV9f
         rd8zZc3SIT2TQaj5wWfj6osVez/Usia0YjlIY24GpJpVBWCF9vcVv4Z/sFj1p5zACwn+
         ZucKyO0qtO5r3+EgeRoJjN1GeX6HeaLng8pkxqomkyOtjB0NJyzNYly9dTNGr57gBM97
         S6R59tGucDgmnpv0BNheEN4kSbmeE15PXDIvBTGCLyc8OZmXFHVpAoH2nm6juuA9f2PH
         Gd59Irb/vgpsNwsShxXM312lFuD0bZUJhp3dKtJ2rhWNvZGATnpLz+wdxA+VbSMs6ZRY
         8IDw==
X-Forwarded-Encrypted: i=1; AL+hErGFYRPbVulY9nEhUIvO6Gnd1HJx4tzMIS8olxbB7zv3gcVpiVE7yQXRUcrSnpx9SbZAeHj0UTZq11JB7A0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLvp6j4bbHNRlhKpYI2Acoexrf6nmq3YCYZaH4NzifhPc+IY0T
	KCnyfK6aPOxlrT1Dmtj3M9dNoVu71mxGu1SA8jTAzIXdq5WYG5/nFzBjNkPVOeexrhU=
X-Gm-Gg: AZFdTZcqjCFZp52hRtMCc2+rUImSKlCNWxaDAQgV4zGDRGS2uQrtAPr+CpqTzOm13Uy
	7v4pO3nCemx/io3NsIb258F/5gIG55N0oXDkfLNa06lgNk81WJLx+TRQZCHNqOR+GBxqVKAxpol
	i6kHf5T0oygm6cmfUFK7fGUldCBUJoQtf/6l3l7y/eWALrm3h3iTYCETwudkWJX2nE18pAmBF/0
	c8+mr00bR4B0TvxPGTltI/tulp69IVG+iEqQjHtm2HZQGBMCSSpKEg6dXnZ30JiXTco2Dbr3aZj
	zZMyNDFG7Klxcq5cjQeUaxXzi6P92Ees9zl2rE0UvNPArGNxPTd7QFjMrRoaYqhP+xBxOGDrgbF
	Hjg/wBy4KiFjDpF2nmqNiwxP/PzCYPrbxiC3jBDflx89Ulq/ToBnpxUaedrLgINpPmNefrMaEAn
	7Yn5qNUXESltNmowurvlimOgKCNDDudyZK/K+FnHaf2jhmVqNi9TIS2Jiu5ZCuj3/f3k+sPff+Z
	hYdz8YlVgtWzA7MQxldy/BbxHYu3RmjrYAMAH85G4eywDmmoywNu4n+xyT2hl/TTjc7wTFp7YRY
	0EWm2DLYj1DcR56g8G2210Lya1CAojsJ1hS/2cekTf108yFzbVehDYn+ulQ+x5uy0kFAgbwJ6w=
	=
X-Received: by 2002:a05:6000:45ca:b0:4ef:d1ec:db47 with SMTP id ffacd0b85a97d-4effbcbfc25mr4477939f8f.13.1797970003894;
        Tue, 22 Dec 2026 12:06:43 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:43 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:50 +0100
Subject: [PATCH 6/8] drm/meson: serialize component unbind with shutdown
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
Message-Id: <20261222-meson-flip-fixes-v1-6-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=2479;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=QvEqtY3Sn+7CHwtzWSvGMCf706bmPZSKOGzUgKajNNc=;
 b=8WuB0sUawEffRu8Nlaj4CWBGv+jRrCxSbWK3UKEk9VTLW29DIpbHo3sY/4qtlI2qkRtRHXrxW
 grxwb6PQVX8DhcYIydi8rtA26RKfsv+nXzm2vtbs2C+nK4znvZRXLjz
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

Platform shutdown can read drvdata just before component unbind
drops the DRM device and releases priv. The modeset locks in
drm_atomic_helper_shutdown() cannot protect the earlier lookup.

Hold the same mutex across the lookup and shutdown, and clear
drvdata under that mutex before unbind drops the DRM device.
Set drvdata only after drm_dev_register() succeeds.

Fixes: fa0c16caf3d7 ("drm: meson_drv add shutdown function")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 910dc3b5be46..dbf5c75b5168 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -461,12 +461,11 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 
 	drm_kms_helper_poll_init(drm);
 
-	platform_set_drvdata(pdev, priv);
-
 	ret = drm_dev_register(drm, 0);
 	if (ret)
 		goto uninstall_irq;
 
+	platform_set_drvdata(pdev, priv);
 	drm_client_setup(drm, NULL);
 
 	return 0;
@@ -505,15 +504,21 @@ static int meson_drv_bind(struct device *dev)
 	return meson_drv_bind_master(dev, true);
 }
 
+/* Serialize shutdown with component unbind until drvdata is cleared. */
+static DEFINE_MUTEX(meson_shutdown_lock);
+
 static void meson_drv_unbind(struct device *dev)
 {
 	struct meson_drm *priv = dev_get_drvdata(dev);
 	struct drm_device *drm = priv->drm;
 
+	mutex_lock(&meson_shutdown_lock);
 	drm_dev_unregister(drm);
 	drm_kms_helper_poll_fini(drm);
 	drm_atomic_helper_shutdown(drm);
 	free_irq(priv->vsync_irq, drm);
+	dev_set_drvdata(dev, NULL);
+	mutex_unlock(&meson_shutdown_lock);
 
 	if (priv->canvas) {
 		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
@@ -570,13 +575,15 @@ static int __maybe_unused meson_drv_pm_resume(struct device *dev)
 
 static void meson_drv_shutdown(struct platform_device *pdev)
 {
-	struct meson_drm *priv = dev_get_drvdata(&pdev->dev);
-
-	if (!priv)
-		return;
+	struct meson_drm *priv;
 
-	drm_kms_helper_poll_fini(priv->drm);
-	drm_atomic_helper_shutdown(priv->drm);
+	mutex_lock(&meson_shutdown_lock);
+	priv = platform_get_drvdata(pdev);
+	if (priv) {
+		drm_kms_helper_poll_fini(priv->drm);
+		drm_atomic_helper_shutdown(priv->drm);
+	}
+	mutex_unlock(&meson_shutdown_lock);
 }
 
 /*

-- 
2.34.1

