Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379423;
	b=A313zAcN9I8nQZ8w0JzzzRuQFoLR6R39ynIc6lryewIlWXIGgQrAe6c9aToFdZWR2kq6
	 RGvXpYCKmqAKmseep/RU5raRDDjdaG8YxvSrr1yHzqfrym/vBsbS5Q9WfvsRvsP2xBBFY
	 XKXb4W9mGICCAViFCigDwkwP6l9A4d2lgkBEH8Nen1D7ABh6IvyirHiIoqTnkCE+82yjN
	 VlB7jS7wO/VyyBNJoIMyVGCr0Y6kyKo82Z8hp+XGscNnxz8itUsj+OWYSOX/iBOOVXA+i
	 jaE5L+9k8aw4URVmgtPpw4PaAHsoysV8no89t1EiBmuPpJmVOpSrcKXtrQ1AxO6T23g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=;
	b=ukBmjGGULzcUrC2vMHo826iq0YfIyVt5ACMKr/rUr8hGL8HnV9Iesmttbes30lYGlZ01
	 h+LQhcsgvplMLHU2+7hBbhz5Enrs7WxbhpzIjJyTMX9XjnaCn5ZRpNAzMzNVuYWElUjIS
	 C3fDXqx83jXPNUE6SW2yEG1I1gvC2C3P3o7oFpHZFnunGg0RRkEhz1BAtygZQdlirDsVs
	 wWEmMDhVkyZamZxIN3VWMPh3MWEe/8tRrNp70zToyuXW1ocANobHziRcg2nlkjLdZFqse
	 aXRV2VZvE+ZVtZG4SNlg3tkYbVor19ccqCXgZxNoXHsgRJuNetFCqPO8RuzP8Nyc8pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6B9hQ5E;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C1D606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C1D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6B9hQ5E
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8654be80da9so877921a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379421; x=1797984221; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=;
        b=c6B9hQ5Enz476676sau7BKb4ZP2H+m1F3I4R4PRKwIEj31O+lNLsYwo9JT4j56NLDj
         D3H6pHDHYTHNm0WMz+EU18K8RpwikSRIdZfb6CIA0Zi/6Z1oLQZ32u9cBP5UnsMSvTG4
         beUOfowVLWKpmbMEiAu8DD+Hak8B61ibUZRVf7SGfLYhlb3nPAOik79dLaXmJcpGIKxF
         6cdfqll0rbz9KuZyQvyRHOcQOanIvU8vL7kpeu8ZghQ0ake8jCV2zCTCwBPD6nWCUrri
         fzj+8rDzUc74Qw60uQ2tZdGCVuX4Oha45uGjI5N4kFN45PJTuOwZXZlP2eVgO1B3StHE
         0Aww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379421; x=1797984221;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=;
        b=PKxQaIcrXVS7s5cLV1yCH6PToajvoTXxJnbPqpiAREm+UFDrin4q5fiBHHCA7nSX1i
         /tGDKpn/vNtQAsbWBWNaRTIY924/dFfdbNOJQmjlDhS+JKCX0aqpc5KEnJ0O6UVL0NtH
         VSIUlpIYxSFNoaJlpJt4Ekofndj4rAw4AGN/80znerfzVW2Lxh03gRkUFL6aKza5/Iu+
         lRIQeeQacDmBbV2WA9tripfA1n1qIPqsAcOiov9Q5bThBnkTVnydOIs1c9eoaiH9FalR
         TiiFli5ZqZFJfzzV1U0FaMIefIu00WICg8224KQRSHJxa0EjfXDR/6gADOwvljoRKeC8
         HM8w==
X-Forwarded-Encrypted: i=1; AL+hErFGqo9AE199mLAH0NNwjUIa/3g9XBYu1KkUlcmrIbG4StDCtnkl13C2t5FCKGKn+5JZB8+ziJWkW9H+v/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt9KLLZ4BsTbkFcFj1YPZ7V3c9Kek/TTBFmRjVqd1+2qbHNfsB
	9JfAKyFjuySaq8pFGtddQSt4s5a1x/dtUvlFBZoixl/Yj8mOAQF/YiIw
X-Gm-Gg: AZFdTZfW6yv17rHDarknSJmy8vvwiqMElX6KayFyaODkFr87B7dFxLxfnsYgw+z2t2Q
	FZTBMRZ9BCndhh2TtqW/33uu1/SeRYfNGVHb4NIA5TBKljCbDuUbAZExI6u9mcT1kNZ3cM5aVvS
	jyoEX0bY9les02SdgyBs+4J6VZf5IStBBsPgj06/iQwd6dX9pXFXlmh10kEaMT2prlv5oyjpGlY
	PLUHbnADEfBDH+mbbYh4fgssXC43FiztW/S7sXYkaEeTy2YmxMJuyMmB2T54yXkBLzMJ3qEexwl
	ZrWL80A0qP8vZhnDyBtw69pGzTF5z0E5l+e/a03F/tKaimZF32CrqCToEG2GRcIq0KXcyiWcdpq
	MEDAgLjI4AwnNFpKUqt5Ky3dhEecYr7yYzbQTYiOoYM5CRI2mfrBwVu3/tuNlQtgGfVPnqCCSoR
	8kB6puESQ0u0op+WFgGAhbsOq94a26a5bzZApneklANZsz7wM/ZfLspjV9QpkNIwGpGm49yhnJI
	2WSbYhzn9G4UQmGCV7+bGOsESwU4tB7KTLBFZL3w+MKgFqRtqokZXCCIfU7Pirf4y5jX/CUcwbw
	fAdQSSY2K8DS/AIhamarDnFvoPtnPMaNP13KIFJJg5qHVigDMuhPcB3pe7n7jrfndtOJPgCdYCi
	5hXsFhObozcjJexkRnvDFvEosfGjGGspDHXvROAoxrbage4/r6OSWgkF//Y6s47xW2ayGYDYeOg
	SJ2n7TJseiRl24wXoO30TtychWiE90QPD4NBDWdKeO/6GPUzCoEbbzX9vplM+aXfcM/te9PwDH3
	RDxDuyg3syCxzY8qe7POHAZ
X-Received: by 2002:a05:6830:3d8f:b0:864:9b84:7a88 with SMTP id 46e09a7af769-8661ccc19ccmr293008a34.21.1797379421267;
        Tue, 15 Dec 2026 16:03:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:08 -0700
Subject: [PATCH v5 09/16] dmaengine: sun6i: retire interrupt state before
 reusing physical channels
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-9-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

Termination stops a physical channel and drops its owner without masking
or clearing its interrupt state. A completion latched by the old transfer
can therefore be delivered to a descriptor installed after reassignment.

Mask and acknowledge the stopped channel's interrupts before releasing
its ownership, and clear pending status before starting a new descriptor.
Keep these register updates under the same device lock used to sample and
acknowledge interrupts in the handler.

If termination frees a physical channel and another virtual channel is
waiting, schedule the allocator under the same lock. The waiter can then
start even if no further interrupt occurs.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 18a256972a67..9273bd438764 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -503,6 +503,11 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
 	irq_offset = pchan->idx % sdev->cfg->num_channels_per_reg;
 
+	/* Do not deliver a previous transfer's interrupt to this descriptor. */
+	sun6i_write_irq_stat(sdev, irq_reg,
+			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
+			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
+
 	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
@@ -987,6 +992,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
+	u32 irq_reg, irq_shift, irq_mask;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -1008,9 +1014,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		writel(DMA_CHAN_ENABLE_STOP, pchan->base + DMA_CHAN_ENABLE);
 		writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
 
+		irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
+		irq_shift = (pchan->idx % sdev->cfg->num_channels_per_reg) *
+			    DMA_IRQ_CHAN_WIDTH;
+		irq_mask = (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) << irq_shift;
+		sun6i_write_irq_en(sdev, irq_reg,
+				   sun6i_read_irq_en(sdev, irq_reg) & ~irq_mask);
+		sun6i_write_irq_stat(sdev, irq_reg, irq_mask);
+
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
+
+		if (!list_empty(&sdev->pending))
+			sun6i_dma_schedule(sdev);
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0

