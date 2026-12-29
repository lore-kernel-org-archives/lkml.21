Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575246;
	b=ORnpkbuRQcg6MCHF9G+Cc83Ei+gMzfZKiuI5xZim2CH1lrLLeZGDHX6R2/BzLo8L6VNJ
	 D+CG3Fbm3xBvGtM5411GV1LwWjsDp2rIVINP+oesjtW81yZRNlkZRMQHnx+6R/XqnZAzy
	 G0ByUsJsI5vxJgMmXI+7qxBK2V/v8zzNfnYUs2e47PZqPmCw/NomWm9E19VI+CR3RMZxy
	 3afFhOSHbcPgo46JimyhVmvjRzMv5zFjGZSxY2HSZDP3SlOQvn2NTF/oNkXMUVJkwwXAR
	 mXrB65EJ8GXOOidhIneEGPxaztEcFngDlpIOG9uyaSFek6ZNTxE/sIbtwcp50Vr7nBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZMEJ/ysC+gvr109c9lKJCa5inaguPL/2l82PJozvkH0=;
	b=FvoEXe+53p4DaRuwoNQ8W2lA/ZW3avTGnuBZpVGmvw5wC73GgCDqMlP4bHl2aJHl28K0
	 luN/cJe1FkIqU2IajfCysVv/z1M0QOBNK/zJsIAdSuw8jzo/gWu6lSRE8bXqMuAuCzToF
	 ngL0ja+2Q+Xf7S92LcSVbEmgfQIIeGilPmXHlGLGnPNJlVCtgBi4Pp9sclcYiQGbQ4iv3
	 zqiOAR1CU2PdMH9MIzlG9GsX4130rtM5jL3KRSZET4ehnf178X52X/w67OkcATBc8sX2K
	 as8j2TzcF3Lb16mMt/TNAtvn0LvEpxc/zbkCKE7LLF+98l7/pxDpj7x/xinn4O7pw2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4NtsGs5;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02701606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02701606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4NtsGs5
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bce8d457d5so7936a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575244; x=1799180044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMEJ/ysC+gvr109c9lKJCa5inaguPL/2l82PJozvkH0=;
        b=j4NtsGs54MAQBHbpQYntFXudhjK1YjN/UwmU6AY0fhqATak/q8Ee1sps+66qRAscqN
         qyWapEuNkVTHVBjBxIESN6ZaVab1qDArTNQnNGKeAp5zb6j8YCjxh4TLcxLnJ3uws0hi
         1ExkeYaqHm0dTf0PTSH0JaBSIJlEjvQhJuv00GjXkvxD4JurKEFM+iIrSD/B01WyeIBH
         BEtmeALWjtPcm7rZv9eTQCzX8v2wkKTVn10EjWEd1XTIh/lAXDu/5m293g0bQUOldv4C
         fuH57KN7BiOcEh71tUm9M1DRZrj7jqiB5BKdPX6UOQkSPrB3wmJZP/BAiktc0AHC9fq9
         O5RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575244; x=1799180044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMEJ/ysC+gvr109c9lKJCa5inaguPL/2l82PJozvkH0=;
        b=Jty3RYzJJxYMeeVcRUWnw61GQgB2sgbOiv0ojmA9oDkQPVr+N3RITOihfSthjtzrdA
         MB3ojL5IeNFk8hXdOrcxrt+tQHQ6TcIDCDso8ZDnTPjBS2HPriZ0Oxi91ukzVULq3GNU
         H5E8/cTppOAhmWW0EPSUYvvEbZPyLF5Lh58f+F3AHwh3MKkTSz278HQrcQ+bheG4E+8t
         YfbVJChSShsQF5egfur6ETDQYF7QXLr7Ah0V1FUVedRQQmfVQTxSRddzwKuhJklfeGAp
         sjbgLszTKEzUejkrE+kXJYt/tJQg2tFR9J+NUJP4nWcFWU+IL2huZ/Nk1KLNEjuPBZwJ
         dcxg==
X-Forwarded-Encrypted: i=1; AL+hErG6WADbjTvaJLUzK2VsAHWgmjKBCGhXjx60hJVAwUCHs1NmAq5W8mxvX7OZD5RF8JySKD+U/3NNMo21IeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+TCK1vmVLHP7ert7b22BA9w8mTtcZG7740mCe47KJ3knQkQuw
	tOo9AByAo+wLEm8R7/GUkyPg95Nellqp7lW9zXLdKh9Ag7+qXZ4UDSHm
X-Gm-Gg: AZFdTZcmYJl5Y/zNNbe2Gl5X4E/B2BhQ6tBwZUHWqBWCC2u4vWW8u3CqKo8kCOGrmkM
	qfCSmUHxztfFJ/iDIpSJjNcqmjx4Gw0tC4ZcyvAmEAXRv4eBemHeZ6DzaKpqLrxVLVq75iMn+W1
	emOghmKhJZNXEL2PnlQR7XQUNLSGMBg0BiYExmv+np4YS+7Y9syIFIvtByUBph5wwRWcrL0g1o/
	HN2QD8U4pfecaeNarDphSIJy8DDVF535/9vUPlruq2abyca1Uh9tHNNWyNzxOBkQwC1t5ZOwM0T
	rS3ejJZ1JUGpEZzgvoVS+XztXckE0F22+bnCNU6BYLZBVYR10V6y26/G8i5Cu4duJd64ELb5SVi
	89kqKXdvyDFXWuPRQhyfkYH4QGPEzr7Wnxlf6zD0PcTIp/GHoVVyVorpCCCwDdhrzoQjBFSGcaw
	R4pfZQ1Ci2+57NC5ZfSilfFWCzRxC0fLtMCUq0a1Fe8dK4HFnkVAjnEnW4Bv8exhmxh4nyqtxzB
	VmZIQo6dH/XGERZJEEpqkhLTq2ULpnAtMNTq9xCidATVxNFaAPFZMpRKHy1aNYaaLhbW3xO3b7Q
	Fyj/Q7Yw07D6dZuI0d0AyR8p9vjtAQ5OzZYhcSrura7XJEgiRWroAKF8IOA4UaMJany5jKCi90D
	izChbdqpDga0w9Q2tbDdWwloFCAzN
X-Received: by 2002:a17:90a:c2c5:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3bbbb4a2391mr35072036a91.5.1798575244325;
        Tue, 29 Dec 2026 12:14:04 -0800 (PST)
Received: from FAIZEL-KB.. ([2001:569:52f5:4b00:be8f:1611:d40d:b485])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm48067088a91.5.2026.12.29.12.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:14:03 -0800 (PST)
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
Subject: [PATCH v3 2/2] media: rockchip: rkcif: Honour the requested bytesperline
Date: Tue, 29 Dec 2026 13:13:35 -0700
Message-ID: <20261229201335.583822-3-faizel.kb@gmail.com>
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

The DMA uses bytesperline as the line stride, which must be a multiple
of 8 bytes, but the driver fills the format with v4l2_fill_pixfmt_mp(),
which doesn't align it. Any larger bytesperline requested by userspace
is also replaced with the minimum.

Use v4l2_fill_pixfmt_mp_aligned() to align bytesperline to 8 bytes and
keep a larger requested value, up to the limit of the line width
register. On the DVP, program the line width from bytesperline, keeping
the current value as the minimum.

This allows DMA-BUF importers that need a larger stride alignment to
use the buffers directly.

Signed-off-by: Faizel K B <faizel.kb@gmail.com>
---
 drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c  | 4 ++++
 drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 3 +++
 drivers/media/platform/rockchip/rkcif/rkcif-common.h       | 1 +
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c       | 5 ++++-
 4 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c
index dbaf7636aeeb..64a37d6877e2 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-dvp.c
@@ -20,6 +20,8 @@
 #include "rkcif-regs.h"
 #include "rkcif-stream.h"
 
+#define RKCIF_DVP_MAX_BYTESPERLINE 0x7ff8 /* VIR_LINE_WIDTH: 15 bits */
+
 static const struct rkcif_output_fmt dvp_out_fmts[] = {
 	{
 		.fourcc = V4L2_PIX_FMT_NV16,
@@ -689,6 +691,7 @@ static int rkcif_dvp_start_streaming(struct rkcif_stream *stream)
 	val = stream->pix.width;
 	if (active_in_fmt->fmt_type == RKCIF_FMT_TYPE_RAW)
 		val = stream->pix.width * 2;
+	val = max(val, stream->pix.plane_fmt[0].bytesperline);
 	rkcif_dvp_write(rkcif, RKCIF_DVP_VIR_LINE_WIDTH, val);
 
 	val = RKCIF_XY_COORD(stream->pix.width, stream->pix.height);
@@ -827,6 +830,7 @@ int rkcif_dvp_register(struct rkcif_device *rkcif)
 		stream->interface = interface;
 		stream->out_fmts = rkcif->match_data->dvp->out_fmts;
 		stream->out_fmts_num = rkcif->match_data->dvp->out_fmts_num;
+		stream->max_bytesperline = RKCIF_DVP_MAX_BYTESPERLINE;
 		stream->queue_buffer = rkcif_dvp_queue_buffer;
 		stream->start_streaming = rkcif_dvp_start_streaming;
 		stream->stop_streaming = rkcif_dvp_stop_streaming;
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 4e172366f258..796aee9aea95 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -24,6 +24,8 @@
 #include "rkcif-regs.h"
 #include "rkcif-stream.h"
 
+#define RKCIF_MIPI_MAX_BYTESPERLINE 0xffff8 /* VLW: 20 bits */
+
 #define RK3568_MIPI_CTRL0_HIGH_ALIGN  BIT(31)
 #define RK3568_MIPI_CTRL0_UV_SWAP_EN  BIT(7)
 #define RK3568_MIPI_CTRL0_COMPACT_EN  BIT(6)
@@ -1052,6 +1054,7 @@ int rkcif_mipi_register(struct rkcif_device *rkcif)
 			stream->interface = interface;
 			stream->out_fmts = mipi_out_fmts;
 			stream->out_fmts_num = ARRAY_SIZE(mipi_out_fmts);
+			stream->max_bytesperline = RKCIF_MIPI_MAX_BYTESPERLINE;
 			stream->queue_buffer = rkcif_mipi_queue_buffer;
 			stream->start_streaming = rkcif_mipi_start_streaming;
 			stream->stop_streaming = rkcif_mipi_stop_streaming;
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index 08a213438d34..63e5a221cd73 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -145,6 +145,7 @@ struct rkcif_stream {
 	struct rkcif_interface *interface;
 	const struct rkcif_output_fmt *out_fmts;
 	unsigned int out_fmts_num;
+	u32 max_bytesperline;
 
 	/* in ping-pong mode, two buffers can be provided to the HW */
 	struct rkcif_buffer *buffers[2];
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
index b117ba57bc75..64cb6246609d 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -23,6 +23,7 @@
 #define CIF_MIN_HEIGHT	 64
 #define CIF_MAX_WIDTH	 8192
 #define CIF_MAX_HEIGHT	 8192
+#define CIF_BYTESPERLINE_ALIGN 8
 
 static inline struct rkcif_buffer *to_rkcif_buffer(struct vb2_v4l2_buffer *vb)
 {
@@ -344,7 +345,9 @@ static int rkcif_stream_fill_format(struct rkcif_stream *stream,
 	fmt = rkcif_stream_find_output_fmt(stream, true, pix->pixelformat);
 	height = clamp_t(u32, pix->height, CIF_MIN_HEIGHT, CIF_MAX_HEIGHT);
 	width = clamp_t(u32, pix->width, CIF_MIN_WIDTH, CIF_MAX_WIDTH);
-	ret = v4l2_fill_pixfmt_mp(pix, fmt->fourcc, width, height);
+	ret = v4l2_fill_pixfmt_mp_aligned(pix, fmt->fourcc, width, height,
+					  CIF_BYTESPERLINE_ALIGN,
+					  stream->max_bytesperline);
 	if (ret)
 		return ret;
 
-- 
2.43.0

