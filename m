Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713694;
	b=JLw/eChubTBM+OCnTcjkqssZeQSq9yhBvxCO2t6UsuHQ5utUZuv7nOCDB3PD8es9aOBQ
	 F3CeMaTz/X0vdgsjlIW8s6xg6xyGhmt2wJBDk0r3M18SgGrLQMFfFn+KYJBWRNmqgK1ki
	 wPqsIvPAibAp2U27/BzVAqcJqYoiSCcvMxptTMlKXAdSgqFdacLk77Bk1gCqM0sOymLaQ
	 1bN8w/hKG9iMAXtxzSQxFP3z0BUnSDbTLqg6fHQ8Q3P0yw2wrvAckVC7MLzMS8f0oVp9a
	 1aPmz42A9xTiDTazWOypFJ6xNpNc8YDzVXp0aPmYWbvXm3Pox8JjIWF1hsC79tF6yvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=en5y3rx0/NzGluUz8dc+W9m0905nfxLMvd1Ok8yhCkw=;
	b=4mXxWjlMLtesPjgNS6ZePXWkv1N7EpM85arTVck7a6vQ54n1XM7j0Lswa+U606WGDxr+
	 ZuWbAlQtNCYIbcFdbvybAs7+Gie8g5FxSx5zG9jZ0HbbG/Z1wE4I7ZPL//SbaRPz+FaGY
	 mLo6p/40t2pafeVRulz8FAJIOa57iYLwEpgHPvfDLYI+aML/Jq4itROEAPMTPm/k05jb2
	 UMmPBlUFsyDLEzWWAPjdtgmhdqwMrSductiUbq+oU/7nTS5AvPNH8jjejh7WqQnRHt1Oc
	 2rBnh/vj2Fm0q2NQr/iu/lgoTwqoHGmedHLReptqFEI0LEBu3GvLB1Ts/a/FrzVidLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eznCGWVL;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B42606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B42606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eznCGWVL
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf49fea8a8so1900195e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713693; x=1799318493; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=en5y3rx0/NzGluUz8dc+W9m0905nfxLMvd1Ok8yhCkw=;
        b=eznCGWVLDLw1OHFaQq57l9r1IQVaYO+Fg0ZGIvNlNkBu1KUo+t/VfBC4IwGVKOlu68
         GaGiqXIcXfPG8F7tdrpczKK0zhQltAT3go9bSdtgu0AMda7GtWT+OIt9PoUSkBy7HYzT
         SQ7tuhki9rO9eazty7rY3P3Qwdbhz0doQ6PRuKb1oXmcZ60E8eXs4f8VCB+egJKDE93X
         g/MMfYy660x58kcUHd2Q4lvWPHDvIy7bocPiHm1rgGYby9UEvxea1UjWpU7WSZH5aL8z
         JRrsVCQh15tdH5bxdAW6hC+yXQELXoO48YLYEoFDWNeoZRGVP2wmMBtnk2K8okGt/Ltg
         dE5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713693; x=1799318493;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=en5y3rx0/NzGluUz8dc+W9m0905nfxLMvd1Ok8yhCkw=;
        b=fQY/bmEazri/5k6V0vbGPybrZD0eqBdvR58LPaN4SvVuGikeq7BiFDI5+TcgozvA7c
         5e6Ma5Au/gvoS7wFaeEvd/RDmSDIXEyxYlxTTq5xN8Jg2rOLsJ0UOqJ/AtVUe18wBBwX
         zepPmlPbY5C2whooIfsgYf04qLuso3N+sZThxwtgSX79/znmyv66NJaabVs5zjqqe19B
         qZ0SdCGSZd4+gQrxUN7dOJc9fTI1R43DPXHGVhOXLdt1VzZ2s1qjmD9vnREEGr+XjPpc
         /mZKY3GHgbiTPamcrHUrH3iqWffYtszZ4SaS65e72AKbpqpSuZb4mziq4NRWArcFCzDe
         pvSQ==
X-Forwarded-Encrypted: i=1; AL+hErH5cymSZUJLG//HplaSZUa5AZ4Kx0z4DWlZ6X2lYZ4PCC5JjAwi70xa3KjK3VAvsWkVPrztFL59/KsmuUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmbtTvvh4Ixe02w93oM6Xd54Pnl56AcyOt1PSH1LTbGfgdD4LV
	Htip7f9DWR+iSJ/tfrdrOSQSIVpK8n04nJYiz6aAiSrWfPd/QuON94/m
X-Gm-Gg: AZFdTZcdsjwaQKaWoDAj9f1pRVQw5Ea6vdA15wfnQ3XTzfB1IF5RvZSoS11EDes+Pib
	e9ETQ9T6hvh3lC645v5jumgmR29yVi6DosuvFKdhw4HatcNm9N1DYEp1wT+7ZGzR2mPB2YiA7V/
	D1gIo0WdFZOOrMXRBeq6JAewheNql03J05yxdsdVu04M2SoflN86boPh9oRFST+hvDWf4BoLhaq
	8LVilOqfcoHfQlIu6RydihL06hNANQp7B+Va8YnNhhlD5Qkqp0LMCZPpAFozOvehRjxr9LZPKSz
	yVhZZc9nQhvewjo+Zfd8W4iLQy//qZl6W/H1fCOxncIr89hcAZMcZIDmsvUi7XH4XtQsYmwa7W6
	9R+x06QK9QM5J2T2mWVu6aAYRrfEE8cOUn8+4QHWflGV8sz/stoW5o+t7OrNdZ7fwY0cJAgfAXi
	YYoQeQYTGtvQlF04P6ij5pTiJXuzBodlwt+jK6xBq57VL9h1fXKak6y+JmmYGhKRm60ekcFrKgk
	NcQv5t4nghfRMMYeV+JEH4lxwSH7wswhKodnoWWSPvCBe0959h9g2PRXDlZgvpxVyox7HfXITUX
	Rh4AEUt6geXME8Y/8r8HNyo577dvNtzrqtfUfaT4h8Iu4GNVKxHXJYKF
X-Received: by 2002:a05:600c:4183:b0:4bd:912e:4f43 with SMTP id 5b1f17b1804b1-4bdcce55da3mr310483585e9.4.1798713692519;
        Thu, 31 Dec 2026 02:41:32 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:41:31 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:41:05 +0100
Subject: [PATCH v2 1/5] drm/vc4: Create the async page flip workqueue on
 first use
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
Message-Id: <20261231-vc4-async-flip-fixes-v2-1-a1f55b96d443@gmail.com>
References: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
In-Reply-To: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Iago Toral Quiroga <itoral@igalia.com>, Eric Anholt <eric@anholt.net>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Simon Ser <contact@emersion.fr>, 
 Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

The async flip workqueue is created before drm_vblank_init(), so drmm
frees the vblank state before destroying the workqueue. A queued async
flip can then call drm_crtc_vblank_put() on the freed state.

Create the workqueue on the first async page flip instead.

Fixes: 12a321af56c4 ("drm/vc4: Complete async page flips from an ordered workqueue")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vc4/vc4_crtc.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index 4b6d4a5f7bc9..07a7438d7fa1 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -966,6 +966,24 @@ static void vc4_async_set_fence_cb(struct vc4_async_flip_state *flip_state)
 	vc4_async_page_flip_work(&flip_state->work);
 }
 
+static int vc4_crtc_ensure_async_flip_wq(struct drm_crtc *crtc)
+{
+	struct vc4_crtc *vc4_crtc = to_vc4_crtc(crtc);
+	struct workqueue_struct *wq;
+
+	if (vc4_crtc->async_flip_wq)
+		return 0;
+
+	wq = drmm_alloc_ordered_workqueue(crtc->dev, "%s-async-flip",
+					  0, crtc->name);
+	if (IS_ERR(wq))
+		return PTR_ERR(wq);
+
+	vc4_crtc->async_flip_wq = wq;
+
+	return 0;
+}
+
 static int
 vc4_async_page_flip_common(struct drm_crtc *crtc,
 			   struct drm_framebuffer *fb,
@@ -977,6 +995,10 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 	struct vc4_async_flip_state *flip_state;
 	int ret;
 
+	ret = vc4_crtc_ensure_async_flip_wq(crtc);
+	if (ret)
+		return ret;
+
 	flip_state = kzalloc_obj(*flip_state);
 	if (!flip_state)
 		return -ENOMEM;
@@ -1400,11 +1422,6 @@ int __vc4_crtc_init(struct drm_device *drm,
 
 	drm_crtc_helper_add(crtc, crtc_helper_funcs);
 
-	vc4_crtc->async_flip_wq = drmm_alloc_ordered_workqueue(drm, "%s-async-flip",
-							       0, crtc->name);
-	if (IS_ERR(vc4_crtc->async_flip_wq))
-		return PTR_ERR(vc4_crtc->async_flip_wq);
-
 	if (vc4->gen == VC4_GEN_4) {
 		drm_mode_crtc_set_gamma_size(crtc, ARRAY_SIZE(vc4_crtc->lut_r));
 		drm_crtc_enable_color_mgmt(crtc, 0, false, crtc->gamma_size);

-- 
2.56.1

