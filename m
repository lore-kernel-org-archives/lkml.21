Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730032;
	b=ddc0FuD3jh4C4S9tUlA6KJJf03P58OgFKTmCBFYd5swJ5RQratKAfy8jUavcL/du/QWj
	 KV9lPK9Vzgf6oU3lx7075ykDL45l/+rpMaxkNyAgoUwC4UTD8xyVgDsm584lZ3f8W1Dqc
	 XxCTsJuc2lH0zZfB8G4cNPcpOj9l3UKLsitOq+Ih++CTIC/eK8DXOzfZRdOuVtdtxCDiX
	 I8ma/WNGcd9SLdc0h3QA980mjyK1jaOdLBNq326F1y5nbQ4wBCj1fuwpWoqroUxECA/R9
	 ZxCn/i3Hv1RNgt/VK9Wl4J7XuZHdDfvlqfxOmfVlrVVTX6Cm99TvYwe+iyKfuv0Q/Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=;
	b=1i5ceVPu8Zap+mqPmtQjBe+6F3Uzp5XeoCOx7MwXxNTiQXxuUtaJCcJGR7AZOP9Pc0ot
	 cpBgAj5vCAK9JDgs7vvh+CsLr8wgS8skt4lE1DhPCdBH1HTqQ347LAz/UyLMGNH0C6T00
	 DN5MumOowxFRHLsssqVcThDp+LMOwmrEsJfxldnEevxr5it5yWLL60pJLaXGVeBr5jXbk
	 jM9l8s+1/ikSEFyfL2HhyR9HgeDzpQo+w2VX3OxLL+8qI+ixd0fsqBuKqll8+JFXAfc7q
	 q3ujovD7COjo4z6aIvWagoAipRsZfpgc2DIyhPcip+oe3d3hteWRfalpcuGT6fG+Z/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgYYN97d;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576C9606A6A3
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576C9606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgYYN97d
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8629ef8613aso1166250a34.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730030; x=1798334830; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=;
        b=fgYYN97dZ0tNWfYYG5cZ/LL8PMFVgDxnJORFdcilFRivZ5rfp9nA18DXT3w66cvsmb
         4eJ1waFYYKMllWlCcnh1VzOgu7VNZTkmAhoy75B2rqnxZlFSvnbMaYVtQx0jHvtTnsJG
         FwoM0Zox7zTRfBFAjdSqhfLp06yv07y45jaDZpfyiAUxP//aZIZeVWhUOcRWLI8tQb/g
         OHJFC1iGKRRRVKEml0SfYoLdr/PRD7ugBqlb4XAyn+zfQJa1IMsrOV2ZdbtHUdQuexCK
         qxbjwF488bMBndSuKKzUNjgh6u0GI+ULTsIoZ4kRa4Qbu4JTQ5LU+3rXjD1qeP/8/b/F
         Jmaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730030; x=1798334830;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xGMv4eSPM+FRvik+UIkbsSqsELtydeYTqIHCv4gdEE=;
        b=Er6Ttuugdz40Tb98BWn0CBafvyp20p2zhgwNnMulAWDE7KM6U2QEqYwXIclTQssZiv
         fZPiOP0k9vwQlFVnrLJBW02s+wL5xBoPEECu3T7gAQGr3ibsVsAxEsizeELPrpEM/eyG
         a1g+GBvI5cOUlSJFRnZBA6KqK4GqBzaXHj2YaYBL4OkZKGMOYmHJDYK6q5VAvLb6G1gR
         jIo5mnmDAmT5GmY77o93JJVb1f3BmNqlea9VkX+8zBHyfcxe2gTU/WKVon0pwm1jwNw0
         w6mHWyZFGUY8KTRzBCqz/pg91J7dBfW82OVCXlWj07kS+TO98vk5jwUDOb3n7xtNE00J
         Eypw==
X-Forwarded-Encrypted: i=1; AL+hErHpmyxCohYFucKyzoIkITEbX7CDnU9UIO4HrQPEvotJRs3avjRw63gKsMLDwSfv7rvV5Pp1CoJxFkeE8Xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGePz2vosoHdQgZZUOyBXnJmQhUlOyyWY5aYiHFqBBHuNK1VkZ
	6fQ40TeOSOPIIoYIw4OEFHeLevoGI9o1/7rLdY43FCmo1EpfNtZIGAAH
X-Gm-Gg: AZFdTZchIAsE9KQEy+kVaME8r6PthViQh1q4j2G5sITfffl8TyYSLjoYi9DrDSe+Vf3
	+clff57qseQ10QRaLJbg7tbzK8lmEgXvIdyzISGEltG6Aiix7U0TuOElagwN3dFmSJw1TG5NY0e
	6C88sueOgfUF5XoOb0RNXvmmoQf/9qUcZfG3zAsKK3B7qadsyVnQslzajQ+2vZsa9qnrC9oCjj8
	qrdPeP59d8c7QI60B4Pz/WMt5K/U4+thrSJbAoRW52Z6ymFMsR+1t9EI52yII9XmGd562zku0Cj
	qUQKnlNIp94RXC/qMhG0CQIkC1Rz81j3Y10wFkAY0mcanhJTFyXOr+UtPgbtdJhYX/mdx45b50V
	4/2ekavmyfTmlty3h88mwP96Kp9KC4W/j+lSoFVNSkM023t4d47O6frChCy5AZKGC1yShh0c1Di
	Mf1L/Xrk/YVcFZOXeWnF9sGeMrnuwf3VtR7dd/l2hs/tte0vgEg5cjI3df06NdMKc2i5fqmBXKg
	PpeitCQ47pdyhvK86jUtJ+RGI/YV9KzFr9ZSrlNq0t5+qjum1Z61nF4CtTybVYMIeX6aJsa1neJ
	ONllnO/zyv0cSV9CsTMu0bWtMNt2rhJTKEL6nPQ2jb4amhjIRV0MnX2jvtYzNtPpHcv/DiV0Ota
	2na/oMYQQ/t375uZWpuiW64z7J0CdrEeRnTzKdwIpc5GkPK+Db5sbhh5uF01IkdcA7vMsikSU6o
	a6ddgzeNZRpDUJLGFg7d9KvLvkErIPaaBM4nPgESWukhBUcvXLOtIVX3IuJHBxNuk14biPBJ72W
	Qevng/hECKAV36Rz9yDzUxgVA==
X-Received: by 2002:a05:6820:810c:b0:727:4770:d33c with SMTP id 006d021491bc7-72edecf704dmr1903087eaf.24.1797730030353;
        Sat, 19 Dec 2026 17:27:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:23 -0700
Subject: [PATCH v6 14/16] dmaengine: sun6i: bound allocator locking to one
 physical channel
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-14-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

While the allocator scans all virtual channels and programs transfers
under the device lock, unrelated interrupts cannot be acknowledged.
An A31 has 53 virtual channels but only 16 physical channels.

Visit each physical channel once and service at most one per lock
acquisition. Skip active transfers and free channels with no waiters
under the same lock, so a scan with no work takes the lock only once.

For a completed transfer, try the current owner's next descriptor before
assigning the channel to the first waiter. Keep the lock across that
decision and descriptor programming, then drop it so interrupts can run
before servicing another channel.

Only finite completions need the allocator. A cyclic period interrupt
leaves its physical channel busy and only needs the callback tasklet.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 103 +++++++++++++++++++++++++-----------------------
 1 file changed, 54 insertions(+), 49 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 2f2e80c9f695..19b0a4f5632b 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -540,67 +540,69 @@ static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
 		tasklet_schedule(&sdev->task);
 }
 
-static void sun6i_dma_tasklet(struct tasklet_struct *t)
+static void sun6i_dma_service_pchan(struct sun6i_dma_dev *sdev,
+				    struct sun6i_pchan *pchan)
 {
-	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
-	struct sun6i_vchan *vchan;
-	struct sun6i_pchan *pchan;
-	unsigned int pchan_idx;
+	struct sun6i_vchan *vchan = pchan->vchan;
 
-	spin_lock_irq(&sdev->lock);
-	if (sdev->tasklet_shutdown) {
-		spin_unlock_irq(&sdev->lock);
-		return;
-	}
+	lockdep_assert_held(&sdev->lock);
 
-	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
+	/* Give the current owner first chance to start another transfer. */
+	if (vchan) {
 		spin_lock(&vchan->vc.lock);
-
-		pchan = vchan->phy;
-
-		if (pchan && !pchan->desc) {
-			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
-				/*
-				 * No current txd associated with this channel
-				 */
-				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
-					pchan->idx);
-
-				/* The next owner must not inherit a pause request. */
-				if (vchan->paused)
-					writel(DMA_CHAN_PAUSE_RESUME,
-					       pchan->base + DMA_CHAN_PAUSE);
-
-				/* Mark this channel free */
-				vchan->phy = NULL;
-				pchan->vchan = NULL;
-			}
+		if (!vchan->paused && !sun6i_dma_start_desc(vchan)) {
+			spin_unlock(&vchan->vc.lock);
+			return;
 		}
+
+		if (vchan->paused)
+			writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
+		dev_dbg(sdev->slave.dev, "pchan %u: free\n", pchan->idx);
+		vchan->phy = NULL;
+		pchan->vchan = NULL;
 		spin_unlock(&vchan->vc.lock);
 	}
 
-	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
-		pchan = &sdev->pchans[pchan_idx];
+	if (list_empty(&sdev->pending))
+		return;
 
-		if (pchan->vchan || list_empty(&sdev->pending))
-			continue;
+	vchan = list_first_entry(&sdev->pending, struct sun6i_vchan, node);
+	spin_lock(&vchan->vc.lock);
+	list_del_init(&vchan->node);
+	pchan->vchan = vchan;
+	vchan->phy = pchan;
+	dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
+		pchan->idx, &vchan->vc);
+	sun6i_dma_start_desc(vchan);
+	spin_unlock(&vchan->vc.lock);
+}
 
-		vchan = list_first_entry(&sdev->pending,
-					 struct sun6i_vchan, node);
-		spin_lock(&vchan->vc.lock);
+static void sun6i_dma_tasklet(struct tasklet_struct *t)
+{
+	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
+	unsigned int i = 0;
 
-		/* Remove from pending channels */
-		list_del_init(&vchan->node);
+	while (i < sdev->num_pchans) {
+		spin_lock_irq(&sdev->lock);
+		if (sdev->tasklet_shutdown) {
+			spin_unlock_irq(&sdev->lock);
+			return;
+		}
 
-		/* Mark this channel allocated */
-		pchan->vchan = vchan;
-		vchan->phy = pchan;
-		dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
-			pchan->idx, &vchan->vc);
-		sun6i_dma_start_desc(vchan);
-		spin_unlock(&vchan->vc.lock);
+		/* Let interrupts run between channel starts. */
+		do {
+			struct sun6i_pchan *pchan = &sdev->pchans[i++];
+
+			if (pchan->desc)
+				continue;
+			if (!pchan->vchan && list_empty(&sdev->pending))
+				continue;
+
+			sun6i_dma_service_pchan(sdev, pchan);
+			break;
+		} while (i < sdev->num_pchans);
+		spin_unlock_irq(&sdev->lock);
 	}
-	spin_unlock_irq(&sdev->lock);
 }
 
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
@@ -612,6 +614,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	struct sun6i_pchan *pchan;
 	struct sun6i_desc *desc;
 	unsigned long flags;
+	bool completed = false;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
@@ -639,6 +642,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 					/* Completion transfers ownership to virt-dma. */
 					pchan->desc = NULL;
 					vchan_cookie_complete(&desc->vd);
+					completed = true;
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -646,9 +650,10 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
+	if (completed)
+		sun6i_dma_schedule(sdev);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;

-- 
2.53.0

