Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544168;
	b=4G4s9R7jCH6GFFWMKP7TJ3BSCQSqcoHBoxdwmw3SzRBPsmMUvS85C4h9VwByFi3CPZ/t
	 2uUsmHKc2riifgO+lbjWWr7SuxEVvYMGtehmTNYIboSaMF17tByaZLBqneq6YlYnjdU0Z
	 ffdphIURBDm3X+/0WuPIJRsbdkucyVqof7WhdB5K1wcA+cdSThsgAM+U56DvAB8o+LK2q
	 oYHABoqqAK+vZtR4+j59KYGvYtdN0xajmds+LpRBQX5isBtcQQ28XwzcJOnlt1zU73/5V
	 /J4nqk7uhsfrNQwlsfb0qDXT4Ps4oSYHrfPCk0YHXgMYeqS5ZER3i6ccDsQKXwlY72g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iz/2NCfpOyrbxdAY12F78+EE2BqG5CtXFD/O2VXFGO4=;
	b=eDHCpNW6f4505H4NB53AhMeLY5YqrxnNp3pK+JA5b53XTzMaI9hI7a1OteRagdXsqwka
	 dVhXrjBhumrORntzuNojNNhW5bt8XJ68HMXnfa7um8fTDFZkpA/ytZ1F2nbnAQmuW7vdM
	 7dwl+CZXQNsNAsz+gZIQuSTevRCF0VKcVHBoHceMbh+aPiVg7wygDGbQSzrLuAFJF6Xnh
	 E+MAAlVpwOX6Ua3OaxEzImywPvuld6aGr9k3c0WIczHY1+haXFMWHM5yxOm53R3Ja9yBt
	 oNoTsJZ0Wwv9nD06ajGkr1q+puCVU1NoCAY6yvnpu8QUIsAG8W0agl0zMKHk6NnRrfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AXjxAif;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61630606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61630606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AXjxAif
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so364959b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796544168; x=1797148968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iz/2NCfpOyrbxdAY12F78+EE2BqG5CtXFD/O2VXFGO4=;
        b=0AXjxAif3hKd8Y5l6Wjoh2GjQET6szMLcQlhsSnFqxJc9GF3ZsTUQvvPdbjbb+hJPl
         oN2RAbMdaXRm+4fP3VcnQQSFvOBCIbaB1P7O6ZrDIwHldJpAXK8jx1djBZkyLwtNI+K3
         N3HlcoyoQkDv0WZir/S7Xh3FeWDt5bkCEpckrypvk9rzsc13K2DRxj9duBxnnFeY8JIm
         JNtk6egDZb9UhpYlZR0H8YXJDKSO/AieLVtK89QClAaUTOBdtI0I+11dq9JObpRdvxsL
         GzykUfeywjM2+l/x0Yvk1M2aqGH+nnbKD/FubNb+MjI08WZ0zbohb9EZlUTYPq21pA4x
         +6pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796544168; x=1797148968;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iz/2NCfpOyrbxdAY12F78+EE2BqG5CtXFD/O2VXFGO4=;
        b=v94qEjQm1KyNbvrI/FFRqDB0Ul60aGHFRFP0qgzX57Yei6Bn8O1XeQEqS1/W79R0Xv
         tpM1/leeQXoZ+S2b1is3eigM/7BhXOp/GQ7mS7kB8zZniZlEZFcvCruZ7VJ8mxL1Qx+R
         wCf0tB7g2JFbXJMTdrmnCxRMIZ/n43SGOrXJSIjOhyY//3eg0u8HTQpAF6Vu++rMjIgx
         zyEdgWzYtfv+PK7rZQtbLFP0pQuvnhoIf8JFU0/pLZGXv1KjgSECDPlrj050IIcAf9xl
         +PwIOgFG/Mc+lf1wW7r2UxQchZh3eVcwvI5jTkGSqRaIqmTg8t4InG2PM0aluoxQ2VIY
         pqHQ==
X-Forwarded-Encrypted: i=1; AL+hErFIT6uHTGbWN3fWeZqO6/QFG0MGpidVwoYRuiCWtR/sPD1TjS6PQs9a+1p/B7C0gbsxShCEDF/dDb8Zc0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DlIqolNX2EOaNsQDWnM5+r8cSF5eWo8UtH6Hi61aozIU4Pu4y
	eIczd69RXTLW7aiYFsTHO+xuekvsF7dvDEua2vXKza1c7Lan7+QK1MAB
X-Gm-Gg: AZFdTZd+En5AIoCpUX3hmzXNPA54qMOfPiGSAGqdu0889zd4Fusrnlvyn9iUQ9RXfhw
	rTHewc/dpQ/qHyQvJ4YDDMwVz0bgzyeFfFBgyEW70aBVbEhXXFLtfsvYYXT5fUtZqxaAWfRjOiV
	ddWUtp/2wbjeCZTCySuacfuHuFcTq4W9tgwAEmqBxbfAb/2NR5zHYUQf1taRFSD+e8lKKCaBuUI
	FbWdRldXrw0C1h4eGKcNLJ/UzlMPXThTwD2Dsy9GyZkDfNmzJ11UFnoQ1kYLWBf2PyEaSa1jRfc
	NJCsg1uJuHSV6jn9ktH855SVedvXl7ABBNum6ck14ZJrRKXLA26EX+CbxKIOm4Y+gzIeVwICAmh
	6RFi8oYwDqj28flkxGvcmGRKBrnkPTxC23TirvSGsyMqwmO716+jmiWC8rLwsUC3EsWwZTjlNyX
	lAxzAZyg9M9MuF2p1yivoMQYLjmVVmBb+hc2+9ZDuZsyCo7BIBTI3JrXqFfuTilapVoK6DFXMH+
	ViL5Ff5ga0sc3fE7u2TwLwyQ+01h/Zo5ZWzX8LS40aC4zJim4LJa4ZguRMk3j1nRu2efJxesdTf
	LqzyoRG7GJV3myyXHe7TGVjH6j0dLEpu72eKEGlfxFXI5dcNbyYUJDfqNuLhp1x6owGBaCf7NFY
	aFam9qLcWoVGSHIdC/21uPf4U+sCDofnzBrQiXwd2YI4EyaWyFsYWG01O4f/vmw==
X-Received: by 2002:a05:6a00:94c8:b0:8a0:3ed7:93a0 with SMTP id d2e1a72fcca58-8de2e9b98dbmr6240269b3a.48.1796544167507;
        Sun, 06 Dec 2026 00:02:47 -0800 (PST)
Received: from hostname.tail4fb79.ts.net ([2401:7400:c804:b668:a144:150d:733a:5ba2])
        by smtp.googlemail.com with ESMTPSA id d2e1a72fcca58-8e0c77eab9esm723684b3a.11.2026.12.06.00.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:02:46 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/4] drm/format-helper: Add XRGB8888 to UYVY conversion
Date: Sun,  6 Dec 2026 16:02:23 +0800
Message-ID: <20261206080229.102629-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206080229.102629-1-hjf3108@gmail.com>
References: <20261206080229.102629-1-hjf3108@gmail.com>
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

Add a helper for devices that use packed UYVY but accept XRGB8888
framebuffers. Read conversion input through iosys_map so imported
framebuffers mapped in I/O memory can use the same helper.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/gpu/drm/drm_format_helper.c   | 102 +++++++++++++++++++-------
 drivers/gpu/drm/drm_format_internal.h |  19 +++++
 include/drm/drm_format_helper.h       |   4 +
 3 files changed, 99 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/drm_format_helper.c b/drivers/gpu/drm/drm_format_helper.c
index 6cddf05c493b..cd10e78fb0f3 100644
--- a/drivers/gpu/drm/drm_format_helper.c
+++ b/drivers/gpu/drm/drm_format_helper.c
@@ -137,7 +137,7 @@ EXPORT_SYMBOL(drm_fb_clip_offset);
 
 /* TODO: Make this function work with multi-plane formats. */
 static int __drm_fb_xfrm(void *dst, unsigned long dst_pitch, unsigned long dst_pixsize,
-			 const void *vaddr, const struct drm_framebuffer *fb,
+			 const struct iosys_map *src, const struct drm_framebuffer *fb,
 			 const struct drm_rect *clip, bool vaddr_cached_hint,
 			 struct drm_format_conv_state *state,
 			 void (*xfrm_line)(void *dbuf, const void *sbuf, unsigned int npixels))
@@ -145,6 +145,7 @@ static int __drm_fb_xfrm(void *dst, unsigned long dst_pitch, unsigned long dst_p
 	unsigned long linepixels = drm_rect_width(clip);
 	unsigned long lines = drm_rect_height(clip);
 	size_t sbuf_len = linepixels * fb->format->cpp[0];
+	size_t offset = drm_fb_clip_offset(fb->pitches[0], fb->format, clip);
 	void *stmp = NULL;
 	unsigned long i;
 	const void *sbuf;
@@ -154,7 +155,7 @@ static int __drm_fb_xfrm(void *dst, unsigned long dst_pitch, unsigned long dst_p
 	 * caching, so reads are uncached. Speed up access by fetching
 	 * one line at a time.
 	 */
-	if (!vaddr_cached_hint) {
+	if (!vaddr_cached_hint || src->is_iomem) {
 		stmp = drm_format_conv_state_reserve(state, sbuf_len, GFP_KERNEL);
 		if (!stmp)
 			return -ENOMEM;
@@ -162,15 +163,16 @@ static int __drm_fb_xfrm(void *dst, unsigned long dst_pitch, unsigned long dst_p
 
 	if (!dst_pitch)
 		dst_pitch = drm_rect_width(clip) * dst_pixsize;
-	vaddr += clip_offset(clip, fb->pitches[0], fb->format->cpp[0]);
 
 	for (i = 0; i < lines; ++i) {
-		if (stmp)
-			sbuf = memcpy(stmp, vaddr, sbuf_len);
-		else
-			sbuf = vaddr;
+		if (stmp) {
+			iosys_map_memcpy_from(stmp, src, offset, sbuf_len);
+			sbuf = stmp;
+		} else {
+			sbuf = src->vaddr + offset;
+		}
 		xfrm_line(dst, sbuf, linepixels);
-		vaddr += fb->pitches[0];
+		offset += fb->pitches[0];
 		dst += dst_pitch;
 	}
 
@@ -179,7 +181,7 @@ static int __drm_fb_xfrm(void *dst, unsigned long dst_pitch, unsigned long dst_p
 
 /* TODO: Make this function work with multi-plane formats. */
 static int __drm_fb_xfrm_toio(void __iomem *dst, unsigned long dst_pitch, unsigned long dst_pixsize,
-			      const void *vaddr, const struct drm_framebuffer *fb,
+			      const struct iosys_map *src, const struct drm_framebuffer *fb,
 			      const struct drm_rect *clip, bool vaddr_cached_hint,
 			      struct drm_format_conv_state *state,
 			      void (*xfrm_line)(void *dbuf, const void *sbuf, unsigned int npixels))
@@ -189,32 +191,33 @@ static int __drm_fb_xfrm_toio(void __iomem *dst, unsigned long dst_pitch, unsign
 	size_t dbuf_len = linepixels * dst_pixsize;
 	size_t stmp_off = round_up(dbuf_len, ARCH_KMALLOC_MINALIGN); /* for sbuf alignment */
 	size_t sbuf_len = linepixels * fb->format->cpp[0];
+	size_t offset = drm_fb_clip_offset(fb->pitches[0], fb->format, clip);
+	bool need_stmp = !vaddr_cached_hint || src->is_iomem;
 	void *stmp = NULL;
 	unsigned long i;
 	const void *sbuf;
 	void *dbuf;
 
-	if (vaddr_cached_hint) {
-		dbuf = drm_format_conv_state_reserve(state, dbuf_len, GFP_KERNEL);
-	} else {
-		dbuf = drm_format_conv_state_reserve(state, stmp_off + sbuf_len, GFP_KERNEL);
-		stmp = dbuf + stmp_off;
-	}
+	dbuf = drm_format_conv_state_reserve(state, need_stmp ? stmp_off + sbuf_len : dbuf_len,
+					     GFP_KERNEL);
 	if (!dbuf)
 		return -ENOMEM;
+	if (need_stmp)
+		stmp = dbuf + stmp_off;
 
 	if (!dst_pitch)
 		dst_pitch = linepixels * dst_pixsize;
-	vaddr += clip_offset(clip, fb->pitches[0], fb->format->cpp[0]);
 
 	for (i = 0; i < lines; ++i) {
-		if (stmp)
-			sbuf = memcpy(stmp, vaddr, sbuf_len);
-		else
-			sbuf = vaddr;
+		if (stmp) {
+			iosys_map_memcpy_from(stmp, src, offset, sbuf_len);
+			sbuf = stmp;
+		} else {
+			sbuf = src->vaddr + offset;
+		}
 		xfrm_line(dbuf, sbuf, linepixels);
 		memcpy_toio(dst, dbuf, dbuf_len);
-		vaddr += fb->pitches[0];
+		offset += fb->pitches[0];
 		dst += dst_pitch;
 	}
 
@@ -236,15 +239,12 @@ static int drm_fb_xfrm(struct iosys_map *dst,
 	if (!dst_pitch)
 		dst_pitch = default_dst_pitch;
 
-	/* TODO: handle src in I/O memory here */
 	if (dst[0].is_iomem)
 		return __drm_fb_xfrm_toio(dst[0].vaddr_iomem, dst_pitch[0], dst_pixsize[0],
-					  src[0].vaddr, fb, clip, vaddr_cached_hint, state,
-					  xfrm_line);
+					  src, fb, clip, vaddr_cached_hint, state, xfrm_line);
 	else
 		return __drm_fb_xfrm(dst[0].vaddr, dst_pitch[0], dst_pixsize[0],
-				     src[0].vaddr, fb, clip, vaddr_cached_hint, state,
-				     xfrm_line);
+				     src, fb, clip, vaddr_cached_hint, state, xfrm_line);
 }
 
 #define ALIGN_DOWN_PIXELS(end, n, a) \
@@ -1379,3 +1379,53 @@ void drm_fb_xrgb8888_to_gray2(struct iosys_map *dst, const unsigned int *dst_pit
 }
 EXPORT_SYMBOL(drm_fb_xrgb8888_to_gray2);
 
+static void drm_fb_xrgb8888_to_uyvy_line(void *dbuf, const void *sbuf, unsigned int pixels)
+{
+	__le32 *dbuf32 = dbuf;
+	const __le32 *sbuf32 = sbuf;
+	const __le32 *send32 = sbuf32 + pixels;
+
+	while (sbuf32 < send32) {
+		u32 pix1 = le32_to_cpup(sbuf32);
+		u32 pix2 = le32_to_cpup(sbuf32 + 1);
+		u32 val32 = drm_pixel_xrgb8888_to_uyvy_bt601(pix1, pix2);
+
+		*dbuf32++ = cpu_to_le32(val32);
+		sbuf32 += 2;
+	}
+}
+
+/**
+ * drm_fb_xrgb8888_to_uyvy - Convert XRGB8888 to UYVY clip buffer
+ * @dst: Array of UYVY destination buffers
+ * @dst_pitch: Array of numbers of bytes between the start of two consecutive scanlines
+ *             within @dst; can be NULL if scanlines are stored next to each other.
+ * @src: Array of XRGB8888 source buffers
+ * @fb: DRM framebuffer
+ * @clip: Clip rectangle area to copy; x1 and x2 must be even
+ * @state: Transform and conversion state
+ *
+ * This function copies parts of a framebuffer to display memory and converts the
+ * color format during the process. The parameters @dst, @dst_pitch and @src refer
+ * to arrays. Each array must have at least as many entries as there are planes in
+ * @fb's format. Each entry stores the value for the format's respective color plane
+ * at the same index.
+ *
+ * This function does not apply clipping on @dst (i.e. the destination is at the
+ * top-left corner).
+ *
+ * Drivers can use this function for UYVY devices that don't support XRGB8888
+ * natively. ITU BT.601 is being used for the RGB -> YUV conversion.
+ */
+void drm_fb_xrgb8888_to_uyvy(struct iosys_map *dst, const unsigned int *dst_pitch,
+			     const struct iosys_map *src, const struct drm_framebuffer *fb,
+			     const struct drm_rect *clip, struct drm_format_conv_state *state)
+{
+	static const u8 dst_pixsize[DRM_FORMAT_MAX_PLANES] = {
+		2,
+	};
+
+	drm_fb_xfrm(dst, dst_pitch, dst_pixsize, src, fb, clip, false, state,
+		    drm_fb_xrgb8888_to_uyvy_line);
+}
+EXPORT_SYMBOL(drm_fb_xrgb8888_to_uyvy);
diff --git a/drivers/gpu/drm/drm_format_internal.h b/drivers/gpu/drm/drm_format_internal.h
index ce29dd05bcc5..41875656e59e 100644
--- a/drivers/gpu/drm/drm_format_internal.h
+++ b/drivers/gpu/drm/drm_format_internal.h
@@ -159,6 +159,25 @@ static inline u32 drm_pixel_xrgb8888_to_abgr2101010(u32 pix)
 	       drm_pixel_xrgb8888_to_xbgr2101010(pix);
 }
 
+static inline u32 drm_pixel_xrgb8888_to_uyvy_bt601(u32 pix1, u32 pix2)
+{
+	u32 r1 = (pix1 & 0x00ff0000) >> 16;
+	u32 g1 = (pix1 & 0x0000ff00) >> 8;
+	u32 b1 =  pix1 & 0x000000ff;
+	u32 r2 = (pix2 & 0x00ff0000) >> 16;
+	u32 g2 = (pix2 & 0x0000ff00) >> 8;
+	u32 b2 =  pix2 & 0x000000ff;
+	u32 r = r1 + r2;
+	u32 g = g1 + g2;
+	u32 b = b1 + b2;
+	u32 y1 = ((16U << 16) + 16829 * r1 + 33039 * g1 + 6416 * b1 + 32768) >> 16;
+	u32 y2 = ((16U << 16) + 16829 * r2 + 33039 * g2 + 6416 * b2 + 32768) >> 16;
+	u32 u = ((128U << 17) - 9714 * r - 19071 * g + 28784 * b + 65536) >> 17;
+	u32 v = ((128U << 17) + 28784 * r - 24103 * g - 4681 * b + 65536) >> 17;
+
+	return u | (y1 << 8) | (v << 16) | (y2 << 24);
+}
+
 /*
  * Conversion from ARGB8888
  */
diff --git a/include/drm/drm_format_helper.h b/include/drm/drm_format_helper.h
index 2b5c1aef80b0..e50f96e07484 100644
--- a/include/drm/drm_format_helper.h
+++ b/include/drm/drm_format_helper.h
@@ -136,4 +136,8 @@ void drm_fb_xrgb8888_to_gray2(struct iosys_map *dst, const unsigned int *dst_pit
 			      const struct iosys_map *src, const struct drm_framebuffer *fb,
 			      const struct drm_rect *clip, struct drm_format_conv_state *state);
 
+void drm_fb_xrgb8888_to_uyvy(struct iosys_map *dst, const unsigned int *dst_pitch,
+			     const struct iosys_map *src, const struct drm_framebuffer *fb,
+			     const struct drm_rect *clip, struct drm_format_conv_state *state);
+
 #endif /* __LINUX_DRM_FORMAT_HELPER_H */
-- 
2.55.0

