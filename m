Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169351;
	b=Ny+iasbZDB2vwH18Fs2HGPhRIbImNSUZaj+uOmhj/lZbZQ6aaBV2vIqAypr40nnLsLlo
	 8jIt5/WxDhz2CBvswc5Ptw5M2Ud3UpvQRSvqLsgPX0yQv6IDqKvGa5tsqCmJhrFeUwddo
	 vt1g5duUmHK9LutLYpWOY6kFPYILP1ejFa9UzGbMgIBGKcCF1Ts6ghiGuVm7rALppRu3E
	 p5EwJh/1/F67ld5frs2uDoh1zZGABtgVKLn2Gr+RadQyb0bLV7HxlPYEUpeJslbTj/huu
	 jE7vBxTRj1ZmEehUAqrrnRm+YMK9f4LF8Z7oseeZEZIgKU2xatpHevMsqoy7sVnj8bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169351;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2H+rIj2F71kPDVnRe+e4wkAmMk6zTPqcyuBer1zxTGw=;
	b=azekkBwT/FsRFQl2uDy57w11kDJ8WWYRvZ1szawf9pFhRAOv0svCQQDn3xaidXU04ir4
	 Xr2CSd+3ZPlyKTdqou3tAmX/jFxh8ZLgFeZFCER36rilwrZerWWf7hKqrRXnQnyglPaOJ
	 wzmLncpj0sFaHwYNB9TCdTjsq2UTx/774eB8r8zAoZlaJmHjZZNiwpG6jawkLfK6CVkb4
	 K+BTxamUzifSUygHJMQxzc9hewIDituW+xqinRD0a434IxJeyDWTiN/epG5+aYOWqbQq/
	 Hhzpu97GxlNHuKYoWyB6V2Sa0pfG20JgrarW/T2k3M7AcjX6VedrHlOtelDf5KzcgFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS2fqUgu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1359F606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS2fqUgu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA47E1F01562;
	Sun, 13 Dec 2026 13:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169350;
	bh=2H+rIj2F71kPDVnRe+e4wkAmMk6zTPqcyuBer1zxTGw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CS2fqUgueTRf8RDo4W1wjB6aOxycQ9d3aMOZz9aNNggK43w61Dtp0v3Lseh0bHXiw
	 4Hi+5M6vHTOjUMIv1gC2RkaalDf7zhUwd4y2NU+wmpZb1TA+WcgAwNkTzFzqPZCK2j
	 U2tfnk65pQxf/NOZTfYS2znZhOhXrghH885f0ZSAj9eXnW4sIfBsbzbcrioO8S5V0F
	 vZBKMe0x8I9UfjD8gq4NON0mSw/FsPJ4AQMACjCcp0euXfmnrm6A6iIQy2BjVzOPjK
	 cP44haWOH4urBmwsk3w7/Cj3PwX1mLrlTdpbH+L1ZRD01WUJOkaCakjO1r+EfCcSBF
	 PP74xl1Rzt1Zg==
Date: Sun, 13 Dec 2026 15:42:22 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, kexec@lists.infradead.org,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Frank van der Linden <fvdl@google.com>,
	Tarun Sahu <tarunsahu@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Suseendran Bhaskaran <suseendranb@google.com>,
	Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/3] mm/cma: honour memblock flags in multi-range
 search
Message-ID: <ax6gvorystz9ohV6@kernel.org>
References: <cover.1796764025.git.chris@chrisdown.name>
 <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
 <7984693c-5cc6-4ca3-ac2e-4f271bede8a4@kernel.org>
 <axmdfizO_6qL_Hgy@chrisdown.name>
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
In-Reply-To: <axmdfizO_6qL_Hgy@chrisdown.name>

Hi Chris,

On Wed, Dec 09, 2026 at 01:27:10PM -0500, Chris Down wrote:
> Hi David,
> 
> David Hildenbrand (Arm) writes:
> >It's absolutely disgusting to leak these KHO details all over the place.
> 
> I think that's fair enough. I have also been having similar thoughts when
> working on the other issue with memtest= [0].
> 
> As an experiment I made for_each_free_mem_range() have the same logic as
> memblock wrt what it will and won't allocate. I think that would fix both
> this and the issue in the other patch I posted (although
> calc_nr_kernel_pages() still wants to count everything, so it would need a
> way to ask for that).

A side note: calc_nr_kernel_pages() has unclear semantics, gives really
crude estimate of the free memory and completely misses ZONE_MOVABLE so I
think it should go. But since it means changing memory estimates for large
fs and net caches it won't happen fast :/
 
> Mike, would you be open to something like that?

I think the idea is fine, can't say I liked how it came out in the patch
you sent:

https://lore.kernel.org/all/21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name

Particularly memblock_free_range_flags() in memblock.h :-)
 
> For 2/3 and 3/3 I'd like to keep cma.c out of it too. hugetlb_cma could
> allocate its area with the HugeTLB memblock allocator and hand it to CMA as
> an already reserved area, which I think is what Mike had in mind in [1].
> Does that sound reasonable?

Yes, that's pretty much so. cma_declare_contiguous_multi() is a hack
unrelated to KHO, CMA should not care about how to allocate memory for
hugetlb.

I think that hugetlb_cma should use memblock to allocate the memory and
than pass that area(s) for CMA to manage.

Than KHO awareness stays in memblock as was intended from the beginning.

> Thanks!
> Chris
> 
> [0]: https://lore.kernel.org/r/c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name
> [1]: https://lore.kernel.org/r/ahyAhyVGzXdrigIw@kernel.org
> [2]: https://lore.kernel.org/r/agmS5yZRflzN1M8U@kernel.org

-- 
Sincerely yours,
Mike.
