Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743347;
	b=wparCWBuEQhEXGRy7dqWoaI0cQ8VFak4KMCKnyFCC0o0HrCahYtMbQIq/Znipl2AZQBh
	 pFA2rlTJZ4eBU0UeM2kYfmzJ9H2zuQRd8YBMxr07JJ8DYciS9gM/KZl/ScOOER8xaFGIz
	 BFWZBQmXOsu1HLEuslooziawyRN7vae6mXkAafxoQOs+081VvqlEIXy5gter+sgJQRvov
	 KaroW9BzE7lY8XtDw2koltuHLNUamxlKq5iX3sKD6Y7rVDRMfthDa9qbEzI00z7FDZIgr
	 4XR/7x81/Bt2EEFeG9ZTYr1yrBZJCzrlP28Pis6KywbkA+XHMrzNTB1dTthsS/1MPxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y6pA1MwIjAdDl1PIjiz662IeQkYz008VW5zq4qiQJB0=;
	b=gXehNugf4oR6Dlydsei7Lns1OwWV6+fn5TuYhs6mwXiFKWKbm3S3VUqcOhEoifi9//iP
	 mSdGMgxZHN3WL4XqMIPfg5Aa50BIUCOVdJ21rUJGq+94m0ZAVZzt07u0lntwgfH7uFy/K
	 DISoH3qmGD3rLM/rVtUdqoCNbt6RqCUmxuDPM9ehxuJyRQNaPs0qEr4kCK8flZKL3kNXW
	 NrBGRqQu/0q2PtZ2SXRCXDwbLnpvhEWOD/J2VZz0YaM8S1NLAmRkk3BlVui7x9NuLBme+
	 w9jGkW08zVOKl6YONLtBysQYFpYwOwtwshtrZbiegb21N7zRHgVAWnMLWJrFLKuc/1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuTzBa8j;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53A6606A69F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D53A6606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuTzBa8j
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so557352b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743346; x=1797348146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6pA1MwIjAdDl1PIjiz662IeQkYz008VW5zq4qiQJB0=;
        b=VuTzBa8jqqrqHbr/p09cn35Z25mydKO7ERp+Fj3E/EhZWATf83rorbYdmt209AYkUB
         HErH0G8kl/oSDu0fcYZnBLZc0jxte2CbaMYoGeGOIyskv5HHmWFDmp3yO8WcR/HIk+Ch
         AA1ZDfDqy4jSqZzZsirxVvTyT4Q8lrT+MboTRk45owA3XIrgX8MgcMddke4f7iExtNS8
         tosN7y8X76HGTs1tad6NvIoOrdWiMXm3palfQKwqKGWdiaQ8ARu0T5WqVp68aYb22p/c
         Q+ccMY6iv8suvmFNOypD+O+6m7v6plyV4b7hP5zoTWl+U5zzgDN/vGHwItVRvFWE8/6O
         7Xlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743346; x=1797348146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6pA1MwIjAdDl1PIjiz662IeQkYz008VW5zq4qiQJB0=;
        b=LeNBejVumFxPa97xZundYn4nHoh45jfQUGSkCzENPnc7w18TkO06gJq/WO7dRjgYhM
         iMnpL6+vgHnHjFsFg7rBBPoUSVWaBv7F13VoNrnl0L+IIkgW1rzuotZiOrD8wobMdRb/
         w5Uoq/w9WHzArruGrYqU5jadsLSji5SKOzL1yj7OKGmPKtuWVtFpz4t4gBOz3QKPaPta
         dmGaKeR/JSLZmFRwOehCM47oNKNL64mJbm7BLDX+VdFiOvpAmU8FVDSj2Vwi4l2SlyUY
         UfnsbjfJW4I9rhiWTfEef9y/WbrfWt5cOA23uQBIdZ2NOsS6Mxudev+4sNs24oKsa0ig
         dsAA==
X-Forwarded-Encrypted: i=1; AL+hErEgzgxvn/KzfG0T8x+CbMvs3RaO3i9Yo9CZBfzDrJHW5TmITgUbhGQsrvmXRotjT9Uz4yLQAxptqklabOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdPPCIPy3XdjmCLKhhEy82CiQYYY6w9pIF+cTNHdvwUlJbsdjb
	O02pQxPkLoePKaEnwuNdsmR9LbFZN7mCiEO4aQB6kNuxFMI6xrmy1CYT
X-Gm-Gg: AZFdTZc6d3Zi8Fx9VD2K1zMrmpQa7e83cKlTE5CVxe4sFL5mD0N9tm8VyJZIMz7YB8V
	EHIXMoRjsD2DaGS0P9kJoGajT4i7GgXzHJiKsJI4VnRpAaaYqxLXe4rb5KAzLVbQlsUMXZRPmIJ
	7ffmZKyv3jzM8cWhJnBHH/BLBUbRrpVSNkTKglMASVEvqDKKD0g3FJo/35SlnEMhZ4nQVJOni+J
	NJgv9wif3ek1Ra52PUk9d5mcxYvsQcBqAS2Q6zN0jSwHnzhmDe5NLrBMZozmqLtBYPatHy8ue0a
	gY4snkmS8GGRm+LX0AZ4yFypFWVFoCTEz/yNzH6SMn+5/G4IycuqXFjEh58xzRYhm2uS5yJe28v
	7dTH40BbRy0Wi5r4yCfp7+8G11+DOOmKJxGkqYstYZdKVL9KhGj73ZhI0bQBDW2kDcQRXSAl5ak
	l7xr8fUIBJ9c7yOrcH8C4Ay3Y2ZDtcaC9CDV4YQu0JSu2aEPHc4N6AjeWMiY4n2QP1x9pEw7d1D
	HWIRZtSbm8znwcG+BWHI947saT19iLzj04iGR1wi5aplCyuqCEOwUNN+u6GSsbBnSSJX8HUW28c
	wWrky2sWEB2ySkID4yBsiW7vdAm03nC7GDUW23EjFZKM6EK4o/Hl
X-Received: by 2002:a17:90b:586f:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b5e06e30e3mr13443036a91.55.1796743346069;
        Tue, 08 Dec 2026 07:22:26 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:25 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 19/30] dmaengine: xgene-dma: wire descriptor cleanup to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:36 -0800
Message-ID: <9c85b38708398205d29e957e007b56cd2168da3a.1796741956.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/xgene-dma.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/xgene-dma.c b/drivers/dma/xgene-dma.c
index 8d1c58ca0d48f..36224e5893738 100644
--- a/drivers/dma/xgene-dma.c
+++ b/drivers/dma/xgene-dma.c
@@ -260,7 +260,6 @@ struct xgene_dma_desc_sw {
  *	These descriptors have already had their cleanup actions run. They
  *	are waiting for the ACK bit to be set by the async tx API.
  * @desc_pool: descriptor pool for DMA operations
- * @tasklet: bottom half where all completed descriptors cleans
  * @tx_ring: transmit ring descriptor that we use to prepare actual
  *	descriptors for further executions
  * @rx_ring: receive ring descriptor that we use to get completed DMA
@@ -280,7 +279,6 @@ struct xgene_dma_chan {
 	struct list_head ld_running;
 	struct list_head ld_completed;
 	struct dma_pool *desc_pool;
-	struct tasklet_struct tasklet;
 	struct xgene_dma_ring tx_ring;
 	struct xgene_dma_ring rx_ring;
 };
@@ -975,9 +973,10 @@ static enum dma_status xgene_dma_tx_status(struct dma_chan *dchan,
 	return dma_cookie_status(dchan, cookie, txstate);
 }
 
-static void xgene_dma_tasklet_cb(struct tasklet_struct *t)
+static void xgene_dma_tasklet_cb(struct dma_chan *c)
 {
-	struct xgene_dma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct xgene_dma_chan *chan = container_of(c, struct xgene_dma_chan,
+						   dma_chan);
 
 	/* Run all cleanup for descriptors which have been completed */
 	xgene_dma_cleanup_descriptors(chan);
@@ -999,11 +998,11 @@ static irqreturn_t xgene_dma_chan_ring_isr(int irq, void *id)
 	disable_irq_nosync(chan->rx_irq);
 
 	/*
-	 * Schedule the tasklet to handle all cleanup of the current
+	 * Schedule the bottom half to handle all cleanup of the current
 	 * transaction. It will start a new transaction if there is
 	 * one pending.
 	 */
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->dma_chan);
 
 	return IRQ_HANDLED;
 }
@@ -1539,7 +1538,7 @@ static int xgene_dma_async_register(struct xgene_dma *pdma, int id)
 	INIT_LIST_HEAD(&chan->ld_pending);
 	INIT_LIST_HEAD(&chan->ld_running);
 	INIT_LIST_HEAD(&chan->ld_completed);
-	tasklet_setup(&chan->tasklet, xgene_dma_tasklet_cb);
+	dmaengine_init_bh(&chan->dma_chan, xgene_dma_tasklet_cb);
 
 	chan->pending = 0;
 	chan->desc_pool = NULL;
@@ -1556,7 +1555,7 @@ static int xgene_dma_async_register(struct xgene_dma *pdma, int id)
 	ret = dma_async_device_register(dma_dev);
 	if (ret) {
 		chan_err(chan, "Failed to register async device %d", ret);
-		tasklet_kill(&chan->tasklet);
+		dmaengine_kill_bh(&chan->dma_chan);
 
 		return ret;
 	}
@@ -1579,7 +1578,7 @@ static int xgene_dma_init_async(struct xgene_dma *pdma)
 		if (ret) {
 			for (j = 0; j < i; j++) {
 				dma_async_device_unregister(&pdma->dma_dev[j]);
-				tasklet_kill(&pdma->chan[j].tasklet);
+				dmaengine_kill_bh(&pdma->chan[j].dma_chan);
 			}
 
 			return ret;
@@ -1790,7 +1789,7 @@ static void xgene_dma_remove(struct platform_device *pdev)
 
 	for (i = 0; i < XGENE_DMA_MAX_CHANNEL; i++) {
 		chan = &pdma->chan[i];
-		tasklet_kill(&chan->tasklet);
+		dmaengine_kill_bh(&chan->dma_chan);
 		xgene_dma_delete_chan_rings(chan);
 	}
 
-- 
2.43.0

