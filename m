Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801340;
	b=34aPItkbU1e5safFF0fvekbb1PNwwkepekg1t5x5lFuWm0UBQ6joCUOL2T0761WD5TBv
	 P5gYULqaKsJX3CJ62CasNZdc+DBMr5vhhs9iWHzSJpVKlbpQ73EegvQW2PjZ5Tk6QeL4F
	 tHoOi+shp4X3DgrnLZ9DV8RnT/AIDo3h958qJ2KG2fh3GqRaOl+2xkW1vi98tXZIBNnok
	 JZWpKqMsnAD6WQWA+sFGvGiZoW6PLvNcmVD+DhT0ONwPfwgd5nKRKFvAcFAmKqBIuqVcY
	 ymbqmMvk8B59Sm5tO5C2hXw5lzH5/71xXEc/7SdFkia+30CyfmXpkEio014K32R+uEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=myABQVGEScVMkowDyL/JJrl8P4HPIKG6F91+cGCux9U=;
	b=z2LU0NcCmjYc5n3Z63MeHbApKiJwVv0l0pFTd7h8pe7kjRHGs0FUK2m4HEAOeagBoP/4
	 KUc16Jj0i+nBRjkbXPDnkoFv8SL0Eo1KYUg+0RhvkuC40mCYBzQDLTMVe0Z6gS+flgOsy
	 Ar22hsLz376Q7Zzrhhnz3IbDCLYO7v4L9TyeajN5JLjLfBGLPiiZarS6/fn0ongoBY6y/
	 3MbP99I9GHWfx0X48T5/EHZ6uk8BtxiXTDU6q24VBqFKYCr5cwR+YNqbs6Q511u3jyusx
	 edmp4FNzSIZFlC8N1PXwUc/tS3mqmPtxT/wHxX96v9zQc2htCe56U3RkOqoPWti4nyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmk0V3Ah;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C12606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmk0V3Ah
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso3468845e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801339; x=1797406139; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=myABQVGEScVMkowDyL/JJrl8P4HPIKG6F91+cGCux9U=;
        b=kmk0V3Ahe/2zE67EcHtlVRVWwKpkHxMKeLVQFFcUr81N+b1vyBeGhLSR3DB4f+tLAT
         j39XpZi+ho9hHuvZNBGZ6sLR66JICNiszojbyBNVD2w+SXkvkahW/lskOeEQkExtQ/mR
         PynB6SkBSMU+LFpCCNRlEBGt7Sxil6bSiQh+Fa24/zX/EH+ab5Z30YplDPgC1bGLJV4p
         vmov6RwN+1Hp3FIYsBOhkJvMb1CLFWUb0xj987/4l1lz/x30XJkRO/PP/8bDVOusa0iE
         yZjtbvz/WwXgbi13LHXR0LJvJBseSEBiXpoEeVkZWuGyNyUjHo+bXjkgbAFPsEnTI1Or
         VqzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801339; x=1797406139;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myABQVGEScVMkowDyL/JJrl8P4HPIKG6F91+cGCux9U=;
        b=qGUgdxrg12NPfE0RPkdM9+pHeuP67GY80pkT3io100bpRPCVkGqa3GgOF9JSe/KOnn
         OXvEXFQN3yM7DQdJTYycuycXhiPdA0sXpQHuPUkkMu2cv+rpYraASYQjm1QZLrqE4Vpi
         FDD8sEdVR1IPvoMsgVbYvORtsM2j3mSHJb8d3G1RcJVJ2Oi44F/DAVqnPJPFyeCwaXQ/
         cA2RE1vaeVzgBdhVCC27Zxw2EP3XZSeuS8whhdIVJQBx0aZ9Lvx4lxWBmdAO9zydi7+2
         Ar6Rb5YT5Sy1avkGrT//UfBRuWGO99k/02m74aMP1MvuKy3O5s2XEM9sbVt5MPU5kcxd
         22WA==
X-Forwarded-Encrypted: i=1; AL+hErHvxMoxquJAp4IxWuMUmtswukZC3b5UeORcykK/8weS/It4WvFy3anCtCAFQHS77h3KrkT13Rxr/JxYH2Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LSuFz29vOC4cy1Ag6DUyZCfuu4fepgcrbxbfsIsOLjOoKy2Fk
	fXNqhQhbCHOlzjasa+7tZCwQVopZjsX1ZVdFgi9hkNIt/JFydtYhSznW
X-Gm-Gg: AZFdTZeW1LFLaWAC0LndXsePmdPZBVnmN7MAK4mU1Hp4BIbFgxoLeaKQJJdapQdXL8Z
	zJC9i07LaD12qbOXfhmvMqdEYq6dPctEiBIxIuSCoBmGs+oVPHsElpXdw+JDtgA3MW+Vic6gn5E
	jphbbSSks/FL29souKDGHtfMrdXkyTpmgCOnJr3Jlb0oebzP52I1jRcbbtaSTDUxJxuUzxK0qGa
	ZF1ldOGDVV76BAtBLOfSZyQY+qqTgz2FeySOd8tEUrckucBcUmpCBS6MOq3ytAQvXlG2CAOzubl
	ljHent64bYjnOpBYtX2hvaAP4SJob5+IcIf/wXiMWUjnohs4FYcdFC8sqre68pO5A4+NpAzH04d
	KuCiYGb4anLD/hkAllIYQp+3krlo04jvNPaxnlqV9WQWxVVFdLZ9KRgX+0n89gbDvM+tl2cjp/N
	/Hblm2yT9lzjDAs/mYKWik6N51x2imZamaldvy35Z2w3fZq9gHw18bUumExqolnt9I3MPLxNBzh
	7N/IqYc7/F9FYaXzowwgtdECGI+R9cwOAEZwXLHsf9oFgAtCC/MsD/b1uCy1pF1SsnEdT1xkHuP
	9oiHDWwo7xmABhYWCPH3/xrhqHIGTnrf5ctsdwY=
X-Received: by 2002:a05:600c:3b86:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bc0ed408abmr39277375e9.8.1796801338691;
        Tue, 08 Dec 2026 23:28:58 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006239sm4104600f8f.33.2026.12.08.23.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:28:58 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:28:35 +0100
Subject: [PATCH RESEND v2 2/4] drm/vkms: precompute the gamma LUT for every
 channel value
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
Message-Id: <20261209-lut-v2-2-38e1ed2ce47c@gmail.com>
References: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
In-Reply-To: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

apply_lut() interpolates every channel of every pixel: three calls to
apply_lut_to_channel_value(), each computing a fixed-point LUT index and
lerping the two neighbouring entries. In virtme-ng with two CPUs, that
makes kms_plane@pixel-format-source-clamping take 78.9-83.8 s and
kms_plane@pixel-format 160.1-167.8 s over ten runs.

A channel value is a u16, so a channel has only 65536 possible inputs.
Compute them once per LUT change into three tables of 65536 u16, in one
allocation of 384 KiB, and let apply_lut() index them by the channel value
itself; composing a pixel then costs three reads. The two subtests drop to
4.87-4.90 s and 9.70-9.84 s.

Entries come from the same apply_lut_to_channel_value(), so the composed
output stays bit-identical to the per-pixel path.

The tables are built in vkms_composer_worker(), outside the composer lock,
on a frame with a CRC pending whose blob differs from the one they were
built from. Holding a reference on that blob keeps its address from being
recycled, so comparing pointers stays a valid identity test for contents
that are immutable once published. They are allocated with kvmalloc() in
vkms_crtc_init() and freed by a device action that also drops the blob
reference - registered before the workqueue, so the workqueue is destroyed
first.

When there is no LUT the tables keep their previous contents; apply_lut()
returns on the NULL y before indexing them.

This patch depends on patch 1: it declares gamma_lut and clears
lut_length when there is no LUT. Applied alone, this patch does not
compile, and the rebuild check would build from a NULL y.

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_composer.c | 37 ++++++++++++++++++++++++++++++------
 drivers/gpu/drm/vkms/vkms_composer.h |  3 +++
 drivers/gpu/drm/vkms/vkms_crtc.c     | 24 +++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_drv.h      |  6 ++++++
 4 files changed, 64 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index c0c36768ee2e..6ef98984183d 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -198,21 +198,37 @@ VISIBLE_IF_KUNIT u16 apply_lut_to_channel_value(const struct vkms_color_lut *lut
 }
 EXPORT_SYMBOL_IF_KUNIT(apply_lut_to_channel_value);
 
+/*
+ * Precompute the LUT for every 16-bit channel value, so that composing a
+ * pixel becomes one table lookup instead of an interpolation.
+ */
+VISIBLE_IF_KUNIT void build_lut_table(const struct vkms_color_lut *lut, u16 *lut_table)
+{
+	enum lut_channel channel;
+	int i;
+
+	for (channel = LUT_RED; channel < LUT_RESERVED; channel++) {
+		for (i = 0; i < LUT_TABLE_ENTRIES; i++)
+			lut_table[channel * LUT_TABLE_ENTRIES + i] =
+				apply_lut_to_channel_value(lut, i, channel);
+	}
+}
+EXPORT_SYMBOL_IF_KUNIT(build_lut_table);
 
 static void apply_lut(const struct vkms_crtc_state *crtc_state, struct line_buffer *output_buffer)
 {
-	if (!crtc_state->gamma_lut.y)
-		return;
+	const struct vkms_output *out = drm_crtc_to_vkms_output(crtc_state->base.crtc);
+	const u16 *table = out->gamma_lut_table;
 
-	if (!crtc_state->gamma_lut.lut_length)
+	if (!crtc_state->gamma_lut.y || !crtc_state->gamma_lut.lut_length)
 		return;
 
 	for (size_t x = 0; x < output_buffer->n_pixels; x++) {
 		struct pixel_argb_u16 *pixel = &output_buffer->pixels[x];
 
-		pixel->r = apply_lut_to_channel_value(&crtc_state->gamma_lut, pixel->r, LUT_RED);
-		pixel->g = apply_lut_to_channel_value(&crtc_state->gamma_lut, pixel->g, LUT_GREEN);
-		pixel->b = apply_lut_to_channel_value(&crtc_state->gamma_lut, pixel->b, LUT_BLUE);
+		pixel->r = table[LUT_RED * LUT_TABLE_ENTRIES + pixel->r];
+		pixel->g = table[LUT_GREEN * LUT_TABLE_ENTRIES + pixel->g];
+		pixel->b = table[LUT_BLUE * LUT_TABLE_ENTRIES + pixel->b];
 	}
 }
 
@@ -740,6 +756,15 @@ void vkms_composer_worker(struct work_struct *work)
 	if (!crc_pending)
 		return;
 
+	/* Rebuild only when the LUT differs from the one the table was built from. */
+	if (gamma_lut != out->gamma_lut_blob) {
+		if (crtc_state->gamma_lut.lut_length)
+			build_lut_table(&crtc_state->gamma_lut, out->gamma_lut_table);
+
+		drm_property_blob_put(out->gamma_lut_blob);
+		out->gamma_lut_blob = gamma_lut ? drm_property_blob_get(gamma_lut) : NULL;
+	}
+
 	if (wb_pending)
 		ret = compose_active_planes(active_wb, crtc_state, &crc32);
 	else
diff --git a/drivers/gpu/drm/vkms/vkms_composer.h b/drivers/gpu/drm/vkms/vkms_composer.h
index fa003af12f85..d959489d1e2b 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.h
+++ b/drivers/gpu/drm/vkms/vkms_composer.h
@@ -17,11 +17,14 @@ enum lut_channel {
 	LUT_RESERVED
 };
 
+#define LUT_TABLE_ENTRIES	BIT(16)
+
 #if IS_ENABLED(CONFIG_KUNIT)
 u16 lerp_u16(u16 a, u16 b, s64 t);
 s64 get_uniform_lut_index(const struct vkms_color_lut *lut, u16 channel_value);
 u16 apply_lut_to_channel_value(const struct vkms_color_lut *lut, u16 channel_value,
 			       enum lut_channel channel);
+void build_lut_table(const struct vkms_color_lut *lut, u16 *lut_table);
 void apply_3x4_matrix(struct pixel_argb_s32 *pixel, const struct drm_color_ctm_3x4 *matrix);
 #endif
 
diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index 019d7bc90cdc..ab8ef23d93c4 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -11,6 +11,7 @@
 #include <drm/drm_vblank.h>
 #include <drm/drm_vblank_helper.h>
 
+#include "vkms_composer.h"
 #include "vkms_drv.h"
 
 static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
@@ -203,6 +204,14 @@ static const struct drm_crtc_helper_funcs vkms_crtc_helper_funcs = {
 	.handle_vblank_timeout = vkms_crtc_handle_vblank_timeout,
 };
 
+static void vkms_release_gamma_lut(struct drm_device *dev, void *data)
+{
+	struct vkms_output *out = data;
+
+	kvfree(out->gamma_lut_table);
+	drm_property_blob_put(out->gamma_lut_blob);
+}
+
 struct vkms_output *vkms_crtc_init(struct drm_device *dev, struct drm_plane *primary,
 				   struct drm_plane *cursor)
 {
@@ -235,6 +244,21 @@ struct vkms_output *vkms_crtc_init(struct drm_device *dev, struct drm_plane *pri
 	spin_lock_init(&vkms_out->lock);
 	spin_lock_init(&vkms_out->composer_lock);
 
+	/*
+	 * Allocate before composer_workq: drmm frees in reverse order, so the
+	 * workqueue (and any running worker) is destroyed before this table is
+	 * freed.
+	 */
+	vkms_out->gamma_lut_table = kvmalloc_array(LUT_RESERVED * LUT_TABLE_ENTRIES,
+						   sizeof(*vkms_out->gamma_lut_table),
+						   GFP_KERNEL | __GFP_ZERO);
+	if (!vkms_out->gamma_lut_table)
+		return ERR_PTR(-ENOMEM);
+
+	ret = drmm_add_action_or_reset(dev, vkms_release_gamma_lut, vkms_out);
+	if (ret)
+		return ERR_PTR(ret);
+
 	vkms_out->composer_workq = drmm_alloc_ordered_workqueue(dev, "vkms_composer", 0);
 	if (IS_ERR(vkms_out->composer_workq))
 		return ERR_CAST(vkms_out->composer_workq);
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index b7eb7033fb4b..2df905159abd 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -222,6 +222,10 @@ struct vkms_crtc_state {
  *		      writeback)
  * @composer_state: Protected by @lock, current state of this VKMS output
  * @composer_lock: Lock used internally to protect @composer_state members
+ * @gamma_lut_table: Precomputed gamma LUT indexed by the 16-bit channel value. Allocated
+ *		     in vkms_crtc_init() and freed with the device.
+ * @gamma_lut_blob: Blob @gamma_lut_table was built from. Holds a reference so that the
+ *		    blob cannot be freed and reused at the same address with other contents.
  */
 struct vkms_output {
 	struct drm_crtc crtc;
@@ -234,6 +238,8 @@ struct vkms_output {
 	struct vkms_crtc_state *composer_state;
 
 	spinlock_t composer_lock;
+	u16 *gamma_lut_table;
+	struct drm_property_blob *gamma_lut_blob;
 };
 
 struct vkms_config;

-- 
2.56.1

