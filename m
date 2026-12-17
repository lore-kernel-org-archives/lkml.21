Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.61.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497169;
	b=v2BZNpeh2nvDM1SvUstYnHx4dkvDIY7W6U8asPQ+zB4f5HKV5E+pO7tbINp7mSHlCpsK
	 bNLbNF0k2bm7Lr3PW/dYMS0o/M2p7VW8lzg5ZM3D16ULMTWyUNpHYfScZQXWXBLgueq6K
	 tLD70sVjF8ffaOJoKh6DsdtNyfP32sRzCERHaKRXl7YGvg8ly9Apo9wMUlHYWZNikxx7Y
	 iVkuXwlnEESvX7hi4csK8PKj/FQQOGLVPePB3LBdfoiMjUxpOeABSlfURlIq6Ac5PlcyF
	 hdkOqAVKiu5wF47148PHCrlXne/Lf2MZWp+gGBb4CPqZ0eoCxEoZYM2b1lff3qP8N3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497169;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=M7aUnW+vK2JFYnsNo8I60Qay1nvLZI68I/2RCY3m9u0=;
	b=fjkUW3kT22hIwnxvnVYZh6L8xeDR+qmPG8M79aQiW4pwkFMTG116MKsxsJ1mKT9x7+Th
	 q5b29YarMZMZg+rTezCvRZ9xTs2RrGGFbqZ57neLDOJNvCOtZQ/YHHjx2OCHxeckd5k5a
	 AtdvKdUI70sjUTtC/Vwj1wa02rBP59tHn9zcxIicqqK3ehazUF911tvXyFLuHvx7O4VZ9
	 9NlOj7bP+7QAeJR93Ej2p6w55/kgUk10SC3dcxnjrgIKfJL+qa0NVObkV67rkVhUMRmz5
	 4r0IawjvEBDehQyaj0vdka0XREPXetwCJbX20bjx0jxOjuSW0UB9/mzaQsMpaAHfsQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=FykZ1FbD;
	arc=none smtp.remote-ip=139.138.61.252
Received: from esa7.hc1455-7.c3s2.iphmx.com (esa7.hc1455-7.c3s2.iphmx.com [139.138.61.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BE7606A6A0
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47BE7606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=FykZ1FbD
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797497177; x=1829033177;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WDTlKx1VFOx4BqCR2TnISUvoyuPB/Bgi8CfkuI2vJJ4=;
  b=FykZ1FbDvEil18UjOiPa0HeR46g5BhxmZou5RjDS+y27cfmt+0f34lgB
   2tXRpuz8C4Gr8E59E2sr70KN08YTENvRj06VP0n3ZXcq8KSPMagP1FfFy
   N+0KJqBG4OTddY346bpLv5/cxU5+ZqadDeLkfR3pJzWKvl9tthLALMbZ9
   SvkWDSEX9CDdHYjlh3Iz9uN8zpHeck7ROSGEoVUDNgAhnzxGeAqn8sr2M
   RQXvj2gcu5xd0xyvoeGkerfkQQlJoRvdfmZrIFjEZllC4jymjaZsm6unD
   kwxKSaF8xBCXozbbCXEBt2Hg2tkqQ/AGpRLk3yPLeCJhpgnd+03wUutn9
   w==;
X-CSE-ConnectionGUID: RUYu9PZ9T3yGafFD/fhVyg==
X-CSE-MsgGUID: B1I7rUcrTniL8sk5o5sFkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="244679959"
X-IronPort-AV: E=Sophos;i="6.29,107,1794841200"; 
   d="scan'208";a="244679959"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa7.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:46:10 +0900
Received: from az2uksmgm2.o.css.fujitsu.com (unknown [10.151.22.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id C5B441C01774
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:46:00 +0000 (UTC)
Received: from az2nlsmom2.o.css.fujitsu.com (unknown [10.150.26.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id 802D3180A31C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:46:00 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.239.116])
	by az2nlsmom2.o.css.fujitsu.com (Postfix) with SMTP id 822021802EEB;
	Thu, 17 Dec 2026 08:45:56 +0000 (UTC)
Date: Thu, 17 Dec 2026 17:45:45 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Atish Patra <atish.patra@linux.dev>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Will Deacon <will@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Petr =?utf-8?B?VGVzYcWZw61r?= <ptesarik@suse.com>
Subject: Re: [PATCH v6 6/8] dma: swiotlb: Centralize memory-encryption pool
 sizing
Message-ID: <ayOdw7G1ylL1nsbU@FCCLS0092175.localdomain>
References: <aseRzPshcoys7AJS@arm.com>
 <yq5ao6d48dqr.fsf@kernel.org>
 <auR0fT1yrKQ9wbm8@FCCLS0092175.localdomain>
 <yq5a8q3d9oe6.fsf@kernel.org>
 <avRKiCBs81XSYMqW@FCCLS0092175.localdomain>
 <yq5a33t6qrvc.fsf@kernel.org>
 <awk97nvn_HKgONmF@FCCLS0092175.localdomain>
 <fa75580b-c1f3-4d12-baa0-0b2e602c8af1@linux.dev>
 <ayJE9z7gxOF4fI6Q@FCCLS0092175.localdomain>
 <0484ce15-9225-4dd8-9336-6ff1baebd1ef@linux.dev>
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
In-Reply-To: <0484ce15-9225-4dd8-9336-6ff1baebd1ef@linux.dev>

On 12/16 12:38, Atish Patra wrote:
> 
> On 12/16/26 12:22 AM, Kohei Enju wrote:
> > On 12/14 12:19, Atish Patra wrote:
> > > On 11/27/26 12:32 AM, Kohei Enju wrote:
> > > > On 11/12 15:43, Aneesh Kumar K.V wrote:
> > > > > Kohei Enju <enju.kohei@fujitsu.com> writes:
> > > > > 
> > > > > > Hi Aneesh,
> > > > > > 
> > > > > > On 11/01 09:47, Aneesh Kumar K.V wrote:
> > > > > > [...]
> > > > > > > > Hi Aneesh,
> > > > > > > > 
> > > > >    [ ... 35 lines skipped ... ]
> > > > > 
> > > > > > Overall, I would prefer the dynamic sizing approach. However, I believe
> > > > > > the initial pool size still matters.
> > > > > > 
> > > > > > Also, as Catalin pointed out earlier in the following message:
> > > > > > 
> > > > > >       https://lore.kernel.org/all/ann6noRzoPLL9kDY@arm.com/
> > > > > > 
> > > > > > the arm64 adjustment also reduces the target size used for dynamic
> > > > > > pool allocation, since both the initial pool and dynamic allocation
> > > > > > currently use default_nslabs.
> > > > > > 
> > > > > > I am testing the patch below to decouple the initial pool size from the
> > > > > > dynamic allocation target. It adds swiotlb_adjust_initial_size() for
> > > > > > callers that only want to reduce the initial allocation, while keeping
> > > > > > the existing swiotlb_adjust_size() semantics for callers that want to
> > > > > > adjust both sizes.
> > > > > > 
> > > > > Should we instead update the logic so that reducing the swiotlb size
> > > > > leaves the dynamic allocation size unchanged, while increasing it also
> > > > > bumps the dynamic allocation size?
> > > > Sorry for the late response.
> > > > 
> > > > That makes sense for the arm64 and RISC-V cases. However, for
> > > > plat_swiotlb_setup() in arch/mips/cavium-octeon/dma-octeon.c, I'm not
> > > > sure whether we also want to preserve the dynamic allocation target when
> > > > reducing the initial pool size.
> > > > 
> > > > Do we want that change on Octeon too? If not, I'd prefer a separate API
> > > > so that we can preserve the existing behavior and explicitly update only
> > > > the callers that need to reduce the initial pool size independently of
> > > > the dynamic allocation target.
> > > I tested both approaches on Nvidia Grace hardware for pKVM guests with 1G/2G
> > > with ACPI.
> > Hi Atish,
> > 
> > Thanks for testing both approaches.
> > 
> > > It seems to solve the boot problem with SWIOTLB_DYNAMIC=y. However, the
> > > below warning still appears 3-4 times as the virtio-block keeps using the
> > > default
> > > pool (sized by default_nslabs) until swiotlb_dyn_alloc is done in the
> > > workqueue.
> > > 
> > > virtio-pci 0000:00:01.0: swiotlb buffer is full (sz: 65536 bytes), total 512
> > > (slots), used 481 (slots)
> > > virtio-pci 0000:00:01.0: swiotlb buffer is full (sz: 262144 bytes), total
> > > 1024 (slots), used 929 (slots)
> > When the existing pools cannot satisfy a mapping, SWIOTLB queues the
> > worker and also tries to allocate a transient pool for that request.
> > The warning means that the DMA mapping failed on that attempt, but it
> > doesn't tell us whether the block I/O ultimately failed. Were the
> > warnings the only symptom, or did you also see I/O errors or noticeable
> > boot delays?
> Warnings are only symptoms and confusing. Since these are smaller
> VMs(1G2/2G, 2vcpu), I did not
> see any noticeable boot delays.

That matches what I've seen on Realm VMs with CONFIG_SWIOTLB_DYNAMIC=y.
IIUC, in the virtio-blk path, a DMA mapping failure causes the request
to be requeued, so the warning alone doesn't mean the I/O failed. Other
drivers don't necessarily retry.

> 
> I/O error or boot failure only happens if SWIOTLB_DYNAMIC is not specified
> or the swiotlb size is not specified in the command line argument.

Yes, this also matches what I've seen when CONFIG_SWIOTLB_DYNAMIC is not
set.

> 
> > > Can we invoke swiotlb_dyn_alloc() earlier (e.g., in a postcore_initcall or
> > > subsys_initcall) just for confidential guests (mem->cc_shared)
> > > to avoid these spurious warnings ? Any other mechanism would do as well.
> > I think the initial pool size is still an open question. My earlier
> > proposal was to let arm64 reduce the initial allocation without also
> > reducing the target size for dynamic allocations. That lets us tune the
> > two independently, but it doesn't tell us how much space we need for
> > early boot I/O.
> > 
> > I'd be reluctant to trigger an early allocation based on mem->cc_shared
> > alone. As Will pointed out in the earlier sizing discussion [1], some
> > guests may never use the default pool. If the warnings were the only
> > symptom, I'd prefer to keep the on-demand behavior.
> 
> Understood. So how about kicking the dynamic allocation on that first
> mapping in a CC guest, instead of waiting for the pool to fill?
> I think restricted DMA pools never set can_grow so all devices in the bounce
> through a restricted pool.

I'd prefer that to an initcall, since guests that never use the default
pool wouldn't allocate an extra one. That seems worth exploring as an
optimization. Since virtio-blk retries and you didn't notice any boot
delay, perhaps we could consider it as a follow-up to the sizing change.

> But this doesn't close the race between usage and allocation fully but
> narrow down significantly.
> 
> If that is not feasible as well, we should document this behavior for pKVM
> guests with
> ACPI boot so that other users are aware of it ?

I agree that documenting the warning would be useful either way.

Thanks,
Kohei

> 
> > [1] https://lore.kernel.org/all/asYiOgskwi8JYLe_@willie-the-truck/
> > 
> > Thanks,
> > Kohei
> > 
> > > Happy to test it in our setup whatever approach is agreed upon.
> > > 
> > > > Thanks,
> > > > Kohei
