Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575242;
	b=3jZ7IqmezCi7wwkvMaE173lf0RDrXBXjtsvZMhfcawVW8Y49VC2trWjUvsSYIFFvLbBJ
	 iubwg/I0oofnQNsN3hrRo+8PD/+amGCWtqHIvOeR8CQA+kPYAz5alplpabPOl5lXqRkke
	 QCeyzGO8xbRu5tN07N4FEmWp13tBxClO9g0TLFvTME6aIz5/ZtbOfqZASwTCGXn3Nf30T
	 1vw3nlwJO2kTnmFmv+Y+X1ezqdcQHN7qIiUDm0BDWPKoZaNh6cNe9e7QWCBtr0qb0J2Id
	 HOljiNRK8Z2KKPEf1J63vWGs9KKV9g9NNqcZrtIZ64RZb+wr2mY8YSpbvzl1Nc0shwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VkCzGiRamq1GtVk0/+uCJnykJwEMRNRIgJFOoPk+1k=;
	b=c8lo2Lb9iCoLpS6jZDWSuvD7dakgY/yOXWyDvSFisGzDs16MWbTUt04JF/SWRQ/yDYaN
	 YWFAmYHd/qDZz4N1a+ajfBjeRYxHCIMsxQN1Aq86ZNbtdkjZXrK5etB9mgIU44pRgDZM6
	 jBAl49zwepYp/7RvS5qJmR66pvfNEqgMzXPVQg8jRaZYTtoLZx23HuFzSpYYBrN4DpXnh
	 H8mmlHO/YagabQZYKyWEuoNHjKfHcwkb9rXLrZuZ0ynHmLoHPLFPDgDudEQjIbNUWQRtD
	 rKXURRVOY8OzO58//6TfSs1w2vcDozkNm7TU6BJFEsklIQNlZAypEchzf10VDVLyMmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPSn4l1T;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4140606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4140606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPSn4l1T
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9b6a8629eso1028277a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575241; x=1799180041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VkCzGiRamq1GtVk0/+uCJnykJwEMRNRIgJFOoPk+1k=;
        b=fPSn4l1T8/USP8jlFI30qvqE9c3y8KVa161T5b3ICZ+QFm1MVBz+JAFWbbozLYLf28
         uSCS+D1nUHcYQgwDrWd8UY7dSRtrb3iIJKT+oxpg9dpx/1rqciGe1PyM0sLPiY/oeski
         Teamr54DyIMt7FvLCGW3c4JwRSe25l1yP3sylrxVUYECCsQgOG5rck7Js8+ukoejQnDS
         yhhJARxpvsMYq1sgnc7VGgy6CN+WulvpYmpV8IRBEWTjkPKfFXJQTpk3NuyjOCZ12aWx
         BtpsNmIi5qlaadZaH2HTBrIsEs9NHnfqYYEyAyt6vHFMGFko2NjVFdi3S2oM4Dw0MLem
         dLMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575241; x=1799180041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VkCzGiRamq1GtVk0/+uCJnykJwEMRNRIgJFOoPk+1k=;
        b=OPN44pfyJU8WbCQphMvgPBHF/TZ2beNufjmFKRyIAa+JXvqZNJpE27cvKkS9ae4qSt
         CNyIigVb1dT50oujUXbUGGrHEFZ6MWE6XEV4ZgZltAMjGnGao3QLXR3FtMFYrz/FnKig
         V6KMoCO1QvqFGjHAJ7XQc/PNz9TtaX2jOY31r02PDqMckDubcZzKqwlAOLR4rV1DHCqm
         bAm55ElVg4vSxEgNQD4qcf8ikn+SWGCoy6senV2HmfhOwDhCMir70/tKUn1dw4gO92rz
         NyLbNA1jLphfF97EexRBG0kRuOhPJHDxFN5yyJ0Jp8v3sWbFkAm/xDyuMkzoJwyLkYWa
         /zUg==
X-Forwarded-Encrypted: i=1; AL+hErFHiPYsjCeOG2Us1uzONyZFBZhpkYLXKf5zH6xDzigJN4eRUdnr3q5/i9aGLpQdKGfaO2rEzEUGpWWHryI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/6IErmC7VlT7UuBOeKrsDenyNOq9Vyfs96nraY3LCw1E49Kvx
	W0i1PraxHpK6QZItcn4lGj25Klq4j4cLh/49BvkD9OUra2A21TUIGPJ6
X-Gm-Gg: AZFdTZd7JFf78N/2cl1aEOskEIpjNy0a9VQIK+I7CAcrqUEVtz0q7/bYEyK+zMBePGZ
	WPmVEi9R2B+jlGLvpMi+oQJeyiamd9x4lkhDpZSsFyKcg14jn/pIxK/GnIjzunhK45n3jJD8TJ2
	rE3oMHDZ7DDD5OmOeGWKcJvZtwEP9AcSyanzLTbdtpbtoFNqrwCSjlYwglTn0Eb95UQR3JWJeml
	/Z07pLrjkoArcUXT3VO3f26tLhNB3JolpVOKzoXc3txPRKvMQpNKfSt/058L6cSds2HuSf62X0+
	icbxXbts1Jfj3RjCmPs7WCR7G+1GXkN7erpeu79evm+JEqWTgApXXSO53ep3nF6/l9PwgcmHC5c
	pRw2v4D58ZsCQI7QmBPFyvOaCY7nrRnVwJdAJtMsnckTFKnXXzwDL2y/ww6TTH/S8wOASuOsiXV
	5XBRxF4qtNa0q5eSFswJSu+TXBMBLO2R4wgEo+aUy6yIfwCUJwPNOXjGmLC5nmMzl+6ss80fEXk
	3IjxfGBjacUjfk409BlJSgh8WFujDk3vA2Aw3pUd/V4cXgLoP3SihSUow/XyLqD1w5rmHgA3Ug5
	4Y7hNfJxgl6BXaiTMWh9exkylIBJsYXrGep98sDDV+ZpaxAVUjWvmIrywk4p5IkmNJ95MJD/186
	mRqXfbaA=
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3bbbaf8b614mr32545817a91.1.1798575241150;
        Tue, 29 Dec 2026 12:14:01 -0800 (PST)
Received: from FAIZEL-KB.. ([2001:569:52f5:4b00:be8f:1611:d40d:b485])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm48067088a91.5.2026.12.29.12.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:14:00 -0800 (PST)
From: Faizel K B <faizel.kb@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Sven=20P=C3=BCschel?= <s.pueschel@pengutronix.de>,
	Jacob Chen <jacob-chen@iotwrt.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Robert Mader <robert.mader@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	libcamera-devel@lists.libcamera.org,
	linux-kernel@vger.kernel.org,
	Faizel K B <faizel.kb@gmail.com>
Subject: [PATCH v3 1/2] media: v4l2-common: Add max_bytesperline to v4l2_fill_pixfmt_mp_aligned()
Date: Tue, 29 Dec 2026 13:13:34 -0700
Message-ID: <20261229201335.583822-2-faizel.kb@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229201335.583822-1-faizel.kb@gmail.com>
References: <20261229201335.583822-1-faizel.kb@gmail.com>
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

v4l2_fill_pixfmt_mp_aligned() always sets bytesperline to the minimum
for the given width, so a larger bytesperline requested by userspace is
lost, and drivers that support it have to handle it themselves.

Add a max_bytesperline argument. If it is not 0, a larger bytesperline
requested for plane 0 is aligned and kept, up to that limit. The strides
of the other planes are derived from it, and sizeimage is updated.
Existing callers pass 0 and are unchanged.

Move the stride alignment multiplier from v4l2_format_plane_stride()
to a new v4l2_format_plane_alignment() function, so that it is also
used for the requested bytesperline.

Signed-off-by: Faizel K B <faizel.kb@gmail.com>
---
 drivers/media/platform/rockchip/rga/rga.c |   6 +-
 drivers/media/v4l2-core/v4l2-common.c     | 113 ++++++++++++++++++----
 include/media/v4l2-common.h               |  14 ++-
 3 files changed, 108 insertions(+), 25 deletions(-)

diff --git a/drivers/media/platform/rockchip/rga/rga.c b/drivers/media/platform/rockchip/rga/rga.c
index 543a0da75572..0e84a1a72855 100644
--- a/drivers/media/platform/rockchip/rga/rga.c
+++ b/drivers/media/platform/rockchip/rga/rga.c
@@ -280,11 +280,11 @@ static int rga_open(struct file *file)
 
 	ctx->in.fmt = rga->hw->adjust_and_map_format(ctx, &ctx->in.pix, true);
 	v4l2_fill_pixfmt_mp_aligned(&ctx->in.pix, ctx->in.pix.pixelformat,
-				    def_width, def_height, rga->hw->stride_alignment);
+				    def_width, def_height, rga->hw->stride_alignment, 0);
 	ctx->out.fmt =
 		rga->hw->adjust_and_map_format(ctx, &ctx->out.pix, false);
 	v4l2_fill_pixfmt_mp_aligned(&ctx->out.pix, ctx->out.pix.pixelformat,
-				    def_width, def_height, rga->hw->stride_alignment);
+				    def_width, def_height, rga->hw->stride_alignment, 0);
 
 	if (mutex_lock_interruptible(&rga->mutex)) {
 		ret = -ERESTARTSYS;
@@ -438,7 +438,7 @@ static int vidioc_try_fmt(struct file *file, void *priv, struct v4l2_format *f)
 
 	v4l2_apply_frmsize_constraints(&pix_fmt->width, &pix_fmt->height, &frmsize);
 	v4l2_fill_pixfmt_mp_aligned(pix_fmt, pix_fmt->pixelformat,
-				    pix_fmt->width, pix_fmt->height, hw->stride_alignment);
+				    pix_fmt->width, pix_fmt->height, hw->stride_alignment, 0);
 	pix_fmt->field = V4L2_FIELD_NONE;
 
 	return 0;
diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-core/v4l2-common.c
index 8d5020e3d5e2..f4d4a3260119 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -433,6 +433,30 @@ static inline unsigned int v4l2_format_block_height(const struct v4l2_format_inf
 	return info->block_h[plane];
 }
 
+static inline unsigned int v4l2_format_plane_alignment(const struct v4l2_format_info *info,
+						       int plane, unsigned int byte_alignment)
+{
+	/*
+	 * Formats with a single memory plane derive the stride of the
+	 * other planes from the y stride. To avoid hardware or software
+	 * deriving a different stride for the composite plane,
+	 * multiply the alignment accordingly.
+	 *
+	 * It assumes the following format properties:
+	 * - bpp_div[0] == bpp_div[1]
+	 * - The multiplication factor doesn't differ between the non y planes
+	 * - The multiplication factor is a power of 2
+	 */
+	if (info->mem_planes == 1 && info->comp_planes > 1) {
+		if (plane == 0)
+			byte_alignment *= DIV_ROUND_UP(info->hdiv * info->bpp[0], info->bpp[1]);
+		else
+			byte_alignment *= DIV_ROUND_UP(info->bpp[1], info->hdiv * info->bpp[0]);
+	}
+
+	return byte_alignment;
+}
+
 static inline unsigned int v4l2_format_plane_stride(const struct v4l2_format_info *info, int plane,
 						    unsigned int width, unsigned int byte_alignment)
 {
@@ -440,27 +464,9 @@ static inline unsigned int v4l2_format_plane_stride(const struct v4l2_format_inf
 	unsigned int aligned_width =
 		ALIGN(width, v4l2_format_block_width(info, plane));
 
-	/*
-	 * Formats with a single memory plane derive the stride of the
-	 * other planes from the y stride. To avoid hardware or software
-	 * deriving a different stride for the composite plane,
-	 * multiply the alignment accordingly.
-	 *
-	 * It assumes the following format properties:
-	 * - bpp_div[0] == bpp_div[1]
-	 * - The multiplication factor doesn't differ between the non y planes
-	 * - The multiplication factor is a power of 2
-	 */
-	if (info->mem_planes == 1 && info->comp_planes > 1) {
-		if (plane == 0)
-			byte_alignment *= DIV_ROUND_UP(info->hdiv * info->bpp[0], info->bpp[1]);
-		else
-			byte_alignment *= DIV_ROUND_UP(info->bpp[1], info->hdiv * info->bpp[0]);
-	}
-
 	return ALIGN(DIV_ROUND_UP(aligned_width, hdiv) * info->bpp[plane] /
 			     info->bpp_div[plane],
-		     byte_alignment);
+		     v4l2_format_plane_alignment(info, plane, byte_alignment));
 }
 
 static inline unsigned int v4l2_format_plane_height(const struct v4l2_format_info *info, int plane,
@@ -498,18 +504,80 @@ void v4l2_apply_frmsize_constraints(u32 *width, u32 *height,
 }
 EXPORT_SYMBOL_GPL(v4l2_apply_frmsize_constraints);
 
+/*
+ * Keep the requested plane 0 bytesperline if it is larger than the minimum
+ * already filled in. The strides of the other planes are derived from it,
+ * and each stride is aligned as in v4l2_format_plane_stride(). If any stride
+ * is larger than max_bytesperline, or any sizeimage doesn't fit in 32 bits,
+ * the minimum is kept.
+ */
+static void v4l2_fill_requested_bytesperline(struct v4l2_pix_format_mplane *pixfmt,
+					     const struct v4l2_format_info *info,
+					     u32 height, u8 stride_alignment,
+					     u32 req_bpl, u32 max_bytesperline)
+{
+	u32 stride[4], size[4];
+	u64 bpl = 0, total = 0;
+	int i;
+
+	if (req_bpl <= pixfmt->plane_fmt[0].bytesperline ||
+	    v4l2_format_block_width(info, 0) > 1)
+		return;
+
+	for (i = 0; i < info->comp_planes; i++) {
+		u64 s, sz;
+
+		if (i == 0)
+			s = req_bpl;
+		else
+			s = div_u64(bpl * info->bpp[i],
+				    info->hdiv * info->bpp[0]);
+
+		s = ALIGN(s, v4l2_format_plane_alignment(info, i,
+							 stride_alignment));
+		if (i == 0)
+			bpl = s;
+
+		sz = s * v4l2_format_plane_height(info, i, height);
+
+		if (s > max_bytesperline || sz > U32_MAX)
+			return;
+
+		stride[i] = s;
+		size[i] = sz;
+		total += sz;
+	}
+
+	if (info->mem_planes == 1) {
+		if (total > U32_MAX)
+			return;
+		pixfmt->plane_fmt[0].bytesperline = stride[0];
+		pixfmt->plane_fmt[0].sizeimage = total;
+	} else {
+		for (i = 0; i < info->comp_planes; i++) {
+			pixfmt->plane_fmt[i].bytesperline = stride[i];
+			pixfmt->plane_fmt[i].sizeimage = size[i];
+		}
+	}
+}
+
 int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				u32 pixelformat, u32 width, u32 height,
-				u8 stride_alignment)
+				u8 stride_alignment, u32 max_bytesperline)
 {
 	const struct v4l2_format_info *info;
 	struct v4l2_plane_pix_format *plane;
+	u32 req_bpl = 0;
 	int i;
 
 	info = v4l2_format_info(pixelformat);
 	if (!info)
 		return -EINVAL;
 
+	/* Read the requested bytesperline before it is overwritten. */
+	if (max_bytesperline && pixfmt->num_planes)
+		req_bpl = pixfmt->plane_fmt[0].bytesperline;
+
 	pixfmt->width = width;
 	pixfmt->height = height;
 	pixfmt->pixelformat = pixelformat;
@@ -535,6 +603,11 @@ int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				v4l2_format_plane_height(info, i, height);
 		}
 	}
+
+	if (req_bpl)
+		v4l2_fill_requested_bytesperline(pixfmt, info, height,
+						 stride_alignment, req_bpl,
+						 max_bytesperline);
 	return 0;
 }
 EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt_mp_aligned);
diff --git a/include/media/v4l2-common.h b/include/media/v4l2-common.h
index 33f5713734cb..9beca133d083 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -600,6 +600,8 @@ static inline int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt,
  * @width: image width in pixels
  * @height: image height in pixels
  * @stride_alignment: stride alignment in bytes; must be a power of 2
+ * @max_bytesperline: largest bytesperline supported, or 0 to always use
+ *	the minimum
  *
  * Fills all fields of @pixfmt for the given pixel format, dimensions, and
  * stride alignment.
@@ -616,16 +618,24 @@ static inline int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt,
  * bytesperline is independently rounded up to @stride_alignment, and each
  * plane's sizeimage is set to bytesperline multiplied by the plane height.
  *
+ * If @max_bytesperline is not 0, @pixfmt->plane_fmt[0].bytesperline is read
+ * as the requested stride, so it must be initialised. If it is larger than
+ * the minimum, it is aligned and kept, and the strides of the other planes
+ * are derived from it. If any resulting stride is larger than
+ * @max_bytesperline, or any sizeimage doesn't fit in 32 bits, the minimum
+ * is used. Tiled formats always use the minimum.
+ *
  * Return: 0 on success, -EINVAL if @pixelformat is unknown.
  */
 int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				u32 pixelformat, u32 width, u32 height,
-				u8 stride_alignment);
+				u8 stride_alignment, u32 max_bytesperline);
 
 static inline int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfmt,
 				      u32 pixelformat, u32 width, u32 height)
 {
-	return v4l2_fill_pixfmt_mp_aligned(pixfmt, pixelformat, width, height, 1);
+	return v4l2_fill_pixfmt_mp_aligned(pixfmt, pixelformat, width, height,
+					   1, 0);
 }
 
 /**
-- 
2.43.0

