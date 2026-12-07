Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673197;
	b=u9Fx67dspngnUNRDu5+0W/3Li/dZJgmgw0z6qZV1+5yRIs7abmFLlTuqu45Nssy9dFEP
	 mLRaJRpep/vucp4Om3RNq75ALqFo8vu+ckXGSa1IvbRTepSBxkRsz4DwiSYVPgSatpQxL
	 VkJGumZtLLlbmO3oSyFB6oxkuz6VFNg01yT9MvxQjA5qPoAL4nBTxYywQJwMIb8koRl9j
	 mvhYgR1PgYi6icFtJhyXVRf5M83lCdz9h16akxUulIGEOP+egqmxcXYFU3O3LliMj9zTJ
	 IfZKt8D6/UvRRorgJh2DSGv2jBgjXBpR/8rHbDar1tSgSQkfTGMvsj/xVIAsVdkcmNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673197;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uDHITpsqbYV/mCtzEA4STvRI1vMcc/s8me9WRme8OFc=;
	b=fKK9brl6AycXbYAc+kZbxCVYEt/NPp6iP3hPi9jKlG4Y76x4KyXXHWbaBMNWn/5eGhng
	 sDNYA/2HixHc699kYTM0pfnd8qzjoyvJPsYZHzAigjkQykzi4tMnT79Gpnwl3u3ktsqtm
	 g4cnGM3V7Luz+GvSkevii8gvertb7MyWMf6WLOLv9LuWJiA8XJQGjIkAmUnjdgZxmJ8mu
	 KWfBibi0r/dEyTLnN+IgFZaPIx/+ZXv0VkNYUJ8jLBjDwSHwag7cvhGxGliWfcvQSx0VF
	 ZeBwSaG4CJDiLx/wYOKx3nIfsLOwWXu6cBMvixXQRk7K75M8fmQe0xNyGFti5i+CBpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDZxIoqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD72D606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDZxIoqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9781F00A17;
	Mon,  7 Dec 2026 19:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673197;
	bh=uDHITpsqbYV/mCtzEA4STvRI1vMcc/s8me9WRme8OFc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SDZxIoqTj45YINVW0arTRgISk/gxJm8aOF5FhIzCHRA8g8js6CMhLPPrXARR0VJ5F
	 CxtBYSG/x46XpVjYjLdLOvvko/OnnYbT0e2qsqfELoVQ6OXUBRsT06bKl4GcR7346H
	 SrI+3/ZYGBRheUJ+jzAr77deAYo0c9AyVh+se8JwUhVhgGKe+j22MUifX9SWsJvP84
	 RNEQ9QPys4infGj34DlxjGDTJMAgmsJRz41uOedugq0OXrqngJRHgcAiS9DPiHfXUp
	 z+J0QCm97hpL6QIEkB47YDXZS6DCldnzZd5qdDuOHCkrtvIFLdkCSvcqwpXSN9fVhb
	 cO7oN05pa01vA==
Date: Mon, 7 Dec 2026 19:53:05 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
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
Message-ID: <axcDUOjhaLGK3-0c@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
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
In-Reply-To: <axHNXbFRzigP0e5I@linux.dev>

On Thu, Dec 03, 2026 at 12:14:12PM -0800, Shakeel Butt wrote:
> Please drop this patch as Roman will continue to help in maintaining memcg.

Hi Shakeel, sorry for taking so long to get back to you on this.

As per other responses, this is really only about bandwidth.

16 responses over the year and 4 over the past 6 months, for a component
this busy, suggests the bandwidth isn't there at the moment.

As David said ([0]) there's no shame whatsoever in this, we're just trying
to ensure MAINTAINERS reflects those with the time available to do the
work:

	"A maintainer that is unable to keep up with the responsibilities, for whatever
	reason, is in fact no longer maintaining that code.

	...

	It happens to the best of us and there is nothing shameful about that.

	But that person will be listed in the file and contributors will have the
	expectation that people listed as M will actually take ownership of their entry
	for code submissions, reported fixes, high level guidance, conflict resolution,
	community work ...

	This gets even more important as we delegate more responsibility to MM component
	maintainers."

So I think it's a question of whether this is likely to change - Roman, do
you expect to have more bandwidth for memcg maintainership moving forwards?
If not, would an R: entry be a better reflection of things?

Thanks, Lorenzo

[0]: https://lore.kernel.org/all/2c8b1e97-8b22-458a-a84b-2e7e012bac03@kernel.org/
