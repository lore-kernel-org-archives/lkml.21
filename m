Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678462;
	b=JHOuN+RD+/HI2czyDkn3m4uPusTO30S4rS4dfbj9chc4iWtq7T+UynZm5mH75OyIiTgx
	 DlDwwTP1SeN5iYZMWjXe4acot91GugUt+2CO8V5ZFAyKnAoVJDHNLI9F7E+kiqI1Li6Zr
	 7+G4ag3suCKsAAwMf9u4LzIgt4ePOIj5yEFooIdrQVK60LVwnZUWsbntnUE2AU+5c/vUM
	 c9W6jr8kAmnzsRF6gfpZbjF2evHw7zMYJ3vvRczrlvc54fZLOjDve/7b/JJ8C6YumQckr
	 LY/i7S6J+06vnmo8Ln++BOOUfjeUYZqKfotsaLsaf9zqXU1ZYCNAbbDFX8cycLZNJjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
	b=sQBcy9ysRo/IPL9/sNMOKgD1BrFN90UZEwz2RExqRCcr7m+E2rAoN732UdIAEIFZzbNv
	 puUuO336F+FjbqRSD7+n4vcKHYyTsdj0vpOFNvy3z8BU1c06WZBT6Woqyb2ZxwKqJ2L87
	 IUhSYqEw83QnXwbU4FM62jNy/XEfIv2HmX1uc6vOIp3pwOwLgxlsVbXC+5ZE8jTyczVKr
	 w7sZBLS/uIQnIx1X3hRy9bt+CdQT/zhpZ7xoTKI4+x7la8/PC1qhjQLdshrGKOfeefDai
	 Mvv8E/M2HZes8KKqZkUVPfDqcGEi69NSB9w1gQc8nS7ytdFsbMYp1ELf07EhpmXOwgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hui5jD0Q;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D99060A2631
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D99060A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hui5jD0Q
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4b190cdc9feso4457546b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678461; x=1799283261; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=hui5jD0QzP8qArEMSuC0WhpFOrzN+kecjx4BsyRjgkJsp0f3dQZOE12VJuZjCkoPPc
         l4ntBIG38WqphoN/BHFAGBx5ftFKc2j4TzcPonvcjBf2DPWgo5vJzLyJJMvK7yrbSJOu
         X258xh3pHH4E5eYSylgoIsutKrkboqg9Gok/+r0h7YJ8uSGX4bGHuZfv1xhIcKy81WVg
         KCpMj/ZeqJqLEXoJVTIumLJy34RTKndf9Sgqmk4tFi5MdJKn97xzORS0cMHW2t9StAmv
         /J79WbeQ2uM36kn5caJmkpxXK7s8DB3u06vOBbfDv/5lMHrHxxdEgARXeSdnpAECWf+o
         lLZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678461; x=1799283261;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=Zd4yWZdI8mtLLxefSYfprri9g8T/qK7bslv9MuJcN7sbxPaxk1cdJKHns/r2i+rhf2
         25ONMft29ABdGJnuO3pl/2vV/1GTuoCx4KFvBZi13sMFPhg/t9c4yhNZxugoywSSl54n
         LLmmX+uMrXXdF8b8EGxKWfyM/tACLcPHVlNmCdBEj4fdweA/xwRUAcqHu5CagsKT5uoC
         QxmckX9D27gKPH7/ZXYPZy79xIu1MTNf6bdyrwHgZhEBU8IkHBRx50mxdATvDVv+CBYq
         MJv1ir5C/TpV2rM4OdEjNnSW1+WzCafC09Wv7dGCBZd5tCuAijir9w05EzFI9tCQEKgm
         2pjg==
X-Forwarded-Encrypted: i=1; AL+hErHzlXIPCISjERT3DiR5LR0yVb9QQoV18qA3IhvUXhsnJGLEoZ3oH7VMlc1FE0G/kL4MJCccvnbxtB9C3hk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhfyc5s+kzNHAUvDdb+reaoMgPSzA4nNijlSbcrqYsAN/nksBV
	t+k/zxkPiOYri54oXLFM6V2hIUu6n/xeMC3TOHQzVxnDLSx6xAdPHRzm
X-Gm-Gg: AZFdTZeQnTbJ3hsSxEZJo2Fc7wnLBni9nxfUC9dJOagrnFbFDirOSLvtV3oJD/CTHgn
	FEKT35wg+JpTfULBA96qZVOxlws0ihHHyJVpTJMXFPVBuRTJ4CIGkLL5N6Oh2cB9KkQJnRxIwMD
	SGNxEDm8IxgU2/590hgc9qM2ngmTVoIAnGN+7SK+jNCIcB59XzabrVQ/J4XZES/TVy9tjtB0gce
	0QM5+jHJlfRXRA9NMfbODBv4AgiWC8XpDdGyXpvftXTE27ngio0Q24DPT4zqikOBJhBr26m8fxS
	gnY6/P82iIB5MWT+ODMxcVyjrj5O+yzm71h10CUfK5UtUFb/Mir1lundwXkPMSlTSnCk/BdixxY
	kO0P6ln0r4Fxz1SOrjgnwYIVohvoJVRGiuISHOzf2GxX+mZUFQG4MU2CFa2MD/h4Wcyi1DOXYMR
	lwKPMgWa5GoBZ+cuEVN1Q55K5Ke6hQ6+YmOTa3zmAm8HlHO5sBjyTZM/3QKMxwkTlPk7VDO+S8l
	iop3iEANCWQ35I3S/BsxFqsPbRamQeDYdvHfbPEVSFXP62kO4Qq70v1PgpQnO5+jXwKQOomVznu
	RcmQEg5DaJsAOH88iRkte2CB0c2ALDO/NVSxmJU/muGd87b1xBFRbiLwK7MwvZdStL85ToowQfI
	KYmFcI29bqi5/WlZCHBe58EDfgbsNALK3P6D9L3Z9RhD8R7jAnSqR2aP2QG/HLy0kCXWfuOcXoq
	kDIm00uH6j/tEt9SY+Z7p8kW3N76yIp1vCbgv99M7NqhQkOBv2pXia06K17fdgTLT4WfOquTVOx
	oM=
X-Received: by 2002:a05:6808:6401:b0:4d6:9113:25ad with SMTP id 5614622812f47-589a376b90bmr22165855b6e.48.1798678461390;
        Wed, 30 Dec 2026 16:54:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:43 -0700
Subject: [PATCH v7 16/25] drm/ingenic: Unlock the pixel clock mutex only
 after preparation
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-16-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a change to the pixel clock's parent,
the Ingenic notifier can receive ABORT without receiving PRE. It then
unlocks clk_mutex even though it never acquired it, possibly while
an atomic commit holds it.

Reserve the change before locking the mutex and waiting for vblank.
Reject nested preparations and unlock only on a matching POST or
ABORT.

Fixes: 33700f6f7d9f ("drm/ingenic: Reset pixclock rate when parent clock rate changes")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
---
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d..9eec6ad61d4c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -116,6 +116,7 @@ struct ingenic_drm {
 	struct mutex clk_mutex;
 	bool update_clk_rate;
 	struct notifier_block clock_nb;
+	struct clk_notifier_guard clk_guard;
 
 	struct drm_private_obj private_obj;
 };
@@ -218,13 +219,20 @@ static int ingenic_drm_update_pixclk(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&priv->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&priv->clk_mutex);
 		priv->update_clk_rate = true;
 		drm_crtc_wait_one_vblank(&priv->crtc);
 		return NOTIFY_OK;
-	default:
-		mutex_unlock(&priv->clk_mutex);
+	case POST_RATE_CHANGE:
+	case ABORT_RATE_CHANGE:
+		if (clk_notifier_complete(&priv->clk_guard, data))
+			mutex_unlock(&priv->clk_mutex);
 		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
 }
 

-- 
2.53.0

