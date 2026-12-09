Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810835;
	b=EPogPUNRY+iNed2CnH6OffvCiTRYwVBu1k8qL8xTOKT4nzuGjV07A8rj7zkq+xClWJYW
	 ZvExJTcb/mYHPWbg0u2prPAPF2nrk8NAK/weoiDhfBl0XvaWjjdBhCrXoeylJjqBONhkA
	 gRpY5vhbNKxChYPTYk5I7rmFajU3PfaMYHfGWa9uypBJzMDKQN6IoolntdIeORDe9xyzr
	 8ca3H4lZWM6QyXP7ZsFGWKUJUdtLTB8vpb0KWpVhmHVb42EYLfEtYh7Ok2wGBCLeA0Uy4
	 UMueLWhUPqvMI4vte6ihBmM580PAb78pMZso41k0cg+zv3tfpqwFL2G7IwrbWnCYZLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810835;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=yFnmhLwnPncQHSOXz5RHENvgr8mn7Wq7NPhAiUixrck=;
	b=mA5wX+wDSFhcvbEFRdWWtRwKkFRYC0l7nX70VkyDsE2NgCg1Hpax6p5vAbdxI39hxEIu
	 VBOlmNBYa90pAsdz7eIQxp1vkDb16hUfogGTuAuGtZ+qRjzTZ+CorPbR+PCH5tPYKOrL9
	 9qDF30PbhKuqOgbNqlUKBdqQBG/t2nchrvCmeb0ec5TYfnewmeFulSBgeKQ9D8IYGDmPR
	 gKmijMk9yVmSdfLXmdN0vF2ohX3h00CRowyQhoujYJOX5Bvhgr8SBEl5f6ycD+dJhgSPN
	 UswyV0UsSTsaK9m7dP9+B43tni600kMJrrtW+KDVRVJ/N4ab2K8XjASsHatHH0BUsVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D99C9606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jks2965fTzTGxM;
	Wed,  9 Dec 2026 18:06:57 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jks2924mqzTGxM;
	Wed,  9 Dec 2026 18:06:57 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id A2B2B3008F44;
	Wed,  9 Dec 2026 18:05:19 +0800 (CST)
Received: from qiuzhiteng-2U-Workstation.hygon.cn (172.25.64.90) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Wed, 9 Dec 2026 18:06:56 +0800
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
Subject: [PATCH v9] mm/migrate: don't batch the TLB flush when there is nothing to batch
Date: Wed, 9 Dec 2026 18:06:47 +0800
Message-ID: <20261209100651.3001415-1-qiuzhiteng@hygon.cn>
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: cncheex06.Hygon.cn (172.23.18.116) To cncheex04.Hygon.cn
 (172.23.18.114)

NUMA balancing migrates one folio at a time. Since commit 7e12beb8ca2a
("migrate_pages: batch flushing TLB"), asynchronous migration has used
TTU_BATCH_FLUSH even for these single-folio migrations. Deferring the
flush can leave the mm with a pending batched unmap. The next
change_pte_range() call in the NUMA scanner can then flush the whole mm
through flush_tlb_batched_pending(). Concurrent migrations can set the
pending state again as the scanner walks the page tables.

Repeated full-mm flushes can prolong the scan, leaving
mm->tlb_flush_pending raised for longer. On x86, pte_accessible() then
treats PROT_NONE PTEs as accessible, so migration must flush those PTEs
too. On the test system, which lacks INVLPGB, arch_tlbbatch_flush() does
a full TLB flush.

Choose the unmap flags in migrate_pages_batch(). On the first async
unmap pass, omit TTU_BATCH_FLUSH when new_folios has a single entry,
the source folio is small, folio_maybe_mapped_shared() is false, and
the current task has no pending flush. This lets try_to_migrate_one()
flush a present PTE directly. Keep batching if
try_to_unmap_flush_pending() reports a pending flush, even if it
covers another mm.

Keep TTU_BATCH_FLUSH on subsequent async passes. Unmapping a GUP-pinned
anonymous folio can clear the PTE and then restore it when the pin
prevents migration. Batching the retries avoids repeating the
synchronous flush under the page table lock.

The bare-metal results below compare the baseline with v5 on a two-socket
Hygon 7447V (384 logical CPUs, 12 NUMA nodes).  Both kernels used the
same v7.4-rc4-based mm-unstable tree and the same two Hygon die and LLC
topology fixes.  The benchmark combined pointer chasing and allocations
across 384 threads on a 120 GiB anonymous working set backed by 4 KiB
pages.  For each seed, both kernels ran for 180 seconds with NUMA
balancing on and 180 seconds with it off.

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

Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>
---
Changes in v9:
David, please use v9 in place of v8 when you pick this up.

- Keep TTU_BATCH_FLUSH on retry passes of the same async batch. With a
  GUP-pinned page, move_pages() made three async attempts. v8 flushed
  directly on all three. v9 flushed directly on the first attempt and
  once at batch end for both retries. The unpatched kernel flushed only
  at batch end, so v9 still incurred one extra direct flush.
- Rechecked both tail cases in KVM. In the writeback case, the first
  folio returned -EBUSY and the second page's PTE was flushed directly.
  In the eight-page batch, the last PTE flush was deferred to batch end.
- Injected -ENOMEM on the third target folio allocation. With the first
  two pages pinned, neither kernel flushed during the call, and both
  returned with the task's flush_required flag set. When the second
  page could migrate, both flushed once at batch end and returned with
  the flag clear.

I have not rerun the bare-metal benchmark with v9.
In a separate 192-vCPU KVM benchmark with a 60 GiB working set, v5
throughput with NUMA balancing enabled changed by -6.6%, -0.1% and
+5.5% across the same three seeds.

The only change to the code Zi reviewed in v8 is that async retries now
keep TTU_BATCH_FLUSH.
Retry report: https://lore.kernel.org/r/sashiko-outbox-257997@kernel.org
v8: https://lore.kernel.org/r/20261208034810.2845727-1-qiuzhiteng@hygon.cn

 mm/migrate.c | 48 +++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 45 insertions(+), 3 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 7841968dd1f528e519d6eeeb4cc45229b06f2777..23646e9fe88b1d6d33476d79be0b4052b8426f45 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1229,9 +1229,47 @@ static void migrate_folio_done(struct folio *src,
 		folio_put(src);
 }
 
+static enum ttu_flags folio_migrate_ttu_flags(struct folio *folio,
+		enum migrate_mode mode,
+		struct list_head *new_folios, int pass)
+{
+	if (mode != MIGRATE_ASYNC)
+		return 0;
+
+	/*
+	 * A folio that is retried in a later pass of the same batch can defer
+	 * its flush to the batch end; only the first pass needs the direct
+	 * flush that keeps the single-page path churn-free.
+	 */
+	if (pass > 0)
+		return TTU_BATCH_FLUSH;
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
@@ -1345,7 +1383,7 @@ static int migrate_folio_unmap(struct folio *src, struct folio *dst,
 		/* Establish migration ptes */
 		VM_BUG_ON_FOLIO(folio_test_anon(src) &&
 			       !folio_test_ksm(src) && !anon_vma, src);
-		try_to_migrate(src, mode == MIGRATE_ASYNC ? TTU_BATCH_FLUSH : 0);
+		try_to_migrate(src, ttu);
 		old_folio_state |= FOLIO_WAS_MAPPED;
 	}
 
@@ -1858,6 +1896,7 @@ static int migrate_pages_batch(struct list_head *from,
 	LIST_HEAD(unmap_folios);
 	LIST_HEAD(dst_folios);
 	bool nosplit = (reason == MR_NUMA_MISPLACED);
+	enum ttu_flags ttu;
 
 	VM_WARN_ON_ONCE(mode != MIGRATE_ASYNC &&
 			!list_empty(from) && !list_is_singular(from));
@@ -2020,7 +2059,10 @@ static int migrate_pages_batch(struct list_head *from,
 
 			cond_resched_tasks_rcu_qs();
 
-			rc = migrate_folio_unmap(folio, dst, mode, ret_folios);
+			ttu = folio_migrate_ttu_flags(folio, mode,
+						      &new_folios, pass);
+			rc = migrate_folio_unmap(folio, dst, mode, ttu,
+						 ret_folios);
 			/*
 			 * The rules are:
 			 *	0: folio will be put on unmap_folios list,

base-commit: 23762a6174f7c187362a51e959693a73970c43b3

