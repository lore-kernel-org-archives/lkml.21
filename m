Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074652;
	b=3kDKNXUcjokNblslr3GjdZ6ICJpA+kUr5X5UKGtYCU6KZxYvsnlk6zeOY2NrDuBx4UNX
	 nbObsr5n59NKye/L8An8JXIit/0rAuDidEw+PQFXGqUntKEilb26M1jMtfIA9nSq8CPfc
	 nbB6HLMVvS6gwb6FIOjhIQDEYTD5KGLt5dOjoBpa1d4Ia8MlC3wlz65whJo3qh/FbYYWb
	 OWpaEbgzu8r/TApITCWCd9BV64h10y7xTuffILHu2ZcyP0aMkQhDfxgW155RiN/JJYO60
	 nFC9vRWOqCx+OhrcaiBz14rSrIinVi3rZG657KsxycJLcM64y5pbaE9ZwMwQ4M+yLQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074652;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=XxkLBWYVHijeO4JMbIESaAmsQJbXCTNXwpcoI4jALYk=;
	b=ZSB1iG5BSWSviP1ZLb44ZjvonP8HQfrsndoeUjYws/pOCBpLjKp+EwFzZoxDVimrcjum
	 hWaTd8xJwd3vzl4wnvQYce40BB67BBMRe6SwT71zhtYMXAxUlTP1Mg3VjL/SA1eocM+xB
	 hvEtw9hhctvuxeyZST4lCg92AHiQdqkkKZlMY5g64WeJF6CcINxRRICF7Wqo6IngXJAP5
	 t4n1ipMFBh4qZ6mbYsZnE68lDLdmtwhAAIl4lh+lZe9g4aJBhg5y+omMne3be16lDduHs
	 rlre+LH1UiTHxuWVA9+Ce85aSXj5+yOQfrmowKnjXNBHn+NJ/wxVhcARGsc1mT86X5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TqimKP9w;
	arc=none smtp.remote-ip=95.215.58.107
Received: from out-107.mta1.migadu.com (out-107.mta1.migadu.com [95.215.58.107])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3665E606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3665E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TqimKP9w
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=j2R+SVQoyGZwVFe55TY0/RpTjTzZmeUsP/p+R3P5K80=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798074649; v=1; x=1798679449;
 b=TqimKP9w0J3luXPtv6FOaZkJsLS/IWR9YTm8yKGNsoaC6JrwGdJyucriXgMsfytjL73N5GEl
 /TrPB27EgrlbmxVy/qHVvxlCuYJztQkupMyf87ShmWWzQeYFrtOWzjk9Pgi2aw8s0h2szOLL0+X
 sKs8g+JKYkNSZdctzTsVeDL0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 884f61a990a29aba;
	Thu, 24 Dec 2026 01:10:47 +0000
X-Mizu-Trace-ID: 884f61a990a29aba
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 09:10:36 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Barry Song <baohua@kernel.org>, Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Chuanhua Han <hanchuanhua@xiaomi.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Michal Hocko <mhocko@kernel.org>, Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Zicheng Wang <wangzicheng@honor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
Message-ID: <ayxxDHnnPA-H9fDY@fedora>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org>
 <ayPzHjoPXMe8kEgT@KASONG-MC4>
 <CAGsJ_4zFXUzM2Y1y-eNYvRTBJYHmdoe2+g6+ukUXFm6Bnz3vxA@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4zFXUzM2Y1y-eNYvRTBJYHmdoe2+g6+ukUXFm6Bnz3vxA@mail.gmail.com>

On 12/23/26 at 06:34pm, Barry Song wrote:
> On Wed, Dec 23, 2026 at 12:25 AM Kairui Song <ryncsn@gmail.com> wrote:
> >
> > On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
> > > > Series layout> =============
> > > >
> > > >  1.   Preparation, no functional change: should_skip_vma() takes the
> > > >       VMA and the walk, so that the new walk can call it directly.
> > > >
> > > >  2.   Walk each mm under per-VMA locks instead of mmap_lock.
> > > >
> > > >  3.   Keep the PTE lock across a handoff at the PTE level, instead of
> > > >       dropping and retaking it for each VMA in the table.
> > > >
> > >
> > > There is a lot of hand-crafted VMA lookup+walking code in there that makes me a
> > > bit uneasy.
> > >
> > > Does it really make sense that vmscan.c implements all that itself?
> > >
> > > I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
> > >
> > > From a quick glimpse this is open-coding too much in vmscan.c
> > >
> > > VMA (lock) maintainers, please have a look if/how it should be done cleanly.
> > >
> > >
> > > Last but not least, it was raised in the past that we don't want to make MGLRU
> > > ever more special. What's the plan here?
> >
> > What I have in mind is, for the page table walking part, it can be
> > merged into the generic walker, and optimize the generic walker instead,
> > so others can benefit too, while de-bloating the code. I had a try locally
> > and it worked fine, with even better performance for some cases, while
> > removing the burden of re-implementing page table walking in vmscan.c
> > competely.
> >
> > Once mentioned this somewhere but not every one reads every lore
> > discussion...
> >
> > https://lore.kernel.org/all/CAMgjq7DzLFcznTqVaRneoN+qa9StPTvcBwHMdLM52ZbfZ-ffEQ@mail.gmail.com/
> >
> > But I think it better be done after the recent cross memcg promotion
> > from Barry and PUD filter from Baoquan, there will be a lot of conflicts
> > with them, and the implementation may have to change a bit after that
> > two series.
> >
> > Also add Barry, Baoquan here, how do you think?
> 
> Hi Kairui,
> 
> From my side, feel free to post the RFC without taking cross-memcg
> aging into account for now. As for the PUD filter, I'd also like
> to hear Baoquan's thoughts on this.
> 
> How to sequence these patchsets is a separate issue, but I'd be
> really glad to see your patchset early to get a better understanding
> of the full picture.

Thank both. I agree with Barry that RFC is welcome, For pud filter,
I can quickly post v7 according to discussion with Barry. I planned
to post it after 7.5 merge window being closed. I can post it soon, or
carry Kairui's patch and rebase pud filter patches on top. Both is fine,
not sure how the conflicts look like.

