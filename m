Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676373;
	b=FYmiVPsz80hGkn1njkagnbZfQFBHDtIN7F8x1+RfiqPXE23oypE6ZUomjlHWGhCSbkTj
	 D0vCPSHQMdti7OKhdXNX4pu1M0HCNtxZ+d2dZTOnItYNNFyndpA1WfaQiaQteTkuaIskq
	 nCc1LG3Fp7ot1PSf35OvARk19otewTPGOU9ofG1UmuaNPEytrjERoNOXFf1zfo7qOZlGR
	 zw+QLsx4CQmMqCRiYe+oJeT/ZgKsENmkxrrXsyTKNGueiqYwVT7vuVLSdu+XR6XopnyBh
	 ahoIXGcfWY62VkPRORMR16xpzyFWUX+ZfoeUyhmgjHNz+kcZUx+iASaMtusN70V6gEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=Nq1AyxWjpCUphkokyGWVn1VkSKspQsLaXiFlprsIE9U=;
	b=TvUEPzWh1TJl5VXqu5huvLOBF+RfJJxupQW6101gOtLume5c5FmdGXybSw/cENviKBHY
	 LlNXHfRpfGV28b7In/L06FJTBseF0mqJezYwiXCQgz17A9u/YREsPLu5Ef9kyabgNdx8c
	 xFfD19tup5aW4edlnB3J6mztpd/fivlL7B3MJgke9WWeMBfL17vV/rkoewB0F47Kt4FEx
	 23CA5BzTaigj4VwCdIjOz2M8IpeIdD1XIECEbHIoOn5oS6qn2aTRIo9WnhRs2VR9Sx5jj
	 h0N90CakonITvVeN3LpB4DTand6cPnCALn/x2WmusS/RIGL5D8d5yLvijJSJlzN9Cvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kV6D21OX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FFA606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kV6D21OX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D7C1F00936;
	Mon,  7 Dec 2026 20:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676373;
	bh=Nq1AyxWjpCUphkokyGWVn1VkSKspQsLaXiFlprsIE9U=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=kV6D21OXpWvACX1FULsOxKCFhSOnj+zeE9cCjAJY/VMhXd3U1KIWbNhstEwKyFMBP
	 /BDAg87Pm3xcT3Pp7Ht543Z87Wio4hBTuQb/fjsFN2WPQnGSPgUsp+H1uRe8g8ab4+
	 wwXI5AvqnUsgTGGi8KjFKWyOv/2Q5bgfIGEPaqculbNyeqIloJDMFJ18gG71esEu8u
	 om5dnnipfHB+Nznw9DRj5miJtWKbp4sRnoF5dhfGF5OqFjR4vXMBYi3j/9hjeeBr4l
	 TCDr/rpyl1RXxgYu8/aorfFUt605lvY2k6BIh4rlJBwd9ImugDf+NNQpgwdmTYxz09
	 MbgAcdX0+1aNQ==
From: Roman Gushchin <roman@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>,  Andrew Morton
 <akpm@linux-foundation.org>,  Miaohe Lin <linmiaohe@huawei.com>,  Naoya
 Horiguchi <nao.horiguchi@gmail.com>,  Mike Rapoport <rppt@kernel.org>,
  Pasha Tatashin <pasha.tatashin@soleen.com>,  Pratyush Yadav
 <pratyush@kernel.org>,  Alexander Graf <graf@amazon.com>,  David
 Hildenbrand <david@kernel.org>,  John Hubbard <jhubbard@nvidia.com>,
  Peter Xu <peterx@redhat.com>,  Xu Xin <xu.xin@linux.dev>,  Chengming Zhou
 <chengming.zhou@linux.dev>,  Kairui Song <kasong@tencent.com>,  Barry Song
 <baohua@kernel.org>,  Qi Zheng <qi.zheng@linux.dev>,  Axel Rasmussen
 <axelrasmussen@google.com>,  Yuanchu Xie <yuanchu@google.com>,  Wei Xu
 <weixugc@google.com>,  Baoquan He <baoquan.he@linux.dev>,  Baolin Wang
 <baolin.wang@linux.alibaba.com>,  Zi Yan <ziy@nvidia.com>,  Matthew Brost
 <matthew.brost@intel.com>,  Joshua Hahn <joshua.hahnjy@gmail.com>,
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
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
In-Reply-To: <axcDUOjhaLGK3-0c@gremlin> (Lorenzo Stoakes's message of "Mon, 7
	Dec 2026 19:53:05 +0000")
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
	<20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
	<axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Mon, 07 Dec 2026 20:46:11 +0000
Message-ID: <7ia4cxrcizu4.fsf@castle.c.googlers.com>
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

> On Thu, Dec 03, 2026 at 12:14:12PM -0800, Shakeel Butt wrote:
>> Please drop this patch as Roman will continue to help in maintaining memcg.
>
> Hi Shakeel, sorry for taking so long to get back to you on this.
>
> As per other responses, this is really only about bandwidth.
>
> 16 responses over the year and 4 over the past 6 months, for a component
> this busy, suggests the bandwidth isn't there at the moment.
>
> As David said ([0]) there's no shame whatsoever in this, we're just trying
> to ensure MAINTAINERS reflects those with the time available to do the
> work:
>
> 	"A maintainer that is unable to keep up with the responsibilities, for whatever
> 	reason, is in fact no longer maintaining that code.
>
> 	...
>
> 	It happens to the best of us and there is nothing shameful about that.
>
> 	But that person will be listed in the file and contributors will have the
> 	expectation that people listed as M will actually take ownership of their entry
> 	for code submissions, reported fixes, high level guidance, conflict resolution,
> 	community work ...
>
> 	This gets even more important as we delegate more responsibility to MM component
> 	maintainers."
>
> So I think it's a question of whether this is likely to change - Roman, do
> you expect to have more bandwidth for memcg maintainership moving forwards?
> If not, would an R: entry be a better reflection of things?

I hope so, but obviously it's hard to predict anything now. This year
was really busy with Sashiko. So if you/David feel strongly about it,
feel free to drop me. R makes not much sense to me.

Thanks
