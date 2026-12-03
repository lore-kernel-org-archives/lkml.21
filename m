Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327918;
	b=fZHOkL3S9TCuCdJPoHsT6qVQV3ybVU0usva3RTYDOSfvHe2LmtdzYqDMuOBf6HJwjJjq
	 bhcWu7A/PFi4ar3SGGSZ4hbhIkWKo1nPhjkDkqxjrdlLFLOHM/Cev/X0bVejD6T9FI/Xy
	 txe1kIJZulvo7ubEOf8PRzAcBhw5KDScF9/GrVTK9Vm75HDMy/pt7xOgOgjBnevUs0gBe
	 IKer3IFSsNLzdnZZ7Ze0y9hrQVdJ9jvT8S2F3Txjk/CZ5svPKnUcsmXq04c/Ff7tNNyCH
	 QzT6cfztkXFlkC/YTZk+MwkduV6TVE5UVcX/dW/VKixIjsErZ3buHh0qgJExebjnWbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
	b=2zK1GwT5GaPV+yiegI3jo7pzSdYu7mnXAQno/tlBAXNHmdWmGqi4Z+WRgovIQv0lK42q
	 AdrzPsfN0DTDSfQF06YGun9T2I6LMEPQ5/109+DriytfkSN/aen/wKlQDVadpdwEADorz
	 pmfrLwfDHZkL/tsMUMfD79VQ+xBqMtKo/XJJExcRWLHytL8esJ2IGQS0ifH+G3TrAG/mx
	 BYPx2F1kAbYMJsPMzEGSLZBvxvNu6eKZZDKLbH/4rikU0P8Wqmlh5ltq7NpNYjeBG1kpd
	 JbTbGjTdQuiukabbPhMhqVsUskWkmuEsy744X26xr17Z9IL5A/4zki7zzKBGeYP8B5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DMyCehdD;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59E4606A684
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B59E4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DMyCehdD
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso1099185e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327916; x=1796932716; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=DMyCehdDnXpJhDm6DD36PrrHbshCUfUmU+5ehGwkrjm4xkG+kDnLAUrTgNkMn9Vg7c
         z1b55DIOCiR7sOQ6l4u26Qulk5HMI1G6I9uJneGEebHfy8lMvtZ6x3o9wTXOEQyzFykZ
         /V7GPIjrsIjJ+wOOWWGHsR3MW6chqoMvdoEneQamzpcWOjE/DWiorsPFwXMJDXeOLhLz
         CMw6xnB6e3mn2ww1LRea6yalI+Whygl56Ri8ogFWuAHrt2+NSfBRsasahAZc0t15oXug
         4Daeje+FDHbcDA6iw7BdbDaUy6f/fnm8xEwraVQCUtlL6QjtN7LlMBOWEuG6Ygd0j+h1
         phlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327916; x=1796932716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=J/emgZiFPN40DeRaLKF4oXBs2VrAha9qc9EvouBWP+3nRxG36JoQZQLIOqdTXCdSaN
         Il3KOGy69bNoOS+lUR+wAA0hsY2PQh48iuygZBVhrpxFoa+kfYGWBSX/RYPHw9umZNNd
         rkj27o1oEsJGpLytfYnOndUGjS1JDGgihMUxVcBqLis/S6FjlgcG8DCh1SUShiazRfgv
         WkftWM1BFndbABajzHDZtx+zaGK+WoG/grPZ1sYNH+5PoJUxOviGKg4M2NQyZFSlDVvH
         pOYT3x6Ge/4BuxCnfdYzlrCMQ0xaWslWdwZlOXe8N7A0+DP/tmX2KVavgaRSQIt4etG3
         pJtA==
X-Forwarded-Encrypted: i=1; AL+hErEfnUw66oeafVLCSqEe8vOHiRTyiTfP1HEaoaTYp1+Ic+g6AOL/y/7k51NAdM4scPzNA/dEuAn2raG+e0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xSfpqsKQSFLBhYlIiGWcfySHOw42rX//RHcIQGFGu7M3nVLHx
	aRPw3xsorcRLkod1DSTlr6XzuVrOphCsSBE32BFAh3LaYP+X0iDaUR1oAOVJfgQyJis=
X-Gm-Gg: AZFdTZfoqRxizGGePQB7hSKpC9USz0qHHg1gEFNFWaGr9FRE3M3yjxBocq1h2Y5eHem
	w7POYqD6UJReYdu4IM6altfzH/YQwquPKElTsnO12DEKJ+nLXkyRpIkqp31IVIIrEdua6ALgY4Q
	PLX7qMXiA0kj6vGYZVWs4EAkJVvy31aLKg8rg3ziTdIX8gi6QFg30weaq/eWm2ccymDDGUTClrM
	ad/hWKWa5tjL/fPMy/9nJFMDx1g3fWzi1FQNzDnd3PtV8QEAwzwM58b/1LSAmYBMASbMFoeeUno
	uzUr073tzDWX8En4JrzYxK9KzYyl4xohmBZfa724jILlH5wglZSDtPIQcESFoIlU/BwY9el56T2
	yie7kqdk23rz/wI9W7nFBvZLfWgKFng9Ccfslvupe7Pw1PRF29+ecpZqosrmr+J80JMHJ/lgrQs
	QK6gIa6wt+NnAFe3pY5vm7+mWjb/Ll1Qjnl6gge3+sOqFbzTXSXdS2+GzlMqCwkjeU0gb0S4g3r
	sgn6YoyVhV64KD2wlDhGJ1D3SRA+2L/JlbrlpcMdibGrFDc18314Er8hIhk2mtwvT+wxXQt1I8N
	cNSUYQRpAu/1U4HbMZaVqAOBkbZbfmJOFrW8bWqg6JkrxMXnkZY=
X-Received: by 2002:a05:600c:a086:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bb88817ef1mr906166535e9.24.1796327916287;
        Thu, 03 Dec 2026 11:58:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:35 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:52 +0100
Subject: [PATCH v3 4/9] drm/meson: parameterize the G12A OSD color matrix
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
Message-Id: <20261203-meson-g12a-osd2-v3-4-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=3454;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CSk6fkUMQbzZ+tyHMEaxDS4cwS6wCf8N/BsIr7ZcG/g=;
 b=mKsMMeItudcj1GkT74sJnL7vIYkzmEbCGbrl9m33he76dbWatXea526BLd2iYsRZb8wuCcxUk
 0WkFf+AkxhTCjSrsrFfrJU/6s7ymFYWR+RffOaTtPn5cYcknnyyk71d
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

