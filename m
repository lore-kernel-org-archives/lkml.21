Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329031;
	b=sHMlNpRs7FWqlr4xyIhznbn4C03RSQfkjk8PGJY1BoENadwft6+oX5PK5Q6E+h3lL+90
	 ZouQR+LLCWvE4Wiso9q8PBYVnmzjDFWFcjMiK/5tZJeZaGNux+QTMk9rsfNJ+ME6BVhgI
	 cG5aek7kImpUJKL8/uI/6O6WvhX3iuzRDa80QXnHK3KzVIj7MdA5KaPG+Fky5UgvVy+36
	 W+fqzGfV3p5UCyhotaglE3d2FXkEQD/r4Vp/nznBdk2b+Ji4GSXylN3qwz0LR0fqskjbk
	 6/I9yJGFNl/EEBXpvLkGWKceK9VxT8G9n5nAj3qoRScpRUFEvV7CrGUTB+RHkZz+rtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329031;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JIqHcfP9QFKSEseAeRbrQDH03Y3ip0ymert8cGiger8=;
	b=jo0x84tz3RYg1KUZfiUtVBjv1vWFO35TIu9jWAOCFBgvEfA2e3gK3MvgYEMgEbdz6GUd
	 f2To95G6xWWJ/al0Pm6K7lL5IYH8lr81MMolXCeQ94z0r2dR3FyY8+tLGVHmm7PvmT+Z8
	 yAJIu2ZPZeI0Wl+y0MEZ+oXApg/9jnIxi5bHYrGUMenj9+NlUJv97mPguk7wvOg+PHXFx
	 MvCLxnAMmRvpE8e/jHGSapfN+JM33dldrxLJI1d7kcOetfaoO0NnTKTx3APrBdpJ+paLO
	 sHAh/e8Bgg1cZu40Hi8NvEe9sT9SNX5HPShH7hVdmG7hBZtpwCyq/UOf21u8rfiur7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S6qXE2Kb;
	arc=none smtp.remote-ip=91.218.175.191
Received: from mta0.migadu.com (out-191.mta0.migadu.com [91.218.175.191])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6A8606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC6A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S6qXE2Kb
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8jYib9jWvqk4mE4/ZVyhiqNaxHQxPyLU4S03HSAWxRw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796329028; v=1; x=1796933828;
 b=S6qXE2Kbtz03bG+BI/ggTwHqXSAmSxphWWEbL0C6SThmuSHg6OWlPadJrfcjqR8CU5+vnpBQ
 oc2ALmUWiqgNme2bKgp+rlAIB6MIB2lOa1MNNTvbuaHjTm/lGPluNt+lwgRjxUqA4TSJVhMskVC
 +82bYb2+6hSb2h/G5V8arYAQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 243590e37830f5d7;
	Thu, 03 Dec 2026 20:17:08 +0000
X-Mizu-Trace-ID: 243590e37830f5d7
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 12:17:02 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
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
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 14/17] MAINTAINERS: remove inactive VMA reviewers
Message-ID: <axHNoV4cbgpzEdkh@linux.dev>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-14-a20c7610600e@kernel.org>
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
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-14-a20c7610600e@kernel.org>

On Tue, Dec 01, 2026 at 06:59:06PM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 526 series touched the VMA entry, drawing 2,558
> replies (342 series, 1,675 replies over the past 6 months).
> 
> Shakeel Butt - 12 replies, 1 over the past 6 months.
> Jann Horn - 10 replies, 4 over the past 6 months.
> 
> Remove both as reviewers.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c634ce9eae18..b96f7e069603 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17946,10 +17946,8 @@ M:	Lorenzo Stoakes <ljs@kernel.org>
>  M:	Liam R. Howlett <liam@infradead.org>
>  M:	Suren Baghdasaryan <surenb@google.com>
>  R:	Vlastimil Babka <vbabka@kernel.org>
> -R:	Shakeel Butt <shakeel.butt@linux.dev>

No objection from me for this. I will let Jann comment on the other part.

>  R:	Pedro Falcato <pfalcato@suse.de>
>  R:	David Hildenbrand <david@kernel.org>
> -R:	Jann Horn <jannh@google.com>
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/vma.git for-next
> 
> -- 
> 2.56.1
> 
