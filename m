Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371863;
	b=4djzBzLL5qF0z2gxL8eQgE2izlV90S33/qIbKqDKEAKqXhB2dEwBiOJuxzjmc3dA7e3O
	 SCBavs3SmHTmIlt8saiZCYLzQM0KpTL8AlEbouZtclabS6nfcaEypZ0ob+yM/hR/W2kil
	 ql0cL0prycTZuro3xL4xFAMnNHgAYFzDxesuoTIS4TlJVjseN77ULT+kv32nygVMTjgNN
	 VueYovd8y8swcu6N57tswjVNBtaBzv4XtcSZ2GVu8q4LsmqYbEgoAxz0eFdG5kxflNGqr
	 J7XTsNp+m+oMx5de9nmSqHEBSO/8zUh2o5uudDZJteXXCnPDioCya5MFhvY+1eBtqxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3bpHDnJBnAHLOd7nA4nJRyBNPI3HfgDkhB8ZdePaqng=;
	b=p3VaPRIFCYG56kbmeUGd+tfdChWkJE6940d/k1OHe93JOIWZ/ISV+AXN7/iyZXVirI5d
	 mGrzEyRDiinbo4oWln051g7IgLpVvZUW/Ln7A2a6WgA8/MSAeszdgl5gNSDZeferZUirE
	 DOim1QfBmKZLADhTyWpZcknlAMesRB2VprTflKyfX9waWTdw8MVP+zFSjzp3c0HLUqwKT
	 pM+S3CiZkhElkS0FofhbEREKanEN2Vt/z80WINp1jp6hqbZyhhbPMsF89RtuGArWgcDI+
	 rHeVP+ukMxLY2imtI7OckF5kRDlj+sQ+dmoWJqkMS9ORh+cawT6mzkbLYbqug89lWTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mwYvTzbO;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F271606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F271606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mwYvTzbO
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso496327f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371861; x=1796976661; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bpHDnJBnAHLOd7nA4nJRyBNPI3HfgDkhB8ZdePaqng=;
        b=mwYvTzbOXBXY+BWYSJaE5n+6e+AmAW8zDH8oxDZsiSZufvKqhMwmJT+hKt7o0pbUMn
         F3nWgFSETWUjf1SK/c25us0Wt4Ozgq9Py0Yz53PdOjbvwjGpDzYBs8FcniN2yfmw/azP
         XfX0OLV4PNPYx/eiMr8APfotICxVQrapLqCmMuaEVSe9UGz11Ro4r9L1Q3afwt/H85iq
         7aR2Nwo3iQGMUSujcZ3Wok39G1AxmcKMAmgFE89Mbh9B6WSErXSOPkBhzlOZNxfsUcfk
         TVDs2IkNnbP7vGnoEAJjqUd7f1uCfjKQAvcDhQrwO80J4BwYshmmui1YOIAkZlz3ypr6
         kDkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371861; x=1796976661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bpHDnJBnAHLOd7nA4nJRyBNPI3HfgDkhB8ZdePaqng=;
        b=k90z2kC5xNEk4bjt2EFAw9MEAnF4kyubJYoKPvfDoFh/uXAcJj7u+sd9fx7h5LnMpB
         hN+u4HfTEnOHNu0LKJ0XjY3CKF0sHAjuhMuCUTf2YYMqPpif/ZRey+a/DRYwHFZIyJGm
         b3qIx4O8tDP8PuKuWorlFosz1DJHv4kVrxPuPrk48gx/yXyaH647CPiV9nUKYR0fnIdK
         HjWmr3YhMRqxrO6c5rfmsTUeLS3ygFDatyMghZigvXhA01FRjiGiS9ohRQv/iR9eq2me
         OWv1SFDu/DzzzOTNF17pfOZWm3HKyY+qk/JfXsyszVsE+XTMkjAQt97J3HKOArcWE/xu
         Ulig==
X-Forwarded-Encrypted: i=1; AL+hErGwNa04Rxvl0PRmHcpFQv9kavoagVz+RDS5pptEeYb5BIAnkRx/knfVB9pvRFA6LiuuyCCV8tMklTRVHhM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WK1MfoNHANAio8OjqMFTV9rSNFAIf4uz26O54c5wbjFRkyyLP
	LQvNeXzGgVouOUV4gvsAZ5rqGzs9PpAGew2bQ7sLFOSyQQUBSb/a28WKvjHbsa6Jfwk=
X-Gm-Gg: AZFdTZdzX+US35GTFxmN0Z641SVdFoLTy9bxF2HXZCJaomkC5e1byUBPyR274xdSjHB
	2fPyfUbvirUpPEtMgBuWxzmPVJNm1rcK/zJRIXFyxj6EoGBxpcKpNVoolzQhDjtE+Q1gCsobl9C
	QxkLGeSvXZEraniCn8IigZcwx39XXvsk56TOZJL/IOhBt+wAeQtax/g8DQYmtyepb8TEOwcgq7w
	D02gA6vdmUTyHKZvNhW85bi0IEzdLPnMtVDmoXjm8/sY310DhEnUXQZ2COsU6nRx9ymRqm41ihz
	xvKcpDMmj+Svwooz33nqj02jpjY7lgrCbtz9Y+fIcbTdJIqyhvOjTd2LlgsNy1C8UEn9pDm5Z5L
	VGFFjW1JBAsTubeZ0cACI4YcENZ6APh1x4wVx5bDfae/UXELBicj+LK6xBwbjKBmPV+vbZTFuuI
	uh5N3WI+JN8xZQ0LXse9CnEJP093+pjGaLHL3mKYH0OueBy9pK2Q5pqh5PKErzLaX61lf5YBuSb
	e8V8d04VNoNsua2hBKSi1GuwzFoLERc/TtLNE9aZijq6uzvpHCgimMVa69JDd1y39fSsfedHkww
	bhlUos9YH5xpOcGvQ4VOq83Q2pr78UIyj/wEUfbyoDX/j/GXuzc=
X-Received: by 2002:a05:6000:240f:b0:4ce:a021:2b5e with SMTP id ffacd0b85a97d-4d1ead4f8b9mr2518330f8f.38.1796371861627;
        Fri, 04 Dec 2026 00:11:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:01 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:02 +0100
Subject: [PATCH v4 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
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
Message-Id: <20261204-meson-g12a-osd2-v4-1-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=2590;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=3IbULi5BZthASJS7eKek8t7j+MRvPpSCr8G7p+qQBXE=;
 b=FIId/vPB43yQjFVCsZ7L7NQe39Oaa0towRZKjx0ONWtLjfaLWay1NPGg42a9CW3Ban22osYBn
 P2Ie+Tv0firAu+wVFRzFzScGxnD89qFQZbCLQruQ4Nli+9xBFwptVnc
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested offset
within the object.

Reject unaligned scanout addresses, since the canvas rounds them up and
the AFBC decoder requires aligned headers.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index c17afe6712f9..30afeadc7e01 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -77,7 +77,12 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 {
 	struct drm_plane_state *new_plane_state = drm_atomic_get_new_plane_state(state,
 										 plane);
+	struct meson_plane *meson_plane = to_meson_plane(plane);
+	struct drm_framebuffer *fb = new_plane_state->fb;
+	struct drm_gem_dma_object *gem;
 	struct drm_crtc_state *crtc_state;
+	u32 alignment = 8;
+	int ret;
 
 	if (!new_plane_state->crtc)
 		return 0;
@@ -92,11 +97,23 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 	 * - Upscaling up to 5x, vertical and horizontal
 	 * - Final coordinates must match crtc size
 	 */
-	return drm_atomic_helper_check_plane_state(new_plane_state,
-						   crtc_state,
-						   FRAC_16_16(1, 5),
-						   DRM_PLANE_NO_SCALING,
-						   false, true);
+	ret = drm_atomic_helper_check_plane_state(new_plane_state,
+						  crtc_state,
+						  FRAC_16_16(1, 5),
+						  DRM_PLANE_NO_SCALING,
+						  false, true);
+	if (ret || !new_plane_state->visible)
+		return ret;
+
+	if (fb->modifier != DRM_FORMAT_MOD_LINEAR)
+		alignment = meson_vpu_is_compatible(meson_plane->priv,
+						    VPU_COMPATIBLE_G12A) ? 64 : 16;
+
+	gem = drm_fb_dma_get_gem_obj(fb, 0);
+	if (!IS_ALIGNED(gem->dma_addr + fb->offsets[0], alignment))
+		return -EINVAL;
+
+	return 0;
 }
 
 #define MESON_MOD_AFBC_VALID_BITS (AFBC_FORMAT_MOD_BLOCK_SIZE_16x16 |	\
@@ -363,7 +380,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1

