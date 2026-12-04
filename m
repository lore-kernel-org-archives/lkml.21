Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372475;
	b=aGfP1itMg2kbg7BqVc+Go2XfqiA/kAPN8MCOFx7reHqnfYjFEh8odVvQpDBNMu9c+W/p
	 1marKHF8seK6yovLDto2oumih1kWb7614wG16QGCKU2QiiSAUUvWP6fYzBgQBb6ZVvTUw
	 uYQIEparAatoZ1TkjTe1S8yfEAtUszSY66Yq3IuKqLtAOWaPoAu0+7WEhmsD2u4mrRtY7
	 8kR7Ll/I2Chwp+HGyF63sljhaAb363ryPXlyrhRCWBLtBVG4JaWIgWnPFgLdLOiz7gQFB
	 bEsmIbD15z8j4YcO+h1cEJ6Cy/4ikdg4KkxOx1pA0u0gfnFiQx6wzQISQN9PD24n9DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372475;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xp4jKUyE4w1PE4Ng43iRKzDjHtiD9PWwXaSaEjIJiCc=;
	b=EKlS0+ovWvoscmaHD0AaqIhjmaDVxv8fD3aMgBYAOiiuJ/VSCb2wuSckDUm/DHIitRiX
	 HOaI7cWi5Zc9jnr1CUEp2u2SIC7xq0lwbBR45h+hO5drh7z0GnVmcj+ov2IOF/utIPFYV
	 rJ6kkDKf1KDwUISMlOUv7zWbJa5Wak0BMPnL+UuFlGFt7aiLtpUQ0RDw06H0KmNB76ZxX
	 XLw668K0SXzb4+Wd4eU1j6lNc9uF3cmP95wks4pEE+QjE/Ghh/szMNsr9lAgQ1P92Bu51
	 ervo2Tfz+lWWG2Gt9+5RORpAdsLGdC8uiKdy6cp1XS6Id9h9GQDoHEHM15fFoyvSspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrluTW6t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F24E606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrluTW6t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6481F000C2;
	Fri,  4 Dec 2026 08:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796372475;
	bh=xp4jKUyE4w1PE4Ng43iRKzDjHtiD9PWwXaSaEjIJiCc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VrluTW6tRjYgBh/bt+6K07vwbRu/NXjOGGEpA3twxg4DMGyiPIJ9HaqZRSaYMLbyG
	 5gCgfLi4azZQJNEHh5YFy3g9w65gHLRF8+PFAsFPFdn12q6u4jVktYK9GAq6pgRveK
	 yi68iQyduiZL3pHKACbXWh+VyEAxVE1prDJuXfI6zGQahoGR/VBP943HVMnWm4n7K/
	 LkQr3tsNc3DdM7OsksvWCJGOf/G2/Ef3y8HFNOM4bV03wlril+vWHEKUJpS9UmyqPg
	 yzqG6teqQsaQ9R6bEpfDQi1MKJiQFFSc9CRme84GBVuc0PKqaYcWZzyzlJc/2tlhaN
	 arp3UfyWiel/g==
Message-ID: <e39a2240-4abc-4076-b916-564b392cb3a2@kernel.org>
Date: Fri, 4 Dec 2026 09:21:03 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Content-Language: en-US
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>,
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>,
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett"
 <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 19:58, Lorenzo Stoakes (ARM) wrote:
> mm has moved to a proactive model of maintainership, and as such,
> MAINTAINERS needs to reflect those who are actively engaged in
> maintainership and review upstream.
> 
> Therefore, this series removes maintainers and reviewers from mm entries in
> which they are no longer active, based upon on-list activity over the past
> year.
> 
> Activity is measured as replies on linux-mm to other people's patches which
> touch the files listed in each entry.
> 
> Everybody removed accounted for less than 0.5% of the review in the entry
> over the past 6 months. Only entries which saw at least 100 series over the
> past year were considered.
> 
> Removals are per-entry, and a number of those removed remain active
> elsewhere in mm.
> 
> This is no comment whatsoever on anybody's past contributions - it is
> simply a bookkeeping exercise so the entries correctly reflect those who
> are actively engaged in the community.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

For ther record, I agree. As for a formal ack I felt that I only should send
it for the part where I'm M: - thus slab.

> ---
> Lorenzo Stoakes (ARM) (17):
>       MAINTAINERS: remove inactive per-cpu maintainers
>       MAINTAINERS: remove inactive memcg maintainer
>       MAINTAINERS: remove inactive memory failure reviewer
>       MAINTAINERS: remove inactive GUP reviewers
>       MAINTAINERS: remove inactive migration reviewers
>       MAINTAINERS: remove inactive MGLRU reviewers
>       MAINTAINERS: remove inactive swap reviewer
>       MAINTAINERS: remove inactive KSM reviewer
>       MAINTAINERS: remove inactive slab reviewers
>       MAINTAINERS: remove inactive zswap reviewer
>       MAINTAINERS: remove inactive KHO reviewer
>       MAINTAINERS: remove inactive THP reviewers
>       MAINTAINERS: remove inactive userfaultfd reviewer
>       MAINTAINERS: remove inactive VMA reviewers
>       MAINTAINERS: remove inactive mm core reviewer
>       MAINTAINERS: remove inactive mm misc reviewer
>       MAINTAINERS: remove inactive rmap reviewers
> 
>  MAINTAINERS | 28 ----------------------------
>  1 file changed, 28 deletions(-)
> ---
> base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9
> change-id: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11
> 
> Cheers,

