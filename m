Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534649;
	b=VmXSIL3OAFfanmiXENUHPYL7cKcbolbm42srlOaFrm0QQPYYG8ygqxUF4/JCC1SANoPL
	 adfpLvvIZ88A3OHF6na/sXjRhAP0XbyrUgu6zJ9j0W26DETy1AEc66EhnwO1ZfyN5ILVi
	 NuAwiQsLTiBYtXhC+PQ0UWsa0d0Dop+wYE3AIuCQw1Q0Hh0A6GePJ61bkL+BNecKg84N2
	 LYUTtUwoIaZ4OcbeanAQHU4yNKAq9qGqDO7gC6uezyMWwC1xI6dmo0oREphkLXhFHWW7l
	 OoF/1F6oI87xVOD4wpIQIPzh/Cr/gRmNZrdnt13mybv1pdaiMesleOaJiFB2l9ExhUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MVBp3AY1/OcbMPk1/R/q21Glok648Dfa22/zpXDxV0Y=;
	b=nrdCwsm1xXFQFu2Rjqx+gp1T4bhbzu3FoQkifP0KFU5yuJAh/Gp2F6kP+wuFFxCbue0a
	 vmWgvVZZw1isi1A/kbye74Qj4eTmI9GbPwjt+kFRBotLv28btTwHxF3gA2HyQvVZQDxIm
	 nsEOi1yoqqjVDSSlk/Rb1s6lTLvsFCq4j6QRz+ZVbYcP+ODdUR9u1CgFKgJ9guNOrokJk
	 eCFg+hxuwm4crSlutcIw5UGpQPOT3snWaDksQTNcIDOMRdVr0VawhI/AhlpyOTS/kZ0pS
	 BicgaMLSdqdphlerwhlLZBe+zYd/heUs+QuL0hbIGTMKxDZaAytK6Tlkl57emVIddFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mc02dFK2;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8EA606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mc02dFK2
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f05bc71e01so14403895ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534648; x=1797139448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MVBp3AY1/OcbMPk1/R/q21Glok648Dfa22/zpXDxV0Y=;
        b=mc02dFK2BXHhfhF1pJw0k/4CjcBOrB3s5UFZmqEZPr9L5mzpOngXcv76mm0oTVK0ow
         FqK0SIJpnHf+KCuICwZeg9g8gzKf8tepi3nXpd2M6WQ/8jUftjX/ZVDs7lWo++cABKNV
         exZHTLLgtqUKgESUm4juAHzKhfTewIjkyCV1jpPuStR2rCf0nAUQDxvsM9qZnVHauCMK
         2nVDficVyWGa2uNrZjQWhyf7mBbfSzF6ECOlEJp9mFCOtk+afafsoYgmxa2BJuVX+ZBy
         jHIZl1q6abv50K/lNZDhxYGAoJ1/iLx9cxY21aZgD1W5h14Rgq1q4JuNMiXRPvbv+wH3
         7ySw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534648; x=1797139448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MVBp3AY1/OcbMPk1/R/q21Glok648Dfa22/zpXDxV0Y=;
        b=Cl/60eg9PTq+d+lDJS5M0pl428OyJSgNrm8hBP9T/tSDMj/9pmeMwmqPenNhsnbLb2
         2LrqyKQ0lt1OBFImVW8ut7sXC4++e1yy5MtKaUa7qfv5IXwMcM10WI+LRoukaeSN6882
         aEH84XzsVGp6Y74cgkqRAHz+/LJw+D7WItUQakBbAJnbUoZIMnJhjN+N/0dlEvAd7Y+k
         8ewTDrZPStEw/AAVSBXHkAw9lhYbxkVYasXviW7UlvbuSC951Eq635MM6psGvBCeDScR
         kpGHjk47x/fjGKeYTfoEtiFPbBJZnyMdDTki3cdwkftR7C261O4D/zzg8bRwOAViM+Iy
         /5ew==
X-Forwarded-Encrypted: i=1; AL+hErG8v2cr486o3usafIxaT7h+IuU/k7HP+b5p0hdeL6e1akQr1WY18CHvmsvmpkIbFGPuNi9h0AfHUKc2uYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRQgLaY9KfD/COCmBUpvVq3FPAlqmW6Rud+CE0kyFb1U0L100Y
	FKRPfx6opp1ocy0hcpd/yRF5mAQ/zklSWO1NGQfxB0hrzPmdxRY5YT4y
X-Gm-Gg: AZFdTZfBDDf/4xdNesJjbY+Khcdiu/eOhWCDjgkqi1UsydNBd0zan8/zyLTskf0mTYa
	tV3Ch1imn1HdU/qQ448dR65M1HKlR6Bb0HuNMbnh8qEEBOLCQ0iWqObSgTDOPl1+XgzTLPc493S
	gdxRABL1kpbQXxdEDg+RI5OygxLoO6/LuuZeuDTGC3oFKlhjDmFoMCWX7H7g52k/L2L12woe8qe
	QXGbOrJh8NCB0ZO5gQtP+M1iG1MOBxBVk1PcY1KgJw1fr7REhw2BwQTJ03RwISvpg997NPu6JAL
	wAlJVr/oZKRH558kb5zqiNrM1ItORXFhF5fmUYUhcdBVt66DAGJa6vFKRu2imidZ1ORoinoJUCl
	CnY9OTpQjAVLOuzCy/2HiyD3CF+gLRCZs1kIG9l7G0B1hTeuqS2MImJsfT5v2Vc/jAtc2HaETLG
	IvDquTgKE5WYgbLXaZbZ1puk9bmUDm5dzEedFRQM3xOQZAeluusX5Ql4uYoRt+hWpjeZlgEI31w
	wWKstevrNpXuOWtkDBFFpYjb6kL8jv3ApHK1hKZsPTSpXUQ2fs9V1aBIuyUROtfVVnxC0cV4ZL1
	cYxgb8S5lRXx/fKjlwPJvk++gSltjFjMSaCT3EBqEJiQBi8aeyD5RXawnwoVEo8JaCkYRGtgYhH
	vFS6k6fIyAX47K1RRdd/vIkIEn1h1GkoWPGjvp9vVRjO7Ybd/XnPS4PdDkGdeGEb2jt0+B5H7th
	ZH
X-Received: by 2002:a17:902:e946:b0:2e9:5175:2eb with SMTP id d9443c01a7336-2f1b9ffeb57mr64965415ad.1.1796534648027;
        Sat, 05 Dec 2026 21:24:08 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (2001-b011-6c00-3d99-5949-ff2c-3381-93b7.dynamic-ip6.hinet.net. [2001:b011:6c00:3d99:5949:ff2c:3381:93b7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941759sm33497645ad.51.2026.12.05.21.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:24:07 -0800 (PST)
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
Subject: [PATCH v2 2/3] drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in prepare()
Date: Sun,  6 Dec 2026 13:23:54 +0800
Message-ID: <20261206052355.259501-3-hungen3108@gmail.com>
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
nt37705_prepare() with mipi_dsi_picture_parameter_set_multi(), as
suggested in Documentation/gpu/todo.rst. Also convert the subsequent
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
 drivers/gpu/drm/panel/panel-novatek-nt37705.c | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37705.c b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
index a37bbd569ee5..bff1955581d9 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt37705.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
@@ -194,6 +194,7 @@ static int nt37705_off(struct nt37705_panel *ctx)
 static int nt37705_prepare(struct drm_panel *panel)
 {
 	struct nt37705_panel *ctx = to_nt37705_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 	struct device *dev = &ctx->dsi->dev;
 	struct drm_dsc_picture_parameter_set pps;
 	int ret;
@@ -213,22 +214,14 @@ static int nt37705_prepare(struct drm_panel *panel)
 	}
 
 	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
+	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
+	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
+	mipi_dsi_msleep(&dsi_ctx, 28); /* TODO: Is this panel-dependent? */
 
-	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
-	if (ret < 0) {
-		dev_err(panel->dev, "failed to transmit PPS: %d\n", ret);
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
 
-	msleep(28); /* TODO: Is this panel-dependent? */
-
-	return 0;
+	ret = dsi_ctx.accum_err;
 
 err:
 	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-- 
2.43.0

