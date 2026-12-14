Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244135;
	b=iI2jAh3HIZkIAh1FhKJ7Yw+32u9z6WsTQ5RDG+ouqmbDyUwCBYWVFLGGiZUf1ZS0uT5U
	 P0pPxmUv+j5cBYTzY1k0xCoQqZTbhEolhKu9Tta6+K4A9aBSAQZc9yyWKlY5GQC772HC1
	 ttJGcDnDnYP7t9qmCCH9Drm5UIy9SrCgbfZ7heOF3r9IGaE5wOXjpWCQYjHFxJmk7lStR
	 RPAr0hLKX6NCXKm7p2+R8Y+mgL677Wy1gT+EvLfmpxs/XguyieqB44u8AlqecStFrBfO+
	 nnuQCff859iHT4Kkuaf4Wuv6rlaFGMbrYOjaV/lNM4xbee1brZ8mpGoDsDfD2zAUEMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244135;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zvNJXUvxb4w9aPMHZFFsZtZ3Fd1J7Q+EkA+PUMojLAA=;
	b=ZpHOUUEGYbj4wFKLC734gBzxeg3NqshjCP4uEreJgJmWqSrGlKNpA6eP3AsQ5Dxa9EiI
	 cCuY4akoHFmHu82ojOf/K+Nxs89P0Kk8ZMA1qlh0nwnC8Ljg9A2vZLlyO7IJuoKDkithu
	 B0tUrKFhxfTsVD2iH0LYkLPYc0Xy3vOYMDXsJ8gy9li4DdcYV1hs9FThqgKRP0vkZwfOG
	 J92cfQZFsgGNqfeIVMFLoP75iuNmQq3byJmEIWMOIQVr18yQ/1rzGTDlHvqffUhmChldo
	 mlLmhgz3LNBxfy44ZCo4tRRkog/Ji7lus+upKVmz1txomwqZghJC5y/GHyeGhPSWpJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ViikmKv5;
	arc=none smtp.remote-ip=95.215.58.42
Received: from mta1.migadu.com (out-42.mta1.migadu.com [95.215.58.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E7B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ViikmKv5
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=szXqv5Khw1OcdTeDGyKuQbJEP8RAwXruf5SooGRnxMg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244132; v=1; x=1797848932;
 b=ViikmKv5XSMFYUbrCwLZ/XwyPJMG3rXKvVKTzxeEYvtrv4piWyGRkisqkYOPX9SC7YVS6F2R
 mtIJQZw3OyetIDrdtEcLg6uzv4uRsulQK6fWdYCQlpRCahUU72w/Ux/NSHBOJAsyG8nRuiUd1pi
 7ggAxyp1oM+LgdaN4SPyAmd8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 69f45cb3aca6c4b8;
	Mon, 14 Dec 2026 10:28:51 +0000
X-Mizu-Trace-ID: 69f45cb3aca6c4b8
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 18:28:46 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 06/13] MAINTAINERS: remove inactive swap reviewer
Message-ID: <ax_E3gE-AKI1KhOc@fedora>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-6-01225afefe67@kernel.org>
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
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-6-01225afefe67@kernel.org>

On 12/14/26 at 10:13am, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 354 series touched the swap entry, drawing 1,568
> replies.
> 
> Kemeng Shi - no replies.
> 
> Remove them as a reviewer.
> 
> Acked-by: Barry Song <baohua@kernel.org>
> Acked-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 1 -
>  1 file changed, 1 deletion(-)

Acked-by: Baoquan He <baoquan.he@linux.dev>

> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 022648fadf97..e7569cdce0e7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17877,7 +17877,6 @@ MEMORY MANAGEMENT - SWAP
>  M:	Andrew Morton <akpm@linux-foundation.org>
>  M:	Chris Li <chrisl@kernel.org>
>  M:	Kairui Song <kasong@tencent.com>
> -R:	Kemeng Shi <shikemeng@huaweicloud.com>
>  R:	Nhat Pham <nphamcs@gmail.com>
>  R:	Baoquan He <baoquan.he@linux.dev>
>  R:	Barry Song <baohua@kernel.org>
> 
> -- 
> 2.56.1
> 
