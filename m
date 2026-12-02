Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206342;
	b=IW25S9pIdLuGZfM9DdUmAqka4FtBsFl6PPrjdBVZ6Gth6Pb/Zel+2oOSfLUatRHeFabC
	 bo/3UC5ti0yH83Sz2M4QM9q2BQyJNM3A+EE/COgHmb4uT39jiRK6Ke7A6M4vVMcQKUnRS
	 idN9O084a0Hd4nl/9rtbjSL+wpuX5vOadLteci55Mcogu3Rb/F5X8LS8pIK9WSktgqdMW
	 pY27k0wNqfeD+oB71SI+rYhaNkn7AXRsvLxfXzx9Pp9CchSSipLwBfQeRIBQ7QpojHJbT
	 ZUCb/zTzBhRJ9QyVKPxk7oynj+Ci0Ki8wRg8h5NBimmFzV9UlUcmafsEM4pTNpZQBVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z8bSPbufXAb5F4vbkDn2+rW3p46u07FhqdsrDJmn0lg=;
	b=e2KkIpEQsN9qfWV0+bXoKZzIbwQBtrj7wiKymT37tPXghaionS3b5QWlowabATC7Zpnw
	 QYMjNAj3CyaPVeblg2L0GQrCxBlL3X5fgqUg+yBOEJbezFaO61DQnY9ygKS2tiz8fmaSl
	 GkB9Ka3UgT7nmoXOg5cmHTVdTQcluTZH0ZSnpunds5vP0n122yzyzP7W0z6i5p+EjEUQE
	 pJSLr3TTc/H/ARcSh1M+HUvg4z9xdOul8MC3YU5XWmlBtYOYFq7CvrYnv4/kCCJlCqWWm
	 +UQ+Ib3Yg6SzkHrAjaHBddPWfsay/AShmMv6FZD3cxiXJTpd1pudSzlxvOAb93gWHFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3mMtrk3;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11951606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11951606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3mMtrk3
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so99598745e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206340; x=1796811140; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8bSPbufXAb5F4vbkDn2+rW3p46u07FhqdsrDJmn0lg=;
        b=Y3mMtrk3U2c9cPduE9HWGD8uzEPGDhydIP9P6BPDe8kEWDPHS0ydmp+tWKsa3QODT6
         OILJL/88cGjt8TbVIjNJC486vRVLERM/V2E1wg2uDrfX5zZPG/roG6+wH92JwYdlGpRd
         mKmqzVKgmDneggKI3DMp40j6C7KV10pBzp1P8Tx95IDBMHiIUpmki8RWh0P/DIScBgW2
         Md5v2jxzm8oeAMoHHsQUAjbSKxgEVDibeu6rbR/OrOarfb/u0hazn10pRkjEhr5PufPS
         sSYqodluaWFDmPVr1Z8J3L/B7Usnxs6XWlR/iYf2VzRnCCx8+jbpFTBEc1jTasC4933D
         lkJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206340; x=1796811140;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z8bSPbufXAb5F4vbkDn2+rW3p46u07FhqdsrDJmn0lg=;
        b=nzEB/8irh/q9rORkh0avK6LE/C339I3Z4TSwuI/VC0KvSEAtjGI3a+Mqc2pZEZqKd7
         v57q5eHAiA5eqU75P5XIiVrvwZu1sTYpLYiCzsKbbatGLXNruoyQrnKnTs6MfRBjVRtq
         QFUkZhSPcjo1cQVJEMke8TnhRyc4PPexRvpX300QkA0qQBrbDxgJsmroN+kRpKfQYgLa
         s9e8obhjdD/MoBedI0pNMvLWKcRvfL5KBrAZbH9fyVm4TDpg8jrKE0aP1aDYyukl+a1Z
         yfqg/Wct90tkMmMFbC8mEbPcaHaNMvCW3HHr0dx7oVqueCGeno05pZqs5Ahx7OBv3tmF
         TGig==
X-Forwarded-Encrypted: i=1; AL+hErHXdmK3IsxdE6MWJZpdIAoUwrXkN9IFPslyCBMMNYdDwsNQ3x6proVDqoQCNh6DQ20EZP4L2jNWC+zjLWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ppmIJwcmqVaFZA7Hjk21kfckX1sOiQptoc3JldiEbUTe9zpEY
	xVA41TtKv8nicghis3INAapinULfZz5r6KKw2izhIw7kjvnuhgpWRRJG
X-Gm-Gg: AZFdTZflMqSVzzWYv1vx4vJgiwgMfUE+vqP39RlVh25GWbt4Jqe1BR2mE/eL25OdJJt
	HwLuR2ETL9RUNadlCmQz3UJgNO9tlbTMomPfwgiiuJc6rnelym9wfz4HGemQKde2vwRZQTmRzyQ
	hriR018fuD8Y4QiE5cQiXY/rqH/IFXJHzF2x3o0Aed4pPolsnlcYoeEscMcZn9MgDjEDYEqMgSw
	na243xEmag08EoYWk/vz4pWMLMA19FoSIYpLDB8c50pDzQRLFj+52YnHLpJoqbBt9APGzBUWmC5
	9m9cUOWg2fkCK6xJhArHM/gDJXCFFqnGVNHV0WejOepOVB60T2MAZMZsp9FQFbWVoJgTEKXSTPl
	Aq5TM0+IVdt8tLp8Y+f59iVwGYnKzG1mtyU8pFuTdA2RYcWTNvFMd1/kRMHtByC/+fl/MbXPwhU
	04vv782lP+5FJyAarHGHVcQUVUInSNB0tgRNrbLyt6novFMI0JRi0/YLz7yScib5PxT+L3eqW1p
	BbXJKntHvmfRLsVBqws3vCE8HZFYNZFxWabebNbAO3X2DYYlgmZut6jOw1GmdHNxEq3YIl8/FzK
	bHFyxTJnksC8SYIMnKCkfF+bsUYH9+UusBlW2MY=
X-Received: by 2002:a05:600c:a088:b0:4bb:6473:cde9 with SMTP id 5b1f17b1804b1-4bb8880f2d8mr686317665e9.6.1796206340352;
        Wed, 02 Dec 2026 02:12:20 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm704114235e9.2.2026.12.02.02.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:12:19 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 02 Dec 2026 11:11:57 +0100
Subject: [PATCH 2/2] drm/vkms: skip planes that have no framebuffer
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
Message-Id: <20261202-vkms-cursor-ci-v1-2-ff0140820268@gmail.com>
References: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
In-Reply-To: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

A visible plane with no framebuffer has no mapping, so check_iosys_map()
rejects the whole frame. Leave such planes out of active_planes.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index 019d7bc90cdc..3f98fac7ce92 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -133,7 +133,7 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
 		WARN_ON(!plane_state);
 
-		if (!plane_state->visible)
+		if (!plane_state->visible || !plane_state->fb)
 			continue;
 
 		i++;
@@ -148,7 +148,7 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
 
-		if (!plane_state->visible)
+		if (!plane_state->visible || !plane_state->fb)
 			continue;
 
 		vkms_state->active_planes[i++] =

-- 
2.56.1

