Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659916;
	b=MVCdgkoZTQmTRblPwjkHWIRyVRptAtd9xJ/gmmtzB/uf5pNy2H+o/4OHtufLZ4+SZjX5
	 k4AfkOna58ON8kYKf368xo3RSkqLxm+KVh0bE4XT3msshNhCiYRMdsS16+7uHzI6RV7tT
	 X6h2wE6hhvirGgaKdp5LfCn5G4DJ4HVjhmHuMesRf6FaeHFmd4REpEP4CC8q7dzBVo/J8
	 XxC+b9KbsUbT4ujPzfzupH8f6LFrZNN8u4gtxXGKtI8cvvPaAVlVb0dIIFIzH2fIQx1dn
	 piX3wIcxnvPCc1nzSlnIvtNzjO7zgHk934k4U1xTDffE6eg1c9IrP+hNDBlXdApxOZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=;
	b=d+uautx9baghTL+ffYTyxHp4QHGXSy+Bu69BCmCv1Tybp62CCPefPltDJafzbNj+gGsJ
	 r6mkEeWatm6oxJigYH+1rOkzANimVRTK2bDjF0+MoOh9JKBhrg/q91xNOBquQRGHshx5e
	 nZE68scuXNG1hWHfCs5oLKdLeZsf3pHgFXxGsxyy+ttfefBDlZEnkjbuxsIw8vtJktFiL
	 +6XgbUB0zV7lQiHCqpX7XTCepJMQvncRa6QomeazWu124TqFq6g4G10H8K2vVXTHYLz4/
	 l5X/41zoXfz2ruWz12EfHB3WmV3zahPVLGLuB96XwRVNV47OgrH3Yo4u+VARB9ViRlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GC+EErzZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0C4606FC67
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B0C4606FC67
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GC+EErzZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso39259575e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659915; x=1797264715; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=;
        b=GC+EErzZht6YJ9pWRG3Wxg/09mwnLafnkXCIdVeKqnrE2n4uGWANDCH862oc2PG3SU
         eVuwrqOxZyzBj5e/DZIHDyA5DOLTicO7K3/DRG/M51n19riRdQon0mhaJkLXqRHafdKI
         GLehaG1Z8qiWLQCRTCud5B3mlWmTow0+5U+5FGDCxtI+8648WfwjwqtVAM8rz2x9DQhB
         iYZ6OXIUsy+JHx3k5Lm2ueEY+lxcNVCjb9nWosYG3v3ETX8TpaUA3/cwkZZC9LdYJR/o
         9dXFqt+00Gxm6OXR1noZ0ILCmp82l6sXSmbXygFuGpij99adIjIdNwIzlYFYG4Fb6lLQ
         nIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659915; x=1797264715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KpfcUAdRui6L3+VV3U9T5nDsSCR8syzuBLzqPAtYSB4=;
        b=a5yXhivo8GdXk2Reik9K1tXT44dbLCj9DA1JUkbkevb9E4iYmSAj3/M2JkIjEeL5r6
         LUv/nDxxeH69jHkgE+0C7/UTnhfh+NqPiqNAkLtqVmJ/8n7i0Fp9622NuRhrgUmc4ft/
         tykdSSv3W0iII4xHtSbX7lI0t+TsjwjRQjZ2SxuJ5t+RW/GzxNSnf26y8fpFA4QlpJ3E
         bA6u7KCoWnO1mydGyfhg+Oag1ah2+18rhpPggyOu7s0kl9GRerxOXdRoJnkMcjOWB331
         GxyKl9nt3eUB8gDrE+ZcwO45YwL76O5n/KG/AiWtU/89STDs54Mjo7AmluU8wLpMcBTt
         3Z/w==
X-Forwarded-Encrypted: i=1; AL+hErHKnrhgwuKLxQE3gAEZPqVnh4BYTjG1RnR4AE6m3/61EalebKpkiK6fZ0hNq1tZn53OGEkywJ+9Jk89N9A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+t2ZYhjyl+fgeZSPC5sHM74zkGr17KcadJMDpUiU5tmg8UoCPN
	KI5LN5LnBCXAsVGTA2Sy9BHPtJ9VvnHPj6iP4kjORkKIxP+pPaP2VmjBb4HfPC8cpV4=
X-Gm-Gg: AZFdTZcvy469DDNW4nsp0iW1+i3iVU2CuF0qrcSXwwNndqpgiWZofQQDD5BumTwgJRB
	cJX6YNF9ZuQdx8nxbPupvlPp33s/jW6zaGedOcrePKxtdaxcBZppFjJ5hJoLlwy48gOE4cMlpyB
	lh+YNYxndRLpmgtNe4amnrHyzfUXipfiNeViheX3MS+mM1vW+XieqdW6ztD7V1zmWALJw4TeExK
	DFtO/cDKC0kYKuzwpFIz+B/oWVgym3fivxAWkrWWXvSlwWNsR7XWG7j7VVBw1CUAUQEGnbkvCfF
	5lY7sltGTuruRxVp/zVNxhbyDxEUOY9ZT5MsIOrfNKO3unc2DORMUFgEM7vsAgrRXOhvGLNVsO8
	DayCe6Iz4Mz4de4V0Hl5mxx9Z9UaXJ+QbBjo5Va4XrbWcTI6lts+os1+U9B+xuupWLSt/0gaglt
	oVs5xXyBB1poe9pqOQvU5g7EFqnIfqq8ArUdRWq/yEul8Ndj2Ouf2coEtSpeg+HZdhBA7u69/ja
	eJ04a+lltsIYxoyW6n7y3wecFSE3tPv14VDAlmDAOqe4ghDJ3/NriojP2VLm9baFM7Ou7pPRtMV
	HfP9PVcmPMMBiY9ZXGkv/JtVk8YQQj9vgATNpQbWYY/mFTKqCO7tTJBZSw==
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr219818365e9.4.1796659914768;
        Mon, 07 Dec 2026 08:11:54 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:53 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:53 +0100
Subject: [PATCH v5 09/11] drm/meson: release canvas slots after stopping
 scanout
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
Message-Id: <20261207-meson-g12a-osd2-v5-9-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=1407;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=3cnk9QgDuSF90lCJZftr/I0Mmpa23Uj4NdJfw8zpE4g=;
 b=ggHQGrX2txQPWfZ/n8VaGFQn83d+sPN0Xw9G3j+xVYNu90D2g9ohYDOEzxPkx9gGnXdNAFxCY
 u5QeTgauxtTDghkomH/if8UPSkl7zV2MUXQg0F8OEC2/QnT2rXJDBoR
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

The vblank handler programs canvas descriptors while scanout is active.
Keep the slots reserved until shutdown has disabled the planes and
free_irq() has drained the handler.

Fixes: 66cae477c380 ("drm/meson: Use optional canvas provider")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 0f1552cd1875..8ca096d7c2b8 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -490,6 +490,11 @@ static void meson_drv_unbind(struct device *dev)
 	struct meson_drm *priv = dev_get_drvdata(dev);
 	struct drm_device *drm = priv->drm;
 
+	drm_dev_unregister(drm);
+	drm_kms_helper_poll_fini(drm);
+	drm_atomic_helper_shutdown(drm);
+	free_irq(priv->vsync_irq, drm);
+
 	if (priv->canvas) {
 		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
@@ -497,10 +502,6 @@ static void meson_drv_unbind(struct device *dev)
 		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_2);
 	}
 
-	drm_dev_unregister(drm);
-	drm_kms_helper_poll_fini(drm);
-	drm_atomic_helper_shutdown(drm);
-	free_irq(priv->vsync_irq, drm);
 	drm_dev_put(drm);
 
 	meson_encoder_dsi_remove(priv);

-- 
2.34.1

