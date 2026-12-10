Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904068;
	b=i+97KJk9UUSfLgznqZRVq1DKDEUM3x+KJkpc9Ftk3RujU83W7i8ZJES9ySz68L27HNKr
	 MjYzQRZ4EK0NwAOpu4BbTXJCucc51rqxwgnSOAMj5yzrfnhdhhWeMzCcWN0R3F19MSfy8
	 Qv+MmZCNHXyCkN7rOQG7NA1kIR9E53O3LUdjZrA+AiI4gieFCUczfaLWHgMm/2tmOxYSr
	 C8wKpp4nUajw6SFZcGfb2nsmyROI6sjR6reU8PI927Qqgi2c2zoyNdVBtLNe48wHn5qyD
	 ChqkWMWKatsU/G/0C6ZyVmcPt4Ov0z+eUmGbUcMY7bEcbN+G6c0i4jajDe5z2Dakemg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mQ3agzZ9iWs9jiijywwcQ7PjnsUrlGgnBCJciUlaZLA=;
	b=YATEWugHpvBYtI3BRMNG7he64SxqYXLh42xLyF8qnxDNc6EUyFvWVEbuv3a+9Hq7/2D0
	 gRSgc6yRC/pN/NeJ7Z6/fLWnHt8AKu8L+xpQfPr05g/K758QejJ96veWwleZE8t7Rzu5+
	 XdIfyeu/gmKwNSUYm0LYnQLqz3KcW+5q5/z9vk6ToY/fwhU5DDl+4tNR91Oc4mAHXZBo0
	 t2f80XWEUVTRerh23nfLbedLWrTdT9+BJT5ogMQuzrFjw0On7kgj8To9KwVFVNuYd89ht
	 KRUqrN3qhpehhIQSX8jdm859vf1V+WhQrFgmAC2ccCsDJ2+NSyYnijzzWfYtZ3JLPww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RDbHXNEA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48A8606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48A8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RDbHXNEA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1235899f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796904066; x=1797508866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQ3agzZ9iWs9jiijywwcQ7PjnsUrlGgnBCJciUlaZLA=;
        b=RDbHXNEArjGcd1jU1jDi4ggw2jONK8fxPCwjpJROnu3rP/9qV+uwvRscgfFonLl1s7
         7Y59lLNR4kekvelwzT96T4KKTNDP55WquIQhb5y+nY7Q21gIf7ouT5zGFhy9mvhk9UVx
         PSoxoXIGn/FmTqzVPzlBCik1+BqBrDEBuhOpADALCg58DLAp7+sWzSkJiKG2uZ52iJ+V
         IHtIG49GQtOUaZ1/oqZFaLoqd4FZxUtdJAsTYtNiKvON/Wy2KF+d5l1+OqB2VI/yeUxf
         lLWaCnQf7wYCzUWdXz2jiIfquhcgdBHuq7uwrFIlQhOMDCBGzcdKx/gp7eJQ2jcTtBGs
         QdzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904066; x=1797508866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQ3agzZ9iWs9jiijywwcQ7PjnsUrlGgnBCJciUlaZLA=;
        b=DWgNO9mtIOPbE4tk8bxAYKmVykXqfEveHg8cqiB2aUTMIf5n2TU8GRlexLzQkEH/dJ
         wXmLS3yNMtoymRCW3fhZ3ZCW9UIMSYpNeF8P1Xxq7PsY3GlGSIHOZ9IwbU5SxmnVp/mY
         RCfvvamGnKxquZr92C4katLdQWMOZ9sE4f4e2Sl5ZCAxDfcxnYoBS3YyS1Gfjw9Kxcel
         MwfMb5CQZ4nxGUokDQgbwLJhP3vC8zp2OXNkIiLueNv6/AMRbgr0VDzpdIn2+0nHDyf3
         MohpYnBKT23WamE1WXVM05aiNfFm7eL3ZK+DUuOtbXr4Zpg5eZW6M37MxIPEBgbSgs9L
         He0Q==
X-Forwarded-Encrypted: i=1; AL+hErEkvjbJ5xkSZgT3HGPE8r/ssubSUkUpl1qo+AGWHoUCaCxZvr0rpQzugFCRxrwK8ZHFaF7iRNG15og4gXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDUlV73njNFW8Vooog+4THuVX9eOYPwP6tyk5m8liOm1hb8HbL
	UjsFZnJbvklDuLxbfNAaemMxCrSoZWyXxHhu7/rCyqzhG/PSk9X71cmcRng/QvzlqQQ=
X-Gm-Gg: AZFdTZeFcaYJk72SDjLKaapC/Lj/H6uNtwf0XMHm/ImVx4xHuM+FRulKIwn1iLUJx0e
	mHLJyAHSud0AnG5fo5gHXPKCGnjWt5H9Yfl7MVMvOZp4GhgeUlonjSZQeDw9+p6Apin79MwPjFs
	y8t3sIiuFNOvaLGf9fG7LZ5DUhgeHwlCG8dl5VmS7wG5hmSXvO2lNG7W3AN8AXGLp69c6SFjucK
	wtrFFwBa13FqwrZRDphzA8o9+9OweRwgdqkB7PSGXR52nwn3GH/FOn8xiZZrtrTCYhPGynjokNA
	5/RVxiwA1Sxf7XALXmc8LPbecz7yTBIR0aqwQeSVD4rWCh1oQu3ZxAn1Wz9QB9Us01sbVgdLPTB
	M366Hf3m8xGfXJD8DqT1dNv4k9kjGUNqJz8AdL6sMDcJSpYMpxdunqiojeIu9G8NMt3Eo0EgQ7e
	YKsVY8oMaS2b9BVvrQAGz4xDPYdeUQC3yW96lccZyWGGNSBviWohAUrUybFzwGFoxritQwqHBiB
	o3HqjzylSE9Q4pPC3U8ZftYxBNZCUvH73qIamKV9T2Q+Y8+OH64DrZiLb/rLVZD0Vu2QnFxv+6k
	2fL+KuNUQuwtiSf8umuq3J3OBdeuvA==
X-Received: by 2002:a05:6000:993:b0:48d:f9dd:e3df with SMTP id ffacd0b85a97d-4e046db9c60mr10006935f8f.18.1796904066063;
        Thu, 10 Dec 2026 04:01:06 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e2b27704a2sm1147546f8f.47.2026.12.10.04.01.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:01:05 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 13:05:08 +0100
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/28] dmaengine: bcm2835: Support dma flags for
 multi-beat burst
Message-ID: <axqVdCya06yQCp6s@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-6-andrea.porta@suse.com>
 <axCioYSJjW4EAXd8@SMW015318>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axCioYSJjW4EAXd8@SMW015318>

Hi Frank,

On 16:58 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:21:55PM +0100, Andrea della Porta wrote:
> > From: Dom Cobley <popcornmix@gmail.com>
> >
> > Use bit 30 of the dreq value to enable multi-beat bursts on a channel.
> > This improves DMA performance and is required for HDMI audio.
> >
> > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> >  drivers/dma/bcm2835-dma.c | 12 ++++++++----
> >  1 file changed, 8 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > index 7bd1fbb2c36d..d65a93be5fa1 100644
> > --- a/drivers/dma/bcm2835-dma.c
> > +++ b/drivers/dma/bcm2835-dma.c
> > @@ -165,6 +165,8 @@ struct bcm2835_desc {
> >  			BCM2835_DMA_S_WIDTH : 0)
> >  #define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> >  		      BCM2835_DMA_D_WIDTH : 0)
> > +#define BURST_LENGTH(x) (((x) & BCM2835_DMA_FLAG_BURST) ? \
> > +			 BCM2835_DMA_BURST_LENGTH(3) : 0)
> 
> look like burst length is 2bit, why only use at bit30 to controller it?

Actually, the burst length is 4 bits. I agree this is a little ackish (just
like all the other flags added to the DREQ cell of the DMA node, as already
pointed out by Stefan), and we should change thisi to allow for all the possible
burst values. 
Moreover, this is the right moment to do the changes, before freezing the DT
bindings which are ABI: those flags are documented there. Regarding this, it
would be great to have a feedback from a maintainer to this:
https://lore.kernel.org/all/axa_JW8F6yQPeZHX@apocalypse/ - should we move the
flags out of DREQ cell adding a new dma cell? And in case we want to add the
new cell, should we maintain the downstream encoding as a (undocumented) fallback?

We should also ponder about the cons, and I'm not only referring to
compatibility with downstream, which is a desirable 'feature' from the
user perspective. Please see below.

> 
> why not use dma_slave_config to set burst length?

We can easily implement the maxburst field passed via dma_slave_config, maybe
falling back to the proposed ackish beahaviour (if we decide compatibility
is important) in case maxburst is not set by the consumer.

In that case though, we'll have to fix all the consumer drivers:

- bcm2835-i2s.c: it sets maxburst=2 but DREQ threshold to 1, which is a bug
  to be fixed. 
- spi-bcm2835.c: dma_slave_config is allocated on stack and maxburst field
  are not initialized, so the DMA controller will set arbitrary value for
  the burst, causing all sorts of havoc.
- vc4_hdmi.c: it also currently sets maxburst=2, we should adjust that value
  based on the SoC: 1 beat on BCM28* and 4 beats on BCM27*, presumably
  discriminating based on compatible.
  

I think all the aforementioned issue are quite easy to be fixed, please let
me know what your preferences are.

Many thanks,
Andrea

> 
> Frank
> 
> >
> >  /* debug register bits */
> >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > @@ -630,7 +632,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> >  	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > -		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> >  	u32 extra = BCM2835_DMA_INT_EN;
> >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> >  	size_t frames;
> > @@ -661,8 +664,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> >  	dma_addr_t src = 0, dst = 0;
> > -	u32 info = WAIT_RESP(c->dreq) |
> > -		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> >  	u32 extra = BCM2835_DMA_INT_EN;
> >  	size_t frames;
> >
> > @@ -714,7 +717,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> >  	dma_addr_t src, dst;
> > -	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> > +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
> >  	u32 extra = 0;
> >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> >  	size_t frames;
> > --
> > 2.51.0
> >
