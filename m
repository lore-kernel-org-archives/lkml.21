Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267725;
	b=0/Q/BudWGB4KMRFMDeOLoN3frG3YWBPx7pHBEm2qXltEfrFfwP9bnEfMx+W0urdnGxnK
	 0PSKHDtrd9m3cjf/GbPJiYh5khH/g2SIRJ4+9p4BhdBZFBthfOV7Lz/BXi52ID5nU+LQT
	 IOJKaFwB4EU8KlD9nUOrWGrR/ewpp8VIdlxMVCARQbSGfUQ7OCxVkLs2unHkII2O0UVNa
	 nYKQKVnRsf3oyml6MMAhBTV/SN7aBtLzshdYpNek4FzCYB3IpGNxJ/iLpRasueiAM9Iqo
	 XKjCbix6NXvsuJrLk6PH6iEjhKYd8yUPXxfs32ioYddHPJJe0eRLmJgo/W6JjYPG3KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267725;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DqrYWDzs0vO7CvTnLWnGBSA8jZnMYNtytZASKBv/Cj0=;
	b=InPiIU/1tYmfaUud4M0SMesWhpPyvuPiYPt70tPmoGmWILza6a3tMKDASbRdAQokd7nT
	 kvN+OzXdlACF48Rp40r8bCvWs58d78Jfjxz2281OVy5UeNOmJVUc1GQuS7vRFreS2K3i7
	 F/znVvUSHW52T1iO6lam7G3mjZKFyRUB1637JKKT3S7muGDxw0+L5xjopwn0gczV3eP4e
	 kqqRtBPkXpDpNZXO3TUsVrah4yK8iueuK1bMZpJfrYDoY6QnJFXfzMRxVNPwjdHL1HupF
	 yu2f42XKInuOQCKeiR6r8mcX/lz+kJbjcDdm35BXA03SvNkkL30PE3E/o0L7WfbGKsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oJSYaxXS;
	arc=none smtp.remote-ip=95.215.58.226
Received: from mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8D7606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8D7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oJSYaxXS
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KwwkSDzj7FZOA8IGWebk63tVKAWquIkH0Q8OCn+e7no=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267716; v=1; x=1797872516;
 b=oJSYaxXSOYBozA8EnA2qC3ElBlBYL+uhiUaey9vSPLf10pkTU5WSjnXWXhOcoPQ+yJcfLKSw
 NCILHNrgl09sK262qRrSamBdRXxdUnH76Y7kAZmM5Qo8m6tTyrbhr8douUuWl3Zf0NnACikoYHZ
 wR/JSgwojPnUyHoNW2ECfZqg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c785cf925e10256c;
	Mon, 14 Dec 2026 17:01:56 +0000
X-Mizu-Trace-ID: c785cf925e10256c
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 09:01:54 -0800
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
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 12/13] MAINTAINERS: remove inactive VMA reviewers
Message-ID: <ayAg7Fmd5xKCnD6_@linux.dev>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-12-01225afefe67@kernel.org>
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
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-12-01225afefe67@kernel.org>

On Mon, Dec 14, 2026 at 10:13:20AM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 526 series touched the VMA entry, drawing 2,558
> replies.
> 
> Shakeel Butt - 12 replies.
> Jann Horn - 10 replies.
> 
> Remove both as reviewers.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
