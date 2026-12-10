Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869695;
	b=Ht+HSjSaiPz+6zJL2bBQ0zLTr6hCg6K85I/DOC91wlbpbHb74qN7mVTIiJ5OKH3Vqj6C
	 UamoGBPJZ3OBydSl1aoPwIZA/GjkgMDHq5soij6nyBpsnKKZxX7xRHjghzZfJKyonGDS2
	 vbqaq6AIHPEzy9fyZbJRkJRIUeh0YiEZERK0YBHdzMS7i4h4ovNfYMTN+5VzIYoknVJB9
	 MjfJn+YfyKGmTH98Y6OteZWjJD/caTmzNZmSAC+A2/aBtNmucMuC0KB+5sUp4PFud04h0
	 3jRuGElBbAR9qURbWl597D2S5j/5R7pvuD33JLdz2EMDIPJ5EToIOC7Yev15T7izzUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HElf6uaHt6iTjYRjOHm5nueQULEPM8t+lb9VCpb9LDs=;
	b=JGUp3o3JSMG79O1Z3QU6LYrG4/wzDS05CUIDmUaBCjWT8xCmITMnaVQZXkX1gOR68Y2r
	 vjUQT2bLtIrb33WMZn/MnJE1anzsA7nlam1cRJ16QIcFacd+ZiQYd5RFPA1liJkSdNSJO
	 t2L/W0Jtljh8bAwgyrxTaIUVuGbkI/LxyBvVPci9uam9CFoktfK1QGgVnDtPzdYzRZlpn
	 9GXylcskS0dIqShw6sHAJqb+cbdxyVj4Zc7/BfpULQLklRa/48WS68/tf1/3OJAw0+sek
	 ATKjxmxWEMHv3mvcW9rE9fnb5UaQS44JQ3WTt7gw8MTk51d4+d7RmbY3sUq7vMIrUOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=vRnt3Q2I;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53D3606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D53D3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=vRnt3Q2I
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e31e33b00so15094181cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869694; x=1797474494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HElf6uaHt6iTjYRjOHm5nueQULEPM8t+lb9VCpb9LDs=;
        b=vRnt3Q2Ij2xOVIiclIBcwUscu9RdjnQl3jwQ9CtPMsUpL2tag50E7aai/W7ese6O8N
         Z/FxxBjU88WYGma4zkG3lAwqS8hWNDJs/iGNUGZly1WxfNuWEk/SCuomJSYLoAITvQJ4
         BbksXjxIwP/+c5dsWF4dHWQ/7M6hyRdLgjy8UjWcT766RhsVSpCUeftBfok0YXWrMgAE
         84oIisKZF6JeefI8kn0A1Sqjhok0n/+m8+6jvhLrM5sGtYzaiXla++TrWrcm+lcJfDLX
         N89+oUv29JTlLNS8JspVCOzYSDn+E/LBzsAm9shIYaDGJqChNMAMPKYVhx7QoWUnxiwA
         U5dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869694; x=1797474494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HElf6uaHt6iTjYRjOHm5nueQULEPM8t+lb9VCpb9LDs=;
        b=NHZcTR8Q8Z26NxCzibjxwunTpU76fx0dKrqgL7GwNbVmXYRjNjtUFnuXTvv3aEWkX1
         BHirOvljDzAkluQuWN/J2B6/82hABBRw+L6uWJNYD+deLwvAxO3UUWZSlUdE4mDoKDbN
         YmrDOJP57s7l8BFuapasgR7lMijoU0k/ZiexQLTmY60oZ72dDir+sPeUNpr83ZdDa/wZ
         MskFyh3EAdjMivIqRZhfx7aEzAiVsl3VXdDRjQnuJNIKabLi94dWVL0MHAcpGuWpeIxM
         iEGeuDLs7gOjMCucSIx2H/cVD2/1PiBGbcp16NkIaJnEgVyWS7sK/TMouQrYYzN1sRa7
         Myyg==
X-Gm-Message-State: APuU4Z+MiPY1xBnRQfIDkjX9FZ9UF7u/Eg5sM0jjjCycSSNeNfHsUw5O
	LgUUlQWCuJC/uVGHfp9jXFSJox4Lkfake7XwpUeQgNWMOOrR/nPiOX4qfQnEaxkuHpU=
X-Gm-Gg: AZFdTZcfKCMZ0XSiDSihphYEfV6U8m4ac/YmrAs+651a7CtRq0L4fBCSy0i2xCtOs+f
	BmhBbqphXYxK+elbnfTBabZppdnQuMzUh6j8dqGWhkjT089g7JMMza03uQQT6jnBV5baG/SgrU+
	H5YFnc7ebhe4mo4pyN1UF4moXcW3koIX/Kg1mBBUsyME+1pa/J+4bk7qrqND5xTMxwVh8xy0leF
	Jg0BWtkxhhSigsApsuJ4+F8zPr5AwEEsTuqKrfCm5jEuJ2iTvlMjkur6mIzSZWhlsaxZvMgKuCp
	u+e82L60JuTonmLBn3PAZlSiBZuMZ3LofQdmbYmpDhq63pqFXRA9dxVr/JfNEA7INzDBxwrJv7h
	Zh9YI2Kne0SEivcq01L51hzkG93KJHoPKZWUHa+ezUf3ZSStb9SqortlJYezG5+LL2RugQNxuBz
	M7s53Q4/x4o3RL4ZgTgRBZqWsqJg3CIPMZXc+hrW65neKOt30Y2lqLvMVnO1ehHP23kSkZQKLsT
	CsqkGahCbtY6t2qc6YIQSDdoSRAVbJiyqkNa0oEhJ9fkf/r6xohvyqwy8ZSS+ztZUyyl0DDBPtm
	iIZw+SZuZZRDzUsI+2R3iiWIzKP6adfVqGPyma65+J+7JYwSdciFTcbC5SSlN9jzUHwiBpKun0D
	AUpn35hJ4mF7I+3h7qBqxY5ENjmhm
X-Received: by 2002:a05:622a:c14:b0:536:6902:daea with SMTP id d75a77b69052e-55e7da4300emr73691721cf.23.1796869693617;
        Wed, 09 Dec 2026 18:28:13 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:13 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com,
	stable@vger.kernel.org
Subject: [PATCH v6 1/8] mm: support promotion-only NUMA hinting scans
Date: Wed,  9 Dec 2026 21:27:58 -0500
Message-ID: <20261210022805.3519876-2-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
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

folio_can_map_prot_numa() derives folio eligibility from the global
balancing mode. The mode (normal, tiering, or combined) describes
which balancing mechanisms are enabled (placement vs promotion).

The global setting itself cannot describe the intent of an individual
protection walk because normal-mode tempers its scanning activity based
on a number of heuristics (read-only VMAs, activeness of VMA, etc).

In tiering or combined mode, applying these normal-mode optimizations
to an entire VMA is incorrect and breaks tiering.

 - Opting VMAs out of scanning because they became inactive obviously
   breaks tiering - because the intent is to identify when a VMA
   becomes active. Applying it in tiering modes causes VMAs to become
   permanently stranded on lower tiers.

 - Opting Read-only file VMAs out of scanning is just incorrect for
   tiering modes because its intent is to prevent bouncing between
   sockets (east-west), while tiering controls tier migration
   (north-south).  The result is hot read-only files can overload
   lower tier bandwidth.

Add MM_CP_PROT_NUMA_PROMO_ONLY and let task_numa_work() select the type
of walk from a single read of the balancing mode. Build the
change-protection flags there and pass them unchanged through
change_prot_numa() so its PTE/PMD paths use the same decision.

Have folio_can_map_prot_numa() derive the single-threaded private state at
the point of use instead of adding another precomputed boolean to the
protection-walk interface. This keeps the interface focused on scan intent
and avoids plumbing VMA-derived state beside cp_flags.

The tradeoff for the cleaner interface is an atomic mm_users read for each
folio, rather than once per PTE range. Check the promotion-only top-tier
exclusion bit first as a mild optimization.

The scan-intent interface is required by the following memory-tiering
fixes and must accompany them when backported.

Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
Cc: stable@vger.kernel.org
Suggested-by: David Hildenbrand <david@kernel.org>
Link: https://lore.kernel.org/r/4d2853c9-edf4-4685-b186-7214ed6abd84@kernel.org
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm.h  |  6 ++++--
 kernel/sched/fair.c |  9 ++++++++-
 mm/huge_memory.c    |  3 +--
 mm/internal.h       |  4 ++--
 mm/mempolicy.c      | 26 ++++++++++++--------------
 mm/mprotect.c       |  7 +------
 6 files changed, 28 insertions(+), 27 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 94fe03e968d6..c0cc78a24a13 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3685,6 +3685,8 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen);
 #define  MM_CP_UFFD_RWP_RESOLVE            (1UL << 5) /* resolve rwp */
 #define  MM_CP_UFFD_RWP_ALL                (MM_CP_UFFD_RWP | \
 					    MM_CP_UFFD_RWP_RESOLVE)
+/* Whether a MM_CP_PROT_NUMA change is for promotion only */
+#define  MM_CP_PROT_NUMA_PROMO_ONLY        (1UL << 6)
 
 bool can_change_pte_writable(struct vm_area_struct *vma, unsigned long addr,
 			     pte_t pte);
@@ -5060,8 +5062,8 @@ static inline void vma_set_page_prot(struct vm_area_struct *vma)
 void vma_set_file(struct vm_area_struct *vma, struct file *file);
 
 #ifdef CONFIG_NUMA_BALANCING
-unsigned long change_prot_numa(struct vm_area_struct *vma,
-			unsigned long start, unsigned long end);
+unsigned long change_prot_numa(struct vm_area_struct *vma, unsigned long start,
+		unsigned long end, unsigned long cp_flags);
 #endif
 
 struct vm_area_struct *find_extend_vma_locked(struct mm_struct *,
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 8a55571b9719..a980bf796481 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4279,11 +4279,14 @@ static bool vma_is_accessed(struct mm_struct *mm, struct vm_area_struct *vma)
  */
 static void task_numa_work(struct callback_head *work)
 {
+	const unsigned int numab_mode = READ_ONCE(sysctl_numa_balancing_mode);
+	const bool balancing = numab_mode & NUMA_BALANCING_NORMAL;
 	unsigned long migrate, next_scan, now = jiffies;
 	struct task_struct *p = current;
 	struct mm_struct *mm = p->mm;
 	u64 runtime = p->se.sum_exec_runtime;
 	struct vm_area_struct *vma;
+	unsigned long cp_flags = MM_CP_PROT_NUMA;
 	unsigned long start, end;
 	unsigned long nr_pte_updates = 0;
 	long pages, virtpages;
@@ -4291,6 +4294,9 @@ static void task_numa_work(struct callback_head *work)
 	bool vma_pids_skipped;
 	bool vma_pids_forced = false;
 
+	if (!balancing)
+		cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
+
 	WARN_ON_ONCE(p != container_of(work, struct task_struct, numa_work));
 
 	work->next = work;
@@ -4467,7 +4473,8 @@ static void task_numa_work(struct callback_head *work)
 			start = max(start, vma->vm_start);
 			end = ALIGN(start + (pages << PAGE_SHIFT), HPAGE_SIZE);
 			end = min(end, vma->vm_end);
-			nr_pte_updates = change_prot_numa(vma, start, end);
+			nr_pte_updates = change_prot_numa(vma, start, end,
+							  cp_flags);
 
 			/*
 			 * Try to scan sysctl_numa_balancing_size worth of
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 15acb509d3e4..4cf4a7bd2bbb 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2781,8 +2781,7 @@ int change_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 		if (is_huge_zero_pmd(*pmd))
 			goto unlock;
 
-		if (!folio_can_map_prot_numa(pmd_folio(*pmd), vma,
-					     vma_is_single_threaded_private(vma)))
+		if (!folio_can_map_prot_numa(pmd_folio(*pmd), vma, cp_flags))
 			goto unlock;
 	}
 	/*
diff --git a/mm/internal.h b/mm/internal.h
index 8942e57744a9..41623ddca0db 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1271,11 +1271,11 @@ static inline bool vma_is_single_threaded_private(struct vm_area_struct *vma)
 
 #ifdef CONFIG_NUMA_BALANCING
 bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
-		bool is_private_single_threaded);
+		unsigned long cp_flags);
 
 #else
 static inline bool folio_can_map_prot_numa(struct folio *folio,
-		struct vm_area_struct *vma, bool is_private_single_threaded)
+		struct vm_area_struct *vma, unsigned long cp_flags)
 {
 	return false;
 }
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 03974f08d3ae..0f1e49c6c1cd 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -849,7 +849,7 @@ static int queue_folios_hugetlb(pte_t *pte, unsigned long hmask,
  * folio_can_map_prot_numa() - check whether the folio can map prot numa
  * @folio: The folio whose mapping considered for being made NUMA hintable
  * @vma: The VMA that the folio belongs to.
- * @is_private_single_threaded: Is this a single-threaded private VMA or not
+ * @cp_flags: Flags describing the protection change
  *
  * This function checks to see if the folio actually indicates that
  * we need to make the mapping one which causes a NUMA hinting fault,
@@ -859,7 +859,7 @@ static int queue_folios_hugetlb(pte_t *pte, unsigned long hmask,
  * Return: True if the mapping of the folio needs to be changed, false otherwise.
  */
 bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
-		bool is_private_single_threaded)
+		unsigned long cp_flags)
 {
 	int nid;
 
@@ -882,20 +882,16 @@ bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
 	if (folio_is_file_lru(folio) && folio_test_dirty(folio))
 		return false;
 
-	/*
-	 * Don't mess with PTEs if folio is already on the node
-	 * a single-threaded process is running on.
-	 */
 	nid = folio_nid(folio);
-	if (is_private_single_threaded && (nid == numa_node_id()))
+	/* Promotion-only scans do not mark top-tier folios. */
+	if ((cp_flags & MM_CP_PROT_NUMA_PROMO_ONLY) && node_is_toptier(nid))
 		return false;
 
 	/*
-	 * Skip scanning top tier node if normal numa
-	 * balancing is disabled
+	 * Don't mess with PTEs if folio is already on the node
+	 * a single-threaded process is running on.
 	 */
-	if (!(sysctl_numa_balancing_mode & NUMA_BALANCING_NORMAL) &&
-	    node_is_toptier(nid))
+	if (vma_is_single_threaded_private(vma) && nid == numa_node_id())
 		return false;
 
 	if (folio_use_access_time(folio))
@@ -909,19 +905,21 @@ bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
  * These are later cleared by a NUMA hinting fault. Depending on these
  * faults, pages may be migrated for better NUMA placement.
  *
+ * @cp_flags carries the NUMA scan policy through the protection walk.
+ *
  * This is assuming that NUMA faults are handled using PROT_NONE. If
  * an architecture makes a different choice, it will need further
  * changes to the core.
  */
-unsigned long change_prot_numa(struct vm_area_struct *vma,
-			unsigned long addr, unsigned long end)
+unsigned long change_prot_numa(struct vm_area_struct *vma, unsigned long addr,
+		unsigned long end, unsigned long cp_flags)
 {
 	struct mmu_gather tlb;
 	long nr_updated;
 
 	tlb_gather_mmu(&tlb, vma->vm_mm);
 
-	nr_updated = change_protection(&tlb, vma, addr, end, MM_CP_PROT_NUMA);
+	nr_updated = change_protection(&tlb, vma, addr, end, cp_flags);
 	if (nr_updated > 0) {
 		count_vm_numa_events(NUMA_PTE_UPDATES, nr_updated);
 		count_memcg_events_mm(vma->vm_mm, NUMA_PTE_UPDATES, nr_updated);
diff --git a/mm/mprotect.c b/mm/mprotect.c
index 0c25c15aabb3..2bc2f5608114 100644
--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -330,7 +330,6 @@ static long change_pte_range(struct mmu_gather *tlb,
 	pte_t *pte, oldpte;
 	spinlock_t *ptl;
 	long pages = 0;
-	bool is_private_single_threaded;
 	bool prot_numa = cp_flags & MM_CP_PROT_NUMA;
 	bool uffd_rwp = cp_flags & MM_CP_UFFD_RWP;
 	bool uffd_wp = cp_flags & MM_CP_UFFD_WP;
@@ -341,9 +340,6 @@ static long change_pte_range(struct mmu_gather *tlb,
 	if (!pte)
 		return -EAGAIN;
 
-	if (prot_numa)
-		is_private_single_threaded = vma_is_single_threaded_private(vma);
-
 	flush_tlb_batched_pending(vma->vm_mm);
 	lazy_mmu_mode_enable();
 	do {
@@ -378,8 +374,7 @@ static long change_pte_range(struct mmu_gather *tlb,
 			 * must set protnone regardless of NUMA placement.
 			 */
 			if (prot_numa &&
-			    !folio_can_map_prot_numa(folio, vma,
-						is_private_single_threaded)) {
+			    !folio_can_map_prot_numa(folio, vma, cp_flags)) {
 
 				/* determine batch to skip */
 				nr_ptes = mprotect_folio_pte_batch(folio,
-- 
2.56.1

