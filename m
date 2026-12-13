Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125384;
	b=G/VUHAswHpLdwOtOQp+tbrsRtqErbrKyy1haTQKA8FYTluOBYlrN+t4ktRiGb3dtsS5T
	 e22K/VpCeBt8Jmb+xVPpCX/XZHNVkPdn5HVpTTOOiZ0kuNptcIaTObItWVfnx7cLTYl+K
	 7aSqkFFc2joLcaE3omofPX6IA2pjQeqyGiU4dALjQW9oWJZ1PdzmyqsO4J0erTSbqMc9F
	 aAecEjRHaGGVaZuqWBjdB3Qfz1zmnnPJxk1GwRr9iE8KEjK2YBEnZlnzUdMS1H39Jq5rr
	 E3/iaHX4zqSQPXZvRlxF27PtKntpzbNGizSJDMrSVrkiANfLKQmFNEXzODhJIlHyhhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aaNV41XyELhyoQyAya2yik+Y7hsEuc0HTKoIwIM570o=;
	b=P+gWWm9G5eOMEiWVQOFE7R59Yd5AmuUA9lNPp+6NdAQuGSYs6yqikDIy58FSPnGP/Q6M
	 lASdK1I54TpC6p9AfmPePqWfktO3cWwv6WH8Q66mrydjLN+WMi23ImZp6+T0YX7ylXi0S
	 x74jbZgj5LZOPO82RcA+CJXNhOlXSBaKgeBd8APBMSZLZciAuGouhGXFbl6WWzmElQCQc
	 P03poZwq9N6H9HHTryvK8G2kUGe3Z7ot4HfRiR4aVgyMGNtGLXUGoft2t7GltJ4K2Re5G
	 P4uE/JK6C9Znn9Sm7vHRcw8SMCHutdek2PnZy+dKzHlSdObFIB5j4/ST5JUl5Osbsew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcS17tAS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF48606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcS17tAS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1C0E1F00936;
	Sun, 13 Dec 2026 01:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797125383;
	bh=aaNV41XyELhyoQyAya2yik+Y7hsEuc0HTKoIwIM570o=;
	h=From:To:Cc:Subject:Date;
	b=hcS17tASyCAOtKDICfLduEbUlTxN/TILV4O9hK0PrO1oMS4oGSpYC58rLU1K2V0OE
	 EE9beM7P/M9yWrEZuEWFsoclJxKv7CZDXuyfLzMIQFPKyKVKoeDig6KnM9VlYlpduT
	 Vi1CFBKG0fpCJwq/AoS+LGO49CasWXVkDsrLS5wHQWEAyaN3IYQ1siwY8XH6zD8WV6
	 k2RYeCTEYHhYzOGvq0kSIoA83wEwm6GOMQXdOWmGuhCGC+GM/mnpw+6f4EiUp2dmqh
	 PxHuvQBf+AKx2nfd98lv3kdTDO1IPZUMvjIjYdAmdfe1uHRJCbA7sKkP7YJ8YyUOuT
	 HzJH4OzoCE7kA==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: kernel-team@meta.com,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Breno Leitao <leitao@debian.org>,
	Chris Mason <mason@kernel.org>,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Puranjay Mohan <puranjay@kernel.org>,
	Sang-Heon Jeon <ekffu200098@gmail.com>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] slab updates for 7.5
Date: Sun, 13 Dec 2026 01:29:36 +0000
Message-ID: <20261213012939.124500-1-harry@kernel.org>
X-Mailer: git-send-email 2.54.0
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

From: Harry Yoo <harry@kernel.org>

Hi David,

please pull the latest slab updates from:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.5


Note that the kmalloc_nolock topic branch is based on d866d5bafc5e to
avoid a conflict with e212c463eee9 ("mm/kasan: detect double-free
involving kfree_rcu_sheaf()").

Thanks,
Harry

======================================

- Rework CONFIG_SLUB_TINY into a boot parameter (slab_tiny=) and
  deprecate the Kconfig option. This allows trading SMP scalability for
  a smaller memory footprint without building a separate kernel, e.g.
  when kdump uses the same kernel as production. The new slab_debug=N
  (No-Op) only disables percpu object caching, without any actual
  debugging. (Vlastimil Babka)

- Make kmemleak cheaper by allowing sheaves for its SLAB_NOLEAKTRACE
  metadata cache, and stop kmemleak from reporting rcu sheaves as leaks.
  (Breno Leitao, Nguyen Ngoc Thang)

- Fixes for kmalloc_nolock() and kfree_nolock(): (Harry Yoo)
  - Fix a deadlock on memcg charge failure.
  - Fix a deadlock in obj_cgroup release.
  - Fix a deadlock in the cpuset check.
  - Fix a possible hang in deferred_work_barrier().

- Stable fixes:
  - Fix __GFP_NOFAIL handling when refilling sheaves. (Vlastimil Babka)
  - Fix kmem_cache_prefill_sheaf() returning NULL for an OOM victim
    despite __GFP_NOFAIL. (Chris Mason)
  - Fix slab_debug=O creating duplicate ids in /sys/kernel/slab and
    placing slabobj_ext out of bounds. (Chris Mason)
  - Fix kvrealloc() with __GFP_ZERO leaving non-zero bytes beyond the
    previously requested size with slab_debug=U. (Sang-Heon Jeon)
  - Make kmem_buckets provide the kmalloc alignment. (Vlastimil Babka)
  - Fix a duplicate trace_kmalloc() for large kmalloc. (Hao Li)

- mempool fixes:
  - Fix min_nr exceeding the elements array after concurrent resizes.
    (Nickolai Zeldovich)
  - Fix missing allocation tags in mempool_resize(). (Chris Mason)
  - Account the element array to the caller instead of mm/mempool.c.
    (David Hildenbrand)

- Various misc fixes and cleanups. (Hao Li, Puranjay Mohan,
  Sang-Heon Jeon, Tiezhu Yang, Xuewen Wang)

----------------------------------------------------------------
The following changes since commit d866d5bafc5e1417032255002e95f8ec3121754b:

  Merge tag 'mm-hotfixes-stable-2026-11-17-19-55' of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm (2026-11-18 09:01:16 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.5

for you to fetch changes up to 203c05046b917ccff1f9a702ec9ec7260be91c3f:

  Merge branch 'slab/for-7.5/slab_tiny' into slab/for-next (2026-12-12 15:01:36 +0000)

----------------------------------------------------------------
slab changes for 7.5

----------------------------------------------------------------
Breno Leitao (1):
      slab: allow sheaves for SLAB_NOLEAKTRACE caches

Chris Mason (4):
      mempool: fix missing alloc tagging in mempool_resize()
      mm/slab: keep caches that drop debug flags unmergeable
      mm/slab: clear stale layout values in calculate_sizes()
      mm/slab: keep __GFP_NOFAIL in alloc_empty_sheaf()

David Hildenbrand (Arm) (1):
      mempool: account the element array to the caller

Hao Li (2):
      mm/slab: don't set SLAB_MAY_ACCOUNT for KMALLOC_PARTITION_CACHES
      slub: avoid duplicate trace_kmalloc() in __do_kmalloc_node()

Harry Yoo (Meta) (11):
      mm/memcontrol: defer obj_cgroup_release() to irq_work
      mm/slab: pass free_flags to slab_free_hook()
      mm/slab: handle SLAB_FREE_NOLOCK in slab_free_hook() instead of open coding
      mm/slab: fix a deadlock in memcg_alloc_abort_single()
      mm/slab: serialize deferred_work_barrier()
      mm/slab: refactor free_to_pcs()
      mm/slab: call debug_locks and KCSAN checks in kfree_nolock()
      mm/slab: do not check the cpuset if !allow_spin in get_from_any_partial()
      Merge branch 'slab/for-7.5/slabinfo' into slab/for-next
      Merge branch 'slab/for-7.5/kmalloc_nolock' into slab/for-next
      Merge branch 'slab/for-7.5/slab_tiny' into slab/for-next

Nguyen Ngoc Thang (1):
      mm/slub: don't let kmemleak report rcu sheaves

Nickolai Zeldovich (1):
      mempool: fix min_nr exceeding the elements array after concurrent resizes

Puranjay Mohan (1):
      mm/slab: Call call_rcu() directly from __kfree_rcu_sheaf() in any context

Sang-Heon Jeon (2):
      mm/slab: remove outdated comment in create_kmalloc_caches()
      mm/slub: copy only the requested size in kvrealloc()

Tiezhu Yang (1):
      mm/slub: Genericize x86-specific cmpxchg16b comment

Vlastimil Babka (SUSE) (13):
      slab, kunit: pin test slabs by an extra allocation
      kasan, kunit: pin test slabs by an extra allocation
      mm, slab: refactor slab_min/max_order handling
      mm, slab: introduce slab_debug=N
      mm, slab: rework KMALLOC_RECLAIM handling of SLUB_TINY
      mm, slab: make SLUB_TINY handling dynamic for sizing decisions
      mm, slab: convert CONFIG_SLUB_TINY checks to kmem_cache_debug()
      mm, slab: remove remaining compile-time checks for CONFIG_SLUB_TINY
      mm, slab: add slab_tiny boot param
      mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects
      mm/slab: drop __GFP_NOFAIL when refilling sheaves
      mm/slab: handle __GFP_NOFAIL better with prefilled sheaves
      mm, slab: guarantee kmalloc alignment for kmem_buckets_alloc()

Xuewen Wang (2):
      tools/mm: slabinfo: fix inverted numeric sorting
      tools/mm: slabinfo: preserve the average partial object count

 Documentation/admin-guide/kernel-parameters.txt |   4 +
 Documentation/admin-guide/mm/slab.rst           |  18 +-
 include/linux/memcontrol.h                      |   2 +
 include/linux/mempool.h                         |   7 +-
 include/linux/slab.h                            |  17 +-
 lib/Kconfig.kasan                               |   2 +-
 lib/tests/slub_kunit.c                          |  36 +-
 mm/Kconfig                                      |  16 +-
 mm/Kconfig.debug                                |   2 +-
 mm/kasan/kasan_test_c.c                         |  25 +-
 mm/memcontrol.c                                 |  27 +-
 mm/mempool.c                                    |  27 +-
 mm/slab.h                                       |  47 +-
 mm/slab_common.c                                |  80 +--
 mm/slub.c                                       | 622 +++++++++++++-----------
 tools/mm/slabinfo.c                             |   9 +-
 16 files changed, 561 insertions(+), 380 deletions(-)
