Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762809;
	b=VXB6r62Gi7PiWltlfhNNhN9ITVX9k1vcLpplrz2+2D/XRMkPNZMxRBhjMC0jnkxquIWF
	 ZewhNgWfDSIpe4WWT9nGYqyR9mKaesMSI+fE7JC/9UYX/cQnWCaPVnTe54KFUYqCyN9Ci
	 G9zIpj9meuBzTk5z8bbCOg8rcGqgJUt6hJQLvxnGpm/xsVadkRboSBy2DRwRze7gR6Fh3
	 iD35+JYhoYpmOheE+Nf/KGGu42x++dIy00mYRPWdESwYY7FWddAGpc8hixJ7v5jZmHwRz
	 wdSN3LMjgb9/AkiT6WqUWlPArFY4qCaZuSqcbkiPBwsTGBlIPvykL2zD1xDKFi96OzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hHr7h11hRpw2sy5oL6tXnfhyzhUQDafaNKifv3C0vu0=;
	b=ob5siKp1AbTSKI3Xj1qDGCNWbrKa+YzSKkjU7duH2pkajXUkgZI12jLsdX9Mj4wdQJxq
	 Bnbr4MOYPthnkCRQ2DbURGA6kGpkQEfwWp/e+r2vZVbrDJxtr3Ea1DoZ86lSkU/7j27ay
	 rmoJdOtRxMAfJ0BJYiSzNSmDMZ73KeM796UmEp2FLN7qv8Qg5BY8FtaetwSTYhVQOLyKv
	 uwyQGwb091NOBWn5ZeP6U2MvsD1ni0stD6+hUoufpmd7kCPj6pqujPvudYs7TvX74Ah9X
	 fR8+9o70K1QQSKrVWXGA0DnnnjquEdYAT7SSb1khl0j0L5OwT28OehvlwmBtSZY5jCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stBEsm6I;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA578606A68C
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA578606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stBEsm6I
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so12551175e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762807; x=1799367607; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hHr7h11hRpw2sy5oL6tXnfhyzhUQDafaNKifv3C0vu0=;
        b=stBEsm6I1XnVie7MH4OJRxDwVL9vpuKNSR04Otz1WzZxvLZkFL3vBQSxxgaC6YZOtz
         kJkG2/YrLyQbsIJZPZJJZaycDgAsddNAhFTKYf+F17iZyos/XlovqXlJ9azObTn7nSEh
         VNZyf3CLcnZXXfGAX0V2w87+k4wpHMpqPQyXQbXuuZ8vGqeMcEhBCly8DtP7ld34wO8v
         VuwGkhf/N8u0yMpOImkCHpPW74AItnPRA9giIiyVR7/nzy+g43o5PiPzRN0BrLoiMK6e
         wxNa0iaPeEmHKhr2Feup1vOT++ZKZRn1rDBx1HqFbILy60kzoO/SCA6deXBBosE+ATIN
         wasg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762807; x=1799367607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hHr7h11hRpw2sy5oL6tXnfhyzhUQDafaNKifv3C0vu0=;
        b=PQqSaVzt6jRgoUl87g5vNSZHM8EAMAKaqFsk/bFwe1s5nAHup2J3Z0F+NFXfxnUC/L
         x568StPcRXWIt37Z+1AsipRJiOnplrDK/pdlC17LdtEHlai4LH67Vu4+4FfH1Ii/D96K
         MFLW5HTOmXRRAdRpVJ764e22gaIqeGgWrn8qfvsf1e9V4PrQ0NxOF2QKp/YhW+0y8Mog
         ZGjg2sWMf9ErxrD5Kt+R6hW+J50sEuxcjZkcIxATiJL+VavbKL5hBvAFtnHNKg9ixAx7
         d3Pk2sUZJp085sEqlFCH77hRtWKgK77z8mioxBZfN4atxDBY9+N9aYQLBC9T4EeZ+8ms
         4RsQ==
X-Forwarded-Encrypted: i=1; AL+hErHewQzDucekN/gUA5OF93ybTqDtPy94rJPk0MNaUjv7mBtLOpnSfL5I3EIlY7DdgA69P12KLkR6pi80g2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6ODnd16Fd8dJi+iud5FMee+WZKAL10xyGmq0qreVtdL6/aD1Z
	DJHAIxfhmFcfropbWwjmAstH27JCBxe4yId0v8yzJvG2qhAjhmPk6Gh5
X-Gm-Gg: AZFdTZffJXsUWyL4jF+kMW2a5Pj2yswPcnfpX0ELIxAS7EcrNVbNXtYaa+RWrNREm4x
	4JsZa+Q0bPcBc5Ma6qmAj8AlJEGXpJCUHoPI9DpSuFvUU1mvXnNzFgf4eMWDdV0PEPKV3B4+shH
	c8Sof3L7FBrfi4bSaP8hMldp0VqdKDhyAeSaIE49vVDg1X7IxdW6wac013yYdj6ywB0O7Lo+RIJ
	IXoLrYdcnr0LBVB45fhyMEbb3KccwzRQLlYt5o4KKhI6yKN4lqspq5tjK2ZfrmP5gIGJOUl0bCh
	Qy6IIfWtCp1uU7LPtxdmLmEwF96kD3bYZd2SMlFMysGDqRmB9OHNOr05ljeaYru0lkXpZZEtm9G
	I9jH9Fkmvqauc+wtQYeeLG9lcBr1fnoznJPXlKEXppcasZvmZDUWNBSmDgk+75MP7Qh5ldBJuRJ
	txZFAnQwufPfFTB7p1wIkjztfdqrfZsIQfZHTgn3Qjb/mEQlhP8MZYcvmuLVgkX6sxzZOOJBxTH
	g1TSuGAHWdoRJ2LNKkdrCY7ixhaIDc3AEiM8TGyjUu9ePP51SL+n8zBGunjuM7FjCYVLNEfBN1k
	fXwUdNwl6hstTHwIeTq3fm+2Lt+hvqm+r6kHfuIOmhft9ndrChc3u5bZHw==
X-Received: by 2002:a05:600c:699a:b0:4bf:4898:2f17 with SMTP id 5b1f17b1804b1-4bf48982fe4mr47270425e9.5.1798762807242;
        Thu, 31 Dec 2026 16:20:07 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:06 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:59 +0300
Subject: [PATCH 2/4] media: verisilicon: Reject G2 VP9 frames larger than
 the decoded format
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-2-d4670d050f40@gmail.com>
References: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
In-Reply-To: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Arun Iyengar <aiyengar1990@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=1870;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=CWtNptMAiu4d15T8ZuuRSEGzZsPiDUpE97b/5jPbQgE=;
 b=vWNVYqs4kaOnMsBZ1MgBB4uPHk8zRJdOa6Ar4H/d5Z5F6/+wV0yKr5vG3F/TgPASUu/rW9sob
 L/kj6NMPeMQBs+gvdFI7FuhK3YPr1pTiRq5BzfPiff2IJH8K+bKt5/p
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

frame_width_minus_1 and frame_height_minus_1 of the VP9 frame control
are not checked against anything, and the G2 decoder is programmed with
them. The chroma and motion vector offsets in the destination buffer are
computed from the decoded (reference) format, so a frame that is larger
than that format makes the decoder write past the end of the buffer.
rkvdec rejects such frames; hantro does not.

Reject frames that are wider or taller than the decoded format. Smaller
frames, as streams with spatial layers have, are still accepted. This
follows what was done for AV1 in commit 02b3ccdb74a7 ("media:
verisilicon: Reject AV1 frames larger than the CAPTURE format").

Fixes: e2da465455ce ("media: hantro: Support VP9 on the G2 core")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
index 78100d1c7e..e2639acaaa 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
@@ -39,6 +39,14 @@ static int start_prepare_run(struct hantro_ctx *ctx, const struct v4l2_ctrl_vp9_
 		return -EINVAL;
 	*dec_params = ctrl->p_cur.p;
 
+	/*
+	 * The decoder writes the frame into a buffer laid out for the
+	 * decoded format, so the frame has to fit in that format.
+	 */
+	if ((*dec_params)->frame_width_minus_1 >= ctx->ref_fmt.width ||
+	    (*dec_params)->frame_height_minus_1 >= ctx->ref_fmt.height)
+		return -EINVAL;
+
 	ctrl = v4l2_ctrl_find(&ctx->ctrl_handler, V4L2_CID_STATELESS_VP9_COMPRESSED_HDR);
 	if (WARN_ON(!ctrl))
 		return -EINVAL;

-- 
2.98.0

