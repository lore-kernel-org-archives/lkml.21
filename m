Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883387;
	b=uCcC39Xu1wzTrROphmTvbybR0vYBZScHc/lEgR/62AXmF71KBW5kpcjYVazqEzL3wsGB
	 3WgD3tajqGuAQG4ye1p65brC0XmDAuPL3JJHmZxjPmeCzJGsntg8k4fcBQo5SOsRNUNRk
	 5RJ/BnB86l/5BySPhtvXp10UmIMXkspXHkpqu+0w5UKYy9/4jRHsD6b0uVqhkEvq1bkoy
	 qzVot08QyxAFXIcbCKyyUKmba/Q2PSd8ghCb6Jt5x1kGfQVA8RVifWlH1KkOmeIwm8yk6
	 x+CE8ksCYdZF07EloGQQpRlXG+gbjx7AJ4VdbYOhr1ekGx1zH8r2UgmlIofZna4Ymmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uJzQUBX/Lh2Fl9geLkk+5QZgkYSZuxLiCFXLT2oBzG4=;
	b=NTPJEedNR2Tr5fmdUbqw8rT5D+Q9wiir4FRwVj9dyycOgWIZ9XkHS4tXnCLPawDhVCMf
	 4usffwX5LVFMAcoMoNkpNvIGKbkC49IFn5T+30+j95irxs3L5IzYQHamT2X2dFY2k5Fo4
	 hMNpCBWgZQnhuumT4Bl81t0ZLhRzytgCciaIYLetcM67WjP+SWDzdY9HBMUxuXBrt6Me1
	 wLL6a8q1MpHBuAJPuS/zEaweruJIVCwotPW7CWOvGSjmPc9tKsH2CQ58VM4I0ZKoIsyiF
	 hjqrDFzO4YI563gsdpswWzN+nVVduYlsVAfC49ZLj7FOw0Tjx0jYI23CnRSgNOJljVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=JvTWNAif;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E19606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E19606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=JvTWNAif
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681fe3918beso160725d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797883386; x=1798488186; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uJzQUBX/Lh2Fl9geLkk+5QZgkYSZuxLiCFXLT2oBzG4=;
        b=JvTWNAifemvSG6J+QsdhYmqlbeYpz8ns1VSfueugRnSod4Cz2AqpMjfM3a6MHseawi
         fwjUfsbgdRETIbf+1QqHpvJfIpj+87iKiLSdSIESvUZj+uSsFSpNi9MV1+ehs/2NAV7n
         56a9mrfpyOCBBn20EbTGJx6AWEC5INHmswhIPVB3AscD4Wbew8rBcbBm/ETHsSnIHbPR
         TMShBSFWhgTVeWGetN0ePASlcFatCIBMWYYT/rS5k3jHqkbWerZJrdNltZYDDJoLtOjZ
         SCE9ebEhyZxbng7hjopVYfuAbeEZlhPM9sbO3ZQg8iq3xn6W52ZaUehC5rtu/jrdgH0B
         jx5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883386; x=1798488186;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJzQUBX/Lh2Fl9geLkk+5QZgkYSZuxLiCFXLT2oBzG4=;
        b=XyafknsHPTBUlwk6NbSknamusqA5M8JCnlUZSPlnjXvOquanquG459V1xSO02HrVQ7
         CVF/Tk313msMF31X/bKK2S4vuPyEWs4DPYrC8K+11iHzMq8PBF+mIvVnwx/vZ4PJv+xn
         9vR+gLW55jt0/ZyT3kqiOB3H8Iv7zgWdz4xylMuqkma4qbTljVCXTvbuLCFtEeUPGsJL
         tlB17G0qZWZLekCYfDf42ZPxAqjXT5AKexbjHSmefc37a5YQK0WGhhW+Ic0XjL4FUzMj
         BCrHCo1B3TVAKj9HKlImwNg1aHQA8D7TklRytXQ7/m8X3fpfOyPiGBi0YHld87jNYV1E
         edjw==
X-Forwarded-Encrypted: i=1; AL+hErHKkudQn0cqaxtCybI2p69CcMMVHZ51jaDxRU3z5aqATldXsF1RhlhV5U+REIrwkokzoRuidXJWvaXXVhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uECUKR4fyTXUT/Yco2IVL3J+n/urLSlH2C6gFoFK/E7y+r2xyCT
	ewEprEawuThvb6mKHgRqh4UL2zfEwOxflU+mJIIdy/N2KVRiGSlJamDjBmf2Vo7zdeo=
X-Gm-Gg: AZFdTZdTwR2LT8TJ46sKGSTexTYjxDnGKU0VFuVBl90Q5+CWKtCbWpvEtMORexBn+DI
	ISZ/AJOHYXKJMfO2NSyqj7GrwSV/MfjfvPnA/i/t48aPdeioxQaGLeI8NSbw4t18ZozoRM2yDpy
	3UG/mXt96ypE5WhS2WnziDewd4suFx6Zno8IQ0zZO9rdhYAmDfz9s6hvBNK4XHHRAv0elCXcuvM
	p0WOadBlwq0LRFP0yD4ntyXGQFtEVSSlY254aJEM9v8ZhPZcIB29K10xhHTrVN7xAzNabvuZFfp
	4DoYYBsS6zvmoetSdZDt5OI6BatC5EP/0jQsndB2ElRajz13NyBq47+Dqx6/7m24Q4PfvrMTlz1
	jEgNFvHyzug28PKmnam/4h8iBlLQNBtk9PNLaER60wxd3UBSdlqREY0j6he5T/F/v7zjF9jhhBd
	0S/jhAfbE0pimZWJOz6dwGB0ErSBItqAnaxlDwReTpqp52XJ9fy6DVK8bLhC6tF7kEVEil0Jh+a
	xFjINNk3K5O18y0pFgndTgWsB71AALq1lAPhGzfUTGR92mBF2D67byEmgslEXb29Wvc/Cvtws90
	YIms0k9qpb7YMRWfj7RoLSY6KMl0QzuSIqK2pDfNt5NByfxMe4SUe3GCLKWLE3cq61NeJHnUBNb
	sThSX1giq0JfCC7+FZFfgrEOh37AkqoI=
X-Received: by 2002:a05:690e:4087:b0:681:fe9e:fd05 with SMTP id 956f58d0204a3-681fe9f01demr1129351d50.94.1797883385782;
        Mon, 21 Dec 2026 12:03:05 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01ce79csm632403585a.42.2026.12.21.12.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:03:05 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjb6-00000001PAk-2zxP;
	Mon, 21 Dec 2026 16:03:04 -0400
Date: Mon, 21 Dec 2026 16:03:04 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Lukas Wunner <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Steven Rostedt (VMware)" <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Pavan Kumar Paluri <papaluri@amd.com>,
	Joerg Roedel <jroedel@suse.de>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel 1/4] crypto/ccp/tio: Keep the SEV-TIO host state
 in the TSM device driver data
Message-ID: <20261221200304.GI134039@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-2-aik@amd.com>
 <20261211195432.GH2497031@ziepe.ca>
 <7b4ac8a7-141b-45f2-9a64-a30db6412f36@amd.com>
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
In-Reply-To: <7b4ac8a7-141b-45f2-9a64-a30db6412f36@amd.com>

On Mon, Dec 14, 2026 at 08:27:04PM +1100, Alexey Kardashevskiy wrote:
> On 12/12/26 06:54, Jason Gunthorpe wrote:
> > On Fri, Dec 11, 2026 at 09:38:10PM +1100, Alexey Kardashevskiy wrote:
> > > @@ -369,6 +391,13 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
> > >   	memcpy(t, tio_status_page, sizeof(*t));
> > > +	/*
> > > +	 * tsm_register() creates and exposes the TSM device, so it is not possible to have
> > > +	 * the driver data set before the device is visible. Until it is set, dsm_probe()
> > > +	 * refuses to connect devices.
> > > +	 */
> > > +	dev_set_drvdata(&tsmdev->dev, host);
> > 
> > That's because this is an anti-pattern for building a subsystem :\
> > 
> > The driver should own the memory that encloses the subsystems struct,
> > and everything should have a container_of relationship so this doesn't
> > end in troubles like this where the lifetimes don't make sense.
> 
> sev_tio_host_init calls drivers/virt/coco/tsm-core.c: tsm_register -> alloc_tsm_dev and the latter allocates struct tsm_dev so I cannot just embed tsm_dev into the AMD TIO's TSM device, hence this drvdata. We can shuffle these and, say, allocate the AMD TSM device and then pass it to tsm-core.c for setup [1].
> 
> The AI suggested embedding pci_tsm_ops into tio_host and then container_of() from tsm_dev::ops to tio_host which I liked even less.
> 
> > It is probably easier to fix that after this patch but <SIGH>
> 
> I can include [1] in respin of this, should I? thanks,

I think just leave it, I'm just remarking how things should eventually
look and why..

We need to make major edits to tsm, so for now lets just try to get
things closer to the right shape step by step.

Jason
