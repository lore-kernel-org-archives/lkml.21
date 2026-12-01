Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154390;
	b=luYSfgD7KAZKXmpYDDcLRhldSkm1yobrxSW3eyZs80yUt7Jd/xyykNfNZ4bQQ4kT04Uh
	 UR2I5Y+VqF0m7FXKWw2F0zgV4kEefV9t0grzSsoqQPVv8BqTg5MZu7EF1KcpmfifkQokT
	 UhVQcMOYiuGkvA7iH5NNPt25rYc8qVKrvErkNyivGe+gBXiaLCWf68AyFyejTHnM+U6/3
	 z7AtoECfUyQxIzg34nevnZg/LAD3gEa0GX2GZ3Kz4LVdT8bTNoUq87Vo0N47oqwTUopqd
	 ScFASow6XrKY1gRh0GSHXKg2smFkKyOBI2fNdBoQ5xqNaOOyAp4zRLxnZ1lg4JLDWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154390;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QGzqyJ2q+KIH2bRzPddjcSrqF+QEU6y9da3hbOxxCa4=;
	b=ONrANErcqWUs1hqT3fYzjjG/oiG0Jc8PzD4ZbAjP8HPADnKi3hm3bH7dasZqRazLoX6P
	 nE1384WQyT8ePqnon18VlUAA89CX3W0/8IhYyhrWT+a1Sw58Swz9YtoyRzkhhHNh9A9BO
	 /lfqK/HZpODEvCVwFXPNpBDeND8rT/nSJ8dEBZ3EluLenfwDh9JdLUmQs/PDFYlmB+KcR
	 kw8FmIPD2u7mK2rJ6g54vdDZtoUf+Bw9NCLPLVYsjxYmVSD7mZ3CW/8Hl/RtCjChbf+JO
	 VmWscNjIc7URiOa7jmUAI/VS+dnuR+hQ0VIMKQOCq2zo+GgJwWtVEXGzynOuddLYTMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cUT/MXPN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9C1606A68E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUT/MXPN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9E91F008A0;
	Tue,  1 Dec 2026 19:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154389;
	bh=QGzqyJ2q+KIH2bRzPddjcSrqF+QEU6y9da3hbOxxCa4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cUT/MXPNfEk+KXUeF5FrTzdd8NRhU4r7jeeTCXqK9YESIofNpPCKWs0meJWd0oZ/p
	 o4zFgXoE6tVrwFao9FMPmokWGGa4m2wmgufqTQt6VLMjWqIjYPI8+s68IEDtXo7O24
	 sSs9Knlku90wDwIjgxOWyxkWwK4hjR6Vxu2QQGvKmr3+EaAgBHBlv24+vgTxQQtfoT
	 8R6zSi/cAtRFqLKYRQS/aCDALWhchuujZBSCnCZ1CQlwIIMIEkluP+/L//+Y5bxOsm
	 PM/6EwB62HWXhO6O8r+Bc2rFjgC8wF6vhJL42pYcmUcoeEqq5kBKnLCZgFZHwBKkSC
	 XUH7LC22veOlA==
Date: Tue, 1 Dec 2026 19:46:14 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: David Rientjes <rientjes@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 09/17] MAINTAINERS: remove inactive slab reviewers
Message-ID: <aw8j17KYjspzCcjM@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
 <971d25c6-b398-3f63-1306-3525c38da7ad@google.com>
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
In-Reply-To: <971d25c6-b398-3f63-1306-3525c38da7ad@google.com>

On Tue, Dec 01, 2026 at 11:37:10AM -0800, David Rientjes wrote:
> On Tue, 1 Dec 2026, Lorenzo Stoakes (ARM) wrote:
>
> > Over the past 12 months 333 series touched the slab entry, drawing 1,487
> > replies.
> >
> > Roman Gushchin - 2 replies.
> > Christoph Lameter - 7 replies.
> > David Rientjes - 5 replies.
> >
> > Remove all three as reviewers.
> >
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  MAINTAINERS | 3 ---
> >  1 file changed, 3 deletions(-)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index a4843d383a39..739c3c142c63 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -17844,9 +17844,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
> >  M:	Vlastimil Babka <vbabka@kernel.org>
> >  M:	Harry Yoo <harry@kernel.org>
> >  R:	Hao Li <hao.li@linux.dev>
> > -R:	Christoph Lameter <cl@gentwo.org>
> > -R:	David Rientjes <rientjes@google.com>
> > -R:	Roman Gushchin <roman.gushchin@linux.dev>
> >  L:	linux-mm@kvack.org
> >  S:	Maintained
> >  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next
> >
>
> I wish there was more time in the day :)

Tell me about it :) I self-unappointed my own reviewerships recently with
exactly this thought in mind...

>
> Acked-by: David Rientjes <rientjes@google.com>

Thanks!

--
Cheers, Lorenzo
