Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155543;
	b=PHaVv7O+ithhtgdPfyW9bzeu4U+CyOpsyrQbHqjDp7DQhJYnGNknZTxXkVK9vR3d4Qv3
	 UxYN5pcc290LUC07IJG3c1/IoXbKnaxG+Fmh4i8nFHjSUX5tilUfMvSvqkBLbvmCtGOXl
	 sJLe57imTbLGurtsiw6FBO6K04ZAPrv3ZVG4BQ5vzXMMfRdq9QHXGKJKBSjtCHvRs6zPB
	 DkfZge9f4euIG+XXu9AZWA/tAAWVX3UKYxz9XsVkvmnpvlrrg0+IsqTT7zTuyh9WoSzgA
	 DEnEzovF2jQsXQpzutGsa5LBNHGTo5A/3tCnIhs0Th4D1hpYRVlmd8A4FbnJj61PLKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155543;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=n8a1zu8b5Pt3O2a1GF4WRJmdTdZo9/GWdotqKjv+5z8=;
	b=bAG6OgnLIqpvjNZb/0OeuFDleLDupFeuY4U3rG9OAzWrSTLNLnzxMCJFH5UqMapjsWVF
	 QOiBJ4As8lvIsaSdd6zjo9D9MpNisenqmWYGL3P3qB5cwWncNmchVKhTTEaXyxlynD3AW
	 p4z/b9vDEpHObsBsQOuExTr+FmE+WzqSxZgP/Zqk8kUlyNXTShrrPY5C/K1IJgdGf58iN
	 adajVD7jIgV0wJaNubfnJ3+lE+UwPal7hiBd7LjfHnHmbF2rzT51uR6yKwMH6lC1FeAnH
	 E3HXKQs+TIp1DnjyZZrKy2xDXH/Az3GJ85ZsUs7l/frgMBdrLwxiL7IYUePk4MGBwwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czndcwr6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657E6606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czndcwr6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9938C1F000C1;
	Tue,  1 Dec 2026 20:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796155543;
	bh=n8a1zu8b5Pt3O2a1GF4WRJmdTdZo9/GWdotqKjv+5z8=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=czndcwr6cwy2RUFmWH8uGSb6ZdteV4DFCt5oBxenQB1jfE8DXpo30dzXGCrceR8z4
	 nuL89P0wKOTwCL5JO5uR+qw1cGvZP+pZQuNZQLG6R0jPrz5YXP9gKQsLAft7t7ywpp
	 D6rSrb+S093dKCCn9ptUFbOAbapRehKj2YUlo/ttUg0tY02Xg6BHxAMY9wAVpe+uZU
	 mZlI1/0CuoOauLoF8dKt9nHKFb3X0PgOyW71TzeZ9+z16OYfk/12DFv+KpkUW3eEVv
	 IMYP4/pYLF+im+8kDdAs7QTMvK6L/RHTx12m+dM50w5BOxDrn+HI1nqHPJ/H16aSY6
	 JaZxWqfY55jPA==
Date: Tue, 1 Dec 2026 20:05:27 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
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
Message-ID: <aw8n9tY4G9thp-Ja@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
 <20261201193049.294531-4-joshua.hahnjy@gmail.com>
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
In-Reply-To: <20261201193049.294531-4-joshua.hahnjy@gmail.com>

On Tue, Dec 01, 2026 at 11:33:08AM -0800, Joshua Hahn wrote:
> Hi Lorenzo,
>
> Yeah, I think I was definitely not reviewing as many migration patches.
> I've definitely been more active in the numa placement section
> (migration and numa placement used to be one entry) so this makes sense.

Yeah, I think a lot of us find our priorities shifting over time, so
it's really just about keeping MAINTAINERS fresh and accurate :)

>
> Thanks! I hope you have a great day,
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Thanks! You also!

--
Cheers, Lorenzo
