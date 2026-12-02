Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238962;
	b=nkvq4ZUNvrSHJHhCiSDB62ymkkIzi5ruTq60ZB5MPz8mqh+LqyLdTd/Q2iJomgJNoe5q
	 rmkhgXl+JChnJY9MbpSvKtXLcvlZAKxlv1btiWqAFqzuF9NpD5jRXio2paTJEXu7DtanD
	 2AdHJoZC5HwSe2SVlTDujv9YtXGL4L+s8xFd7n5QaLD6FFFgL9dyMxlmj6vZp+Onl1ZQl
	 nIXbm6PZy2kOCpM3xkQApX3cvdHR7p5S4K5WTH6++aNR3D7ChqPfaF9wlJ+0qSJ224IWz
	 xOdbk8HytQij0CskY4Vs8wNJiELOfM0B0A5rI95x7P9uxpl+5V41Vs79141z1xdcGuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0KYRZFmFhSwTJP1LTEE6lbn/eZBNTHILT6+Vd37e/Z4=;
	b=dhALfGQBxDb+4UsUEaRFsHEPHf2LFXAFs6XUsejtHVoIISg9h3Ab/SLLTdM6tspgYQ/7
	 wHLo4dDTHhklYEBVKIV54b8bZFznVdcHxdUcn3oVgEuzFvXo/OLuilVIQOhUrRZMwp6eq
	 7Fc8QWEI6wiKCRC5xUuks5T4a/hICfWE7w6xFRgEh8KlyjUIZ+BSGLasmURbjfwQPNXdZ
	 WeDMANtZ7mXaPYT7esIQ/wqyVuN/qStjdSsr/K8luE2Uw5x9/u7Uoy1zy/K3C3hEIBqPH
	 f1euuHANX2Cc8t3k7k2S4WAGomeQcJNuVCQ6sJMtAXYZXorxKqf2fbCV/A+eGIx4bNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwGrvMjn;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071F2606A335
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071F2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwGrvMjn
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso123072a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238961; x=1796843761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KYRZFmFhSwTJP1LTEE6lbn/eZBNTHILT6+Vd37e/Z4=;
        b=nwGrvMjnjhqw5d9OsbndPjixo5dobNcgMC4cDskfWxRmiYakhbRo7bmvq8a4I9mxQe
         qI8dRLOZTLWZ235v5xbSLezjNrP6cDIqQo3R+qunha99QLpO2hh37bUtJc8I/4dTP2ZI
         jz4Im8R52SLsqpInhtzbBLgiQ+5r9HheFZ1wugna+qj6C5nDrJfZemP8ageW3RfUETtT
         E9YZdZO18FgP3TpXlSPS6I3vvh+tp7Yi9UPfjD4YeGnEePLE0GRsodm0aWa3aA6G/9cN
         mWV2/PjSvF6xc6dcD6i0k6UENzq5MSCoyIiC9rZ97vukxmBBO3ibOYUUBCuHQzGJfswx
         BS8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238961; x=1796843761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KYRZFmFhSwTJP1LTEE6lbn/eZBNTHILT6+Vd37e/Z4=;
        b=U7Qqzgq3V8K5+6rSsv5pZi3nkQVUHLS+NPa0P/cATsjgNOjhEIBkniMGxlFp+q9qLu
         jgtHQvUezlYyJKomQqOw0dRnfOIPaP8hqi72GxOQ6vZGHG3Qc1EZaCfgL534F66HfYQE
         pnUes3I9MktnXfGd3Wy3aqfMjLvr0n3gsH9y3s7k/v4Vrh3EK/HYgNayxZpWmg3oNBEo
         MAYswkI9sL3sN5V7lhnZJ/msQmDP3YulgKzm4e88lJjDj6ggOx7VpMRvxAwcRKyxeYCy
         B3OxQEHCovn9j7vVerBc9c/rkYoZ2n7RjoaUfegJy3SXJa77sUp4pKpRc6QaqHNOeMKr
         FtCQ==
X-Forwarded-Encrypted: i=1; AL+hErEZeJ5nrsGQBc0MuqGbpfkqmpBkpLXD9cRZwMK7GslH+3Fieq8jVLPimwqwvH/2b2pPNwmRPjQdM31SBDs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nPkjBewapr6MjsmAFr4hRZmXBKR+Q1/Iajwl73Tni5RZNdsEF
	bTcEEfyJCAukmHC7mpBaCIdIKJdr2J4g3/5KvLl5JF8FcxU1+3V1VcU=
X-Gm-Gg: AZFdTZcOvidCiXS+jXQqF/WJ6kJ+/IVHPcekCJV5ZEgxV/OKvGlNw1PqKBOCoZswgWc
	NMCH2h82oRg+sGuz/Hfc1SkOLiwXWlOCSJz6q6A2luGnM4inmDxkIkBiH9EHtWtrBFEkGoZi2Zv
	F/ovbjdmKZM1KplKALzglat8XctjA9dnJN2Ud2y73ntkmg67arspZMj7McZf7tT61TN5qrnc85x
	uM+TYf2Sp5mba2kUfyP6GHLxkbEwfJOHLSh14XLmm61Nak3ofJaHJO26KDAqddBYaQhOoiHkrl/
	jJogtvcmqZ2jKem2rw865Y88pbGn0EB8W6XQS1qBITOkxonEjlNNCQN+8enim8x8errbWLSGlw4
	zA1E6Nqvi2au5NASkfFzpAC4e3pLmvj25SaIFH+PaYiHbuYOMoPDy/MSOafVW+lr0NC+EKfuZg9
	OBmvRsuV6NsK1yEhzXtD24x6BO1jXXmkJVUafEjayCvVxTwid3GoCkdEC1EZhwSlIkY474xt1CT
	GlZzFGk8iBVnxmBj0gqyNH5GS2KNszjI2fyD4fkvkr3RdJUdHfWx/U4On0=
X-Received: by 2002:a17:90b:5887:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b41c93c24emr26877500a91.26.1796238961284;
        Wed, 02 Dec 2026 11:16:01 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm496084a91.3.2026.12.02.11.15.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:16:00 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sam Ravnborg <sam@ravnborg.org>,
	linux-mips@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/ingenic: Unbind directly when the IPU port is missing
Date: Thu,  3 Dec 2026 03:15:55 +0800
Message-ID: <20261202233911.cc464592b027.ingenic-drm@gmail.com>
X-Mailer: git-send-email 2.50.1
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

With CONFIG_DRM_INGENIC_IPU enabled but no IPU at port 8,
ingenic_drm_probe() calls ingenic_drm_bind() directly. The remove
callback chooses its cleanup using only the Kconfig symbol and calls
component_master_del(). No aggregate device was registered, so this
does not call ingenic_drm_unbind().

The clock notifier and DRM device remain registered while devres
releases the register mapping, clocks and DRM device reference. The
notifier can subsequently refer to freed driver data.

Tear down any aggregate device first. Its unbind callback clears the
driver data, as do failed bind attempts. If driver data remains after
component_master_del(), this was a successful direct bind and needs
to be unbound explicitly. This also handles an aggregate device whose
components have not bound or have already been removed.

Fixes: 3b5b005ef7d9 ("drm/ingenic: Fix driver not probing when IPU port is missing")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on drm-misc-fixes-2026-11-27.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1;
baseline and patched objects built without warnings.
Both CONFIG_DRM_INGENIC_IPU=y and =n were checked.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d8798d1946249bb3d1305817ff29e..cf7b0f914fc37bf7648d4d35c856911ab3c2e30c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -1480,10 +1480,12 @@ static void ingenic_drm_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 
-	if (!IS_ENABLED(CONFIG_DRM_INGENIC_IPU))
-		ingenic_drm_unbind(dev);
-	else
+	if (IS_ENABLED(CONFIG_DRM_INGENIC_IPU))
 		component_master_del(dev, &ingenic_master_ops);
+
+	/* A direct bind is not torn down by the component framework. */
+	if (dev_get_drvdata(dev))
+		ingenic_drm_unbind(dev);
 }
 
 static void ingenic_drm_shutdown(struct platform_device *pdev)

base-commit: bf57105b00e32d37b666c029c8c6b8708391da20
