Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315724;
	b=XTJ978FKyF1CaFCRr2aoHc8UWx5K7SMhI2CvCRI03G2Jemcs4U9CFD6tufVojWfsLuyf
	 Y4NDGQYUn541oFRhMjrfR8JxwiGvoIPqnykQFkkLd9sXEMXU0Z5OLOn+LVqAfUsSCSENt
	 9P+Kc3FBB8iLdls82WSptPlC2oZ6rK03xO7b30Zw9iwVATyAk6AtUttH6IUXQmzq3L2e4
	 KpVpoPHlwuRnwzXnLs73zTeP5myUFV/ZcktLynl9VQumU0jAfju180T2Ap6LfEBvsPtlM
	 638EIOle3N5DBBUntFGqyOVithJE9tYu0z+Ejy9VSoHL5th27DhFnEGbRh+gWtB/wiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=z91fMXXb3+YpDPQfVfiaj1xy1x0bBaAan3OqN9+ii/s=;
	b=ZMcE8e2kpx32OcTu6FVrcJOShiuX4975oFO+It8W5u6uWUAtNwn5X+A4TK0tb5h8fEGs
	 O2Ob8xTTxYJIF+RHNV4jNCzVfYlc8IV+embn8rPVbfetVmKxv3MHbeYxL1NOtn7cNFRfL
	 5cVeq0/F0xvPH+E5n06VgloJr2UD3XZ1rMb7qw2ghTc+CfPP5kG0xD88sXBJm/7Nq2I3w
	 MyCSm8yJWIqbJ9uLDQy5aDFta7+ddc+agqoieriWfszFjud1cjcppc1zEs632PUDa0Y7o
	 RQqL2+q2Nyw57FYUlhQw2b61FXg02mHZbYdEvWkGSjt4RdjoRdONuNkRTNzvy5aconw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aXQDt9P;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B3A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aXQDt9P
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so1878095e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797315722; x=1797920522; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z91fMXXb3+YpDPQfVfiaj1xy1x0bBaAan3OqN9+ii/s=;
        b=0aXQDt9P3B7jEet3uOlZkE30QDFNTfo7N9Q7l7XM61SFSbu81jkcxv4i/393nCh7lm
         X1GKo4pcHchgMBETSzUCUM9KBIWIrC98ZSkwfnS3UWylqXWQNM97a7pRn7iQ7feVfM7K
         oh/fHC/TiraS0Uyzwm6gETKrTDr0mtkMCCgaeJ7ok8H2I3RnLzO1d3P4iSc63uWSBkEy
         KcK2KgKVrU9hftjCCZW71mkY1Lcwru01Lz/EI4xPnqE+FSVDRFSpqpGtmFb6ztOeviH6
         xxNXKExRVRbu7sR+U0qWO7sXxlk6MJclfOk4uEszU/3v5sr3VBgFDDvYUppNVxOSw/az
         x0jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315722; x=1797920522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z91fMXXb3+YpDPQfVfiaj1xy1x0bBaAan3OqN9+ii/s=;
        b=Ay5XbPY5DfFW7JWwtfJto5Sc+WZN+RTkhRlc8KGFe/o4qz5NUj0t+hahQaAMnJYclD
         TNxbr0NYlPP0pmFWNhT3eXuZZFjUynzuaRPOGbgSXE8RXQR8Arbdw59RNqM3ZvW06sE6
         Ag87X4zm7m+JwdHFSDI6HWM6OquRdFw2ej4wrEvVxi3sNgBEpOp04lQk2cmnwPLsvlS4
         yiDzUNEFvqNEvoJEIMQd3XhrTZhsQ3o8bla21SJJg8kmj5+fhtyRyfYoKwSxTBgqmBlD
         /LGdD8e2jjBCsLxN4UWW7dwh0A0Cor33AtwaHEMmiujgWtrdl5Rmb7OXMTOkg/6Yw8tU
         +GrQ==
X-Forwarded-Encrypted: i=1; AL+hErEzpiGjfKaKwQttCFnrQ566Utd3L6CHVF2YK9JkJ7l4zTXhego1bUcEhCtorjM/QqbfzsqTAJFn3IHFFb8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RFMvYA1l4g20EzIYqv9tTAEOwoP7Ys5p+eiMB3CRcWk5+zYjY
	t/QRZN2ELFREpFSvERfZQHNFz8qtdquiMzoQ7GTLmRCORDO00MGswPc5
X-Gm-Gg: AZFdTZfValdwBIqz73jl2L3gdgwiwrEIaQRRx9ImEdvO4y98rCVThFSah9CxASku1yM
	v4xVDstkm7nAS+cQnMTZgUsZv5wJ9AqlA6B7aYdCzoXiVYTOO1QSuVQNbBB3qjmIGqTgUGNmrZ2
	r1u5wjcYPPN5lnaQ3OVkdUWhDZa5h+uJcDFGLRSmJOL5cAOozjs10JXYXaErAxZbSF/g72wRM/2
	icIp7wEu/u/fLLZb1BuIFvIW+OahGqqORXSi850/rYczd6o6RWcyW3zMGZV4r/SnIz7lByEl+1v
	B6jmSTh1zCyaOeXHJmsx5xOgasgtk5i3+pZ1+GAi9ogjZ8WMT/rjeN6vq+goTRivAK0P1T4uj4i
	HxaXvVG4IuRfDHAoWq4F9VvCyb1wEk/uIUhDDSZhsuAzi0Jknu4v332ovAGbf8HGdt9XHdkQY2L
	1wBSMqgXczLAZI+0KEVkd9Zbf0p1t6Oyht3TB5E9dthIQseIfo9hW0DRL01cm9QxtK13bC/owML
	UWDADEOPrwY2xefgt3mQKlcWqsXapZWMmI+FszIymLjm8YcmiYfOFhcryY/yvVMudS7BxXCrjYB
	qzEmP/Xx9NwkfOuTWd02IJcvmvrL8gJcAniSLCI6CvP06dstS9OANfuSk30+
X-Received: by 2002:a05:600c:1991:b0:4bc:2d6f:cea5 with SMTP id 5b1f17b1804b1-4bc36818c8fmr148592415e9.2.1797315722282;
        Mon, 14 Dec 2026 22:22:02 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm27483785e9.13.2026.12.14.22.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:22:01 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Tue, 15 Dec 2026 07:21:32 +0100
Subject: [PATCH 2/3] drm/vkms: create the output components after
 drm_vblank_init()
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
Message-Id: <20261215-vkms-init-decouple-v1-2-bc7eec579815@gmail.com>
References: <20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com>
In-Reply-To: <20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

The writeback cleanup calls drm_crtc_vblank_put(), so the output
components must be registered after drm_vblank_init(); otherwise drmm
frees the vblank array before their cleanup runs and the put touches
freed memory. The initial atomic state must also be created after
drm_vblank_init(), so drm_crtc_vblank_reset() is not skipped.

Move drm_vblank_init() between vkms_modeset_init_pipeline() and
vkms_modeset_init_output(), so the output components and the initial
atomic state are created after the vblank array.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_drv.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index 1362f0bed92a..c5c26ff143a2 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -198,6 +198,12 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
 	if (ret)
 		return ret;
 
+	ret = drm_vblank_init(dev, dev->mode_config.num_crtc);
+	if (ret) {
+		DRM_ERROR("Failed to init vblank\n");
+		return ret;
+	}
+
 	return vkms_modeset_init_output(vkmsdev);
 }
 
@@ -240,13 +246,6 @@ int vkms_create(struct vkms_config *config)
 	if (ret)
 		goto out_devres;
 
-	ret = drm_vblank_init(&vkms_device->drm,
-			      vkms_config_get_num_crtcs(config));
-	if (ret) {
-		DRM_ERROR("Failed to vblank\n");
-		goto out_devres;
-	}
-
 	vkms_config_register_debugfs(vkms_device);
 
 	ret = drm_dev_register(&vkms_device->drm, 0);

-- 
2.56.1

