Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918090;
	b=rQUPEucy8Q4pkVzgsSb/PXdEahPzbMFJ3xd0zk/qIpH4F1ASBBdTC1GtCQTPP8jMQlG4
	 7O13iqeO/7llz54+T4d4FlNtE+M2BgPbt4WnLy4ziQrl5Ygixl6nQ04Ku0lhOwh+ihxmI
	 GAAXbBNguQT22uYymsSA4uCkaFlqiWNELZNKL/WY6MpY3YFZQmh7S01sjeg0nDC3JDtrM
	 Dp6whkXcM7C552aghsR8PE+f+9ndNZhGB+Ajd9GlqFjk4ZiwrvTda1Aak14ng16lL86Kj
	 YEJpJ4E2A7pAESter9h9SJoJ73hS8yDPYgBfhNuzwQA0CYHjgKCQCH0jaBspLEzMsMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918090;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e9itwD6HhdJzbI52ljONJTfeNxV0YGY2CWdYKH+tdR4=;
	b=C3OlmSB7WAl/ulHJjmK9cHLUZABl5KddGxfhYusAVbW4i9BvtGTPYYIhRmh6/yUa+oWX
	 eoBWq2K1XB0rh0a9wC6Smy8k9o/iN2jUiugONz3wAjQtNcFuy8E39dSDnVupw4BK3TDe7
	 wVlBiWreexXBDDwFEXhd14ko3BvQFaR3EanAVKS2w9AxyrG73NuqSkV+KvyiUY7haCAWr
	 9dzLf0HSiwnzBp0EFN76DON4yBsZaQK72WrWgo94/T3qiSCLgNEe5GuJSEM581hID7OSV
	 ZCIvaOqRNhSKLGnjAKUYAa39BY45lOL2JRB/fQyx5tyP7yA3bx38lB66e/CVs6tG4+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCkmKLiA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F940606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCkmKLiA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57ED11F0092B;
	Thu, 10 Dec 2026 15:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918089;
	bh=e9itwD6HhdJzbI52ljONJTfeNxV0YGY2CWdYKH+tdR4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YCkmKLiAKHtwwQoUWEgkQK/W9/18lXw0sZPJ8GnR1z+It87TuHNyiiRbEa2Ij10xA
	 qQEVcP5lAm93n/MxR62cOMN7Q1GuoZJt0wlsQvjePjhC22lftBuIWyDdp3sGPZIKBH
	 Vmf+7FQcJoS63F/xCiNVHFgzNG+YG2NQ+U4Q+GiiRO6E/tCZ39KVaid/8mSpfMSNnI
	 JAfrzSUhGIvr1Qg/jxhb2PpwjoUuoZkpzKvV+Wnbdh/FHfRpJzE5DPLLhmOfzYfTOZ
	 JqYppyfiwPNZJC4Vhmoo6m8Sdl6QDQ3NjoSnceZTUAFaWR5/YV516b3cBCUaRFCd3h
	 o/YXRFomAdWgg==
Date: Thu, 10 Dec 2026 17:54:35 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: tarunsahu@google.com, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com,
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org,
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Rientjes <rientjes@google.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Wei Xu <weixugc@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Baoquan He <baoquan.he@linux.dev>,
	kexec@lists.infradead.org
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA
 (no non-CMA -> CMA migration)
Message-ID: <axrLO5LMv8ayfgR5@kernel.org>
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
 <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
 <axq9PthA3hlN6G3V@tiehlicka>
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
In-Reply-To: <axq9PthA3hlN6G3V@tiehlicka>

On Thu, Dec 10, 2026 at 03:54:54PM +0100, Michal Hocko wrote:
> On Sun 06-12-26 23:07:20, tarunsahu@google.com wrote:
> > Michal Hocko <mhocko@suse.com> writes:
> > 
> > Hi Michal,
> > 
> > I have tried responding to your both comments in one big comment below.
> > Please take a look.
> > 
> > > Sorry for cutting your message somehow aggressively but I suspect that
> > > with the current CMA semantics there is not really much you can do about
> > > your problem. You have reservations and expect you size them to your
> > > known users. From that POV you are effectively creating a restricted
> > > resource (similar to 32b low/high mem situation). You can (ab)use CMA
> > > ranges for movable allocations as an optimization but at the end of the
> > > day those need to be migrateable away to preserve the original intention
> > > for the CMA.
> > >
> > > On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
> > >> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
> > >>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
> > >>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
> > >>    swap-out makes progress), the zone is declared all_unreclaimable and
> > >>    the OOM killer fires despite large free_cma.
> > >
> > > So what happens when you have your real CMA user to request the reserved
> > > CMA and it is occupied by movable allocation that simply cannot be moved
> > > because there is no target to move it.
> > >
> > > In other words isn't this just moving the problem around?
> > 
> > Not necessarily.
> > 
> > Ther is a CMA user that does not need CMA till the end of kernel
> > life. They use it only just before kernel performs kexec. This is KHO.
> > and KHO reserve CMA at the beginning of the boot and this CMA memory
> > remains till the end of the kernel life.
> 
> OK, this is similar to crashdump kernel cma reservation.
> 
> > CMA area currently anyway are used for movable pages. It is just
> > allocated based on some conditional rules. What I am proposing is to
> > conditionally enable (which will also be configurable) [0] the migration of
> > movable pages to CMA area. This will utilize the memory properly and
> > avoid unnecessary OOM caused by non-movable pages when certain CMA area
> > never going to be used till the end of the kernel lifetime.
> 
> So essentially you would like to consider (some) CMAs as a memory tier
> and allow demotion to them, right?
> 
> Whether that is a viable plan I cannot tell. It seems that kho and kdump
> are mostly piggy backing on CMA just because it is an existing mechanims
> to have a reusable memory with some constrains.

Well, yeah :)

In older kernels kdump just reserved a chunk of memory at boot and that was
completely unusable in runtime.

With CMA, the memory that kdump/kho will use during kexec has usage
constraints but it's still available during runtime. 

> Anyway I would look into
> how/whether memory tiering approach could be leveraged for this purpose
> first rather than inventing a copletely new approach.
> -- 
> Michal Hocko
> SUSE Labs

-- 
Sincerely yours,
Mike.
