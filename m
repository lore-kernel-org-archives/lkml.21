Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730022;
	b=ry3WqSw7CV9rUYWYExAZD2k5P9WDEmXwF/LQPAMfp9JWsyEQ7Grxl0U/p88kQgcE9agm
	 6O+DOZIbE+jGROtlQT47v/60ntX/mHS7w/bNscXAAyEqDQs0vczMZ7SVb5PdIwMYrUnyU
	 BUPxe3OdvEK8r6vjh7rKNm4LQ24//c0JilT8RYPPwimCyG1GjrYdYwq4iWf10hHImBg6s
	 9Rv5mpaiMy4g2MZguAVxyoBEk+AltAiw3AQW2/WB3w8tRWzSpqOASe3qSX/9oq1HmoEu+
	 GKdAe7BiNi64/8jR29h55zBc0Q3ApP/1B72WZUITBhjuViKeGxLv1wjdwwgw/dahmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=K8ArWTVXxOvfLf+wsJldEd+SGrqJUs3504wBuCuxDMg=;
	b=BdWJ6Ahxz7igXcfbBQzt5TTcgAT/WcYo3uJvsjlN53CUttwRQZypyEhwcg9Z+sGVu4YW
	 KyHoGNyLJVqzRnxMJD/qdAAVXpsPfdB+3zPnAT9qeOSSmjwe4cGg6SAELmivm+WhYlUB4
	 3GbdUqjvpqzdgvKcOJHBrGWTx3Wy5OHw/6i8ltLHdQz6yq9OFMuE/pEj+TKYQjQNuZopo
	 u4aFQ0L+0l2I0olyF65q8esqtEQxLHvhI+nidW+FRVvGTZO8hNdVUeHDVgQrr2Ws8fZ/r
	 /T7sxFafoCYMe067nRw2RvyhpYotirOWLMABfj+BZQKrbFh4uEUSb9Ugo1pr3ZsHD/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQUvXW9j;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D52E606A680
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D52E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQUvXW9j
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so1935223eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730020; x=1798334820; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8ArWTVXxOvfLf+wsJldEd+SGrqJUs3504wBuCuxDMg=;
        b=tQUvXW9jZTGQ6SdIQfKj2BHp8zVf26N6Z1GtvvUhKAOZzGEm1A5fOTMnvX9q06HdUC
         b3e6lExMAwqLzbsd1BiJpxnkkkDJJgkxiXsywRIbP6rUt+GAD3ZQGhQ2PViELxZxdH2i
         qcYm0lV7gyuxIJKnu1/v/h1KRsm4I1WQgwiINQ4kSnwYJ2jObT7qF0hdeYQXYBpkoxpO
         elnd8sv54eu5MX7XbzAUasUHO8GZq0rzSDEE9LuZUb/bsaZceq9xHnOWRzTsz3Y1DlAg
         8rXv1WUKkT7eqxbjOyJHZLJSjewC7c7DZ5xq1aLyKPcWIwlB/oL73EUCXY9XRyS4r5Pq
         nzBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730020; x=1798334820;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8ArWTVXxOvfLf+wsJldEd+SGrqJUs3504wBuCuxDMg=;
        b=2ksLuPpvEPuqXPV0HgtJWaYUvJKLLVrleIjDL+RXYvGNQiWWda7j1wbrMbQJU1dqc9
         WHmMjtgkPatVj7WKf+siTYZE/9h9M5nRw/zA/s3YW8b/ehC9W3ardouoJ7p2iIGSJlAj
         abJXMA9BxIqrKoonXaKvDKoehmEXXhyAs0RMfiB1SsbCcG7qMdb/XdI/WX3Eq2HQ5J4f
         2MBWa/KV0YGHh7dRSEXb0kiQI2Zu4vZvuUBe7kOasoEuDP87JU/y5sq2SuqiWXh90svK
         b+3oPgnQex3g/2O9/NTZBRER8McBRBCBcOqEgRfHIZbhrooe8AgxV3PBfK5Og/cGFzPe
         T9hQ==
X-Forwarded-Encrypted: i=1; AL+hErHmlmWyBB8EGbieUAdCT5z2O1oYHFJ1kzgFnCvxXF7r7WgYQcw6LOP3a+2L5/7vnHmCQTu5HTLYL4GqBNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTECB//eiRkSUWromOgtg0iUjVEJRBCpepqM/jb0crcHVXDBqn
	TZzn12oWDfUCKGviHrUKoNTTW8Qdx3PhXI2m/HhSZflNJ6L/60ZfeNsN
X-Gm-Gg: AZFdTZfRjQsnGliI+jGLzR7vNF1lWz3BtgjVAEWArLkxQ1N5UrZ6MlNT7oMCobEGPTb
	ePloW65wz4Eizuj7JVv71+EeK+WfWsas6SqX2CfTrUdB216O1hoDCzQOXyUDQgrCbQT6JIL3bAG
	y2cjmSltUb8QtVsQqQI6uF5y8fwumdDycS7EPaCcumzmFLDNcmpemmRVHUP6VXqZHkAmrKOUzrP
	xxPlr0KqjgKJ1Gd24n5kuCI3E6K1M7lGy7i03omdeuzCe3WHciiM0Upl9W544hJSucqaFXr8mS7
	JHRVFKifzlNrXvy39iilPofEgm0F5sYG/4X6ECjLXdXDb4xwOGt216gLHqTXchwrWq2xYKDUu0f
	Kqs+PbIGi1BHe/GJy/C4n0iK6424h3mVOAJafZNoqmG7+EEp0aFxk9nrsTEJLhp073+w39tAKRI
	6VWAZG0OGyjHjss8vkEyWlgS4RX2eXpdCUru6IcRhuM1fofHeoZkV5WbyqDtC/WSDqeVk1QzCRv
	o6vaPWvk2Wg/JONtiJmistwap4My9HLBN+ZXFpYL9LPQwVU64clmF1NJGBGG7nne62YPa4i5qZz
	KyHU1gAVqB9mMi8b0FHaxLpXf7HKqnCthQG7AeA1V/Z4Dak9v2NIpOu7Exf8f+SMLr3quCEgrXF
	tLcYVNnP0hROzKLlrBNM2mNTGMP2y0GsVocCt58Ufk2FPPZEWd6qOhP4SEOTL2nmaFAPUv2GUny
	dL96XbKodJ/r7+fr1tyJVDkUBAzudMKH5FxwoFW+MMT7KwoEWtMZdTB3E4bllJZt4StGoueUGNW
	3Bl
X-Received: by 2002:a05:6820:a288:20b0:71e:17e:50d6 with SMTP id 006d021491bc7-72ecab2c561mr1400279eaf.88.1797730020076;
        Sat, 19 Dec 2026 17:27:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:14 -0700
Subject: [PATCH v6 05/16] dmaengine: sun6i: serialize physical channel
 ownership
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-5-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The allocator changes vchan->phy and pchan->vchan under sdev->lock, but
termination reads the physical channel before taking either lock. The IRQ
handler also takes an unprotected owner snapshot. Termination can miss a
new assignment or detach an owner while an interrupt is about to complete
its descriptor. A sampled IRQ can also be applied after reassignment.

Protect physical-channel ownership with sdev->lock across allocation,
interrupt handling, pause, termination and residue queries. Read and
acknowledge IRQ status under that lock, and allocate and start each pending
channel in the same critical section. This also serializes updates to the
shared interrupt-enable registers.

Nest vc.lock inside the device lock when accessing descriptor lists or
updating cookies, including cyclic notifications. virt-dma takes vc.lock
independently when preparing, submitting and completing descriptors, so
the device lock does not replace it. Client callbacks run outside both
locks in the virtual-channel tasklet.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260706065650.34B131F00A3A@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 67 ++++++++++++++++++++++++-------------------------
 1 file changed, 33 insertions(+), 34 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index b7f2fc6c7060..e66ba68cd091 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -217,6 +217,10 @@ struct sun6i_dma_dev {
 	struct clk		*clk;
 	struct clk		*clk_mbus;
 	int			irq;
+	/*
+	 * Physical channels, pending list and registers; nests outside vc.lock.
+	 * virt-dma also takes vc.lock independently for its lists and cookies.
+	 */
 	spinlock_t		lock;
 	struct reset_control	*rstc;
 	struct tasklet_struct	task;
@@ -532,11 +536,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
-	unsigned int pchan_alloc = 0;
 	unsigned int pchan_idx;
 
+	spin_lock_irq(&sdev->lock);
 	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
-		spin_lock_irq(&vchan->vc.lock);
+		spin_lock(&vchan->vc.lock);
 
 		pchan = vchan->phy;
 
@@ -553,10 +557,9 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 				pchan->vchan = NULL;
 			}
 		}
-		spin_unlock_irq(&vchan->vc.lock);
+		spin_unlock(&vchan->vc.lock);
 	}
 
-	spin_lock_irq(&sdev->lock);
 	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
 		pchan = &sdev->pchans[pchan_idx];
 
@@ -565,31 +568,20 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 
 		vchan = list_first_entry(&sdev->pending,
 					 struct sun6i_vchan, node);
+		spin_lock(&vchan->vc.lock);
 
 		/* Remove from pending channels */
 		list_del_init(&vchan->node);
-		pchan_alloc |= BIT(pchan_idx);
 
 		/* Mark this channel allocated */
 		pchan->vchan = vchan;
 		vchan->phy = pchan;
 		dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
 			pchan->idx, &vchan->vc);
+		sun6i_dma_start_desc(vchan);
+		spin_unlock(&vchan->vc.lock);
 	}
 	spin_unlock_irq(&sdev->lock);
-
-	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
-		if (!(pchan_alloc & BIT(pchan_idx)))
-			continue;
-
-		pchan = sdev->pchans + pchan_idx;
-		vchan = pchan->vchan;
-		if (vchan) {
-			spin_lock_irq(&vchan->vc.lock);
-			sun6i_dma_start_desc(vchan);
-			spin_unlock_irq(&vchan->vc.lock);
-		}
-	}
 }
 
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
@@ -599,9 +591,11 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	u32 banks = sun6i_dma_irq_banks(sdev);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
+	unsigned long flags;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
+	spin_lock_irqsave(&sdev->lock, flags);
 	for (i = 0; i < banks; i++) {
 		status = sun6i_read_irq_stat(sdev, i);
 		if (!status)
@@ -617,14 +611,14 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
+				spin_lock(&vchan->vc.lock);
 				if (vchan->cyclic) {
 					vchan_cyclic_callback(&pchan->desc->vd);
 				} else {
-					spin_lock(&vchan->vc.lock);
 					vchan_cookie_complete(&pchan->desc->vd);
 					pchan->done = pchan->desc;
-					spin_unlock(&vchan->vc.lock);
 				}
+				spin_unlock(&vchan->vc.lock);
 			}
 
 			status = status >> DMA_IRQ_CHAN_WIDTH;
@@ -634,6 +628,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			tasklet_schedule(&sdev->task);
 		ret = IRQ_HANDLED;
 	}
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;
 }
@@ -940,19 +935,20 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
+	spin_lock_irqsave(&sdev->lock, flags);
+	pchan = vchan->phy;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else {
-		spin_lock_irqsave(&sdev->lock, flags);
 		list_del_init(&vchan->node);
-		spin_unlock_irqrestore(&sdev->lock, flags);
 	}
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
 }
@@ -987,15 +983,14 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 	LIST_HEAD(head);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
+	pchan = vchan->phy;
 	list_del_init(&vchan->node);
-	spin_unlock_irqrestore(&sdev->lock, flags);
-
-	spin_lock_irqsave(&vchan->vc.lock, flags);
 
 	if (pchan && pchan->desc && pchan->desc != pchan->done) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
@@ -1016,7 +1011,8 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		pchan->done = NULL;
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
@@ -1027,19 +1023,21 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
 {
+	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	struct sun6i_dma_lli *lli;
 	struct virt_dma_desc *vd;
 	enum dma_status ret;
 	unsigned long flags;
 	size_t bytes = 0;
 
+	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 	ret = dma_cookie_status(chan, cookie, state);
 	if (ret == DMA_COMPLETE || !state)
-		return ret;
-
-	spin_lock_irqsave(&vchan->vc.lock, flags);
+		goto out;
+	pchan = vchan->phy;
 
 	vd = vchan_find_desc(&vchan->vc, cookie);
 
@@ -1053,9 +1051,10 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 		bytes = sun6i_get_chan_size(pchan);
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	dma_set_residue(state, bytes);
+out:
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;
 }

-- 
2.53.0

