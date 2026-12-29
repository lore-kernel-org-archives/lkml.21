Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556766;
	b=bK1xTNAIlKTJZAfD6H+GbqQEapvim/JuOxftuM+hnCBrWip2jD4CkBdSWSPPKgtjMfYJ
	 HV+d3zbxlkFTIsEoX1Ah+JjVJkdkZ122MQa3Kff8rxDhVK/SwTPtQ77duHr1fwor+1wmW
	 v7OuQGWsuAFv3I7kMtI/GublHRiX4fAXzdgII9itO1RYMGpYySpb8ViDD2bt9T6Mp0wNY
	 /fC/pLvaVH+U47hH2qM5VvP4mhVdwqP06tyHLY/b4jlY45s5h6Krida0eEr4cK9StZi7z
	 SO3blYzbfdE6WG32S3njitKCXJes9TEZvCRyE1TL5EQEhOD+yk0f5Q5jvlX0c2aIqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zzwYdJ+5aOZFCkHKyDUfxWdOv0Zx97ajEirZ8mXQ/Mo=;
	b=yhUQktSV754Lep8RZKtaqn7UOGDW45MAoeLvWKUwsG0X1pFJDO6gEHeQxRLk0/lpmgEa
	 GKwoIEgw3cFIyLU3AmzD4LkvJuYNRSekr7LX7Fo55gYbbRFpYkew7f4j4pj4PoVG+xtG2
	 CIh8Aor3F7Tdv56P+fIgRZpQKl4O3wjr8Bq6Tf2hvzPla4b56Zn5nBX1u8lGCkuZ/cMmC
	 x/AwnPyQAzIExtBEOolgnPyMC4jGzRrLdtab5y515XttJ0JbKGPWgfG2truGDO5B66/Is
	 WoWZnX0PmxyWH5QMGB44RP3459WF/qi27z4a82wxHFkz6FDH59BtJfwX/8jZ5dIOevg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRXxQ2sw;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84DC606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D84DC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRXxQ2sw
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso2587672a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556765; x=1799161565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zzwYdJ+5aOZFCkHKyDUfxWdOv0Zx97ajEirZ8mXQ/Mo=;
        b=CRXxQ2swPZwAj9NYzBwqW0FtqqzzeB4FVx9oRlZwr0kOWdkNMEFRlF73XoD8qtX6zo
         AOGhV9V3klLQh9G4cuZ5QD2Cv5p+qzdXlCdYzxgIV9+cZpP+ma5SYarjkHo6JnS8tZ7/
         WgRKQF3GTmSywNSW0wtGEadnjRKYNT7mG/jYvRUsJY8OyeqklE+bRjPktPuvafiw3fGK
         DQkxjuegVjD/UU/KGMDFB1JfcExzGcPRgWqr76ASyx5LvY+J/im2jLaBWhw3d+2PJzf+
         r5uQE3lX+v/Ub7f9e3uD2+V8lTTxBdXaMPPT4jKjlye0ng+sOZvvhtU7iCibOcHyw7cR
         EISA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556765; x=1799161565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zzwYdJ+5aOZFCkHKyDUfxWdOv0Zx97ajEirZ8mXQ/Mo=;
        b=Wj2BpO6/2bncxVHatFMJPOxn6qvG4LC9QHS0wWse4cLe0HZsGnxwV03zkX/tKIZ7A6
         L7bGgs7cQaYNHhmQD46pXQSS/lfw15qInjXAk/96FexSFpv2jdrIiyvWpdv94x4lod2r
         CdarYWmTi1S26VGQKLg6BllWlo9w8WHGv+a1d5a88Cq4t7q54hlgqPk1CQQt6q1AdqJZ
         og1o90NYwsDdCJBuqrnAahBuVsr+JXKvB0kN+pyPQ/RiooNEW8CGozCS2Th1cwO1/oBB
         HxUl/m/RHd07PlIP7G5qocLrjf4o+3zJPsFrd/g3wuKMZNwfHfv6A9yU8n0+TZ2FaoHh
         O3Ig==
X-Forwarded-Encrypted: i=1; AL+hErGWvNdcoQLMivdsCiqXDXdqplFSpl7ETBHDcU/I6uzhJAI6Iej0ScetJXw2GEjMzzTMAxIt56yYC7sWuHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVnbdRSCZw0upKGnZ7lrus1qeFlrZhhcVcQt/ZG7Ujp6Rp+F2f
	JMgWuuoR2OAKhEM1OUwLwji4gDaTaUH9G0NCn1A8KZZ2KSs3kBsPpoFC
X-Gm-Gg: AZFdTZc07x+NjM4B1xGNpWSmr/l9lyLcuNoK/adVvxLzsz/kNraiDFeGv8yIfVqm5GB
	aYuDyIIoEnGORAmhFY/4jN273CWDugxHoa7/36Mw4Fn27xcPv+18/8eHzbTVZSObESa8phi+pJ1
	oEhJgvk8kXqpyZguNl/kVc7mEFll5bSvLS3Owxjwd2R5nHtT0gf3GJbTvvDajFMF5I2uci4n04j
	xU2gw9Q/Ka8OQGjBvvffwkBoS+gfm/2JYdnq4D0ioutYk5/61thaavthhhierGe6UxdnlkTTNWO
	3nSu5mM9w5Vh6KWPUA31aDndzF8NsdEhBfssqlYMavrFuPaMWlS4/w3EJ11dSbkw9uWYmyA6FP/
	Czp87p9qskY1GgclNT6arWiUJqRwc7oTuzqRGmpdh5/ZI/GWG9cGP2YPte02p/PT4QtTGGx0DOj
	ERWvj35NJ3sC7kHEUfszFHnyr8xCqn2gTpBTZWx5a9/NdqIp2A+xrv8pD7NuECFw7RgUXrxHRiG
	1A0RIJuj+RDqs1o3O+3MxdbLp/vf4p+etg4+9lp34+bK1eb/+cTaAeG9pXA5jxJ6X9SbMjwzOUl
	oUIfG20Ht3q76roGvYBBhlT7g9d2Eaed1eyr/ZKK+AEnmFNcvOI=
X-Received: by 2002:a17:90b:5282:b0:3bc:3119:e855 with SMTP id 98e67ed59e1d1-3bc3119e8b7mr9590916a91.18.1798556765156;
        Tue, 29 Dec 2026 07:06:05 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:04 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 16/29] dmaengine: pch_dma: convert tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:48 -0800
Message-ID: <77c36b70e93a6fcda476df770fc6703c7312fee8.1798555165.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Acknowledge STS0 and STS2 before scheduling the channel BHs. A tasklet
scheduled while it was running on another CPU was queued on this one and
could not run before pd_irq() returned. A BH work item that is running
elsewhere is queued on that CPU instead and can run again right away,
start the next transfer and see it complete before the interrupt
handler writes back the status it read, which would clear the new
completion and stall the channel.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/pch_dma.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/pch_dma.c b/drivers/dma/pch_dma.c
index 88baf7ffec375..16e0276fdc93e 100644
--- a/drivers/dma/pch_dma.c
+++ b/drivers/dma/pch_dma.c
@@ -91,7 +91,6 @@ struct pch_dma_chan {
 	struct dma_chan		chan;
 	void __iomem *membase;
 	enum dma_transfer_direction dir;
-	struct tasklet_struct	tasklet;
 	unsigned long		err_status;
 
 	spinlock_t		lock;
@@ -660,9 +659,10 @@ static int pd_device_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
-static void pdc_tasklet(struct tasklet_struct *t)
+static void pdc_tasklet(struct dma_chan *c)
 {
-	struct pch_dma_chan *pd_chan = from_tasklet(pd_chan, t, tasklet);
+	struct pch_dma_chan *pd_chan = container_of(c, struct pch_dma_chan,
+						    chan);
 	unsigned long flags;
 
 	if (!pdc_is_idle(pd_chan)) {
@@ -685,6 +685,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
 	struct pch_dma_chan *pd_chan;
 	u32 sts0;
 	u32 sts2;
+	u32 pending = 0;
 	int i;
 	int ret0 = IRQ_NONE;
 	int ret2 = IRQ_NONE;
@@ -702,7 +703,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
 				if (sts0 & DMA_STATUS0_ERR(i))
 					set_bit(0, &pd_chan->err_status);
 
-				tasklet_schedule(&pd_chan->tasklet);
+				pending |= BIT(i);
 				ret0 = IRQ_HANDLED;
 			}
 		} else {
@@ -710,7 +711,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
 				if (sts2 & DMA_STATUS2_ERR(i))
 					set_bit(0, &pd_chan->err_status);
 
-				tasklet_schedule(&pd_chan->tasklet);
+				pending |= BIT(i);
 				ret2 = IRQ_HANDLED;
 			}
 		}
@@ -722,6 +723,17 @@ static irqreturn_t pd_irq(int irq, void *devid)
 	if (ret2)
 		dma_writel(pd, STS2, sts2);
 
+	/*
+	 * Schedule the channel BHs only after the status bits they handle
+	 * are cleared: a BH that is already running on another CPU runs
+	 * again there as soon as it is queued, and could start the next
+	 * transfer and see it complete before the stale status is written
+	 * back above.
+	 */
+	for (i = 0; i < pd->dma.chancnt; i++)
+		if (pending & BIT(i))
+			dmaengine_schedule_bh(&pd->channels[i].chan);
+
 	return ret0 | ret2;
 }
 
@@ -872,7 +884,7 @@ static int pch_dma_probe(struct pci_dev *pdev,
 		INIT_LIST_HEAD(&pd_chan->queue);
 		INIT_LIST_HEAD(&pd_chan->free_list);
 
-		tasklet_setup(&pd_chan->tasklet, pdc_tasklet);
+		dmaengine_init_bh(&pd_chan->chan, pdc_tasklet);
 		list_add_tail(&pd_chan->chan.device_node, &pd->dma.channels);
 	}
 
@@ -925,7 +937,7 @@ static void pch_dma_remove(struct pci_dev *pdev)
 					 device_node) {
 			pd_chan = to_pd_chan(chan);
 
-			tasklet_kill(&pd_chan->tasklet);
+			dmaengine_kill_bh(&pd_chan->chan);
 		}
 
 		dma_pool_destroy(pd->pool);
-- 
2.43.0

