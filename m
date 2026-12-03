Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309986;
	b=uMM5uGZK3qAeu7XhcgTl15Wy3iujNRK3JhLOdKPMltmB0EN+WoXRgxoNLV1kwoygOowZ
	 REfjtNf3+1uahLVlr9IToKNK0j7diJSTaWe55k7er/hoajwccJf+tNnvorY9iyPBv+ivN
	 1Hcml3rjUC2nIQHkR9Og9uFGWyk7DSjB0k7G6qvKcsC2rwSa/D8WU9qxhmmbXTk8Qco8q
	 +he5ggpT0LYWGN6TOjjpX7G8ZODKX5rDtQ3KOItG+gG909GK0BfR4FBhKRyoXujajfqq3
	 xC0tfWXYL5xA7116EDwrmqwrHTbdFOoCfwdrTCPZpEYjsRrC3zSYX6cBWjKE5unJTHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309986;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O+BSQ46pDNZReNaoNtHL3l7WF6sV5jSBXmuZ4cRdsMk=;
	b=BWH/mdiE60Rj4OjLtqtE3RlXq+SzOmoPU+bwQOLlxGFKLaKVznm3oF1ZtvVtPMOwMCG5
	 Kwg03ibsGIRQao+UkjsuTtS15zS4PL4ODwx9rmTDeOEr0dR1sztm3v4t6A36+yX+L7UF4
	 EAk8id8NtSXLDmq/oHMloQWZYFj3XDcM2DLYSmHpGS8VgZ/jkkxdObicaRcGIy8eu2ktT
	 QfQy+/xCuw0bONLwuoeK1FHS/NMPCH1cl6Rwn3LNmt+0gqzRa3Ssnq4yRvOfU1aAtY+fz
	 oOhzEycDEXJPilPDiaDwbiCYRczDhEVTM80h+an/L8FL4WuKAHpG66jD9KkjfyurkeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rCJ8KVZ3;
	arc=none smtp.remote-ip=95.215.58.189
Received: from mta1.migadu.com (out-189.mta1.migadu.com [95.215.58.189])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B58606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B58606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rCJ8KVZ3
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UsvN0CWndLfXub6WiKrw6fj6Mx8EguCcg6kc0msuWMU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796309983; v=1; x=1796914783;
 b=rCJ8KVZ3MUbpxQkJ8iUtS+8tObY10KE+wHj5Cs9hhvrX/Uzd5IudezjE9WItb4eNV4DOuZh+
 ZePX0ept2DD+rbWGB5n3qZuUrOQOQePnNNm3+usBNX/UWEKyna8pDchCbT6qyOZjyzOEIYwVsGV
 gjM+pM8DOZ6emvxHgGy2rbPA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f03cd6c6397f5486;
	Thu, 03 Dec 2026 14:59:43 +0000
X-Mizu-Trace-ID: f03cd6c6397f5486
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:59:00 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, 
	Niklas Schnelle <schnelle@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-s390@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH slab/for-next v2 09/14] iommu: specify SLAB_MAY_ACCOUNT
 for slab-backed page table caches
Message-ID: <axGDcx3Bo45HapJW@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-9-7c680f02a734@kernel.org>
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
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-9-7c680f02a734@kernel.org>

On Wed, Nov 25, 2026 at 09:37:10PM +0000, Harry Yoo (Meta) wrote:
> vfio, iommufd and vhost-vdpa call iommu_map() with GFP_KERNEL_ACCOUNT
> and the gfp is passed down to the drivers' page table allocations.
> Specify SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Paths:
>   VFIO_IOMMU_MAP_DMA -> iommu_map(GFP_KERNEL_ACCOUNT)
>     -> s390_iommu_map_pages() -> dma_walk_cpu_trans()
>     -> kmem_cache_alloc(dma_{region,page}_table_cache)
>   iommu_map(GFP_KERNEL_ACCOUNT) -> arm_v7s_map_pages()
>     -> __arm_v7s_alloc_table() -> kmem_cache_zalloc(data->l2_tables)
>   iommu_map(GFP_KERNEL_ACCOUNT) -> sun50i_iommu_map()
>     -> sun50i_dte_get_page_table() -> kmem_cache_zalloc(iommu->pt_pool)
> 
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>
> Cc: Niklas Schnelle <schnelle@linux.ibm.com>
> Cc: Matthew Rosato <mjrosato@linux.ibm.com>
> Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> Cc: Chen-Yu Tsai <wens@kernel.org>
> Cc: Jernej Skrabec <jernej.skrabec@gmail.com>
> Cc: Samuel Holland <samuel@sholland.org>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: iommu@lists.linux.dev
> Cc: linux-s390@vger.kernel.org
> Cc: linux-sunxi@lists.linux.dev
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  drivers/iommu/io-pgtable-arm-v7s.c | 2 +-
>  drivers/iommu/s390-iommu.c         | 4 ++--
>  drivers/iommu/sun50i-iommu.c       | 3 ++-
>  3 files changed, 5 insertions(+), 4 deletions(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
