Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334596;
	b=qNmSGaaCddOUAcaYC1Kb8ctxGzmZQ7/B1xoE8dNHcGgtQJ3x9N09D0oGuP0YtKK8HkGp
	 iNFJU3JK6y0ELkrKWc4Q2fY46sn3UZvz8LXsO4wAlmMW1bKPSpMloN03VWcgs/dRutKgO
	 mvW63wD9/kRUeyQYqX+Y9UdkrXpweh+ck/23NOgNb5SyMbfDNRYHEp6rgADEByVZLXExP
	 DqkYfRFkb8iVOLoHgtu3RZYsjQ202ebdx/Fnc2CQJNcHQsnX/vWeaQveYSQmyHEev44Fv
	 FR7rwg13FOdoT5drIp6gNI3iJ7XjJ6LZ08yVJS4z+0F1FqDETyRRav5O2v54zUisPiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=YrHnEiAo9zOquepBOarHxAn+DPddMJKO614isEMXKoE=;
	b=Of+3j4jyz3jKm3HlN3A82MGNt8utfR2iehQQ/U9Jz5BjK5Gx8wyzB8/6vkhjGrTmfA8h
	 BEej3L865eL74IumfRIu+zeU8afYSGfqjhbnMy67bRa4ZfwPsHVr6fgzXjusA3DXlFOJg
	 Nhrj8PwQi0VB00v4CVGmLDNBqVLo57b7Ws0/YljlEC6Z+3OezClvjiWJyHP/UtJqwisa+
	 +Jgn9ZaGTBE6VVBuLGohCw2tqPuURSnil1SZ8sNTm7/ZyJ60OW0qPqgsjkKkecP96YU7S
	 JCnK+Z/DZIlbs/oEva7UN30SaBUiJb+KVZvQiUca3WP8wo2VlhyeVFubU9/i9eM+1GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2D0jP6S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0008B606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2D0jP6S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC41D1F000C2;
	Thu,  3 Dec 2026 21:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334595;
	bh=YrHnEiAo9zOquepBOarHxAn+DPddMJKO614isEMXKoE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=P2D0jP6SCGh0WAoquwF03EyVctO7XHleEAFD6gYsfX/RrEpDmrtv03iLYlWuCgDR+
	 z6ccfSH3g2bpPkZJRt0pIgLgNmYZ2t31GJC85moaha6bTNTbpmX6dcCjOaZTyhq7U9
	 MQfqSTOy/UTdgRtINycrMcwG1T3PLs+Dyl3HJMg9GSCwqWVF3yAfsQC+SseF+NGZqq
	 9xxMAObB4U41s9b1Ntak2udDOz8rDuznf75Iv3nOsDtmsulie2vOUgtYrwWOuFTxzj
	 7E+vnc99CGt33OFx4BSx8NU+MkMcnHxoW9o6Py/tZ2x17g96O0hXedjIX1zyuExFhu
	 MfdZpEEtDm9SA==
From: Roman Gushchin <roman@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,  Miaohe Lin
 <linmiaohe@huawei.com>,  Naoya Horiguchi <nao.horiguchi@gmail.com>,  Mike
 Rapoport <rppt@kernel.org>,  Pasha Tatashin <pasha.tatashin@soleen.com>,
  Pratyush Yadav <pratyush@kernel.org>,  Alexander Graf <graf@amazon.com>,
  David Hildenbrand <david@kernel.org>,  John Hubbard
 <jhubbard@nvidia.com>,  Peter Xu <peterx@redhat.com>,  Xu Xin
 <xu.xin@linux.dev>,  Chengming Zhou <chengming.zhou@linux.dev>,  Kairui
 Song <kasong@tencent.com>,  Barry Song <baohua@kernel.org>,  Qi Zheng
 <qi.zheng@linux.dev>,  Shakeel Butt <shakeel.butt@linux.dev>,  Axel
 Rasmussen <axelrasmussen@google.com>,  Yuanchu Xie <yuanchu@google.com>,
  Wei Xu <weixugc@google.com>,  Baoquan He <baoquan.he@linux.dev>,  Baolin
 Wang <baolin.wang@linux.alibaba.com>,  Zi Yan <ziy@nvidia.com>,  Matthew
 Brost <matthew.brost@intel.com>,  Joshua Hahn <joshua.hahnjy@gmail.com>,
  Byungchul Park <byungchul@sk.com>,  Gregory Price <gourry@gourry.net>,
  Ying Huang <ying.huang@linux.alibaba.com>,  Alistair Popple
 <apopple@nvidia.com>,  Michal Hocko <mhocko@kernel.org>,  David Rientjes
 <rientjes@google.com>,  Vlastimil Babka <vbabka@kernel.org>,  Harry Yoo
 <harry@kernel.org>,  Hao Li <hao.li@linux.dev>,  Christoph Lameter
 <cl@gentwo.org>,  Roman Gushchin <roman.gushchin@linux.dev>,  Chris Li
 <chrisl@kernel.org>,  Kemeng Shi <shikemeng@huaweicloud.com>,  Nhat Pham
 <nphamcs@gmail.com>,  Youngjun Park <youngjun.park@lge.com>,  "Liam R.
 Howlett" <liam@infradead.org>,  Nico Pache <nico.pache@linux.dev>,  Ryan
 Roberts <ryan.roberts@arm.com>,  Dev Jain <dev.jain@arm.com>,  Lance Yang
 <lance.yang@linux.dev>,  Usama Arif <usama.arif@linux.dev>,  Kiryl
 Shutsemau <kas@kernel.org>,  Dennis Zhou <dennis@kernel.org>,  Tejun Heo
 <tj@kernel.org>,  Johannes Weiner <hannes@cmpxchg.org>,  Yosry Ahmed
 <yosry@kernel.org>,  Muchun Song <muchun.song@linux.dev>,  Suren
 Baghdasaryan <surenb@google.com>,  Pedro Falcato <pfalcato@suse.de>,  Jann
 Horn <jannh@google.com>,  Rik van Riel <riel@surriel.com>,  Jason
 Gunthorpe <jgg@ziepe.ca>,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 09/17] MAINTAINERS: remove inactive slab reviewers
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
	(Lorenzo Stoakes's message of "Tue, 01 Dec 2026 18:59:01 +0000")
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
	<20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Thu, 03 Dec 2026 21:49:54 +0000
Message-ID: <7ia4h5gughkt.fsf@castle.c.googlers.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> Over the past 12 months 333 series touched the slab entry, drawing 1,487
> replies.
>
> Roman Gushchin - 2 replies.
> Christoph Lameter - 7 replies.
> David Rientjes - 5 replies.
>
> Remove all three as reviewers.

Acked-by: Roman Gushchin <roman@kernel.org>
for removing me.
