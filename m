Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630631;
	b=1WmA+uku7dUqvqVb12QwT0g0BS/AFwrlgDURzooEmDTd2mgwKvIeCUspUvL1LBAZc2Ec
	 kx0nVTrjBArtTlxxIoDnOo6NDVOrtWEh3zITy+gXLT/GZEQnu6V2hmktbjeOryFgKd0u5
	 bmvPssPu2vMnTxtQ1THLQNcy2f3VDmbyWZcLxdOuC54Piixy7o+SJK0shK7nflCUd3qj/
	 1Yzvkm4TutUmSu3i1/Mrts8T7YgASMC5mNdjxpd4utNoLbvbxVqMb7Kt1YV5mz6zSRiYB
	 moruvs5mY08VVDOKnkZBdCfojwIRtauur6o1eMuOfG9QEbvyu5A0CqqUcJl5x/wfY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2xnyyGPWVza5Z36picHLY/q+HIKx5/ZgIFgBDIj5Pfk=;
	b=TjOd9koPXwiij0/FjdHDRKl4oV6th4Z1UrSjx8ejn/uakdnf7O1csxEtoCdBtUuAbAKH
	 rzdszCmAWnivyKXgSrGCv8ZxvHUvyO40j22MxRyCoYe6wJRwY7j4gEzxgasdFzDcjTFV4
	 NeXHdWPPPJg4BFucjAvG9LAti7OrgJD/VXDa6TzdnEc+IAxh2cv5d99uLFq9kvh+XJAU7
	 aIkj+D2ZLDH4bUnBL3/cHyUJZ3gMuGYdKXedKwfSJzlzzvRpXlAq+HQIdjJ6IJdAKWO63
	 gunEoVudU2ZTKw8kxqJvhZsPYThGPaivrzn7DLBbMsXcEPqc/k8p2gD9BKZ4834FrKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXMe+B8X;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2BF60A2618
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F2BF60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXMe+B8X
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso68490945e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630629; x=1799235429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2xnyyGPWVza5Z36picHLY/q+HIKx5/ZgIFgBDIj5Pfk=;
        b=tXMe+B8X4ox9f4gwY2poS+jIrhAobR8b4Lqc8TMPc+MsiOBzdSJf7JJ8iwh62DkME/
         dsYlqrZGHNhYNmKhlJBdwogWc9aLot6BwyNEQEhrhzoQDqIPNT/h1CsUw/x1wN6jk6l8
         HFh04/R+MgkCp5CMzWh1hGYii8XPij6x9VCOHOfa/ChecdixQvMiJNSoXTUNEYkOd83z
         dtrvvJMWsHCHwhB6Tvl3N0UPMtZSbYajhTU0Wk9iqNt21tRfsCm9VnpeP+WUHbzrAcXP
         sy0EJPI39rR3LLx6YJaQT71FDyhs603iakUvXLCBa53jek0hPa3bFDLtk5wR8ELozhED
         qPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630629; x=1799235429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2xnyyGPWVza5Z36picHLY/q+HIKx5/ZgIFgBDIj5Pfk=;
        b=LmdH/UxX5nvPe3xl6xWat+0lAAAJu9V168BL842wL/DcQFL8cZ7LQ4SbTiRiYdgyJb
         acJ0L9D9q0ozAzdFEH9Z12ULdIe3BqQe+fXW5AGdgHwWrDq+OqBXw3qHTt+H5V0hqp0f
         s5VOyXzM7hWxODTWrnThXyishtzOl6l3cNdyry8Zw5ohM33OjZSrJOeRrsyekPTWBhxu
         meAvidfrJKtx1Dl1/TOI6pGoxaD6PXh1gGUld4cSjBC0cItjF2yadswu6InU+XV9jLYY
         0hfUU6rsc84yF75BuVclsKACTd6PbNFk11aXjvnb9c5RSsyrGdeNooOout1RxEXKmpgZ
         BIyg==
X-Forwarded-Encrypted: i=1; AL+hErECMjsXJiab0kEFibKcvDRszSnopvcXnpepaunQ+5agGB4a1/V6ivRMiiKb0/+uFb8dJz3PEeN5is7M8pY=@vger.kernel.org
X-Gm-Message-State: AB4q+uERqJ8y/jiGWN1eYxy/7Bct1Y0oUnsH+GfR6hXT3i68ZS67sgr5
	bWo6Sobhc7iFxcrJJTuaQ2C/xpydBRkdNrorj1tyeI3qCX9kFnSfq5uu
X-Gm-Gg: AZFdTZemKCVnpwKidyYh1q7qqJTjR6tO2AsuQVxY9vPn+uMZfskoOmn0kv7neQ0BnPC
	j86SDr93SS9+tpA1H8DDS9d7kYCUzj7qDh2nDFvhnlIIqpLetwz6zXNctNX9AeVWT2yOy3HCSSj
	VpsCX7PYb2qZfj/AUcG/ywmkbxD/Py8aiNIN+jmT8mzcZk4WQPlwDYytzQcG/AxzCE+lmRAa+Ta
	We4LFlzSAl5VbcfTc/zW4kLbfGIHOr+Bsbks0tdeZy1wLdPjPkBTaODXP7Rmywg0KZo4h7XIk4n
	rPayQOKJoLKsUckFUyGuKXpxLn7Qr2lgWeowG4vlLRSMOyKmhLpzdQV4OSz/FdwT0COp8YMkfb4
	kTX1jzTmAVtkJ/rTd7aZ69VqdmXSt5fWjwqI6ZQRJvwggfG3f/02n003ngP+rI6b/nOuHR1a8j4
	KZDZ39DxYbkZW/I7bee0rlYVL5zOC3YwkLKISVbQ3XP+ZMAr+2SSWOtmTBtZ+ewNjBiSF2L7I49
	RbtmjxuNztg7ljD9M/lbOipolaP80Nmvs29TzssdBE9sXhyszf1a1CTQRxBC2925ZOUBR7wnTEV
	QstUw0qyGg3baPc9gYmeg5XVEcwgE6n/LC9+LejQ2+B2Vul1/GbVnYj2gpQnqYhMzjJaSq3HRrE
	ScOFnpQnvD802KWGReHrlYHlP/L5wGaPx+xg/ier3w9hcp6HOFrQ=
X-Received: by 2002:a05:600c:4e54:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdcf8b9323mr423096005e9.6.1798630629360;
        Wed, 30 Dec 2026 03:37:09 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:08 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/5] media: rockchip: rkvenc: Honour the requested size of the coded buffers
Date: Wed, 30 Dec 2026 12:37:02 +0100
Message-ID: <20261230113702.1817047-6-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
References: <cover.1794666330.git.daniel@makrotopia.org>
 <20261230113702.1817047-1-b2rancourt@gmail.com>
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

The driver ignores the sizeimage of the CAPTURE format. A picture that
does not fit at the highest QP allowed by the application is lost,
although the application asked for a larger buffer: at 1920x1080 in
H.264, with a highest QP of 32, an I frame of noise takes 1.19 MB and
the buffer has 1.04 MB.

Use the requested size, clamped between the current default and the size
of a raw picture. Both depend on the OUTPUT format, which is set after
the CAPTURE format in the stateful encoder interface, so keep the
request as is.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../platform/rockchip/rkvenc/rkvenc-v4l2.c    | 42 +++++++++++--------
 .../media/platform/rockchip/rkvenc/rkvenc.h   |  1 +
 2 files changed, 25 insertions(+), 18 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
index f0a565a..b2f0d36 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
@@ -244,16 +244,28 @@ static u32 rkvenc_output_plane_size(struct rkvenc_ctx *ctx, unsigned int plane)
 	return plane == 0 ? bpl * h : bpl * h / 2;
 }
 
-static u32 rkvenc_capture_size(struct rkvenc_ctx *ctx)
+/*
+ * User space may ask for larger buffers, up to the size of a raw frame, so that
+ * a complex picture fits without going over its highest QP.
+ */
+static u32 rkvenc_coded_size(u32 fourcc, u32 width, u32 height, u32 requested)
 {
-	if (ctx->codec == RKVENC_CODEC_H264) {
-		u32 mbw = ALIGN(ctx->width, 16) / 16;
-		u32 mbh = ALIGN(ctx->height, 16) / 16;
+	u32 size = width * height / 2;
 
-		return min(mbw * mbh * 400, ctx->width * ctx->height / 2) +
-		       RKVENC_HDR_MAX;
+	if (rkvenc_is_h264(fourcc)) {
+		u32 mbw = ALIGN(width, 16) / 16;
+		u32 mbh = ALIGN(height, 16) / 16;
+
+		size = min(mbw * mbh * 400, size);
 	}
-	return ctx->width * ctx->height / 2 + RKVENC_HDR_MAX;
+	return clamp(requested, size + RKVENC_HDR_MAX,
+		     width * height * 3 / 2 + RKVENC_HDR_MAX);
+}
+
+static u32 rkvenc_capture_size(struct rkvenc_ctx *ctx)
+{
+	return rkvenc_coded_size(ctx->coded_fourcc, ctx->width, ctx->height,
+				 ctx->coded_size);
 }
 
 static int rkvenc_queue_setup(struct vb2_queue *vq, unsigned int *num_buffers,
@@ -815,17 +827,9 @@ static void rkvenc_try_fmt_vid_cap(struct rkvenc_ctx *ctx, struct v4l2_format *f
 	pix->num_planes = 1;
 	pix->plane_fmt[0].bytesperline = 0;
 
-	if (fmt->fourcc == V4L2_PIX_FMT_H264) {
-		u32 mbw = ALIGN(pix->width, 16) / 16;
-		u32 mbh = ALIGN(pix->height, 16) / 16;
-
-		pix->plane_fmt[0].sizeimage =
-			min(mbw * mbh * 400, pix->width * pix->height / 2) +
-			RKVENC_HDR_MAX;
-	} else {
-		pix->plane_fmt[0].sizeimage =
-			pix->width * pix->height / 2 + RKVENC_HDR_MAX;
-	}
+	pix->plane_fmt[0].sizeimage =
+		rkvenc_coded_size(fmt->fourcc, pix->width, pix->height,
+				  pix->plane_fmt[0].sizeimage);
 }
 
 static int rkvenc_try_fmt_vid_out_ioctl(struct file *file, void *priv,
@@ -876,6 +880,8 @@ static int rkvenc_s_fmt_vid_cap(struct file *file, void *priv,
 	if (vb2_is_busy(vq))
 		return -EBUSY;
 
+	/* The limits depend on the OUTPUT format, which may be set later */
+	ctx->coded_size = f->fmt.pix_mp.plane_fmt[0].sizeimage;
 	rkvenc_try_fmt_vid_cap(ctx, f);
 	ctx->coded_fourcc = f->fmt.pix_mp.pixelformat;
 	ctx->codec = rkvenc_is_h264(f->fmt.pix_mp.pixelformat) ?
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc.h b/drivers/media/platform/rockchip/rkvenc/rkvenc.h
index e99246a..9d027d8 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc.h
@@ -162,6 +162,7 @@ struct rkvenc_ctx {
 
 	u32 src_fourcc;
 	u32 coded_fourcc;
+	u32 coded_size; /* requested by user space */
 	enum rkvenc_codec codec;
 	u32 width;
 	u32 height;
-- 
2.56.1

