Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274623;
	b=JmYjAPAVsNJShYjODcxB/P0FRZinwLIdgiiM5qom7XXOtFbIUG5xAZpweBOF5BaVE/tg
	 VBRiIhE6DeFn1s2M4HaMwDBP8SASGAkktYRbtWS1tEuSZXYzdwEr6DA9GF9PUaGQjf3x+
	 7KoTGD9kIz6eZBFfg5A5C5m/E65jGoPzAUOKUiVynYmP5cI3Ozzks5UoVuF/dvuIz/4Gl
	 NFyy0d1O4/SXkSMJ1LwasxShEU1ocD3Bf0nn5mWePtCjF+ysw1WdIgDiwYWxBSIXfMo5k
	 6/r+dI6Tab3EoxzpSFVjZNgkYPJoNWRrlfxHEvDle8UzNWKIU1GukSDvEPh5kTuv6MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QpLvF1oMPbv8CLzGri4YAYlelp/GH3oosgnyA4HfTwM=;
	b=ElDpvbtETnUp2z60oP17XoHwoOt2M5WqyiORaVM+q1H9fqc+PVAkbTp0pIn+PAfWuoY8
	 7AQHzn5kUYKg1YZF4HSrDuyMHQxwi7wIl3pbLpBsKvUSyFQk2ueZw8O4E78aaS1BgFyBm
	 PJJ1wGX9WpbJsmoXAjvmLcg9OTSUTqQd46PnszUNTxwG8v0xP8ZdKXt0djm6wWEi3JKD0
	 BGlNByqeF0zKNbVT64Cz0a6Js5HL0H6mmPncLdUbPoGFkJ1leVitm+QK0xYFUSQM0oLwD
	 tzr5esEEkmNIqke4GtJoMGb3BOJP+eVBKcRQA6Ehkqyi9OYCTR/obvfU729yJw0axcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqjB0SyO;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E47606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E47606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqjB0SyO
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so5690620b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796274623; x=1796879423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QpLvF1oMPbv8CLzGri4YAYlelp/GH3oosgnyA4HfTwM=;
        b=gqjB0SyOzb1yczV2jzr4JaxNQ0Kvhm2GtuIe9i8fC7OsbyYjVHl3h+pfIeA8YTiDe6
         8d6b4Qhx2ltAlQvVwcj3+NjB3cBXXEm1brhwhjQZezkpNrS+4xzvsunwBZj9h2PlcMZ3
         cwzPiVaOnX2kTjFeWgW5FslsUg79zEjIFL8wpxWp90uw2GmsA/AJyZi6++Gy4+884Q7c
         TzqBlXUszZjaEJza5YraT33ubqKIIkFQfLCZwzu9VlrkL71+5AaXFc7H+BPs/NyfLp9Y
         SPvQG2noQ3q8y/6dMpGgpIAR8E/vR0AtzbShTbdTFMMH7yvD/V6lzO9cxQU8a3s48NKP
         khZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274623; x=1796879423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QpLvF1oMPbv8CLzGri4YAYlelp/GH3oosgnyA4HfTwM=;
        b=sGG9x9q/pckxTw2Eg7x0nFJIkSqCCbaSjMAJKC7IVTRQpr8r6HMZblqZ1NS22lku8v
         lq4jQG1yhz+z8FgEjQld4ny1Uxuhh8H7+hbz9Nz2oKkcjblzzBG9v81ir6TgmGU9ARUa
         fs2jEepgZhPI2jRngMxw2TJO7xeB4Gaxo+xF2ka2vMCS8hye9NbYbNKiaAkLPzKdaGAe
         bA5E02hY3VgzzieaJqaYuKr1xxq8Ps3IZKyQfpswJ/J0cB/Rh2lpFOCUu2VHRmATO/0j
         FqMMx+T54ss5quVeMzijSWEliKBrfw6lbf7pzMFdFeEJwY0e9TcDO05OeULJ7di5yomb
         dgMQ==
X-Forwarded-Encrypted: i=1; AL+hErE2rolLRA9sNpWSY4PiopbDu77FGMTHHJ4xcLNvWTRim7FvVnSt4a5Py2SToL1Am2jVCwRvJA5nc+rLGTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8T3NBaGp/p3E+Vuxjyir/P7e77ajfvTDqeLuaDE3WRsN+mgGMF
	chfSXY0UCtUWbV1LyuVpeDEYwaiJ3VLpDFZj6+9hJ2sLTFkVaX4cK9QE
X-Gm-Gg: AZFdTZfayYKt3g0WZ2vTvdUC3eFzextBixvN+vTonJSaodn+7No3RL1UrJ//O6CxPbu
	T+s350JizPGihuadF7QSR00b7Jc5ZhbN7ggIbGTVyx4RYwVsUnzacf8R/DY5sA0iLJ8peqYINtI
	2edaJDrn96BrmFq6vMO2VPSr68xAYTkXiGl6r4/s1lTznGWCEyWuaY2JxGaGLPU6g8u5IbLboUh
	5aUOTqIpRxmGnqX6Lzn4A+eunmP21vBSgyQcxg6trdNMsXG5BRfKS5opnxS31qaXGwGIvk2yQtL
	RTexhFYT/Lz83jhb6jOu/hZHQnHgubGRFadAF+oEtCe997ZEgdRbQvzz1MO2hutOrsBOmX3i3D3
	3qBIgI4oMI/0jcWnOSGQBdveLRG9tWWU49La6Fg0FCc6JhTnZ86cHh6VpCWtbHPe4Mz3BDMyNgn
	Zb8uKQzRleQT7V6J3y5Ym8AVC6PSXKVP0aFwJW24SZZFaqn7oRniwyk4yrFsgZCj0/LPp/V+QHt
	FKmKzXQ1/fhUcqGVLRuhtJf0Gh2Z8XdYSVPnCETA+vv4yB2Sdau4vGU9ZbGF5VY5Q+OR5zCIa/B
	0MckINvbxFOAqZkb9aIYz6LTwZ4FVzm9AxnLPQtNxUFO3qZJ06WdvOARhsKG60xUPxeGyo7sL+M
	tK/5E9BH0Rfh37ItJZsU5rGszL+hCFKNcEegeimb59w==
X-Received: by 2002:a05:6a00:14d6:b0:89e:71df:d6d5 with SMTP id d2e1a72fcca58-8c87bcbdc8emr40234049b3a.10.1796274622666;
        Wed, 02 Dec 2026 21:10:22 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw. [180.177.145.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm23721870b3a.4.2026.12.02.21.10.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:10:22 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	dianders@chromium.org,
	akoskovich@pm.me,
	luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH 1/3] drm/panel: novatek-nt37705: Fix prepare error cleanup
Date: Thu,  3 Dec 2026 13:10:09 +0800
Message-ID: <20261203051011.447841-2-hungen3108@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203051011.447841-1-hungen3108@gmail.com>
References: <20261203051011.447841-1-hungen3108@gmail.com>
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

If mipi_dsi_picture_parameter_set() or mipi_dsi_compression_mode() fails
in nt37705_prepare(), the error is returned directly without asserting
reset_gpio or disabling the regulators. Because drm_panel_prepare() does
not mark the panel as prepared on failure, nt37705_unprepare() will not
be called, leaving reset deasserted and leaking the enable count on all
three supplies (vddio, dvdd, vci) so they can no longer be powered off.

Route all failure paths after nt37705_reset() through a shared error
cleanup path that asserts reset_gpio and disables the supplies.

Fixes: 9ffe0df0262b ("drm/panel: Add driver for Novatek NT37705 panel")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-165407@kernel.org
Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
---
 drivers/gpu/drm/panel/panel-novatek-nt37705.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37705.c b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
index 342e58591bab..a37bbd569ee5 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt37705.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
@@ -209,9 +209,7 @@ static int nt37705_prepare(struct drm_panel *panel)
 	ret = nt37705_on(ctx);
 	if (ret < 0) {
 		dev_err(dev, "Failed to initialize panel: %d\n", ret);
-		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-		regulator_bulk_disable(ARRAY_SIZE(nt37705_supplies), ctx->supplies);
-		return ret;
+		goto err;
 	}
 
 	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
@@ -219,18 +217,23 @@ static int nt37705_prepare(struct drm_panel *panel)
 	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
 	if (ret < 0) {
 		dev_err(panel->dev, "failed to transmit PPS: %d\n", ret);
-		return ret;
+		goto err;
 	}
 
 	ret = mipi_dsi_compression_mode(ctx->dsi, true);
 	if (ret < 0) {
 		dev_err(dev, "failed to enable compression mode: %d\n", ret);
-		return ret;
+		goto err;
 	}
 
 	msleep(28); /* TODO: Is this panel-dependent? */
 
 	return 0;
+
+err:
+	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	regulator_bulk_disable(ARRAY_SIZE(nt37705_supplies), ctx->supplies);
+	return ret;
 }
 
 static int nt37705_unprepare(struct drm_panel *panel)
-- 
2.43.0

