Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729381;
	b=ji5JlY/Xgo3eZF53Rg8kYwqF+dRX21OhAAsZiWJ0XyM3mut9YgMmgTS6eMs4P+I+8/QB
	 7080m0hGq5+DNxGTF9p5Rr7DqS6VFdV++Sf+ZJagThqZzW+UTJ7A3XHXzB+twP6mhtRD7
	 GeX3xuG+3p2KSvoc0TB3M310h/shj6oyuoaOzqq3OdkUghI1xynLFGq03MN0KtQOc47ZZ
	 LXrgA3PUzS21/PNzn2zrjLH02n0uAs6QEnSxk6GhZuAoeMdkpdvsjGgN04o65tiWj+gIa
	 uB7dkEQvbeQy7f6GGxU/Sy/cP9dPB1LJIp4DptHyTpngg4hmxbTFTuiB3aLEa+JQf/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729381;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0s4S9pAodDfvSA88bwkRXevvXjF20UgERMXFdpcbyHY=;
	b=4vxwDzAgtpTUVn3yOTisZZKXEXBSNAH4SY/bQj0Rliq0IzpZyOofEk5zNXZ8m51Lqf9U
	 mieUSfXezJOyT+a2mayfS5twB50a6EvPjpARrAUV5fCD9rKh48izqJrVhwpTFwrVWR1x7
	 9MuK2EnePPhgBic26L4vPK0Qxj6Xwv42xvT4YyE0OvNttjH5O/vsZRCREht1Xguh4HNeH
	 5P2ggdF2wOcwIv+JjzhpyQxGedT6HOYOgM6EUP08cvg9F03jWuL2GzuXuY9GZgpK3YhQe
	 4V44HDAQQjuWnt/RciBMpLhMf4kMXAH8cht91Mjyo0DVyQkRIzy4Kk26LcBka4poeiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbtWe9dj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696C0606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbtWe9dj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BA781F0092B;
	Tue,  8 Dec 2026 11:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729381;
	bh=0s4S9pAodDfvSA88bwkRXevvXjF20UgERMXFdpcbyHY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MbtWe9djmAR+qwZOZWJ7EUldSEE9iPvp95fPwOyxC9xsaY21bv9Qjbx5/iSWcT4Rl
	 KX/SqnHTMBWcuxOT1DkZbrvrreaDAqWX/BN/mHLXmo3OI2grsSO0vWmELLFtnxeeaf
	 BQz9lD7RWE7TnuXehgBR7Ip0bR9H/shLD20h+tTq82kxsjoB5qKq5nETEFAX13E34S
	 hAV2D6l6kHlEIx6wyCVaKsI9OgTPw0uYgE2m19OhDijm89zaC9DfaqEUC4FWAzJB0P
	 h+AeWzSUH2qGxgOZUmGEelKMOH8L9OkBk8uXS8XLxDdYhzbb7azke6Xhrxn7JPTmav
	 BvBd6y+Bo31mA==
Date: Tue, 8 Dec 2026 11:29:38 +0000
From: Harry Yoo <harry@kernel.org>
To: Roman Gushchin <roman@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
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
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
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
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axfoBFCJ4CNhkxSP@thinkstation>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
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
In-Reply-To: <7ia4cxrcizu4.fsf@castle.c.googlers.com>

On Mon, Dec 07, 2026 at 08:46:11PM +0000, Roman Gushchin wrote:
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
> 
> > On Thu, Dec 03, 2026 at 12:14:12PM -0800, Shakeel Butt wrote:
> >> Please drop this patch as Roman will continue to help in maintaining memcg.
> >
> > Hi Shakeel, sorry for taking so long to get back to you on this.
> >
> > As per other responses, this is really only about bandwidth.
> >
> > 16 responses over the year and 4 over the past 6 months, for a component
> > this busy, suggests the bandwidth isn't there at the moment.
> >
> > As David said ([0]) there's no shame whatsoever in this, we're just trying
> > to ensure MAINTAINERS reflects those with the time available to do the
> > work:
> >
> > 	"A maintainer that is unable to keep up with the responsibilities, for whatever
> > 	reason, is in fact no longer maintaining that code.
> >
> > 	...
> >
> > 	It happens to the best of us and there is nothing shameful about that.
> >
> > 	But that person will be listed in the file and contributors will have the
> > 	expectation that people listed as M will actually take ownership of their entry
> > 	for code submissions, reported fixes, high level guidance, conflict resolution,
> > 	community work ...
> >
> > 	This gets even more important as we delegate more responsibility to MM component
> > 	maintainers."
> >
> > So I think it's a question of whether this is likely to change - Roman, do
> > you expect to have more bandwidth for memcg maintainership moving forwards?
> > If not, would an R: entry be a better reflection of things?
> 
> I hope so, but obviously it's hard to predict anything now. This year
> was really busy with Sashiko. So if you/David feel strongly about it,
> feel free to drop me. R makes not much sense to me.

I'd vote for keeping Roman Gushchin as M: in MEMCG for now.

He's been involved in memcg consistently for years albeit with less
capacity recently to raise Sashiko.

I also recall when we discussed the dying cgroup problem at LPC last
year Roman got actively involved in the discussion and provided
valuable insights.

We could revisit this and drop him when he actually disappears.

(I've seen a couple of maintainers completely disappear in slab, but
 Roman is nowhere close to that :D maybe I have high tolerance for
 this as I work on slab, dunno)

> Thanks

-- 
Cheers,
Harry / Hyeonggon
