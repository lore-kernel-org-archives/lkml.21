Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611149;
	b=Cnv989McVmEsE9LehMRKDJL0BYcj/lJNAI+RwZU+XQ0afkT1z4m2W50Yg5G52znEvyWJ
	 1qOiZ9neDybj67AU47ZEIzXFlWdDG2FXICr28oir5vJspBxb+N8LHJSQrCRQl/pDMW4g3
	 2kyrfOKQQ9mIFB31+FXbefK03Gp+UW4YLTKO38WA960X7RoCktJhbBtikWNWdnoR1t6Bc
	 dB1wbO6gtZ6CFFZTb7+yKtxmHSCuOBJ9DRmA6ZXjMmAdSYh9Dz7DUZV33vNckAPjW9J3u
	 d8WeXbuwyd/Bx9Q/mjHCNrTZxXXeMxfXo7xRDpqN6CbbEqrRcRSpJ2sJCP5kUTbouag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZfrhKz2KiqiaKKK7kjo8wT/dP5Qfvh6QApzfAVJ+qqI=;
	b=TuB3m4yfRWi/z9ejSe7H/2XJLDsDaem1umwtBUWVJUKU0thHdB5vf+smF5+yJ6aBkNXA
	 IFTkcF1v5MGk1jp5nyJOklQZYGOgpZKhTWK/Ew57yuZw0bk4jmrMAyrqPvkJ5Dem5EiVa
	 YD+A8vYiww3WvLFj2CZblA3OiGjX1HN3JBkIeTDuYiMW1W61dGZY3ayYz7Zet1ZXk0JG9
	 N9ux0IuWxk3P5H3qiAKBndf9eoPonPbp4B6nSh3G+Kt9w0exWWrX0TcQczyQYDeo7vU4F
	 2E86I4BXbLOYNe8VoyBohPMDeNtbNMwajAxbIsEHM90JUaEjJ10JmxF1DBq1BaZxQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSuCnKDu;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349CD606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 349CD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSuCnKDu
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso19974201fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611145; x=1798215945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZfrhKz2KiqiaKKK7kjo8wT/dP5Qfvh6QApzfAVJ+qqI=;
        b=NSuCnKDuRGWqt64TYrp2SSd+msBri+VwTIk3bd8QDvrokZM1TfVj3BQOB4cWTBly2N
         zT2E5CmWYGyBg9Lg8Bl4yUkLvq0Fw8EzGrQlfJIUBSk8MjDIXv8qHoIIBvKN9FZVSHJR
         3NSJFEyLxUl1ayA270/RxVNoEFzTaWNtYBjXkcaYnkIpBxVaY5jii2uz8J5vvO0Z0ySs
         V0b9asYZfgu0ngHlW0Gzph0AT3Nlt57py+cPJkyCwY4kgPwWPc9w+4GM/Ju3SynPjEI+
         WlAfJj3cGw38VsaG3k1EIIfxUxtNSYKyU47krKBmQ0wU/NJxcnu0kysX1A1htsmqo+Jy
         QqmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611145; x=1798215945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZfrhKz2KiqiaKKK7kjo8wT/dP5Qfvh6QApzfAVJ+qqI=;
        b=Ex06P8k7bohhWy+OGFk4v7FfpULZ1f6TFXcIRvmENRwfPG1J2yByTUaKsIXf+7o/6+
         JUD4i87p0m9uWYG8Pcc5LQjAja3ffdIew4dSvj7farDD8K/8o8nW/Ls0DHxzU3ksWbE0
         HzGwQRN544zHxVr9++2AoUN84GpZ7K/3t6u6W71cMxM1WsO9gDys+Kv1tOZIbKsOpugM
         QWPwROQqSQml8bHlSN3IYAUFe35d0tCYq4mF8EtmIzurPMxZstA74chBfJ+ATGARcw6j
         hh29gYoCQWkgD4ubyZNwn0ccBoG5iPxEX1rmQ3rALY8lEo7LR+LLjUkHrrv8+9ge9186
         FAHw==
X-Forwarded-Encrypted: i=1; AL+hErEWI099zB8b1xs8i9j41+9YBHIyzYy17h7p4io/7BnLjTSJFUi1kw6tH93Az1Fp+la3kbXfuvZ9TLOExqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/zp7PAQTAR6K457FD4wu2YTC8V5YHdSedNPiShWrcWKj5KjnJ
	EMueOdhKhL508HLCDo0JJebuCVEcYxHB8EhB2wIRZDOauvHhu+7eL+Y+
X-Gm-Gg: AZFdTZdEYDciMGOz1VAWLCxtvHgYXolZSCHYFFI9iSa3fGyth8yxjXYXTTsNOLBq2Hk
	S4O49CWhhX9dxO7qjWuiZ9fJ+bxsGtDoGrtId+87NdXZWn5SVFwvLcXUYnZsOdw6baRSyZbhzEt
	Kxe2frky9bPWQXHQDU8EevG7jWXd+r6A+l3nHlMCKhf1smFRgIG9qpxsKJ/FQXlPBAWoCbyGDly
	xHJuZtRLNCg2XUHakhav+BkrCHiKH4xIUm6FXcXir5y/D28xWKyktedi4ZLAXjdMeIDuyMaeTtp
	Qo5hP85cbcm4FLVkcCEVhCq7sb5XuDKxftpnCnJ0akINN22Jwq6g2weAiTQ7m6X72JI9cuOjkIo
	Ie6RDpRe9XhCru6lo7xTF454OlS24H76S/hNfFZ4aA40M03qve0BifbRMPy50mCUcuGqMrXyBX0
	xVZ53TJm/bdqGaTDGB8RT3AMqlPeEchAbsatAIw+U+eQQBtKtubs/f3J4qjOgr++v57zs3oe9IZ
	l2F8JfF9M61psYnxI8/qe0bWKQidhAPQgJWz1SLUlS6sMVZf93OJQhCpkRU7L2+EcJFxaJAQtmF
	IwAR3dj5ziz7Sop0REdY/oHd5QBF7AJj2pqlSA1/kBC7hblg7KlvDT0CN/OQucu4HxXTc9sgmjp
	rH3bhzC5+YiiTyfnGuLvAtiZUQUXAdEDy
X-Received: by 2002:a2e:9a14:0:b0:3b0:277b:5632 with SMTP id 38308e7fff4ca-3bba55fa2cfmr13120501fa.15.1797611145316;
        Fri, 18 Dec 2026 08:25:45 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:43 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 05/13] drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()
Date: Fri, 18 Dec 2026 18:24:59 +0200
Message-ID: <20261218162507.144870-6-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Switch from the internal panel command-sending macro to a generic one to
improve code reuse.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 89 ++++++++++-------------
 1 file changed, 39 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 6fe9654a7c3e8..526ff7b9466a5 100644
--- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
+++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
@@ -34,19 +34,6 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struct drm_panel *panel)
 	return container_of(panel, struct lg_lh400wv3, panel);
 }
 
-#define panel_dbi_command(priv, cmd, seq...) \
-({ \
-	const u8 d[] = { seq }; \
-	struct drm_panel *panel = &(priv)->panel; \
-	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
-	struct device *dev = panel->dev; \
-	int ret; \
-	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
-	if (ret) \
-		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
-	ret; \
-})
-
 static int lg_lh400wv3_prepare(struct drm_panel *panel)
 {
 	struct lg_lh400wv3 *priv = to_lg_lh400wv3(panel);
@@ -73,54 +60,56 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 static int lg_lh400wv3_enable(struct drm_panel *panel)
 {
 	struct lg_lh400wv3 *priv = to_lg_lh400wv3(panel);
-
-	panel_dbi_command(priv, MIPI_DCS_EXIT_INVERT_MODE);
-	panel_dbi_command(priv, MIPI_DCS_SET_TEAR_ON);
-
-	panel_dbi_command(priv, MIPI_DCS_SET_PIXEL_FORMAT, MIPI_DCS_PIXEL_FMT_24BIT |
-			  MIPI_DCS_PIXEL_FMT_24BIT << 4);
-
-	panel_dbi_command(priv, 0xb2, 0x00, 0xc8);
-	panel_dbi_command(priv, 0xb3, 0x00);
-	panel_dbi_command(priv, 0xb4, 0x04);
-	panel_dbi_command(priv, 0xb5, 0x42, 0x10, 0x10, 0x00, 0x20);
-	panel_dbi_command(priv, 0xb6, 0x0b, 0x0f, 0x3c, 0x13, 0x13, 0xe8);
-	panel_dbi_command(priv, 0xb7, 0x4c, 0x06, 0x0c, 0x00, 0x00);
-
-	panel_dbi_command(priv, 0xc0, 0x01, 0x11);
-	panel_dbi_command(priv, 0xc3, 0x07, 0x03, 0x04, 0x04, 0x04);
-	panel_dbi_command(priv, 0xc4, 0x12, 0x24, 0x18, 0x18, 0x02, 0x49);
-	panel_dbi_command(priv, 0xc5, 0x65);
-	panel_dbi_command(priv, 0xc6, 0x41, 0x63);
-
-	panel_dbi_command(priv, 0xd0, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd1, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd2, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd3, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd4, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd5, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
-
-	panel_dbi_command(priv, MIPI_DCS_SET_COLUMN_ADDRESS, 0x00, 0x00, 0x01, 0xdf);
-	panel_dbi_command(priv, MIPI_DCS_SET_PAGE_ADDRESS, 0x00, 0x00, 0x03, 0x1f);
-
-	panel_dbi_command(priv, MIPI_DCS_EXIT_SLEEP_MODE);
+	struct mipi_dbi_multi_context ctx = { .dbidev = priv->dbidev };
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_EXIT_INVERT_MODE);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_TEAR_ON);
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_PIXEL_FORMAT, MIPI_DCS_PIXEL_FMT_24BIT |
+				 MIPI_DCS_PIXEL_FMT_24BIT << 4);
+
+	mipi_dbi_write_seq_multi(&ctx, 0xb2, 0x00, 0xc8);
+	mipi_dbi_write_seq_multi(&ctx, 0xb3, 0x00);
+	mipi_dbi_write_seq_multi(&ctx, 0xb4, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xb5, 0x42, 0x10, 0x10, 0x00, 0x20);
+	mipi_dbi_write_seq_multi(&ctx, 0xb6, 0x0b, 0x0f, 0x3c, 0x13, 0x13, 0xe8);
+	mipi_dbi_write_seq_multi(&ctx, 0xb7, 0x4c, 0x06, 0x0c, 0x00, 0x00);
+
+	mipi_dbi_write_seq_multi(&ctx, 0xc0, 0x01, 0x11);
+	mipi_dbi_write_seq_multi(&ctx, 0xc3, 0x07, 0x03, 0x04, 0x04, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xc4, 0x12, 0x24, 0x18, 0x18, 0x02, 0x49);
+	mipi_dbi_write_seq_multi(&ctx, 0xc5, 0x65);
+	mipi_dbi_write_seq_multi(&ctx, 0xc6, 0x41, 0x63);
+
+	mipi_dbi_write_seq_multi(&ctx, 0xd0, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd1, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd2, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd3, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd4, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd5, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_COLUMN_ADDRESS, 0x00, 0x00, 0x01, 0xdf);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_PAGE_ADDRESS, 0x00, 0x00, 0x03, 0x1f);
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_EXIT_SLEEP_MODE);
 	msleep(120);
 
-	panel_dbi_command(priv, MIPI_DCS_WRITE_MEMORY_START);
-	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_ON);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_WRITE_MEMORY_START);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_ON);
 
-	return 0;
+	return ctx.accum_err;
 }
 
 static int lg_lh400wv3_disable(struct drm_panel *panel)
 {
 	struct lg_lh400wv3 *priv = to_lg_lh400wv3(panel);
+	struct mipi_dbi_multi_context ctx = { .dbidev = priv->dbidev };
 
-	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_OFF);
-	panel_dbi_command(priv, MIPI_DCS_ENTER_SLEEP_MODE);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_OFF);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_ENTER_SLEEP_MODE);
 	msleep(150);
 
-	panel_dbi_command(priv, 0xc1, 0x01);
+	mipi_dbi_write_seq_multi(&ctx, 0xc1, 0x01);
 	usleep_range(10000, 11000);
 
 	return 0;
-- 
2.53.0

