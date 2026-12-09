Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827452;
	b=W1sZM0iI+UjkQ5vuy4yKRSJtjLUkUozSwcnt8HHRZQzP0lh1I1viw7onhrGBOiAzSMez
	 kdVg+Gj6t0dYfA9RuA5loOYwqb3UHBgi3KnYRNMUPa8eHVWwGb/Le1emBjvqh0YUy8EQz
	 Bz5QsPfUnCoP+RWsWbHXlbBWwDOsctc/hRoOnT1ZbynqcE8bWQQvmHg/6xYqjmKZMHVaQ
	 7mzCm0bv8zspxE36nk/4B4jRiq0xboksFGDDbLTrnBADGSOqnA/43kT88Sr76ZvquZXBz
	 ZmCPVMsGX1qWfGlaXdhuQ8xmmgE7F1BhJH+KqHm7Nu7GlRE/G5pR4k81RzCVpSXtX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cdO6Szv4lpGIm2LRm55kw9msi/XewasX//JUAXaZrBg=;
	b=jOn/y57QS0SnAj6mdEsoYbyRegIDWItNr7T5LQOBbCZazEqyFZ80JRZwZDh69kmBZKtU
	 9yalJJnc/p5sPCqt96OSsjHeK0wOEBvaZ5IqJMGCRuUanWpDzwVslkLZPmf51CKJeUFpi
	 GhMMHx52c7hLgmEJgSiR2gLFGqJA2Cs3J5QmZLG75ZEO+HT4F+eBPuZ1funIZ06c0j1K1
	 UVT0skGL4iTSu3PR523jwxowA7dC/8iDF1xPnNSdxat+5CwVezDxmauwYy72c/QdShrmc
	 ENaa55NfMVsYB8hhq93HFXKlYF6FnZe4WFAISqhcNVFDV12y9hD4H9/o+m2j0Y7CIcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KM1ilDVd;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60E7606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C60E7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KM1ilDVd
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491846221ffso1055295f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796827450; x=1797432250; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cdO6Szv4lpGIm2LRm55kw9msi/XewasX//JUAXaZrBg=;
        b=KM1ilDVdyka8EG0dhQQd9zUeL9DyjHO7nQJJlQAwOnA0uCQ/B5JQCd6CRPEsth1hs4
         HxjFc3EADOtbZ6llRVonAaa5aFiIWSUVJnoaeeFicwD2SEr4yX7j/H92cUigX9DYmRKF
         0ht440JrKKOIRhzPWYMDSS2GQFs1Te+wyPIBlhyMkm4Y3EJoYbLxqBBOoeN/l/aioBH+
         srXDg3NfvEQH9vhXNurcZgbQgtSoCcmE07U7esUeeKWPeZ5d0ZnKH16Ihgv8yi/np5Ok
         bAo0dWfyiJM1+R80nUHhxU09g+MrlcrujVme5yFu4eVYHNGCJSk72AuNRuJyTc9vC7cx
         iUrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827450; x=1797432250;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdO6Szv4lpGIm2LRm55kw9msi/XewasX//JUAXaZrBg=;
        b=ZS43bmU1dVnHW1nQ2qVXnwTiI5EGBaB4HyPc7AzpobTBsVvuxXmWLJfwGJxYoUTdxQ
         tgV97T1FSlL+zDZkqcPWZZ3/5xnxiT75mrnpblJcYY8dcpXORGgj/BPtU4b4saai7NOH
         7yH/o1rNKxNgaZqVgPrKpiXIS0lUhuchGV+RQ4nG3xNjltR8vGPKdX8PeSJKy4Oy8qe7
         BEE7zn/FRgq/FIjt0kmFB74U7ZAwZPlI5kylvTJezksbIDJWEQ8UL9tL2xUYDqlFMDRE
         86vcoj/1ilih/DIo+y7ZT2XzpU9mIdYcTcSM9QEqGjtjz0UP48aQwLYCs7mzbie6PYme
         lBAw==
X-Forwarded-Encrypted: i=1; AL+hErFNpFHPqI0wXtHRz5x5S8UxVAflSfclORb7ky/vlmWIMmysix233jSj48fSCdJ6Sw8c42YR2WQUtCiiB24=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGWxDraPFSycW8/HpyRQFrvm4b0dITAtX4EjQSRloh5MrGbclx
	mc9qKmMvQ9lkG4SjFBUWv8Xc7nN5JfWZMclLFkq/E16iVSFLbeUcz94fWrYm1f/gkc8=
X-Gm-Gg: AZFdTZcfQ5ksG8rVlpGUAsjG1wqXjyIJCHdGak4NfKvGtHs9l5/B0PUkm7pMSXzGYkn
	HSFkjAjX1Bq3HmGL0As7NotXYzjSWobOimB/B67IPbkCnDguFgLRmo8ewTGDVD06NBDC7lK/CUr
	D+UNQTiELOBw6N1eHXnDpHc+WFf5I7/dU/DN2IBcCMXJxY6QxI8QxRkDUGuPvcInJmZxrSRDO0e
	eAyOZh08/OI9Y6oLnazqKCyofC7fh6WQbHZh+FUcpaNDug/kE689ToFdqpGhosoqGOxcDRLyTYq
	/WgECZTBhsFlhh9ar1tX8G7oe4atwcSZgjOKlTAlAlMHkaEuWVbbRfsC4yBexD3DSRpPpZewTvZ
	qC4YExKh2QJoZMwb5cyOuir6uLEwfBEUR6ZdFuFWqCYzyM9Kj2nJe9njorgC6xoKr5t19YeR7Pd
	0c/u0QCGaI0THaBBDx1dl91XQBrBZi/bFMFO1ObdMDmERrjDQk6Xfz0djT6x1e4WwHOgpIvZW9K
	dJFuZ0OrD5Dvz84FOIuAP9qz+p3tOlfywZr5wVv+ucffk81hReOomqo1pHgr/hOAjNGIcYkvEou
	h580wf+/ZIqTfhLpZxBuSjPJLQY=
X-Received: by 2002:a5d:5f51:0:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4e04c2ffecemr5742694f8f.40.1796827450041;
        Wed, 09 Dec 2026 06:44:10 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm6575825f8f.47.2026.12.09.06.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:44:09 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 9 Dec 2026 15:48:12 +0100
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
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
Subject: Re: [PATCH v4 04/28] dmaengine: bcm2835: Add NO_WAIT_RESP,
 DMA_WIDE_SOURCE and DMA_WIDE_DEST flag
Message-ID: <axlqLPbuTvcK6c_t@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-5-andrea.porta@suse.com>
 <axChhqXuweWTVyNN@SMW015318>
 <axliy_W_3n4D_MB-@apocalypse>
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
In-Reply-To: <axliy_W_3n4D_MB-@apocalypse>

Hi again,

On 15:16 Wed 09 Dec     , Andrea della Porta wrote:
> Hi Frank,
> 
> On 16:53 Wed 02 Dec     , Frank Li wrote:
> > On Fri, Nov 27, 2026 at 01:21:54PM +0100, Andrea della Porta wrote:
> > > From: Phil Elwell <phil@raspberrypi.com>
> > >
> > > Use bit 27 of the dreq value (the DREQ cell of the DT DMA specifier) to
> > > request that the WAIT_RESP bit is not set.
> > >
> > > Use bits 24 and 25 of the dreq value to request that wide source reads
> > > or wide dest writes are required.
> > >
> > > These bits are only interpreted by the driver, which translates them
> > > into the corresponding bits of the TI register (or of the info field of
> > > the control blocks): they are never written to the hardware as they
> > > are.
> > >
> > > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > > Signed-off-by: Phil Elwell <phil@raspberrypi.com>
> > > Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > ---
> > >  drivers/dma/bcm2835-dma.c | 22 ++++++++++++++++++----
> > >  1 file changed, 18 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > > index 5a9854a3c08e..7bd1fbb2c36d 100644
> > > --- a/drivers/dma/bcm2835-dma.c
> > > +++ b/drivers/dma/bcm2835-dma.c
> > > @@ -154,6 +154,18 @@ struct bcm2835_desc {
> > >  				      BCM2835_DMA_FLAG_WAIT_FOR_WRITES | \
> > >  				      BCM2835_DMA_FLAG_DIS_DEBUG))
> > >
> > > +/*
> > > + * Flags of the DMA specifier to be translated into TI register bits. They
> > > + * are never written to the TI register as they are, as they occupy bits
> > > + * which are either reserved or have a different meaning there.
> > > + */
> > > +#define WAIT_RESP(x) (((x) & BCM2835_DMA_FLAG_NO_WAIT_RESP) ? \
> > > +		      0 : BCM2835_DMA_WAIT_RESP)
> > > +#define WIDE_SOURCE(x) (((x) & BCM2835_DMA_FLAG_WIDE_SOURCE) ? \
> > > +			BCM2835_DMA_S_WIDTH : 0)
> > > +#define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > > +		      BCM2835_DMA_D_WIDTH : 0)
> > > +
> > >  /* debug register bits */
> > >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > >  #define BCM2835_DMA_DEBUG_FIFO_ERR		BIT(1)
> > > @@ -617,8 +629,9 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> > >  {
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > > -	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC;
> > > -	u32 extra = BCM2835_DMA_INT_EN | BCM2835_DMA_WAIT_RESP;
> > > +	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > +	u32 extra = BCM2835_DMA_INT_EN;
> > 
> > why remove BCM2835_DMA_WAIT_RESP?  or previous is wrong for extra?
> 
> You're right, there's no point in moving WAIT_RESP in info. Even though
> it should only result in a performance issue (waiting for the response
> on all frames instead of only on the last one), there's no point in doing
> that.

... or so I thought. Checking downstream though, I've found that
there is one specific commit that fixes exactly this (moving the WAIT_RESP
flag from extra to info), for no spcified reason.
I guess that not waiting for the response from every frame on a multi
frames mem2mem transaction could led to instability (or maybe saturation)
on the bus. After all, waiting for the response is already done in slave_sg
and cyclica as well.

This fix is needed though, maybe it's better to split this patch into a
separate one dealing with only this bug.

Thanks,
Andrea

> 
> I'll add WAIT_RESP on extra flag.
> 
> Many thanks,
> Andrea
> 
> > 
> > Frank
> > 
> > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > >  	size_t frames;
> > >
> > > @@ -648,7 +661,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > >  	dma_addr_t src = 0, dst = 0;
> > > -	u32 info = BCM2835_DMA_WAIT_RESP;
> > > +	u32 info = WAIT_RESP(c->dreq) |
> > > +		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > >  	u32 extra = BCM2835_DMA_INT_EN;
> > >  	size_t frames;
> > >
> > > @@ -700,7 +714,7 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > >  	dma_addr_t src, dst;
> > > -	u32 info = BCM2835_DMA_WAIT_RESP;
> > > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > >  	u32 extra = 0;
> > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > >  	size_t frames;
> > > --
> > > 2.51.0
> > >
