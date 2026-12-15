Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332891;
	b=anvBsKeDyezkY1WR2GdzOoLcnWKozPTXnaZBTbDGlyHQ2y/jZVOEgLcJ4Mg65Exbkd4h
	 K2hO70QAx3wlpU3DUZb3wkaXfvYS3c9K5DKmZ0st720Y9Ms1/QC3pNnhR2TWi42EIIbwD
	 X21jI4slnGk2BgsPtmong67TTO42wZ/kpDMBz7WU2b+rDPzh5PamhhsUsi1lwIEzu7FVu
	 CIbnRxHHUYLmzosdGo4wHv0NUh5RtebiWaR3ASBtM6D+oKiThMHvybaboX2OeY+zvYpJA
	 0nwWfiuc6FS2eI6wwZXRwoJwbDhAGw/sgHVUpsKrsAhyXK3jQkUexDXijJN/0WDeW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332891;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=uOM2IJyIh85oqK/Ha43CriBkrcr5HqByjjnX1lfOUGA=;
	b=wfiVbAvfEREQUaN2H9G45n5FkmP09sT5c/iE+PQv5UncErIiOFYBwCmNsSNruRWX92+w
	 rG97qKv7euzHKKVB6m4D3NE6GStuMTVKKO9E0RlDu2QP7RLtGTlAhJ7jXsfAzrrezg5+k
	 Rsfz+CP/v9wbMhTuFE2xU8Fq4qM7QlJHLdUxYrCVTpmj9/xEefsFC8iNDVew1M+y1GmI8
	 YmkIU6RFVswCtdI7Ov+wENkzNCr5pslYGLh8e/YOrT09fuRXcW2QQyPP7JYpJwOtrJEb4
	 +z2Tu9n5BWviO5ohvZr6a3/607s3P88dMOibtXWBSVjP0QQE1FkKJIacXmvIrkK9mKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=av44znRT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7066606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=av44znRT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30A581F00936;
	Tue, 15 Dec 2026 11:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332891;
	bh=uOM2IJyIh85oqK/Ha43CriBkrcr5HqByjjnX1lfOUGA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=av44znRTXQykJ7f9LB8BW4aZexWUcRSFj4i+Nnq+9Rznvc1DoYvc6AEkXe5OBRS1F
	 gKZ9zYeCq7Me0RxruR7yKhkPZv6GTQGuyMBdrOwO8aZ1aWE64sjqBaxk/Na+elGsVi
	 31r9AH8tH4LAVeJuTIU1B4DsVa87OpR5QAseTWCUNF5azww6AgowbDlpIOAA78gZh8
	 CfZKHf1bVmQK6UpOxj5oeo9xloP9zfgUrvL71ELChcAP/bXm/1k7z6Dw5+1Q0P/huU
	 h1DB95reZdEO7vbSQ5Ms6wsHPMzohSzhlyMP9uuUCRp180bwGGMsUXX6p+cqrgv+FM
	 4kkaJqtELTMAA==
Date: Tue, 15 Dec 2026 11:07:59 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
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
Message-ID: <ayEdluY-Hbh3zUbd@gremlin>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org>
 <ayAS-KtHz67wcL-3@gremlin>
 <7C282A0F-7BD3-48E8-B166-8554BFAE7FC7@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7C282A0F-7BD3-48E8-B166-8554BFAE7FC7@linux.dev>

On Tue, Dec 15, 2026 at 03:36:37PM +0800, Chengming Zhou wrote:
> > On Dec 15, 2026, at 00:07, Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
> > Chengming - do you feel you're likely to have more bandwidth for zswap moving
> > forwards? Do you feel this patch makes sense?
>
> Hi all,
>
> Thanks for the cleanup. I agree with removing my zswap reviewer entry from MAINTAINERS.
>
> My work has shifted to other priorities, and I no longer have the time to review zswap patches.
> I’m so sorry I haven’t kept up with the mailing list for so long and didn’t let you know sooner.
>
> Thanks to everyone in the zswap community for your support. I’ve really enjoyed working with you.
>

Thanks Chengming for your gracious response, and thank you for all your work on
zswap - it's much appreciated!

Priorities naturally shift, so absolutely no need to be sorry! I have had to
remove myself from multiple entries as a result of exactly the same thing.

--
Cheers, Lorenzo
