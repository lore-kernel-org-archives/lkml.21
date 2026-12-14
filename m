Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264469;
	b=Y5T4Nd6WE/DD2L+kh0ATVD1uVkdU/0Aa2O5pHgg1fjKg2A4sXk0630y5Aa7vwyoPOQEk
	 K/XylUgDeZfHMnFIk/aSvBfgWQMU8C60xKnCgNadHtYeNcLZa+m6Be5pbIV7/tDBb9dDs
	 EKFC5TcicaA0l/HNGgaLCHAD61Q8De308EvD6XIcH6bjnxYjmrlPldH3Uix1CFwVQu+aY
	 Kpq800IsoGRdgYqgYJD0lbeqlYb+BTtV8Zv07jqkC7DiI+tUzCD3pvyEFWsN+SSHzTmYj
	 mTYZ8QddDV+TJf1gx54n7BeA9LoaYTCfK3dG3gtVmZsbhmZX/0WAvqWOO3JsVv1gDuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264469;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6M+ResI0MWFVKGNfbuCfmUZIQOh9upi9WNkDBeDurb0=;
	b=BW7hm4wF63iCUyBm1FF9rH1Ltq9mT4dDwCz1oZaRHvKSkmkqzAc8iZ1p28gcNXhqbJ/F
	 J0VlmUwmGUIjKHEcWnVb+6a5gXDZ3Wh2vV7esgK5UBpwg3pmyDPtMxSPtckq/p45bTjEa
	 8gMkfBNije3UvZNEF1hCiz4N+2DUBMpK5H34qpO5BTrPk82u+2gWYKhXxLs6Jvn0znz7U
	 cezk0QciaDqSoGoN9ICOz+o4G85dnST/MwJIVjUSyonQ7LC5PMDNrDw1mFNa1A78K0tdB
	 gN4BPR2abFklskz2Ppww8NJRtz8wAEBhjuFPtU5WltF/JOBWg7Xoyos58lMCU8ZelCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4UmSkGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE54606A697
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4UmSkGj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A781F01564;
	Mon, 14 Dec 2026 16:07:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264469;
	bh=6M+ResI0MWFVKGNfbuCfmUZIQOh9upi9WNkDBeDurb0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I4UmSkGjTr3jpOYxnuZq43X/drgzLCbjOBNDNPjhlHcnRX5PNwPucs1vp5HWw+Kcz
	 2DvBw2FJJJ25xlQ244wVnmlP34we6WkO3/cvk9f5+6rf3u43oLWaiRYqWQfo0gnr+x
	 9O746pTMsu0gjDz9soX9Vp9yonw1IWHBzap7bRTBnBwGLryPjPHdf3z5iaAsTWgNdo
	 cHAU5z8X42hE4132aoNhFIgSiE7tT+nYvmbPzOPSAiGiABZs6HelEv7BEw44zDzPLB
	 akbQUQo37nPKUyLbiY747oIIUm/TR/4JFUSyn6hC3nmKLr7iK48enPUp5e8cryQrOt
	 Lw9zD6xsR5mfQ==
Date: Mon, 14 Dec 2026 16:07:35 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>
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
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
Message-ID: <ayAS-KtHz67wcL-3@gremlin>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org>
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
In-Reply-To: <ayAC7-5MFPK4wEyk@cmpxchg.org>

On Mon, Dec 14, 2026 at 09:53:35AM -0500, Johannes Weiner wrote:
> On Mon, Dec 14, 2026 at 10:13:17AM +0000, Lorenzo Stoakes (ARM) wrote:
> > Over the past 12 months 189 series touched the zswap entry, drawing 893
> > replies.
> >
> > Chengming Zhou - 2 replies.
> >
> > Remove them as a reviewer.
> >
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> Chengming is very good. My understanding is that this is to prevent
> the situation where people send patches that go unanswered. Since that
> is no risk here, I would prefer to keep him on for a bit longer.

To be clear, none of this is a judgement on people's suitability, it's purely
about reflecting available bandwidth.

And while it is about ensuring MAINTAINERS is up to date, I think it's only fair
to set expectations equally for everybody.

Obviously though, as mentioned in the v1 thread, this is all open to discussion
in the community :)

Chengming - do you feel you're likely to have more bandwidth for zswap moving
forwards? Do you feel this patch makes sense?

--
Cheers, Lorenzo
