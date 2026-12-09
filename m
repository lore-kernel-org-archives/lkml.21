Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844914;
	b=duTFvM3ea+Ab8sZz3Cyn+kHeICmcVzf8OsUsldlK/7VAM5rZr6h6l9db7memiZnshPrp
	 vN21HbTSlMr6PcmHw/ZiM0nKxza+IH+CnTIl5EXInhRHIon3lvZjri1qbw3Dwtb7waH5n
	 x3lBJnJllwNjoPifQ0JcfCdFCV6XEB4+bZZBpV+mXiynhWkLXe7Y9u9rEBlWOmhUbTOp6
	 xHXR+MJV40XdnlXMJF+//OfMWthoKeMQKicZxq7q7/0G619CTdqUF4hFqoEDOVVCBEkBZ
	 hZ9exR/vKtZn39eZQDS4y75mle9m5vty2nwPx3sM/8a26QmpN1Fj5uUpdTZU6nM6+9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844914;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aoUt7C1OuFtkx4WebC82jzTqKf46TExhk5Lw3FOXdHE=;
	b=2tcCMdjoZESFq/dj75MTEtKw1NOZlUCyBPse5e2gIbUK/R5IF8mYLP1g21wYptsAJAYb
	 BxGUTo9xrdeiwaIifQr4LQXgMkG2luvgx9tWT5Bo3TINS8c2QlWcIlueasBG2Eab70qg2
	 3QoD/pcmKkwnIWtjIwloHOoqZctBalchGdFzlm6kJLapkqqFU083gj+SJ95YIOtoDArcR
	 57pXiZOJE9i/jnyECdHesv3wx812Q3etQX+LLqOmlktYsL9SEByW9yQDXKyU3fHGQaXkP
	 boEfsXzMGutFU+PJxuv6KSsGTIrSiGRHMZxPlJMcNsCilOZ55pLWKajgXLArmoCeFKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gpMfyZ4r;
	arc=none smtp.remote-ip=91.218.175.207
Received: from mta0.migadu.com (out-207.mta0.migadu.com [91.218.175.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F00606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gpMfyZ4r
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mwQLBiPEwl46yDAIudPSwzwicHG9WcUqv2ekUeezUtI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796844911; v=1; x=1797449711;
 b=gpMfyZ4rh5Mmz8pzRI8MOtD8o9zulO2tf03LOnC8ofaLGmnKxJGcwWlBgAQChTb7V7H5Enn/
 EyhxxNdNWmcAS+J6pa5fRKjz38uEkpID41ZnfAX1kkQpxKwlxwm+ynu6n62xyFE24ssuibXPgqM
 hjga9+FyuQSgRuI7ciCs3opM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0937de0e8f014e41;
	Wed, 09 Dec 2026 19:35:09 +0000
X-Mizu-Trace-ID: 0937de0e8f014e41
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	Meta kernel team <kernel-team@meta.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] mm, memcg: stop orphaned swap cache from using up memcg IDs
Date: Wed,  9 Dec 2026 11:35:00 -0800
Message-ID: <20261209193504.737094-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Meta hosts that run many short-lived cgroups, about 13,000 new ones
per hour, creating a memory cgroup started to fail with -EBUSY. All
65,535 memcg IDs were in use, nearly all by deleted cgroups, so systemd
could not start units and container setup failed. drgn showed what held
the IDs:

- a 7.1 host: 58,431 IDs in use; 57,803 of the 57,806 dead ones held
  only by orphaned swap cache, 262K slots (1 GB)
- a 6.16 host: 22,777 IDs in use; all 22,284 dead ones held only by
  orphaned swap cache, 1M slots (4 GB)

An orphan is a swap cache folio that nothing maps and whose swap slots
have no references. It can never be swapped back in, but it keeps its
memory and its slots until LRU reclaim frees it. Each slot records the
ID of its memcg, and the ID stays allocated while any slot records it,
even after the cgroup is deleted.

On these hosts, reclaim did not free the orphans for days. memory.low
protects the parent cgroups, and since LRU reparenting (f1cf8d2f36dc)
the deleted cgroups no longer hold the folios, so reclaim of those
cgroups does not find them either. That makes orphans pile up faster on
7.1 than on 6.16, but both leak.

On 7.1, the leak still shows up in nr_dying_subsys_memory in
cgroup.stat, because a deleted memcg stays around while its ID is held.
Since commit 8290f45995f5 ("memcg: move memcg private ID refcount to
objcg") in 7.4, the memcg is freed and only its ID stays, so that count
can be 0 while the IDs run out. Then the only sign the kernel gives is
the warning from "memcg: warn when memory cgroup IDs run out", which is
already in mm-unstable.

The kernel normally removes such a folio from the swap cache when the
last reference to its slots, or its last mapping, goes away. Each patch
fixes a case where that does not happen:

- Patch 1: the folio is locked or under writeback at that moment. Retry
  from a delayed work, and sweep all swap clusters if the retry queue
  overflows.
- Patch 2: the process exits while the folio is unmapped for migration
  or a split, or a split hands back an orphan.
- Patch 3: do_swap_page() maps a KSM copy and drops the last swap
  reference of the original.
- Patch 4: reclaim gives swap to a folio whose process has already
  exited. This was the largest source in a VM test.

Swap slots can also outlive their cgroup for reasons that are not bugs,
for example a tmpfs file left behind. This series does not change that.

The series is based on mm-everything-2026-12-09-17-42, which already has
two related patches: "memcg: free the private ID of a memcg that never
comes online" [1] and "memcg: warn when memory cgroup IDs run out" [2].

Testing in a VM with 8 CPUs, 4 GB of memory and 8 GB of swap:

- 1,200 short-lived cgroups, 8 at a time, that each swap under
  memory.high and exit, under global memory pressure and with
  memory.low on their parent. Dead memcg IDs left at the end:

                                 without the series   with it
    v7.4-rc3                     132, 27, 21, 39,     0 in 5 runs
                                 15, 108
    mm-everything-2026-11-30     51, 17               0 in 5 runs
    mm-everything-2026-12-09     26, 62, 2            0 in 5 runs

  The last row is v2; the other rows are from v1. In that row, one run
  without the series (the 2) and two with it used MGLRU. Five of the
  runs with the series used KASAN, lockdep and DEBUG_VM. A KCSAN run
  reported nothing in the new code. In traced runs without patches 3
  and 4, 53 of the 64 orphans left got their swap from reclaim, 51 of
  them from kswapd, after their process had exited.
- A 1 GB process killed three times while thousands of its folios were
  under slow swap writeback: the retry queue overflowed, the sweeps
  freed every orphan with classic LRU and MGLRU, and a sweep took about
  63 ms with 3 GB of swap in use.
- Two processes sharing 4,096 KSM pages: without patch 3, 4,096 orphans
  and the ID of their dead cgroup stay; with it, none.
- A THP swapped out whole, then partly unmapped and split through
  debugfs: without patch 2 one orphan stays; with it, none.
- 128 THPs with their first page unmapped, reclaimed through
  memory.reclaim with classic LRU: v1 scanned about 221K pages per round
  because it counted the tail pages of a split folio twice; v2 and the
  kernel without the series scan about 198K.
- swapoff and swapon in a loop under KASAN and lockdep: no reports.
  Each patch builds with W=1, and the series also builds with
  CONFIG_SWAP=n, CONFIG_MEMCG=n and for i386.

Changes in v2:
- Patch 4: if the folio that nothing maps is held only by reclaim, free
  it right away, like a lazyfree folio, instead of putting it back on
  the LRU. v1 put it back, so it was freed without being counted as
  reclaimed, and MGLRU tried it a second time. Also count the tail pages
  of a split folio only once in sc->nr_scanned. Both reported by
  Sashiko.
- Rebased on mm-everything-2026-12-09-17-42. No other changes.

v1: https://lore.kernel.org/all/20261130182755.666042-1-shakeel.butt@linux.dev/

[1] https://lore.kernel.org/all/20261124000439.967403-1-shakeel.butt@linux.dev/
[2] https://lore.kernel.org/all/20261124020800.2313930-1-shakeel.butt@linux.dev/

Shakeel

Shakeel Butt (4):
  mm/swap: free orphaned swap cache instead of leaving it to reclaim
  mm: free swap cache that migration or a split leaves unmapped
  mm/memory: free the swap cache folio that a KSM copy leaves behind
  mm/vmscan: don't give swap to an anon folio that nothing maps

 mm/huge_memory.c |  10 +-
 mm/memory.c      |   6 ++
 mm/migrate.c     |   9 ++
 mm/swap.h        |  17 +++
 mm/swap_state.c  |  12 ++-
 mm/swapfile.c    | 263 ++++++++++++++++++++++++++++++++++++++++++++++-
 mm/vmscan.c      |  35 +++++++
 7 files changed, 343 insertions(+), 9 deletions(-)


base-commit: 19fa4df9d8ae762bdf939dae7c9aa72793a59737
-- 
2.53.1-Meta

