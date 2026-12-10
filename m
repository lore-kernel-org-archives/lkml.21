Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926690;
	b=Ihsumt4rdl7DB21LEQ5emU/m6+04Y1lVvHGo0NBAbir4Ui00zHOUmfdM1QGT7UNfWhjj
	 rdQg2GVzxF8PW96/M5/V4c/sZNlE+drHUmeDUq0Z+36ZeOQV6A7ivyze4kwwzVn9wJsmz
	 iLgwJReLIYVZ4DjZm96FuEpUKa01qMtuj87iWu7cKecUr9FuZxxU/ghBBJsgQwRL1dR3i
	 Z+cji4JmS49jmjYB+G5rgWcxCV2yL5tApWmxEiGKZUtqq1aG3MDDODtcQJEL79H6fbfGg
	 Ge/8hwXCacd8y2LjZon//jHWjxFH35hRFnDo/oumqJd6TSxViwDsx8f1w+eA/9L5quA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926690;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8K5WHT7bA5zhARir6/sZxV8cOk7Z7TgknWlZoO16hRM=;
	b=iAlz6ex6pv3XRIW0bjC6C1CP5me/Ls6o+EghCPbUmzC05dV7+zq3Z0B8GpePSM2wqkif
	 Sqp4NKF+jvXy0PFHGXN/7Dh+40Dgp8evwopAns14Pf2ou05RnNmiKy0X1pqK5YBArA84r
	 eJu0tLL7xrxKn+hvsfzBcCyI6soVejwmvcPyJjocfkkoo2yNSeTT7afhfeWcNs2MyPBWV
	 Aj6qyVDYvZPOGBDCEjTUDkDx2MZo/0dDorHj7q3agY8ajgqY+uOGJ5tzxFfWEfindzzRy
	 sIKCMNkzIQ2/x1yuhR4//KrabPwNGHK0bPk/caZ80TaLLLp2szeFYQYRV23gOcGgqqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcVEA4AL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB21606A689
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcVEA4AL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE361F0092B;
	Thu, 10 Dec 2026 18:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926690;
	bh=8K5WHT7bA5zhARir6/sZxV8cOk7Z7TgknWlZoO16hRM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HcVEA4AL1vnMTsWpEHqyMhY6UQc6OyJ/4+oRAlDRZJ9eyxDeJV79mi3MbSU0OvVqU
	 TrOwpOxc3UCw6LYCN1RjUEwSD2wFSzg2nsDh5VTpH24ZA1jDmq3M1lpwOelEqB2e9t
	 v+qGnGy/SPsT7X/X1gWa9zB3bnglm8XfBTywOTZX4Q1qd6QmIe7TO/JP+KAlvYuWrd
	 aP1URpdTFUQ5xbiUiHMBJw1rDtPw5+nbCG2zQVl5+462+7MoSDbQbMClfvpPkkbfgs
	 mHXBaIKhjlJ0GGewcl5jdkBr9iv4/y8fUVVg/NxtXZfZxKPkBa9FQXYl0j2VVnu4zy
	 wEqfeW+aS2fsQ==
Date: Thu, 10 Dec 2026 18:17:49 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: Roman Gushchin <roman@kernel.org>, 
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
Message-ID: <axrlo3Bt1EnMX7gN@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka>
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
In-Reply-To: <axrj5JJbBDtYRdjU@tiehlicka>

On Thu, Dec 10, 2026 at 06:39:48PM +0100, Michal Hocko wrote:
> I do agree it is hard to predict anything at this stage. I can say just
> one thing. It is better to have a committed (even if not active
> recently) maintainer than not having one.
>
> Now that memcg is moving to a dedicated git tree we will see how things
> work out. If we are not keeping up we might need to reconsider our M
> entries on our own.

As David said, this is about expectations both within mm and outside of mm
as to what maintainership means.

It's a serious commitment, and the purpose of the stats was to assess
whether somebody really has any bandwidth at all to do the job, a.k.a. "Am
I likely to get a response from this person if I send a series or ask a
question".

To be clear, this is not a comment on Roman's suitability for the role,
and I have the utmost respect for him. It is purely about bandwidth.

>
> That being said, I do back up Roman as a co-maintainer and I am not a
> huge fan of stats based nominations and more imporatantly
> de-nominations. Stats might be good to start discussion but it should be
> a personal decision of anybody involved.

The problem is, if it comes down to personal decision only, that's the same
as saying an M: entry is for life, and at that point it stops being
meaningful.

I think establishing that maintainers are at least minimally active during
a year is a sensible minimum, and stats are the fairest way of doing that.

And nothing prevents somebody who finds more bandwidth from being
reinstated as maintainer in any case.

--
Cheers, Lorenzo
