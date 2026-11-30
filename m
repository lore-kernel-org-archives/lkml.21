Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018286;
	b=WMPhl/3i6O9GZBLixxhQnUl6KjlqKlqDw31OL3PuXaia2H0dP1xirSLlTxe6ChK+F8VZ
	 9demNaYhsmmt4tlK6a5In06yoVgFPk/w2qvPsTUsRPHqhwL7IHEDJIhXYVUyWp/TzB7am
	 btb7rg99aNj4FpBIedrZRJpz6qGqy+ZIv8ulI9vOvv+tF4JYVTOMiaJgC/9u5E9o02EbB
	 1IvvdaH2IZLruYlGKQnZjkQLf5M7gjni8/NChkZFFMgMTH/HKg4W7kGCj07fVaAhtXZSO
	 SY3kkAwmzrcuM2S9B6bHQz4ch/VqcNPAk0O30sadCh/KvIfLdowHpoUPhVBKVqI5cHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=xISW1uKQ3nUffwxXmd4ab/EIcXQydW6ZBa3XnzXlSVA=;
	b=YFknmBFrkilHmAWKN/sBmkBlnmQ3M6RtqpJLAfdwxiGDQpQ1hBSsSrlufh0enn3kc0l2
	 nosxJCkEVDdP9K9pJAKcogaxtxiY69pRcNSwoSrdmoHUNWtqi0aValrbAyOdKjXnUZ9Kp
	 NGsWLiNMZp/dVK9+AktmgcnMBfyw6vRLanFAO1RbUy3hmrqIeQmMEwumrpBYo42UOg47P
	 nPgcro4tQX15ZuQzHu5QS+Apu1fL0bZLS+mrzWMXyusv43vtyISens3YJ9YfNy4f6wUn/
	 SB79Cl3s46guM9xOwA0Z3yHNnJ4bximFdPCRdgyrcKsi8Mgu0e33MXOp0P/rYwjooYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hi3hfpwA;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C286606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C286606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hi3hfpwA
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-14394530ec6so4749085c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796018285; x=1796623085; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xISW1uKQ3nUffwxXmd4ab/EIcXQydW6ZBa3XnzXlSVA=;
        b=hi3hfpwA6FXqhGrMB0SJOjHee+oi3nptY7PDa+gc16BrxnL2+liIF2JHRitQz3929w
         ZsFrdyMYNnPoveYSqNqeozmpL2WxMW8sKnwRO+Vx99BeDrUCz6ItGRXd8r2itHpg1Ne4
         lwUhibj6UnNXpNfXjVDesLE0JEdPMsSRLuXGg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018285; x=1796623085;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xISW1uKQ3nUffwxXmd4ab/EIcXQydW6ZBa3XnzXlSVA=;
        b=gTohS3n5P7lmoG4Ln20w0gG9vWBvepsjOvQCZd3HxptF65raTESkUsKzG0uTeEvsit
         0H1aSYnnFS6ttpqFPQDcPIpWBrqECsxAPXVth3bm1nTL6ZpZJaApUNrYdi/pLPo2dQ4M
         9Kd2w4fKedivk+Ko8Fk17HRQzdM3KBzY0fGg7o9E0zddKExpLGZ0bbJPF9qllNiQceZC
         xPC9hDHWMuJryj7R6NGDdacZ1UjvmpU9FlS4XB1GdIfHRf5LB//qsWFPrKSOrrfBEET4
         6WsOAvwy+8rFSq/DB67K0LVx9wAYm5D/wveQ5T2vUA2Ac+YfCZcbbJDX7DcG+210ZbkX
         SYGQ==
X-Forwarded-Encrypted: i=1; AL+hErFLOmEas8moydron5CNnvZ8o9rqEfvvgnUFa4ntIGEe1muN3ow3PaMeIpENEwvwb+VY51Odjzkj9DYP9NA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WadvHZh6MVFDmYbNFdGazphzgzfoLbK9d9ZjP4yqm3IjzUuT6
	MDY6d2GY7EHWHxPcbaJlkZMywc32Kkj3HNBfsbK02vkhVBLGACmCapw8uj2pdczifCGiK8JTFxN
	M1NY=
X-Gm-Gg: AZFdTZe6OjDnvZRuFmk/xI09Ja5gpx4pSpMkwOXh1MEPa2qyc2Rz4QvN9bu+/gV73Ye
	YuyOYhN2sKp8FzO7wpx9TKUFteX+gHxQkT/Sp33+kGcWTbVCd5J60i83y+s6HahFH3JszM5R19f
	ewFDdN1zWkPpTEgV4Zqkku+r8E2XcWfSQbQrxNDWozxdab0L8WcgTmKMbc/ovlWs+R85jR/HlLE
	TpbdXC1qwHQOXD5+cXzVOWExTiD/KH1kqnpnbfUiP2nsW+cDO0NSeQS9944pnM5DJYJTYSTuBOP
	Vjq4xaoaJnZr5qG0st06Z6lVv3PacAiQOh0m849TOAeBcqT4C8fv92tdU/OasVCQCikvqSPgokw
	dh7Ba57bG4e3zDvvCVAVJ9WrmzOXbg7fskgaLkxj0RF+ANWD1ymgTZ0dIpXK3p3gn6oY9C1ZjxV
	+412TU0LSdb1BdjwvQPwpi4JzmtZ0GgJ8CQtd8X32EbuSHIjlxqQYk5UyOtGX/BTg+4EeK7kqGo
	jNGy6QeJxcxc53hBaVRSJZoSpB9DdEV/bF7Zn+hxGI3jEyhtZoATNYrj86pic2dh5MLG/KrXuwe
	Rjer4xHR3VL0XtJrFQ96noVcXpNUOWsQUrrznDuxKYPWwjxNEhT/rigQO4BTaAUEBPpgMV7Uqis
	B2SQasJ61/KaMc/IsDZq7ZBDtR5cdk+82t7c48RIG1ZM=
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr45583301c88.20.1796018285174;
        Sun, 29 Nov 2026 21:58:05 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (123.142.199.104.bc.googleusercontent.com. [104.199.142.123])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm111914927c88.14.2026.11.29.21.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:58:04 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Mon, 30 Nov 2026 13:57:47 +0800
Subject: [PATCH v4] media: mediatek: vcodec: Validate source buffer vaddr
 in buf_prepare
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
Message-Id: <20261130-vcodec-null-va-v4-1-7a488076979f@chromium.org>
X-B4-Tracking: v=1; b=H4sIAFoQDWsC/5WPQQ7CIBBFr2JYSzMMLa2uvIdxUelUMFoMtERje
 ndBF02MG5c/+e/NnycL5C0Ftl09madog3VDCuV6xbRphxNx26XMEFAJgTWP2nWk+TBdLjy2XHc
 A0NCmF1KxBN089fb+Fu4Pnxym45n0mC250Xt35aPx1C5iQAl1pUospKpFAxUXvA+mdTttUt1O1
 8L5U6aNDaPzj/feiPnKX4Y8KcoF+/FRlAklLCsU0ChQ+GWY5/kFIZB7PDYBAAA=
X-Change-ID: 20261127-vcodec-null-va-cd0008e9f136
To: Nicolas Dufresne <nicolas@ndufresne.ca>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

If an OUTPUT buffer has no kernel mapping, vb2_plane_vaddr() returns
NULL. Both the stateful and stateless decoder workers only peek the
source buffer and finish the m2m job without returning it, so the buffer
stays at the head of the ready list and the same job is scheduled again.
In the stateless decoder, the media request is also never completed; in
the stateful decoder, vb2ops_vdec_stateful_buf_queue() also passes the
source address to vdec_if_decode() without a NULL check.

Add a vb2_plane_vaddr() NULL check for OUTPUT buffers in the shared
vb2ops_vdec_buf_prepare() instead, then remove the late checks from both
workers. Unmappable buffers are rejected before entering the queue, and
userspace gets immediate feedback.

Fixes: 590577a4e525 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video Decoder Driver")
Fixes: 7b182b8d9c85 ("media: mediatek: vcodec: Refactor get and put capture buffer flow")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
Changes in v4:
- Return -EINVAL instead of -EFAULT to match the V4L2 spec:
  https://www.kernel.org/doc/html//latest/userspace-api/media/v4l/vidioc-prepare-buf.html#return-value
- Split the OUTPUT check and CAPTURE payload setup into two separate if
  statements using V4L2_TYPE_IS_OUTPUT() and V4L2_TYPE_IS_CAPTURE().
- Link to v3: https://lore.kernel.org/all/20261127-vcodec-null-va-v3-1-e24521086062@chromium.org/

Changes in v3:
- Consolidate into a single patch.
  Validate OUTPUT buffer in shared vb2ops_vdec_buf_prepare() and drop
  the late checks from both workers per suggestion in v2.
- Link to v2: https://lore.kernel.org/all/20261023075642.3671805-1-fshao@chromium.org/

Changes in v2:
- Call media_request_manual_complete() instead of
  mtk_vdec_stateless_cap_to_disp() to avoid dequeuing a capture buffer
  that may be in use by the core workqueue on MediaTek LAT platforms.
- Link to v1: https://lore.kernel.org/all/20261019060825.4163770-1-fshao@chromium.org/
---
 drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c    | 7 ++++++-
 .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c     | 6 ------
 .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c    | 6 ------
 3 files changed, 6 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
index d76e891f784b..45cc73f7bb20 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
@@ -811,7 +811,12 @@ int vb2ops_vdec_buf_prepare(struct vb2_buffer *vb)
 					  i, vb2_plane_size(vb, i), q_data->sizeimage[i]);
 			return -EINVAL;
 		}
-		if (!V4L2_TYPE_IS_OUTPUT(vb->type))
+		if (V4L2_TYPE_IS_OUTPUT(vb->type) && !vb2_plane_vaddr(vb, i)) {
+			mtk_v4l2_vdec_err(ctx, "failed to get vaddr for plane %d", i);
+			return -EINVAL;
+		}
+
+		if (V4L2_TYPE_IS_CAPTURE(vb->type))
 			vb2_set_plane_payload(vb, i, q_data->sizeimage[i]);
 	}
 
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c
index aa9bdee7a96c..fbd5791e78c1 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c
@@ -347,12 +347,6 @@ static void mtk_vdec_worker(struct work_struct *work)
 	buf.va = vb2_plane_vaddr(&src_buf->vb2_buf, 0);
 	buf.dma_addr = vb2_dma_contig_plane_dma_addr(&src_buf->vb2_buf, 0);
 	buf.size = (size_t)src_buf->vb2_buf.planes[0].bytesused;
-	if (!buf.va) {
-		v4l2_m2m_job_finish(dev->m2m_dev_dec, ctx->m2m_ctx);
-		mtk_v4l2_vdec_err(ctx, "[%d] id=%d src_addr is NULL!!", ctx->id,
-				  src_buf->vb2_buf.index);
-		return;
-	}
 	mtk_v4l2_vdec_dbg(3, ctx, "[%d] Bitstream VA=%p DMA=%pad Size=%zx vb=%p",
 			  ctx->id, buf.va, &buf.dma_addr, buf.size, src_buf);
 	dst_buf->vb2_buf.timestamp = src_buf->vb2_buf.timestamp;
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
index ab1894fba0d9..3d5f9e11a49b 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
@@ -342,12 +342,6 @@ static void mtk_vdec_worker(struct work_struct *work)
 	bs_src->va = vb2_plane_vaddr(vb2_src, 0);
 	bs_src->dma_addr = vb2_dma_contig_plane_dma_addr(vb2_src, 0);
 	bs_src->size = (size_t)vb2_src->planes[0].bytesused;
-	if (!bs_src->va) {
-		v4l2_m2m_job_finish(dev->m2m_dev_dec, ctx->m2m_ctx);
-		mtk_v4l2_vdec_err(ctx, "[%d] id=%d source buffer is NULL", ctx->id,
-				  vb2_src->index);
-		return;
-	}
 
 	mtk_v4l2_vdec_dbg(3, ctx, "[%d] Bitstream VA=%p DMA=%pad Size=%zx vb=%p",
 			  ctx->id, bs_src->va, &bs_src->dma_addr, bs_src->size, vb2_src);

---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261127-vcodec-null-va-cd0008e9f136

