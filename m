Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327915;
	b=i8J72dELBjAQiwMBaC0yz45UnlFvShhPIPXPkDdDHy4nkwluQs/RQYjeI+OoCyI+4erg
	 HGUgsozuuWqj9epOywTif5EvmEppTQNCwhB+CBeIulJwRcng9dcrBEaOZgVfkAkO2+3uf
	 wkuZYfh+qN+s80n/tOnosYeMPK0gHnR6ujIczMxH5NhBFJ+8v/gzd7yaGg+vU8W8sMDqi
	 nkOOM585bJaPyIrhOJfPsAuyv9XqTjh3UqP9KVb5T/cxsl1+oaxwb90bPuYnj2yJ0l85b
	 2cUljNgdaYKluU/KEfAAitzP/MTcOONyBJCujeRbahRPb1tl38eDpLvYq10BxBo6oPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xPS4qO3+v9tUjbj5vcJEHQsRnWz7A+DrgDXmCyEwO48=;
	b=Mx9F3+KV6NHRHpMFwdrrmSxslEJvd/ybOCxpibQVMxaLPottKvbIcAob4LZlYjuodjp6
	 4p2vG4vzuSZF4vUIW+pR34FnETaF/3R1w0mv7G8lZd7eGdPfBw0k/wCa9gPxcblPZYn5t
	 Z9869U7yHfkeN2Kuxxhrsw4SafPCdL5dCM/2m+iqkMAf3o8T91vp6vU61kQCBA+t0D19U
	 FHffn7f34TC/3FQjxsYH4nC18F3UfBwy/KNrw0ALOxEb4tBqm/oxDev8HyPjLVcCGUJ7K
	 awCeHTDtxkMgPTOp7ZkLSiCOevqgbD8EcSabNaZbXYMLsse+G+6Q8SCRIHkWo7pnoPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=I94dRIqB;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CFA606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1CFA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=I94dRIqB
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so1923715e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327913; x=1796932713; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xPS4qO3+v9tUjbj5vcJEHQsRnWz7A+DrgDXmCyEwO48=;
        b=I94dRIqB0CEAQRyfI5+s1tbGHOUCH/vGS+YIZuQlh2ZP7fxmrTEElqnWxSrKnmhf0G
         zwN6yXknjpF28QSv6ArxRLxgxEBB19hrjKnbJI+h1fhir4EpFD2XpdqojulIj0P2IDg2
         A1rAONht+JkYijSFgt1uKF58ly3LE1uTnPyCmOYP2b8Lb38tPW4EOMSdXuwAHCU3OjqA
         8giZIzvT7Jaj5e3kIfmJa7Vn+wy6ZW0PMxmL6celdzIjZj8jScUbR1E5PCkyYJdVk4E6
         k7JVUgd0W5UxwTbC5cHRPO+TsauWGY6SqAtLQHk9/FuTNOde0/uzocdRzcvh+XrzH6Ch
         mjYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327913; x=1796932713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xPS4qO3+v9tUjbj5vcJEHQsRnWz7A+DrgDXmCyEwO48=;
        b=G0kY3ZBp6fhiHdY33MsSdKL3JzUq8STofC9C1I+k4jPDMMFEPKNUeqHm2w1c7B4ow6
         bpDhPMZiJ9n8VYb62d4EGsbcBPmS5KsiIKLqzxmR8qInSmmzF6ro4Ckw3jCrj5lWdqjE
         HUlCVHrc7wlAOsT9kXUtwYCv8WVuBD3BPqNiUPf4ZZv1DgW6FhJ7daqz2C/T96jD7X/3
         161guqxogJfMeNFqbQQE+c1cBJwPFlUdpabWBls8a6X+BHAZo/eNBD86wMpjycOAy4Qw
         Ey7L9QuP3F1RGRpId49xsjJ6sHUtAOn8++62qpod7fllu8dHeuEzcvb3h6Em+kSA7M+b
         DGUw==
X-Forwarded-Encrypted: i=1; AL+hErFhg5OCcyM99saVtujDA8vGVMbvz2AcUC+B3TqCLxa0sInw2yFNcJmhEKFdmdv+ZiSHGD7zCTuRMnUh8EI=@vger.kernel.org
X-Gm-Message-State: APuU4Z95h/2riXj9iL6ksjPNRW2g/9bAcOM234/VrTuq6aWIf4TKp0SI
	MZilP67mpsr7Ya4t+4MG9bGmPvQGFYN8JwBHQpacQXeTHqAslhich0GWc0B21AeGR9M=
X-Gm-Gg: AZFdTZeTaXVOiIJTTPYwQAmeX18q28jJtAi+4M2hVI/hYZ63prpdLy7E5iPvT3xyAQo
	ugfOwLsJPK+k4UBeUy8icwuY8f/+qauxzgIE1XyJ8GYyZpy66hu+N3WdPAx/aDFQCz70slpR3qg
	IcHfC+xQyNICUNnom5tRPqBAKybYIAFjk7fkIrHzxMBTe+SA2oMBb5hK/PqrXBKbK+g3V0djKfg
	5Gkvr+9EU3DMFMuF54NlDGmbD4MqsOV2zXVFpRyVBsB7WDMfQAHu2VXsVF9IaH/7nNUb5sqLDe+
	Ox0Q5ZaRuXZ+w+RnFD+3K7k0FK4q0ua2YD0+IvUbLpQ7NZYU7B2YjZSXDYxHjGhRJFpTFDu2u9H
	Dth3LJDVqYWTNJW8J29z+Eq0jUeoR/wX4vRzzPVM+WnRUnu1FBT8QKSz7j40tftFCxhFauqBcqb
	SYQR6p0l4BrIO7LfiJdzvRRM1WUU1TdTS8xBHt4i36CD2EVbyrFuVTOJ2gkxXTxG7BJB29oUvhs
	L7Cbre07Oab6EwcdOnPq0fMWZKoU09FEKFqngIAH15IMxp8wRfV+OJPgKlsHnGPsoFfg3wdkqgW
	g1L8owRrnvWeSmpsLWGtvUk0kxdQB7twBgjdW0sSr9gQaDaj83k=
X-Received: by 2002:a05:600c:c173:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbe19647admr58572285e9.2.1796327913279;
        Thu, 03 Dec 2026 11:58:33 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:33 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:49 +0100
Subject: [PATCH v3 1/9] drm/meson: honor framebuffer offsets for the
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
Message-Id: <20261203-meson-g12a-osd2-v3-1-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=1022;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=ICZ5UED1JpM6bi5SdRZzbfLO4Wkk3f/Vgy4CP8vtQ/g=;
 b=zhSYCanqTB2hvtUm7rf2fkCB7u0GjxejA6Bz3k6xXS2Qu3XMS5iiWOzwKu/VOiBwzP4frE+cI
 40NlqrFibyFD/o4boA4gLZ8HkYdtU9vjOtkjYa65mSeIu56tG28+j6S
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested offset
within the object.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index c17afe6712f9..7174093227fd 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -363,7 +363,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1

