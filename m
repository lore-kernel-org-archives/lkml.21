Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798428360;
	b=iRW5bC+OPmo7DO8XgVSutkIRADyI0Go9NX9NxMff5Fod9fXeCkm+VMawiTqkjtdsnnTw
	 Gv6eAEdRy7Tp2M4BfmO/mGwJz/J908eb5xuSp0RyNVfEAFB6ml2BBZpoJo09qZiWE37l6
	 2K/d3PZ1rj7qJh84stUTZHDZAnyY01hhIoED+6OOzodJ++fAaLDyjLI1O83zQODjWReYP
	 5vst+Ylh4QqhMYYWxTxL5PxWmq3xcEXE6vnh4gESVtKtd7vJEtEoXmXKVMtDRsXpeyVKX
	 eu5niv/lDZXlPBx63c9oIggglq7iwy4Qe6kVCrGKdZPC2NDbiI8FVDEYK/yfaM1W2GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798428360;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3F/S95C4JkxKi5e+eqACOH8eil4uR6ILFVfJ9w395rY=;
	b=CSQjBCfqZlVTZACJ9hLEXRIcmfYWz67N+LwKVZs3OytMegb21i9yypqeee9gX8aw/I5m
	 qZKbdeQZhAuNV2WI8rytGeY9hEAZtUKplbUOjtAB1/PzfiTPI6gDUBpW+Sne05NlEbMLA
	 xbar+ePoQb+LxHqbDPN/yQupejl0a6aDFKilAqg8ks5srxoRvBZisT1I+r1cGW1U4cxc0
	 VBq6+gFpR7llmVLn8adoa2GhRUoHbSRAFIDHcPIBmgaadmudbCX1fYF+OUMwRxjfj1Tcb
	 vKSmxFrs1R2aSLpJ/xHcgc42/cj6Rn9Z6Y6BJhmQso+BcygcG32aAvTVREFddHjkYBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Gh2+zNvv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DFE606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Gh2+zNvv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27DB61F000DA;
	Mon, 28 Dec 2026 03:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798428359;
	bh=3F/S95C4JkxKi5e+eqACOH8eil4uR6ILFVfJ9w395rY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Gh2+zNvveCIf34YKy5zerqKGJASIbPai9R+5fhurA4/XABLtkM4Im1rPchvk2hk9u
	 CtvBLpGbbNDPCpNabx426vG8baIoLPPchVX5IcR0F6IIQAPKlsMDCLyNgACFJMaRbV
	 y/QsyzgGaeYYcW98OJrJwQGm0/AK+fUPapv9xiPA=
Date: Sun, 27 Dec 2026 19:25:58 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Xiang Liu" <liuxiang.277@bytedance.com>
Cc: "Ridong Chen" <ridong.chen@linux.dev>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Barry Song"
 <baohua@kernel.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>,
 "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>,
 "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>,
 "Kairui Song" <kasong@tencent.com>, "Axel Rasmussen"
 <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei Xu"
 <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>,
 <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Message-Id: <20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
In-Reply-To: <20261227101357.990838-1-liuxiang.277@bytedance.com>
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 27 Dec 2026 18:13:57 +0800 "Xiang Liu" <liuxiang.277@bytedance.com> wrote:

> Commit 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU
> tail") restores tail placement for folios that may have missed
> folio_rotate_reclaimable() while isolated: when do_rotate is set,
> move_folios_to_lru() adds a folio to the LRU tail if it is inactive,
> unmapped, clean, not under writeback, unreferenced, and has no
> unexpected extra references.
> 
> However, move_folios_to_lru() does not check folio_test_locked(folio),
> unlike folio_rotate_reclaimable() which explicitly skips locked folios.
> This was noticed while testing that commit under asynchronous I/O
> workloads (concurrent async swap and file reads), where
> move_folios_to_lru() placed orders of magnitude more folios at the LRU
> tail than had actually missed folio_rotate_reclaimable().
> 
> Specifically, both file readahead (readahead_folio()) and swap-in
> readahead (swap_cluster_readahead() and swap_vma_readahead()) drop
> their temporary folio reference after queuing asynchronous read I/O
> while keeping the folio locked until I/O completes.  Such an in-flight
> folio is inactive, unmapped, clean, not under writeback, unreferenced,
> and satisfies folio_ref_count(folio) == folio_expected_ref_count(folio).
> 
> When shrink_folio_list() encounters such a folio, folio_trylock() fails
> and leaves it on the put-back list.  move_folios_to_lru() then puts the
> still-locked folio back at the tail of the inactive LRU list instead of
> the head, so subsequent reclaim scans immediately re-isolate the same
> locked folio and repeatedly fail folio_trylock() until the read I/O
> completes.  Just like a folio with an unexpected reference, a locked
> folio cannot be reclaimed yet anyway.
> 
> Skip tail rotation when folio_test_locked(folio) is true in
> move_folios_to_lru(), matching folio_rotate_reclaimable().

Thanks.  I discussed this with LLM for a while:

: The potential downside here is that a cold folio which is locked for
: only a few more microseconds gets another trip through the inactive
: list.  So we risk reintroducing some of the cold/hot inversion which
: "mm: vmscan: put rotation-missed folios at the LRU tail" addressed.
: 
: In particular, speculative file and swap readahead which is never
: actually used could displace useful memory.  And the new test covers
: folios which are locked for reasons other than read I/O.
: 
: It would be interesting to test a frequently accessed file working
: set competing with a streaming reader of a much larger file, both
: within the same constrained memcg.  How are the working set's
: throughput and refault rate affected?  Also reclaim CPU consumption
: and the streaming reader's throughput.
: 
: The reduction in pgrotate_file is encouraging, but what are the
: effects on overall application performance?

The promotion of currently-under-IO pages is most concerning.  I expect
that the kernel will often perform readahead on pages which never
actually get used.  Oh well, shucks, we tried.  But giving these pages
another trip through the LRU makes the cost of incorrect readahead
higher.


