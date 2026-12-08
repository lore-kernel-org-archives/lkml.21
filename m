Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688091;
	b=KskwB84gZtZZrv0PEMSgomsGxtzVlBnlV2ioBHIeArpdmnMi+qZxZ5aRBGaP2w/2rajn
	 PSVF3wOuim7ITgcYPnimB5SAjPp9gPEwb0M6n6VJ+kOnwYk2VKEkeFyQ3YEevX8hj4xL6
	 P5C3ln9p1s9HVeRzlFG+BibCxRB6d60JFZw0jAQvOvT2uQi4Hjd0llb+BF9KGN5nI1K2x
	 THGsnQhyuTNOLKyONqVvxWNELJjGprTmlnP/Ei531LjoEpwpVvRv+Ys3Nt0q1vCOwtwlG
	 XGrs3ckckJTk1o+JCL9MEOFc3GLxIifDJs6m29sENdTRwiyJYi7p8r1VjIZGFExnAoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
	b=IzwRC8c89TOvjN/q9kie2eVtbxe246ydcc1a0wp1flviQneILCO8yz+RV9wTLMZFIXgK
	 x3bBarfgBrLrkslIFguhauWQzxkxF5FvVKgWONCIvhi8JCItbIG43nt4BFGHiHiPSuQpR
	 lWlqE3M9ckUYk8FeAUteCWHDJdVyaUkqXFdTKkssoaNhnUyGg+ca5xY+EoyBoeFO44eUf
	 mm/uidDBDHACGEstPIJ4xL0QPDvPENoArVWyv6EVpc/fbMkS1mGSbkFLzHs9eVjZ9G5/w
	 a9y23KsTzVc+N117pS81TmVQz3nxyje2OkyfnBRKzKa84mICLMVuJNj26FvN0dbGuiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hbfNRZHy;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45355606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45355606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hbfNRZHy
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d846e884eso25544541cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796688090; x=1797292890; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
        b=hbfNRZHynBR6oeCmUA3QGeH6xC0n4MpBQaFsKVxNvdaulkoYZaYqTYdI4txWpQfdmP
         3zhVOAiD3EFGrYzx5RMTbc3OHbNtypRQZth85w/CpaLK18MY+XC5zdv/F4mIlsrs19EG
         bMIJolRN0zIX/aH6ov3XkR/o705R4tFwz+R1/3el8ZkZURhsgupakl4jLg6lEDGpxhOi
         X07a/Af/OHqQ6fGp8lNy5XorF8Yf10Q4X/IYkeABVQ6ZPQSxo2Esd2bB/MSJcz6jvrjc
         BJdJJlrcSs2FNQrVctUFScyBG/5wCEk7LFR1caZYqjjRNq0Sf6utBWKTjqbFsUZRMrsB
         E7lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688090; x=1797292890;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
        b=qMH+QHkRRFliaQiPvTJhYLTxgkyWBByYeX+dHNHS1J+FB5xNtUR7x9j5j3UXCB0ecI
         0i+Nq1EBhjJzg+0EI9PA/oF/lMlOeq397YC7itzJUnrWgV3VLn5j8Hw4+zOpO0NL8ZMA
         TONjNwbkTCze7e2tVyHXLiDR28794GTF9DD9JOeH+hUqr6HwQs0ixevFh486kpP7xIiY
         PtgF+3qOMAuEDNNIc49lsW7z/6Caiv/deEde6LXfqZbGgWix8cvM+lV+xeXp86o/H1py
         3Jpxf6RsVPj5iqhKbpDNY+2jBli76fsnWDWPaKVF0P6dE4xn6W4kR1M0HjQK7eAD9LPH
         zm8Q==
X-Forwarded-Encrypted: i=1; AL+hErELT6aJp70vmOb4z19yjSWmYqLTB+AhbvSIRJi5q1Xo8zMgsuFhYQEb1dft2IzQI1S4RGjZUEfCxpYWN44=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VnswoctP8B5wx6EzcgajX1dUFY0saSq8hExLzUQr8ECNGVRqM
	Gtnt6cBanlc89R+cLR/rbl6K/j8+0lALr/+t+w+BmJ5QxYVgonCSDxhWCoBcmNKRCU0=
X-Gm-Gg: AZFdTZfDxxPZ/nUtDtQQ3PmCpI5yQmLEv+biY9YqncwC/Wijd/ZdUSwxIwP2mDewvmV
	43fKfWD9FJ1uNWztvORmQQ+61zKs/HloOpS0tFpmpauykcKbQILJQWF0W9EbtG3JG3TMbXLC704
	WJQhm33B494OnIhH9ISfN+ErTBhTg8ss0JIeiWHSlWBpm9TxxHhdgRuu92+F7AXoO3udRM5N0Vi
	VZaKKQ2uuZ6pkXDzNqTOFjNRaW9YLUbTlhZuUVp2OlydcdIkiMTA3uMJcId0ixlpetrRSBAQTkh
	yFweGuXIAgF2kf18UYylww6DmU6xBAXntv92iWXepgqIdBPhUNvGH3O188Zlyihk14GGXeDMrQU
	HaEjrDqM0AXpCh6XnMe+Msh87EFk/OxVEIjAXK+rHXgrHL3AhAB+B4HF7AzFr/EfqrnrAFyl0qN
	s8NMY4A4CIXq3nu/aiRJL9Y8xYGDMW/x6EyuvhmBmosJn2IxAkvOo1tgteaXDXwkAzjycxS/zQ0
	uts/l9CbYjqq7JYRdGH3qI1GnrDBkzeKbA+Oc5RKpytJlLucunqq9BzT9lGMFmEMuSkcCDfVps1
	JJGZFmaLn5NzQmoUDt0wAFney+GQ5dO2/LVBJThPX4s/PSB1fHhLWQpS1TIZQ/+Pxwrtd+14hDt
	TDgBmwb8W
X-Received: by 2002:a05:622a:a19:b0:55d:846f:ca79 with SMTP id d75a77b69052e-55e38d73324mr190205291cf.55.1796688089859;
        Mon, 07 Dec 2026 16:01:29 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b6264sm101372636d6.43.2026.12.07.16.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:01:28 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaie7-00000001Zcv-3Q8H;
	Mon, 07 Dec 2026 20:01:27 -0400
Date: Mon, 7 Dec 2026 20:01:27 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
	alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
	kevin.tian@intel.com, kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com,
	mripard@kernel.org, oliver.yang@linux.alibaba.com, robh@kernel.org,
	shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
	suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com, will@kernel.org,
	xlpang@linux.alibaba.com
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <20261208000127.GQ1074888@ziepe.ca>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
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
In-Reply-To: <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>

On Mon, Dec 07, 2026 at 06:27:52PM +0000, Robin Murphy wrote:
> On 07/12/2026 11:56 am, Guanghui Feng wrote:
> > This series adds a new iommu_domain_ops callback, iova_to_phys_length(),
> > that returns both the physical address and the length of the maximal
> > physically contiguous mapping starting at a given IOVA, bounded by a
> > caller-supplied endpoint. This allows VFIO and iommufd to efficiently
> > traverse large IOVA ranges by actual mapping granularity instead of
> > fixed PAGE_SIZE steps.
> > 
> > The core IOMMU layer accumulates across entries for drivers that only
> > report single-entry lengths, so callers always get the maximal
> > contiguous range from a single call.
> 
> I can't say I'm much of a fan of churning all the drivers with a fiddly
> interface which only helps one very specific usage, which most of those
> drivers will never do anyway...

IIRC the DMA API had one of these loops too, so I think is it more
broad that just vfio.

> We already have the pgtable_walk interface in io-pgtable, so why not just
> generalise that up to the IOMMU API level, and have VFIO accumulate physical
> ranges with its own callback?

I wanted to do this additionally.

> reducing the number of IOMMU API calls, then surely having the ability to
> accumulate multiple physical ranges within a single walk call, without
> having to restart walking each time, and then make just one combined unmap
> at the end, is the ultimate?

It is, but it is more tricky since you have to journal the ranges and
then be able to restart your walk. Or maybe unmap can be done inside
the walk without disturbing it, or something.

Not sure how much benefit it brings, many vfio cases are large page
and just being able to read the large page alone is already a huge
optimization.

Even if we had a walker I'd still want to offer a better interface for
getting back the iova with a size since that seems to be a common ask
and is easy to use.

> obviously be trivial), so initially you'd only need to bother with the
> VFIO-relevant drivers, but I could see a complete conversion of all the
> other "embedded" drivers being of some potential benefit to iommu-dma too.

You see a use case there for walking?

That said, I'm also not keen on seeing all the drivers converted like
this. It is interesting to look at, and maybe fine, but we should
start out smaller by adding the new API and then implementing in on
top of the existing ops, and then optimizing it, possibly only in
iommupt..

Then if we add the walk op the call just becomes implemented that way.

Jason
