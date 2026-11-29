Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957242;
	b=2AkZE8Y6a65D5uWzAgNaTMMAkmq92Ic7gtZhZaMSqP2YU1JSl6MxIK/lxYL9EWsWCKrf
	 waEU76u+F/PZgrCxgV1XLtOzu1VttzJBHzbaYZ9v6IxTOtWTGbfK5MeSHVeBQUOF3MeyF
	 uIqy9EnatNE1hFuHu88uMAdjQ91W0vL50KRhSxUIpuDCZtlOnxjXDoyzvBxMuq5WwvoIm
	 7kqfB96+FI4NwlvW7GgGSrTAFZqQv34WiZjgVI7A76JGnK7n21/zpP0mPZ5nQdW7pRXQp
	 lotFQL4SsomslrdPIFT1ep/B/Kaj0BaMWQ/RgG7p6U1aeGwOf9I4a0QZIV0oY5RyIJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
	b=jqU+GeypUOf58xzIdSVp6uGRitXrjzhdu8Zw8Jgs8xHv5jiYHLNXxGAjFWZ0pxDEYv9s
	 OVqHZ7wHiKN6xwWN74LzaiwbPVDse6AaBECaCGEUWLCzc5PhApsfwGuOycn8xFkIzsM05
	 zwLmNuaanqNa43ok6vQ+1w3XNb96k2+rdtEwCfYktnIoRqi3FlNjhy1Df3n0Fei2WCdV/
	 oH1cR6LX/Md0gT2LQGF3974/dmOCbZusb5Z4jNGa2eMYGLz9zOqfxC5bbb7DUGCXWdoDu
	 5DhB/1QIQ12gFN978xQoIG6yxdUpTFHKVVHC8PvxWKVqLU6C1RUvfROJT+8w2d6nsDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSdeRyj2;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32113606A688
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32113606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSdeRyj2
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so8182666f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957240; x=1796562040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
        b=qSdeRyj2RkYf4A+6+t+8TsqWk9W7tZIYKHHm3LEoj2XzJDsTA13av+JO4JjPZAHlpt
         weBlt+xyEbOL6tATWBJgW6jZNVzDwhCNchsac/MswxNmTy85rqIxSgpA19my1yFuRhhx
         stevQ8oAsxZTzBohnTjjFlyikPapQYLisDwLTPC7DKZQUrgeXrydBrsQmdEF1slETk7K
         sR8rpsErAjPTHzuVqFFKJiFy1a/1I9XYzXps0ahd3hM4nSyzZpSnJjNodIXwTFuDC8cV
         9tbKGxiDSEz464FZ65+lNRF9BJ82V/BSmF70g9cVtfciKja55B+xTcgtaxV3qwUbxbW0
         Sa1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957240; x=1796562040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
        b=cGb+FGBW1MISxCDimTnf9eggwAfCbHrrn2av3h2GXMtFhAES6VQTVfy1UUwTyDhRcD
         4M3tkY0y4d7k17CtlQjBLSV7QLLb10/6QEHSAl4FNu+aHKDRZ7nuXSskE1nAoTX/d1Kr
         lvmXluj/zjYZoJoLOpcNBVwOHDLOYWfdCeA1DxIWcnTYEV8p5RS5IYxfO6W2s8sqaE3X
         ZHjVLFJ722tl9z4mcRojiS1537OI2iZMlUDu2nYiY/t7wC20CCe1AmZJZZFeH2EI0L5C
         hX4SI7fL5+SHj5toR2WOHMZsA3YvpJ5pgpowHE4UyH/YfRf521qB7eyrOfH/WArhqM/u
         7/nw==
X-Forwarded-Encrypted: i=1; AL+hErFXoVCfO2DtN9fkXVIgCL1R44NRvmyyBl02wyK/ZEq1AEMd1JoXvMn3dto7NqKv4SlF5BUDmULBU7zHvDk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Xz1pzttv3f0C8Cf3PjgIpNpibJTsccrnxpMhQai2Hz27Y9x6S
	rNBr4DeAzCalO6AE6omIuCj6Sp5Z8rFaU/ku8YeK9rwhwR3yvOEIiRce
X-Gm-Gg: AZFdTZfYGNQhbDN0P8QCgdRXErRjU7wfSqI2wcFhgwyqayGlbrA0UvVvzjCM0Sm8haS
	YDa/JyUsRUw3qaTkSohFwa0FZ8OXdZqv7xNlDJINNfBm5h9xpfiK/EAs3P36RFXeTSwArN6US9J
	rFKlv/WqDoMoDuSzSr1kZs7T8NVl3dwI7HMYG9dLQDfQbiIKKIcKMivf0MTpc/dJ10FEYBYFbrk
	E/t/UlVlEqY8QfuqoxH1RTinUbEdXi9Iyz1lCEePN/i9hZfuR2HQjE/Q7zDOBBWUW81gyhMfNph
	eAnmDVuwXHEHP9le5xvDYPBL22Imyy3GlxySRLv9Do5xB24BUf7aTDkwIl6Z5CNeI/aHFW765vm
	rQXjjf9rjNz+sJFLewmsD831XHgKvNm6Q62ikkBiYnd0grI1L/9X+j52VfzDFa9xk6t6KnYXsyj
	PxK3xuUYdWNOORvpoNVa9VIljGraKx4qMP9ece6QqoxlUgNUh3xCElRytIMLJmzNA4v1+GddqPL
	OyRuiM7uYUtvNgFa/RygSffTTmdy7bNg7JWtYw0L0OTxSyU0MdS8Gb2cza4EexbOnEgFTXef3Ze
	dS9QGBIhtPfUiqFt2kbh3huVQXeyGxeR+myp0JlJvZlBwhiA0Dye/PLXpuc42FFosEpo3A1LJKo
	=
X-Received: by 2002:a05:6000:4211:b0:4a6:4862:28fc with SMTP id ffacd0b85a97d-4abaa9764b7mr58332667f8f.7.1795957240426;
        Sun, 29 Nov 2026 05:00:40 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:00:40 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Stephan Gerhold <stephan@gerhold.net>,
	Michael Srba <Michael.Srba@seznam.cz>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 4/5] drm/panel: s6e88a0-ams452ef01: move display off to disable callback
Date: Sun, 29 Nov 2026 16:00:25 +0300
Message-ID: <20261129130026.581466-5-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129130026.581466-1-vlwwwwww@gmail.com>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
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

Currently the driver has no .disable callback and only sends
MIPI_DCS_SET_DISPLAY_OFF in unprepare(), after the DSI host has already
stopped the video stream. Because this is a video-mode AMOLED panel
without internal frame memory, leaving display-on active after video
stops produces ~160 ms of visible noise/stripes on every screen blank.

Add a .disable callback that sends display-off and waits 35 ms while
the video stream is still active, keeping sleep-in in unprepare().
Tested on Samsung Galaxy A3 (SM-A300F).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 .../drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
index a4063a5af..43502a3ea 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
@@ -82,8 +82,6 @@ static void s6e88a0_ams452ef01_off(struct s6e88a0_ams452ef01 *ctx)
 
 	dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
 
-	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
-	mipi_dsi_msleep(&dsi_ctx, 35);
 	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 	mipi_dsi_msleep(&dsi_ctx, 120);
 }
@@ -110,6 +108,19 @@ static int s6e88a0_ams452ef01_prepare(struct drm_panel *panel)
 	return 0;
 }
 
+/* Blank the panel while the video stream still runs, it shows noise without */
+static int s6e88a0_ams452ef01_disable(struct drm_panel *panel)
+{
+	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+
+	ctx->dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 35);
+
+	return dsi_ctx.accum_err;
+}
+
 static int s6e88a0_ams452ef01_unprepare(struct drm_panel *panel)
 {
 	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
@@ -156,6 +167,7 @@ static int s6e88a0_ams452ef01_get_modes(struct drm_panel *panel,
 }
 
 static const struct drm_panel_funcs s6e88a0_ams452ef01_panel_funcs = {
+	.disable = s6e88a0_ams452ef01_disable,
 	.unprepare = s6e88a0_ams452ef01_unprepare,
 	.prepare = s6e88a0_ams452ef01_prepare,
 	.get_modes = s6e88a0_ams452ef01_get_modes,
-- 
2.43.0

