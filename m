Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562088;
	b=hI0N2brS0/Bu+MCGSioZ+JPcq7LYPv2EQRoPBdOMVjIsFGvypNkadcHVIg45Ol2d8BeR
	 3oxPtKIoLdeJvBCrwWpPSxeIBlNHAK8e0/vtGNL5ZNJJsIAEmrIkNetr2VwGOj65JZHNB
	 O6F8/cuuKk1RzRZy2NTZ0BGGmzpCIpe/nWv2HtzbTZc8CKwYQTepJDeRWsbaNDcJn/s8q
	 EUHKi/RuZG8oQb7uttlBMg6jUKeeJ3XVkuNPacVbjz+kTQI5KQl5o4KVfIZBwb4G4exGD
	 W764pI3fawtgNXC2jsIa3cXMvMff2r+Ok6SHipZQi7v0ZFj4Z5Ym/jrqvhpNsCJ+TaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rDCd0S8GCaCGAr27bUUj/EHkYcrrgUxfLH1v742ACcE=;
	b=DC4CRUJh4HoCYsVJ3gNKRQ7QPJgJZy4ANHAkPY9VKBpH88ykA+HzJ9bCpAry+g6ss2DO
	 7JugVCDqdKAH8WD8dWXNcKaWkTtHism5lIKOZFIGQNktwxOrq8hsUdI9RfJbL0Rg/Lklc
	 KnDGHE2KG2GHXPFCgz+8079SJf0Yz73DQNh+nSgZqp172qZn/eGTYQ+anMAWz4V4zvTlY
	 Vdc/mNdNbzUOo3aJxvUw7j+CobIP+K7RKcSHfn39GXHtT2VExTuLa/q8Nn4Bb8Rq7TzWX
	 1DsLKCaMjPJQsSVhcv9703/AsRf2cntALiYLbyq7ZuhhBxJ7Ik269qPbRTTVZ2fuO4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rvQrcZgb;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E55E606A68C
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E55E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rvQrcZgb
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so44538935e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562086; x=1799166886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rDCd0S8GCaCGAr27bUUj/EHkYcrrgUxfLH1v742ACcE=;
        b=rvQrcZgbVzpWVoTCnW+81t/hg7afwu2yrOwcOPwnAoxrm5Wg9RTvGQWo9JmmBE25mG
         SMlaWJp75CWTyZz0R/Oo9xUwVjbTgGu4pFrWZtTpTZV6gqCW7kPGDVJnxVuH3Qb47im6
         33bpKxhJY2rqsu6GI+P4oeGl+4ITR36loJVIw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562086; x=1799166886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rDCd0S8GCaCGAr27bUUj/EHkYcrrgUxfLH1v742ACcE=;
        b=K1ZFAl30GV94GAJtZLq/10Zu7SA2ys+SYgBjpWWRdcwqYCTOkkRMlCYsDp73YyRoW7
         I2Rbqk9l6fPoQzlhVnpxXOGpsxpdvmJtmZwGGAtSCszRXtonApy2c9sMv5utZz1xlPq7
         JeTTze1QCMnrWmji0SoE8vhdZbmG1DVWLveiDkXD/RbheNFt+dkbFD0sxZTiiE+85XtI
         pVpCSkwEXIQsxMjQ1Y+IY3hxgLANC8hpykebKP/2SHjGGO+2aBP/AfJfYjypFHJWZwam
         4kHA1nhwOnI2KCkO10MCWrrbYlw7cWeoto+YY+FgXgWUfLBhbh/l9Aufh9P4lBsYgGUY
         9X7Q==
X-Forwarded-Encrypted: i=1; AL+hErFnkxreYHA1OXLTyIaE/8LbMdof9+lUqLDSnbNhmWB4CxJ5OlmFDga4wcJavKNiBzsIpJrdne730T4Z/08=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf0q0TF5oK5RTWWW6vFhqeUCE18SOYzUIwE0b0mv/w7SjNSZzs
	KMfmggwAtjc3lMcTLI2XIf+ZBa/BzuUHqzH5q3uimNJicUum2Ov03+yl7uTl3KW8JOY=
X-Gm-Gg: AZFdTZeKS1ZbcbalUdbxF6xbA1R7R9vlduzVZMSQTV+dZPWL995eGHPLU6N+DSM5RJ1
	M7yBYByOtY50UtDkZOrRO2GD2ySDaO3h7BCiNc+Y2Dp1gs+gA0a6i9vDkR57ieWCKlUd4XuaZfq
	ul9lTcUypF/wS5LsMCJjiKU2za1SMOutaumcUQhzO8J32wFE9B/OoctpStQHQoOAUxSF+2R6Hur
	WhG9ubZUcIiVKNQfJk2/Tt4R4DfFLwJH8ly/zMQ7Beo0K5Vh7z6xdbdDlTwcpW5jGm10nLa6ZCe
	Tt87Oit3Lwn45f6eZdNSIxmy15PkRUd68UX+cHOBCSYDDFtaIxMeZvSF+B0zK7X4+SOWPSuQIXd
	ekBLRboNkhRYSoREhtBGTxUDfptJfU8BR8SiCq/siZv53eRh2212wc/V7jXZMTx/OrOGDDXGCIv
	2PZRp7cCbQHb6tKZNbM/wW+rWjGGouKqLXiwala/v8j+njC7XBSQ1nMHlVeaExExFj6ZCnFFtaF
	FRIm7XvjCoECk/10nPKnOanoFW10V9xWPD1Vfh4elq4OvKOK8GVN696WeLD5pcW1hLFlo2spIDC
	5aa3jaq22c2ZXrM82Rv4oSdqR/ZDoo4/urGM6ZPBWDqibwOUZ7E/+Z/7JMtIijsCRG/qRTgjRRX
	kfMPjX8T83jOVewjs/QibVt9Y6sG2yfc+AKkkd06xOsgn1wfj9Nmk5WbFqckhWrJQo66gR/jZrA
	kJiMYbOoIET42o2gIcbVcCacKVo5du6VHpqRLNXIqdPH/7
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr345888625e9.11.1798562086535;
        Tue, 29 Dec 2026 08:34:46 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:46 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Vasut <marex@denx.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 6/6] drm/lcdif: Skip the modeset for an equivalent mode
Date: Tue, 29 Dec 2026 17:34:13 +0100
Message-ID: <20261229163429.400131-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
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

The clock of a mode read out from the hardware is the one of the
closest standard refresh rate, which may differ by a few kHz from the
one of the panel mode. The first commit of a client is then a full
modeset, although the pixel clock already runs at the rate the panel
mode asks for, and the state read back after it does not match.

Consider two modes equivalent when they have the same timings and the
rate of the pixel clock does not change. Clear mode_changed for such
a mode when the CRTC stays active, and ignore the clock difference in
the state comparison.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 drivers/gpu/drm/mxsfb/lcdif_kms.c | 43 +++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index d784486848da..ce60c463f51a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -444,12 +444,35 @@ static void lcdif_crtc_mode_set_nofb(struct drm_crtc_state *crtc_state,
 	lcdif_set_mode(lcdif, lcdif_crtc_state->bus_flags);
 }
 
+/*
+ * The clock of a mode read out is the one of a standard refresh rate, so
+ * compare the rates the controller runs at.
+ */
+static bool lcdif_mode_equal(struct lcdif_drm_private *lcdif,
+			     const struct drm_display_mode *cur_mode,
+			     const struct drm_display_mode *new_mode)
+{
+	if (!drm_mode_match(cur_mode, new_mode,
+			    DRM_MODE_MATCH_TIMINGS |
+			    DRM_MODE_MATCH_FLAGS |
+			    DRM_MODE_MATCH_3D_FLAGS |
+			    DRM_MODE_MATCH_ASPECT_RATIO))
+		return false;
+
+	return cur_mode->clock == new_mode->clock ||
+	       clk_round_rate(lcdif->clk, new_mode->clock * 1000) ==
+	       clk_get_rate(lcdif->clk);
+}
+
 static int lcdif_crtc_atomic_check(struct drm_crtc *crtc,
 				   struct drm_atomic_commit *state)
 {
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
 	struct drm_device *drm = crtc->dev;
 	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state,
 									  crtc);
+	struct drm_crtc_state *old_crtc_state = drm_atomic_get_old_crtc_state(state,
+									      crtc);
 	struct lcdif_crtc_state *lcdif_crtc_state = to_lcdif_crtc_state(crtc_state);
 	bool has_primary = crtc_state->plane_mask &
 			   drm_plane_mask(crtc->primary);
@@ -461,6 +484,14 @@ static int lcdif_crtc_atomic_check(struct drm_crtc *crtc,
 	bool format_set = false, flags_set = false;
 	int ret, i;
 
+	/* The new mode programs the running controller as the old one. */
+	if (crtc_state->mode_changed && crtc_state->active &&
+	    !crtc_state->active_changed && !crtc_state->connectors_changed &&
+	    lcdif_mode_equal(lcdif, &old_crtc_state->mode, &crtc_state->mode) &&
+	    lcdif_mode_equal(lcdif, &old_crtc_state->adjusted_mode,
+			     &crtc_state->adjusted_mode))
+		crtc_state->mode_changed = false;
+
 	/* The primary plane has to be enabled when the CRTC is active. */
 	if (crtc_state->active && !has_primary)
 		return -EINVAL;
@@ -761,9 +792,17 @@ static bool lcdif_crtc_compare_state(struct drm_crtc *crtc,
 {
 	struct lcdif_crtc_state *l_expected = to_lcdif_crtc_state(expected);
 	struct lcdif_crtc_state *l_actual = to_lcdif_crtc_state(actual);
-	bool ret = drm_atomic_helper_crtc_compare_state(crtc, p, expected,
-							actual);
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
 	u32 bus_flags = l_expected->bus_flags & LCDIF_BUS_FLAGS_MASK;
+	bool ret;
+
+	if (lcdif_mode_equal(lcdif, &actual->mode, &expected->mode))
+		actual->mode.clock = expected->mode.clock;
+	if (lcdif_mode_equal(lcdif, &actual->adjusted_mode,
+			     &expected->adjusted_mode))
+		actual->adjusted_mode.clock = expected->adjusted_mode.clock;
+
+	ret = drm_atomic_helper_crtc_compare_state(crtc, p, expected, actual);
 
 	/* The bus configuration of a disabled CRTC is not read out */
 	if (!expected->active && !actual->active)
-- 
2.43.0

