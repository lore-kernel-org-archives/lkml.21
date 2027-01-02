Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876111;
	b=n3Lb7SiPWglIz63AqqiiGTcu4ouOlAkjuS5rd4lfAOttNCzqxteKK7D2bvhd6tXRXBOr
	 M/XW4SM1xbTpEtgKf5ekFj7LWiXsmj8wB0L2ZXlCBF8W+xohsZ00vxHMHEcKeWPAmjG4S
	 mzIUy8x7S2uNuFQBfTpfO4fuFad35gtJDPw8bF5jIg+RVvO3mw8fHZBIvN31pauNiss9p
	 6MdNioBniE5aY5chntywSd3HpzSfrllPEBBrcPz7J1lWr6uHvWMZAnlx2gc8cM65q/svC
	 F3TEGU5ou6dUXjRwTIaF0ehmFDYaeKir1F9tQ22UFTC8+uwrDRYZdeCYr3u8/K25G4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject;
	bh=3JG5bmJQInPHTJvFc9kWJb0xZ+b0UijCiSX5VUTcG8k=;
	b=zvj4S8WnWDi4eKXeiskxP1ebFVB/aD7tO6NPc5GUMtdN67X0XweApE9rT12aH7lGdLMH
	 thlXFQxVTENATerE3V+bqzuSemX6qWZff6xQsgl+YRjKYNkvD8URnl6TllKH2TB10E37v
	 dj0lMK4cqZgZa+bR/ltu+wSl21JsMJcM5r6+69T8HQBDNpmNecQcals9miNx1ndopzJsS
	 bkw6pNoFWAplvuxmIS0BbcnJqRUQOx5I+8TWnWtbAGZMAYZDkALmLvEGQvRYQ/1L1+Jrs
	 NJoZV0dNKgbXZOec3CSzZqcjzTGEeD1lX019/HbdJgDgB6p/lj56VohQ1pifldWykrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WG3yxbln;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EE3606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62EE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WG3yxbln
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92110499585so104241146d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 23:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798876110; x=1799480910; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:from:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3JG5bmJQInPHTJvFc9kWJb0xZ+b0UijCiSX5VUTcG8k=;
        b=WG3yxblniZGLEl9I2QPaL+otmvOQ5LhtY6sNmexCjWAenCC8Lro+s5tOVFygqOv5qI
         jrMb/FMlFOCqKMfROczGy4avZ49DM6E2wPSiBKM3pKHildHVLnlWlZXv1dwuPJ/EHSfF
         P3JuWpeo7n6F2cUa9ItcUJ2tj/CG3scIrxiSeH4aCAZnLuwvDTv74A43FKsOUvldlLxP
         2ZB2fqGOXUTomsrcOBXrfs12gv3Hn7WH8xM6J62LdVr47lq1uW/HmCUt+XEg/AF/F8NL
         N1N36j1kfYIbZkjTCYeZYcIUuBx9xOqY4X/3v8LV9l9iqxyrDxjjEUHLL5CpsGMPmX4p
         6GdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798876110; x=1799480910;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3JG5bmJQInPHTJvFc9kWJb0xZ+b0UijCiSX5VUTcG8k=;
        b=z+ODwkR0fcn3iDg+85QLxD/XOldEi/Jc37RsARi5BlBO+qArIZQ8O6aLtzDdlc3E3t
         0+N3bfnqxTug4xbfVZWT6Dkm7Lc1d1eZPON7w3q9I9iZS7pTjVwZmCJEhzZZXBewRIgs
         Ri6cUSI47c05W9NHs87z3gyoW9OsqcKKpvQBMQoxC53nCMXSb0XQ5LgeCFVN2/xkcx45
         D5HM4cidbm9rm7eYCs6OLnXO5GNEswbDOhnW2r8Ngp4RE79+w3Wam8E8FW6RZiUc4c37
         5MQA4XGixyC/MaDhMk4iJMQGQBUVMRoX7GB3kwUI9W/LnPguxahLSOM29JxlYS3Uij7X
         YRRA==
X-Forwarded-Encrypted: i=1; AL+hErHTod2mVzCtRfRtWJy5XO5PsR4SJQWhRDmv7y2W89mFb1N9wynsosBJ8dr6GFLpVeAbNqDp+oTX4L+mUUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+WtFe9rJ8yl8m0vs2LSsK4sOJK3bRjvlhPld6ozllRMWRy7bM
	FBF0Q7NEv3yT6+Uj5qk1kN6JH0ODBNSggO9VI5VNz8PAU6+srdKSASoI
X-Gm-Gg: AZFdTZfsYV+u9jwWy5xKAgpUXQPfI04GkKudAT34FteoLATBjIUaXK2/gM0LJi8RYIW
	H9KXhZKsvVp/WyBTvSDVUo0oMly6TO01ew7eG3DS13LdeEAxmsKIEqEph55VW+Ht01NmLrjTCfL
	bsdHXUMH2TaLMPy9Pn8Zfn9Zqo0qG1qmU7ctwQbbMHpMwo8Za3FVRgst/vNrMZAOn1gCH5Eb5Oi
	yGZX9YyFmntEqqQbKHz0OxPxp5SG3ybTzE5+8sbEx/iSRAKfvRDPFMJL6A++HcxbI3oNd6btKIJ
	a1KOa7EoMQLAw2KTkoAYZYJ6D62tZ3PHIM4WdAU9a1awTbXh/XvfFWdVgl6tthyCGIeLxgWL2Kc
	DgdbOFteaILPo6OWYdxcTqJNsXfuLrI838adjc53lGDwp5jALQC/qJwy85b+n0hCMlDFVB7Puwa
	z3InnGClYi/rhq4Y5b2vjxpkxdAKer1QIMvYJQYYAgCs1jTRFYo7F4LC2wc7XJrniykYjfrm7Y6
	fLZzwrU7B/fin3rIqP6K/+BmN0L5gmYddP2vW7vwTGu9i0V27we3neSYYhRNbJngm69PSTTaXLF
	rVDmAgNnFxhtdxxNOtCf3uuRDd8uDK46l7swZ2EJeQ==
X-Received: by 2002:a05:6214:4992:b0:924:8fab:cb9d with SMTP id 6a1803df08f44-9249fde0b3cmr583361136d6.48.1798876110282;
        Fri, 01 Jan 2027 23:48:30 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f5e4sm348793816d6.27.2027.01.01.23.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:48:29 -0800 (PST)
Date: Sat, 02 Jan 2027 02:48:27 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <20270102-vivid-bufsize-v2-ba01f673e031@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: [PATCH v2] media: vivid: fix capture buffer size calculation

For formats that put several planes in one buffer, tpg_g_line_width()
divides each plane's bytesperline by its vertical subsampling, drops the
remainder, and the caller then multiplies the sum by the height.
vivid_thread_vid_cap() places the planes multiplying first. The buffer
can therefore be too small for the planes written into it.

Replace tpg_g_line_width() with tpg_g_buffer_size(), which multiplies by
the height before dividing.

Found and fixed with the help of Claude, an AI assistant.

Fixes: ba01f673e031 ("[media] vivid-tpg: add hor/vert downsampling fields")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-sonnet-5-6
Signed-off-by: Chase Fiore <chasefiore@gmail.com>
---
Tested on 4282ca8931bb in QEMU with KASAN: the out-of-bounds write is
reported without the patch and not with it.

Changes in v2:
- add Cc: stable
- use unsigned int in the new function
- say in the changelog that an AI assistant was used
- match the case of the From and Signed-off-by addresses
Link to v1: https://lore.kernel.org/r/20270102-vivid-bufsize-ba01f673e031@mail.gmail.com

diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b077..9922d1ce933c 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -109,15 +109,13 @@ static int vid_cap_queue_setup(struct vb2_queue *vq,
 		if (*nplanes != buffers)
 			return -EINVAL;
 		for (p = 0; p < buffers; p++) {
-			if (sizes[p] < tpg_g_line_width(&dev->tpg, p) * h /
-					dev->fmt_cap->vdownsampling[p] +
+			if (sizes[p] < tpg_g_buffer_size(&dev->tpg, p, h) +
 					dev->fmt_cap->data_offset[p])
 				return -EINVAL;
 		}
 	} else {
 		for (p = 0; p < buffers; p++)
-			sizes[p] = (tpg_g_line_width(&dev->tpg, p) * h) /
-					dev->fmt_cap->vdownsampling[p] +
+			sizes[p] = tpg_g_buffer_size(&dev->tpg, p, h) +
 					dev->fmt_cap->data_offset[p];
 	}
 
@@ -151,9 +149,8 @@ static int vid_cap_buf_prepare(struct vb2_buffer *vb)
 		return -EINVAL;
 	}
 	for (p = 0; p < buffers; p++) {
-		size = (tpg_g_line_width(&dev->tpg, p) *
-			dev->fmt_cap_rect.height) /
-			dev->fmt_cap->vdownsampling[p] +
+		size = tpg_g_buffer_size(&dev->tpg, p,
+					 dev->fmt_cap_rect.height) +
 			dev->fmt_cap->data_offset[p];
 
 		if (vb2_plane_size(vb, p) < size) {
@@ -554,8 +551,7 @@ int vivid_g_fmt_vid_cap(struct file *file, void *priv,
 	for (p = 0; p < mp->num_planes; p++) {
 		mp->plane_fmt[p].bytesperline = tpg_g_bytesperline(&dev->tpg, p);
 		mp->plane_fmt[p].sizeimage =
-			(tpg_g_line_width(&dev->tpg, p) * mp->height) /
-			dev->fmt_cap->vdownsampling[p] +
+			tpg_g_buffer_size(&dev->tpg, p, mp->height) +
 			dev->fmt_cap->data_offset[p];
 	}
 	return 0;
diff --git a/include/media/tpg/v4l2-tpg.h b/include/media/tpg/v4l2-tpg.h
index a55088921d1d..88ee131092fe 100644
--- a/include/media/tpg/v4l2-tpg.h
+++ b/include/media/tpg/v4l2-tpg.h
@@ -478,19 +478,26 @@ static inline void tpg_s_bytesperline(struct tpg_data *tpg, unsigned plane, unsi
 }
 
 
-static inline unsigned tpg_g_line_width(const struct tpg_data *tpg, unsigned plane)
+/*
+ * Size of one buffer holding @height lines. The planes of a single-buffer
+ * format follow each other, each bytesperline * height / vdownsampling bytes
+ * long, so multiply before dividing: dividing bytesperline first loses bytes
+ * on every line when it is not a multiple of vdownsampling.
+ */
+static inline unsigned int tpg_g_buffer_size(const struct tpg_data *tpg,
+					     unsigned int buffer,
+					     unsigned int height)
 {
-	unsigned w = 0;
-	unsigned p;
+	unsigned int size = 0;
+	unsigned int p;
 
 	if (tpg->buffers > 1)
-		return tpg_g_bytesperline(tpg, plane);
-	for (p = 0; p < tpg_g_planes(tpg); p++) {
-		unsigned plane_w = tpg_g_bytesperline(tpg, p);
-
-		w += plane_w / tpg->vdownsampling[p];
-	}
-	return w;
+		return tpg_g_bytesperline(tpg, buffer) * height /
+		       tpg->vdownsampling[buffer];
+	for (p = 0; p < tpg_g_planes(tpg); p++)
+		size += tpg_g_bytesperline(tpg, p) * height /
+			tpg->vdownsampling[p];
+	return size;
 }
 
 static inline unsigned tpg_calc_line_width(const struct tpg_data *tpg,
