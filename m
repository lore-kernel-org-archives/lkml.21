Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630626;
	b=2lQOpQCNuXZSAqNMsyJaG+kKXPrz2n53rnxIhqLd+3lZF1v1Snn/OHhDv1p1vGwJUCrE
	 bMUO+LjGhpBLkHdlrGaX7kgc+QTr9FcyP8vQ1ankn0wInMtT6iZ34WP8Rh0U6PD2aWRBF
	 uDxj7/iQRqLsRm13z0m6bjtYBagGGJX2zHijeSr+2l+r9k1gRsDDMYdV5/rgPMkuHOszA
	 0AfV5MZn0M2PNZUR9jyHCsx39Ewd8R5h5WUMfjZD7FAZs01P8/h4m3ueVhdF5cSHIO+Pu
	 TpW0UTQDZVTm5WfoVuxLOaxAmB10hlzx9g6PHQymI9SnXkazpRugY7A99ORPaUefCbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iv/M4HWiUvVa/kJTRsO/N7fXdcSKdRrGwsW60ExLrhU=;
	b=hTnY9dy5/Z/qRVTfWdPvVZLdaxp3pQ0p93jLZpdB9YA9Kw4Wcwq6BO99+VFlAzAFhu3P
	 6xbicS9VySQBciqVv0ogmOWqOMAuhD8/WxMSnZXRgIJll1Z3IFa0kUgUtsnDJh6oXAKmt
	 hiAHNEU/yLtalcv7B7f3iQRhxjBtRgYfUBwTVNqcho3XiKWLRH2nWtli2VnGuSZMajG3n
	 UwHHYEvPtcwsf0cI18vx/kYyKBUkItGX4qKPYvBuS/8MuJWE7RNEbKIm3/wG4bIUDCjBO
	 b/VpcfFoTxQRSCV8Tyc698aBePfDJc2qri3RWG7FidC22bSFhPb1+lo6uTUyhAGaBdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvjAUQbP;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB2760A2638
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB2760A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvjAUQbP
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so9110945e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630625; x=1799235425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iv/M4HWiUvVa/kJTRsO/N7fXdcSKdRrGwsW60ExLrhU=;
        b=NvjAUQbPeVGdH6aztZA7NJpIsKwrV0irVVOTz32uNJtIW0NVruaC6t0fLGLvPqxNzE
         zI1mfXxM6USg36ggmoPejwXSiO+zJpcMDOqxWiaoWa5QZL9oFRUmvB+DOhiq2QnfvTvi
         TZjuqogWIdGfqevC3XTbGi8YmgH/dWaQkCm8YY4WYCZoIKoyN6DGr91nUKp1YdAPTvvH
         fhyyUgNVctrd+1+HEeiuJf/iAc8oSQiafJfIVyXmpEVkJ6i9LLwM54ZRycLQCh+a2LgE
         DGKeAD5A/o3OwNQ/kkTS6PqNXJjpAxbCBkLDaUPEJsG2Wvx/iysSH27RLf4HWIWUZBrH
         5EbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630625; x=1799235425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iv/M4HWiUvVa/kJTRsO/N7fXdcSKdRrGwsW60ExLrhU=;
        b=B/5ldCnLPvJSuWJaMrXcs7MDhxepFjhMKQseatoQLfeYnAk2wfPp+axBjSQXkFOns4
         7INqFQVWMWzprEtUVVqel4NeuW08P5O8UmnWoFK/YCa8N6xfaCuXD7fmw5P3G+sVGmlj
         Q6bPHL/X1fD6bmPdwW+uDkf0HOTL3AF4ugnLxzbZ24cX98LrcU720KTpfPwTbWrQXUWP
         Jk8UJnA8IG65tgy6ncSyRk1wDoJeRPXvaqUniBO4tLwyH6VTQHevaibt33X3xKt2yAZv
         C0Fr5ulSKb7pulyyQCCYc08R3aSuS08GOPT5QXWhTSwZJLRQFn8omDoM89iJE0LVgMRa
         57zQ==
X-Forwarded-Encrypted: i=1; AL+hErFu841PLT3N/XfCBGCSKSDdjQK/J98PUpCNU1fuwdUaeMrNoeAAYcHoKyJj5Xa3l1mLGPbMRYZApCL+ceo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5U68Bptew9K5fFI5+lXYIGFNYC0mi3LyGnBD6Jx7EJ/77walH
	WaeFD5w/2+PTFRzsE1PbgSQOMk3eTeRRF4wDffDmGwYi+ZjtFSht9M2R
X-Gm-Gg: AZFdTZcS8qKYRZ2IbRrdUxKoFNGdsGBMSFpTuSmHKfXg9gxecpVDztkeuGBXFVoskDa
	3KdO2QWOUQC097vyhFp3lQQMukzy/f0qwPbBW+B0DDZxaPfETKb+5Tpk7xqIqsvIShvQ4mFxRG7
	yGSc10inD1ECFzDoBzjKGGrpYvbE6RbDO8MMaJWcrgZx1DV9rzq5Ero/YGVv7Bnk2GUG6i94Wu2
	LOAwjGMEPVlpts2znWOXqW0ONeBkt5qz7s29LQb+qfFSzy6eSqyghXvkdC67JV7mZ7FbpBMwD5M
	HGYBY5yTyH3P2farrzNwHiHk1K7VR4+FnflzbEnpiycxqVFSt5UST91+sktGAM70P6dNccJpaOo
	2QudO08PkWuQZ4kRswlvBzBBpEungBsRf4lXdAK6OmCgMCSTwANgk2qY3JisPIPcfmIkx5uFZ8T
	PwArpqCsqJTL91WB1pPVd9KEea5D4IjSZAaTr01/ZnKi7l1CIoDG6OYlTMZ2p897OR/AGI8XPnj
	DSZ897rpRWbsJ8xrLgYNFFeCezzRQI18b0MegPs5QDIFcUCzyUGYhEGVmcoxnSHSsrhl1mKRTYs
	mu4rpKeGL5eRSjMaXvh3nwYhSS5iWzM925XAQtIUpdi/Nbflq79vUccmICLD973TJNhDSgmGbMZ
	zucRcxaV4kKcZU21O56TB4N375QjKAIVU10bkYZSBEyLnTG2BApp7c7XpTgfNqKpyD0IfbpOA
X-Received: by 2002:a05:600c:840f:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcf85bademr424650765e9.1.1798630624802;
        Wed, 30 Dec 2026 03:37:04 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:04 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/5] media: rockchip: rkvenc: Encode H.264 slices of several rows correctly
Date: Wed, 30 Dec 2026 12:36:58 +0100
Message-ID: <20261230113702.1817047-2-b2rancourt@gmail.com>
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

A slice made of several rows of macroblocks needs the "cross lines" bit.
Without it, the encoder predicts every row but the first from memory
that it never wrote. The pictures do not match what was encoded. Up to
1920 pixels wide, the stream still decodes without any error; wider
pictures can also give decoding errors.

Set the bit. The vepu540 only supports it up to 1920 pixels, so use one
slice per row for wider pictures. This is what Rockchip's MPP does: it
sets the bit on both the vepu540 and the vepu541.

On an RK3566, with test patterns of 8 to 10 frames at a fixed QP, the
mean luma PSNR goes from 9-14 dB to 46 dB at 640x480, 1280x720 and
1920x1080, and from 16 dB to 47 dB at 2560x1440. Not tested on the
RV1126.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../platform/rockchip/rkvenc/rkvenc-v4l2.c    |  1 +
 .../rockchip/rkvenc/rkvenc-vepu541-h264.c     | 28 +++++++++++++++++++
 .../rockchip/rkvenc/rkvenc-vepu541-regs.h     |  8 ++++++
 .../platform/rockchip/rkvenc/rkvenc-vepu541.h |  1 +
 4 files changed, 38 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
index 4ff17e1..0bc4196 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
@@ -424,6 +424,7 @@ static void rkvenc_device_run(void *priv)
 	ctx->cur_prepend = hdr_len;
 
 	f.codec = ctx->codec;
+	f.vepu540 = dev->variant->vepu540;
 	f.intra = idr;
 	f.referenced = true;
 	f.src.width = ctx->width;
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
index 2023916..8f3f248 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
@@ -13,6 +13,8 @@
 #define H264_SLICE_P		0
 #define H264_SLICE_I		2
 
+#define H264_VEPU540_MAX_CRS_WIDTH	1920
+
 /* Coarse-ME RAM height by MB-aligned width */
 static const u16 h264_rama_h_width[] = {
 	3584, 3136, 2816, 2560, 2368, 2176, 2048, 1856, 1792,
@@ -60,6 +62,31 @@ static void h264_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h));
 }
 
+/*
+ * A slice made of several rows of macroblocks needs the "cross lines" bit:
+ * without it the encoder predicts every row but the first from memory that it
+ * never wrote, and the stream does not decode to what was encoded.
+ *
+ * The vepu540 only supports it up to 1920 pixels, so wider pictures get one
+ * slice per row.
+ */
+static void h264_slice_build(const struct rkvenc_frame *f,
+			     struct rkvenc_img *img)
+{
+	u32 mbw = DIV_ROUND_UP(f->src.width, 16);
+
+	if (!f->vepu540 || f->src.width <= H264_VEPU540_MAX_CRS_WIDTH) {
+		rkvenc_img_l1(img, RKVENC_SLI_CFG, RKVENC_H264_SLI_CFG_CRS_EN);
+		return;
+	}
+
+	rkvenc_img_l1(img, RKVENC_SLI_SPLT,
+		      RKVENC_SLI_SPLT_EN | RKVENC_SLI_SPLT_MODE_CTU |
+		      FIELD_PREP(RKVENC_SLI_SPLT_MAX_NUM_M1, 500) |
+		      RKVENC_SLI_SPLT_FLSH |
+		      FIELD_PREP(RKVENC_SLI_SPLT_CNUM_M1, mbw - 1));
+}
+
 static void h264_syntax_build(const struct rkvenc_frame *f,
 			      struct rkvenc_img *img)
 {
@@ -201,6 +228,7 @@ void rkvenc_vepu541_h264_build(const struct rkvenc_frame *f,
 		rkvenc_img_l1(img, RKVENC_KLUT_WGT(i), rkvenc_h264_klut[i]);
 
 	h264_me_build(f, img);
+	h264_slice_build(f, img);
 	h264_syntax_build(f, img);
 	h264_l2_build(f, img);
 }
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
index 9abe662..cb44f13 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
@@ -67,6 +67,9 @@
 #define RKVENC_SRC_PROC				0x058
 #define   RKVENC_SRC_PROC_TXA_EN		BIT(29)
 
+#define RKVENC_SLI_CFG				0x05c
+#define   RKVENC_H264_SLI_CFG_CRS_EN		BIT(31)
+
 #define RKVENC_KLUT_OFST			0x064
 #define RKVENC_KLUT_WGT(n)			(0x068 + 4 * (n))
 #define   RKVENC_KLUT_WORDS			24
@@ -117,6 +120,11 @@
 #define RKVENC_ADR_BSBS				0x158
 
 #define RKVENC_SLI_SPLT				0x15c
+#define   RKVENC_SLI_SPLT_EN			BIT(0)
+#define   RKVENC_SLI_SPLT_MODE_CTU		BIT(1)
+#define   RKVENC_SLI_SPLT_MAX_NUM_M1		GENMASK(12, 3)
+#define   RKVENC_SLI_SPLT_FLSH			BIT(13)
+#define   RKVENC_SLI_SPLT_CNUM_M1		GENMASK(31, 16)
 #define RKVENC_SLI_BYTE				0x160
 
 #define RKVENC_ME_RNGE				0x164
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
index 33a1340..16fa1f3 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
@@ -101,6 +101,7 @@ struct rkvenc_rc {
 
 struct rkvenc_frame {
 	enum rkvenc_codec codec;
+	bool vepu540;
 	bool intra;
 	bool referenced;
 	struct rkvenc_src src;
-- 
2.56.1

