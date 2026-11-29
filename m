Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.84.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974420;
	b=s6gUOVXy3W+d5UyJzLDqBTC0RDmhOZETU125wXrNse/FeUkcpgXUpJwtR/J+DEH7+470
	 uR6u1SMiSlNmVePQcpOcrZ0QXcuQDuwvG9kCIMkN9ie69C6AS/G4CZT39si7TWvBfg2Yb
	 CXITozqV6eccVswtve2A6fHcYa/j+37TbRXlMd/YzfWJCP+1Nn/XSh8d1ck3RFp8ZE3j4
	 oRdOCN94fhnAEtRMgr25hMBKhb9hgUaye3k+Z5gSI4tpFPzASO0uC8EJEbKJ9MXXZsCs/
	 aL7SdH7bOSIVD4o3eXFLoQV2nMwsR7Czye0sTenbj0PIKAHdmSb58PE+0v+UruzakTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974420;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UyGW1I3gzsJj5fEx2YZsQoDWyL0AAFMHDGx3nzUQMIU=;
	b=z0BJxPN76ocgeAKS/lRQNkyRSVbiS8qzc1v5dSzu8q4VByePK32UUZcKP5loXmXI9WxO
	 ozrh7wP75v41zjCjeROn6C9tx+6fvHi0JD7BtOUq2O+5bA7RtMlfI3G07ZRszL0u97OcH
	 N7k76noo4ocgLGK0whNLzDSn/ZP4hXfLTU96D/88UbQq5wVmKVsHVGlHyRFRHkaY/juTm
	 u0O9GNAyJHJtRN2OVsOZHONG3lwPiXUtydi/9Fos739cilZOK+4JDf/QbYEwLkFi5f5LM
	 NCPTRTe1EPVSieXF3TrQPjfQMnXHBP0RDEqyAvjIT++QLdBkeP+v31brstl9pwXB7Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fkr.dev;
	spf=pass smtp.mailfrom=em1020969.fkr.dev;
	dkim=pass header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=s1020969 header.b=AtKWYu92;
	dkim=pass header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=default header.b="SCh2/Qvu";
	arc=none smtp.remote-ip=158.120.84.197
Received: from e3i197.smtp2go.com (e3i197.smtp2go.com [158.120.84.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191AA606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 191AA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fkr.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1020969.fkr.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=s1020969 header.b=AtKWYu92;
	dkim=pass (2048-bit key) header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=default header.b=SCh2/Qvu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fkr.dev;
 i=@fkr.dev; q=dns/txt; s=s1020969; t=1795974417; h=from : subject : to
 : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=UyGW1I3gzsJj5fEx2YZsQoDWyL0AAFMHDGx3nzUQMIU=;
 b=AtKWYu92CERMOECkVOPi05+cOrONB/IfpvWOc1cH+DEsecNtqksYA+E12WxuSiBmNS3it
 9d/EvhXEYMuc77GmGtVLdTZjQ5xwillpNo9m97yucBwWKyOhe2HWRHfHmazLRFFm2I3Wo5q
 h0kH01C5RUG09GfVrGvPrGTs30caD97hTjROaCyiCoOhjlOGyM4//JzOuLFEofBFN1qHa4S
 yBSq9iGItaOdqYwf5JRgy47CfjghN8ZJF9zQWcJJPWDutL5Jj6IJvNwGMHqhleBFkuzJouq
 A8hPE5SyPBz1sXI2sI17bJ5zzJGej8VV9R7fNzo/Sb1Xa2V8IrAVTScOFkSw==
Received: from [10.244.246.9] (helo=fkr.dev)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.1)
	(envelope-from <florian.krischer@fkr.dev>)
	id 1xXizG-AIkwcC8uEkl-IxHW;
	Sun, 29 Nov 2026 17:46:54 +0000
DKIM-Signature: a=rsa-sha256; bh=UyGW1I3gzsJj5fEx2YZsQoDWyL0AAFMHDGx3nzUQMIU=; c=relaxed/relaxed; d=fkr.dev;
 h=Subject:Subject:Sender:To:To:Cc:Cc:From:From:Date:Date:MIME-Version:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Reply-To:In-Reply-To:In-Reply-To:Message-Id:Message-Id:References:References:Autocrypt:Openpgp;
 i=@fkr.dev; s=default; t=1795974413; v=1; x=1796406413;
 b=SCh2/QvutfDJQiCFC80yJRNoO7c1RJKMhdEXWJt4ETkOedSeX0o+r3IWPpSJQORD6aHMIVoX
 kTp3I+SsF6b0DLBFaX6T5yahgaQCJ7qTkIfTvumAOTMeUDuRCFgOSvRbTxXCSpF249mXLx001If
 LwXk0xxnTEkCaqIdMgxyDtZnudToYkOJ+Py1RhjZCZc00jT5uwvEZ0Cp2+g81g9OASEDx5yMLh2
 pz27mq6JeFym3iHbigrRRbtncdSEEMdMy1NCjJpFeUZT/wh/GOJyRbCYvyFt3uHhihHBWM7aiZM
 zc5oMhgfaJo7QKSqgKQruV/FyMqme+ebsLzW3dOlZUf2A==
Received: by fkr.dev (envelope-sender <florian.krischer@fkr.dev>) with
 ESMTPS id e38ad2b9; Sun, 29 Nov 2026 17:46:53 +0000
X-Mailer: git-send-email 2.56.1
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1020969m:1020969amTSgpp:1020969sS3qD5cokz
X-smtpcorp-track: -Z-RhN3qfu2n.oG5jBq78mMkl.cwW0jQBwzd5
From: Florian Krischer <florian.krischer@fkr.dev>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] media: tegra-vde: map capture planes bidirectionally
Date: Sun, 29 Nov 2026 18:46:51 +0100
Message-ID: <20261129174651.4117938-2-florian.krischer@fkr.dev>
In-Reply-To: <20261129174651.4117938-1-florian.krischer@fkr.dev>
References: <20261129174651.4117938-1-florian.krischer@fkr.dev>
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

The decoder writes pictures into CAPTURE buffers and reads those
pictures again when they are used as H.264 references. The CAPTURE
queue and the driver's DMA-BUF import path currently describe the
planes as device-write-only.

Mark the CAPTURE queue bidirectional and use the direction set by
videobuf2 for the driver's DMA-BUF imports. This keeps both mapping
paths in sync and preserves the OUTPUT direction. Leave allocation
attributes and auxiliary buffers unchanged.

Signed-off-by: Florian Krischer <florian.krischer@fkr.dev>
---
Build-tested for ARM with W=1 on media-committers/next with the
separately submitted mutex fix applied.
On an ASUS SL101 running v7.4-rc4 with the mutex fix, both the
baseline and the two-patch RFC completed three 60-frame H.264
decodes (4 I-frames, 56 P-frames) with identical I420 hashes.
Ioctl tracing confirmed MMAP CAPTURE on both kernels. Neither
run logged a new VDE warning. DMA-BUF import and cross-direction
reuse remain untested.

Does this scope make sense for CAPTURE planes? I would also welcome
feedback on cache-maintenance costs on noncoherent systems.

Thanks for taking a look.

 drivers/media/platform/nvidia/tegra-vde/v4l2.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -151,7 +151,6 @@
 	struct tegra_ctx *ctx = vb2_get_drv_priv(vq);
 	struct tegra_m2m_buffer *tb = vb_to_tegra_buf(vb);
 	struct tegra_vde *vde = ctx->vde;
-	enum dma_data_direction dma_dir;
 	struct sg_table *sgt;
 	unsigned int i;
 	int err;
@@ -167,17 +166,12 @@
 			return err;
 	}
 
-	if (V4L2_TYPE_IS_OUTPUT(vq->type))
-		dma_dir = DMA_TO_DEVICE;
-	else
-		dma_dir = DMA_FROM_DEVICE;
-
 	for (i = 0; i < vb->num_planes; i++) {
 		if (vq->memory == VB2_MEMORY_DMABUF) {
 			get_dma_buf(vb->planes[i].dbuf);
 
 			err = tegra_vde_dmabuf_cache_map(vde, vb->planes[i].dbuf,
-							 dma_dir, &tb->a[i],
+							 vq->dma_dir, &tb->a[i],
 							 &tb->dma_base[i]);
 			if (err) {
 				dma_buf_put(vb->planes[i].dbuf);
@@ -386,6 +380,8 @@
 	dst_vq->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 	dst_vq->io_modes = VB2_DMABUF | VB2_MMAP;
 	dst_vq->lock = &vde->v4l2_lock;
+	/* VDE reads decoded pictures back as references. */
+	dst_vq->bidirectional = true;
 	dst_vq->dma_attrs = dma_attrs;
 	dst_vq->mem_ops = mem_ops;
 	dst_vq->ops = &tegra_qops;

base-commit: fb8b2c10a588f1384b98280b1c32307da9db4747
