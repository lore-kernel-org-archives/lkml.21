Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417659;
	b=0y5UC2fsiW0gsmJiLvQaIm+a/m0PZaxRatM8M6LzMMSQxLihQTfwlRlOXCMef+QFsNE0
	 eqsZdQz++ybsDasUqT2TuwvE4B1zFZyZtPfpdx/jkQUR6nv6Q1yq08CXcVqGwKuTlJCU/
	 gBSnyr/xNcIWseV0QXSjYYlsNgdwkTR/WB/jb3dC5OkekT5GWCKxpvqSgK+JYeMYBrijf
	 xBX3XieqLbsHKCbKLnzVPofWNM6Y7IS+6fy53/BCAdTtwOgWSQDb7eDQBlB2Lui2x0lL2
	 oX18eTKIjrQUu/6zusbwZt4bmoieCmEHkaEmA4K+kuvJVflxBYgBqgE6k3o4F0890ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eQuFXP5Zwajp6dRE9nkaAd1yegF2k04EhwUqVKszqs0=;
	b=EGhpp7/9njgzeNEJW2Oudznr38mmId/8ml7LEH8ShodYhS+yBMXcgzC4M73NjG7jyMDD
	 1Fu1y8XWh2MjcomUsKCaqkuRsuYARIti3oAcIoMhDcUUqeUTxYTr8nk3i/hgAab+2nTR+
	 TFVGdc02/PXsQ3pFaxQ5cYF7kXfauX/A36LCu54ueo2/G6wu+Qjx1pl00xSkKOsSPuZPE
	 kp14Zf8JzOc5TKxv0qtA80yMEac9B0dsdrut5Upudd3jxyAm9s4q8aWhhF109kg18qedU
	 gYTSHOqFqoJGlv3C2UQQvVM/2t/CTHhlWs4m3GDYDxSr/vnuKQgb8tHtZr3AdUGYR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aprgAjrT;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B25606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aprgAjrT
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo194703f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417657; x=1798022457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eQuFXP5Zwajp6dRE9nkaAd1yegF2k04EhwUqVKszqs0=;
        b=aprgAjrTfYelhfTbKdv6xdr0HWsBRBxVo/vCimliQORdm+lfmkdbaY6PDTfvuiKa+G
         5RnROKeBRZG+yxcuLDFiTvT+7YrcCv6e5kP2hB5TA9Vx4fBUjwXrsicqAfPxBhMX8bK/
         u2abUDP5gxDjotB3wWBQz/Dq+RrZABpNE887GX3XS6wyjE8cmMY+Ra6Tq3FTXV8H0f/6
         97dkYr00OpX9MD/4EvUYuMg5ionbLK5PzNX0OJ+6CLYAO7JF8/f+Lk9i0UR1UGd/Ifp6
         YKsi0Q4dE3OwdtLO0sqRoNLkn7mnA4ig7FXXnLiazpAmJRG4ry4/QK7dEtWOR3ZRKK7K
         NsnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417657; x=1798022457;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQuFXP5Zwajp6dRE9nkaAd1yegF2k04EhwUqVKszqs0=;
        b=oVtEPwhf/w40SIZZUKi9kqhWJQarGBKJjt7NpWBdnbKTUD3QGnExudlZMfF5xRJkIF
         mou62Aw39QUoYiXAuXWNN3L2iRJcUpLPaipLTXytRiuWgfJO5inojEd7blfXguke3NKB
         QXPk4azayjPDj2r7RapbiomGHWH7WTNuzHtBNTJHSt5iEZfxOPhn0jKwwyqX+tzIVDZH
         QBDQ/ALw+p4p3DckqWvgYG8m3OetpjbqaZkXS6KjYYZgRT2BInCLyg6j7AsA9Bl4+LZg
         RwH1ubGiq99+IAp4YMpZotgEOfS/G/yQS2Wl8vPce05kRfqlYPRfcCp7YCQfniW42Shq
         1xPg==
X-Forwarded-Encrypted: i=1; AL+hErFjmfJJ+fzzxgYRkJ4+2ZyCT+HhSKgTfPeQaRkBMMdekDycrmOY9rMnvY6Ldn+gief+na036AyWjD6jKo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjfV4BF7HNZOPEk98X0dJzBl4WvMirX1zBOZX1/wiQ4sj45ntm
	pgZlf/xQbZ0cfeIGME5I03QMsOfhpKPOlwhxKOhXbFkzt9gikt4m+gGE
X-Gm-Gg: AZFdTZckrGCBLZc+tvGI/K0xrGTkbYloU+qAPYPuaP2p82dpsSrWFSwSPLv5cQWPb3e
	S+S6huwFy81bL0sxNLs2tUlhXhk9eeucCM11quslTsS3z5FrkWyE0Q4QJUb/0ywE0QtbI4i8s90
	0sSsu867+gYK8SPGirFdpJ1YplwRZAyDg6L1gkDGZeY5uv+O57dgHnkUu/2b23dbNf0ERPVvqh2
	tQS4BvB6utxeCJeuRfLZ/azRnut49mKlML2r/rivW3qfD/wn3y0oPJn7m+FkGYphW3BIwEtPkKs
	b1L1WyNwRZFV33eYQzdlve28uybamYiHWEkYlF2/4DuXrwjEwvr6kL6jT2yqRImnSlvIWlrGvmC
	4B5a24D8SzuafrYCq4e/5oJJiE8WJWEK1w2eL2iz35Ajs/jnABvvoNkOzZhg4Oplvmtej8lC23+
	0pX3kW31x9jZ10ce2b/H1CcTmZd0tQTEEHFbAGsmh+Q8Q5tP5tjhQk3VVZR8sAwpEjPB0cCH7YP
	/Y7SGpDbu6VJSplRXWksAVtD41pp8Xv9l3TWcyOvIo+XXsRK/yqjvmv14KReMmrQLYf2TUJXbZA
	6W2/WPIgRq5nEKyJ8qwybB79iCHmdHtpj8P6aXLOLM6Afg9xuQD19XEuvweKWgYo7ucAA2Nc9Nw
	XrJY=
X-Received: by 2002:a05:6000:3c9:b0:48e:6264:c373 with SMTP id ffacd0b85a97d-4ea7f47f0bfmr3492296f8f.14.1797417656871;
        Wed, 16 Dec 2026 02:40:56 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e640sm4784380f8f.16.2026.12.16.02.40.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:40:56 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Jyri Sarha <jyri.sarha@iki.fi>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 1/3] drm/tilcdc: Use the CRTC state instead of the legacy modes
Date: Wed, 16 Dec 2026 11:40:51 +0100
Message-Id: <20261216104053.3457080-2-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216104053.3457080-1-maximpedraza@gmail.com>
References: <20261216104053.3457080-1-maximpedraza@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crtc->mode and crtc->hwmode are legacy fields that atomic drivers aren't
supposed to rely on. The atomic helpers only update crtc->mode on a
modeset, so a commit that doesn't need one, like the first one after a
state readout, would see whatever it held before.

Use the adjusted mode of the CRTC state instead. It only differs from the
requested mode by the sync flags and the skew set in
tilcdc_crtc_mode_fixup(), so the vertical resolution used for the DMA
ceiling and the pixel clock are the same.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/tilcdc/tilcdc_crtc.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c b/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
index f619b7a6e70d..1ca4a9c04bdd 100644
--- a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
+++ b/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
@@ -71,7 +71,7 @@ static void set_scanout(struct drm_crtc *crtc, struct drm_framebuffer *fb)
 		crtc->y * fb->pitches[0] +
 		crtc->x * fb->format->cpp[0];
 
-	end = start + (crtc->mode.vdisplay * fb->pitches[0]);
+	end = start + (crtc->state->adjusted_mode.vdisplay * fb->pitches[0]);
 
 	/* Write LCDC_DMA_FB_BASE_ADDR_0_REG and LCDC_DMA_FB_CEILING_ADDR_0_REG
 	 * with a single insruction, if available. This should make it more
@@ -208,7 +208,7 @@ static void tilcdc_crtc_set_clk(struct drm_crtc *crtc)
 	clkdiv = 2; /* first try using a standard divider of 2 */
 
 	/* mode.clock is in KHz, set_rate wants parameter in Hz */
-	pclk_rate = crtc->mode.clock * 1000;
+	pclk_rate = crtc->state->adjusted_mode.clock * 1000;
 
 	ret = clk_set_rate(priv->clk, pclk_rate * clkdiv);
 	clk_rate = clk_get_rate(priv->clk);
@@ -249,7 +249,7 @@ static void tilcdc_crtc_set_clk(struct drm_crtc *crtc)
 	tilcdc_crtc->lcd_fck_rate = clk_rate;
 
 	DBG("lcd_clk=%u, mode clock=%d, div=%u",
-	    tilcdc_crtc->lcd_fck_rate, crtc->mode.clock, clkdiv);
+	    tilcdc_crtc->lcd_fck_rate, crtc->state->adjusted_mode.clock, clkdiv);
 
 	/* Configure the LCD clock divisor. */
 	tilcdc_write(dev, LCDC_CTRL_REG, LCDC_CLK_DIVISOR(clkdiv) |
@@ -404,10 +404,7 @@ static void tilcdc_crtc_set_mode(struct drm_crtc *crtc)
 
 	set_scanout(crtc, fb);
 
-	drm_mode_copy(&crtc->hwmode, &crtc->state->adjusted_mode);
-
-	tilcdc_crtc->hvtotal_us =
-		tilcdc_mode_hvtotal(&crtc->hwmode);
+	tilcdc_crtc->hvtotal_us = tilcdc_mode_hvtotal(mode);
 }
 
 static void tilcdc_crtc_enable(struct drm_crtc *crtc)
-- 
2.39.5

