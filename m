Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452145;
	b=Hbuabn/su3jMCVKBx8Q1xRhpaPtdgybgNlKfj85+Mf1q24xP5l2l4m+Kyq+7St2uoSu7
	 T/5QEFPgnWQIlTLOiXYm1F5SqjXU0uROgdbMJN0XaF31rm3NYDytDLoXmVFfSmWeKFN+I
	 nkTJ3H420UoY+1mko9I9eNLDWrs44fdCQxtRCbcTMrs8bNtXZegZGi4rxeHtY84AqQnkr
	 jS83v94hCbunP22UOhaRiJsgfkZeEWy+umbB08zwQ5gEcb6cGmgH6njWj1KNne352q+Tx
	 sgvFMKL+vW+rLnF9IYwMoT2FjnvWghW068M5wjJiQk0HlhMtVlNtaWNmC9e53hDj+ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452145;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=1rZMi813NG4h7cuOi/jyHFzCkS+kNHE+JtYDJS1yMLA=;
	b=im/RQWJudpggONXuorxUyUxaLxKe1NwU9hMs6IHRi847dDHBoQGPldqrtyblM/UyJT5Y
	 AIDnLbWUe3qDsH8N4ViyghpJ/ucUp7PAHVZ5f3MnZru956vjjQQiHGSpdwqpmq5cz+iPG
	 zZvuIBj1emxpoE5kKbwSo86mH8u94weQGpyFSsEegjEUFZCiIrI6hrBX3mAhGJ/KQ2KCJ
	 w30ZrboE8nENqDNJC3e9NE9zisOhwVykT2e2HzOaQWuJLPx+plcjNO5TGx5dNJDFFNdsc
	 XVxDnw8RlRzCRd+neIXnJRlKXyO1p/X+zKdl/aCoBEeK/aCJBLnc4PBejFIQmXDdnBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FD1F606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD1F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jhJNR0ZGbzVcBC;
	Sat,  5 Dec 2026 14:28:55 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jhJNN4gcKzVcB7;
	Sat,  5 Dec 2026 14:28:52 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 64C5B30D4E93;
	Sat,  5 Dec 2026 14:27:22 +0800 (CST)
Received: from qiuzhiteng-2U-Workstation.hygon.cn (172.25.64.90) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Sat, 5 Dec 2026 14:28:52 +0800
From: Zhiteng Qiu <qiuzhiteng@hygon.cn>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>
CC: Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn
	<joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, Gregory Price
	<gourry@gourry.net>, Alistair Popple <apopple@nvidia.com>, Xin Hao
	<xhao@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, Yuan
 Zhong <zhongyuan@hygon.cn>, Shifei Ge <geshifei@hygon.cn>, Jianyong Wu
	<wujianyong@hygon.cn>, Shijie Huang <huangsj@hygon.cn>, Yibin Liu
	<liuyibin@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>, Zhiteng Qiu <qiuzhiteng@hygon.cn>
Subject: [PATCH v6] mm/migrate: don't batch the TLB flush when there is nothing to batch
Date: Sat, 5 Dec 2026 14:28:46 +0800
Message-ID: <20261205062847.2517357-1-qiuzhiteng@hygon.cn>
X-Mailer: git-send-email 2.51.0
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
Content-Type: text/plain
X-ClientProxiedBy: cncheex05.Hygon.cn (172.23.18.115) To cncheex04.Hygon.cn
 (172.23.18.114)

NUMA balancing migrates one folio at a time, but since commit
7e12beb8ca2a ("migrate_pages: batch flushing TLB") it still unmaps with
TTU_BATCH_FLUSH like any other MIGRATE_ASYNC migration.  When the batch
holds one small folio mapped only once, there is nothing to batch, and
the batched unmap can leave mm->tlb_flush_batched pending, so the NUMA
scanner's next change_pte_range() can call flush_tlb_mm() before
changing the PTE table.  With migrations running concurrently, that
state keeps being refilled, and on this workload the scanner often
flushes the whole mm as it walks the PTE tables.

This slows scanning and keeps mm->tlb_flush_pending raised longer.  On
x86, a migration that unmaps a PROT_NONE PTE while mm->tlb_flush_pending
is set gets true from pte_accessible() and needs a flush too.  Without
INVLPGB, the resulting arch_tlbbatch_flush() is a full flush.  The two
feed each other.  In one run, 33% of the migrations overlapped a scan
pass, although passes covered only 9% of the time.

The bare-metal benchmark compared the baseline with v5 on a two-socket
Hygon 7447V (384 logical CPUs, 12 NUMA nodes).  Both kernels used the
same v7.4-rc4-based mm-unstable tree and the same two Hygon die and LLC
topology fixes.  The benchmark combined pointer chasing and allocations
across 384 threads on a 120 GiB anonymous working set backed by 4 KiB
pages.  For each seed, both kernels ran for 180 seconds with NUMA
balancing on and 180 seconds with it off.  The throughput and interrupt
counts below were measured with v5.  Validation of v6 used a two-node
KVM guest.

             Throughput (million operations/s)       TLB IRQs/migrated page
             balancing on       balancing off           balancing on
  seed       base        v5      base        v5          base        v5
  1013      17.41     27.88     26.85     26.98         207.5      29.8
  1019      18.46     29.12     26.60     27.08         199.7      26.1
  1021      25.57     28.33     27.08     26.85         181.0      29.1

With balancing on, throughput increased by 60.1%, 57.7% and 10.8%
across the three seeds.  With balancing off, the changes were +0.5%,
+1.8% and -0.8%.  The last two columns divide the system-wide increase
in TLB interrupts (summed over CPUs in /proc/interrupts) by the increase
in numa_pages_migrated in /proc/vmstat over the same run.

Let migrate_pages_batch() choose the unmap flags for asynchronous
migration.  If the current task already has a pending batched unmap
flush, keep TTU_BATCH_FLUSH for the tail so it can merge with that flush.
The pending state belongs to the task and may cover another mm.  Rmap
sets current->tlb_ubc.flush_required after arch_tlbbatch_add_pending(),
and try_to_unmap_flush() clears it after completing the batch.  When
nothing is pending and only one small folio remains, omit TTU_BATCH_FLUSH
if folio_maybe_mapped_shared() is false.  In that case,
try_to_migrate_one() uses ptep_clear_flush() for a present PTE.
Large folios keep their existing behavior.  For PMD-mapped THPs,
set_pmd_migration_entry() flushes regardless of TTU_BATCH_FLUSH.

Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>
---
Changes in v6:
 - Indent the continuation lines of folio_migrate_ttu_flags() with two
   tabs, as David requested.
 - Sashiko's review of v5 pointed out that writeback can stop migration
   after flush_deferred has been set but before rmap registers a flush.
   Follow its suggestion to query current->tlb_ubc.flush_required.
   https://lore.kernel.org/r/sashiko-outbox-250401@kernel.org
 - The final comparison used a two-node, 8-vCPU KVM guest.  Each case
   below compares one v5 trace with one v6 trace.
   * Writeback: each kernel ran 200 attempts.  The verdict uses the
     first asynchronous batch (seq=1) from each kernel.  Its first
     folio returned -EBUSY without registering a flush.  v5 deferred
     the PTE flush for the second, privately mapped 4 KiB page.  v6
     flushed it directly and left no task flush pending.  The second
     page reached node 1 with its contents intact on both kernels.
     move_pages() later retried the first page synchronously, so its
     final per-page status includes that retry.
   * Eight-page batch: each kernel ran one batch.  At least one of the
     first seven pages registered a flush.  When only the eighth page
     remained, both kernels still had a flush pending, deferred that
     page's PTE flush, and cleared the pending state at batch end.
     All eight pages reached node 1 with their contents intact.
 - v5: https://lore.kernel.org/r/20261203181741.2318590-1-qiuzhiteng@hygon.cn

Changes in v5:
 - Incorporated Andrew Morton's fix to v4, following David
   Hildenbrand's review. Pass the current list to folio_migrate_ttu_flags()
   and explain each batching condition next to its check.
 - Rebased on mm-unstable e685fdf67323. migrate_pages_batch() now moves
   source folios from the input list to pending_folios as it allocates
   destinations. The unmap loop walks new_folios, so check that list
   when deciding whether the current folio is the last one.
 - Track flush_deferred throughout the batch, including retry passes.
   A singular new_folios list says nothing about earlier folios. If a
   mapped folio was selected for a batched flush, keep batching the
   tail so it can share any flush the earlier unmap queued. Unmapped
   folios do not set the flag, so the sole mapped tail of a split THP
   can still take the direct path.
 - The batching decision changed since v4, so please review it afresh.

Changes in v4:
 - Compute the try_to_migrate() flags in migrate_pages_batch() with a
   helper and pass them to migrate_folio_unmap() instead of a bool, as
   suggested by David.
 - Go back to v2's check, limited to small folios, using
   folio_maybe_mapped_shared() as Zi suggested.  folio_mapcount() would
   stop being a good hint for large folios once try_to_unmap() batches
   them better (David).
 - Shorter comment (Zi).

Changes in v3:
 - Use folio_mapcount() for the check, as Ying suggested.
 - Cut the changelog down.

Changes in v2:
 - Pass the try_to_migrate() flags directly and use single_folio in
   the VM_WARN_ON_ONCE(), as suggested by Ying.
 - Rewrote the changelog after looking into why b99a342d4f11 does not
   avoid the flush here.

v4: https://lore.kernel.org/r/20261112010357.2739389-1-qiuzhiteng@hygon.cn
v3: https://lore.kernel.org/r/20261109122915.2150586-1-qiuzhiteng@hygon.cn
v2: https://lore.kernel.org/r/20261107143456.1590658-1-qiuzhiteng@hygon.cn
v1: https://lore.kernel.org/r/20261106041628.1177963-1-qiuzhiteng@hygon.cn

Earlier measurements on v7.3, on x86 without INVLPGB, used the v4 check:

                                     v7.3          patched
  throughput loss from balancing     13.0-16.5%    0.5-6.3%
  TLB interrupts per migrated page   202-210       12.7-13.6
  average scanner mmu_gather time    ~90 ms        ~6.7 ms

The mmu_gather times were measured in separate instrumented runs.

On mm-new with v4, three balancing on/off pairs gave a 1.9-2.9%
loss and 13.2-14.6 TLB interrupts per migrated page.

In a KVM guest with 192 vCPUs and a 60 GiB working set, v5 throughput
with balancing on changed by -6.6%, -0.1% and +5.5% for the same
three seeds.  The median change was -0.1%.  In the baseline pilot,
the two runs with balancing on differed by 4.5% of their mean.

The baseline and v5 were also tested with identical instrumentation
in an 8-vCPU, 8 GiB KVM guest with two NUMA nodes.

 - When move_pages() migrated one private 4 KiB page, the baseline
   deferred the PTE flush.  Later, flush_tlb_batched_pending() flushed
   the whole mm.  The trace identified the mm but did not record the
   caller.  The patched kernel used ptep_clear_flush() on that PTE.
 - After a forced 2 MiB THP split, only the last of 512 sub-folios was
   still mapped.  The baseline deferred its PTE flush, while the
   patched kernel flushed it directly.
 - Both kernels selected TTU_BATCH_FLUSH for all eight privately
   mapped folios in one batch, including the last folio.
 - Both kernels selected TTU_BATCH_FLUSH for an intact 2 MiB THP.
   The PTE-level probe did not fire in this test.

During v5 testing, a 60-second CONFIG_DEBUG_VM stress test raced NUMA
balancing with fork(), MADV_DONTNEED and move_pages().  Its data
checks passed on the baseline and v5.

In separate two-node guest tests, the baseline and v5 each passed all
six mm migration selftests and all 14 available LTP move_pages and
migrate_pages test programs.  On v6, the uninstrumented kernel passed
the custom single-page smoke test (p13a_single) and all six mm migration
selftests.

No Fixes: tag, as this is a performance trade-off that has been there
since v6.3 and nobody has reported it as a regression.  Happy to add
one if you think it should have one.

 mm/internal.h | 10 ++++++++++
 mm/migrate.c  | 40 +++++++++++++++++++++++++++++++++++++---
 2 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 8942e5774..6969b8796 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1241,6 +1241,16 @@ static inline void flush_tlb_batched_pending(struct mm_struct *mm)
 }
 #endif /* CONFIG_ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH */
 
+/* Does the current task have a batched unmap flush to complete? */
+static inline bool try_to_unmap_flush_pending(void)
+{
+#ifdef CONFIG_ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH
+	return current->tlb_ubc.flush_required;
+#else
+	return false;
+#endif
+}
+
 extern const struct trace_print_flags pageflag_names[];
 extern const struct trace_print_flags vmaflag_names[];
 extern const struct trace_print_flags gfpflag_names[];
diff --git a/mm/migrate.c b/mm/migrate.c
index 96b66a272..89a0892d0 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1229,9 +1229,39 @@ static void migrate_folio_done(struct folio *src,
 		folio_put(src);
 }
 
+static enum ttu_flags folio_migrate_ttu_flags(struct folio *folio,
+		enum migrate_mode mode,
+		struct list_head *new_folios)
+{
+	if (mode != MIGRATE_ASYNC)
+		return 0;
+
+	/*
+	 * Keep batching the tail if the current task already has a batched
+	 * unmap flush to complete, possibly for another mm.
+	 */
+	if (try_to_unmap_flush_pending())
+		return TTU_BATCH_FLUSH;
+
+	/* A batch with multiple folios can benefit from a batched flush. */
+	if (!list_is_singular(new_folios))
+		return TTU_BATCH_FLUSH;
+
+	/* Keep the existing flush behavior for large folios. */
+	if (folio_test_large(folio))
+		return TTU_BATCH_FLUSH;
+
+	/* A shared mapping can have more than one PTE to flush. */
+	if (folio_maybe_mapped_shared(folio))
+		return TTU_BATCH_FLUSH;
+
+	return 0;
+}
+
 /* Obtain the lock on page, remove all ptes. */
 static int migrate_folio_unmap(struct folio *src, struct folio *dst,
-		enum migrate_mode mode, struct list_head *ret)
+		enum migrate_mode mode, enum ttu_flags ttu,
+		struct list_head *ret)
 {
 	int rc = -EAGAIN;
 	int old_folio_state = 0;
@@ -1345,7 +1375,7 @@ static int migrate_folio_unmap(struct folio *src, struct folio *dst,
 		/* Establish migration ptes */
 		VM_BUG_ON_FOLIO(folio_test_anon(src) &&
 			       !folio_test_ksm(src) && !anon_vma, src);
-		try_to_migrate(src, mode == MIGRATE_ASYNC ? TTU_BATCH_FLUSH : 0);
+		try_to_migrate(src, ttu);
 		old_folio_state |= FOLIO_WAS_MAPPED;
 	}
 
@@ -1858,6 +1888,7 @@ static int migrate_pages_batch(struct list_head *from,
 	LIST_HEAD(unmap_folios);
 	LIST_HEAD(dst_folios);
 	bool nosplit = (reason == MR_NUMA_MISPLACED);
+	enum ttu_flags ttu;
 
 	VM_WARN_ON_ONCE(mode != MIGRATE_ASYNC &&
 			!list_empty(from) && !list_is_singular(from));
@@ -2020,7 +2051,10 @@ static int migrate_pages_batch(struct list_head *from,
 
 			cond_resched_tasks_rcu_qs();
 
-			rc = migrate_folio_unmap(folio, dst, mode, ret_folios);
+			ttu = folio_migrate_ttu_flags(folio, mode,
+						      &new_folios);
+			rc = migrate_folio_unmap(folio, dst, mode, ttu,
+						 ret_folios);
 			/*
 			 * The rules are:
 			 *	0: folio will be put on unmap_folios list,

base-commit: e685fdf67323bade713c5f81015eda5094b3261b
-- 
2.51.0


