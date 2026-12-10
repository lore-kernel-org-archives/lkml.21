Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930777;
	b=rRl7rj1qg+ErMpAGDqjAH0dcp2vhLa9IkG/W9vsgfFY64xp5aOAHUtfvgMEoLzfssqcr
	 Px6pVq7R95nQzMydPTBkkOcEcSTeufSL8s+IH9jnuiUWAO0YNgRPMPPmTbrjVvShCgR6O
	 uOQmAWPBKtQLsZZGMIV9ixEmVuxuLWvQZS6xywem08mt2EeY7iGklqxrHt6MOt83Y+A0q
	 HwDz8D9UxbNupx45jQTzmS7oNy2rq6mwauqbaiiSkIEoj84hXzZe4P310xLwFVm8EQkc/
	 Y+kPtxvyBxW72xEIXFVIkvBDLuCN16/MHNRrFVHVFed89RtQaIEd+d9T0JbAS0vdqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930777;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U9YnC9Gtb/gc49J0RIEsi6y57nH8Yx6uEipfNDGQs3I=;
	b=2cqnvMLmgx6PIQxNdnL+sY17vOJRQmeTcANSTatnNtFfiGYtGq6xHu1OIgfIXZyYN4ny
	 LAsdiQnJl6wb7M6WH8GaiNHzK7rw4F4KKuN5d8HW0UzfKLhd3jQdXXicNMD9ErNLuZucB
	 AQDbt6vdt3/OL4jK33fPOWyJN05/h8+q3RJVMDiMYlRCczs7+Q+YPcThliXaLpypwIU/7
	 maSKCOsFP2JiAv7IwPEG7aYzUcynDjZhil9aUHzzlCsMRGOsi0LjgQ8NbVx+pmidQTv6B
	 EzyM9UVezk19PTJoSXS/m0J3nd0DxfjzB2svWM0Rq7l8q3XU32qSSCTiyctaNFBrgzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTOVgRf2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB667606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTOVgRf2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378D11F00A07;
	Thu, 10 Dec 2026 19:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930777;
	bh=U9YnC9Gtb/gc49J0RIEsi6y57nH8Yx6uEipfNDGQs3I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RTOVgRf2OF/jXgsVq3ZRLi5TRSx+lR7BQqvnnYmWM6y5/KP0qjfP9ceSfzavnSolo
	 ATvMpswdTcoHD4IeHugxVs5/MuBqH8JOm8c2XfvOfQiE1ZvtxCApu55XzgPd9tLS4u
	 vhpcb94NZetinVBpvQdFImaDFr8wcMTss3DZqXnizynygH1zUF6ncUriEoykY0nucv
	 WonpzISsMFBznogXO9pp1tb639NVXWX7DBKtdPs+F9pZ24ICH7eUqapkYjIvGKrYlA
	 GJUwhJaeeQDcIiYmksVECjXD2W5XGMqLok4Xg92bpv+rUGE8CGJb2AFjFjai2n0mCb
	 IkMqFLXwGC1cg==
Date: Thu, 10 Dec 2026 19:25:57 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, David Rientjes <rientjes@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axr09x_uHPbyGMqF@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka>
 <axrlo3Bt1EnMX7gN@gremlin>
 <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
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
In-Reply-To: <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>

On Thu, Dec 10, 2026 at 10:24:30AM -0800, Yosry Ahmed wrote:
> > > That being said, I do back up Roman as a co-maintainer and I am not a
> > > huge fan of stats based nominations and more imporatantly
> > > de-nominations. Stats might be good to start discussion but it should be
> > > a personal decision of anybody involved.
> >
> > The problem is, if it comes down to personal decision only, that's the same
> > as saying an M: entry is for life, and at that point it stops being
> > meaningful.
> >
> > I think establishing that maintainers are at least minimally active during
> > a year is a sensible minimum, and stats are the fairest way of doing that.
> >
> > And nothing prevents somebody who finds more bandwidth from being
> > reinstated as maintainer in any case.
>
> FWIW, I agree with Michal here. We can certainly use stats to start a
> discussion, but I don't think it should be the ultimate decider. It
> should be the people maintaining/working in the area, who probably
> have a lot more context about why certain people could be inactive.
>
> Yes, maintainers can be reinstated, but it might feel like an uphill
> battle that isn't worth it for a lot of people. If someone has to step
> away for a while and then have capacity again, it might be
> discouraging (or just not worth it) to have to fight their way back.
> It's easy to lose people this way.
>
> Not saying maintainers should be for life, but that people should talk
> about it and decide, not solely based on the stats.
>
> Just my 2c.

My feeling was that over a year you'd even out the totally understandable
situations in which a maintainer might temporarily not be able to engage.

However, thinking about it more, I think I was wrong to front-loaded things
here for 6 months (I was hoping to get a sort of rough trend that way).

So I will send a v2 which considers only a year without the 6 month
front-loading.

I think in light of this in particular, that will leave Roman excluded from
the series in any case, as it's clear that such an agreement does indeed
exist between him and his co-maintainers.

Again, to highlight, this is purely a statistical thing + not intended to
be a negative reflection on anybody whatsoever :)

--
Cheers, Lorenzo
