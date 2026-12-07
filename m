Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659910;
	b=x9N0W+NxlZ3Y5D/2nhNuAE7cnWY/GXA5ligBJrgZIQMPiSNYTgJD1LwNOh2bDr2OLGc8
	 4Ums//t38D3TfflWjbBhN98NT9p3ED3YF+7uVeNe6Z9CkpvhNQ+PjZpdgwlyvM74bzpdv
	 MVCSboCRMrVoJLFleGpXEGojwDgm+s1Uhc60vmLnfkfzLwHpPbHJh0MyQBYwW2pOS0JGo
	 WRGhFWXKqVoOhXstm9IRD14W3ueciJSq0BgyDy/sO1TiYZF/cnR8T2BIfWSD/QCzwwPDP
	 6lkm5YbyLLkMwLCpcY2gj9xcpDCSjo0noJX8iDZHA+mb7du4B+2Xi3kBaqW1DJ18fXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
	b=GGSxjIw2emSEZtNnxcK5giX35483WLtlsIRfYeAFqkx0dQnlVxZzr5eMDhvkKDsfVSat
	 mWw87FIJ/UiaN+isrz/1EpRhXLw0/j+6aTr50wJ7yXdZqn6kx85GD1EZL9QO74Hz46qHi
	 oivu0k1/HSj5T89yZPNnDys/uwNhxvWBsZT2TOne+sYmU4GhDVgXJHwL/gSNgdxloLgiG
	 d4x758NTXigVxhALEaiGgV+ZY5/2aOGd1DPbr82+lmEJIIzP/4MW7uYYF91sZxIVIV8P6
	 WDekw/ObLdNfhoFgj+/tZ8RBz9XmYAKq3IUwsA9/C+d7ANgQPYPAhqWnSDIVUrtvVsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MIxky2bl;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53203606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53203606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MIxky2bl
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso31352055e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659909; x=1797264709; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=MIxky2bluo7Z/EbrgmdVvDDiQhkAdQHMZSwK+oqfgRqNz/mc2P8Q38PnhtBxjFyN/0
         JOqBclD8/AbKqKPJINWKOByF0dWXOR7aoJrLNxeaeMWVDdtIj0dvDv+vfOi9t9i4evtO
         t894s4WtKMgbfMcZ67f5Rbos/B7p1S0EhFLzTEcCYbbSLuwfthIbGR8dviJ5o+69VfXU
         CjYIMUDPhGZkpRd6u+GwaKi1NxLJjxYanBAVJCb4rTx5710oj0ak2TzHxRKtCBcRZyXc
         mvIIYZU+NYPQGJBJL3JQyB5w63eAf78koso8jdh8jqFcqu1Mh1TnYE2PX4kWLsyISGrp
         oXcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659909; x=1797264709;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=Wf0fJECBIcmw46DBC6GPVTP8jfkgRlUvihlJGYBKLgiuwhFhW908nIizrOlZB5IgnB
         8K1Nn1D6LDXwVWUznqs1CVGdPaRIL9E6Tc6DsxXIXKGV8pTy2OpbACiM46zwg9X7v2h9
         2Ud7v+73/tOrM6orIpush9+gMdub+KwgrkDC17ZGPu+DzB9xd+W4pf8bpyBLg/mST3Xy
         mTGci7yRhPSxdUa52SVq4a2pzNpIYpdk4HlKEe7AApK7hY36qM/Q0jQzxzUFik3Yn/bb
         d7C59lntrK8nf42MS+fpndnDq+TWpdCH+owHHbnJlSgg5D+KRpHjDhUVmtCty1CnQQRG
         n9XQ==
X-Forwarded-Encrypted: i=1; AL+hErHn9i+1IMsAPAy2yBit5hHuCefYrxcAqJOUQPrhZ/0uRTWjfyNe2QQ/VgjWKHbuOoQo5URw9W8qZYMoEz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vxculz+RLytIEut1clzxtAy73n+Be7IxT6P86R12AYJQXa1V4
	+VlN9xHve970KN/a55wL7p6as50Za+krbSZyPJ4TpCSYrgGccLtVs+AG3NWka8Pfdjg=
X-Gm-Gg: AZFdTZcg6koT59pLoUGHy7L8HfFLxXKSjA9MS4R6G9dT8jY6hJY9d/4WTneeetaBeIz
	JIw4OCvQHxkRgER4Qa+nJjkW1+DW8pcWw/hSyzG7NvHzeqgXic4Oa7zT7rpabmRn4Q3Vzvy5PkJ
	sCsIw2S0g2CPFDQok2ycvK5dTFNRS+u6c7nWCn6CsuNq3HSte+llILZRp6jSL5w6aDGsoWsqHJA
	NegkuYIb+GrS4O2jkuRYKFQHhgu9k+diMHgZRouD+FGSaOMr8T5qE5gFVprjSzT43EWML+6/bY8
	3pls9MTArixQzqKMepY823NVKzY9c/36IMt8EYDVaMIXNaDhVFnuMyJr7UCoH7uUmXrLbYc5SER
	tEHYIQW2PG39Jx2q2AzAH8iCvkYwSSRLoFvHwAetpVBhpz0pV6h46206s0hEZdg3GZIGKWOvhAl
	7af/Lzo3lZsg6MymrEqOiRIJvwoC+mTvCFiwO300limEVx4UhfZJZiAHEv/cqD8iIUNw2Si9ZwU
	bVXjCzDORxnIOssqcT2/oX8BWm09nJ8wYTfh/oPQYlOIJMM0cZttKKP+JM2KgJJ3a35uqsF/he1
	YO+G2dhwgGJc5stmISCA+VLRxLlp8LIKxs4p97qNqSDnDKsWtt4=
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr240280485e9.8.1796659908653;
        Mon, 07 Dec 2026 08:11:48 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:48 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:48 +0100
Subject: [PATCH v5 04/11] drm/meson: parameterize the G12A OSD color matrix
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
Message-Id: <20261207-meson-g12a-osd2-v5-4-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=3454;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CSk6fkUMQbzZ+tyHMEaxDS4cwS6wCf8N/BsIr7ZcG/g=;
 b=6cUDwx0M2GMqiepfHlAnOgW6+LDW1JRQbWh6kqdc3FWozi3Flom3Bw+QEBE42wgznrHo2JDRo
 ZTlhdjMPSieBe3NhwlaRfYL3Nyn682PXh5w8XqRgOsevhX/8MuJqK84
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

