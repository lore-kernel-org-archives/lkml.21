Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534652;
	b=Qhiga8uXfXeXD41/kl/zARfW8nDMWM0a6ByWhan08RNWUGfABOKguKw0I8fgPXIxkRF7
	 Ayqq6GXJVQvu8Nf08WYq36JqtUfXOngVixlgObBg/YaHVqJlyf9yMDk1waNoQL2BvzWi6
	 xPd7KxkxLZ43H3XhVEWRyawxg7KNMQ6JPRZYHYh5Rrpy0Uf093YN6NXD/UQ28kdQvFAWv
	 2rqQlWYPGDDJnIlwf0QJaOVPlHwAk0ZXP+HMLbfip0zHfQJZ4Opm7sLAeUi6S3CFazp1B
	 ob1aPEV9fEcPBhsAkFFqzjk9o2DfEFH3uQsFn/XQJilN5CA1jzQoucdGiYS1AJwaRYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FfOr+kaW5PzC7JYVC8uXM7qHNY7zaldClTZDH1b5iQI=;
	b=zdpMceKHjDC47kWEo2ZLkqt8s+EJUjPLDbIB6CEv1bmPUQaYjaM0PNyJpkRvGoDRlda0
	 Zvipwwcr5/kHwN6h/Q3nCFWnKF7r5trbZAR0fKirAsbRwpNipY6iVoqbMLWqvOV0IV/Ip
	 nvEOKBaDkdaqJ7gP/vk1T4fNcK6HoSV1lL1ucZmssjq5lI4GM/VKT1K3sVCefLTCLN3L+
	 JzQ7PcQr5gvMpyUjS9zaewACvOvsOz4kiuc9JKi6jShRtdm0wHzDqtzNvdGi5ujjjmvay
	 MGN6sqdNMHS1tgPvpw48sL3ePO0DBzxA+ZBYCr+L7XYvh4EPBEYDsBGGwl0ojFMEylw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcNcKoj4;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166EB606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166EB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcNcKoj4
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0481b35c9so15677215ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534651; x=1797139451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FfOr+kaW5PzC7JYVC8uXM7qHNY7zaldClTZDH1b5iQI=;
        b=PcNcKoj43rRMTmUowESTXmnc9+0WsENQFBqvjtjPaiRGhknKo6Mfu4HHDLh2tBoCj5
         L6VRBf4p5uwuX92V+ziLHov/P3cVALthFc0HWTyBNmXX6YNHWZMtyfS93vJsUJsrsZ8s
         gMFuA9t7WMkpHtu2SWtIZSdS7RvlxuhuGB9vRpmsRyKSpB2hYQgDdx2KZ5VRMIJIVJfh
         xCJ7kwjlov+w34QH0Al8cy0NDSDyJPPzNN5rEqCG8My0reeYk7ft9xXvMZmJKILZg7kB
         Ii2bgjOAjLZ588q8+sExQOgShvqfeROGzkgfqqGc9JpATbmT7SRhmQZl8eiCIjM4dusC
         LOew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534651; x=1797139451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FfOr+kaW5PzC7JYVC8uXM7qHNY7zaldClTZDH1b5iQI=;
        b=PyHPV1ku0vWAQj4wPhApIf0+EHwmDtKf20zsgS3j9s4+MjOApW/tyKLT9Gg2p7d6X5
         vc6WTZqp3OwQMyM2tyUWCN1AsemvTE9UjYug9DTNYkI85NG+tR4ZDR0ab0oblbo8wN3I
         WA6a66e5SrP3m3U0eFZVTJwgUANVKt/eoKxkiSF+ELSsjYJWzxknpi2lF6iFez/oR5lI
         nEB9y0A1tq/Uz+KQiCAMWNpWt92RDtjUErp7YPzq2NdMAZ4e5KxzZq+/RWv9IIagKwKE
         t5x3Ii0sDxtSiv9rFH+4g48WJJa3y5NrvLi1WHVSU+fZUqhQjNvEZCzDKroScz54Cv8D
         A+xw==
X-Forwarded-Encrypted: i=1; AL+hErGnhxSmGDfrQhzIQjLHOQ+UHQf6+xvhxtHw/aJ4hACf8ByyvohkjKP7wis3TBT0rmbN8uB0o1nRRlr2JBI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eCTdsOlC0+MfKCv4H0n9VNrsDVSnhn1+66ySMTN4Y3NVO4WWQ
	7Piua7kjCBcQR487ew2ux/YlNf2u3q3snEdCX6e3vw20jlomRPfXj5z0
X-Gm-Gg: AZFdTZfrjlMv5sRbS7DJ2cPWYlTkoZ6bm9CA/nkaoR4uoqOqjgTCLEaX8sZ/nWEC8IB
	E2EPBOG4iR5JBZ6vh0wy04rIVMxaJpViZO6i4QwHf7bVyObo3MEn3cZUYImDbAxJDtzTuzCMNuU
	4Jsp4OkJwDvJVgDQK5NRDYbvYG4kmQGZSMqM4TA6GL92lbaeIeth7jfqCL96o1E67vps+xAaaQp
	31Rpw+3UNmN5ocljTb3qc9akXkJvxXhn13pxMOR+ncQAGVrHepqIosecVBcY84MHEkg91SHos7n
	nJ5gMsQtva+d/8w8sVlk4QTY8XHv1WDyrS70Nqf9NveLFHuAbFUau5S0fuoKFIi9LqFp0c8KzgG
	TquqFqcHaXkwVhLlZkUtwn3FJIlZTk8uNkSMm+MvJGVozFwQrOCteMe4ozUmsoDdnz5JiXxGLUw
	2GjrCWeuD1SKLbU5wa4Bw26qFQIXRo2yZWXrhezaes1NyebgZVFR0sBEAi1qoXY8rFBtawR4khh
	mVjdU5zM22fdHmEB2TDVp0LTH7c+BM4PX7t0dq07Yz6QHrKO8/T6MyYgnLEYuw3O/VAu8aXxPaL
	6efmbqWfQZBKYJT5T5dqP/ycTyradGnuhmbuQcB+v3b9p1mv4w7fEBHGkRJlkF6KLrGHCIW3Gt0
	rgOncFi+BfyrxAaMdHeprC6z9B/6G8urQwVk34JYgwAZookJivX+51DnUzQbPbb5gSrfHsXSU47
	qq
X-Received: by 2002:a17:903:3503:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f1ba101666mr56527895ad.29.1796534651348;
        Sat, 05 Dec 2026 21:24:11 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (2001-b011-6c00-3d99-5949-ff2c-3381-93b7.dynamic-ip6.hinet.net. [2001:b011:6c00:3d99:5949:ff2c:3381:93b7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941759sm33497645ad.51.2026.12.05.21.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:24:11 -0800 (PST)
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
	Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH v2 3/3] drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in prepare()
Date: Sun,  6 Dec 2026 13:23:55 +0800
Message-ID: <20261206052355.259501-4-hungen3108@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206052355.259501-1-hungen3108@gmail.com>
References: <20261206052355.259501-1-hungen3108@gmail.com>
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

Replace the deprecated mipi_dsi_picture_parameter_set() call in
raydium_rm69220_prepare() with mipi_dsi_picture_parameter_set_multi(),
as suggested in Documentation/gpu/todo.rst. Also convert the subsequent
mipi_dsi_compression_mode() and msleep(28) calls to
mipi_dsi_compression_mode_multi() and mipi_dsi_msleep() so the whole
DSC setup sequence shares one mipi_dsi_multi_context and a single
error check.

The _multi() helpers log transfer errors automatically, removing the
need for the manual dev_err() calls. As before, the 28ms delay is
skipped on failure. The command sequence and error cleanup path are
unchanged.

Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
---
 drivers/gpu/drm/panel/panel-raydium-rm69220.c | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-raydium-rm69220.c b/drivers/gpu/drm/panel/panel-raydium-rm69220.c
index 3030f8b89760..9ea621d6fb92 100644
--- a/drivers/gpu/drm/panel/panel-raydium-rm69220.c
+++ b/drivers/gpu/drm/panel/panel-raydium-rm69220.c
@@ -218,6 +218,7 @@ static int raydium_rm69220_off(struct raydium_rm69220 *ctx)
 static int raydium_rm69220_prepare(struct drm_panel *panel)
 {
 	struct raydium_rm69220 *ctx = to_raydium_rm69220(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 	struct device *dev = &ctx->dsi->dev;
 	struct drm_dsc_picture_parameter_set pps;
 	int ret;
@@ -237,22 +238,14 @@ static int raydium_rm69220_prepare(struct drm_panel *panel)
 	}
 
 	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
+	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
+	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
+	mipi_dsi_msleep(&dsi_ctx, 28);
 
-	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
-	if (ret < 0) {
-		dev_err(dev, "failed to transmit PPS: %d\n", ret);
-		goto err;
-	}
-
-	ret = mipi_dsi_compression_mode(ctx->dsi, true);
-	if (ret < 0) {
-		dev_err(dev, "failed to enable compression mode: %d\n", ret);
-		goto err;
-	}
+	if (!dsi_ctx.accum_err)
+		return 0;
 
-	msleep(28);
-
-	return 0;
+	ret = dsi_ctx.accum_err;
 
 err:
 	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-- 
2.43.0

