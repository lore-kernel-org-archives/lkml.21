Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755485;
	b=1WkT8mNFMDta8EkkyDMx+NaAotkns/zX5kdwRCKw3IpkrvtC11BMcwlkiOkENiBF5TL8
	 0w4Uj68OM0bm67rd9IibhDCtkKYWOX4t6oi+sCBLLOwrTW46UiHSeBIK1INiw5y5MAyIE
	 gJbdHw+lKcWYqZ//KeZVGI2+PJxsOF8mqRO/A9S+R8F55EZMwmXQRMbPa+p83PQKpIHGU
	 hOP4IHNhzlJtTIruaPX8FDvJZIoFAjwXSgK0yY+atbpgXrQHIrZvAWdWlIVXuN6A2WGKu
	 wGbB4K5idTVgtDkdYsQghE9Sn2ZgclmhyhND0cGsPlzR9P9Aj6n42j9coK2HiRXni2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=77y4TrRWporKU3jKOyawFyuIUEBqoTUqso5+1PUd0nI=;
	b=Vrpy6WFM0qcqg4PdTGTWPenrHrT9QmXq0gi/iP2wR80iqD1T5an0HiJltEor1yMdPsqS
	 GQhlVbKDk11gBy4bUZuQkI1HVwfiBV4eUG0Kpo34jBtSIPPrL7mOaVuC7kT1AN+SYCXIg
	 oxPWbjANm1bU92yTudenagvKYZyaoAWmnnbc9kCA/8zhdTOB/ECytbSnkdV15XDxqVbWm
	 yeszBYRR6lWCCS9qvz7/+l/6hOS18AJ8f8kMYYRYTBPHurqHej2BX9OD25UsYW3g/H18i
	 O85jmxRru9P+BxDg6lTtOIZ+kKFLPHrygza+cIOYudfBwON6qh8QoDKEvPlvWasyPhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAxDrg0O;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D153606A681
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D153606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lAxDrg0O
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so136005f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755484; x=1797360284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=77y4TrRWporKU3jKOyawFyuIUEBqoTUqso5+1PUd0nI=;
        b=lAxDrg0OfDN7tYEH3pBW1wwmsmWsJQAtkb6EAdWNKpAZJ0oIHeDfddsx8h4zPVALva
         KE+BEx+f15A9IeOuH6IgdFJwxIjBqbi2WKvsjZzgd2sEES8NDbqvTYUd9YRDyztHSG1i
         BxKvNegUsfnelcwjW1z/u06aO/2HQv9lNrwAAMHEMGGvsE+hRdUg5yQJ6gz3dievPuFn
         MwHecmsZqz0X6shIJqGhvLczlCMk2RSIhKV8eO7Nkf7bCTGVpPZjh9xhTc75ebe/FKj5
         SoEZz3+FSlVX+9chy0dfey80I5lOQGLDRfN9NyHiP1yvjlR8nuKlVM0+lli1a2+sacih
         O2FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755484; x=1797360284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=77y4TrRWporKU3jKOyawFyuIUEBqoTUqso5+1PUd0nI=;
        b=Zz9FH4yrJnRhCaZmk090UoxvDrMxOdazQMl49/KW5ScZ5uKNLPE0GdUCEVL+Qvi+jV
         WPY8MkLG9HVhlZf26cHHEMWHV8u9TfLzVb+2c+A27i/H1xksEHjuzhK1GXPp13sQMpqk
         H9wh/ikkho2viw18lYIqwcs7UrfECH/OIxL/3nvEtsNtUZRsnyqVt6h00bVsIsefF+p0
         5zx16l960GsyrNu09sQg+xyoooysdFE556gyxpNvIo99NdPkoT4Qbbk66UqG41tMiVuM
         KtiAWO7V8Rw3RVgMrBVV3uPSzop4PwRS+GUakZQUoToQBaSCeJhiYIFsJzKGlLujwa3d
         PBCw==
X-Forwarded-Encrypted: i=1; AL+hErGeVU56OMN9bUEhPdWl89gQBeVMiNoQ67uQzEF0Ws7so1/ehYhC3DnyAeVO6ahGLPRHnE++9iDsB28oWSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY5v++tLqYIJcCyGLF/g9ZBQDXdOvRMlqk5GnP/jS2SEowrmTI
	a20xUBL71PWhQz/PXiHcFBKtMuF+S5I8MQmSQOemXNXBbaZa9UtQoyN7
X-Gm-Gg: AZFdTZcG7+Wu6vbiKSJSRuXC5vJTfEOS5FB9cm2znote6XpCnxQR/7Cs/DlDw54esjb
	n/3JpNBbw7md0rcuwavwgpbCYPb5W8D0UCVHk3tvymJCZmWR5PrkhUv9KITjvPFSIXol3utXhFd
	HqyUUtgNAujSJyYTsJvDsqjssN46/JLQf/BhMLBweoYm5Wn/ogbBdaREAUrKVkC8GyFc9FG9aGU
	SJ26Xb0h6Re/gjYGU+YSyksawcXvvHiqb+5SijMJ/YpYrhnTkir6eY4XyKxl5UX9EPGfOxRCa/t
	KtujXNocYCAYLqnou/byif5VxXkpxoMZSrAmdeo4isNm6d1NCDs3BmMgGKCc+Q4Y6R2S62tomoB
	iWRtGhaGy8ei5YJGSPKA7izsx6DfMxb8uxIaRJ00dsbtPnZeoB7GoKmI4MOM5nhxBaMnMpGQzqo
	rLdjTiY26wgQGp9u/v1G88i49E1KqDLVXsvXYwR15f63v9m5yVL8l4d9d61x0WSbBh/q3VTq09Z
	5ytJiqJKWmexl71COeRb94EDePquhq46D8QmGIYrVWR/xKv0sld/UnDAvl7N9iilacpnEvKkTC3
	k8Gx/hpSEJtppwQAdAyJNqgBqjV0TOp8JzdZojD0Blg9/Fe67tVJIcFLXQchtDjbbBhjQ5o5kLs
	a+zYe1e2lSm9LdhD8FMfFDP2hRciw1hWuf5OZgoB+8niB
X-Received: by 2002:a05:6000:2b8f:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4e04aa15735mr299691f8f.50.1796755483695;
        Tue, 08 Dec 2026 10:44:43 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm735348f8f.40.2026.12.08.10.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:44:43 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 1/2] drm/msm/dpu: add COLOR_ENCODING and COLOR_RANGE plane properties
Date: Tue,  8 Dec 2026 18:44:37 +0000
Message-ID: <20261208184438.3580083-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
References: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Planes that can scan out YUV always convert it with the BT.601 limited
range matrix, whatever the content is, and expose no property to say
otherwise. HD video is BT.709, so its colours are slightly off when a
compositor puts a video buffer straight on a plane, and compositors that
check for COLOR_ENCODING before doing so (to avoid exactly that) never
use the plane for video.

Add the standard COLOR_ENCODING (BT.601, BT.709) and COLOR_RANGE (limited,
full) properties to every plane whose format list has a YUV format, and
pick the CSC matrix from them. The defaults are BT.601 and limited range,
so nothing changes for userspace that does not set them.

The new coefficients are the usual YCbCr to RGB matrices rounded to the
S4.9 precision of the hardware, computed the same way that reproduces
the existing BT.601 limited range table.

Tested only on X1E80100 (Surface Pro 11, eDP panel).

This change was written with the help of an AI coding assistant
(Claude); the submitter reviewed and tested it.

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c | 90 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h |  6 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c   | 50 +++++++++---
 3 files changed, 137 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c
index c7a5f4a0d054..c02084ff5cfb 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c
@@ -608,6 +608,96 @@ const struct dpu_csc_cfg dpu_csc10_YUV2RGB_601L = {
 	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
 };
 
+const struct dpu_csc_cfg dpu_csc_YUV2RGB_601FR = {
+	{
+		/* S15.16 format */
+		0x00010000, 0x00000000, 0x00016700,
+		0x00010000, 0xFFFFA800, 0xFFFF4900,
+		0x00010000, 0x0001C580, 0x00000000,
+	},
+	/* signed bias */
+	{ 0x0, 0xff80, 0xff80,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x00, 0xff, 0x00, 0xff, 0x00, 0xff,},
+	{ 0x00, 0xff, 0x00, 0xff, 0x00, 0xff,},
+};
+
+const struct dpu_csc_cfg dpu_csc_YUV2RGB_709L = {
+	{
+		/* S15.16 format */
+		0x00012A00, 0x00000000, 0x0001CB00,
+		0x00012A00, 0xFFFFC980, 0xFFFF7780,
+		0x00012A00, 0x00021D00, 0x00000000,
+	},
+	/* signed bias */
+	{ 0xfff0, 0xff80, 0xff80,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x10, 0xeb, 0x10, 0xf0, 0x10, 0xf0,},
+	{ 0x00, 0xff, 0x00, 0xff, 0x00, 0xff,},
+};
+
+const struct dpu_csc_cfg dpu_csc_YUV2RGB_709FR = {
+	{
+		/* S15.16 format */
+		0x00010000, 0x00000000, 0x00019300,
+		0x00010000, 0xFFFFD000, 0xFFFF8800,
+		0x00010000, 0x0001DB00, 0x00000000,
+	},
+	/* signed bias */
+	{ 0x0, 0xff80, 0xff80,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x00, 0xff, 0x00, 0xff, 0x00, 0xff,},
+	{ 0x00, 0xff, 0x00, 0xff, 0x00, 0xff,},
+};
+
+const struct dpu_csc_cfg dpu_csc10_YUV2RGB_601FR = {
+	{
+		/* S15.16 format */
+		0x00010000, 0x00000000, 0x00016700,
+		0x00010000, 0xFFFFA800, 0xFFFF4900,
+		0x00010000, 0x0001C580, 0x00000000,
+	},
+	/* signed bias */
+	{ 0x0, 0xfe00, 0xfe00,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
+	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
+};
+
+const struct dpu_csc_cfg dpu_csc10_YUV2RGB_709L = {
+	{
+		/* S15.16 format */
+		0x00012A00, 0x00000000, 0x0001CB00,
+		0x00012A00, 0xFFFFC980, 0xFFFF7780,
+		0x00012A00, 0x00021D00, 0x00000000,
+	},
+	/* signed bias */
+	{ 0xffc0, 0xfe00, 0xfe00,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x40, 0x3ac, 0x40, 0x3c0, 0x40, 0x3c0,},
+	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
+};
+
+const struct dpu_csc_cfg dpu_csc10_YUV2RGB_709FR = {
+	{
+		/* S15.16 format */
+		0x00010000, 0x00000000, 0x00019300,
+		0x00010000, 0xFFFFD000, 0xFFFF8800,
+		0x00010000, 0x0001DB00, 0x00000000,
+	},
+	/* signed bias */
+	{ 0x0, 0xfe00, 0xfe00,},
+	{ 0x0, 0x0, 0x0,},
+	/* unsigned clamp */
+	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
+	{ 0x00, 0x3ff, 0x00, 0x3ff, 0x00, 0x3ff,},
+};
+
 const struct dpu_csc_cfg dpu_csc10_rgb2yuv_601l = {
 	{
 		TO_S15D16(0x0083), TO_S15D16(0x0102), TO_S15D16(0x0032),
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h
index 628befc65ce3..042163f9e59f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h
@@ -29,7 +29,13 @@
 	((uint32_t)((MS_TICKS_IN_SEC * XO_CLK_RATE)/(MDP_TICK_COUNT * fps)))
 
 extern const struct dpu_csc_cfg dpu_csc_YUV2RGB_601L;
+extern const struct dpu_csc_cfg dpu_csc_YUV2RGB_601FR;
+extern const struct dpu_csc_cfg dpu_csc_YUV2RGB_709L;
+extern const struct dpu_csc_cfg dpu_csc_YUV2RGB_709FR;
 extern const struct dpu_csc_cfg dpu_csc10_YUV2RGB_601L;
+extern const struct dpu_csc_cfg dpu_csc10_YUV2RGB_601FR;
+extern const struct dpu_csc_cfg dpu_csc10_YUV2RGB_709L;
+extern const struct dpu_csc_cfg dpu_csc10_YUV2RGB_709FR;
 extern const struct dpu_csc_cfg dpu_csc10_rgb2yuv_601l;
 
 /*
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
index bd510be1ddce..6ba87d6dc92e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c
@@ -13,7 +13,9 @@
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_uapi.h>
 #include <drm/drm_blend.h>
+#include <drm/drm_color_mgmt.h>
 #include <drm/drm_damage_helper.h>
+#include <drm/drm_fourcc.h>
 #include <drm/drm_framebuffer.h>
 #include <drm/drm_gem_atomic_helper.h>
 
@@ -511,19 +513,30 @@ static void _dpu_plane_setup_pixel_ext(struct dpu_hw_scaler3_cfg *scale_cfg,
 }
 
 static const struct dpu_csc_cfg *_dpu_plane_get_csc(struct dpu_sw_pipe *pipe,
-						    const struct msm_format *fmt)
+						    const struct msm_format *fmt,
+						    const struct drm_plane_state *state)
 {
-	const struct dpu_csc_cfg *csc_ptr;
+	bool csc10, full;
 
 	if (!MSM_FORMAT_IS_YUV(fmt))
 		return NULL;
 
-	if (BIT(DPU_SSPP_CSC_10BIT) & pipe->sspp->cap->features)
-		csc_ptr = &dpu_csc10_YUV2RGB_601L;
-	else
-		csc_ptr = &dpu_csc_YUV2RGB_601L;
+	csc10 = test_bit(DPU_SSPP_CSC_10BIT, &pipe->sspp->cap->features);
+	full = state->color_range == DRM_COLOR_YCBCR_FULL_RANGE;
 
-	return csc_ptr;
+	/* COLOR_ENCODING and COLOR_RANGE default to BT.601 limited range */
+	if (state->color_encoding == DRM_COLOR_YCBCR_BT709) {
+		if (full)
+			return csc10 ? &dpu_csc10_YUV2RGB_709FR :
+				       &dpu_csc_YUV2RGB_709FR;
+
+		return csc10 ? &dpu_csc10_YUV2RGB_709L : &dpu_csc_YUV2RGB_709L;
+	}
+
+	if (full)
+		return csc10 ? &dpu_csc10_YUV2RGB_601FR : &dpu_csc_YUV2RGB_601FR;
+
+	return csc10 ? &dpu_csc10_YUV2RGB_601L : &dpu_csc_YUV2RGB_601L;
 }
 
 static void _dpu_plane_setup_scaler(struct dpu_sw_pipe *pipe,
@@ -1400,7 +1413,7 @@ static void dpu_plane_flush_csc(struct dpu_plane *pdpu, struct dpu_sw_pipe *pipe
 	if (!pipe->sspp || !pipe->sspp->ops.setup_csc)
 		return;
 
-	csc_ptr = _dpu_plane_get_csc(pipe, format);
+	csc_ptr = _dpu_plane_get_csc(pipe, format, pdpu->base.state);
 	if (!csc_ptr)
 		return;
 
@@ -1837,7 +1850,7 @@ static struct drm_plane *dpu_plane_init_common(struct drm_device *dev,
 	struct msm_drm_private *priv = dev->dev_private;
 	struct dpu_kms *kms = to_dpu_kms(priv->kms);
 	uint32_t supported_rotations;
-	int ret;
+	int ret, i;
 
 	pdpu = drmm_universal_plane_alloc(dev, struct dpu_plane, base,
 				0xff, &dpu_plane_funcs,
@@ -1872,6 +1885,25 @@ static struct drm_plane *dpu_plane_init_common(struct drm_device *dev,
 
 	drm_plane_enable_fb_damage_clips(plane);
 
+	for (i = 0; i < num_formats; i++) {
+		const struct drm_format_info *info = drm_format_info(format_list[i]);
+
+		if (!info || !info->is_yuv)
+			continue;
+
+		/* the default is what the driver has always programmed */
+		ret = drm_plane_create_color_properties(plane,
+							BIT(DRM_COLOR_YCBCR_BT601) |
+							BIT(DRM_COLOR_YCBCR_BT709),
+							BIT(DRM_COLOR_YCBCR_LIMITED_RANGE) |
+							BIT(DRM_COLOR_YCBCR_FULL_RANGE),
+							DRM_COLOR_YCBCR_BT601,
+							DRM_COLOR_YCBCR_LIMITED_RANGE);
+		if (ret)
+			DPU_ERROR("failed to install color properties, rc = %d\n", ret);
+		break;
+	}
+
 	DPU_DEBUG("%s created for pipe:%u id:%u\n", plane->name,
 					pipe, plane->base.id);
 	return plane;
-- 
2.43.0

