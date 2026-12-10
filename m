Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932074;
	b=TlLF2vRJEYPPi2sakxhXihXwOqhH8aEDlnEsUi8WBM63nFPtumFlKcpOkr7aVewezM8R
	 6uAyPvfeZx2aMrbTaxBFXhAzC4T3uhMX/qvc2VTdIbZYRrPX/h9VS3/6ftg+S01G9wET4
	 mMogwll09lrui8eU6TVbbL+MdoqX46eGo7TRG3UoeOD+GLhnTf4yMxzGIniV06sj2RkCi
	 xrtGfuGoJU4/lyRQGVr+jgB7aR6s12/p9N92PRYhNZ9BsXhj7FBR0U6/eF0BXV1awaYJn
	 H/H78cuTPbSOHTu2RFxl5rcQ90NSeHdTKvpKPT2LvZGbTu3ZfbafAfNpvsWDxWBdW6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932074;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GNygTkXHpTgCxhD9fAYPPiXPTyO2ac3VCODuVdDbjsc=;
	b=4ulwSODjOS+Sx53128mYx2KkXCBopSV+zPxCmu0VbuaDQLQfQ7HGp3ZhBXUsSyGhZ7+m
	 ku5IYLTq65WX0t0C5e+MpM0uS9ytzMXbXvqp/E6+bV/7g9VJkgKb3gJfDByFP/s9emzQ7
	 +Rgdyeil91R0wtyCQrzrVlyW46+uvR+moTc2epUJ5d3TT5PxeaZy9TuTSrzyiiJONTriL
	 tcISj7MZsDb5XB0N1UN3c5UI5Lw3O/8updUQDsAkGdi4XfSB49m54/5v33niFAD4NlH/t
	 cRhoaPx26kr2Wl73/W1brUuBdVH2nTe5IfVs7AAUmH9OA40RdwDpOHOv/3ecGY8B6KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZB0PQia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AC9606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZB0PQia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1AB1F00936;
	Thu, 10 Dec 2026 19:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932073;
	bh=GNygTkXHpTgCxhD9fAYPPiXPTyO2ac3VCODuVdDbjsc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XZB0PQia3+YO5dFb43aS93WOh7N+zn73NnYiF7IygweJ+CCI06Vzv0AVIVVRrjmvi
	 RRgInw1ng6dMET6LxSxY4qnYqOj0M5zX6MGwsDePTknlxHfa6cGdLhoJJoa86r3y5F
	 ZBe5TbkJQvpB3s/ufit0+FQIdfL2qypFV9DhBqdeDiksCLqevrbAhFBcIEZQQL8Jaf
	 /JRIxr4zQbAjzH9lr0CqmuExfbHZIX2nftflEZl21Q26vDXHCYwtS+Fp9MgRSWT16N
	 lII07EmJvcJIHO72CQJy2dVxCSpmoJ39wh3Ai4Qh97hW9ZSotNDZSPeFiE2HVVplxZ
	 KvrlQ8Kbcc46A==
Date: Thu, 10 Dec 2026 19:47:33 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Roman Gushchin <roman@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, David Rientjes <rientjes@google.com>, 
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
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axr9LN5GvcCUEzPq@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka>
 <axrlo3Bt1EnMX7gN@gremlin>
 <7ia4wlph6iu8.fsf@castle.c.googlers.com>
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
In-Reply-To: <7ia4wlph6iu8.fsf@castle.c.googlers.com>

On Thu, Dec 10, 2026 at 07:23:11PM +0000, Roman Gushchin wrote:
> I feel a bit uncomfortable to comment here, but 2c from me:
> 1) I agree in theory with the statement above; but the way it was
> handled wasn't great. You very publicly kicking out a lot of very respectable
> developers who literally authored corresponding subsystems (I don't mean
> myself). Without any prior private communication, without touching
> CREDITS. And it's based on expectations, which were never explicitly
> stated or communicated before. This *feels* disrespectful no matter if
> it's "just bookkeeping".

In collaboration with David, we were trying to establish a baseline which
amounted to 'has any bandwidth whatsoever to do the work', as fairly as
possible.

Prior private discussion would defeat this - inevitably people would argue
the case in one direction or another and then any sensible baseline would
likely be overridden.

Doing something like this unfortunately risks causing upset no matter how
it is done, but not doing it means the M and R roles lose meaning.

So the intent was to serve the community, by establishing that in mm,
maintainers and reviewers are responsive, and that the entries in
MAINTAINERS reflect current bandwidth.

It was a conundrum basically, and this was the chosen resolution.

It was not intended to be disrespectful. It was an attempt to solve a
difficult problem in mm governance, at a time of peak review load.

The CREDITS thing was intended to follow discussions as to the series. I
will look to doing that in the follow-up.

>
> 2) Entries in the text file are free, so are cc in emails. I guess there
> are no doubts that we need more people reviewing patches, not less. So
> setting certain expectations upfront makes sense - it creates a pressure
> to people to review more. Kicking out people retroactively has an
> opposite effect.

I think it was already fairly clear that M: and R: entries imply at least
minimal contribution, so I'm not sure stating that up front would have
changed much.

And if you never remove entries, then the roles essentially don't mean
anything.

>
> 3) I really appreciate support from Shakeel, Harry and Michal. But as I
> said previously, if David and you feel strongly about this new policy,
> I'm totally fine with this personally - I'll have less work to do.

As I said in reply to Yosry, I think front-loading the past 6 months was
an error here. For v2 I'll assess at the same level over the course of a
full year with no front-loading, and on that basis you meet the bar, so
this patch will be dropped, in any case.

--
Cheers, Lorenzo
