Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153591;
	b=YFaqazQjm8cIZWX33cwea4raXThIBllUFvMriUB5eKZdRb2VUSdtNsGksVWTBtCOkZ7X
	 /doRjsdr0pfIHKueiR2vI36gqqmjrSdVT2/JgXwIqQDADbSl0Y1ggJEwT5jsgC+zXquLG
	 //xzZMfO/idnOipxV1kqgIbgYfhXRS3zUPWYM/kqJMxbGC7ayaaj76KkvjQKhEfYq9Y6b
	 pmvcFGsGbQsJr202U7fjZvo9tEttdsQRweA/8LKThIQgjKZ2yKtAgmT/qN/BZgFpqgJKP
	 70eIZD/RPh6+xesnJdNh4OnSDwWbgXbzfdZSPJp2ajVknSzq6G+FtMbc3ycaM0vDQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HDgi4mPj/alRqoYS8Zhbj4pV9FCTOWGJ4zu3DXZD5Sw=;
	b=rzbWUo1GwGAn2naRl6yqwfm3ZbRMu4B3w5I2ZA2crhk9ypkIoDkjMyMEw/op6/OF2ZKP
	 Am86hvbIXzQK1oyhH0em7683ksjjIf4hO8SDNyLahgYu3ZIKjx55DMYN93wLaqNCLizm1
	 E2gzkBGCxPCCCiCgNe2gLYcGbUN/KSp0QIY9PiwghqOsGIbB5x6ApOqKVGMgRmGcywilR
	 o1pADNHa81R9q5iFigG0Rz6YE2BnP6PhLwnFwFY9rTfOn0t6G7feFhPD+Gn8icX1UEXMv
	 V+Kpy4eX1cjA7jMA3ljBbXc3wl7vlx0A2aU66lEtSRC4xBLLYvZyiulwvY6K6h5muEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQ70h71j;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAD7606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DAD7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQ70h71j
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-486f013db83so3912195fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796153589; x=1796758389; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HDgi4mPj/alRqoYS8Zhbj4pV9FCTOWGJ4zu3DXZD5Sw=;
        b=sQ70h71j6ghpPeJ6/gDaT0opOiDHScIZa13r4jgTiKM+u28UGSiD0y2lYCEf7w+F/4
         +Gdd8dWV7mGW1d0RksEbBRdEqHdeceRa0WSiNdKBDCItNirwxkrDg4JE/Dw2aTWUITjn
         qTP7eO5bZhRssi5IH7FabMiBgUhXfVujXnBLptnT7V8Vq2d48DQMqoCXhfxeatW90lZ4
         NySoYfxQ1rSTJkix53j/cwIxmsryovpI5N+6y8dt9lIxanHUnLwjS++Heop1BL9Bp/jo
         cQg9XSfFG3W1zsYthIfT1QX80dEyBQ4XN4GUvZIkzsZXJSTXe2PuxrAYlGjO8irl9dg3
         PndA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153589; x=1796758389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HDgi4mPj/alRqoYS8Zhbj4pV9FCTOWGJ4zu3DXZD5Sw=;
        b=ZNuG6n+aDXTzWth5oF+IsH8lil+oC0dEbPsaayYCLtQZFPIyFQ78L7IxjZwBslJrmJ
         hjy14f3SwtXs7UaB6y4ofOBeMXWlTSoQMxhZDcP0978Jq1TxXfIgEDEfumOs06z7GLft
         ldOwCZzkEC2jYri5za7EQqd+8Dz3qZHqkgaU6/aGQRMyC6dSW1PJRDQ4KCWhQ8aq5y2P
         L/FTOJetK9rYUCfZuMaLlzb4ta4ueNwuLAXsjZHEVWjHElu02mE9gn6gJQ68JnGtLka5
         iTO2NSTKdnGWkw+KvbOIu0TRL2H7hYxAF/TqLCarVFiqhszSU/Llrod2n72s5ClurrcA
         xoog==
X-Forwarded-Encrypted: i=1; AL+hErFJIczaykiBgb4YU6VoaZVVgsVMU/iqtZoNZ4Sb1iPXG7kUS7ht7awWzTENHWIDdv/D8nR/eH6Of1W75Ck=@vger.kernel.org
X-Gm-Message-State: APuU4Z8a515ejN91Qp8P9lt7WZIYy4eSMti+dg/tmRQRN7faZOonEfWM
	HjO9Duf6q7O8rncORDqDKJ0azs1oqJYVfMhOgdQEKh6/hTzxVYRBr1Sy
X-Gm-Gg: AZFdTZeRT5yHPy5mscMaeSahaGrpZ+0hDI0/n3HBF5u5hrO2t5ad7ocCORjI3Qbg0R0
	q+50KFrLbgJd6xhlwt3camDGiYmVvrhmbvTxSDpMlqr7Fugh3nIoFJ/6oR4JWhLszEBLF9v77ik
	iK+fJLSS/X38puTVK4dmd3ETl6pMqfwX3tSKb6JtgLWBatiFCPq2xy/Ze0S9vQH3jBjlputBMP/
	zcMQlJHMPkZ76Vds3XPOMlZ5JmyU6/jSLdjf2zaC3WZfKcWfLw60hN5QzxbYfiIYuaGPfpodWsN
	ob6LpX+iiQonGkZOh6/nu5gvc7bPvufQWWjRaIOaNLrPAueoUYZb4SQychOlqOfDaoKQgU9TJN1
	yQ7U9PUDuH0Mv3D0RU/9iQ7R1BmD+YSRDNnx57R/LsLu5/3t3v+iU8sk2p+MZYO4LOBizdQdZMI
	vewWwrPNpZhHSsbgQvN0HMcMJWTxMUrU//fOjgS040jl4zg2lNZp4k1hELycXLorvpYkIJOKC3k
	IU0xBuhi77nsGL2m9jwoZk8/YgUAO3tNOpMCITTvN2X402TzKdr49E9yRkYlpWmcRjB2MF775Mm
	OTrX0Z+us5BxOE8mneib8lmIDevUuN9wrugCUESGaYAtYjd8JaB0HsNXe5s=
X-Received: by 2002:a05:6870:712e:b0:49c:8cd1:d293 with SMTP id 586e51a60fabf-4bc7ce7a9afmr32402467fac.1.1796153589354;
        Tue, 01 Dec 2026 11:33:09 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5f::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d57csm32215229fac.1.2026.12.01.11.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:33:09 -0800 (PST)
Date: Tue, 1 Dec 2026 11:33:08 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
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
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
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
Subject: Re: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
Message-ID: <20261201193049.294531-4-joshua.hahnjy@gmail.com>
Mail-Followup-To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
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
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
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
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>

On Tue, Dec 01, 2026 at 06:58:57PM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 282 series touched the migration entry, drawing
> 1,328 replies (182 series, 772 replies over the past 6 months).
> 
> Byungchul Park - no replies.
> Joshua Hahn - 5 replies.
> Matthew Brost - 23 replies, 3 over the past 6 months.
> 
> Remove all three as reviewers.

Hi Lorenzo,

Yeah, I think I was definitely not reviewing as many migration patches.
I've definitely been more active in the numa placement section
(migration and numa placement used to be one entry) so this makes sense.

Thanks! I hope you have a great day,
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e5163bfcc858..64d95ecca4a0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17644,9 +17644,6 @@ F:	mm/workingset.c
>  MEMORY MANAGEMENT - MIGRATION
>  M:	David Hildenbrand <david@kernel.org>
>  R:	Zi Yan <ziy@nvidia.com>
> -R:	Matthew Brost <matthew.brost@intel.com>
> -R:	Joshua Hahn <joshua.hahnjy@gmail.com>
> -R:	Byungchul Park <byungchul@sk.com>
>  R:	Gregory Price <gourry@gourry.net>
>  R:	Ying Huang <ying.huang@linux.alibaba.com>
>  R:	Alistair Popple <apopple@nvidia.com>
> 
> -- 
> 2.56.1
> 
