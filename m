Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743377;
	b=mYUj7y8P5HP7mH7jG9dgtQVOZ9GW2DrQnRH8GJFvHA91+hDfPcqc9DvNdez04GxyXwEd
	 sTJ+Z7I83oszYduLlQ/axs1nv/DUlQxwoV961A8NSyS2j74CCkSAsniVL1rQu3MfhsbgO
	 bvRMCGAr8YJa6zv+Uuv9bvHJFVOOTg9Z2ldvre1lfhXQHyI3BLyO0lqZZMj/Y0c38VMtx
	 lfEl5X7/GzU372meifj/O6YOeV030CMerqwO7mridLgYwMcxrz88LYixX4DIEu1vQ1vmz
	 3r0WcbcWXPDntZbcrkCIs0M8486wXt0v7NpTLz5Y2MMNCDgSA8jJkVKP5UnBVPsjynQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mV9kbe7hbe42+tMNS93O+Nyy8sxE6ZJN2AJpFwlm0Iw=;
	b=JJ5kIyI72282n784yYD8D9nBxA4IEYQNnbBTXTisHFCk/0vzIPt1NcvogT8n7vH4LN68
	 cSQjG9Jn26UlBU+C8GaapTgCr4Tatf5l5MV1YI6qL8wQDeFPJRawmQaVZoL/CtwktSpQr
	 +TuNM0Vx/RZTPw5APc9TmZSDDwUOGpu9ArA/gC2rXAvUq+6oiY2SxV7j9b+ntBuoQoBNR
	 wNVLC261P5JR6oX3tTgnqUiVvC870Vt6ruO/tINOllU7E31bjfNfBYudoy4mxcmjUapX8
	 CmBvlKIeQ5+ED0b2Rq6XLGOQHo+IiFctIbAkiBC16ETXr+3swF4m3d2fFnbh88/92SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ3YCXcl;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EE3606A6B8
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EE3606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ3YCXcl
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0213202fdso6286855ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743376; x=1797348176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mV9kbe7hbe42+tMNS93O+Nyy8sxE6ZJN2AJpFwlm0Iw=;
        b=HQ3YCXcllmKlg3HHKCXHnQIREjqTTriYwLnS4cndQwP9qOus4U6ML0t10rzeVX189e
         6VTYNktaREQ+y9T+eGyqmzBZAH3rQjVJgYVBxeUfv14/yiFLkGWVQ39VSYgIaTNBSzSZ
         9V3QMxkkz3J0ntaHLHURfuv03KY8vN3h9qG3cOn3VczspL18G9Qxz98iy+puqccW2TLl
         Meg241MYjDvme8YPUUh8C60faInJDHfEfxMJ8xpWjvFHeSExkt/XmNR4ECIo0FmBest5
         45je2tLtNEjE0tpG3yZewgsAlyk/5JhuUtasdC5WOPQKnphT9bOOTwc4LubLZ25eIbbA
         GJoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743376; x=1797348176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mV9kbe7hbe42+tMNS93O+Nyy8sxE6ZJN2AJpFwlm0Iw=;
        b=S4AvyJeIk/D5UDHKXID0zyig5+LU9V+at90Y8DZYrX7hasSz04DNOvA3xcLpKvclfZ
         eL454P0nwLM90YOmUukbyfsQOfnTSmGSAhbSZNryDzjQW9sNhkfeyAX2q2Z05Fpljca8
         /roD53sfbpI7AS3sG5WlvLURliagsQQIk4DvEb4TbWh+ZmSNxsANfq/qzgGCRb5FKSrZ
         YMdLXKSw3jUw/JcdcJoQKckZSidOsz47f/r+L8lAZUO6m4gHHKbj3puwdfXxx52/9hAB
         MYuGWS6XlmcHVQGuk0srkJWpGZ8dqp1o+2yfHBgl34i7+LBdo+XFs6lfJrHTJwC9VL4e
         Elbw==
X-Forwarded-Encrypted: i=1; AL+hErHzlp8dznWto5pNsZreOu8qiQQ9Tc3R07Nf3TWMvn1eSI36TFJ1Gf10kiffm+l99s6061NVFgmAu8h2zys=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt5iRNuTsWDiWHzbO8swEjgDU39J+D2Wl0RLKYcR3ZfIpQEzWa
	zsmOP3vCTlKkTkT5n6d75mGdj5sua0qQwe1nsO/ZwvGwSqdcwwxK2LPe
X-Gm-Gg: AZFdTZfSCDR3ehjX0CgGE4oevLAeHm5+0ZbtRSUKi2zuIu6tGItgAfkZVT9Vl6YvQSX
	fYFQwWYEFsCbtEzAXAbqanZyrZwNKRK7qCtq/EMyV5INx2Plg5J7WmwrJOZNIRZ9oZ5ujm/kzoL
	ahWi0qAiRGPnisfZikEFq7ViuOBC+wiIHORCGP8Wuj2Gsu8+ALRs1PcCVQRgMwhh1k/ojJUj6B3
	8nSGLOLC9iLr5Zlqr5nbkx7zuFctHm2wiHhPKxc+08YGE6g6ldr5tmzlMIxFsRmJ4HvX5D9KGTE
	VIS8yEFzPTYWNBk5yiVW+cjvN645tiw0bSLE2m3csJ/GjVwhI8hL8NjFz40N+V4sMnwKTCNvFVw
	If91fOuj5hjaySS83jcg8TvxFvMZngJ0aATBVcHeLKI1WVu6dOlAZ9Rc70a0CiFjwEwvciQzFp3
	WiAJ7Lt7dZCp9Zp9y9RG+OFK77s9Oh6JdhyLh1LMV86R3sseUG6nigIVf2BirWitJZhERiC+7VP
	mpuB6DPrn31sKCJ18/gTZr48E1x673weVhHEPC/ohtG/jBEthkKvVxz5gcwJXPqj3+N7kSA6OSI
	hu7atKfl4awHtexzDmtVBhqDRzbt6b2Mig67ZqsO8DYmHMNjyp8FFA==
X-Received: by 2002:a17:90b:4ece:b0:3ab:9c73:12e with SMTP id 98e67ed59e1d1-3b5e05678camr13007366a91.6.1796743375795;
        Tue, 08 Dec 2026 07:22:55 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:55 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Miaoqian Lin <linmq006@gmail.com>,
	Aniket Randive <aniket.randive@oss.qualcomm.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	Vsevolod Nevorotov <sevanevorotov29@gmail.com>,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v5 29/30] dmaengine: qcom-gpi: defer callbacks via vchan
Date: Tue,  8 Dec 2026 07:19:46 -0800
Message-ID: <f3b6a62918a0ceebf29ac0fb33ed2356134407c4.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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

Complete descriptors through virt-dma instead of invoking callbacks
directly from event processing. This preserves the transfer result for
the shared vchan BH, which invokes the callback and frees the
descriptor.

Because callbacks are now deferred, synchronize the vchan before the
channel ring is freed in gpi_free_chan_resources(), so a late callback
cannot observe a torn-down ring, and provide a device_synchronize()
callback so dmaengine_terminate_sync() waits for pending callbacks.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/qcom/gpi.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
index 665d8a0bbaf89..196c1971e5634 100644
--- a/drivers/dma/qcom/gpi.c
+++ b/drivers/dma/qcom/gpi.c
@@ -981,8 +981,12 @@ static void gpi_process_imed_data_event(struct gchan *gchan,
 		result.result = DMA_TRANS_NOERROR;
 	result.residue = gpi_desc->len - imed_event->length;
 
-	dma_cookie_complete(&vd->tx);
-	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
+	spin_lock_irqsave(&gchan->vc.lock, flags);
+	list_del(&vd->node);
+	vd->tx_result = result;
+	vchan_cookie_complete(vd);
+	spin_unlock_irqrestore(&gchan->vc.lock, flags);
+	return;
 
 gpi_free_desc:
 	spin_lock_irqsave(&gchan->vc.lock, flags);
@@ -1067,8 +1071,12 @@ static void gpi_process_xfer_compl_event(struct gchan *gchan,
 	result.residue = gpi_desc->len - compl_event->length;
 	dev_dbg(gpii->gpi_dev->dev, "Residue %d\n", result.residue);
 
-	dma_cookie_complete(&vd->tx);
-	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
+	spin_lock_irqsave(&gchan->vc.lock, flags);
+	list_del(&vd->node);
+	vd->tx_result = result;
+	vchan_cookie_complete(vd);
+	spin_unlock_irqrestore(&gchan->vc.lock, flags);
+	return;
 
 gpi_free_desc:
 	spin_lock_irqsave(&gchan->vc.lock, flags);
@@ -1992,6 +2000,13 @@ static int gpi_ch_init(struct gchan *gchan)
 }
 
 /* release all channel resources */
+static void gpi_synchronize(struct dma_chan *chan)
+{
+	struct gchan *gchan = to_gchan(chan);
+
+	vchan_synchronize(&gchan->vc);
+}
+
 static void gpi_free_chan_resources(struct dma_chan *chan)
 {
 	struct gchan *gchan = to_gchan(chan);
@@ -2019,6 +2034,9 @@ static void gpi_free_chan_resources(struct dma_chan *chan)
 		gpi_reset_chan(gchan, GPI_CH_CMD_DE_ALLOC);
 	}
 
+	/* drain deferred completions before the ring goes away */
+	vchan_synchronize(&gchan->vc);
+
 	/* free all allocated memory */
 	gpi_free_ring(&gchan->ch_ring, gpii);
 	vchan_free_chan_resources(&gchan->vc);
@@ -2288,6 +2306,7 @@ static int gpi_probe(struct platform_device *pdev)
 	gpi_dev->dma_device.device_prep_slave_sg = gpi_prep_slave_sg;
 	gpi_dev->dma_device.device_config = gpi_peripheral_config;
 	gpi_dev->dma_device.device_terminate_all = gpi_terminate_all;
+	gpi_dev->dma_device.device_synchronize = gpi_synchronize;
 	gpi_dev->dma_device.dev = gpi_dev->dev;
 	gpi_dev->dma_device.device_pause = gpi_pause;
 	gpi_dev->dma_device.device_resume = gpi_resume;
-- 
2.43.0

