Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556792;
	b=Ijd9K55pv26Tzae5LnaqtYTp51w4K0M0PBtZv/Ql1Qnybiw1VmLpwCx8sioERcYiWtZw
	 O8rUPuAKooHXWe1C6LM9uHB1NPi+V9N0UMM5KNChYr3MrIZzJ7v5NYNZUzAz2fi2M2OJm
	 D3HzqAmEvnxsHpskUeKwMoo5Flhzvo4JifZdjjT/v/CkN6xglcEHuHO+yLzGC+bvGNttM
	 I33iYK3dF1CDQMA5tO+WO6D2T6JKpRTU33alv552umy8JujAsS8zV/BzfTNjhBjKai6jJ
	 XFAKM1BhpMcki+3B8tGJXsmwKVUKKLy68ddoKCC+p+pdbmADRUDfOfcxJ0BPyNqK9Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uJ6ihkOo8hSrA5cpejOy/aBLrBis0XaRSVTTewECu18=;
	b=FKjM3+KzIVI/UCMLbN4g1EI6xj+ne7ltSUj6tA6qi5cwsJt/SlyJbjFEUAb8ztPHc+Z/
	 4wY8jcj+p3EWUou1hQGm0QsW7Yj70UqJnaAAglgIitlqD5wX6CDmj4VKzR6u4P26clgpq
	 PqE/t1szEyXl5om0AOCYzjEMpGeJ3AK+oPLNJETmc1Nnc+8DtYzHD4w++NvseGOWUmMzw
	 KeNMcNQv4+wQnc1KN7K6H0tGw5AFS8T+uOZj7Ys8Jymsz8m+RLcmj6Ib0jSDYJcWceJUF
	 sDM50CKdJjulPknNdYJ5LhnxjBYKeumyPxriOToW15ITJrPxfmQ5gwrcbSrdPXqtG5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pSpncB/B";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6680D606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6680D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSpncB/B
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso3883143a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556792; x=1799161592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJ6ihkOo8hSrA5cpejOy/aBLrBis0XaRSVTTewECu18=;
        b=pSpncB/Bm2/OQc8u3rrsCwkVShxzWfMMufTw0MtIhDcL4Vs8QefVvgbUeyAUN6j248
         2lIfInN/Z35nn5fS/YPuTpOFa9Pb31tuN8KCVPAhene2RbRS2Pix0QbkAidnWPJWAc92
         e9jKMDjXs9jXEJNOlKn3iNSab6V8YXd26y1J7N1aebVZTtu5cqiPfuEAyctM2eKixu4C
         TmjCTwBkg1lYuyQjJtPbWexnIBefVCBsCFHpmVnnlLqWECkLQDfl1LLjoSRWoFsLolMr
         crDPaM/a5DftOeBHKQCEWgZjMz2DgcpBoux9Ha/h0krcITGk/BK1lRNI19TnpfSOX0t9
         ECAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556792; x=1799161592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uJ6ihkOo8hSrA5cpejOy/aBLrBis0XaRSVTTewECu18=;
        b=aCxBz4i6BPBEm5hh++Ngqu2oYx1NQjTMHSaMTUcu02Jez7Dktf4tu8hnNdF0lhRogA
         A7X1x+Fag5JCuN54gQCRGyFVKnPLhBGwQ+p5VvePhQ0v0oJ+QTAaZlTY+fDHgjSL90Zm
         4isT1OsWvgUC70HvmwjYWbJjm5fU5Nko3YRzcJEC3mfsdJYCU0Bepy3D2nQH7lgQrIoq
         zP5a0wSIBn7+TkjjITNFKVZMGjE9jdTn/HN5VvE0EGIBadj7V6KN7e2xjbp15+IKnrsO
         jfUfK1XiLfZm6yASiZQ4tGVn32uzioYLUJj34MYpG3CAVM7fDflnswfEnBQ4NjwvNony
         nINw==
X-Forwarded-Encrypted: i=1; AL+hErHKVprmES4/+jXMyMgK3zPE85mzCzKbJjKXOui233RRWklkP/PsDx39c2Go3tYsLWcY0N0G/4It2apr5zM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ7pczQbtKI6216cUiLU+1/7B/7ncGR97xjITzbY2ZZT7yD9ap
	MRX27BtCGk/FNxIGDphELoBseixc1Q7tG1K+xrWyBvdpdbcusOKnE8Rw
X-Gm-Gg: AZFdTZcP1CEFtfRf4NtBlL3RPnBxCmrZ0Gavi0PdAUZ6UgvkoN08tThX0Vr5SXB+O8E
	mtv9hk5fk3H/eMa7bEd2f8vOXy4mh4f076PDbuwi4u1125NEysqk5qniVDfv9+Ux6G2zMTavenY
	0LP6mAqsPRNwIqXi+t5ybzVc2weGiyQ29zyd1MONzptHviewEumWkHMrwdvP7U6HAlOHVVBvS/m
	mxNtweTyfoKE+wSRbWrHJUXbRNlech5cTKjBpB3vkBSJ4Wc5O9AkEPE7kwzv2LehgcZ4vknn1Hb
	emC9RDdooPCW7m4xqysSKgH38ZAT5iBN1EiUpkZuoJfUpnDViN8L/lJH6QdtlfPEF6svXdbG2rG
	7kc59WhwB9pOg4kEwQvRQrTCkv8/sP8po8YEOYitsq9OEk99MSFH8iw0U2RlxDFp2OahBbZYX3h
	But0qD6Odm1xAr4sRSrmmYmXQIOFWYj+Mr0Mc/tOg87U1RVvfRVQK8uAa4ZrMWKAGyMl1c5BXBa
	/SWIrxGzQpwy9lUpV6LwnuoE2LCXlnz1mwJpTXYxhNO1ERwGDA/x35hC9XnXN0G8hXV0u5AlZil
	2m070RmyciTvYAlK4iQXhhoqnC/OjW1UXVguKGCjbDjNbDwwC0HZR8HLQI/ziPkMBRU+U4yewg=
	=
X-Received: by 2002:a17:90b:53c8:b0:3bb:da18:3a3 with SMTP id 98e67ed59e1d1-3bbda181159mr17378473a91.49.1798556791876;
        Tue, 29 Dec 2026 07:06:31 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:31 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 24/29] dmaengine: txx9dmac: route callbacks via channel BH
Date: Tue, 29 Dec 2026 07:03:56 -0800
Message-ID: <0cea0628238087f0e56715289f1da0991c128303.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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

Use the per-channel BH helpers for descriptor completion handling on
channels that own an interrupt line. The channel interrupt schedules the
BH, which scans the descriptors and re-enables the interrupt, exactly as
the per-channel tasklet did.

Channels served by the shared controller interrupt do not initialize a
channel BH, so the controller tasklet keeps scanning their descriptors
directly, as before. Routing that path through a BH that was never set
up would trip the WARN_ON() in dmaengine_schedule_bh() and stall the
channel.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/txx9dmac.c | 10 +++++-----
 drivers/dma/txx9dmac.h |  1 -
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/txx9dmac.c b/drivers/dma/txx9dmac.c
index ecfaa6a765167..bbcc4a767a648 100644
--- a/drivers/dma/txx9dmac.c
+++ b/drivers/dma/txx9dmac.c
@@ -596,13 +596,13 @@ static void txx9dmac_scan_descriptors(struct txx9dmac_chan *dc)
 	}
 }
 
-static void txx9dmac_chan_tasklet(struct tasklet_struct *t)
+static void txx9dmac_chan_tasklet(struct dma_chan *chan)
 {
 	int irq;
 	u32 csr;
 	struct txx9dmac_chan *dc;
 
-	dc = from_tasklet(dc, t, tasklet);
+	dc = container_of(chan, struct txx9dmac_chan, chan);
 	csr = channel_readl(dc, CSR);
 	dev_vdbg(dmaengine_chan_dev(&dc->chan), "tasklet: status=%x\n", csr);
 
@@ -623,7 +623,7 @@ static irqreturn_t txx9dmac_chan_interrupt(int irq, void *dev_id)
 	dev_vdbg(dmaengine_chan_dev(&dc->chan), "interrupt: status=%#x\n",
 			channel_readl(dc, CSR));
 
-	tasklet_schedule(&dc->tasklet);
+	dmaengine_schedule_bh(&dc->chan);
 	/*
 	 * Just disable the interrupts. We'll turn them back on in the
 	 * softirq handler.
@@ -1108,7 +1108,7 @@ static int __init txx9dmac_chan_probe(struct platform_device *pdev)
 		irq = platform_get_irq(pdev, 0);
 		if (irq < 0)
 			return irq;
-		tasklet_setup(&dc->tasklet, txx9dmac_chan_tasklet);
+		dmaengine_init_bh(&dc->chan, txx9dmac_chan_tasklet);
 		dc->irq = irq;
 		err = devm_request_irq(&pdev->dev, dc->irq,
 			txx9dmac_chan_interrupt, 0, dev_name(&pdev->dev), dc);
@@ -1154,7 +1154,7 @@ static void txx9dmac_chan_remove(struct platform_device *pdev)
 	dma_async_device_unregister(&dc->dma);
 	if (dc->irq >= 0) {
 		devm_free_irq(&pdev->dev, dc->irq, dc);
-		tasklet_kill(&dc->tasklet);
+		dmaengine_kill_bh(&dc->chan);
 	}
 	dc->ddev->chan[pdev->id % TXX9_DMA_MAX_NR_CHANNELS] = NULL;
 }
diff --git a/drivers/dma/txx9dmac.h b/drivers/dma/txx9dmac.h
index aa53eafb15195..f2abedb73d493 100644
--- a/drivers/dma/txx9dmac.h
+++ b/drivers/dma/txx9dmac.h
@@ -162,7 +162,6 @@ struct txx9dmac_chan {
 	struct dma_device	dma;
 	struct txx9dmac_dev	*ddev;
 	void __iomem		*ch_regs;
-	struct tasklet_struct	tasklet;
 	int			irq;
 	u32			ccr;
 
-- 
2.43.0

