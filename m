Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909418;
	b=CDj2z2onp9fHYd+msyV0JsT2aNmSCfrlceXBPCgSrnwxKx8CdIBncshLudQr2rywiT3o
	 4gFIOjLWd8KF9/ZhLvj03JXNbhOeedZKB7Q706sSdSwQYLXpBMywAXdVhyYZ+5jRmq0Dk
	 uhyh1su/Loq0+FY+tYYjHiTsAbfi1srtgju76S53HewOp8Jpeg4SCs/H5BmoxlI2s7sK6
	 bA+CoEcyn3zI9D6+5Cp5DriNUf5anIcUEM+AbfFx3q9/bdbyzJmM00otiRf3vEc6rJYdN
	 we6EhjvB5Hc13aadzA1jbWmynbQ4Mr2jomOr5LYfgTJgEGeOEvk1R3D04ZxOIm8bAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909418;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RsSqe4Ir+mCRWDUcEqDTMdNQqZs5RSpFYGNK9xx7K10=;
	b=Cezd6TvLTwD1szRO9ToMCzMsegNoE3nsLQVWc0VWp0qZsNz86SN2D9Kc3pVle7Xf6bIp
	 9Z57b1u7PUQx1oBk6GPjCbOmyhtF5i+dI/5og88fqEO0+FH/i/Jwgbwq5Y4TojM2/URV2
	 7uNAXUcH30qnjy7BEelhSADja+ncqf9BIVZhM1l2kvy4V1IkOmhp/QCJCe3vfVRE6GiFZ
	 0XuOU3vkFgL45rWGH6ER7Ug39iCM2ErLcfwomSeD3A4uB/Ud624xg2yHfWFP/9wz34uvp
	 Om7vMemplLtpG/34DkHzY70XAKHOqwsnj6mHQrhFnxltPBlnq1V9ZbGgyZ5wwmruYGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="nA6QLn4/";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63808606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63808606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nA6QLn4/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=RsSqe4Ir+mCRWDUcEqDTMdNQqZs5RSpFYGNK9xx7K10=; b=nA6QLn4/YCfG4r/KGL9VlmE7mL
	3hAos4Cs/5cbEJPBD2CUaYRmkVyMQk9VXUTVt9POPv963Af+ILhMU7/LhlpRxjoKmyuzrNAOvoUC+
	FXwXoyYVn9C46JQceRV8ZEiKXSB7G5kVZ7/0MuLrUFPJlsp0DS6kXHgrh/OXOaz+dTFX3Ev9tn58Y
	iCEgbVAHIJkNLlx9tGiS7DE19Vm+UucAeYeqfHVqH4LDVAUzOTtQX2GI20TGtvM8qBrX7ETvNXiFP
	vFCK1kaTGTbD3MWdZ39dWXf5T65LhX0VA958s0qgSKhqMEOpOTixgkhnuf61oJqXrRPs1EcVAZkLD
	jvGsWing==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqMy-00000009YGs-0Uh8;
	Tue, 22 Dec 2026 03:16:56 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [PATCH 00/45] maple_tree: bug fixes, test hardening, and lookup fast paths
Date: Mon, 21 Dec 2026 22:15:52 -0500
Message-ID: <20261222031645.121343-1-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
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

I was going to wait to send this out as none of it is urgent, but I have
received several of the fixes in this series as standalone patches while
I wait.  To avoid more patches/bug reports that I've covered being sent,
I have decided to send these not-very-urgent fixes out.  We can really
wait for this to land until 2027 though.

This is block 1 of 6 of the maple tree dense node work, 129 patches in
all.  The blocks are stacked in order on mm-new (14b95caa9960) and each
one stands on its own: it builds and passes the maple tree and vma tests
at its tip without the blocks after it, so they can be reviewed and
taken one at a time.

  1. (1-45)    bug fixes, test hardening and lookup fast paths
  2. (46-52)   marks
  3. (53-70)   write path clean ups and unsigned long accessors
  4. (71-88)   32-bit nodes, u64 limits and the mt_layouts table
  5. (89-112)  dense nodes, the u64 API, ENODE_NULL and the fuzzer
  6. (113-129) delta pivots, in-place rcu leaf updates and vmas
               indexed by page

Each block is on its own branch, dense_ulong_block1 to
dense_ulong_block6, of
git://git.kernel.org/pub/scm/linux/kernel/git/liam/linux.git

This is (cell?) block1. Block 1 (patches 1-45 of 129) fixes tree and
test bugs found while auditing and fuzzing, then pulls in
register-resident mtree_load() and iterator entry fast paths (#45) so
Block 1 shrinks .text before new node types arrive.

Key changes:
- Test harness fixes: compiler word size detection, BUILD=32 node-size
  checks, non-racing slow reader counting, kfree() leak tracking, and
  VM_DONTCOPY forking tests.
- Tree & iterator fixes: mas_empty_area() rescan after low-slot reuse,
  ULONG_MAX reverse-gap overflow, out-of-bounds read in
  mas_anode_descend(), full maple_metadata clearing, node_finalise()
  off-by-one, stale write height reset across mas_nomem() retries,
  VMA_ITERATOR() .last initialisation, full-root leaf NULL erase,
  mas_nomem() failed sheaf refill, mas_insert() wr_new_root check,
  mas_preallocate() error range restore, mas_store_root() scalar status,
  reverse setup root rereads and min bounds (Reported-by: JongHyuk Kim),
  ma_overflow/underflow single-index bounds, and single-read node->parent
  in mas_ascend().
- Fast paths & fork opt: mas_dup_alloc() direct child leaf copy,
  mas_replace_entry() in vma_iter_bulk_store(), lock_vma_under_rcu() via
  vma_lookup(), and ma_lookup_walk() / active-node entry inlining (#45).

The benchmarks below were measured before the rebase onto mm-new, on
fae273e48c39.

Block 1 benchmarks on x86_64 (vs fae273e48c39)

  Workload                        base       b1    Delta
  ------------------------------  ------  -------  -------
  maple_tree.o GCC .text (B)       67058    60405   -9.92%
  maple_tree.o Clang .text (B)     47761    48689   +1.94%
  pf_read_seq_vma500 (ns)          545.5    531.5   -2.56%
  pf_read_rand_vma500 (ns)         569.1    547.1   -3.87%
  pf_read_rand_vma30000 (ns)       662.0    645.3   -2.52%
  pf_write_rand_vma5000 (ns)      1095.5    971.4  -11.33%
  mmap_munmap_clean (ns)          1125.3   1092.2   -2.95%
  mmap_fixed_replace_vma500 (ns)   572.8    552.1   -3.60%
  fork_vma500_sparse (us)          129.5    114.2  -11.78%
  fork_vma5000_sparse (us)        1231.3   1063.4  -13.63%
  fork_vma5000_dense (us)         1125.2   1007.1  -10.50%
  dup_mmap sparse_5000 (us)        685.5    554.6  -19.10%


Testing (bf7ee86fb7a3):
- W=1 GCC 14 (maple_tree, mm): 0 warnings on x86_64 and i386; 64b
  maple: 229,163,027 passed; vma: 30/30 passed; both pass at each of
  the 45 commits.
- Clang 21 was last built before the rebase (e118b370e028): 0 warnings.
- stress-ng runs on x86_64, arm64, s390
- The whole series was tested with the maple fuzzer (located in block
  5).

Liam R. Howlett (Google) (45):
  tools/testing/shared: take the word size from the compiler
  tools/testing: build maple-shim and tests for the host's word size
  maple_tree: assert the node size
  maple_tree: count slow reader test updates without a race
  tools/testing: Count maple nodes freed by kfree()
  maple_tree: rescan node when mas_empty_area() resumes from low slots
  test_maple_tree: test mas_empty_area() resuming from its first slots
  maple_tree: find gap under slot 0 when window covers whole space
  test_maple_tree: test a reverse gap search over the whole space
  maple_tree: Fix potential out-of-bounds read
  maple_tree: Make rcu free testing tree shape agnostic
  maple_tree: Avoid 64B specific test on 32B
  maple_tree: Ensure entire maple_metadata clearing
  maple_tree: Fix off-by-one in node_finalise() metadata loop
  maple_tree: clear stale write heights when starting a write walk
  maple_tree: test write heights across mas_nomem() lock drops
  mm: initialise VMA_ITERATOR() mas.last to match vma_iter_init()
  tools/testing/vma: test VMA_ITERATOR() initial range
  maple_tree: empty tree when NULL store covers whole root leaf
  maple_tree: test erasing a single-slot full-tree root leaf
  maple_tree: validate and rewind active state in mas_empty_area*()
  maple_tree: test active state reuse in mas_empty_area*()
  maple_tree: fix mtree_lock_nested() macro parameter
  maple_tree: test mtree_lock_nested() in check_locky()
  maple_tree: stop mas_nomem() retrying on failed sheaf refill
  maple_tree: test sheaf refill failure in check_nomem()
  maple_tree: document non-blocking gfp requirement on mtree_dup()
  maple_tree: drop kernel-doc on mte_dead_walk() and document Return:
  maple_tree: check existing entries on wr_new_root in mas_insert()
  maple_tree: fix error handling and range restore in mas_preallocate()
  maple_tree: test mas_preallocate() error handling and range restore
  maple_tree: set ma_root/ma_none status in mas_store_root()
  maple_tree: test mas_store_root() status and iteration
  maple_tree: fix root rereads and min bounds in reverse setup
  maple_tree: test reverse setup bounds on scalar root and empty trees
  maple_tree: fix ma_overflow and ma_underflow state setup
  maple_tree: test overflow and underflow single-index boundary resume
  maple_tree: avoid touching child leaves on non-RCU destroy
  maple_tree: add VM_DONTCOPY forking tests
  maple_tree: copy child leaves directly in mas_dup_alloc()
  maple_tree: add mas_replace_entry() for in-place replacement
  mm: use mas_replace_entry() in vma_iter_bulk_store()
  mm: use vma_lookup() in lock_vma_under_rcu()
  maple_tree: read node->parent once in mas_ascend()
  maple_tree: optimise mtree_load() and iterator entry paths

 include/linux/maple_tree.h                    |  22 +-
 include/linux/mm.h                            |  12 +-
 include/linux/mm_types.h                      |   1 +
 lib/maple_tree.c                              | 768 ++++++++++++------
 lib/test_maple_tree.c                         | 572 +++++++++++--
 mm/mmap.c                                     |   1 +
 mm/mmap_lock.c                                |   4 +-
 tools/testing/radix-tree/maple.c              | 446 +++++++++-
 tools/testing/rbtree/Makefile                 |   2 +-
 tools/testing/shared/maple-shared.h           |   1 +
 tools/testing/shared/maple-shim.c             |   3 +
 tools/testing/shared/shared.mk                |  14 +-
 .../testing/shared/trace/events/maple_tree.h  |   4 +-
 tools/testing/vma/Makefile                    |   3 +-
 tools/testing/vma/include/dup.h               |   1 +
 tools/testing/vma/tests/vma.c                 |  29 +
 16 files changed, 1517 insertions(+), 366 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.47.3

