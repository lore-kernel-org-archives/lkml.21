Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798871084;
	b=Frs4QU/tdwmfZ39EmMOph4D/ENk0/ay/Ib3h2NaGk+uz6zOBEpEgTWJtS8+0p1U17dNK
	 pf4VK/x86QMgbO52VHNkuWCzMf6CPjY8BwnVh8hWOHLo5y0tq7lkHXNxKvK2+iJN6qPWs
	 SGkkwkV24H03oC0s2i/TQwsZ0Md4czFZSfbyR1tSAWKOfwiyy+9GCaiaga5iWhqASdLcQ
	 DnKcKfHHsc0e1+1wmHtqfkyGCChrib++nZ1o0QDkFppq6lUyCWT0m+zdJQJ7dlMO3mdV/
	 RY1FhUvv+1DQb9nyGDn6Pel5M1rzTUNfVZp/WlrE5drcrWqV+IAoRZsF3tla2gcZbtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871084;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WYWq1hvip2H4YYEgi+PCvkpln0u/TCKuybmkh7b4b5k=;
	b=fLCCme3MEp/o7S75eUS4BCQvynCVoK9xglf3iBkCSWPSa7kKqZCwY3Ehb8XkSmVxcuKF
	 idGnI2ISz7hMniiOMJipdnnR4byFJ/JSsAMEcsYM50zUkBLGET0Y0879QHRcwKMmJgTTz
	 5QepKC6gGVyB5AZtvLv1GUGY+3rX4OFSzfv3HxblFGtj71K5sn5BiZxCv+MNwLr/+Rtvi
	 aa9cnlQL/eAN7I1wvc3u4d7IatMKJa2KAu0C65xLLczLqbWoQn8MbuthTBcltgduHHc51
	 HnrWI3ociV6EjzNqhm0frzh8rbc8tOS4/epmUw5bZ4sZ+luDHaFtHFf2P5mDL1tNfZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XO7WsZMz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AA7606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 06:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XO7WsZMz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798871083;
	b=RN50Rz6SojyUKgalurA5+orVkgiLwFqtH270TY96VJzdJLjMh/0KfzBjl9pU/BorwiL7
	 eHXvDqRroHWnF8lQSTkpmHN9D37q0LwMLtYtQDKJMG/BXMMl4y73AtxxemtUtWG+TDvCS
	 kVvk7AzbCXlpVW/h9U9TxKVBhRnW91eOPeFJ+jZUSxPAWc9T7qaed4fMhU8WrteuXvV5o
	 vb0hsp+ggot7H4p0qHLmRtvlDSiyQ9u5VtAdG4efa7GOWG2I4stb4fAmIZHX8cuzniuqL
	 Y2gjO7Xw5frhJsIPXhhRVOzNICAbjWwMZu5nu7gFoeEx76hrVYR3fsiDp68ZVHIPPog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798871083;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=WYWq1hvip2H4YYEgi+PCvkpln0u/TCKuybmkh7b4b5k=;
	b=FHkw7sXkTyBwImVzZfYP1yPSrGasD7WA7cP+VBnOGloaqoO+1PUcjPo2TWhVSuUCoOBU
	 yiH16t/bbvzfTvMKP2TzU5rSf5DHHnnZ41cP4Ukx1hFQ8HYurKzzPpipvPL7apj1az3zj
	 m/HbADHy0CvbO9VSYX/VUb9b6jtavjFWj4ID0PcT+QYlC1LC1oDre7titrgoNGNICIqEw
	 aUlg850BAdNYhQobk2XbjUh1riWu8YJsWFe1ImPaeF7NAMs49qzAnICAD75T2yTttwDIg
	 6FPbg2JDXCP+E6DHdaofcQGM90pwdUYJCLkEgPues4MmJrN+XR3I+jRmH4UVo9iBatw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03C101F000C4;
	Sat,  2 Jan 2027 06:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871083;
	bh=WYWq1hvip2H4YYEgi+PCvkpln0u/TCKuybmkh7b4b5k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XO7WsZMzMll5S3OHIsn52d6pRFVzY2SxrtmoJ4/5i8XxDOY9h+fKSRCMGYO67p/q6
	 LnwJiREdjylbPe2UVJno5R5aoQy0ld6DDc6R5eWJe626/BGAb5gJU2M8VzWpWjxuQ+
	 42kc6/7W1V8hpL7rcz4gtjT8aqIuaEgn7HfSkeU6X4ToA2/Ens4L26vEc1bSr4ITB6
	 yFp+UBGH0gLqbaAh5C6hB8LvsJPteHO8oMQ6OPM5GZPZhO46vWnOIVtZwXmNSewFpa
	 pMhy6x5ro6SIBUWatYF02+ZNc1t+7y5pn/wH/x72b9b4rT1o/BDLyZ8Gp7XadWdYo2
	 JmeYXZtOpZpPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87A9459499;
	Sat,  2 Jan 2027 06:24:42 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 00:24:42 -0600
Subject: [PATCH] x86/mm/tlb: skip tlb_gen atomic inc for stabilized global
 ASIDs
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-x86-tlb-invlpgb-skip-tlb-gen-v1-1-a790c3d68786@gmail.com>
X-B4-Tracking: v=1; b=H4sIACqYOGsC/x3MQQqAIBBA0avErBtQI42uEi20JhsKE40IorsnL
 d9f/AcyJaYMffVAooszH6FA1hVMqw2ekOdiUEIZIYXCu9N47g45XHv0DvPG8Q+eAurWSGdVY+1
 MUBYx0cL3vx/G9/0Ah7OXH24AAAA=
To: bp@alien8.de, dave.hansen@linux.intel.com, mingo@redhat.com, 
 Thomas Gleixner <tglx@kernel.org>
Cc: riel@surriel.com, hpa@zytor.com, peterz@infradead.org, 
 linux-kernel@vger.kernel.org, x86@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798871082; l=8149;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=2ZU6R+jpWK+0oxzn1F2onmeXjHKKrOkLoNwkAQWXmnQ=;
 b=4ysIl8NmiPd1cAjqngJrT5hhJXlH7Sj+7DxZqPaK6bgsHqpyHJ0yCh2XBsUyCQ4Tbe04iD2Zz
 y4UDvR0ke1uARoxZtcx2Bfe849gBbztckAFWh0jo6zDkyZv2mRfSuqF
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

From: Fedor Truntsev <ftruncev@gmail.com>

Once a process has been assigned an INVLPGB global ASID and
finish_asid_transition() has confirmed every CPU in mm_cpumask(mm) has
switched to it (clearing mm->context.asid_transition), global_asid is
never revoked until destroy_context() and no CPU ever needs
mm->context.tlb_gen to determine TLB staleness for that mm.

Yet flush_tlb_mm_range() and arch_tlbbatch_add_pending() still execute
inc_mm_tlb_gen(mm) (atomic64_inc_return, LOCK XADD) on every TLB flush,
dirtying mm->context cacheline 0 across CCDs/sockets, while
switch_mm_irqs_off() unconditionally reads next->context.tlb_gen even
when switching to a global-ASID mm.

Eliminate this cross-core coherency traffic for stabilized global ASIDs:

- Upgrade mm_clear_asid_transition() and mm_in_asid_transition() to
  smp_store_release() / smp_load_acquire() so observing !asid_transition
  orders with finish_asid_transition().
- In flush_tlb_mm_range(), when mm_global_asid(mm) &&
  !mm_in_asid_transition(mm), replace inc_mm_tlb_gen(mm) with a
  CPU-local smp_mb() (ordering PTE writes before non-serializing
  INVLPGB without dirtying mm->context) and run broadcast_tlb_flush()
  directly.
- Move atomic64_read(&next->context.tlb_gen) inside the dynamic-ASID
  path of choose_new_asid() and skip the redundant smp_mb() in
  switch_mm_irqs_off() for stabilized global ASIDs (MOV CR3 remains
  core-serializing for membarrier()).
- In arch_tlbbatch_add_pending(), skip inc_mm_tlb_gen(mm) for stabilized
  global ASIDs and skip cpumask_or() when X86_FEATURE_INVLPGB is active
  (arch_tlbbatch_flush() ignores batch->cpumask and uses
  invlpgb_flush_all_nonglobals()); add a matching smp_mb() before
  invlpgb_flush_all_nonglobals() in arch_tlbbatch_flush() so PTE clears
  remain ordered before non-serializing INVLPGB.

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
x86/mm/tlb: skip tlb_gen atomic inc for stabilized global ASIDs
---
 arch/x86/include/asm/tlbflush.h | 12 +++++++----
 arch/x86/mm/tlb.c               | 45 +++++++++++++++++++++++++++++++----------
 2 files changed, 42 insertions(+), 15 deletions(-)

diff --git a/arch/x86/include/asm/tlbflush.h b/arch/x86/include/asm/tlbflush.h
index 70098d448..eee6b3e8c 100644
--- a/arch/x86/include/asm/tlbflush.h
+++ b/arch/x86/include/asm/tlbflush.h
@@ -311,7 +311,8 @@ static inline void mm_assign_global_asid(struct mm_struct *mm, u16 asid)
 
 static inline void mm_clear_asid_transition(struct mm_struct *mm)
 {
-	WRITE_ONCE(mm->context.asid_transition, false);
+	/* Pairs with smp_load_acquire() in mm_in_asid_transition(). */
+	smp_store_release(&mm->context.asid_transition, false);
 }
 
 static inline bool mm_in_asid_transition(struct mm_struct *mm)
@@ -319,7 +320,8 @@ static inline bool mm_in_asid_transition(struct mm_struct *mm)
 	if (!cpu_feature_enabled(X86_FEATURE_INVLPGB))
 		return false;
 
-	return mm && READ_ONCE(mm->context.asid_transition);
+	/* Pairs with smp_store_release() in mm_clear_asid_transition(). */
+	return mm && smp_load_acquire(&mm->context.asid_transition);
 }
 
 extern void mm_free_global_asid(struct mm_struct *mm);
@@ -378,8 +380,10 @@ static inline u64 inc_mm_tlb_gen(struct mm_struct *mm)
 static inline void arch_tlbbatch_add_pending(struct arch_tlbflush_unmap_batch *batch,
 		struct mm_struct *mm, unsigned long start, unsigned long end)
 {
-	inc_mm_tlb_gen(mm);
-	cpumask_or(&batch->cpumask, &batch->cpumask, mm_cpumask(mm));
+	if (!mm_global_asid(mm) || mm_in_asid_transition(mm))
+		inc_mm_tlb_gen(mm);
+	if (!cpu_feature_enabled(X86_FEATURE_INVLPGB))
+		cpumask_or(&batch->cpumask, &batch->cpumask, mm_cpumask(mm));
 	batch->unmapped_pages = true;
 	mmu_notifier_arch_invalidate_secondary_tlbs(mm, 0, -1UL);
 }
diff --git a/arch/x86/mm/tlb.c b/arch/x86/mm/tlb.c
index 53dcab395..b7169c1e8 100644
--- a/arch/x86/mm/tlb.c
+++ b/arch/x86/mm/tlb.c
@@ -222,12 +222,15 @@ struct new_asid {
 	unsigned int need_flush : 1;
 };
 
-static struct new_asid choose_new_asid(struct mm_struct *next, u64 next_tlb_gen)
+static struct new_asid choose_new_asid(struct mm_struct *next,
+				       u64 *next_tlb_gen)
 {
 	struct new_asid ns;
+	u64 tlb_gen;
 	u16 asid;
 
 	if (!cpu_feature_enabled(X86_FEATURE_PCID)) {
+		*next_tlb_gen = atomic64_read(&next->context.tlb_gen);
 		ns.asid = 0;
 		ns.need_flush = 1;
 		return ns;
@@ -247,6 +250,9 @@ static struct new_asid choose_new_asid(struct mm_struct *next, u64 next_tlb_gen)
 		}
 	}
 
+	tlb_gen = atomic64_read(&next->context.tlb_gen);
+	*next_tlb_gen = tlb_gen;
+
 	if (this_cpu_read(cpu_tlbstate.invalidate_other))
 		clear_asid_other();
 
@@ -256,7 +262,7 @@ static struct new_asid choose_new_asid(struct mm_struct *next, u64 next_tlb_gen)
 			continue;
 
 		ns.asid = asid;
-		ns.need_flush = (this_cpu_read(cpu_tlbstate.ctxs[asid].tlb_gen) < next_tlb_gen);
+		ns.need_flush = (this_cpu_read(cpu_tlbstate.ctxs[asid].tlb_gen) < tlb_gen);
 		return ns;
 	}
 
@@ -513,8 +519,8 @@ static void broadcast_tlb_flush(struct flush_tlb_info *info)
 
 	/*
 	 * TLB flushes with INVLPGB are kicked off asynchronously.
-	 * The inc_mm_tlb_gen() guarantees page table updates are done
-	 * before these TLB flushes happen.
+	 * The caller's inc_mm_tlb_gen() or smp_mb() (for stabilized global
+	 * ASIDs) guarantees page table updates are visible before INVLPGB.
 	 */
 	if (info->end == TLB_FLUSH_ALL) {
 		invlpgb_flush_single_pcid_nosync(kern_pcid(asid));
@@ -795,7 +801,7 @@ void switch_mm_irqs_off(struct mm_struct *unused, struct mm_struct *next,
 	unsigned cpu = smp_processor_id();
 	unsigned long new_lam;
 	struct new_asid ns;
-	u64 next_tlb_gen;
+	u64 next_tlb_gen = 0;
 
 
 	/* We don't want flush_tlb_func() to run concurrently with us. */
@@ -867,8 +873,7 @@ void switch_mm_irqs_off(struct mm_struct *unused, struct mm_struct *next,
 
 		/* Check if the current mm is transitioning to a global ASID */
 		if (mm_needs_global_asid(next, prev_asid)) {
-			next_tlb_gen = atomic64_read(&next->context.tlb_gen);
-			ns = choose_new_asid(next, next_tlb_gen);
+			ns = choose_new_asid(next, &next_tlb_gen);
 			goto reload_tlb;
 		}
 
@@ -940,12 +945,11 @@ void switch_mm_irqs_off(struct mm_struct *unused, struct mm_struct *next,
 		 */
 		if (next != &init_mm && !cpumask_test_cpu(cpu, mm_cpumask(next)))
 			cpumask_set_cpu(cpu, mm_cpumask(next));
-		else
+		else if (!mm_global_asid(next) || mm_in_asid_transition(next))
+			/* Pairs with inc_mm_tlb_gen() in flush_tlb_mm_range(). */
 			smp_mb();
 
-		next_tlb_gen = atomic64_read(&next->context.tlb_gen);
-
-		ns = choose_new_asid(next, next_tlb_gen);
+		ns = choose_new_asid(next, &next_tlb_gen);
 	}
 
 reload_tlb:
@@ -1413,6 +1417,20 @@ void flush_tlb_mm_range(struct mm_struct *mm, unsigned long start,
 	int cpu = get_cpu();
 	u64 new_tlb_gen;
 
+	if (mm_global_asid(mm) && !mm_in_asid_transition(mm)) {
+		/*
+		 * Order PTE updates before non-serializing INVLPGB locally
+		 * without dirtying mm->context.tlb_gen across CPUs.
+		 */
+		smp_mb();
+		init_flush_tlb_info(&info, mm, start, end, stride_shift,
+				    freed_tables, TLB_GENERATION_INVALID);
+		broadcast_tlb_flush(&info);
+		put_cpu();
+		mmu_notifier_arch_invalidate_secondary_tlbs(mm, start, end);
+		return;
+	}
+
 	/* This is also a barrier that synchronizes with switch_mm(). */
 	new_tlb_gen = inc_mm_tlb_gen(mm);
 
@@ -1699,6 +1717,11 @@ void arch_tlbbatch_flush(struct arch_tlbflush_unmap_batch *batch)
 	 * flush_tlb_func_local() directly in this case.
 	 */
 	if (cpu_feature_enabled(X86_FEATURE_INVLPGB) && batch->unmapped_pages) {
+		/*
+		 * Order PTE updates before non-serializing INVLPGB when
+		 * inc_mm_tlb_gen() was skipped for stabilized global ASIDs.
+		 */
+		smp_mb();
 		invlpgb_flush_all_nonglobals();
 		batch->unmapped_pages = false;
 	} else if (cpumask_any_but(&batch->cpumask, cpu) < nr_cpu_ids) {

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-x86-tlb-invlpgb-skip-tlb-gen-6571ba23aade

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>


