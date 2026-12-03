Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325900;
	b=jGGADXAGP/8UeG322LHsvOmHmE+INwELke35FB2te+s9Wx9whqMhJ2QuWBaipf3AXe2n
	 OvFHEUJICfxdslrqTe3cj77Jo/h//IjsbKe8m36yhdb4/YIgWOkVJUzUDFDYEVXarqaf3
	 lrfX2xpEKt+pT5WVvVrE+Kav8rHFaivR0kiiWJWCgPEfHxNtBE2Or38BPwrnpm2SuH7Q9
	 nAVORxxoZ66vGgSbn/g65+rpuekmmSUONKB2lHJrwYIiglKlhFN4SwsMC3q92mSGi2Qnq
	 PJNH7IhnEylIuoDwzHFBiZKGlGv7JF3SQABkmZK/vyxqKP0FCaUhS/mldQPRwCBKlVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325900;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=KJaqdEcVn2hnvTqFbgaQl2zxy86VglkOMfyXjU1D48M=;
	b=KXK9F4Et/5QuZNlExn3JdoeiwXrESU763i9gfVpDMz8uIAtMXXdSeLDEPkUIEy6eK33d
	 niFciEPrrIXsdT1UCosnJaHxM1ai1S9pmhlDP5kK/vpCgDFigkPzEii/08naQIeYPCVx4
	 VaSK31GU+gVGOjQ6Jaatmm+PPCejT8TDelKlmBXMikMK9MNVFPMrhkDi+98kigJ9aS4XV
	 sc/4s0SZKDvDbwva/9rPzojoATNlA713jZrWMtw76P5MbJN/WkE7EiJX74SZTyS0eDdSP
	 X3RxqJTyJq3+53khAJzeHeW4Mt7yQxGihWroJXdGSZuD7V0zan0uXFQdgT4Q4rW2G8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VmkYpvAX;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2192A606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2192A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VmkYpvAX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=KJaqdEcVn2hnvTqFbgaQl2zxy86VglkOMfyXjU1D48M=; b=VmkYpvAXk4FcWrr2smuP5F9F4+
	dwEUjyAWIhxj5SiWYWX1WjsN4fj/DEmx+1TZo4rex1xUWqj9DWKHDB8UkXbGxYm29o8dAAyTp7lqH
	yzmpkF1CFvlPKAFuR6I2Qq1ekx1Cjly9ROKWx5fz/2NnLJHjp1nW2VkDBueF5Fcbu1TJKhi3gpmgA
	QWk5HMMg2krF4NN91y/DjV7lGBFEWhzZ36mMRrfwhSH3cK7aak4vXCyve+RohHM63/f95ie0zxZ8Q
	xfJydzUnKcpUISCfaWght2o6hbL+gkrjpDNQpbpKOg8zvQhgGFAg8bSSlYmK1Uz6OT471qa2LLUD6
	kEYzzTRg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCQA-0000000FnNQ-1Sh4;
	Thu, 03 Dec 2026 19:24:46 +0000
Date: Thu, 3 Dec 2026 14:24:40 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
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
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Message-ID: <blgm6hhcnvsaiim7e2jhbafeinftgbc5i4wi56cjfrkssfglhv@fiwze3d4p7rm>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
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
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>

On 26/12/01 06:58PM, Lorenzo Stoakes (ARM) wrote:
> mm has moved to a proactive model of maintainership, and as such,
> MAINTAINERS needs to reflect those who are actively engaged in
> maintainership and review upstream.

As someone asking others to help, this is not a constructive way to
engage the people trying to donate time to maintain or review things.

I don't know how much time I will have to dedicate to R/M at my new
position, but I have negotiated time to do it.  Your changes don't stop
me from reviewing things but it certainly doesn't encourage me - quite
the opposite.

> 
> Therefore, this series removes maintainers and reviewers from mm entries in
> which they are no longer active, based upon on-list activity over the past
> year.
> 
> Activity is measured as replies on linux-mm to other people's patches which
> touch the files listed in each entry.
> 
> Everybody removed accounted for less than 0.5% of the review in the entry
> over the past 6 months. Only entries which saw at least 100 series over the
> past year were considered.
> 
> Removals are per-entry, and a number of those removed remain active
> elsewhere in mm.
> 
> This is no comment whatsoever on anybody's past contributions - it is
> simply a bookkeeping exercise so the entries correctly reflect those who
> are actively engaged in the community.

I think your script misses some important details.

Please provide the values required to meet the proactive model of
maintainership and reviewership, from your perspective.

Who has decided on the values required to meet the matainership or
reviewership level?

Are numbers kept hourly, daily, weekly, or yearly to meet these
values?

How do you handle a specific file being monitored closely by one
reviewer/maintainer and only being a small number in the metrics?

What about specific areas within a file that are closely monitored by a
reviewer/maintainer?

Is there a delinquency period where someone may have been sick, on
vacation, or otherwise unable to achieve the proactive model number?

Does it matter if your job is to focus on upstream or if you're only
able to work on upstream in a limited capacity?

If you are removed due to not donating enough time, how do you regain
maintainership?

I have negotiated with my employer to get a percentage of my time for
the community, how can I ever ensure I can dedicate enough to reach
'actively engaged' status?

Since this is an email quota, how does one equate a rubber stamp or
spending tokens vs reading through changes and providing feedback?  Does
it matter if it was tokens spent vs time?

The metric being volume of responses encourages cheap responses over
thoughtful answers.  Essentially, you are rewarding AI slop or blind
review tags over peoples time.

If you want to be transparent about these changes, please provide a full
table of the statistics for everyone within a section and the cut-off
point.  Before you do that, please provide the value (email count?
percentage?) we are being retroactively judged against.

I know I haven't been as active as I wanted to be and that's really
upsetting on its own.  This change makes me want to leave entirely.

Lorenzo, you have made 21% (7/34) of the changes to the Memory
Management areas of the MAINTAINERS file in the last 6 months.  Does
this meet the maintainership level of engagement?

Who is deciding these things?

Liam

> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
> Lorenzo Stoakes (ARM) (17):
>       MAINTAINERS: remove inactive per-cpu maintainers
>       MAINTAINERS: remove inactive memcg maintainer
>       MAINTAINERS: remove inactive memory failure reviewer
>       MAINTAINERS: remove inactive GUP reviewers
>       MAINTAINERS: remove inactive migration reviewers
>       MAINTAINERS: remove inactive MGLRU reviewers
>       MAINTAINERS: remove inactive swap reviewer
>       MAINTAINERS: remove inactive KSM reviewer
>       MAINTAINERS: remove inactive slab reviewers
>       MAINTAINERS: remove inactive zswap reviewer
>       MAINTAINERS: remove inactive KHO reviewer
>       MAINTAINERS: remove inactive THP reviewers
>       MAINTAINERS: remove inactive userfaultfd reviewer
>       MAINTAINERS: remove inactive VMA reviewers
>       MAINTAINERS: remove inactive mm core reviewer
>       MAINTAINERS: remove inactive mm misc reviewer
>       MAINTAINERS: remove inactive rmap reviewers
> 
>  MAINTAINERS | 28 ----------------------------
>  1 file changed, 28 deletions(-)
> ---
> base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9
> change-id: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11
> 
> Cheers,
> -- 
> Lorenzo Stoakes (ARM) <ljs@kernel.org>
> 
> 
