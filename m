Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577941;
	b=tkD9ZimlXPfX4SPLaV0bbeTmu6FymE12UATCVs1oZUHcstJquOTr9ZeE5F2IEJck6zwK
	 sD2VtFMaUY0KjP35tnLs5dubzyMabZExQx0VRjwsFsc/I+9WJ9X9LVbzXpGoJNmBYVaFl
	 vdo96PJdQgZHrWrwY5/8Q2AvoEuO3u1T7O2xt+DlTYopmk++ukunhwSPzuUoBixorT60i
	 9Q8pzzPzAOLxwO+ekhk9BuwcwfK7z3PK7Pi6TJOuJTWin64wEE7VyX3eQwb2B8cS2KN7+
	 vr+IKF7zplYuIR76Bz51rSpC/7LKWnIdA2ctWw1+wo1MSA6z6SSdcIneBfBK39NirOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577941;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GDLI2+IItZFcvYjjzHTxV1q/+CfEtkx1WF1AcTh0kcI=;
	b=OBsiXUYGBZrvpPocsBNPp0iqrw319171xXvg3lscPLXbaGWVpkFvPjkB6sOIH+m3K7Lz
	 rvCv42h1lY/Id7ujm2ux7IvDGiO778kN4qUgsRe1gGH3NXa9kFhMEDxSSHqqA0EdljtEc
	 yGbqu4pwzuS7HnP0YKwGhFWqOVeW9VAbf0OAU2k8klusOS7esk527HqlpFqEHXwL9IMpo
	 fs7+LplRti6lWlXboqZXGNPnOQ/s75e+IzS2S9BMWzGUl0GnnOYMGH9UlmFWbo9OTQzTm
	 T/x8/0vzXzFEKYzDtfdTqYVdAV3+nhqZijiFKX+oWm+tm+OOWKCU6lPnO21HTZlbpxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PFyiMlNq;
	arc=none smtp.remote-ip=91.218.175.185
Received: from mta0.migadu.com (out-185.mta0.migadu.com [91.218.175.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E30606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E30606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PFyiMlNq
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lWsuVxsSrq3Uz37xtT4+o4Zs2gKVi7hWL52ZE6CqQhk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797577938; v=1; x=1798182738;
 b=PFyiMlNqyujzks1CN8S5mkWkmeSythJJ2kgfeBTH89yNpylEJiSdN6QmLzPEJvE34h+4fe8S
 3v+fZs1wnUbXe1bZu33VSD+Po0subLYidIY7yWjnqj2c1knxFbeVBl6zxwxr0EXZ8xFM6WdKwXH
 E4DsjpX2bjkbt6ZlNj6Xxdlw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id eb7ceb7f1a037df3;
	Fri, 18 Dec 2026 07:12:18 +0000
X-Mizu-Trace-ID: eb7ceb7f1a037df3
X-Migadu-Flow: FLOW_OUT
Message-ID: <1fcab34b-589f-4ad3-97b0-d2f71c1a24e9@linux.dev>
Date: Fri, 18 Dec 2026 15:12:03 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
To: Barry Song <baohua@kernel.org>, Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Baoquan He
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
 Thomas Andersson <thomas.andersson@gmail.com>,
 Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/18/2026 7:21 AM, Barry Song wrote:
> On Fri, Dec 18, 2026 at 5:01 AM Chris Down <chris@chrisdown.name> wrote:
>>
>> When direct reclaim has gone through all of its priorities without
>> reclaiming anything, do_try_to_free_pages() sets memcg_full_walk and
>> tries again. Only after that does it override memory.low or report
>> that it has failed. On the classic LRU the first attempt may have
>> walked only part of the memcg tree, and the second visits every memcg.
>>
>> Under MGLRU, root reclaim instead takes its memcgs from the memcg LRU,
>> and the flag is completely ignored, so subsequent attempts simply repeat
>> the first.
>>
>> shrink_many() only walks the old generation, so a memcg which has been
>> moved to the young generation is out of reac. It also walks without
>> memcg_lru.lock, so it can find no memcg at all while
>> lru_gen_rotate_memcg() is moving the out of the old generation.
>>
>> This is not so easy to hit right now, but the next patch will move every
>> memcg below memory.low to the young generation when it is skipped, so as
>> you can imagine this is fairly important to fix now :-)
>>
>> Fixes: b82b530740b9 ("mm: vmscan: restore incremental cgroup iteration")
>> Cc: stable@vger.kernel.org # prerequisite for the next one
>> Signed-off-by: Chris Down <chris@chrisdown.name>
> 
> Hi Chris,
> 
> I'd prefer to avoid introducing shrink_all(), as it could hurt the
> tail latency of direct reclaim. The current memcg LRU is designed to
> reduce reclaim latency while maintaining fairness across memcgs.
> Having both kswapd and direct reclaim follow the same memcg LRU also
> keeps the design flat and simple.
> 
> One question: we already have a memcg aging mechanism that advances
> the sequence when the old generation becomes empty:
> 
>          if (!pgdat->memcg_lru.nr_memcgs[old] &&
>              old == get_memcg_gen(pgdat->memcg_lru.seq))
>                  WRITE_ONCE(pgdat->memcg_lru.seq, pgdat->memcg_lru.seq + 1);
> 
> So I'm not quite sure how reclaim could get stuck with an empty old
> generation. Could you elaborate on the scenario where this happens?
> 

Hi Barry, Chris,
			
Today, shrink_one() only moves a memcg below low to the tail of its
generation on the first visit:
			
if (mem_cgroup_below_low(NULL, memcg)) {
	  /* see the comment on MEMCG_NR_GENS */
	  if (READ_ONCE(lruvec->lrugen.seg) != MEMCG_LRU_TAIL)
			  return MEMCG_LRU_TAIL;

	  memcg_memory_event(memcg, MEMCG_LOW);
}

If it is the last memcg left in the old generation, MEMCG_LRU_TAIL does
not help. The memcg stays in the old generation, so the generation
cannot advance. On the next visit its seg is already MEMCG_LRU_TAIL, so
it is reclaimed below low, while the memcgs in the young generation are
not reclaimed at all. This matches the low events in the cover letter.

Patch 2 moves it to the young generation instead. The old generation
then becomes empty, memcg_lru.seq advances, and the other memcgs are
reclaimed first. So I wonder whether patch 2 alone is enough to fix the
issue.

Chris, could you share your test case? It would help to see whether the
problem still shows up with only patch 2 applied, and if it does, which
memcg keeps the old generation from emptying.

If a full walk turns out to be needed, could we fall back to
shrink_node_memcgs() instead of adding shrink_all()? MGLRU already uses
it for memcg reclaim, and it computes the protection top-down and
handles memory.low and memcg_full_walk the same way as the classic
LRU, so we would not need a separate walk to maintain.

> I'm aware that concurrent reclaim may delay the detection of generation
> changes, and David has a patch addressing this:
> 
> [PATCH 1/3] mm/mglru: rotate memcgs as soon as aging is observed
> https://lore.kernel.org/all/20261208-mglru-aging-fixes-v1-1-7005cc8d3f9f@google.com/
> 
> Does the problem still occur with David's series applied?
> 
> I'd really prefer to address the forward progress issue within the
> existing memcg LRU rather than introduce a separate reclaim path.
> 
> Thanks,
> Barry

-- 
Best regards
Ridong

