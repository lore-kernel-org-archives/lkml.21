Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729896;
	b=VBY4dbR52BV/uYX8E3iRuredb0iQWrzDI//Y8khRuywERqLa093QSXcLPMBBL4/p3aaf
	 BUA4m1FuUbemWx9z45buhhzlL0GioTRe+WkqG5UPPjc94L5Is1jv27FFKVjeu8zltsTgZ
	 ZFA2udrjYWN+2ht8Mu+N0cyGufiaMzKDf4qqdi3EBCDBbusGZP53sVqEgY9to3Q6yHRlI
	 +gpr56RXs21XR4c/ZPQOAPH34NmNTZkVoLwsGPQH9HVk17TT+/EEQCj8TDegJDUDaUu4C
	 73eRUvUVt44hAM5Kti4n7NqJyeusb60X43dy38aHU7DGiVSsF3b905qRSuBI1gkooWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729896;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Cqs3vRT224e9HKuJDtWC9m8WrYOCn3S4F0SmPQNsfMw=;
	b=t7Z+fuHu/zJ/JJYNgnPcKyToQnFoeCSR378DIrGv5No1upGhIHWgfqsFXdov48jfmKs1
	 QXoWvQCzilOBKMYlTUlUAcqmi7QcGB6+FShmHgObr8G5W9saNWU0m1cjuXaz/L1oI3FPV
	 RrjpgG8AroYYNPwH5XHkkRl+ItjMQ6xRP4B9GSDsT1MwNvgJ8+h788AI6b1d+Q2dJQru8
	 Fce7ebtkgzcaXR8SxUNvccg4sCwqJ0N8xGNFI0oqiyot8Ge3crZd3rruH6fU43NOVGQod
	 GxDPGdg2cNF5RTBdvKbNZGy751S5eoIi5SiNKL6KF++hwNaTcdZaEMsmRQ4ncJmO+Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ew4046Ca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2265606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ew4046Ca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06DCE1F00936;
	Tue,  8 Dec 2026 11:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729895;
	bh=Cqs3vRT224e9HKuJDtWC9m8WrYOCn3S4F0SmPQNsfMw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ew4046CapW7txv+38sepLNEND9CyyeyJWU8pLBLK51jgVgO1OvMt+FPKrM3b2Vpgy
	 ERE0E5302GJOgfx9WBgtvp3aiQ1IeqpwE0vkTp53gbRbJ/3dR97bK73+m+L3aP2Pqh
	 +diYSci4RmjPZhHw2cQq7oXwWSgqoljTW1+sr4Cfc3atJe1gt5fIIaaiIasTGmP1v6
	 ByFZCoguSIPsBzIDqglZXEzx13U0ofceZyNJ6fcQ8xw6B19ildp3ab0pnXzomfJ6T4
	 YTyMAryBHrpd+baYzTMokpnf06A/0r+dPfzj1JvT/LnNzOHEOdO67UHVPbCdYXd1BV
	 1Fy1a3FThbC9w==
Date: Tue, 8 Dec 2026 11:38:13 +0000
From: Harry Yoo <harry@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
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
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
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
Message-ID: <axfr7EXo_xw1EFmJ@thinkstation>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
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
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>

On Tue, Dec 01, 2026 at 06:59:01PM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 333 series touched the slab entry, drawing 1,487
> replies.
> 
> Roman Gushchin - 2 replies.
> Christoph Lameter - 7 replies.
> David Rientjes - 5 replies.
> 
> Remove all three as reviewers.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---

Acked-by: Harry Yoo (Meta) <harry@kernel.org>

>  MAINTAINERS | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index a4843d383a39..739c3c142c63 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17844,9 +17844,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
>  M:	Vlastimil Babka <vbabka@kernel.org>
>  M:	Harry Yoo <harry@kernel.org>
>  R:	Hao Li <hao.li@linux.dev>
> -R:	Christoph Lameter <cl@gentwo.org>
> -R:	David Rientjes <rientjes@google.com>
> -R:	Roman Gushchin <roman.gushchin@linux.dev>
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next

-- 
Cheers,
Harry / Hyeonggon
