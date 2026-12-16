Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438660;
	b=AWxWEPIRa+gC1jAY04TIwd9I8MkpqF5qn53NK8XTiL2r6neZvHH0evVgjmpDwWSmIiTo
	 xr5+e6ow8lrLee3eu5RXBVMwZAfD+HA/sTz80fKM6QuvSNuusECZIcvyCfSFO3qYzVOzF
	 yKOWqPoGPMRZ66va+WUxjJOr1KGj0VMImDDxSQgTPAzPEibH5Avo/ElFvzwMtq1RX4NOS
	 ty25UYU8EMaZ34JC0EJFDgThsNu3/m6xIcyrzzXwM1jfMASGrWuntlXtBc9YfHOWfhi32
	 HmITxIYVRvPCey+6NCA6t0uLIN8652wo8ld8NDxUw02OumVQCcOrJg90BGEmQKIDFoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cGf1eD1lODSpbSgJEEY6nx/13Rql3tG3fQl4lvgy3kA=;
	b=jTP7unjOk81JeWvNQah3UQa4f1DXAIyo6UnqRu8BivJObnabrOCA2NxXPhCrCbrV3mwx
	 aQlBQ1ZSIXB3+GyVOahUNbw9RdnwOU1Yvgt9j5i/3eiijwOT9bbE3YhQpIrTtRVJHEIqW
	 sJ2BCp+nQx0biZpc2pg0noRRA4yY9h1qhGhU//+2yf+CuYjXEPkQlE86uVd1fAuuWA1vE
	 DcXpMxyv7UtY1iRZ9/LpPo7rSsuUUq47s0VM1xIbaqqW4+2lTH1GUcqsBUk52UdixKuSc
	 9t4DQcdWFTZdDS4kPZtv6YixYuowv0biDJ/YTBTGuF6jEUzOGz6ZYqAjELcUjWuzbug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VBqUs76H;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A50606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A50606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VBqUs76H
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1165803f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797438658; x=1798043458; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cGf1eD1lODSpbSgJEEY6nx/13Rql3tG3fQl4lvgy3kA=;
        b=VBqUs76HpIKQ4Engpe0q0YKqu8sPTCUsnUeZ0BM7U9l/VuMKkFhyQK9HqE4jyE6Mbw
         z4XDFhPZnO3Z+tqsB/TLuOLOjP3alVJeblAm5+U4e8hj5/uBkzVlHUV5XdwEtm7Ps7ch
         p9f4Ld8nCa3CwYGiL6d6bjHHIlyn4ax4mEHuScfmS0U/LFDMTlp1rnVa2ZBdZlnk0Hxz
         /1i7X8ylP0LcQ3gxVaSkNQ5hAl1SukRsLuwvW8rTCwo1b5PsmonuU5wYVhjLdMSXEyJf
         SsmK7drYbxvTHz+0IUe4uRO8jX4JT9gD3s/3VDYKrlG9AKM7HxqnsOMTDgMMu59wNcDe
         MCbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438658; x=1798043458;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGf1eD1lODSpbSgJEEY6nx/13Rql3tG3fQl4lvgy3kA=;
        b=re+VJscVf+/WnIRx9zwNA1su0cAvG8hnbAEluUC+AS+CNg1VTD6DmAkFWxQwZRhsK5
         FK9CA5a9i4Dpj6gJ7LVvlijrA4w5lSCEUI5CuxFaDIIT1MWciDzsrmwg3LzN/tYmUIBL
         da81zTMwyJ9Vl/ZqxX5mveeJuChC6p7UI3KYQpACgd2KdIw967v1A7Hc+zArLMvD5/u9
         iiVUKHoMVkZ3xuGfihefuaDMlt40ZuoDGl/M15fjajYRrkz/m2s0RjiXan71Ef/9/Q15
         4Ujzx+jGFA3fuprxA5ak0KvPgseqNySuNwOGmIv+lND8/8Wya4QOUBuAOamvf/QNvLFT
         7LsA==
X-Forwarded-Encrypted: i=1; AL+hErERFlDU2wd0+/G7NCVEwxf1fhE0+QHcWUP45Gh5zmi5OCWIGWprWKDnX9z+YUFFDroYHpq7irYsrbZbIWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkKlIVbcuYJjS95xe/iIMi9TNq1Ct9RA3i4CPOK5D6giIHX6bx
	n878AI09gjiHIh90mgot3povXMyBSBYk72HX3AGZ41P8EswBCns35oiOY4U9ixEiWnA=
X-Gm-Gg: AZFdTZdNdNBnfgfyC6MbOS1ofWeH/JedgdYOqad9S5HpasHPcTktfTn6BjyCUpwigh+
	9MFZ4f5EVx4Uv8ehCK3cmS1r2QWDtEQZgAWNcs4AJhVVd+v/cOIb5e33kl8BWqn9JQZacIxrAQc
	QO6cc3sDdpBF+0qeLUULxd211IUkTpmJXqXp8Lc3z07KjSYwGjQc1C5c2j/ZIf3ojaxOPUCrVBK
	MERV3GT6gHhijA46WspjiU6o3+bWX9gq3pPDq5ukmwJVD8k4zQvQ5ZD59TZS/hLIBYxu9bwwtY+
	sAaL4WgbkQkNnsYKRn6muBr/dhAKUb+VeUFFixEqYDFrpRVs39Kk9VFVbngFIz9KN/aopv0NmJL
	7bi7ubY789BLVFq3tOws8NpDyUvVTYhRIwMItOKaiQ/AEjjBqx94t8zKbzc5uDC4w2mhFGz/VSo
	3pGq1aHpuYb4fZjNWJHMXVMlBw5acVbwiBYkSVt9fwatoHE1zJkHlhSGJSKrGvwF9gpCmzt51fR
	E+TLfmisBuC7f5pMhUHE/xd/k0V9cOF9SBXAFm5Y9Lc2UxtYOIcOHwSRT86fWaieHtlxs1UYMJP
	zQSfx2qSu9TbNCxsa9mLzhESdVan7r6OYLoFupmTTKLKKOy3Sg==
X-Received: by 2002:a05:6000:4211:b0:492:3176:3d6f with SMTP id ffacd0b85a97d-4ea5de0967dmr6275122f8f.47.1797438658208;
        Wed, 16 Dec 2026 08:30:58 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm8009802f8f.29.2026.12.16.08.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:30:57 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 16 Dec 2026 17:35:03 +0100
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
Subject: Re: [PATCH v4 04/28] dmaengine: bcm2835: Add NO_WAIT_RESP,
 DMA_WIDE_SOURCE and DMA_WIDE_DEST flag
Message-ID: <ayK9t9H5s7O3nAnu@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-5-andrea.porta@suse.com>
 <axChhqXuweWTVyNN@SMW015318>
 <axliy_W_3n4D_MB-@apocalypse>
 <axlqLPbuTvcK6c_t@apocalypse>
 <axxxP6H1wmOuK6mN@SMW015318>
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
In-Reply-To: <axxxP6H1wmOuK6mN@SMW015318>

Hi Frank,

On 15:55 Fri 11 Dec     , Frank Li wrote:
> On Wed, Dec 09, 2026 at 03:48:12PM +0100, Andrea della Porta wrote:
> > Hi again,
> >
> > On 15:16 Wed 09 Dec     , Andrea della Porta wrote:
> > > Hi Frank,
> > >
> > > On 16:53 Wed 02 Dec     , Frank Li wrote:
> > > > On Fri, Nov 27, 2026 at 01:21:54PM +0100, Andrea della Porta wrote:
> > > > > From: Phil Elwell <phil@raspberrypi.com>
> > > > >
> > > > > Use bit 27 of the dreq value (the DREQ cell of the DT DMA specifier) to
> > > > > request that the WAIT_RESP bit is not set.
> > > > >
> > > > > Use bits 24 and 25 of the dreq value to request that wide source reads
> > > > > or wide dest writes are required.
> > > > >
> > > > > These bits are only interpreted by the driver, which translates them
> > > > > into the corresponding bits of the TI register (or of the info field of
> > > > > the control blocks): they are never written to the hardware as they
> > > > > are.
> > > > >
> > > > > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > > > > Signed-off-by: Phil Elwell <phil@raspberrypi.com>
> > > > > Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> > > > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > > > ---
> > > > >  drivers/dma/bcm2835-dma.c | 22 ++++++++++++++++++----
> > > > >  1 file changed, 18 insertions(+), 4 deletions(-)
> > > > >
> > > > > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > > > > index 5a9854a3c08e..7bd1fbb2c36d 100644
> > > > > --- a/drivers/dma/bcm2835-dma.c
> > > > > +++ b/drivers/dma/bcm2835-dma.c
> > > > > @@ -154,6 +154,18 @@ struct bcm2835_desc {
> > > > >  				      BCM2835_DMA_FLAG_WAIT_FOR_WRITES | \
> > > > >  				      BCM2835_DMA_FLAG_DIS_DEBUG))
> > > > >
> > > > > +/*
> > > > > + * Flags of the DMA specifier to be translated into TI register bits. They
> > > > > + * are never written to the TI register as they are, as they occupy bits
> > > > > + * which are either reserved or have a different meaning there.
> > > > > + */
> > > > > +#define WAIT_RESP(x) (((x) & BCM2835_DMA_FLAG_NO_WAIT_RESP) ? \
> > > > > +		      0 : BCM2835_DMA_WAIT_RESP)
> > > > > +#define WIDE_SOURCE(x) (((x) & BCM2835_DMA_FLAG_WIDE_SOURCE) ? \
> > > > > +			BCM2835_DMA_S_WIDTH : 0)
> > > > > +#define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > > > > +		      BCM2835_DMA_D_WIDTH : 0)
> > > > > +
> > > > >  /* debug register bits */
> > > > >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > > > >  #define BCM2835_DMA_DEBUG_FIFO_ERR		BIT(1)
> > > > > @@ -617,8 +629,9 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> > > > >  {
> > > > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > > > >  	struct bcm2835_desc *d;
> > > > > -	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC;
> > > > > -	u32 extra = BCM2835_DMA_INT_EN | BCM2835_DMA_WAIT_RESP;
> > > > > +	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > > > > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > > > +	u32 extra = BCM2835_DMA_INT_EN;
> > > >
> > > > why remove BCM2835_DMA_WAIT_RESP?  or previous is wrong for extra?
> > >
> > > You're right, there's no point in moving WAIT_RESP in info. Even though
> > > it should only result in a performance issue (waiting for the response
> > > on all frames instead of only on the last one), there's no point in doing
> > > that.
> >
> > ... or so I thought. Checking downstream though, I've found that
> > there is one specific commit that fixes exactly this (moving the WAIT_RESP
> > flag from extra to info), for no spcified reason.
> > I guess that not waiting for the response from every frame on a multi
> > frames mem2mem transaction could led to instability (or maybe saturation)
> > on the bus. After all, waiting for the response is already done in slave_sg
> > and cyclica as well.
> >
> > This fix is needed though, maybe it's better to split this patch into a
> > separate one dealing with only this bug.
> 
> Yes, don't mix change, otherwise we don't know the reason why need such
> change.

Ack, I'll split into two patches in the next release, thanks!

Andrea

> 
> Frank
