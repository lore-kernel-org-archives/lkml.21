Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930592;
	b=gjKDHLfk/Kau2Xn1ZCPb8LBvxb6Ad5kDx1ns2sukBOtDTrwqxcu6Du1KMwzdBUlFDMnf
	 bEgn5/TK5gh2RcyH5/DraEsjXbxpPmRzAAxOjItZawh28hKsLB35HDgj5FH0aCkuDUtsy
	 xcTzt3zFNBGFS0RHZ3M8Fk1xPeT8POH38+1EZArrUHxIyCBxFz0LFsy9s6VHNt5KFAlTF
	 vE+EInTA0/FZvDFWAruW2dk0uuKLXHNXDau4N171gYdfFyExwzpHu5vxcrosqIRc4RZh9
	 DwgHctcx5N6lW2bh0QPzmDvJcGHrWp8KaqnKr8gaDWBj6c6WqkffCp/2OM3UngrzsuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930592;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=kjH7OBac5mq8/DK0DyME+mYb3r2uJM218R8sWwuTLus=;
	b=Nb+jSwFeBW5X8WtSv+fw0Zqy/SeTfGuXQ/jZ99osanvszbzPx6rKQl940CsEsYaIl72H
	 jqeHfElwq38DniPiq3Bnkr0Bo2gYU5kG7VfGgDbrKoveD2Ml2iOCmsvr1w6nivH3IOJ2f
	 w8vnRD2XECrIBeTvTgul9qOCJxJjNyr5HneYwIXWuzBBZITqsZ1TOzHVUKvjYV1VpJfwg
	 LUgCqXdfqdR7oREDqExDDpIV61J+mKJCurWZHCBPxXycCAPzMUC1ve0IUYD5EoAEA7Tgi
	 wWpyfOBDs5nMjptV//txbg12Av8I3AcANHdS7EpzuQ0Re/vLgX3YfyLofUke+eRgTuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMeBrr4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D961F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMeBrr4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB07F1F00936;
	Thu, 10 Dec 2026 19:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930592;
	bh=kjH7OBac5mq8/DK0DyME+mYb3r2uJM218R8sWwuTLus=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JMeBrr4suR4fd8c2srgyl5HG2QyzWnNApSpE+ESJp7LDFIvin+2ss2cd8r20wRpbd
	 +HOjB2iGujivuCDMG+pZ865CYolLr2lMyS5k0566SeHkUsUZl2CzToeQouudJbv9rs
	 c/8t5jbcL2lkSazBIssStbdBmIC3ojZQn6qC857Tn7h4OIj/SGk+KfpM4g7DnP+UR8
	 BQE9YmGkLkD4ZZHRMEywwA7lrvaw1uW+JWlZL2stv3PxVYGMq6rkEpkDUfdG+mXOZY
	 iHp+8QF+ffQeEKZlWXxsSZTM5yMDQqzI0jdtKOeMuf+VOKBGPTSdU5Difv1DUQz6p1
	 wRv2ceFzPs9/Q==
From: Roman Gushchin <roman@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>,  Shakeel Butt <shakeel.butt@linux.dev>,
  Andrew Morton <akpm@linux-foundation.org>,  Miaohe Lin
 <linmiaohe@huawei.com>,  Naoya Horiguchi <nao.horiguchi@gmail.com>,  Mike
 Rapoport <rppt@kernel.org>,  Pasha Tatashin <pasha.tatashin@soleen.com>,
  Pratyush Yadav <pratyush@kernel.org>,  Alexander Graf <graf@amazon.com>,
  David Hildenbrand <david@kernel.org>,  John Hubbard
 <jhubbard@nvidia.com>,  Peter Xu <peterx@redhat.com>,  Xu Xin
 <xu.xin@linux.dev>,  Chengming Zhou <chengming.zhou@linux.dev>,  Kairui
 Song <kasong@tencent.com>,  Barry Song <baohua@kernel.org>,  Qi Zheng
 <qi.zheng@linux.dev>,  Axel Rasmussen <axelrasmussen@google.com>,  Yuanchu
 Xie <yuanchu@google.com>,  Wei Xu <weixugc@google.com>,  Baoquan He
 <baoquan.he@linux.dev>,  Baolin Wang <baolin.wang@linux.alibaba.com>,  Zi
 Yan <ziy@nvidia.com>,  Matthew Brost <matthew.brost@intel.com>,  Joshua
 Hahn <joshua.hahnjy@gmail.com>,  Byungchul Park <byungchul@sk.com>,
  Gregory Price <gourry@gourry.net>,  Ying Huang
 <ying.huang@linux.alibaba.com>,  Alistair Popple <apopple@nvidia.com>,
  David Rientjes <rientjes@google.com>,  Vlastimil Babka
 <vbabka@kernel.org>,  Harry Yoo <harry@kernel.org>,  Hao Li
 <hao.li@linux.dev>,  Christoph Lameter <cl@gentwo.org>,  Roman Gushchin
 <roman.gushchin@linux.dev>,  Chris Li <chrisl@kernel.org>,  Kemeng Shi
 <shikemeng@huaweicloud.com>,  Nhat Pham <nphamcs@gmail.com>,  Youngjun
 Park <youngjun.park@lge.com>,  "Liam R. Howlett" <liam@infradead.org>,
  Nico Pache <nico.pache@linux.dev>,  Ryan Roberts <ryan.roberts@arm.com>,
  Dev Jain <dev.jain@arm.com>,  Lance Yang <lance.yang@linux.dev>,  Usama
 Arif <usama.arif@linux.dev>,  Kiryl Shutsemau <kas@kernel.org>,  Dennis
 Zhou <dennis@kernel.org>,  Tejun Heo <tj@kernel.org>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Yosry Ahmed <yosry@kernel.org>,  Muchun Song
 <muchun.song@linux.dev>,  Suren Baghdasaryan <surenb@google.com>,  Pedro
 Falcato <pfalcato@suse.de>,  Jann Horn <jannh@google.com>,  Rik van Riel
 <riel@surriel.com>,  Jason Gunthorpe <jgg@ziepe.ca>,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
In-Reply-To: <axrlo3Bt1EnMX7gN@gremlin> (Lorenzo Stoakes's message of "Thu, 10
	Dec 2026 18:17:49 +0000")
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
	<20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
	<axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin>
	<7ia4cxrcizu4.fsf@castle.c.googlers.com> <axrj5JJbBDtYRdjU@tiehlicka>
	<axrlo3Bt1EnMX7gN@gremlin>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Thu, 10 Dec 2026 19:23:11 +0000
Message-ID: <7ia4wlph6iu8.fsf@castle.c.googlers.com>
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

> On Thu, Dec 10, 2026 at 06:39:48PM +0100, Michal Hocko wrote:
>> I do agree it is hard to predict anything at this stage. I can say just
>> one thing. It is better to have a committed (even if not active
>> recently) maintainer than not having one.
>>
>> Now that memcg is moving to a dedicated git tree we will see how things
>> work out. If we are not keeping up we might need to reconsider our M
>> entries on our own.
>
> As David said, this is about expectations both within mm and outside of mm
> as to what maintainership means.
>
> It's a serious commitment, and the purpose of the stats was to assess
> whether somebody really has any bandwidth at all to do the job, a.k.a. "Am
> I likely to get a response from this person if I send a series or ask a
> question".
>
> To be clear, this is not a comment on Roman's suitability for the role,
> and I have the utmost respect for him. It is purely about bandwidth.
>
>>
>> That being said, I do back up Roman as a co-maintainer and I am not a
>> huge fan of stats based nominations and more imporatantly
>> de-nominations. Stats might be good to start discussion but it should be
>> a personal decision of anybody involved.
>
> The problem is, if it comes down to personal decision only, that's the same
> as saying an M: entry is for life, and at that point it stops being
> meaningful.
>
> I think establishing that maintainers are at least minimally active during
> a year is a sensible minimum, and stats are the fairest way of doing that.

I feel a bit uncomfortable to comment here, but 2c from me:
1) I agree in theory with the statement above; but the way it was
handled wasn't great. You very publicly kicking out a lot of very respectable
developers who literally authored corresponding subsystems (I don't mean
myself). Without any prior private communication, without touching
CREDITS. And it's based on expectations, which were never explicitly
stated or communicated before. This *feels* disrespectful no matter if
it's "just bookkeeping".

2) Entries in the text file are free, so are cc in emails. I guess there
are no doubts that we need more people reviewing patches, not less. So
setting certain expectations upfront makes sense - it creates a pressure
to people to review more. Kicking out people retroactively has an
opposite effect.

3) I really appreciate support from Shakeel, Harry and Michal. But as I
said previously, if David and you feel strongly about this new policy,
I'm totally fine with this personally - I'll have less work to do.
