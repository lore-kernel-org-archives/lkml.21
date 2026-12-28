Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491696;
	b=gwZPbaupdxZcM5x9gccuwE86BJfCVEQvlqUn/UIXLYtgkxAPAFt7F8retGzZ9wBk9ILj
	 gHSkOkjI0lX7vYTB9/lIjGDpjfr7OcxKGvEXtdRpe62YdoNCO7z6tFDsWLrMKhCWmHPCo
	 Po79PqUoQ//sNJqqZXITRIXnLGm7rrVUJriSTvPYix0muLiYtKfrEAJ2l1R8q2SwJVvBu
	 mHNVP8ag+VmAW+TWFR4D5Gfyv6SZ7kRFHwUF5h9hycq/3TG4sne3H+awVx7Do/pWDWfiM
	 cYUtN34japKTfaMi9EXfkxiclQiRTo/0w9T6D7h8plrLlFIDBe7nAH3RYzNJlkXp43Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=k+I97QiXxLR0q6XzYzuAHiidcK18cLtM/PaK58uBRJw=;
	b=Poa9G33vLcAm43hywUIZ+1uB7wk44XZBeYjuoSAaRI5E/L9NkjezJlZVUtpewCMqJzND
	 GHM+MCBTO4TSgmi9rSejkydjVygQvyfJYSc959JOqkPcR8HAD8xrq5zTFOdTdvS545VlA
	 UW0Ghmic3YAlqy+zn0Af8W0/MYVgD0F2hl4LbyJIUq3VCSZjlI1y5WIbrPLFLX06qTgEM
	 DvHNDEH9HyxUAvV8bBibcCOPH59+3mhRAXxFBQpcqR6JAFbAdV+b/0syQkV8WVJelyw2a
	 lGuCZUGr7LwxB/qcHwAXXhmi5N8I6LIahylDoOwI+7Wt8IA/ctY6bcdr86EuHO2C92w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mXBkrJKb;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632E9606A6BB
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632E9606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mXBkrJKb
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-70059e4dab6so2859851eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491694; x=1799096494; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+I97QiXxLR0q6XzYzuAHiidcK18cLtM/PaK58uBRJw=;
        b=mXBkrJKbE/GPX/GOXQyg1hW+HyQXm6kyjnyXRG5WG7NJigkbxFwdpPHlFc52eYON0r
         ZUZpTEoyEXaKT5uagWkmSAfX4Y4MPej2MSVf8bWpu95stByXv2wYp9qzkifaac5T5L2b
         J36eWa1bm9oBIVx0YwYI/vIscrOG0ft4E5HPGpGPEQTv4lLWvt2BMm5nG1Zz9LWo5GIY
         8ZdTMCb2rW03Aympt4ashfwjvcNREzcyfuDjcXFuELFHusqjeN5uudi8C4PBAOeUEB2W
         rR5pIZ05cCiwQJXxZ7Vmrs86IROd7z78YKot0Uw+Zkfw+G1M14e6buFxz+H01nXqmr4o
         YIGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491694; x=1799096494;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+I97QiXxLR0q6XzYzuAHiidcK18cLtM/PaK58uBRJw=;
        b=HXJiZ8kzzL0Imkil1KTpAGagkIan8NREBFi2F2NpmBCd04uZqpN5YHFbhThOpGAo69
         kk9lcIN8EfdL2JVBl5aB5QcvoZ+Q2JnfTBhcu9mXRa3TzNfA0yK69V0+4834so5ByygC
         qEhR1zL0BmqnviLKEvRXvebWLPUPhhnb02sRokN/tBP5MekgUhonbF2Yb0koE+MVsC1M
         g2vGydBn+Q+zX4A+nuTmKCF9RxIhVxGRs2shlfO9DQSti4A5iOyVoJhWkfgceR9aIyfA
         05bAYjq7Xdb9BlwGBeHMZU+TeV3OE48CtxeW2fd55TLEMuXm59QCHRlSjtwle0mGNyPx
         UZtA==
X-Forwarded-Encrypted: i=1; AL+hErFMsS8jTxuO2vqTt4a8m3NJwI11YeZZ+sYWHXYuFOhyyLVrYzd1VyJxsMg6cD6ZFIq6pyx2ryMADW6AJ+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfkuEzQ6YrH+EqFylhxJg3/lS6XsF8Nr+kXaTZ82PeSgi3Pvyh
	ENDwZO3MXzxCu3BcJkpfPSnDH7ZlpDRdTz/+LIJ4sVW9nsrdD9iDWhsX
X-Gm-Gg: AZFdTZfHgxqGxPzONoLNP34xEJZ2HP4AcJss+vAqpq1qsQib25exwzwdY7kIwKnac6t
	HFk/7O5EGIBy1IfKDzXTg/EHkfrXqC+YG2g+eHq5w7CRAYKeXiN8RILc7JZFt6CXxZlUglTEyml
	IVBbrMsI6mOChXFvky2Rap3VoBxox9oMtqGs/+/wd1MJaDyji0sNbdJ1mCSmyIslFeft+nYSBMe
	OeIrDhc25/+5O876tj20HD8rOt+toFv7ggk61fUTWFXxNHYnfgLU3F3p47uNDeZ+8iX9OwD9ZzQ
	qmPkHq4FrjmQZqg69vu2N1ODLhfD+N9N5vxfSKvA/lF+UF/BUHyNZ3pdrYuyakIiJEUkdg0HuxJ
	873xpO1ghMoNCA1sMuInq4JCeXc6MYliKz0ar3obIFOpKqOLko0rFF04Q8+jZhn20MrimeiRv1k
	Spnm/koExNLx04itajcg1dFBXoNoDlZx2t1WNWZih8q0azZSb0vN4ry0KXRy6XHwwjVTTLzu4SJ
	vl1jpYa/e+qHZ8Wv33jR16zM8HY80epv9Op87PhHJl4OddDOjiTDk8zn5AWGoP4t/UPSl0MlbEL
	yzWlF6unvsLIl3BzXgiPQpg/Zxs6NKCHqWgScP9dDZL+YiPg614oLJJSlygURKZT+L7kvzoXlz7
	5vkcQSsQO9Odc69jykloyzx8doDjzEpNcIhjl3UKp3vMh2m/X+XXH77eSY8P0usjN/TXYxsUE8w
	3nU9TA2RyPv1AbTHVwkfef0kKKYsXhoTX25cOgIh7gSfZv5FZpFYX6pz/XyUy43pD5uVyWCP3SZ
	qJC
X-Received: by 2002:a05:6820:7092:10b0:729:e606:af2a with SMTP id 006d021491bc7-73ac8b11337mr10491195eaf.86.1798491694022;
        Mon, 28 Dec 2026 13:01:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:04 -0700
Subject: [PATCH v6 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
 needing service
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-8-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a transfer is terminated while another virtual channel waits
for its physical channel, the waiter can remain stalled: termination
releases the slot but no completion interrupt follows to dispatch it.
Capture waiters when retiring the channel and retry them after dropping
the terminating channel lock. Exclude the terminated owner, whose
queued work has been discarded. Recheck each waiter under its own
virtual channel lock; failed claims queue again.

After a non-cyclic transfer ends, the interrupt handler takes all 78
virtual channel locks to find work. With one completion and no other
work this costs 79 virtual channel lock acquisitions, including the
one to handle the interrupt itself.

Record failed physical channel claims under the device lock. When the
IRQ handler releases a batch, take the waiters and add the owners of
the completed channels. These owners still need to finish their cookies
or start their next segments. Visit the resulting bitmap in the same
order as the old scan. A single completion with no waiters now takes
just two virtual channel locks.

Take the bitmap under the same lock as allocation so a failed claim
cannot race with the IRQ snapshot. A waiter may have been terminated
or started before retry, so recheck its work under the virtual channel
lock before dispatching.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 59 ++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 54 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 79a6a88b4889..20e74fc7c144 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -230,6 +230,8 @@ struct sun4i_dma_dev {
 	void __iomem			*base;
 	struct clk			*clk;
 	int				irq;
+	/* Failed claims, separated by physical channel pool; protected by lock. */
+	DECLARE_BITMAP(waiting[2], SUN4I_DMA_NR_MAX_VCHANS);
 	spinlock_t			lock;
 	const struct sun4i_dma_config *cfg;
 	struct reset_control *rst;
@@ -348,15 +350,20 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		writel_relaxed(irqs, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
 		break;
 	}
+	if (!pchan)
+		__set_bit(vchan - priv->vchans,
+			  priv->waiting[!!vchan->is_dedicated]);
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	return pchan;
 }
 
-static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
+static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs,
+			   unsigned long *retry)
 {
 	/* Each end bit is immediately above its half-transfer bit. */
 	u32 mask = end_irqs | (end_irqs >> 1);
+	unsigned long normal_irqs = GENMASK(2 * priv->cfg->ndma_nr_max_channels - 1, 0);
 	unsigned long flags;
 	u32 irqs;
 	int bit;
@@ -369,8 +376,30 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 	/* Flush the whole batch before making any channel available. */
 	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
 
+	/* Completions and termination dispatch waiters. Failed retries requeue. */
+	if (retry) {
+		bitmap_zero(retry, SUN4I_DMA_NR_MAX_VCHANS);
+		if (end_irqs & normal_irqs) {
+			bitmap_or(retry, retry, priv->waiting[0],
+				  SUN4I_DMA_NR_MAX_VCHANS);
+			bitmap_zero(priv->waiting[0],
+				    SUN4I_DMA_NR_MAX_VCHANS);
+		}
+		if (end_irqs & ~normal_irqs) {
+			bitmap_or(retry, retry, priv->waiting[1],
+				  SUN4I_DMA_NR_MAX_VCHANS);
+			bitmap_zero(priv->waiting[1],
+				    SUN4I_DMA_NR_MAX_VCHANS);
+		}
+	}
+
 	for_each_set_bit(bit, &end_irqs, 32) {
-		WRITE_ONCE(priv->pchans[bit >> 1].vchan, NULL);
+		struct sun4i_dma_pchan *pchan = &priv->pchans[bit >> 1];
+
+		/* Finish the owner's cookie or start its next segment. */
+		if (retry)
+			__set_bit(pchan->vchan - priv->vchans, retry);
+		WRITE_ONCE(pchan->vchan, NULL);
 		clear_bit(bit >> 1, priv->pchans_used);
 	}
 
@@ -966,7 +995,9 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
 	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
+	DECLARE_BITMAP(retry, SUN4I_DMA_NR_MAX_VCHANS);
 	unsigned long flags;
+	int i;
 	LIST_HEAD(head);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
@@ -983,7 +1014,13 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       retry);
+		/*
+		 * Termination discards this owner's work, but may free a slot
+		 * needed by another virtual channel in the same pool.
+		 */
+		__clear_bit(vchan - priv->vchans, retry);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -995,6 +1032,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan_terminate_engine_owned_descriptors(&vchan->vc, retained, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 	vchan_dma_desc_free_list(&vchan->vc, &head);
+	if (pchan) {
+		for_each_set_bit(i, retry, SUN4I_DMA_NR_MAX_VCHANS) {
+			struct sun4i_dma_vchan *waiter = &priv->vchans[i];
+
+			spin_lock_irqsave(&waiter->vc.lock, flags);
+			__execute_vchan_pending(priv, waiter);
+			spin_unlock_irqrestore(&waiter->vc.lock, flags);
+		}
+	}
 
 	return 0;
 }
@@ -1190,9 +1236,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	/* Retire completed channels together before dispatching more work. */
 	if (end_irqs) {
-		release_pchans(priv, end_irqs);
+		DECLARE_BITMAP(retry, SUN4I_DMA_NR_MAX_VCHANS);
+
+		release_pchans(priv, end_irqs, retry);
 
-		for (i = 0; i < SUN4I_DMA_NR_MAX_VCHANS; i++) {
+		/* A waiter may have been terminated or started in the meantime. */
+		for_each_set_bit(i, retry, SUN4I_DMA_NR_MAX_VCHANS) {
 			vchan = &priv->vchans[i];
 			spin_lock(&vchan->vc.lock);
 			__execute_vchan_pending(priv, vchan);

-- 
2.53.0

