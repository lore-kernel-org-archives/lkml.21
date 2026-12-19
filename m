Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665007;
	b=e6I/PqMqZXWGqMzDGuQuJdH+OO2qMRXveidjCb6GCDTovFEYao1YL3Oi/wO90QVVlF6I
	 JrIRrA7zpj0xhLs5lnMOUuLPALF9A3on/lNaT583tq3KKA8V4/Op3/GZABypyf0sjFrob
	 iMzq8fGGwOfn57UwYh1hLoQDzI4mUO7xo5GnUex27n418ZK3cJMTZzTK3Uz1FZ8dJSJo2
	 JcR3F/xS8AvIIhxjzv9hFBl9mN/rsEjo6jSAA8oDKEm+nbzlqNMZkWad5uVyI+pCCcuAV
	 QVn4ndGCV/fkluSiat9zWupeBEPYGLwIiM1koTISFVjRTZuFIgbQGLnPiMkQYyRFl/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=;
	b=vl7q1PdaW5peLJ+qM3HX2xm9QbzkGANnCHfqTNTy+jEPmlHxYjwNPUgSvkNyBQaHopQI
	 2pk0CfR/oHFQW6WP6mDkXNjsLCHu969XtgLqdf2MuHULwwNxL4nf8W2W0l3a49XbWAY1z
	 wJlYn09eFIf4nCt6mDmJxuioDboP3tHlclF5MmhIlEsfxMbTC6gsSuSyvecDTKsZzKODH
	 YYCqF6gybV1ropQ0EL6tSkzgjpmGjOzws+hpQgDO+A1/1qrLx32MTGUe4LCbsFPJBTzd/
	 QiQMksxy1WGKZBZCvOaWGvR3NzSXKFHOvrz4kycvD98iRxhDwjoadUpkDwaMetb147w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChYUom9j;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D021606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D021606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChYUom9j
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8643e92736eso1741419a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665006; x=1798269806; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=;
        b=ChYUom9jfMNQsR3JAGir1MyfC3JDweGOnl7BC41UDq9ov38BX91Mh2Z6pjPxFQiN/z
         zcsjAc1unVoKyTyrKjLM+6D0KnxmiSuau+RpFqdUXTXmXzwb+bgHHfHwzoOnE7SUuxpR
         EgTdVhulc/Cd7S8kIitPugj0hd7ZDFpRHCV++e4D92+RhSsCPb6ECj/+FqcgCzmRJIeG
         ahhdJsWDOST0vrGxAQaeV3dSefIfx1sY5JPZJQJkb+TtKD/7axFwin5newNc/qYHk9DN
         ZqDzSvUeA70/zRFdwSTAF98jLRDQ6gC+TuFctRrjcRpY5clsvJ35P3pX2qxYvLHIz4JO
         DYRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665006; x=1798269806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=;
        b=r6bQBBgN3o62WUeuHtD3ugGMZk2Mq84XGdy5rEiZHQRL3vO0bvi+Ei1u1SHgQKBCeo
         EBPp/mGPg+qqXmZuZlg/MyEM7qSPna/kItEwDl2YUpyymd40sl9Sn7f7edjgZFZVuYrU
         YqU7fOoyiji0jdmmdUSzWcsoxJ5MwdWIr1sn2FSy8LTHjMDZO44HUPCWxuBaKXZPl0t7
         vxyfeodslxLOS3E8QPZ+GIo3kx9/2DLSq9zfQm62KDD7X9cEWS3ONM+zZdtNu9KqfK+h
         sZDuNnkFYTwU4jt3LTxmQSqGDwBhndDr1EW/vRiM/SqXVTc9AcCML73LAEOUhSMwx2mc
         Z07g==
X-Forwarded-Encrypted: i=1; AL+hErGA8cxHbGjIL+PuK9FCYQoASrO1hny68o8ktYhAqZsapRezGIFQEMemifecogh5gQh6/kK+aIJ4o2hmc24=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDJN+Ss14F/iaaSb2E9OJHoH2K/hl2YGfFUvRII19JYAwajYyn
	AN82ppn8RDKpJSq5XMXHjvEFVdOwVoPJ2rk5hURvk04BWUf0rSRcibVr
X-Gm-Gg: AZFdTZc3p3g4sfOQYd9OQSzCYPEkAF01kfELUuNKhv46eSATX5WDbbkI0If0vzShqal
	B8WanZXZYSKwGSV4Nz98qVTPUhyt/74vXq8aOXBaWQ7u8fkAwY+x1RG60d7trrOJujkO2Puxtmp
	EHv/Gv7Tj/+UiNPcpsNwEBV7OcHZVWrTwQHT4SV8o+OG/lVxvruDj49UXLw1SM8RsKN3vBMmNc0
	IwSKl/Y7X5dIEbGiJbZucdQPUFgp6G9XD6r6lUxoDCXqkTYn9a/DI0dXKOEc4vv2bVAskz2Rsl7
	8CL6lK35sL+mogxCKQyzP3c9KXHdENFsER65pSr+n7DlaQbSP0f7CQjwryK7r5RmWBASxfTUvM3
	4GXpYp6ionym8uaHhuEsSZ7Pw+65cBvIMb8d5oYp8U4/01t4+auP8dZneNXt1ns78u/O/o1J2jm
	4ODBV5LU5p5/AlSoY1/ZOpWqFyNK5sEFVfUa6wBqHjsPweYhQ9JO2JOV6qaYO3iB6p4WHJH36Ud
	29QEG3Vn8xAxeZgfa90sO3Q4DXtTUZjgi3ANc8ycjDgFAFe0rlKgm5ymmTu0peZHY22r49Up2Rq
	LCXAnOr0QK0B1Z+NHQZf9ScTLcrnmnU3oPLgvC3wuYclhl5DC9uTWZMY60YTWd3dmrsyIfzVQva
	Y9cgJulO8Nj9ESfzR7P6xSQfT7MunzBjsjRLpds6skOakoUE067P5u4VchnDkAZh7etnFbfU0VC
	Or39a45UI32kFDKLTKQhbN7XLABWQSs/KT4Xr7kKMgl1oxUFQcLuVFnM+u46noYanouwfu98HhO
	do=
X-Received: by 2002:a05:6830:2b07:b0:864:45fb:119e with SMTP id 46e09a7af769-8664ba7a043mr844300a34.11.1797665006197;
        Fri, 18 Dec 2026 23:23:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:13 -0700
Subject: [PATCH v5 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-8-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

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
cannot race with the IRQ snapshot. Leave the waiters in place on
termination, which does not dispatch work. Failed retries set their
bits again. Recheck work under the virtual channel lock as before,
so a stale bit after termination or a successful start is harmless.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 43 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 38 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 911d6e6fd315..cd88668b517d 100644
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
 
+	/* Only IRQ completion dispatches work. Failed retries queue again. */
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
 
@@ -983,7 +1012,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       NULL);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -1190,9 +1220,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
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

