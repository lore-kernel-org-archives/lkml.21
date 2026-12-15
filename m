Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315730;
	b=as39oPgRfRpMue4pA3L3PG8FFCXIflRrNIZ8oj1kSzkMBsqJZeigzMvnJDIUw0i8BPBP
	 MkVThYcdWEdO/Zb2bZPmcVg+yIzTQS8/xGCl1jK2r8w2SGPVTmu7lPahhp9FqDL5G2o3D
	 p/nCTEsewNPPzUMIXRE/RAkiwIQQqhH3Vo/zer77kPtUVUe1wXu16n57mhUljx6e/8uPS
	 io9pjbme8D5XUWzXkb4TuUS+lBB/a7W3zj1hczG0mcB5ujQy5AuSQT5+vsmM8SVymX9q9
	 tr1y0f3cMohH+NkeLUorxVxDxgnQ/70daMh/tkDDcr8KiZLQfMy+rIFQ13ss/BnxgAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=lOeBymbnIk/H73XcqQqQxDD3NCmODEOgdlOzh789Vl4=;
	b=EFdo4cup2blkonRoe3Me+YmbelslDysX83nKs2Uh+000ecWy1t+uzlB7MsDclf9c9QH8
	 xcGjxTeo9SwDZEqea1pAJrzO1ITK7M48fvhL1QBl0z6S14dBYlNSTEtQd311eDgJNT+6V
	 gkI19epU7j6r2ezI56JyMll0t2eBnaoHZoo2NakUv5HGQoEDtX4oxpHUhemBwU85MhK88
	 kwexbV78sLs10C6oS0Z2zv3RKA+cdrGJrovsh/WpafdAhzPJMWFzcxjkp47TZmRp7dCmD
	 t/jmrNhC0h21Hmc6J/GghxXhJ6+NWGVSpbSZRS3nnoEvhAvlEfr9HS9Ok8ow8p9JR+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKPj0z2c;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1CE606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKPj0z2c
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so2079855e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797315728; x=1797920528; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lOeBymbnIk/H73XcqQqQxDD3NCmODEOgdlOzh789Vl4=;
        b=TKPj0z2cz+woqdX7p5edzSypJXwH4jpwCejYeCg6Q6gu+DVVRUyu1F9D6i2fDgrvLA
         4VyQRlGs7aRHKsjz4rJyQp/7F99AoYNQ9KreySPL9PKiAMHSGJfSq4tHTeuiheMFQ9V6
         OklBi8RaLC6frHdC5yDW96JshpcGG4TaCzIFpj+NsUgb7gfL0b7fhd5HHFv2g/CdoJia
         CBzi1Hk3MjcdGoBtFKJoq+ufBjM+3vJ5rFarOQUaEqy+7h9AfgmSas9VKmBc8nAhTrr1
         oCyT8rn7N16cIKdDUFozOz7k0WKN5BIa0x9dluscxweVpZL0ptD4oRI42jNxYvEm0nPw
         YDQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315728; x=1797920528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lOeBymbnIk/H73XcqQqQxDD3NCmODEOgdlOzh789Vl4=;
        b=KpdBtg5VyPEwVnnZASpx0/VBs4ioV5LMpew+RPiFggRHwP99FGbYJRQ/AkAy2iJziS
         8re7TagMH//HBNgiIi6fZposkSTONecEEiYNoAvM+LYh6+nqHHuZLdUM7yPq/8OtSsj9
         eXTLwNHFRJMU8r5p4g2/dmrAq7I/mMBDRe+/5G0Zt2+Z8L3dFhpU52y7Uqv3qOySavXn
         u+xDJpMgmYm5P7jeruXpjFjmzGWQ8Gxze/7I3IyWzYnINEC22URDgTHueCYz3IDJuSxP
         xnB7rLhckeDsFAE62lrVGjodCFplM52bLC0c5eQxNQNwy2hVKseXl1poCtEKPVo4U8IW
         ysTA==
X-Forwarded-Encrypted: i=1; AL+hErHU51c4o4g2p1AJlTZO+M/E1PofDYJTc2Jx03eLxQjDEGQ5TjmZfyhkx05QUH4Pg6GOhFvMl/Nlp7XpEwQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z92Txvg8CWKjg4IQdojB7x3W5r0H0S9/zKMfvnA6CWWDxMZJXXr
	dwVxyXuJkBUGvX2dhpp++FWjDX4yS645RbVK6kezc1VaFXr0WWN3w9Bj
X-Gm-Gg: AZFdTZcEOA9hvps6apFC6vKpKF5eA2aoDf2ccnYyMeEmLBUp18jB8P7MF9347VwSGqm
	U6GDqs01kEf3CWxkmNB9oq5SfmevFXoAs55kcRsEL1PsRsayk8sK4+UUtV4srFKPoeie6cdaboe
	k8+ElU1UpnHo5r5IK8Yn+nyBsiImg6JoLgrCX3TSOevAQyjr4BSEI0qeLkWpecKsjHO7S9IsSS5
	Irpdi1Q89QUC0meQ0WqiF0/Qm0RAfic/LmauCZqney5+WVtUbvqrG2tTFZx3shkwZ8guuHdZoUX
	tucRuX0Eqr/G+6oZFsGAVJwAt72p5H5Rp93B/SQ9UaatV9aJFCfEUOSUNjSlVsH1W9Bx2zIUA0I
	Fu7pPq2DM+7IiS+5ctWv14WltnDS/W4K/xlqEfQ+JCo/pd8tIQ/G6i7pcx6VXcTCrWT2wfmhV1j
	2PNizQlS1AIqzRUTobpecbTrI9mDT2UOGyoPy9a1qd8bysnFW8MqBCYtK65+U3LSoKO2XDUrw5W
	+do6crZYEvGto84A6uZUWXCm0TuOeZQq5QEEsTwk2Ql5sir3yhCQ+gnGHN2mCc8qUZKTt2RJaEL
	xRXzGLx6zgru1XQAxCbsqIdhXMJJmh2qy+hpOgS0pTOe/3Wtog+0o1nq744F
X-Received: by 2002:a05:600d:82e1:b0:4bb:ac7a:23f7 with SMTP id 5b1f17b1804b1-4bc368c580cmr153016775e9.26.1797315728433;
        Mon, 14 Dec 2026 22:22:08 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm27483785e9.13.2026.12.14.22.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:22:07 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Tue, 15 Dec 2026 07:21:33 +0100
Subject: [PATCH 3/3] drm/vkms: move the reset out of the modeset setup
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
Message-Id: <20261215-vkms-init-decouple-v1-3-bc7eec579815@gmail.com>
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

The initial atomic state creation is the reset stage; it is not part of
building the modeset objects. Move it out of vkms_modeset_init_output()
into a vkms_reset() step next to vkms_modeset_init() in vkms_drv.c,
called by vkms_create() after the modeset init.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_drv.c    | 9 +++++++++
 drivers/gpu/drm/vkms/vkms_output.c | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index c5c26ff143a2..9fc93879cb39 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -207,6 +207,11 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
 	return vkms_modeset_init_output(vkmsdev);
 }
 
+static int vkms_reset(struct vkms_device *vkmsdev)
+{
+	return drm_mode_config_create_initial_state(&vkmsdev->drm);
+}
+
 int vkms_create(struct vkms_config *config)
 {
 	int ret;
@@ -246,6 +251,10 @@ int vkms_create(struct vkms_config *config)
 	if (ret)
 		goto out_devres;
 
+	ret = vkms_reset(vkms_device);
+	if (ret)
+		goto out_devres;
+
 	vkms_config_register_debugfs(vkms_device);
 
 	ret = drm_dev_register(&vkms_device->drm, 0);
diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vkms_output.c
index e28c287b1b34..31631cd1160c 100644
--- a/drivers/gpu/drm/vkms/vkms_output.c
+++ b/drivers/gpu/drm/vkms/vkms_output.c
@@ -89,5 +89,5 @@ int vkms_modeset_init_output(struct vkms_device *vkmsdev)
 		}
 	}
 
-	return drm_mode_config_create_initial_state(dev);
+	return 0;
 }

-- 
2.56.1

