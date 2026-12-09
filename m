Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808470;
	b=T388tJnFsUKYid+5v0/6AXPPVtHwck5Js4yq/JDKIOfnuuAT+RIPAIlPfeU5Q+Pz6Dkz
	 Ya4LGK0k6gnABg10I1JuTImrdI+uEibpjbfb1oKBadeXoYIeg9nA3a+ILw5zhM7K3ou8l
	 FaojEg7hs6tit7l/bNRwbjxC12aE8ortpdOKgCvM5L5Nko5wFddpZ8CBAYG8MKQ5rHMFQ
	 f/5YwC2dG+Lff3LCxYlcbn3BmIMzLawvwGx5de/OVnbPrYg/dvmWAmu10tFDfUyv9fLvg
	 BSRW/DtJZN0emBVtw0iD1sbf6ADZQFg6JpOvkvwnucCqEp2Ke9um/Va3C3JTsya51GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r346258JEf//ysnl9gboAIUY5qu3djonqNgLfer/syU=;
	b=OLiIMb/tYiiXoSRYQrVq2tN5yU2uh2HojV5gIfnVgk2GGOjvEXR1s1iZlziwAsYKcgTc
	 3/ycT31LO+PMpY3smfB3SKNBSJqvd6fAO9zuTa3wRr7UWnbLDWYURghyu7MCdMFzVdgnO
	 GT7DU5AHri3666UBglAgQmirJA1ZgbkkdMo7yfs61pbCJPfMemRPzSwXuDa1TPoVbWlh3
	 bc8Qe3hxP/iSmIhH4RkkB9jfS07edNXmBuEC1LDUDA09/RHExz+F57sHPh5oGrwR2uS4E
	 tjy8BU89Ikl8TnA5LiyBRTNpCWSpPbt9fj48+vhlMVB23DILIEFAZhIk4PuZLNM0TZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hwFw4I+l;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166C6606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166C6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hwFw4I+l
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce150734d53so315042a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796808469; x=1797413269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r346258JEf//ysnl9gboAIUY5qu3djonqNgLfer/syU=;
        b=hwFw4I+l0j18jdMQ4ysTULpJyukFR2RolQsMkbZ6Sfojf5jtLyAzy6R0WGS7ZhwQiU
         pGdKQ/x0Zix3f0Ohx5ogYG9ciJToduBylOEsxAY/Alx4eZn2ItVROBUkInhUX23bKbrX
         ZNruNRgmbNz7aB6NaJp4RMvbbzbUaC0GrSG2c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808469; x=1797413269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r346258JEf//ysnl9gboAIUY5qu3djonqNgLfer/syU=;
        b=tprZNVhrcEXb+VCpjHStL+b2xruk0Nul4UOffLsoyxR22uy5lbodSjE8cYTir9DZw5
         SbUyukZuHZvz21FbqQdFlNpZBnckXLoH7adwfbyw6iPAclGANqAauSbrmTDJdEPWEOd1
         /tAve9up5sVRNh4ByiipQ1uHh+r+sI4GlOoQ0pcPK+o4Iw+v3skrbgnY0Te6499K/l4T
         uDlHduQAeoQpuW8Hlmczq+pPrtfWnRLlUUjMbzkCC8CiracAb8xdikJaknnZx+Wo6yox
         3h8uup9+AjX3Nbtqs6Nc70bmC15djGEKTyyFjlBbDj9XMGSF6ZgmE6DJJjWTENmP/QJ8
         bqhA==
X-Forwarded-Encrypted: i=1; AL+hErEnge6Mt1ohS8lXb18ISx5OQzKbu9/7TqDIcxlP4q1nFHVFmLBhuWel3KMeU8bLq/eHbNCt/iwoBVlupkw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Xo+m8sKxA4n/CrtTwxSj1Tar51CiQ1Sh+HK3KwexqgJuppZor
	P880Bnl0PfdbfFDT4w+3vLNTuRhDRCDnkKGq1xl7TrSKtFbKBJUhGI6YMSZagweVlWzjVBmtUNQ
	jtzLiePm9
X-Gm-Gg: AZFdTZfGNQE0ho0sPxRcUQG6o1/pNNdBSUJsdXSfzRdyA1/iZA7oxfOYS4+VTzumxP4
	QVrQJwY6yQanepa1Qh9dV2L+caOe/yVMPlB5cNs1qgfUoL76KifxSsguIAubL9EpP5VaaDRbDJD
	R/LCE3i8cr/1uqXv71OQRM/VWl16FCWnVX4PpYKAADMz7/Yy4KSGn1H1Gmd1qNsZpMRApLbZAYj
	X5/nSvROYlf+KmAmf81GwFLQcnXEZH3k03Rycq2BC0DrTP48ZCQbAJH695moIojMlsxMn+tXw6S
	0MsAtldklN4LxJ0CYoGNPhR1zZndNkf/231gEZ9iOPZ8KZvG6VJHZi0Mig23HJcpJIAmjnX5fTZ
	kQVFGaUk9guE9lPAjLCTCNqyDdAHgmUmSjmNToRQj2s5s5/KhE0MRi7tP5YIePM9GOhCXKzwuCS
	qSmc18mpe8zAf12WV1LBXQnMFgYCvgwFCk6LInt5pBYmk7+2dSTo+ybxeXfHIlJoo60MFUPZzQi
	lQsP4wxySwUaqup6Z4VxVghJ7RlzVJzS3HaGtjZWxlPmOjav7ey9V8vA0bDvo90U5s5vmHiLvDc
	AMpoS+IbyhncCIS8pz8T/nUb6XRXa+fsIGi6km8TdOprN5mTkMGmIQrC/Z0lVAb+NPtVPzWrJYs
	wUG4XHw==
X-Received: by 2002:a05:6a21:2d08:b0:41b:597b:1b15 with SMTP id adf61e73a8af0-41c5b3e44c6mr2210470637.45.1796808469273;
        Wed, 09 Dec 2026 01:27:49 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:b39e:9926:75b0:82ad])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce1747951fasm1150648a12.7.2026.12.09.01.27.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:27:48 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/exynos: Switch to drm_gem_fb_create()
Date: Wed,  9 Dec 2026 17:27:40 +0800
Message-ID: <20261209092741.3169037-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

check_fb_gem_memory_type() in exynos_drm_fb.c is dead code: both
exynos_drm_gem_create() and exynos_drm_gem_prime_import_sg_table()
already forbid EXYNOS_BO_NONCONTIG when IOMMU support is unavailable.

With the planes now declaring their supported modifiers during plane
init, drm_gem_fb_create() handles format and modifier validation as well
as framebuffer creation using the same drm_gem_fb_destroy() and
drm_gem_fb_create_handle() callbacks. Switch exynos_drm_mode_config_funcs
to drm_gem_fb_create() and drop the custom framebuffer creation helpers
along with the now-unused IS_NONCONTIG_BUFFER().

This cleanup and commit message were identified and drafted with an AI
coding assistant (Antigravity / Gemini 4 Neon) after manual verification
of the dead-code check; not runtime-tested on Exynos hardware.

Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
Hi Inki,

It would be great if you could include this with my other patches. This
makes my planned conversion to GEM DMA cleaner.

Depends on "[PATCH v2] drm/exynos: Set supported modifiers during plane
init":
https://lore.kernel.org/all/20261123072455.2221408-1-wenst@chromium.org/
---
 drivers/gpu/drm/exynos/exynos_drm_fb.c  | 131 +-----------------------
 drivers/gpu/drm/exynos/exynos_drm_gem.h |   2 -
 2 files changed, 3 insertions(+), 130 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fb.c b/drivers/gpu/drm/exynos/exynos_drm_fb.c
index 4cff2b2b630f..e73bf05e68a2 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fb.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fb.c
@@ -8,140 +8,15 @@
  *	Seung-Woo Kim <sw0312.kim@samsung.com>
  */
 
-#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
-#include <drm/drm_crtc.h>
-#include <drm/drm_framebuffer.h>
+#include <drm/drm_device.h>
 #include <drm/drm_fourcc.h>
+#include <drm/drm_framebuffer.h>
 #include <drm/drm_gem_framebuffer_helper.h>
-#include <drm/drm_print.h>
-#include <drm/drm_probe_helper.h>
-#include <drm/exynos_drm.h>
 
-#include "exynos_drm_crtc.h"
-#include "exynos_drm_drv.h"
 #include "exynos_drm_fb.h"
-#include "exynos_drm_fbdev.h"
 #include "exynos_drm_gem.h"
 
-static int check_fb_gem_memory_type(struct drm_device *drm_dev,
-				    struct exynos_drm_gem *exynos_gem)
-{
-	unsigned int flags;
-
-	/*
-	 * if exynos drm driver supports iommu then framebuffer can use
-	 * all the buffer types.
-	 */
-	if (is_drm_iommu_supported(drm_dev))
-		return 0;
-
-	flags = exynos_gem->flags;
-
-	/*
-	 * Physically non-contiguous memory type for framebuffer is not
-	 * supported without IOMMU.
-	 */
-	if (IS_NONCONTIG_BUFFER(flags)) {
-		DRM_DEV_ERROR(drm_dev->dev,
-			      "Non-contiguous GEM memory is not supported.\n");
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
-static const struct drm_framebuffer_funcs exynos_drm_fb_funcs = {
-	.destroy	= drm_gem_fb_destroy,
-	.create_handle	= drm_gem_fb_create_handle,
-};
-
-static struct drm_framebuffer *
-exynos_drm_framebuffer_init(struct drm_device *dev,
-			    const struct drm_format_info *info,
-			    const struct drm_mode_fb_cmd2 *mode_cmd,
-			    struct exynos_drm_gem **exynos_gem,
-			    int count)
-{
-	struct drm_framebuffer *fb;
-	int i;
-	int ret;
-
-	fb = kzalloc_obj(*fb);
-	if (!fb)
-		return ERR_PTR(-ENOMEM);
-
-	for (i = 0; i < count; i++) {
-		ret = check_fb_gem_memory_type(dev, exynos_gem[i]);
-		if (ret < 0)
-			goto err;
-
-		fb->obj[i] = &exynos_gem[i]->base;
-	}
-
-	drm_helper_mode_fill_fb_struct(dev, fb, info, mode_cmd);
-
-	ret = drm_framebuffer_init(dev, fb, &exynos_drm_fb_funcs);
-	if (ret < 0) {
-		DRM_DEV_ERROR(dev->dev,
-			      "failed to initialize framebuffer\n");
-		goto err;
-	}
-
-	return fb;
-
-err:
-	kfree(fb);
-	return ERR_PTR(ret);
-}
-
-static struct drm_framebuffer *
-exynos_user_fb_create(struct drm_device *dev, struct drm_file *file_priv,
-		      const struct drm_format_info *info,
-		      const struct drm_mode_fb_cmd2 *mode_cmd)
-{
-	struct exynos_drm_gem *exynos_gem[DRM_FORMAT_MAX_PLANES];
-	struct drm_framebuffer *fb;
-	int i;
-	int ret;
-
-	for (i = 0; i < info->num_planes; i++) {
-		unsigned int height = (i == 0) ? mode_cmd->height :
-				     DIV_ROUND_UP(mode_cmd->height, info->vsub);
-		unsigned long size = height * mode_cmd->pitches[i] +
-				     mode_cmd->offsets[i];
-
-		exynos_gem[i] = exynos_drm_gem_get(file_priv,
-						   mode_cmd->handles[i]);
-		if (!exynos_gem[i]) {
-			DRM_DEV_ERROR(dev->dev,
-				      "failed to lookup gem object\n");
-			ret = -ENOENT;
-			goto err;
-		}
-
-		if (size > exynos_gem[i]->base.size) {
-			i++;
-			ret = -EINVAL;
-			goto err;
-		}
-	}
-
-	fb = exynos_drm_framebuffer_init(dev, info, mode_cmd, exynos_gem, i);
-	if (IS_ERR(fb)) {
-		ret = PTR_ERR(fb);
-		goto err;
-	}
-
-	return fb;
-
-err:
-	while (i--)
-		exynos_drm_gem_put(exynos_gem[i]);
-
-	return ERR_PTR(ret);
-}
-
 dma_addr_t exynos_drm_fb_dma_addr(struct drm_framebuffer *fb, int index)
 {
 	struct exynos_drm_gem *exynos_gem;
@@ -158,7 +33,7 @@ static struct drm_mode_config_helper_funcs exynos_drm_mode_config_helpers = {
 };
 
 static const struct drm_mode_config_funcs exynos_drm_mode_config_funcs = {
-	.fb_create = exynos_user_fb_create,
+	.fb_create = drm_gem_fb_create,
 	.atomic_check = drm_atomic_helper_check,
 	.atomic_commit = drm_atomic_helper_commit,
 };
diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.h b/drivers/gpu/drm/exynos/exynos_drm_gem.h
index 3ff9fa9955ea..c4c6ebb24140 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_gem.h
+++ b/drivers/gpu/drm/exynos/exynos_drm_gem.h
@@ -13,8 +13,6 @@
 
 #define to_exynos_gem(x)	container_of(x, struct exynos_drm_gem, base)
 
-#define IS_NONCONTIG_BUFFER(f)		(f & EXYNOS_BO_NONCONTIG)
-
 /*
  * exynos drm buffer structure.
  *
-- 
2.56.1.987.g2ec0ab4260-goog

