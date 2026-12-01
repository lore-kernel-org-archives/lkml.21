Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154718;
	b=rC+NPv3joHf40Rk6qxxsBidpWquoSj3GT9FMvqtyx3JZVS3DW60nns6GpB/bEQ+ERXak
	 Vw2S6GTJmb9l6xixscjDZe8EmKxBtsH81lizzO5yawDcKsRwGO7i//L63sBO7SYqJiHTo
	 M+GsQPOrM26I/Ssda+4bgc/nKkIiJlNjdDk9OeSI4/yY+3rihuuCjnKzWLnYRZcxduGCL
	 L8wb0NukmQa2/l5VwacV7f44SKbsRN//SIea28FM9tFWYyC/HU0GXKy6hJd3xxPYmv+YP
	 1uK+9p6+FuBVHsOhAqasEmO8mxoDukTofml7g8IdTwXCgXutqZFSVJGXRdqN3WkUjYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154718;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=umHN0F2c8mYsCBK86IEtg+0paJxSB3VbfTujjx/lwcU=;
	b=cLSR5HeYrW4R0etUm1IiWnRxl4axGQinqGOdzdUMMyTqR2Igfq7p41VIryYct0SShQDO
	 UVKtENaqU81uK/gWvlVg/TxdbXv3kZqWY8Y13MVWQswJApnqpnEb7aueXStfrWoAmnI+8
	 Y6XTh8qb5K6sa8N60CrgR7YKnsvRwJ8hBKy55GzTjbk+glpmiOgSvkjf5Il0Qz2LcX4KT
	 JIFG/qYeAqY/a7zDSJ9XV2fyV3o4uOe0dZAqGiCOEd5Fw+JxJc8MU2y+GYDOOqoMTAcJk
	 pt1ykfulFTzM7qZhYUxBUCuuVW6HvkzX+LL6VT6/owi2RvkLMGW0N8lhV7kHpUwXCSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNnVXF5h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3367606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNnVXF5h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399C21F00899;
	Tue,  1 Dec 2026 19:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154717;
	bh=umHN0F2c8mYsCBK86IEtg+0paJxSB3VbfTujjx/lwcU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QNnVXF5hQNwMyUtdpoRkfjUet2uO2uValmVVs44sTsDksSqnDOkG3okRJ+cfS6Pxd
	 NdGQP4v/xa/N8+aJfQlejzb9tbmtoq5b6OXTmpOpS3g6za9GELqVxVoVrMyJ88pCUn
	 54a8wR3AdQcsWLDMwHB/xBJQWQ9UfYoK9hDNPYhe6uDewfGKSltUJJmSK1HfuRXepM
	 XQlVZCRkVmzb5KQK8RT6GSnCmaNFamL4mu2W/cLRNYdYu6h40u+NC/j1+/WBWn1ZWa
	 2ElvvSVCemLcECtIbQz8S/w98yGQeLEFO1oXVDsjFOvt2VffmHwCIm5+NYelFs/6yG
	 sE+u7tOU3XErg==
Date: Tue, 1 Dec 2026 19:51:42 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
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
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Message-ID: <aw8kM-3clJAUhGsU@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com>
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
In-Reply-To: <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com>

On Tue, Dec 01, 2026 at 02:33:20PM -0500, Pasha Tatashin wrote:
> So, we will have a data-driven removal process for the MAINTAINERS file.
> Are we also going to have a data-driven process for adding people to it?
>
> i.e., if someone contributes more than X% of reviews over the last 6
> months, will they automatically be included as a reviewer?

:)

Well reviewership and maintainership are both voluntary things, so I don't think
that works.

But people who end up as either tend to be those who are very actively involved
so I think it'd usually implicitly the case anyway.

In general this series is assigning large error bars to 'are people busy doing
other stuff?' so the MAINTAINERS entries are kept accurate.

--
Cheers, Lorenzo
