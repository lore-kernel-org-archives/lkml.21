Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831263;
	b=CDjcZbxn98t396bughUbZ3GUVWzJMuPVzNCf/qSZTxkKw7EXFMiwEgJrqrejqFRWh/A8
	 57K5Kn67Wl9tzejfbqXITE7D0Fs6i+rOP56cVCjoBOKu2kBYq1SfgTNzSLm+JQut2aJ/6
	 c7MLFLy3XUwdHFjf1N+GlysXLEFdoStey5Abesmchwz0ZeMoi2QNZYtG67/7cG6JiNf5i
	 tJ3T3KK9Uh+Ba1NFQa80y7lqrn2PJDq/xaf+Hu0hDa6X9cPLmosMzbdcZgybOKPz9LMzN
	 F8xsv9lsE2J+dmCNR4tWSViS+N7EzW24rPk1MO5Ss3w2v28vubUTCvITjrnLeCya1Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vSZQfNhxt/qCJ81ZmSUXW3FcLTpZncgxBdHmT9Ec3yA=;
	b=QwhoA5S10hREMKZuXUzY+ciT+9LqkpMH3mLtgUfeohYyyWVp51cUjdpLXQS9Ikx4LoI5
	 YIxrrRYKK+I2XaztK8A0eSFcxJXyGa3gp07eAN1rbS8om6AS33Mq71nmIVuMBPbKsgFFm
	 apAcx4Ie8JtKuHHNAKLjDazU0IYAKbvVdN73roM8AZe8l1MwOwwb73RxFuqWVlNk/rK58
	 DhM7cLInFph+1xEwzRC/I7cHB/lGILzZP4TAPUZVfiIO5TrDIjbcF6dFqwcvA1JbwscTM
	 uybSsmZrhw+Nq9SwviJyJY9KXxLdzgeTBL/K1/IIu5e7eDS0eV3vEf2uNxhxh3uPanA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRVELqGL;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B8B606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRVELqGL
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso9031315e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796831261; x=1797436061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vSZQfNhxt/qCJ81ZmSUXW3FcLTpZncgxBdHmT9Ec3yA=;
        b=sRVELqGLxZsg+gpXYRVRo/63p7o+N+QbOP3XSJjVuKzXG4Mhpjud4YVlahEset5LxG
         n6EJiTQ+3mgiQLza7HzfvweCBIJbyQYPJH+BJVD+ViVY+M/9kcLmDlab5Vc/p4eV2Wd7
         tT6kFZ3ptWwuIopiFS05oiz11hfCIdJqh3Lt6AmL3r37rYY5LDZ6iJESWfiCBcG9MsJY
         68wFE/0ylu/WyV1RT3hwUEA+0TS6Yj9BwLyekltCZdUfmg0Z1hw3XJIT0vo659GwdAH5
         Af6MGVOLdt+HpGOGtxjzH2vA2jzHUX99dXvoF1KxL4zY4pg71Ec9Ca5TGG4h1XZvls4N
         DEzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831261; x=1797436061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSZQfNhxt/qCJ81ZmSUXW3FcLTpZncgxBdHmT9Ec3yA=;
        b=vz9Ud4oCfW2iL4YbXIG1JWTcrCXRp2YnBnC7LPy7UHJi5fagBnC4Gd6f9Zva0skQQa
         Hsy/zh0IrYZElq1j36sjU9Sgjh8Tp1sNiJ5lEPx6L4zJaYkyWLcwGnO7tMyFBI7zLtu5
         2iqk1Dlu02XSr/rJW/7YTTyAvzPHUpCT3UsproljmW6+D2HLWU9ggIf9GadLAI3wrsou
         M6wCGph/FtDALbPzWGY6J7em0CS3pHjyikGV030W9ElTm7QDTJTStTSIPqzWYH//UsGw
         XpwrUmeAvSLP/Oy62mHiMgyhyXidDq43+/tY419MalTIAb+eibNmghmUDQUz2t1/vmfl
         D64w==
X-Forwarded-Encrypted: i=1; AL+hErE+eY0YjkSFqh3543cwPHv5SO1DcBtp3dsLwR8+MijiQkgpcX/fh5pIlDAEwNk7AZZZ3VWudAvdyhkZS1g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8En0YW4BMNmfg50rIi/JF/RfowCjx48Bf/xZX3pl6p1dPKMBfZ
	6XC5fRDwwMnGdZlrwfn9xhUsWH9XK4tOAlQNQSWgnFBAjHj3AbiSgu5G
X-Gm-Gg: AZFdTZfZPZ/SilSE/yvAmRUrleDTTLNgQ75hSGRLJIjIsuEnvHaPD9xNDk0QmNKUJUp
	R8qWts7U0WUnfNm2dpAD4LnCGxoQLu4bxFyCrU3b3A6XntVTEomM0brn++javSvB0NeF6FOix77
	FKvOVJC/LnhKuf+ZoZpeFMyK+NeFJ3RI6TzsEYc5GPDOnwNqC6Sg0QtDt+qrsDZj7M5e6og9do/
	3JBjFvfnEGXvV4BpDHq2XaatM3c0v0oVhJQnWaxl5It9niumLIMhSCCgM9iD5WqXUQZaqEjy2E9
	QaK1XLMyY8HY+ThCY04YT9weOBYYjf8GDK0rDAASHJn4VPzEN+kDD4JpT1YNGZVoMEuzHtZWDFc
	ynOa2PZRI1eC6dzv2PTwlY66S5SbSm6FJWJQYsYGVHoh+LJfLFdUSk7Y5u8Lx5sbRRltxu3J30h
	cN8wfDyP0F7v+7qEV34IsEWoqeFH2/cvV6KwHwK2kwxxIElbjxhXpBGc/0YISvS8aMORW5CLIN6
	QTXnhlY1A6iWCVd59uFN8Xz9UWMdK5dS+2ihbsO3aJ3dc4bvRYBYXmY0DY8PP2uyOEo61fFsBSm
	U4DDglJcE4uvlm6faYLxMAzMRRqd9vk=
X-Received: by 2002:a05:600c:1390:b0:4bc:4e6:6a6a with SMTP id 5b1f17b1804b1-4bc0ecc486amr59962775e9.3.1796831261425;
        Wed, 09 Dec 2026 07:47:41 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d8ffd9sm42789965e9.3.2026.12.09.07.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:47:40 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/vkms: stop the composer before the vblank state is released
Date: Wed,  9 Dec 2026 16:47:33 +0100
Message-ID: <20261209154734.552453-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The writeback cleanup can outlive dev->vblank and call
drm_crtc_vblank_put() on the freed array. Drop the composer reference in
vkms_destroy() while the array is still allocated, and take the put under
out->lock; otherwise a concurrent cleanup can clear the flag, get
preempted before the put, and let vkms_destroy() free the array first.

Fixes: 45fbe4a3df44 ("drm/vkms: init vblank after modeset")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_composer.c | 3 +--
 drivers/gpu/drm/vkms/vkms_drv.c      | 5 +++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 6ef98984183d..3b04e478af5a 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -837,10 +837,9 @@ void vkms_set_composer(struct vkms_output *out, bool enabled)
 	spin_lock_irq(&out->lock);
 	old_enabled = out->composer_enabled;
 	out->composer_enabled = enabled;
-	spin_unlock_irq(&out->lock);
-
 	if (old_enabled)
 		drm_crtc_vblank_put(&out->crtc);
+	spin_unlock_irq(&out->lock);
 }
 
 int vkms_set_crc_source(struct drm_crtc *crtc, const char *src_name)
diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index 4458f063fd96..99bbc7436b0b 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -251,6 +251,7 @@ static int __init vkms_init(void)
 
 void vkms_destroy(struct vkms_config *config)
 {
+	struct drm_crtc *crtc;
 	struct faux_device *fdev;
 
 	if (!config->dev) {
@@ -262,6 +263,10 @@ void vkms_destroy(struct vkms_config *config)
 
 	drm_dev_unregister(&config->dev->drm);
 	drm_atomic_helper_shutdown(&config->dev->drm);
+
+	drm_for_each_crtc(crtc, &config->dev->drm)
+		vkms_set_composer(drm_crtc_to_vkms_output(crtc), false);
+
 	devres_release_group(&fdev->dev, NULL);
 	faux_device_destroy(fdev);
 
-- 
2.56.1

