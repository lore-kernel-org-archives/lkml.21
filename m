Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893393;
	b=Mtzgm8epqhTK6mFsdx6uLMHrkWAqyhtXld9pzjMw9YG9tydJx8UkoFZUOcJ46MwekWum
	 weZwYbadLRDwNqx0Ga8L/PsAw9/RQXgSShKj7Az0SyaSSabY3iEL/l01o8TDA+IfUltvP
	 MMylidNEl32yydqAVBElc2yi7OWuzQv2dlP6W5aHXtF+hbXyKaXyF+cFDj5PQ5pWB+jvY
	 SjlGeZ/iLlKig2UHZCDNi+0ed2exmoZj65zG+O/PHBWb8dpMmZJBy7kz7CoMk8IXVMXNw
	 BD3b9wjyXMVYnTeEKG3xrZ4VodLbv2rqtmUCXEsjwDvtMMsb7NfJtX1ALl9IpW1OH+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893393;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0BD66GV6h7qXVGIEmOR4r1ouR2crjbVtcFIciqLNfqc=;
	b=ufZyiIel086QPMFG5Zb0fuNBHokaxmhNjCmU/zbZ5j4X84H+OjUmJwTFbCG7G0IoipHU
	 fp4gqt+l2oB5X71uglJd69rx1q19EJ2IDzfoHb+yGMSrf0o+37sEi91ml8ANyLSoLIz6+
	 nZBBv4tYq4e6IPi0bbxW1loQ48+12/2TaZtLmF5zZimJNIlC6sckIxtWDshPG2fipzLfL
	 En7vcvrxg/bFnwY9tS5ktKVvM00sVh37uHBCzz/fzQtNH1YOgsVpywt1s6j4aTu29oajw
	 ynqVD05uUvVRXVsec7Njndys3dz2jR/WNzyti63lv+sqt9Zfm4PmkKazNg/LZGGz9Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8bzYLHy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C66606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8bzYLHy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8701F0092B;
	Thu, 10 Dec 2026 09:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893392;
	bh=0BD66GV6h7qXVGIEmOR4r1ouR2crjbVtcFIciqLNfqc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c8bzYLHyNEU5G+CHfS4RYV+OIolS9ZFBiM2+z7fDwhA34f3or+1I6g9sbowDSVosM
	 Ks5pSf3M3lhEy6BgMHPjCiLpADOIqdhP30G/9PTXmD4h6dvddgO6YSHMoD7rbreXWG
	 r4Tyg2SamFUgTxRG0xuE/b/oIfSEKKjNnXqpVr7KBKaaKZrHJ4XlG1ms5ptlnnOgwD
	 QnoA043z97DUXFiUA7sk9Xg0Fx/6uFETAqAQ3XSqqMtrLIXqqBoiNzLPwHedHCShL9
	 LR2e0rYgACtjJh5ugjR+ieBnfuvh9Ri1zPohSNBTCijZ8eAGAQIvTZMvYoJ7lpjdlB
	 kEeYC2ZqpzRUQ==
Date: Thu, 10 Dec 2026 10:03:07 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
	Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>,
	Timothy Hayes <timothy.hayes@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v5 08/13] irqchip/gic-v5: Clean the allocated linear
 device table size
Message-ID: <axpqy3Exk62o2Utf@red-moon>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
 <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com>
 <87h5gmi27n.ffs@fw13>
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
In-Reply-To: <87h5gmi27n.ffs@fw13>

On Wed, Dec 09, 2026 at 10:17:00PM +0100, Thomas Gleixner wrote:
> On Wed, Dec 09 2026 at 16:41, Sascha Bischoff wrote:
> > Recalculate the size after capping the DeviceID width.
> 
> > -	sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
> > -	if (sz > KMALLOC_MAX_SIZE) {
> > +	if (BIT_ULL(device_id_bits) * sizeof(*devtab) > KMALLOC_MAX_SIZE) {
> >  		u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE/sizeof(*devtab));
> >  
> >  		pr_warn("Limiting device ID bits from %u to %u\n",
> >  			device_id_bits, device_id_cap);
> >  		device_id_bits = device_id_cap;
> >  	}
> > +	sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
> 
> I wouldn't have noticed if that didn't conflict. But now I looked deep
> and really have to ask what's wrong with people?
> 
> The obvious proper fix is:
> 
>  	u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE / sizeof(*devtab));
> 
>         if (device_id_bits > device_id_cap) {
>         	pr_warn();
>                 device_id_bits = device_id_cap;
>         }
>         
> device_id_cap is a compile time constant and this simplifies the
> condition and makes the code actually comprehensible.
> 
> Let me think about how to deal with stable tags and merge conflicts....

If that simplifies things we can drop this patch and send it when 7.4 lands,
we will deal with stable backport failures then owing to 0af298e62e5c (that
went in at 7.4-rc2 AFAICS).

Thanks,
Lorenzo
