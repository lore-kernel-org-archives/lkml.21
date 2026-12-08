Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743342;
	b=HRtF5l9RVBRlLxF4U4Epc1JFvniGjmjqrzvJvO+J/VXWrZOXpx/l3q9ukj22qzh48Hn0
	 2BJFM9npY+Io8mRniY0FQHjCQ/UI6oaXVFgBXUjLX2juzCz1jCvX+mv3p4xts3ne/yoW8
	 yXkBxLnhc87I0I/k/eecKWJ8PGuLRGNo4q2JYnTsBQHoL1a9kWvkfCgPkxwBqkMrsvV85
	 MkhqNKFKi/RHFfc3nFiNHRhYuOWLGeaVkF3t+i0WRW0cX1WzgQ3+kDkQ6geY30AsWIVZd
	 q2ePzugbIVMi50kvlkWGIQl7nltGkz+ivwYHALR5qjHk7CWfbW5d4b/iUk65zYWtLiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4mBA3yUF5wWFjqjn73dCq06kOHhgiPQBdz80TiVnOXs=;
	b=HNam+hvjYM9zhiSy9pKrJzFqWsjEarBTZVs4/+Sah6UYqFU/jDgLwqLiwSUokEoxL9Iy
	 TlP0GR2HVKAfqU4Pc06rdOJReYhp/aT78hKXHZeouR3JhmgCh9OXUx0IRhACh0kcMvuIa
	 dwNU8usACLFrjPcah3hu6DbRQQUg3hv0BFqT6sfSfrNr6Zu20zDgOCInDV1QDhHabxpgn
	 s0TjJ2xOpgqLmuqPdvIRp2ZMhe1udEUAoHtWaB7SFFZn4BDo4g0d+ywvVaFSzbSFR8xLH
	 3q9u0IoFvs0i4b1bdZZbDntJbsme/PSxpRH1UrL+y/hRDbQJf7gTcLoY8gYLQY/ddEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8LePzp6;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046DD606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 046DD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8LePzp6
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso2902796a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743341; x=1797348141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4mBA3yUF5wWFjqjn73dCq06kOHhgiPQBdz80TiVnOXs=;
        b=g8LePzp6lEh12oLSKaJ0sP/nR+ADRqKvV2KMBCcR1jOW32lpd4AcBiR8Qrx4l5a8bB
         M8ZovPwGwCfskhFgrkPqqWdmfbnCKfbfpyXd+ZEKa1OPSv9oVSAtbD1ICfzEmoilBdWN
         /2vqKotSElnKNFWnowp5OFxODyk4v5n4rHadcoJa3Tq/aOlhQEQegTtxzx2kHtin+lr6
         Wbq/ibZpqnR78dGzcJ4QYz7h/MKzhvodc4B4+s6iCEwx+T7DUlUkL8INc5xoGTzavwyt
         oyG6pc3j975kj7TaeHN2X+XT0R4AVOHACCzhxfh0cCw0kTlfsSvrWl1bMGhDY6Q1Rw+u
         UStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743341; x=1797348141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4mBA3yUF5wWFjqjn73dCq06kOHhgiPQBdz80TiVnOXs=;
        b=bsBtvS4ML38euXV/vEfKgiGYJG8MQnEkYXuGmUU575O2z2qxBHl09GCUQf8IVX2Pv2
         X27mxPyhg3iQm7qEFDKAcCO29KlzsWEloaOqhV8YGHEu//EPKu7dsSlHeJf7d8915f6g
         dn1VFX1+g1jHexmm+MML7WdNw1w/yizFCa/fysy5eOhoApAEdE27y2HEEMn3lRupdDvC
         Mf7H9ZcBC/wFDT5BIUkxdA0lkNttvJ33RSLtjhFMsZCJv7Yepn/aidEJHvgRTgPszRzn
         ed8HitTIIiuvnxKQRYreJkeTJhw0Hh77gR7HgsMG1FeFeYFCMcKUByuTLZoztPvhVlq4
         swsA==
X-Forwarded-Encrypted: i=1; AL+hErHqJJlnh3A2SFSA5QQ0Rfk7Zk8XcIExJBLogBbycHw4ERVLYfeeOdYVsIUns96l1YeKQI0Hugl9sPSTJ/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj5/UIf3PHk+THzeHxlJZuOl+g6nj8B665MPBAvK9lSlAbhNqz
	xvTOvToi6Qg6eadg+aDUpbJgXHo4zu+kezj/NPsAcgm7PsD1/LXzNO/u
X-Gm-Gg: AZFdTZcLWkYa2rzmsTXlp7IVcdnFYh/iyzDZjDGznNIUW+BN2nhxBQxt1yUK635FCfx
	jRIMNrUJ/Tc79jUMlA4bLkXpy3CuX9CgbdE17hm5ozcCVMBkEpWLFG94lc6j7HJP7GN9tOb3hl0
	tQ6cDSzaPP+xYWn2Q0H8Z5MY3KFyAocTfnFNUYSZ++/i+8eW9WiwbR5YxD/bb+ewQTpHIHpc3R7
	x1A49RiUziOeXNxdS391xl4QiJFfnlbFpxmyOHeWs/VGcSZTqI25grlXSvBe2XxdN1IdBp5KFmu
	nSy833ooCx/3m1NXcrod/JyOTWsCvBMM2tiZmpg2QLrGTPYSrHj2/7DLNr/8q5XDLTSXqvmQG7/
	JrK4O4zbaP77uJ736SyKjSaO4H2sA+xch4uahmE8hYHC9zfi4Ee57+pCuX58PKaOgVckpjlN7qG
	CPTcFP9ruq0KjUDsTPlOi7/qLPqLygTxfr0EflkNQG7QhPeFZUuPs3IwkEhw00hYucHsH3JJnc2
	/JDqvzTgN60FlMBEc6DD6O/Zm0M+i/57b7NuPqyNr8dHgfOcTj/GBy4lpa/TwyJKdbQTRoZ8CxN
	ZvTKUlIVMw6vw9v6mwDhy56rkTM0Xd0=
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b5e046a36cmr12617046a91.0.1796743341123;
        Tue, 08 Dec 2026 07:22:21 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:20 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Peng Fan <peng.fan@nxp.com>
Subject: [PATCH v5 17/30] dmaengine: ppc4xx: replace irq tasklet with dmaengine BH
Date: Tue,  8 Dec 2026 07:19:34 -0800
Message-ID: <f74bd6260392fb41768b47ce637fb34c3a57f9e2.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/ppc4xx/adma.c | 14 +++++++-------
 drivers/dma/ppc4xx/adma.h |  2 --
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/ppc4xx/adma.c b/drivers/dma/ppc4xx/adma.c
index 9e8b3e2956b4a..4252fa3cf4e6c 100644
--- a/drivers/dma/ppc4xx/adma.c
+++ b/drivers/dma/ppc4xx/adma.c
@@ -1653,9 +1653,9 @@ static void __ppc440spe_adma_slot_cleanup(struct ppc440spe_adma_chan *chan)
 /**
  * ppc440spe_adma_tasklet - clean up watch-dog initiator
  */
-static void ppc440spe_adma_tasklet(struct tasklet_struct *t)
+static void ppc440spe_adma_tasklet(struct dma_chan *c)
 {
-	struct ppc440spe_adma_chan *chan = from_tasklet(chan, t, irq_tasklet);
+	struct ppc440spe_adma_chan *chan = to_ppc440spe_adma_chan(c);
 
 	spin_lock_nested(&chan->lock, SINGLE_DEPTH_NESTING);
 	__ppc440spe_adma_slot_cleanup(chan);
@@ -1749,7 +1749,7 @@ static struct ppc440spe_adma_desc_slot *ppc440spe_adma_alloc_slots(
 		goto retry;
 
 	/* try to free some slots if the allocation fails */
-	tasklet_schedule(&chan->irq_tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return NULL;
 }
 
@@ -3584,7 +3584,7 @@ static irqreturn_t ppc440spe_adma_eot_handler(int irq, void *data)
 	dev_dbg(chan->device->common.dev,
 		"ppc440spe adma%d: %s\n", chan->device->id, __func__);
 
-	tasklet_schedule(&chan->irq_tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	ppc440spe_adma_device_clear_eot_status(chan);
 
 	return IRQ_HANDLED;
@@ -3601,7 +3601,7 @@ static irqreturn_t ppc440spe_adma_err_handler(int irq, void *data)
 	dev_dbg(chan->device->common.dev,
 		"ppc440spe adma%d: %s\n", chan->device->id, __func__);
 
-	tasklet_schedule(&chan->irq_tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	ppc440spe_adma_device_clear_eot_status(chan);
 
 	return IRQ_HANDLED;
@@ -4126,7 +4126,7 @@ static int ppc440spe_adma_probe(struct platform_device *ofdev)
 	chan->common.device = &adev->common;
 	dma_cookie_init(&chan->common);
 	list_add_tail(&chan->common.device_node, &adev->common.channels);
-	tasklet_setup(&chan->irq_tasklet, ppc440spe_adma_tasklet);
+	dmaengine_init_bh(&chan->common, ppc440spe_adma_tasklet);
 
 	/* allocate and map helper pages for async validation or
 	 * async_mult/async_sum_product operations on DMA0/1.
@@ -4236,7 +4236,7 @@ static void ppc440spe_adma_remove(struct platform_device *ofdev)
 				 device_node) {
 		ppc440spe_chan = to_ppc440spe_adma_chan(chan);
 		ppc440spe_adma_release_irqs(adev, ppc440spe_chan);
-		tasklet_kill(&ppc440spe_chan->irq_tasklet);
+		dmaengine_kill_bh(&ppc440spe_chan->common);
 		if (adev->id != PPC440SPE_XOR_ID) {
 			dma_unmap_page(&ofdev->dev, ppc440spe_chan->pdest,
 					PAGE_SIZE, DMA_BIDIRECTIONAL);
diff --git a/drivers/dma/ppc4xx/adma.h b/drivers/dma/ppc4xx/adma.h
index f8a5d7c1fb400..9af1feaf0b9a8 100644
--- a/drivers/dma/ppc4xx/adma.h
+++ b/drivers/dma/ppc4xx/adma.h
@@ -80,7 +80,6 @@ struct ppc440spe_adma_device {
  * @pending: allows batching of hardware operations
  * @slots_allocated: records the actual size of the descriptor slot pool
  * @hw_chain_inited: h/w descriptor chain initialization flag
- * @irq_tasklet: bottom half where ppc440spe_adma_slot_cleanup runs
  * @needs_unmap: if buffers should not be unmapped upon final processing
  * @pdest_page: P destination page for async validate operation
  * @qdest_page: Q destination page for async validate operation
@@ -97,7 +96,6 @@ struct ppc440spe_adma_chan {
 	int pending;
 	int slots_allocated;
 	int hw_chain_inited;
-	struct tasklet_struct irq_tasklet;
 	u8 needs_unmap;
 	struct page *pdest_page;
 	struct page *qdest_page;
-- 
2.43.0

