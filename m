Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916841;
	b=tZTIaXyvtLkD/NyLp59NOFxVXYJgDiy5kVfB4lqw0pNiXGnk/3M5g5vA1TLoX1wxmRpT
	 pBnYttara1j+flza/hwrpBfoanEBVGuokVM/+fVw67pj1sC3ZknATU5XnuzeKUlcrx2cz
	 ZyU4kijrGOXe14EjS1R++kDGcGOz5+SSLg85RB1smtG8aMZXwxwcJuEWxE+hP7u3NM1ks
	 Nb3j2+Qnv/5RUox29xdko3a2RJGeXyk7XBRTc5BaLnQW3IGmn0bo6MqmKLPOftul31nUl
	 uqhpj3SxChoO3sAVZp85qY0ilkuRMIABbEbtabNdFtmUOvhErixIrNwi4lkJlKnTqKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=;
	b=wfs/ztdk2fOKQehoi0d4Rh82juuukv0sA7DBbxdmX8KeweSTd/4DHbWt2qpphg9IenVH
	 drP4Nd+jKC8hl5t3plHV0vrVpvuGXYOctRi+px0G4hNqTZUrmooBkGZ5R13fWl79NgbDD
	 jPcgFxJeUE495Lg9ohNJp9Sf7H0Xnn51dXpzZUURN8NDNmMS1TdzHs0rPHzRUOh1QiOT/
	 hGgtdLf3uVCLncWSyoLTWSgP3LRw4sdq3T9+cCWwgEzXYXKi5TNx7Od/qXdKoXoxenVFA
	 qvDO+MResWZrOCzj5fA0dUy149ZWNFpizrLtDgSVMpY0jYjiD7zt2xaqR970k5eEqLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zi5UFMD+;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06586606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06586606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zi5UFMD+
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so4792535e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796916839; x=1797521639; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=;
        b=Zi5UFMD+SbNDMVWbPE4MWiHqko/P87Nc/XvHGEMDRKfKmEDhKLou9amYJKVwbgd7C3
         ZzKqcKQGrwmgMIOjtCCRTYFdn7UbDyuOCvI1R6STbrtI7LYNkxjOQm1gmk9/pXYiGZDn
         EdMZI3GU7SeR0Ul/1jBzvxaqvrFnHQ4iqb3UtxazX0kYd0UpKQH7Rs5+OU0X1x68Wlck
         T01p1/ccQVEVW6UyYCkSZke9niKAXOK3jRGVwhoH6AdLnM6wLGpoHUUCq8MHH5+7qi3X
         +IJia2USfb+Yc+XEeGoLEPqNj8qJdcl6ke4rl6+Tyx77vpi6kzrLpXm8U5bcFzhBJzHf
         ocSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916839; x=1797521639;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=;
        b=Gaxcpw8+XZhnwUsc7MK9siuHfBAmwAYXa89lsWxIlUccyYq5mwuHdriNQRps9dEe3i
         fyz1eehlRkHXB51BpZUN7srPSa/Gcfm7HSw79N1VkuZl8Smd5Mde0XHTbShFSDu1mWn7
         UbF1qvYqhr+W1KLGIMFpFHCKpHS4jcn5nDr7rEOJn/7dAWkDCTUz8cfz4tnv4LCySjZZ
         pnUZPgS6yDhORMKOX0P4MoMQn+lOHAyfg7oobKoa81GQvepFAS44YpN5rDHl+ia1gok4
         pfNHR95L6wSnaG+0+qSFLc7hqQyjkkPCHHcoMJVuyX8bR2gIgksK34D+LvbC1ZNzKve7
         H4Tw==
X-Forwarded-Encrypted: i=1; AL+hErF+P0S40PVvUm9j/dgdgxsSeLutojfxShw7NJjdKO5T4DtqBnnt9VzA5DXIoy8mtFZPcIPiRLneAh0mWNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iLu9ZOLu2yKB9FlFSu579a5O2SYfp9O1i9K0NHzXlPip81cNF
	68NqzgBhLlAtEejZEoh5j5n82eMO7HWB3XC886Z5p4IdSAx5Cw5n1tzZonrAmR24eqY=
X-Gm-Gg: AZFdTZdVsKHxwC5P2oXjelgl0Vx27Et4CseIaTmT86uqH/P7BK1m1jF7qgUSZIKhdSE
	P9r9gPVRSqvftZSDFspJgUmzBy0D6rS2egCDfc2/uvfY6n3cq179yVhAdney+dPSRENZf3MAVOy
	ZwDA9bPEwct0tW54G/bUy9z+F62W/vTVf+EtaAA5h+lz3txDmdPAix2IRKq2k8apMvySYos/NYf
	BgfVdfyLri+wiK7oiYrr3wFZWosnTyVCPg/iRaEi/k615AWEedHeXMgBfXFbf092wPqouvxjnyL
	377NGzH/KgnpjRwDqZzRkwP4h30wVFfcLiPGgx532ygw4C275X9pu1Hud16D/f0/PX1OUiH4HZt
	BhzZdWJQDVccb2ssQS2l8ORCcscGtzTMPkKuMlXjMLhEYA2bo642HR1OsV6zn22ClgQ03wxp82+
	sUqZufJIYkkaUJry1Feu9cQnzapzb4Taougnh6TZMuydx07blc2klSAP7s48N38swjSh6xdzrWg
	4PlJ37Pzc2qQpXpUR0RbJ85DAKZOhgCasIOf/EK1qnHcoUP4CVA5hI6MI0VBU5Ce4h0nOvrXekX
	eiO6cI3bTe66HUng+NonD0Jg0rzZ
X-Received: by 2002:a05:600c:4e46:b0:4a9:2a92:231f with SMTP id 5b1f17b1804b1-4bc0ed27e33mr120338775e9.7.1796916839365;
        Thu, 10 Dec 2026 07:33:59 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm64727915e9.10.2026.12.10.07.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:33:58 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 16:38:02 +0100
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
Subject: Re: [PATCH v4 12/28] dmaengine: bcm2835: pass dma_chan to generic
 functions
Message-ID: <axrHWrhlrcw-raA-@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-13-andrea.porta@suse.com>
 <axDfCxbRwZRHB3OJ@SMW015318>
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
In-Reply-To: <axDfCxbRwZRHB3OJ@SMW015318>

Hi Frank,

On 21:16 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:22:02PM +0100, Andrea della Porta wrote:
> > In preparation to support more platforms pass the dma_chan to the
> > generic functions. This provides access to the DMA device and possible
> > platform specific data.
> >
> > Signed-off-by: Stefan Wahren <stefan.wahren@i2se.com>
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> >  drivers/dma/bcm2835-dma.c | 26 +++++++++++++++-----------
> >  1 file changed, 15 insertions(+), 11 deletions(-)
> >
> > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > index 416d9882aeb2..42a7e6eaff9f 100644
> > --- a/drivers/dma/bcm2835-dma.c
> > +++ b/drivers/dma/bcm2835-dma.c
> > @@ -305,13 +305,14 @@ static void bcm2835_dma_desc_free(struct virt_dma_desc *vd)
> >  	bcm2835_dma_free_cb_chain(container_of(vd, struct bcm2835_desc, vd));
> >  }
> >
> > -static bool bcm2835_dma_create_cb_set_length(struct bcm2835_chan *chan,
> > +static bool bcm2835_dma_create_cb_set_length(struct dma_chan *chan,
> 
> No sure why need this change, dma_chan is embeded field in bcm2835_chan.

I think yu are right, abstracting through the use of dma_chan does not
buy anything, even in subsequent patches that adds specific platform support.
I'll drop this patch and adjust accordingly in v5.

Many thanks,
Andrea 

> 
> Frank
