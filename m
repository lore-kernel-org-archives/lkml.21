Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371866;
	b=141mS+jdUQXQAckcZ74TZIValuiQVt1OjdInC6XKB/Z0ST8p5aKLkuiBhBG24Wgik25m
	 fv/TRhTi1m0YZ8YmI4BdswyhPmQrp34M1yCuB1U9r6/WhDbG0g/8iv3OMicZWI2rSx+9N
	 DqC6yHdSzKPFU9M8fvYUa746cVJNnDk94t4wX5AAm3PSoeXjQqsW8m5lMzsenmDnGQErc
	 g1jz0Iv8TSHgbNVi67uvqemrPjhno1iPRHZNOhLY6mb2483M8W16dcV8CAaQ7l78FLphA
	 Q8yUVOYjOG9D8Pwr9E8P/0hulzq/LXLrfi7NC24qGFcp5k7r4XlxgYTPj1MWCOewptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
	b=zyxzMdjT0SWxD79QqRQ11QWmkfrUpwilfOzXKHkoyr2bkP6FM362tiXFGr+93sOs5xAH
	 XOaEkeLB6qROgwwo13xouLIpMMm043zE6UcA2YhHsM+RfMNl1DtNakCORNXL3wz5ssRAs
	 3yZKh/gvwbkTjgprHFQ7OSHUxqMRS5wKlTa/PbF6AXhFuIGtKPgYo5NwyCdFpuU5BHXCR
	 sT4irpRylglgWmA00/J2w6cYx385EjXkwTvvC/RT9tbi9fn8id/h8V/rlEaj+7BHeN6T8
	 OF/rVQRxGCQEajzmIGldEDk186C+QH95TZe/Muqw60B0+AYlaur+rrZPUNBTYBfw7LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nfGza4Pk;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6304606A689
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6304606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nfGza4Pk
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso5757535e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371864; x=1796976664; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=nfGza4PkH+p3m3qZTvCNFqsOLsa/Iv+0SVvA30Op8uoUVpDUoRibefs5an6hH2XAar
         SBFDIdJ4CGDyucsO+RyNQu1vqpdzCb9Y8UKt0nhlcXFif2qFm+kHE108oHvKr8IhSMyr
         hJQMz/KsmnbXduGivrn1vom1WC75hkjZrkzaMnQkTQwszs4JrR6wsbRrfTKqqVFhBa0v
         YQazxA/1+jgzD2eTfIqhbWzR1NyX1PMi5KlDwjJ1ivDGqjEopoUxSKMqpy48S4FTCqC+
         bKmOeCtuP5yUXQFSb1/tNieTJBRAJQV9To5BMrjtrb6LprH5b9oxAuGsojnFxZPxIfYg
         U9mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371864; x=1796976664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=sslbSI9D8i+dijhNRwO4nFMoQlYyiPLKlPmWYxjh9X8Hq3oUbGeJvNBizqBJoNznlU
         d3kjZtSxsgl/3lqddmMeTe0ZnwD3GLzag1Gy7Qc0vL1IljX8Ww5MuwqlHztaPS5NUtCB
         9yPFsFRClm9AM/9S+1Ya6FoayjmadJAUO0zvfXZWOZ9mlZlaxP/x7iv+li0gGdbDpr7+
         w4IRTpdwwVQQfpUpxRw081MWwXkAmwkzwz8U3KEs8UVUALU4lTNGL2tybjzeJij5nU+T
         gyRYoA3utlRl3aAlg/de0cApuLex7jIcw5vwNwo+lA02bhymtui6smdSG3Jh9oEyXtkJ
         l1Eg==
X-Forwarded-Encrypted: i=1; AL+hErHZlX6VXCyngB4QHPjIUFUjkbqCkjQ19bDmgJQifgZ4wDoe4NOAnvKXQN76dgw59PgLfRLJQFHJIbiuIGE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uqX1c2YIeg1qw5ASV/HIOcH7aaMnh6b6Vsin4X2546LiZSyzw
	DlagnK1gh/UE7vcV3xlops044/GupxClyQykkTZqsTI1ujPk55H1+QKqvkSCnxaxEAU=
X-Gm-Gg: AZFdTZcMLVH5C2dj3TyqD+W5f+sjlQ6gmsktsq8rIOG9GH0pZ9nOVoX+v6EvgkLC5+G
	v9gBzOdEGM0kYAneFa3Veyn9u09Hwnld1W14BArmgQ0LoOvN+k4mMnxn4zeWuM5WGdFcHTQw9fY
	TUTimF4IIrij5WETgw/pYSs3AurPQa4YgTzz2AaknSjq7WnBeWYz3D5d8kKv9TeWVHAcDTGEcbF
	0gsGI0laRTcbIs0i9N6G2LVvnDcGLitosH6XdicmDMw5n/j5tw6PKKxZDMxyIBVIBqc3V2vSsbu
	PVO9EKG3wQ/jO47FspAoYLU9G8xZbjCCxJeSIaKJMiqgOMvY/15EC89pR929Q4ezM/KBycxndD+
	RULO7E2DsXmzjC2eSRiP+JGzTpTP7A1KVQJ+ObNj2H/1TIyvssg0ajDezS3SopSF8pnb1NmlIGj
	ikzXXUWvFOsb+2s6ZiSs9kzLe9kgG3BWiXaiklCJ+MINHsdQSWdRbTIqEnnNf00MqsyChBfBIu2
	VlGM9cJ0rSAUjirkuyau3/Tk80m4bqku0GKFTeanesTcg9YLckCcoErS7lVKSNN1JlxIaL3ZkU1
	RGFGckQf0cdbZ6cu70r4iFLW0AJom2H0wFWZFjt909hk5/nS2D0=
X-Received: by 2002:a05:600c:8b4b:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bbeb8bf232mr20493835e9.22.1796371864534;
        Fri, 04 Dec 2026 00:11:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:04 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:05 +0100
Subject: [PATCH v4 4/9] drm/meson: parameterize the G12A OSD color matrix
 setup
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
Message-Id: <20261204-meson-g12a-osd2-v4-4-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=3454;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CSk6fkUMQbzZ+tyHMEaxDS4cwS6wCf8N/BsIr7ZcG/g=;
 b=oAbWnxKPpn75UdC0k5SVBYZMWnYW9MxquXw5ECiUMWhETMRnLYpaQP36F2Xek5uA3gYj9oXdj
 chL9YwR1lRxCf0eDHiexWZy/akKHn5gBi+2QPnkwuKhbynLa6alLOGX
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

The OSD wrap matrices have the same register layout at different bases.
Select the base by OSD index so both RGB planes can share the CSC setup.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_viu.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
index 2716d970fe8c..f618e6ba4731 100644
--- a/drivers/gpu/drm/meson/meson_viu.c
+++ b/drivers/gpu/drm/meson/meson_viu.c
@@ -78,32 +78,33 @@ static int eotf_bypass_coeff[EOTF_COEFF_SIZE] = {
 	EOTF_COEFF_RIGHTSHIFT /* right shift */
 };
 
-static void meson_viu_set_g12a_osd1_matrix(struct meson_drm *priv,
-					   int *m, bool csc_on)
+static void meson_viu_set_g12a_osd_matrix(struct meson_drm *priv,
+					  unsigned int index, int *m)
 {
-	/* VPP WRAP OSD1 matrix */
+	u32 offset = index ? VPP_WRAP_OSD2_MATRIX_COEF00_01 -
+			     VPP_WRAP_OSD1_MATRIX_COEF00_01 : 0;
 	writel(((m[0] & 0xfff) << 16) | (m[1] & 0xfff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1 + offset));
 	writel(m[2] & 0xfff,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2 + offset));
 	writel(((m[3] & 0x1fff) << 16) | (m[4] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01 + offset));
 	writel(((m[5] & 0x1fff) << 16) | (m[6] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10 + offset));
 	writel(((m[7] & 0x1fff) << 16) | (m[8] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12 + offset));
 	writel(((m[9] & 0x1fff) << 16) | (m[10] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21 + offset));
 	writel((m[11] & 0x1fff),
-		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22));
+		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22 + offset));
 
 	writel(((m[18] & 0xfff) << 16) | (m[19] & 0xfff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1 + offset));
 	writel(m[20] & 0xfff,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2 + offset));
 
-	writel_bits_relaxed(BIT(0), csc_on ? BIT(0) : 0,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
+	writel_bits_relaxed(BIT(0), BIT(0),
+			    priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL + offset));
 }
 
 static void meson_viu_set_osd_matrix(struct meson_drm *priv,
@@ -426,8 +427,7 @@ void meson_viu_init(struct meson_drm *priv)
 	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
 		meson_viu_load_matrix(priv);
 	else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
-		meson_viu_set_g12a_osd1_matrix(priv, RGB709_to_YUV709l_coeff,
-					       true);
+		meson_viu_set_g12a_osd_matrix(priv, 0, RGB709_to_YUV709l_coeff);
 		/* fix green/pink color distortion from vendor u-boot */
 		writel_bits_relaxed(OSD1_HDR2_CTRL_REG_ONLY_MAT |
 				OSD1_HDR2_CTRL_VDIN0_HDR2_TOP_EN, 0,

-- 
2.34.1

