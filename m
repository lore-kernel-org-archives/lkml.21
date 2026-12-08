Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743361;
	b=fKEnfX5UA2fU5WT2edeiYjbq3Rg/ILDyw5aDkPqRP78MRcxxc83e95OlNOmzS4aop5wv
	 nNtDrqiZWxKGYR1NNFoKZdd2TrDP8vPBXdR2I8RME31nXezoVKcACV1fB8Wbdb9gwdYFc
	 f4Wqf30TfL0nSX52UPgsXpbrA4NvyHdjPJAjU5s6FroQj0qLIfHmZNd29aAvSMuCEQ14P
	 AjMc4yevHQyej0adotgZRjmSq5bElu9DzycpVJ7nf0CigpMwfHTssLr9ANc47aU5w55D8
	 xB5p/U0WlVf20vh5SYRyzEivoAtIAKYyUV3R/Dnru8YgDpF+R31tAWOYCIiuH9fh6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FxtLarD16vZv1nE2j2eAZRkmlSyCJmU27DVOXIerUIY=;
	b=qy/nIYuYIOidTHY9arFfIGWnjDwC9MezpIQ5wqIHNlKwufO1uGMRuVbiD5ICPh87QH+e
	 SorYClwgSV9UGQpmsMe5PGy4dJ33W4ZjgBrahKuE3W7ci9qmPr9/+l5LMHdKxCuoasO8M
	 EaCyap3JhQEcLfg+OgAUKWYry98t+P1mQUfjFUsF+skEzn3YUXQi96Gjmp+6Eu6m4JHwj
	 iHa7yk0jQZqvkFrm44SrM2q1GFSqEtuCsicNhrzsGd2nsJ7U8owz94HgJdNc2pRjyHx52
	 Vvih31Er5gxqsoqEKQaYsXovabk9e4eZ2Fgt9ULElY5PzdHLtwD5VUneQ4zdX8jE0+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5RDZzs4;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF9160A2604
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF9160A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5RDZzs4
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2650784b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743361; x=1797348161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxtLarD16vZv1nE2j2eAZRkmlSyCJmU27DVOXIerUIY=;
        b=n5RDZzs4z9oVPr18rKWdMfH450Do2NmJ/923p3PKteTGfPHJ6chd4bbnBkd6dn7VUc
         /2XejnFdwe1/S09seAbq0MbaeiTwI3yy9iBXrijC3IgXY0rnVCl9z/aPMaj+TNddZuUG
         chm4gvyAStt10ZwTeqnS/QOelags+7noUCw8FKvJ1UiF5g4miK9XhRu3JPle5fqpXahu
         59k9ocFvCnebrcBXF1aw5zm33aE2x2G1K5PHMGV2DQpzVpGPfzzSmdNxJH0Jztrpyewh
         wbIxh3w337ePhS/ANL6+4Kv7tfnmlOUlxlPHoD2YZQWGwJMiiwsWfDBEyvvqyQlnnBEw
         D6kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743361; x=1797348161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxtLarD16vZv1nE2j2eAZRkmlSyCJmU27DVOXIerUIY=;
        b=EB7nsS0zUn4VYccWpYQc1UZpEI5I9/u1e6KyMsQjvJzlXt7vZ0aNs1TRD1S7rg/mGT
         Mf32+wf0sojBc72jYQzige6PyN8QPqwoy44ptHAEBRPg7kvaiQFvCJ/XY8zaTYupURTQ
         DjbYZnOyH9mt2FkMZhTZPwq/YU1n4vwa3PbPDzFKaqC4P8ofHBajiXy53iE14yIsf4yq
         0EV3mKCD4t1YhhLsAbMI1Gji8Hbns1SfuJ8F4cLoK/8dCUtNn+ZmrqaSCp3y+Zp+iOq7
         NvtGTGtkwVaVjRFThHzcWDYComNf6btqOTAvaxKIgSiakcjyYXNBNoTUhAdi1DcFiF0K
         6q/A==
X-Forwarded-Encrypted: i=1; AL+hErE3HYv1YsVMwcRZy3W98PJzhyNWVxoWSSkPGTiw4N/IJjC2jEcWSPrTmqRWJf6fkeOUyuME9YNLhqxYciY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCwa825ApyzHX4LHN591emyRs8C02SZ8zj5O6NgR2FUy2nu+0Y
	tez76zvpt+WBrbHbrfHg/o5kYn/bfOva4N1zs/FSxe15sItx1UCsImBl
X-Gm-Gg: AZFdTZdK4RUQvpnka8LbWMYUyhoE0DCXmEsr70oimB5YKHHIO5cvBsQMcCkxRxOErx0
	+1dpxEd6z7AWxRC4+t0hODF/1oToYDuE8iKKz2D1/ILe79JGvSvkITT2k9keuEzgA1mJhvcDf/W
	iPVoXN4JTV9w6Ji5VaD4AmpHde4rC+ZdO0ZO/12Oq2715B9UM/KfRRY8gKoRbThS4Iwfk/YHmS3
	/mmO851PYx1nX+5JzHagYc5OQ42FAnz4k41Zk4xFP7XKVarvHhutFfML62XfoTt3wADOfMNdWJa
	kHFEZAy7RwK0HJjiAEPQ5x5cTJQxKVzfa0NL5NTARCQMcPO8aEylkFp5yNBz9YF6JEZrIV/m6yZ
	3GdpJn5ugQ0ssDGDg0EKdyUXp6XHDyPGtD21k8/1r0jRUbzXfF182+uquiWeZH77GGmgLVQyYgB
	IMklSh9ihq7xUNbMQ18a6xNvNFz45yLkftY3b2nL6dSvmQoXdVW2+sXR+bOm+Xp2oLpW+tlRIIE
	5iQG5M8fTCdmM5YjXRj3+14ly+GpFp7nfKKPSEvfH+bMKiISEwtAJUOlWxQviifqTUdycE6wzOv
	OlaXvsVM6dhM9qHpFbebLTyoehKBeWeA
X-Received: by 2002:a17:90b:2804:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b5e063ecadmr13885025a91.56.1796743360733;
        Tue, 08 Dec 2026 07:22:40 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:40 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 24/30] dmaengine: txx9dmac: route callbacks via channel BH
Date: Tue,  8 Dec 2026 07:19:41 -0800
Message-ID: <b1a552be53a287846e2f047102441f1c5d8f3cf2.1796741956.git.allen.lkml@gmail.com>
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

