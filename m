Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.139.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409369;
	b=2HP5rFSXUJm5bKgCc1DVqOdUg0H5CoyJqPeN4vsADF9Z3RuatnO6CF8jzQoNpL4OSLVO
	 nvaFgX0of8jlBJJSixTMQ8QBx9ojkQ8XLQSWVy208Aw8S2/BTkpRkVA5TBp9XF5EiSLX9
	 nLGdUcag4jd4Jz+wEhuRDlwYY4t9jzq4sD1xjhvXpUHF5jG7NCeZXTXVcQO1pioiDujyk
	 67cOY6+Y1K6ZTDU9eaZqkD69F9H2hvNuPpiUUFcpUcMdEKu06jfJugADCUi9/yCCZEh23
	 p8HO/2+RtXiHncKRHu1i3mF0+BaHVt1wroP0heuUjVnMisJnBkkvBVVxx6zBF2IQdrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409369;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9jphEumrSi8X9lMAs/Sr/aC2il9DTi2Ls3Q6NBRjnGk=;
	b=nWrMiqCBNc8qwrovC2PyazwtRYgL6pWrimzTghn3+xapzJSWmfs0meP3pCa9dKgDYA57
	 HNzEsDE4X6BaO1QOrm8gH6b48q1BHSusYoIhH7xxswl5jYOxXJWpG9vVU4VRONj4DDt2Z
	 kBiGaKQQpFcUEBwyzdb5C7An/Qb23LMe1vIwIksMzA3Eim0s8gxPOivP91pB3Oe+AEZYV
	 POsN21AMvtEfDtAvZJaVVNaL9c7vJJ22czOWzeOlg7VFMET0yPQHbiqMMlPXgij0O2VRC
	 DZ4VBzbjsrqXgiC0J3pdkF5fKw9vrRHIl7HdATrcNMZaKl/BeHt2qCX4FjI5mwPhDEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=qHyJie42;
	arc=none smtp.remote-ip=68.232.139.117
Received: from esa4.hc1455-7.c3s2.iphmx.com (esa4.hc1455-7.c3s2.iphmx.com [68.232.139.117])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC1B606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC1B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=qHyJie42
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797409368; x=1828945368;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SgDjcIUkXqhCjZdOJhKBfIGMdjpQGFYpRWzmLba/j2k=;
  b=qHyJie42QHscteHZyS0rTPKhwv8efswNpefzXe+V7VBpCOZ/e9z8gGwq
   JKyXaNIcCaODbMj+9pbc0Z3ry8MmQWinskXf6C5dgYAD52mxtMACZjejG
   W4Zyyl5uxOJlnlS7n1AWBSGYqPWFm2/8vdiVjxnFt2LKNLmmJBBxfdR8g
   BRbk8hRseoD0KEYX/6Rn7gchH9XtA9bHNYa2vbEFlsAYV7Uf0gbygYjfH
   4cazXq96v0EsrrHJM0LFx9MORNNPX5tw1fQIofgMXVkhus+yw41/Sdrjj
   XvSUZN89B6Z9l+4kbElYwv2xadGdty/m7vhg8RILuDdWRaANsEN0DvbN/
   Q==;
X-CSE-ConnectionGUID: rkr2eJ6ISiSp5nyhtnyUaA==
X-CSE-MsgGUID: SYAk5eBnTYC3FTBTg3l51w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="265184484"
X-IronPort-AV: E=Sophos;i="6.29,106,1794841200"; 
   d="scan'208";a="265184484"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa4.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 17:22:41 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 8FA041002802
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:22:41 +0000 (UTC)
Received: from az2uksmom3.o.css.fujitsu.com (unknown [10.151.22.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id 4FF2C1400603
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:22:41 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.238.150])
	by az2uksmom3.o.css.fujitsu.com (Postfix) with SMTP id 98879100036B;
	Wed, 16 Dec 2026 08:22:37 +0000 (UTC)
Date: Wed, 16 Dec 2026 17:22:35 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Atish Patra <atish.patra@linux.dev>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Will Deacon <will@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Petr =?utf-8?B?VGVzYcWZw61r?= <ptesarik@suse.com>
Subject: Re: [PATCH v6 6/8] dma: swiotlb: Centralize memory-encryption pool
 sizing
Message-ID: <ayJE9z7gxOF4fI6Q@FCCLS0092175.localdomain>
References: <yq5awlrt3dwo.fsf@kernel.org>
 <yq5av77c92oo.fsf@kernel.org>
 <aseRzPshcoys7AJS@arm.com>
 <yq5ao6d48dqr.fsf@kernel.org>
 <auR0fT1yrKQ9wbm8@FCCLS0092175.localdomain>
 <yq5a8q3d9oe6.fsf@kernel.org>
 <avRKiCBs81XSYMqW@FCCLS0092175.localdomain>
 <yq5a33t6qrvc.fsf@kernel.org>
 <awk97nvn_HKgONmF@FCCLS0092175.localdomain>
 <fa75580b-c1f3-4d12-baa0-0b2e602c8af1@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <fa75580b-c1f3-4d12-baa0-0b2e602c8af1@linux.dev>

On 12/14 12:19, Atish Patra wrote:
> 
> On 11/27/26 12:32 AM, Kohei Enju wrote:
> > On 11/12 15:43, Aneesh Kumar K.V wrote:
> > > Kohei Enju <enju.kohei@fujitsu.com> writes:
> > > 
> > > > Hi Aneesh,
> > > > 
> > > > On 11/01 09:47, Aneesh Kumar K.V wrote:
> > > > [...]
> > > > > > Hi Aneesh,
> > > > > > 
> > >   [ ... 35 lines skipped ... ]
> > > 
> > > > Overall, I would prefer the dynamic sizing approach. However, I believe
> > > > the initial pool size still matters.
> > > > 
> > > > Also, as Catalin pointed out earlier in the following message:
> > > > 
> > > >      https://lore.kernel.org/all/ann6noRzoPLL9kDY@arm.com/
> > > > 
> > > > the arm64 adjustment also reduces the target size used for dynamic
> > > > pool allocation, since both the initial pool and dynamic allocation
> > > > currently use default_nslabs.
> > > > 
> > > > I am testing the patch below to decouple the initial pool size from the
> > > > dynamic allocation target. It adds swiotlb_adjust_initial_size() for
> > > > callers that only want to reduce the initial allocation, while keeping
> > > > the existing swiotlb_adjust_size() semantics for callers that want to
> > > > adjust both sizes.
> > > > 
> > > Should we instead update the logic so that reducing the swiotlb size
> > > leaves the dynamic allocation size unchanged, while increasing it also
> > > bumps the dynamic allocation size?
> > Sorry for the late response.
> > 
> > That makes sense for the arm64 and RISC-V cases. However, for
> > plat_swiotlb_setup() in arch/mips/cavium-octeon/dma-octeon.c, I'm not
> > sure whether we also want to preserve the dynamic allocation target when
> > reducing the initial pool size.
> > 
> > Do we want that change on Octeon too? If not, I'd prefer a separate API
> > so that we can preserve the existing behavior and explicitly update only
> > the callers that need to reduce the initial pool size independently of
> > the dynamic allocation target.
> 
> I tested both approaches on Nvidia Grace hardware for pKVM guests with 1G/2G
> with ACPI.

Hi Atish,

Thanks for testing both approaches.

> It seems to solve the boot problem with SWIOTLB_DYNAMIC=y. However, the
> below warning still appears 3-4 times as the virtio-block keeps using the
> default
> pool (sized by default_nslabs) until swiotlb_dyn_alloc is done in the
> workqueue.
> 
> virtio-pci 0000:00:01.0: swiotlb buffer is full (sz: 65536 bytes), total 512
> (slots), used 481 (slots)
> virtio-pci 0000:00:01.0: swiotlb buffer is full (sz: 262144 bytes), total
> 1024 (slots), used 929 (slots)

When the existing pools cannot satisfy a mapping, SWIOTLB queues the
worker and also tries to allocate a transient pool for that request.
The warning means that the DMA mapping failed on that attempt, but it
doesn't tell us whether the block I/O ultimately failed. Were the
warnings the only symptom, or did you also see I/O errors or noticeable
boot delays?

> 
> Can we invoke swiotlb_dyn_alloc() earlier (e.g., in a postcore_initcall or
> subsys_initcall) just for confidential guests (mem->cc_shared)
> to avoid these spurious warnings ? Any other mechanism would do as well.

I think the initial pool size is still an open question. My earlier
proposal was to let arm64 reduce the initial allocation without also
reducing the target size for dynamic allocations. That lets us tune the
two independently, but it doesn't tell us how much space we need for
early boot I/O.

I'd be reluctant to trigger an early allocation based on mem->cc_shared
alone. As Will pointed out in the earlier sizing discussion [1], some
guests may never use the default pool. If the warnings were the only
symptom, I'd prefer to keep the on-demand behavior.

[1] https://lore.kernel.org/all/asYiOgskwi8JYLe_@willie-the-truck/

Thanks,
Kohei

> 
> Happy to test it in our setup whatever approach is agreed upon.
> 
> > Thanks,
> > Kohei
