Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965018;
	b=mX+BAWxR+WkUPtPcMkVPvmyNzKtztKKSzttJxYzMDyd0IsaRib8JROIZ6+nVm6ImT1um
	 x1RZ8EyMAma9UIwd5RLr5zPYWAkCQBzpxDj/eIc9TfKlir4Hn9+qaEv08WDJHO/74I3iL
	 S6YTVDBShTzt0/mWpXJY7M+c/nVKvGVPk7R/y5Q+vQBHVRLBAMRs40nHOl7GerWmC1OCj
	 zUXTSpvV30EDKDzFhpKtnTJJnGGfQCaPwzcIl6DsK1NbeTVhTtplsLmhunw5spseU3PMK
	 hIG1+jEVd3CQbwimmSQ5tafcoq0iBH2P1u7YXtnFZiVNTzfjGBuo9HdFojix0HSzhAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965018;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yv8TO78jSGHLo4OXF8e1lpHPOwF0ReNfsqAC3a4CwY8=;
	b=2chLr4HAeS7m78sUUiR/iLrcwCDIj4NAZAvP1zg+oTDkvM6CIPxe7+EsT9bLL5skjtRV
	 X5VJtgZPCVfL1JCa2Azi+SEEPMJO1dsByWWKGQbJFFBYYbOZfiwoGsuoY28ZleHHEAHqn
	 MB1q0YkEfLzfBA5pYDmDrKwYVd4lBUUHdz4+5p9XoVzGLBV+XhtTRMcbZ/8ht4OVywL2S
	 gvmfJUNHKzrFYCmUY/Ba4qH6xGZaOKzfEcw8zfugt1PrRbMZhTdsB/Dn0Tfau+d31VKl4
	 oCIE5fpBUqabKWoP3glY4n/KZD9ZRZb2B1q39wOiAOdRAMpFamgKUYtgJ/7DXtufO+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LZ13FT5h;
	arc=none smtp.remote-ip=95.215.58.79
Received: from mta1.migadu.com (out-79.mta1.migadu.com [95.215.58.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9DB606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9DB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LZ13FT5h
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hnUFy5XGp2m7ZIXyWtPJVZoJzUndisvYsaWHv12VQTA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796965014; v=1; x=1797569814;
 b=LZ13FT5hxboSha1uPCtjQw8ncIMyeBSk8Z9DplFH4iAdZzXt79ZAb95I4b5lBh8RBkKboDFP
 GzX92MkFB/3CbflRotUG/sRFtvMnxdIp2s2GB+JKAdElvFcx6SWi3Kwm6NfxS/U8VEwWdLM2UH4
 1dQdvh+S2H7/1JGz1z7gtjoE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 78a90ad6e32e61ef;
	Fri, 11 Dec 2026 04:56:53 +0000
X-Mizu-Trace-ID: 78a90ad6e32e61ef
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org,
	ljs@kernel.org
Cc: yosry@kernel.org,
	mhocko@suse.com,
	roman@kernel.org,
	shakeel.butt@linux.dev,
	akpm@linux-foundation.org,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	graf@amazon.com,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	xu.xin@linux.dev,
	chengming.zhou@linux.dev,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	rientjes@google.com,
	vbabka@kernel.org,
	harry@kernel.org,
	hao.li@linux.dev,
	cl@gentwo.org,
	roman.gushchin@linux.dev,
	chrisl@kernel.org,
	shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	youngjun.park@lge.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	dennis@kernel.org,
	tj@kernel.org,
	hannes@cmpxchg.org,
	muchun.song@linux.dev,
	surenb@google.com,
	pfalcato@suse.de,
	jannh@google.com,
	riel@surriel.com,
	jgg@ziepe.ca,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Date: Fri, 11 Dec 2026 12:56:43 +0800
Message-ID: <20261211045643.54047-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <85eb6580-a1da-498e-a554-5e91e33267f6@kernel.org>
References: <85eb6580-a1da-498e-a554-5e91e33267f6@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Thu, Dec 10, 2026 at 09:09:56PM +0100, David Hildenbrand (Arm) wrote:
>On 12/10/26 20:57, Yosry Ahmed wrote:
>> On Thu, Dec 10, 2026 at 11:52 AM David Hildenbrand (Arm)
>> <david@kernel.org> wrote:
>>>
>>> On 12/10/26 20:33, Yosry Ahmed wrote:
>>>>
>>>> Thanks for reconsidering, but please see Roman's other response (which
>>>> I also whole-heartedly agree with). It's not just about the time
>>>> window.
>>>
>>> Well, to a big degree it is.
>>>
>>> As I wrote in my other reply:
>>>
>>> "
>>> Maintainers that are permanently inactive are not maintainers anymore, I think
>>> that's clear. I'd consider 6 months already borderline ... but life is full of
>>> surprises so there can be valid cases where that's not the case.
>>> "
>>>
>>> So sure, if we expect people to actually maintain again soon, there are
>>> certainly cases where we should have exactly this discussion.
>>>
>>> If this whole discussion encourages people to actually maintain again or review
>>> more, that is *great success*. Lorenzo's push then actually helped remind people
>>> what they signed up for.
>>>
>>> You say "that people should talk about it and decide, not solely based on the
>>> stats." -- and that's precisely what we are doing here I would say?
>>>
>>> I mean, this is patch review. This stuff is not committed upstream yet.
>> 
>> Some comments on the series made it seem like this was a data-driven
>> decision that was kinda already made, not a discussion. Maybe I
>> misread the room :)
>
>People took it very personal, and I can understand why that happened (and it's a
>shame that it happened) :) That's why we hear statements like "kicking people
>out", when that's really not the goal of this.
>
>You have to start somewhere. No/little upstream engagement is a clear sign that
>something is very off. So coming up with the list certainly is data driven (I
>don't know how else one could find stale entries really).

Fully agree with David here, and genuinely appreciate Lorenzo taking on
such a thankless cleanup. Nobody enjoys sending patches like this, yet
mm really needs it.

Stale M/R entries in MAINTAINERS aren't harmless. Contributors send
patches expecting reviews that never come, while a handful of active folks
end up doing all the heavy lifting with everyone still wearing the same
M/R hat.

Keeping a role without the responsibility isn't healthy anywhere, whether
in a community, a company, or a family.

>(a lot of upstream engagement is not necessarily a good metric whether somebody
>should keep being a maintainer ... but that's a different discussion)
>
>I expect the same discussion we would have on any other patch review. (note that
>I didn't ack the patches for exactly that reason)
>
>"I was very busy with other community work throughout the last year, but I
>expect to be more active again soon, so let's keep me listed to see how the next
>moths go" to me would be a perfectly reasonable reply.
>
>But so would be "Yes, I really don't have the capacity, but I would love to
>help. being CCed on mails (Reviewer) is sufficient for that."
>
>But I would want people to be honest with themselves.

+1. Far better to step off MAINTAINERS when review bandwidth isn't there.
Stepping back doesn't take away from anyone's past work or care for mm.
Once bandwidth returns, showing up with reviews and patches comes first,
and re-adding an entry takes one patch.

>
>Side note: If we have reviewer/maintainers that each review 0.5% of the patches,
>we only need 200 of them to get each patch reviewed on average ;)
>
>-- 
>Cheers,
>
>David
>
