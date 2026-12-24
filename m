Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114885;
	b=kEg6jyRGqNPGI+wpAqze8XaWYtQFTPgAdWDeUemnPvBF6Idkv4IP905UM/DhAvD4g6Sl
	 5Ind0PpXG73yemh5F9bWNWC1+wBYFD6mfNCo/QdPvCCA211wWM0/654IksL0JM0gqEREY
	 Us5LRVXYaahwyfcc5sZBc/h8O3G5HbroPHnqkgbtKi0Ra+GpKq9247qOSYHdS0ryPd9wT
	 ApnjbATDuLOyujf9gbMV1kvCLMi7krAV09epPcfqbq21HXP2i0GeFR5PD6AvEcint9G1j
	 SNmctcJOfTqnqBPcBaWVhanVC8Za8r8N3VJrrzfh9o6pxCtauj7B7ebto1z4vYp0vlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7fxocxCNJwrJCNO27QVYWvegggthtYxBuHyBgV6A1Iw=;
	b=sPe3oV1c5r8B3PDOf1qK/ZJiGqLO7kCFDuvANGP9q2AVVN1hiYOZznQkJjH7jSavhNNl
	 gge/Lb03fH6wqzuRWDAgNQuNZcSBf1duqqCes/62GImuGg+nIApA2CIxzRhFwxRyt1xto
	 qw1KGGVkBzTw0WTq0r3I+HB2fbjhNiQAjEQAStgSORWxANRKdtbFJ8JF3aFo3wgor9rc6
	 C5Y1FxphOIT78HLK0o2Ks+ql9Nsf7Qq3FDwreCx/qcfb0j1ta3nwSD5/gWTblQr7ld/qv
	 A4uS8mbSywllu1Z5i8tcPwheTX7YVrgSmfWG/mG4CKCybcdkbRI1tzgVpv3I07C7DDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvGwTlWi;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6DF606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC6DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvGwTlWi
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so19184835e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798114883; x=1798719683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7fxocxCNJwrJCNO27QVYWvegggthtYxBuHyBgV6A1Iw=;
        b=SvGwTlWi1YQmzPdGImc3l4V/5+3SJFvoK+0OvHBwfP9fFuhKy4WzlnXHf6YNmjEtno
         X0xLlSgCJJwoU+g+8oCx/8/HZrbMY2NJr0bIxXvIjj+V0xz2surnMd6ZocFxeyRlFP6k
         HZLpk5iMSR0Xj387EDdQDzwEDQOojcsj96xLSk8ywPsJD82NH3IQ4ArF+oY+KQTm0CcM
         zr0KJp4LmZIYv/K44Nk/sz/AbBaxH6lYrLfQrpxlyjLIDdNF7dKnzLF3QABeq0/ONH1U
         y1ae6dU6G0rN+RqQG+gY+FyDnBQECBegBpRpO5JJfL8bxKPvbLDkORRDhxBKStYWyTcQ
         OpJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798114883; x=1798719683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7fxocxCNJwrJCNO27QVYWvegggthtYxBuHyBgV6A1Iw=;
        b=1aDUUuX9AWiDHdClp1p4JOQ/IyPwiAh2LWhBb7OvxWhxOM+Tq4KwpESZgW/ffezJX5
         7AXtyTI8+X1ISPCY1kXm/F7lJJ5lqzoMEScCWoo8dM9+ER6IabjMhkgXBlIHK7A1wyEr
         fPekKKRxtAh2h/dH1Y7guiCk4Tvc1BDCJENs77cZSgSqBbM32ujan6Lb2Z+Ry4L5uVzn
         zQcMRuo8m7qJaJRbWFVtup48GcFinfCnPPwKRCE1f+hNaegHCAk2I7JYWpEfrEKB0Prm
         R4yyNQwfS24CNisgHFEt/O8nWZ/QkIE5XZPZgSa3UQT3eExaUCDgknOrSnoc6Juimfud
         Qy+Q==
X-Forwarded-Encrypted: i=1; AL+hErGeRgIkcrZR3fq7gUyY+jYwXv4FgLkzWVycegPSFSuh3JbWRyFEmle84ck4at4aLsJkSmDy0VcMxSIYD50=@vger.kernel.org
X-Gm-Message-State: AB4q+uF07Nj7D08IJiHcEHDlTHhi0+VPziaxh5sblBPn+qEkykb6rWah
	1k15yVErylyxiqLSeOPMKztUJUpymoI2lxe0YA+rJAsy5UaUEN9ie915JsFJfCLkPok=
X-Gm-Gg: AZFdTZcaZsjk6U65w01tSlGs0H6+IFArlefnlkH+YP9o3NBhEcnJNuiH9zUiGyI5JPs
	Hz2FS/oy3BRTjvtUr5mUCvVJC7ET5tJJXAEJB1lmxlEUbEEKOpMZvQhp/F/SDkzU65cn/DhS0P2
	KCqCAEo773TzyzYdYopu6nONdfDLYPArRaATf+WtsGQn/ni3kALOR03A1fSTT8PVr6Q8uxbtwJ2
	bu9hZjLArM0u0gsID6wZzLTwo4LtzmJzOmzVK0fAfwHUrXeVNNnlaaYFiH3gYHHTW1XwZdluuZU
	Lss3nxQtpOqCUVcRVJT1LwoegaoBDc+Ej6162XBtQDG52AKZXLjH66Ty6jUKYy4/Z48+6cFP3/c
	DH9op5uc0rlXuaq/o8Rh3lFi6CtjbysDVKd+qrqP0y4tHvGhPr/ZFYHVYYo4XNn3EWIoGNbX73i
	hdgqPnTI128X2n+VA2JKpjOQASO2IKpsldqQHWLWBcff5//UGLFPOzbev1L6ZY+2yxWevifmUCh
	vitJ/xvwq6SjbZPp4rtdXqnsV5EuVZG5ZnOOX9QTCv0vyozR/t72ykFgIBIVBcW9AJE+WzmDksM
	nuySUOI8BLem9vEe/gFcSzGcz3KJCYWosleFY2ugI1uvKcc8/VSHV9otcMJ1Vee+NbUVMZH0IxF
	w4P8Pmi7eq3nrRqoEOsFVsulO7CC2O9g8
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr142530455e9.15.1798114883030;
        Thu, 24 Dec 2026 04:21:23 -0800 (PST)
Received: from lorenzcoder.home (217-149-162-234.nat.highway.telekom.at. [217.149.162.234])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm30522371f8f.1.2026.12.24.04.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:21:22 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Anitha Chrisanthus <anitha.chrisanthus@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] drm/kmb: convert to drm_mode_config_helper_suspend/resume()
Date: Thu, 24 Dec 2026 13:21:19 +0100
Message-ID: <20261224122119.112309-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Use drm_mode_config_helper_suspend() and

drm_mode_config_helper_resume() instead of open-coding

suspend/resume with drm_atomic_helper_suspend/resume() and

drm_kms_helper_poll_disable/enable(), and remove the now

unused state field from struct kmb_drm_private.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/gpu/drm/kmb/kmb_drv.c | 20 ++++----------------
 drivers/gpu/drm/kmb/kmb_drv.h |  1 -
 2 files changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/kmb/kmb_drv.c b/drivers/gpu/drm/kmb/kmb_drv.c
index 7c2eb1152f..c62062fd66 100644
--- a/drivers/gpu/drm/kmb/kmb_drv.c
+++ b/drivers/gpu/drm/kmb/kmb_drv.c
@@ -19,6 +19,7 @@
 #include <drm/drm_fbdev_dma.h>
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
@@ -591,31 +592,18 @@ MODULE_DEVICE_TABLE(of, kmb_of_match);
 static int __maybe_unused kmb_pm_suspend(struct device *dev)
 {
 	struct drm_device *drm = dev_get_drvdata(dev);
-	struct kmb_drm_private *kmb = to_kmb(drm);
-
-	drm_kms_helper_poll_disable(drm);
-
-	kmb->state = drm_atomic_helper_suspend(drm);
-	if (IS_ERR(kmb->state)) {
-		drm_kms_helper_poll_enable(drm);
-		return PTR_ERR(kmb->state);
-	}
 
-	return 0;
+	return drm_mode_config_helper_suspend(drm);
 }
 
 static int __maybe_unused kmb_pm_resume(struct device *dev)
 {
 	struct drm_device *drm = dev_get_drvdata(dev);
-	struct kmb_drm_private *kmb = drm ? to_kmb(drm) : NULL;
 
-	if (!kmb)
+	if (!drm)
 		return 0;
 
-	drm_atomic_helper_resume(drm, kmb->state);
-	drm_kms_helper_poll_enable(drm);
-
-	return 0;
+	return drm_mode_config_helper_resume(drm);
 }
 
 static SIMPLE_DEV_PM_OPS(kmb_pm_ops, kmb_pm_suspend, kmb_pm_resume);
diff --git a/drivers/gpu/drm/kmb/kmb_drv.h b/drivers/gpu/drm/kmb/kmb_drv.h
index 52ec4c2369..1ef38e3734 100644
--- a/drivers/gpu/drm/kmb/kmb_drv.h
+++ b/drivers/gpu/drm/kmb/kmb_drv.h
@@ -52,7 +52,6 @@ struct kmb_drm_private {
 	struct kmb_clock		kmb_clk;
 	struct drm_crtc			crtc;
 	struct kmb_plane		*plane;
-	struct drm_atomic_commit		*state;
 	spinlock_t			irq_lock;
 	int				irq_lcd;
 	int				sys_clk_mhz;
-- 
2.53.0

