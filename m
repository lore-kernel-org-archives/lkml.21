Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327916;
	b=IgRui1hsLGCYf50avF544f9d07LvdP7PK5Q9YIz6pOPEYtyV5YuCWR08esvKS9KhYNlU
	 /nyfgA6SS0KZLimqh+rmYT7sHUfO5ZWDZ0+EiwOskYipDkiqC2A2bwZ2OEcAmFD6hPiM3
	 WSfg5/l+uYMqd7NfgoTF84fWrRDFfMwZfgGLFHejEwe106fiEVuqi+47DAANrkFGxIEJY
	 x8k0QvQK0pepDOriHY08JGt4hDzbcu0oZrKMl+SZ3X0kM6k8tpt8i9xIFSrM3m1B+ThMO
	 0tZX9dBpocTeTb/moKS3+sZ33aLNt9rQflulBe0Oc44FuYsljMPWA4suI5AjNaGYnLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=GopA6D57tKmilboL2qPGbnCtcRGwULbbrIQ71vPF3JI=;
	b=yTX+qXod6+WRcJdB28bXC/QrxQmBwaMsDlPaRWZL3wSEPGXtZ+pv058KhceWl6mVCxkG
	 xL4j0LBpjAqzUIEelooJ/hz1+pcJCni6jaBe8rFs9wDnxCsiwiIrtHlBNByByANAFVUVY
	 7nLLApUBVML3KGeDfdNJsRXkiCM8wPyc77laKdqZjYR7IgbjuAfueo3wi/kXhr4hnpATs
	 uLLRzBk8zfEy3FyOr1UOEp4eNLHIPbxeflZ53UH2e75lFhI/JVdec1OagQ03ekrKV+RBT
	 KpVS9pEDQDSDytsn0qXSBovZVEfjlC/jWeAnqk/RigUQymHazbpyJYNgDSKaij9Q96A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MBNz+9mk;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CE0606A339
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37CE0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MBNz+9mk
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so1660025e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327915; x=1796932715; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GopA6D57tKmilboL2qPGbnCtcRGwULbbrIQ71vPF3JI=;
        b=MBNz+9mk2aAjSvgTTPYYTwtwrIJxRnpUcTDJbc9jq8PLuqvA208Kpl10jyJ2rGmwUV
         PXsaAJf6E/IgdTT2HxSSWV8e9GbkD7Kfdjc2LZVQDc4Q7GOPeQ3ZSz1ZretDm5NqvQ+f
         lXkcsRBXCi5gmsCnvnPMKWhJeaEMKcwSn5bhu2+uRarhsp2qkrW+LhSQP3uLaVww3qRw
         YkNRKBwZHDWsWAIQmdFNT1kO2AN66/qc9ioHEJdcMMlffbIHDXZORy0Bs8iwQ0MxU+8k
         cgdq3nZcG5k+Lorjo7sOzfZ2yHrDVFLJ0Uren1e99/8ls69xPb+ok/iHFSbL4jhWiNdk
         OjEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327915; x=1796932715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GopA6D57tKmilboL2qPGbnCtcRGwULbbrIQ71vPF3JI=;
        b=nmrwf0oUaOIvssm4kSvnFGr7SfVDYIA08Ff4W3VKP0rHnPtHbkBK/fOTodKsy3Gp2s
         Y8n1mEaXJ1c0zPiW3kp2YMe4Cc2z8hiIEs6pyEdMDEVWKo3C3+azaOIS6D7J9MR7NWzj
         +WTnbjLAwC9bLkHTrymtrpZznKmbpS/91vAUNC9tjqROPljbI+nbh1fr7kUrK6GBQNbY
         SBpTxiSHF5prZ1eF0D3Z4IXQtdalQz/0KahnrY42KkY+SGe35Sg9zMJC4hoaNZw9I+Tf
         hePtKGUci3rbzw28oPLDaEhFMmZNG01XRU4CMEK58X5l1sERjXjms9NstYA+S3oQ63E3
         qdRg==
X-Forwarded-Encrypted: i=1; AL+hErF8BVxKq3+4uy9nisnjYasFw4v5KY7nUwqwuAHUr9VmubXHTP6Uq5fKZZ36YyoOPLof4v5mgnQ65ttGxIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JvhdtYb0zCKOYdSpm69FYP39XHvBOMR0YQQxR9Q5hiPeBdYkT
	p4BaU49pA2M5wRTOFe7CnWc463xDxHYP3/T7uHD4PKYVYzZOFHJSGi2XsuPc1qphv/k=
X-Gm-Gg: AZFdTZesPpYQzgakIq1bPqIBU9fhVaoplw5U0LOgmnfOBAxUIXxdTG9YnZaxhqIqs4U
	crAX2gculLXgeiA9bLdiSiTvoFIPSPxAHl0fB2MnmrKQ3YrBtDs0PnFZt95CI8PweI7SgbomD/3
	QmSNJKjuQKjhxpVGPiLvxzB6qVy8TkccaFvD7dS5k4Rk2uxLAG6lQleGwYymssmH0Rzzn+PJ+sz
	f10tQK49OdwL+RQIKoPAaD4yDfJ3d0qbwESc+BZEg/J01KsVNM7wCB66436X0FQmwHdeThkC4lA
	iDWJVxJfK2HDRJ6VpS7WhRsQWL8NYmC8HFeU4z7ypgl50r8bBl4u9fHvKsW5P1kZv4HQrC1e0kY
	o7H9lTuNFFh2JbdFMJEA5lGWin6AbNjEe3ThS+egE3uFtz3MHB3fJeWISh/d2beudBSkaSGzVal
	2Sqp3sIEbkSUVoqSkJ55Gc05WUeOYmiIBWPma7K3h21VsjA/z/M4YA1a+7HUimZmhnRicNt6Ef1
	8u8gk9n9I/Rt/Eb9FCAO6bvmdrf/ZEETMVJ7uic3rO+6b9se7cQyXhmGQYQZ9/vQuvEV3DkDik1
	mg1qHGR3PeHafqRRNJhjvP6zCzGYkmyUszGz95V83jcwJWVoSe4=
X-Received: by 2002:a05:600c:310f:b0:4b5:d95c:2378 with SMTP id 5b1f17b1804b1-4bb8881f9b7mr921722095e9.34.1796327914573;
        Thu, 03 Dec 2026 11:58:34 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:34 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:50 +0100
Subject: [PATCH v3 2/9] drm/meson: isolate primary plane scaler setup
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
Message-Id: <20261203-meson-g12a-osd2-v3-2-2cf76729b5d5@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=9126;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=wK0hats8+YHEqEc6jkcqbdmgRQNY1K9k0oS3jWTwvL4=;
 b=0u2rb36rMaFgMLFaDd2Zk7NGMZrhAl1Qs7p7sTA2Ax8CHDZ1G7JoR/nMqMV5Xy24VG3uS89F1
 fQxOokK1b3zCleS/auDzhh1owYP4sm3ZtHOrQ99SgASeeOT28KdQ+Ey
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

Separate the OSD1 scaler from format, buffer and geometry handling so
another RGB plane can reuse scanout setup without changing the primary
scaler state.

Keep the primary blender dimensions based on crtc_w and crtc_h,
including the existing height division for interlaced modes.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 224 +++++++++++++++++++-----------------
 1 file changed, 119 insertions(+), 105 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 7174093227fd..0506e29b6ef3 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -131,6 +131,118 @@ static u32 meson_g12a_afbcd_line_stride(struct meson_drm *priv)
 	return ((line_stride + 1) >> 1) << 1;
 }
 
+static void meson_plane_setup_scaler(struct meson_drm *priv,
+				     struct drm_plane_state *new_state,
+				     struct drm_rect *dest)
+{
+	int vsc_ini_rcv_num, vsc_ini_rpt_p0_num;
+	int vsc_bot_rcv_num, vsc_bot_rpt_p0_num;
+	int hsc_ini_rcv_num, hsc_ini_rpt_p0_num;
+	int hf_phase_step, vf_phase_step;
+	int src_w, src_h, dst_w, dst_h;
+	int bot_ini_phase;
+	int hf_bank_len;
+	int vf_bank_len;
+
+	/* Default scaler parameters */
+	vsc_bot_rcv_num = 0;
+	vsc_bot_rpt_p0_num = 0;
+	hf_bank_len = 4;
+	vf_bank_len = 4;
+
+	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE) {
+		vsc_bot_rcv_num = 6;
+		vsc_bot_rpt_p0_num = 2;
+	}
+
+	hsc_ini_rcv_num = hf_bank_len;
+	vsc_ini_rcv_num = vf_bank_len;
+	hsc_ini_rpt_p0_num = (hf_bank_len / 2) - 1;
+	vsc_ini_rpt_p0_num = (vf_bank_len / 2) - 1;
+
+	src_w = fixed16_to_int(new_state->src_w);
+	src_h = fixed16_to_int(new_state->src_h);
+	dst_w = new_state->crtc_w;
+	dst_h = new_state->crtc_h;
+
+	/*
+	 * When the output is interlaced, the OSD must switch between
+	 * each field using the INTERLACE_SEL_ODD (0) of VIU_OSD1_BLK0_CFG_W0
+	 * at each vsync.
+	 * But the vertical scaler can provide such funtionnality if
+	 * is configured for 2:1 scaling with interlace options enabled.
+	 */
+	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE) {
+		dest->y1 /= 2;
+		dest->y2 /= 2;
+		dst_h /= 2;
+	}
+
+	hf_phase_step = ((src_w << 18) / dst_w) << 6;
+	vf_phase_step = (src_h << 20) / dst_h;
+
+	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
+		bot_ini_phase = ((vf_phase_step / 2) >> 4);
+	else
+		bot_ini_phase = 0;
+
+	vf_phase_step = (vf_phase_step << 4);
+
+	/* In interlaced mode, scaler is always active */
+	if (src_h != dst_h || src_w != dst_w) {
+		priv->viu.osd_sc_i_wh_m1 = SCI_WH_M1_W(src_w - 1) |
+					   SCI_WH_M1_H(src_h - 1);
+		priv->viu.osd_sc_o_h_start_end = SCO_HV_START(dest->x1) |
+						 SCO_HV_END(dest->x2 - 1);
+		priv->viu.osd_sc_o_v_start_end = SCO_HV_START(dest->y1) |
+						 SCO_HV_END(dest->y2 - 1);
+		/* Enable OSD Scaler */
+		priv->viu.osd_sc_ctrl0 = SC_CTRL0_PATH_EN | SC_CTRL0_SEL_OSD1;
+	} else {
+		priv->viu.osd_sc_i_wh_m1 = 0;
+		priv->viu.osd_sc_o_h_start_end = 0;
+		priv->viu.osd_sc_o_v_start_end = 0;
+		priv->viu.osd_sc_ctrl0 = 0;
+	}
+
+	/* In interlaced mode, vertical scaler is always active */
+	if (src_h != dst_h) {
+		priv->viu.osd_sc_v_ctrl0 =
+					VSC_BANK_LEN(vf_bank_len) |
+					VSC_TOP_INI_RCV_NUM(vsc_ini_rcv_num) |
+					VSC_TOP_RPT_L0_NUM(vsc_ini_rpt_p0_num) |
+					VSC_VERTICAL_SCALER_EN;
+
+		if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
+			priv->viu.osd_sc_v_ctrl0 |=
+					VSC_BOT_INI_RCV_NUM(vsc_bot_rcv_num) |
+					VSC_BOT_RPT_L0_NUM(vsc_bot_rpt_p0_num) |
+					VSC_PROG_INTERLACE;
+
+		priv->viu.osd_sc_v_phase_step = SC_PHASE_STEP(vf_phase_step);
+		priv->viu.osd_sc_v_ini_phase = VSC_INI_PHASE_BOT(bot_ini_phase);
+	} else {
+		priv->viu.osd_sc_v_ctrl0 = 0;
+		priv->viu.osd_sc_v_phase_step = 0;
+		priv->viu.osd_sc_v_ini_phase = 0;
+	}
+
+	/* Horizontal scaler is only used if width does not match */
+	if (src_w != dst_w) {
+		priv->viu.osd_sc_h_ctrl0 =
+					HSC_BANK_LENGTH(hf_bank_len) |
+					HSC_INI_RCV_NUM0(hsc_ini_rcv_num) |
+					HSC_RPT_P0_NUM0(hsc_ini_rpt_p0_num) |
+					HSC_HORIZ_SCALER_EN;
+		priv->viu.osd_sc_h_phase_step = SC_PHASE_STEP(hf_phase_step);
+		priv->viu.osd_sc_h_ini_phase = 0;
+	} else {
+		priv->viu.osd_sc_h_ctrl0 = 0;
+		priv->viu.osd_sc_h_phase_step = 0;
+		priv->viu.osd_sc_h_ini_phase = 0;
+	}
+}
+
 static void meson_plane_atomic_update(struct drm_plane *plane,
 				      struct drm_atomic_commit *state)
 {
@@ -142,14 +254,6 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	struct drm_framebuffer *fb = new_state->fb;
 	struct drm_gem_dma_object *gem;
 	unsigned long flags;
-	int vsc_ini_rcv_num, vsc_ini_rpt_p0_num;
-	int vsc_bot_rcv_num, vsc_bot_rpt_p0_num;
-	int hsc_ini_rcv_num, hsc_ini_rpt_p0_num;
-	int hf_phase_step, vf_phase_step;
-	int src_w, src_h, dst_w, dst_h;
-	int bot_ini_phase;
-	int hf_bank_len;
-	int vf_bank_len;
 	u8 canvas_id_osd1;
 
 	/*
@@ -241,103 +345,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 		/* Use the pixel's alpha */
 		priv->viu.osd1_ctrl_stat2 &= ~OSD_REPLACE_EN;
 
-	/* Default scaler parameters */
-	vsc_bot_rcv_num = 0;
-	vsc_bot_rpt_p0_num = 0;
-	hf_bank_len = 4;
-	vf_bank_len = 4;
-
-	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE) {
-		vsc_bot_rcv_num = 6;
-		vsc_bot_rpt_p0_num = 2;
-	}
-
-	hsc_ini_rcv_num = hf_bank_len;
-	vsc_ini_rcv_num = vf_bank_len;
-	hsc_ini_rpt_p0_num = (hf_bank_len / 2) - 1;
-	vsc_ini_rpt_p0_num = (vf_bank_len / 2) - 1;
-
-	src_w = fixed16_to_int(new_state->src_w);
-	src_h = fixed16_to_int(new_state->src_h);
-	dst_w = new_state->crtc_w;
-	dst_h = new_state->crtc_h;
-
-	/*
-	 * When the output is interlaced, the OSD must switch between
-	 * each field using the INTERLACE_SEL_ODD (0) of VIU_OSD1_BLK0_CFG_W0
-	 * at each vsync.
-	 * But the vertical scaler can provide such funtionnality if
-	 * is configured for 2:1 scaling with interlace options enabled.
-	 */
-	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE) {
-		dest.y1 /= 2;
-		dest.y2 /= 2;
-		dst_h /= 2;
-	}
-
-	hf_phase_step = ((src_w << 18) / dst_w) << 6;
-	vf_phase_step = (src_h << 20) / dst_h;
-
-	if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
-		bot_ini_phase = ((vf_phase_step / 2) >> 4);
-	else
-		bot_ini_phase = 0;
-
-	vf_phase_step = (vf_phase_step << 4);
-
-	/* In interlaced mode, scaler is always active */
-	if (src_h != dst_h || src_w != dst_w) {
-		priv->viu.osd_sc_i_wh_m1 = SCI_WH_M1_W(src_w - 1) |
-					   SCI_WH_M1_H(src_h - 1);
-		priv->viu.osd_sc_o_h_start_end = SCO_HV_START(dest.x1) |
-						 SCO_HV_END(dest.x2 - 1);
-		priv->viu.osd_sc_o_v_start_end = SCO_HV_START(dest.y1) |
-						 SCO_HV_END(dest.y2 - 1);
-		/* Enable OSD Scaler */
-		priv->viu.osd_sc_ctrl0 = SC_CTRL0_PATH_EN | SC_CTRL0_SEL_OSD1;
-	} else {
-		priv->viu.osd_sc_i_wh_m1 = 0;
-		priv->viu.osd_sc_o_h_start_end = 0;
-		priv->viu.osd_sc_o_v_start_end = 0;
-		priv->viu.osd_sc_ctrl0 = 0;
-	}
-
-	/* In interlaced mode, vertical scaler is always active */
-	if (src_h != dst_h) {
-		priv->viu.osd_sc_v_ctrl0 =
-					VSC_BANK_LEN(vf_bank_len) |
-					VSC_TOP_INI_RCV_NUM(vsc_ini_rcv_num) |
-					VSC_TOP_RPT_L0_NUM(vsc_ini_rpt_p0_num) |
-					VSC_VERTICAL_SCALER_EN;
-
-		if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
-			priv->viu.osd_sc_v_ctrl0 |=
-					VSC_BOT_INI_RCV_NUM(vsc_bot_rcv_num) |
-					VSC_BOT_RPT_L0_NUM(vsc_bot_rpt_p0_num) |
-					VSC_PROG_INTERLACE;
-
-		priv->viu.osd_sc_v_phase_step = SC_PHASE_STEP(vf_phase_step);
-		priv->viu.osd_sc_v_ini_phase = VSC_INI_PHASE_BOT(bot_ini_phase);
-	} else {
-		priv->viu.osd_sc_v_ctrl0 = 0;
-		priv->viu.osd_sc_v_phase_step = 0;
-		priv->viu.osd_sc_v_ini_phase = 0;
-	}
-
-	/* Horizontal scaler is only used if width does not match */
-	if (src_w != dst_w) {
-		priv->viu.osd_sc_h_ctrl0 =
-					HSC_BANK_LENGTH(hf_bank_len) |
-					HSC_INI_RCV_NUM0(hsc_ini_rcv_num) |
-					HSC_RPT_P0_NUM0(hsc_ini_rpt_p0_num) |
-					HSC_HORIZ_SCALER_EN;
-		priv->viu.osd_sc_h_phase_step = SC_PHASE_STEP(hf_phase_step);
-		priv->viu.osd_sc_h_ini_phase = 0;
-	} else {
-		priv->viu.osd_sc_h_ctrl0 = 0;
-		priv->viu.osd_sc_h_phase_step = 0;
-		priv->viu.osd_sc_h_ini_phase = 0;
-	}
+	meson_plane_setup_scaler(priv, new_state, &dest);
 
 	/*
 	 * The format of these registers is (x2 << 16 | x1),
@@ -354,6 +362,12 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	priv->viu.osd1_blk0_cfg[4] = ((dest.y2 - 1) << 16) | dest.y1;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
+		int dst_w = new_state->crtc_w;
+		int dst_h = new_state->crtc_h;
+
+		if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
+			dst_h /= 2;
+
 		priv->viu.osd_blend_din0_scope_h = ((dest.x2 - 1) << 16) | dest.x1;
 		priv->viu.osd_blend_din0_scope_v = ((dest.y2 - 1) << 16) | dest.y1;
 		priv->viu.osb_blend0_size = dst_h << 16 | dst_w;

-- 
2.34.1

