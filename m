Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713703;
	b=JUFV7b4Y9yd/zveE5PD/FOeDlVeQLoXWnpUKiiAxnZ9AZqYJL9tZPlcp5sk0ElSfM1Xt
	 0leRNA238J/iaUzs3pAHardw+HD9kIdbfU7E6o7KJZggBpne0z8uilbSYoAxpgQ7irLkf
	 +1tnWty6pXD6OdDLdHAkKhNWQRtGIgD68aDOBiYi565FZ2MY4vEQvQHL829r/MDbg26G9
	 DCPEX5TXNHOHiYJjiXR5BrI+ze3b5jmUUR+lyr5BMSQ+Su5Te+++RndJ68zahadRThAwe
	 XdYprC8arxVKjVI385U10UokfZb9f2lirCqh9OJhKos1Vlhg8xPLrBFS/hW8XCUbMXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uO4DFPS1k/WBns0DLwUWSuItOWu1YE4HgGBaqjJ3sAE=;
	b=FT5H6xiJ5uQeZRRqAWpkuLjPYZUk9k4ULKro6Mx56gLdIrqEKDLOTqndZZ4+WC8JS4dM
	 6RglRzERQUYl4Jw6WPxSPiFx7jRwfNjvFu8CCPKvH2KfXC0xioFsBmXbiJlS15EJwyHsm
	 PcPb+VMz2na4Ur69a0May96gGzZDqT13Gw1SVf23jdBWRPKQAtxwjS5FTxcsqrlpLL9yK
	 cya3W8+hkXcMzHP4vpHIw9RVjAT418+rGH+8gfZ1UJ857o+DxEKalS+kxD+AGM/YuJS/h
	 uNvzOZCnqrByk6sexpz3M5xdZVVUnFPfWBCptmvK+YGmnqqxIar8BjtKa0rcPXbwfKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SMvITDPU;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B728606A68B
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B728606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SMvITDPU
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efdb556955so4104332f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713701; x=1799318501; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uO4DFPS1k/WBns0DLwUWSuItOWu1YE4HgGBaqjJ3sAE=;
        b=SMvITDPUHnRlWnTy6A70JqX6kGsMFGcqnTfYWdSS0h39Oz4gGvy0G4U2B2Xp89XgWE
         OwWpvcQ3O7MWBd32MdChUMsEUxFP61n9aFaJEa14tyxQK0U4cETMQWIlxUX7KwW9ukBZ
         J6KnE+B04h6/FbIRTT0chV75sNrhaxA2sGu6iY+tmaD4nxgtXN6ZuhYjHz/gQQ5Svrba
         3K2EhkvQBPtH+av9aLR1UlFLabCU0EuVkExn59kZz7EpyHp0gUlkFFtEs/7x1IO8UIcy
         OYHNJ5T25RmrH+NYZqAbFXQ90jd7cX/zovWUl6XGHLIDfyisksUa0aDX1b1rP1T8oXhn
         QkYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713701; x=1799318501;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uO4DFPS1k/WBns0DLwUWSuItOWu1YE4HgGBaqjJ3sAE=;
        b=myk6g3kNxYE0ismHxrtkZ+4M3mU1D4djOp9Lf4b1SxsFVPU2dg+gIc8DU2vMD0vTSg
         /+kRlzYrNx6W5IHx7IxCAECrpe6pvJGwHC0zY8We79Y1T4A1Jw9q3dLIzJuqXz5Crapa
         ibtTR15J8AgLi6b55GmBq95MhOgh5IyxB8WQfIfXvsj+4xs5yC0I+C1s461zvuvsTDKp
         mVB3DYTsSQB5h90slajP7bQR1kLTbBBbowCm6h44BhKurTpsu9mF/t/h1QFRhSiRfhHv
         ZdEWYn9rXzglZPzDdmqA+ofsF+xsrGIFQ+rvIeN9wy3Y++3m0UdZ2XalD+qH6jKzSq0K
         rm7w==
X-Forwarded-Encrypted: i=1; AL+hErFilJ0/yhZPQenNXEuNBv8ao27urgNv5yVm5RoWQ6+NgWRY2ny+hWnaxzEws6tlFJ6Mzfeljh2X6S0Z6No=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKpmGTB+OOkWUrtO2vYw37nQ1hcO5RUWk4KQIRea9hK3vi0rKM
	UWbXrdeeggGdQobY1FxPwjXTV5T6+8ah+GhVlWFV9LlT1SzmZhz4+3cz
X-Gm-Gg: AZFdTZd2YLLvc7yp2bxbfJjr4FNURR1vuRbaihXuXgNQziiQE+fQIGoYbs7wqYydf1b
	QD0nUqvktXxQiQogbnuonNnEuEHkyddUM6yAKI9jcbq1rvEoa+FytRnrraa9LgHLFhoQDfqvyh8
	VU5G+Jj1hKH1Ch0vGjwldEXWyxUdNFqklPmkUw3m2ZuKppuckCZXskeNFnMsGIoOauNq3sO25sj
	tXKOo0/tzagWIcVIjeW7FcDDhfu7qqfwHwfPbUHh4jepCbmLzsTbDepuBP25YebBS2lOCTNRjU3
	S76kB1DclSC6lf8uJrBjMLTRkOx/wmk+F9cHNZ09afrmcbfjyhVmYo18XaB3Q5NYuC1XcXzcqSl
	EAwWH8ZcN3Tp0Vn/6AC53OISI65cGHaGtF/7iUPAqPEnY7zY5tjDFP6AK51TwTuDVr9SkyOFp2E
	bqA+jguxf9cNGczSd34Rv7HzX6EdIdboLwwZRGGXILLd5n5DM5hqnjNothHPbl3dbiZdAWxNM4d
	46tTPErui8z907RV1xkwB28Zir5+h2WC/kUIbW/EK93beiZQ6CqvPb6Y/FMXhGcP6uRj8AREo78
	h7nHOnebWK3tOeWL4NaRx6PtgIUx57A4mzUYAErFHaQhyONTP2g/z+n/
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr488307875e9.6.1798713700744;
        Thu, 31 Dec 2026 02:41:40 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:41:40 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:41:06 +0100
Subject: [PATCH v2 2/5] drm/vc4: Validate framebuffer layout before async
 page flips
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
Message-Id: <20261231-vc4-async-flip-fixes-v2-2-a1f55b96d443@gmail.com>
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

DRM core only checks FOURCC and source coordinates, while the private
async path assumes a compatible layout and can overtake a pending
atomic commit.

Return -EINVAL on a layout mismatch, and keep page flips from overtaking
pending async/atomic commits.

Fixes: b501bacc6060 ("drm/vc4: Add support for async pageflips.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vc4/vc4_crtc.c  | 19 +++++++++++++++++
 drivers/gpu/drm/vc4/vc4_drv.h   |  7 +++++++
 drivers/gpu/drm/vc4/vc4_plane.c | 46 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 72 insertions(+)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index 07a7438d7fa1..8dafa81d6985 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -31,6 +31,7 @@
 
 #include <linux/clk.h>
 #include <linux/component.h>
+#include <linux/completion.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -899,6 +900,7 @@ static void vc4_async_page_flip_work(struct work_struct *work)
 	struct drm_crtc *crtc = flip_state->crtc;
 	struct drm_device *dev = crtc->dev;
 	struct vc4_dev *vc4 = to_vc4_dev(dev);
+	struct vc4_crtc *vc4_crtc = to_vc4_crtc(crtc);
 	struct drm_plane *plane = crtc->primary;
 
 	vc4_plane_async_set_fb(plane, flip_state->fb);
@@ -934,6 +936,7 @@ static void vc4_async_page_flip_work(struct work_struct *work)
 	}
 
 	dma_fence_put(flip_state->fence);
+	atomic_dec(&vc4_crtc->async_flip_pending);
 	kfree(flip_state);
 }
 
@@ -992,6 +995,7 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 {
 	struct drm_gem_dma_object *dma_bo = drm_fb_dma_get_gem_obj(fb, 0);
 	struct drm_plane *plane = crtc->primary;
+	struct vc4_crtc *vc4_crtc = to_vc4_crtc(crtc);
 	struct vc4_async_flip_state *flip_state;
 	int ret;
 
@@ -1035,6 +1039,7 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 	 */
 	drm_atomic_set_fb_for_plane(plane->state, fb);
 
+	atomic_inc(&vc4_crtc->async_flip_pending);
 	vc4_async_set_fence_cb(flip_state);
 
 	/* Driver takes ownership of state on successful async commit. */
@@ -1097,15 +1102,29 @@ int vc4_page_flip(struct drm_crtc *crtc,
 		  uint32_t flags,
 		  struct drm_modeset_acquire_ctx *ctx)
 {
+	struct vc4_crtc *vc4_crtc = to_vc4_crtc(crtc);
+
 	if (flags & DRM_MODE_PAGE_FLIP_ASYNC) {
 		struct drm_device *dev = crtc->dev;
 		struct vc4_dev *vc4 = to_vc4_dev(dev);
 
+		/* The async path only updates the HVS pointer word. */
+		if (!vc4_plane_async_fb_compatible(crtc->primary, fb))
+			return -EINVAL;
+
+		/* Don't overtake an atomic commit that has not reached the HVS. */
+		if (crtc->state->commit &&
+		    !try_wait_for_completion(&crtc->state->commit->hw_done))
+			return -EBUSY;
+
 		if (vc4->gen > VC4_GEN_4)
 			return vc5_async_page_flip(crtc, fb, event, flags);
 		else
 			return vc4_async_page_flip(crtc, fb, event, flags);
 	} else {
+		if (atomic_read(&vc4_crtc->async_flip_pending))
+			return -EBUSY;
+
 		return drm_atomic_helper_page_flip(crtc, fb, event, flags, ctx);
 	}
 }
diff --git a/drivers/gpu/drm/vc4/vc4_drv.h b/drivers/gpu/drm/vc4/vc4_drv.h
index dae325a3854d..0702b4ef67e2 100644
--- a/drivers/gpu/drm/vc4/vc4_drv.h
+++ b/drivers/gpu/drm/vc4/vc4_drv.h
@@ -610,6 +610,11 @@ struct vc4_crtc {
 	 * page flips.
 	 */
 	struct workqueue_struct *async_flip_wq;
+
+	/**
+	 * @async_flip_pending: Number of private async page flips in flight.
+	 */
+	atomic_t async_flip_pending;
 };
 
 #define to_vc4_crtc(_crtc)					\
@@ -1066,6 +1071,8 @@ struct drm_plane *vc4_plane_init(struct drm_device *dev,
 int vc4_plane_create_additional_planes(struct drm_device *dev);
 u32 vc4_plane_write_dlist(struct drm_plane *plane, u32 __iomem *dlist);
 u32 vc4_plane_dlist_size(const struct drm_plane_state *state);
+bool vc4_plane_async_fb_compatible(struct drm_plane *plane,
+				   struct drm_framebuffer *fb);
 void vc4_plane_async_set_fb(struct drm_plane *plane,
 			    struct drm_framebuffer *fb);
 
diff --git a/drivers/gpu/drm/vc4/vc4_plane.c b/drivers/gpu/drm/vc4/vc4_plane.c
index 20c9fc9283a8..a4971024e2d5 100644
--- a/drivers/gpu/drm/vc4/vc4_plane.c
+++ b/drivers/gpu/drm/vc4/vc4_plane.c
@@ -2203,6 +2203,52 @@ u32 vc4_plane_dlist_size(const struct drm_plane_state *state)
 	return vc4_state->dlist_count;
 }
 
+bool vc4_plane_async_fb_compatible(struct drm_plane *plane,
+				   struct drm_framebuffer *fb)
+{
+	struct drm_plane_state *state = plane->state;
+	struct drm_framebuffer *old_fb = state ? state->fb : NULL;
+	unsigned int i;
+
+	if (!old_fb || !fb)
+		return false;
+
+	if (old_fb->format != fb->format ||
+	    old_fb->modifier != fb->modifier ||
+	    old_fb->width != fb->width ||
+	    old_fb->height != fb->height)
+		return false;
+
+	/*
+	 * vc4_plane_async_set_fb() only writes the first plane's address and
+	 * does not add the source offset or reflection adjustment that
+	 * mode_set puts into the display list.
+	 */
+	if (state->src.x1 || state->src.y1 ||
+	    state->rotation != DRM_MODE_ROTATE_0 ||
+	    state->crtc_x < 0 || state->crtc_y < 0)
+		return false;
+
+	for (i = 0; i < old_fb->format->num_planes; i++) {
+		if (old_fb->pitches[i] != fb->pitches[i])
+			return false;
+	}
+
+	/* Only the first plane's address can change asynchronously. */
+	for (i = 1; i < old_fb->format->num_planes; i++) {
+		struct drm_gem_dma_object *old_bo =
+			drm_fb_dma_get_gem_obj(old_fb, i);
+		struct drm_gem_dma_object *new_bo =
+			drm_fb_dma_get_gem_obj(fb, i);
+
+		if (old_bo->dma_addr != new_bo->dma_addr ||
+		    old_fb->offsets[i] != fb->offsets[i])
+			return false;
+	}
+
+	return true;
+}
+
 /* Updates the plane to immediately (well, once the FIFO needs
  * refilling) scan out from at a new framebuffer.
  */

-- 
2.56.1

