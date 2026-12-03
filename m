Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274630;
	b=CaH90L6p1t+mNAU0gYO8pCWJ4z1AWmF4cWw5jTajFaV8X3uqueaAJwWXdCvcl9dpQVxD
	 IB4td1kvxBeaQRJoxO/KfrESD/htzymg2jjuvXeVKpj9L7kVj/G3hF0vG4f7TVJxqyDDc
	 MefFfmh/TAbcY9l1sXcji0fZsZX25kANii02f9XskyOO/4tVR49P03OylifKcTahWXl/w
	 WTCnwIFpJf7Q6ZZK5AOgb9BEENF3XiNeInjbplY3tJcbu2cNZjBC6H6ImNOcwLxJLnlti
	 m/ztGWoFMDTkvyN9SB1uIA7ITrH6nugrEHDgUe/9kyaeTKecaFsiHTWOECJg/2lhu1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iwTbBF1qBq8V7ennDDVaNzm0QM8H7XHfLab4ese/Ogc=;
	b=RT37o97UOKs9jg1/2hN4k+i3GNY+Fmhu+xOmRvWhifw7KMk+w6KgTEiohTSYeDnH74o3
	 7WibTFRmerIrjPs/LQpLe5x81yD026N9UiCCVFOanpaOfjy3eJgTAfqJ6zZ4kVBRNnUPg
	 VaL4d664jxJv5n6WD3zbYIR3oWTjxwG2ddubLaNykP+R7n/L+RYnBz1ydE6i20DNHxJwT
	 CoDG2vlEYI1VuA/ynv89ER0TgAo9o1/9npdnb7a+kCpNYvwCZjFK48L++y+39tRppt3xz
	 6FrvLiV+k8O9FMmDn/ueDZTmIFwu9oAGyPhWDc6EGN/VeHnxYu/171tybUBPz8AGdfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idd7PJZa;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303B3606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 303B3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Idd7PJZa
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so7474997b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796274629; x=1796879429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iwTbBF1qBq8V7ennDDVaNzm0QM8H7XHfLab4ese/Ogc=;
        b=Idd7PJZadOogMAJua2xG+SK9SB5hmaX1C+bewngo6kvAv48zR1624EK8RK0Vp8haij
         Bg7GMp8A7uYj3giuMuHCdQ4NH2LrSbNISQ7i22U6wtylGLTt5x+z2/EGNHbnK/uNopt8
         nkRBwfUbyuOC4JWT1avQg6/G36Ge4I69F8kRZGPF2LtC11Ab5UaAJNav+2AQexfHujWD
         4tyXXMj6BtXvImBHWROW/7DEILsQf2X3aiov8ynDEmsCeWTB1aUUIIcOJs4wjClnEDtd
         PeHSnskH1r5NSy3475LDtUNduj5GtEyXr5TrdJauwPtC60EluXgyGRcQUfcx2/QQzC2v
         Bgqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274629; x=1796879429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iwTbBF1qBq8V7ennDDVaNzm0QM8H7XHfLab4ese/Ogc=;
        b=v1b3Jew2hDr7ZaLNNJffXLp3vd93gSqD3sk5NMuV1pdEtTw4JanOXtb1T0Qp6PyDM1
         w0QYeBgPRnikqNvG/rGMvsIuZzflqHvsYBZ5slH0E+E3WpBV23U7bikr3iNxRT6o1TFg
         ZIs1K6EPwvijChkDlzLeoOVBCHkI/+uB/ig00BOZ1HOP2loO16LMiUc7vFNmT0W6GVc9
         bVA5UcGE97+HZA1rczvkqEwSyXfoS/zKpmOcqWCIHhcPwb4KgXLz+83Y4E7LyHx+TTD5
         d39iVZ2uFcZH2wShrw900mAxXXbDpygdTYA24D3fjIdDN82+GReL0sSzyBckIqdoKZEu
         NzKQ==
X-Forwarded-Encrypted: i=1; AL+hErHuWI98uGAOrt+SDdc70DDDq+5X5mdsRyaxxddY04X7BwHdQd8L884KfVQdTqK2b+DI9sstao3H2ySHcX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/L1QEcmm+nS2UMsTA7JEvA8zYF5uN3RK94NCoArjy+mvCCm0pf
	u7lPHa4Eo6bwTrcEe3UciEsRS9EdkssRr3j8Tu1kX2/KALl13vgziCvO
X-Gm-Gg: AZFdTZcFd44SAewsVG3YFfgYHleSIkJRZxUgQpDTkwiEDBFnN2UcADhszzcfXsQeFdS
	Bw16b/V9T/sE0wyv3J6BrsheZ0PZYuDc+QaPbB/UBE5OYZyQoBq9eTs6XkvgIn4ofpf0osuvxpe
	qn1ntedvk+eyMIdS49wl1VmCmDU/jNvpcj2urtmNGW9rZELA6Iy/oknlsdiirdhf7CLkF0ivUDX
	mObqomVjc22oPNtp5QmoiLrcuvI+ljr7S7O+O8YyngFm+xwQKVDys2hgWfFZap6Y79ZbMqH7Qfn
	dGMSgarn4Keb5F9lvPRz9+A5QciORO3u/pJ4Tvde5cS+L9h9VcHBU5TphEHOVWpOl0hDDLNu8t7
	PQejU+WcWMkcUVSao1beNwp4CRoQ+i25LKx6WhFceQrn+8rfk1T7s8GOHxttJTzLU0lYBJymrDz
	5gP8gPD22MxtKVE3PXu3uLr3GwCRHMCSAOVEbO5N7ge/dNagn7rlNiJiN/QEwhnSmWSKbbg3VBZ
	LiTuaT6vzmr1zayBs904/Xa9RCybs3OrRzxAy8Dg6/u1smCnTh6Q1TyTPI8GrjJZQDS5VKYMe/0
	SVqw0+X0orytCNET8uW6bPqehB5edoAjPrgBtKV8+uBCz534XAmGg006AM8mO2rwL2/o3oefY1B
	5ZrQvfvu2jOHoU6O+uN+6KSB7hUFhTCyeu4m6UYVQ+A==
X-Received: by 2002:a05:6300:6d8a:20b0:409:7f7a:2933 with SMTP id adf61e73a8af0-4097f7a29aemr18830372637.19.1796274629318;
        Wed, 02 Dec 2026 21:10:29 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw. [180.177.145.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm23721870b3a.4.2026.12.02.21.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:10:29 -0800 (PST)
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
Subject: [PATCH 3/3] drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in prepare()
Date: Thu,  3 Dec 2026 13:10:11 +0800
Message-ID: <20261203051011.447841-4-hungen3108@gmail.com>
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
 drivers/gpu/drm/panel/panel-raydium-rm69220.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-raydium-rm69220.c b/drivers/gpu/drm/panel/panel-raydium-rm69220.c
index 3030f8b89760..ce680fb38798 100644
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
@@ -237,20 +238,13 @@ static int raydium_rm69220_prepare(struct drm_panel *panel)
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
+	ret = dsi_ctx.accum_err;
+	if (ret)
 		goto err;
-	}
-
-	msleep(28);
 
 	return 0;
 
-- 
2.43.0

