Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328860;
	b=Hcf852IJrORSc+2kPi03EWz0riu2uZQUkyDCgHdLgSnZTea4T370NVh+qDQZug8OFpYk
	 H+xlPd24Abh2Ev+yx2WFt+wlKHMCnWzVq1pljdD8ncLCQiFBkjepcFo7V2usZU3lJDKc5
	 9XXIdL7/lJnvGL2FlUqd6ObHct2QzkBj/XZ+sbr0Ej38KmIB1uh2D1oltiUHGN8Jq9X/Q
	 dchMHRz7iofNxz2KJuW1fML8tw422HhyDBeZTpOj+eDwhp6Fmp1k7d5iF0KlkZK+EdqZ5
	 W1O2KUz7yoxgNjXSkiZk42ATbVo9pCg3sRmnMtWpuWrpjGbB/8CzWRIUmzNl77cZYnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328860;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HaaAT6PRhVvhnOODxHv+E4fiM2Cqijy3MUFuTHSCB/o=;
	b=OgO9Oc0nniJUyPQZGf3hLRK10cIvb31Cf+CUjyc6mchUab3/GxV+BSW/zgrgqvq2L7DJ
	 fwAsEAcQa62Kp9H6WlTypp18UGYMOclN5s2IMVjHPDaqTydTOvq0bn9KAafotP0M6+mqk
	 l4jocSXCPhU69UQecVVuJ6923LBCaWZnquvnXFkaX/5JxsgbwkLSzGB7t0g43DoKZychr
	 3oYsSkYgEE8CdlU023Xtw5UDpPxE2dFANCdfxoNqyk2kBsL9xtmIuOZ7PQJWffzcZGFn6
	 4gNETUupw78B2pt8BaG6/Vw/ObA3NoYbASJeaIDlfbO2vwSoPORQhY1IRON5qQA6c9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tKQb5HOB;
	arc=none smtp.remote-ip=95.215.58.206
Received: from mta1.migadu.com (out-206.mta1.migadu.com [95.215.58.206])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27939606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27939606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tKQb5HOB
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1xmvzHlJIegbkcNtwDmWz14gJaVHLdB7rZ6o1ujONN4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796328858; v=1; x=1796933658;
 b=tKQb5HOBiOG45kkZU3MzPx29gxyp6F23aEe5sgkoStOTRkqOAttvmQHHZx2YKEZYLvQyxf/9
 qmRG1sHWOqlo8+e09tgeqWTTTPmGSLAdmkJ5iyBqlMmFUL3wypkN7DmKO4EvirXOFkwK+QFBttm
 XjdIG+Am4pQXtyFXIGnI2IqQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fdcbf8bc30bf777d;
	Thu, 03 Dec 2026 20:14:17 +0000
X-Mizu-Trace-ID: fdcbf8bc30bf777d
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 12:14:12 -0800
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
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axHNXbFRzigP0e5I@linux.dev>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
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
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>

On Tue, Dec 01, 2026 at 06:58:54PM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 460 series touched the memcg entry, drawing 1,669
> replies (277 series, 911 replies over the past 6 months).
> 
> Roman Gushchin - 16 replies, 4 over the past 6 months.
> 
> Remove them as a maintainer.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 5bc0167f1a48..77db5c2913fe 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -6863,7 +6863,6 @@ F:	kernel/cgroup/dmem.c
>  CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)
>  M:	Johannes Weiner <hannes@cmpxchg.org>
>  M:	Michal Hocko <mhocko@kernel.org>
> -M:	Roman Gushchin <roman.gushchin@linux.dev>

Please drop this patch as Roman will continue to help in maintaining memcg.

>  M:	Shakeel Butt <shakeel.butt@linux.dev>
>  R:	Muchun Song <muchun.song@linux.dev>
>  L:	cgroups@vger.kernel.org
> 
> -- 
> 2.56.1
> 
