Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825563;
	b=LSJy/u47d0ESk5UF9fAyJVAUHzr3arGtgm4rlBF2YTlamX/AdEzb+4a8vpfGlXoejLaQ
	 kG3rLYALTDOR0/ReNMameg5dC1ezL0RZmN6qTVngkm1dhSq3YE9/ETiK2BYodEBDzfSCh
	 u0IJ3uxS8Joz6Jo0j811/O+Jilfu+APSEtfub7IyppDvPjYqKyzQDVoB+K6mMEYjsiNcA
	 WDMwTAxB4R7xK8MaF96zKhxnW40XVW7AVpZTJNaa99wCp5KhB3kwkD0tWbgqCIa/A6t8N
	 8nrD/HzG8KfZkCragu3Z9jAr6XvsjG2ia8vMASgpQ8w7OUc2cFliGBc1w4JrK/od6ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tXuMCcvX6yxB3rp0H6vc3QKfDHC0maPfnsWvus2z5rk=;
	b=AHr03LGu0/Y/3fYQZ8PJ+d4V/hy4kutWe7TjD8NTxZQ1+HC/R6zAqkRBvfSBId6UE+Ib
	 3wQWip+2v93OR/NkJbGlpH2OTI/8UDd0rQjaeX0FqOG8S03BQnoO+OXS+x6yaUA5KT3yF
	 zPvxZVVALJufwOVDk/e59fFxu5ITXehRwR+tlL4kq8La178pGia88/4Tqg5YONJ2L+9X+
	 pD8nSgNN5YhQ3n4bAtxw7RH3kLVHuhEa+a3BPL13od97In4mgGxwzITatjUf0OiUdeb+T
	 ULe2cN5bJRup5Qt1dsCs+w1XRNHCNMptocZv4yJmDY3TEm5Z+IKQmox0/DJZ/AyTdkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VjKwn3R3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7035606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7035606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VjKwn3R3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so5599665e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796825561; x=1797430361; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tXuMCcvX6yxB3rp0H6vc3QKfDHC0maPfnsWvus2z5rk=;
        b=VjKwn3R3yo6OKCrp+11XHcmst0tMyxDm12Js47gtvN+94y/hM3HShz9hpRioE3Bvm7
         fYi9Jq2pJSceQ2y/aUzIf+9vzfoOL9G9s8kk1aXtqTs0SM0Z2EfyISGgmW4s3ZSBmmqX
         zuKaopgfWx3cGL6EBo41WZz5bV5IV4TkcsgU/Bp27qfu4w4B1aWuR8v0xnEbb8wz2DK9
         trf47N6ckeJ5FNdLTD2aZUspSvnVS7VUKzlMpoq6dooE0n5xAewse+aHJhvhDmW4YrcP
         zAO3fCX/mfdWqFBjV3C76EJ5ztB9s1Fn9GyzPMZOxoFWvQXV+yDgd1BSDjU6o8Ak5GW8
         /Deg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825561; x=1797430361;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXuMCcvX6yxB3rp0H6vc3QKfDHC0maPfnsWvus2z5rk=;
        b=ykKfICh/+LaL3URKK4GyErUPySdnQ3ilvKp+hz3TFuUM2kSus89qknZpOHzLf+pxGZ
         i40uKf9XlKcEeurXLrJrbhX6cgw/GublF6qFY6x+ltTLjNERWNUrZQwnPbxlEkJ70+XH
         zJEY2L7W+wAoR0XKwUomDxlXALTtBdGifBSBXMAJxlieaoDJ3/fACu5w1GabNUsM0ocs
         H2JU7X8bJm1WQHQs3PFipRtcmnRJnXseaZuJmXltRPoiD3CuKZow19JE5Fos7yoCnecH
         +cn77wRwHYdt0tGZ4BVcjzqWJb9yt6zzTLeS7V+UC87CH6Xx9UJvL73ZW8kyQ4LS1+uH
         8MBA==
X-Forwarded-Encrypted: i=1; AL+hErFOnY6X3gxZjBquqejN8TbnaebYOCBX6JcXNarvQV3VMZ8PeCRVQz66AZUxYiuc3/RHNZtiqbZ0oakyAvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ffRJMQcO16YRAasb+D2+6Czp+uYSSpy1R7AvlcRrwbXMPo12f
	Jnk3vo1qpMkE8jzlpLxihyNOrAjKj9ZLu2kdPZ4U9leyAn9E2u2wdBQd9L+01Z2yoTI=
X-Gm-Gg: AZFdTZdAHiFfQsEFC1ol6LYLKopceMC13FSVqkWfas7UfP91tRRhYP0RTHCc4jPxs0W
	abSRINDInM5dmXGKnX9/sJ357npisYoF+pFnMMhSJwjgUf71lL9qUEYCab8WYkKMRQJ1EN6SL+d
	IRUhpqLXe/EZOKof1lLYCTOGo82/suwtItQ0UvDLebrsGPYdI/XZyH2y/moAP2J2vXzINulibnb
	Tj1Ri640WZWfJ5FnZAKkZo0DHfzYBgNt14Xv7P159v5Zm9/FrwAQ1PoEdvlsEni58Sn4XDn5/KF
	uzTypspWsDQhjTQg9ONyTUbYfQAUR5nNyFRR4266QVxRUAymdyRlaSUmyFlEQ65uqmgP1FBxkpq
	UaoLr8TjUNahvNv7YSihS0sPPpx8vwh1CMjRwMtGNBl8CIrAZh9HQmRg8nxGrNXLq84ND/C4Qy/
	VePBRkpbtbzEFlS1aeLaAatmVKmJ5eWfyD9StjuWKYNqSmtK5FOQj+e9Upbj6DleSkybel+qEbp
	E1sVRKnD2v/ji7tFdVpVe73zcQccKMhHsRP5rogyrlUmZtcH5wd4VuC1k5/tnM8AxQEcE1+oZl6
	DNpmTAvc001j1dc++R2HvGYISanL
X-Received: by 2002:a05:600d:3:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc155dbf70mr378485e9.26.1796825561161;
        Wed, 09 Dec 2026 06:12:41 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f233bc1sm54069275e9.3.2026.12.09.06.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:12:40 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 9 Dec 2026 15:16:43 +0100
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
Message-ID: <axliy_W_3n4D_MB-@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-5-andrea.porta@suse.com>
 <axChhqXuweWTVyNN@SMW015318>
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
In-Reply-To: <axChhqXuweWTVyNN@SMW015318>

Hi Frank,

On 16:53 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:21:54PM +0100, Andrea della Porta wrote:
> > From: Phil Elwell <phil@raspberrypi.com>
> >
> > Use bit 27 of the dreq value (the DREQ cell of the DT DMA specifier) to
> > request that the WAIT_RESP bit is not set.
> >
> > Use bits 24 and 25 of the dreq value to request that wide source reads
> > or wide dest writes are required.
> >
> > These bits are only interpreted by the driver, which translates them
> > into the corresponding bits of the TI register (or of the info field of
> > the control blocks): they are never written to the hardware as they
> > are.
> >
> > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > Signed-off-by: Phil Elwell <phil@raspberrypi.com>
> > Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> >  drivers/dma/bcm2835-dma.c | 22 ++++++++++++++++++----
> >  1 file changed, 18 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > index 5a9854a3c08e..7bd1fbb2c36d 100644
> > --- a/drivers/dma/bcm2835-dma.c
> > +++ b/drivers/dma/bcm2835-dma.c
> > @@ -154,6 +154,18 @@ struct bcm2835_desc {
> >  				      BCM2835_DMA_FLAG_WAIT_FOR_WRITES | \
> >  				      BCM2835_DMA_FLAG_DIS_DEBUG))
> >
> > +/*
> > + * Flags of the DMA specifier to be translated into TI register bits. They
> > + * are never written to the TI register as they are, as they occupy bits
> > + * which are either reserved or have a different meaning there.
> > + */
> > +#define WAIT_RESP(x) (((x) & BCM2835_DMA_FLAG_NO_WAIT_RESP) ? \
> > +		      0 : BCM2835_DMA_WAIT_RESP)
> > +#define WIDE_SOURCE(x) (((x) & BCM2835_DMA_FLAG_WIDE_SOURCE) ? \
> > +			BCM2835_DMA_S_WIDTH : 0)
> > +#define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > +		      BCM2835_DMA_D_WIDTH : 0)
> > +
> >  /* debug register bits */
> >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> >  #define BCM2835_DMA_DEBUG_FIFO_ERR		BIT(1)
> > @@ -617,8 +629,9 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> >  {
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> > -	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC;
> > -	u32 extra = BCM2835_DMA_INT_EN | BCM2835_DMA_WAIT_RESP;
> > +	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > +	u32 extra = BCM2835_DMA_INT_EN;
> 
> why remove BCM2835_DMA_WAIT_RESP?  or previous is wrong for extra?

You're right, there's no point in moving WAIT_RESP in info. Even though
it should only result in a performance issue (waiting for the response
on all frames instead of only on the last one), there's no point in doing
that.

I'll add WAIT_RESP on extra flag.

Many thanks,
Andrea

> 
> Frank
> 
> >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> >  	size_t frames;
> >
> > @@ -648,7 +661,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> >  	dma_addr_t src = 0, dst = 0;
> > -	u32 info = BCM2835_DMA_WAIT_RESP;
> > +	u32 info = WAIT_RESP(c->dreq) |
> > +		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> >  	u32 extra = BCM2835_DMA_INT_EN;
> >  	size_t frames;
> >
> > @@ -700,7 +714,7 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >  	struct bcm2835_desc *d;
> >  	dma_addr_t src, dst;
> > -	u32 info = BCM2835_DMA_WAIT_RESP;
> > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> >  	u32 extra = 0;
> >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> >  	size_t frames;
> > --
> > 2.51.0
> >
