Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089975;
	b=OwsLzevhe1+coEAXsw3jljJb7H+ZU2/5zPV5qzpdL8+240zKaiGNMYpoVQeW2bb3Hpf6
	 qVL6dil0YK7oNzaQRO+d9d3qfe6olgHX8E4cHwckIVvzJmdOncKA0knmaYArItj8wkrZl
	 V0XVLHl6D0JoQpv1PenT8mp+RSzH4QXO+0UKbaZ9j0mkrRzGOqIrga58WNnUAjjDX/JMV
	 punzLRkm92xMxcahw+vRnQqSIrBFUwdt+88RRMN/yLvVdbRYwidQoqcfHqbQxCOm1GotN
	 g+dj3/tLtdA3Ky4xgRslm4CzZbofxhdZtWgbqXbUZRQ4phhWcaotm4PeUtEurAj0oIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFSJmlXeq4fxEfPXCfDnDBhQ3CS7u6SEMxRzKRC9znU=;
	b=nlW4N+mjoeVuYqcqVBj3123hRNLVOiB7woTz3+081qMQu8cv93Cl6rMinuRNYhR7bMXe
	 o1AXLwWVlpKyKz7nR+Mc3IFldyltwlRhtNtkXQY5FqJ5p7Prr0xKdMuSGGolGR47/sVH2
	 /egPNv9KzM241ocGlevwLeKHf8b3vtTZwyBlClSGL58kBQvvv9laTrUAVmYhge6XoIWSv
	 Y8CUMpzMLMMiMax6X/RfNCNOCqt2Y+9m3hfUSlN2JB/0PZKPXrKA9I3/ghiMN/eiST8c3
	 LiKgNup2DMISgDv1/OQfu6F9LOXnTJwgAjCACXqBBv3iTYfmAtvxwWUTi6TKWxcv3ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxB7MtX7;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B73606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxB7MtX7
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so55970765e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089973; x=1796694773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFSJmlXeq4fxEfPXCfDnDBhQ3CS7u6SEMxRzKRC9znU=;
        b=zxB7MtX7AtRpyORrfbiyhXx89vaHRGNdXCP690V9o01oQbuHGdzWVK4XO/w3nW6/EQ
         fpdIOgn02XnmqOEnQD437Kn3Xl5WnAAV/xrHXQewIb7GPWNytSsaBl2uXIDQT5C2ObeN
         4am1MUtUcZUFR5WdTqmAyW9S7SHjMu2VsmPVLcpWnzXIBns+LI7+TtWmAduZQSyduXVk
         S5aN037ezuB78H6a4r7vMJhbK4nC+Vud/BvaF+HVKnA3EFKXowbymSn1FKbUdILIWFbW
         1l7u0xz0OHlyJo7ysRLoTJEOK/UiJL1Jn2O6LjWCQAALip+QYcg3kBgU1dnLKOhl6D0k
         bHuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089973; x=1796694773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFSJmlXeq4fxEfPXCfDnDBhQ3CS7u6SEMxRzKRC9znU=;
        b=f3CPi9Ozmri2pVNkrrxthnh5iKMzxm1somL+lQhEymgldCswdBV9ejakQa7N0tTAow
         quEK1A5d2xBOm3bg1b510WPLERY02vKe1HMkMUnuNNbzKXViLjfx5f4Cl3+yeHg2aReF
         Y16VNDm8ZpiijSZsIZ6QndvylpyV7hDSQhzKavCQ6Dye7WEDBbn924KPxWWZSYMt5QBO
         h1uaNqcqUZFXobOgoWAio/gSXkDCB62oQ0pIsuV4gmCGM7jxj3pYc+BPyp/NumMkyDmq
         hm3r11Yw6S/F+McMl4mhdwwVA2iNRP+ZKslykVY9GY33uxWIMOattWqkYPSxOgNisM3F
         dRWg==
X-Forwarded-Encrypted: i=1; AL+hErGQIbi+qHbrOa7veChuFs4aTbJfmaJgnDSsOmvauHLtXLLJQLHp4QswgeDrtA9mkAYDo+lEfoqaAT91WWs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Vn6PXic9/BHjrBYUsrhCNK0NmpyNDtZYbPVHG0DTc39PGNJkd
	k1+EkP9smz3HJ3laCVwmB+b9JQKFnqI9M/Wi0Bd4mITykLh9dvMksr59
X-Gm-Gg: AZFdTZeqM2k8nro++ok4/Buzk0fOxf3BL9CvXvjfHSHGXUNdURVB9Xa8regnBBm/CB1
	QTFh4HM0/ucIwc05blMnH5LSNWwLMFbgedS34flWXQ3Noxd9j6/AcY78MCsxaz1uaRexO7jJM2l
	XORN/NsRx3AyN6RPopnfD48AoCzM4KJVZ2dEz3JCFheovOlAXbmn77ZiTOKvGaqMfVyl+kDd+S9
	jDXVZilFJo5YbOccESG6Tpez4Vq/8oi0T02NdGqiE0fowCHXvimYz6yDoVphFAWXIPb8xu8Ugbf
	GOMXTEUzWYni2HdqzF0Mko6qF+pPH8IMtR5NnI7MALBYX6ux+u17a/m3c3TAFimF3kgCWQn2oNx
	DBK6S0c57rkKJs0YNeDNk6X/pRjrejqVRjzcDH/cvI1nOKb/1MuE5PfbEI8FaDr16nEV8N1xudB
	RwDi/SxcCfTD1R+MWTdERr/dmFCIwb2siGY3ORaur03ucV1bo8qT1dXu7OY2Dzc0xTmQJQ0eoLl
	64nL9UuzDEA/ogVjfj/tNqX2C8jYK/vzfYAhJfWxMJmLjfWJ6U4GelIUQBrLJQC0it9ZfiLmY5D
	nCkCiaov/O5EopXksqKu2N10UgrUMUOGkYAdcQ==
X-Received: by 2002:a05:600c:3b1a:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bb8881d4damr752090335e9.28.1796089973099;
        Mon, 30 Nov 2026 17:52:53 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:52 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 05/43] mm: Avoid split pmd ptl if pmd level is run-time folded
Date: Tue,  1 Dec 2026 01:51:37 +0000
Message-ID: <20261201015240.1017259-6-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

If there are only two levels of translation, the first level (pgd) may
not be an entire page and so may not have a ptdesc backing it (this can
be the case on arm64, depending on VA size and page size). Even if it
does have a ptdesc, pagetable_pmd_ctor() is not called for it, since it
is a pgd and not a pmd table, so the per-ptdesc ptl fields are not
initialised.

So far this has been fine: the arch knows at compile time whether the
pmd level is folded and, if so, does not select
CONFIG_ARCH_ENABLE_SPLIT_PMD_PTLOCK. With boot-time page size selection
the number of levels is not known at compile time, so the choice has to
be made at boot.

When CONFIG_ARCH_ENABLE_SPLIT_PMD_PTLOCK is selected, make
pmd_lockptr() return mm->page_table_lock if mm_pmd_folded() is true, and
have pmd_huge_pte() use mm->pmd_huge_pte in that case. Add
CONFIG_ARCH_RUNTIME_PMD_FOLD for arches that fold at run time, and
CONFIG_MM_PMD_HUGE_PTE to describe when mm_struct needs the pmd_huge_pte
member (THP without split pmd ptlocks, or with run-time pmd folding).

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 78715f47a6259f419370cf8089bd79361516be26)
---
 include/linux/mm.h       | 17 ++++++++++++++++-
 include/linux/mm_types.h |  2 +-
 kernel/fork.c            |  4 ++--
 mm/Kconfig               |  8 ++++++++
 4 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 040cff64381b..14a35440c806 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -4208,6 +4208,8 @@ static inline struct ptdesc *pmd_ptdesc(pmd_t *pmd)
 
 static inline spinlock_t *pmd_lockptr(struct mm_struct *mm, pmd_t *pmd)
 {
+	if (mm_pmd_folded(mm))
+		return &mm->page_table_lock;
 	return ptlock_ptr(pmd_ptdesc(pmd));
 }
 
@@ -4219,7 +4221,20 @@ static inline bool pmd_ptlock_init(struct ptdesc *ptdesc)
 	return ptlock_init(ptdesc);
 }
 
-#define pmd_huge_pte(mm, pmd) (pmd_ptdesc(pmd)->pmd_huge_pte)
+static inline pgtable_t *__pmd_huge_pte(struct mm_struct *mm, pmd_t *pmd)
+{
+#ifdef CONFIG_TRANSPARENT_HUGEPAGE
+#ifdef CONFIG_ARCH_RUNTIME_PMD_FOLD
+	if (mm_pmd_folded(mm))
+		return &mm->pmd_huge_pte;
+#endif
+	return &pmd_ptdesc(pmd)->pmd_huge_pte;
+#else
+	return NULL;
+#endif
+}
+
+#define pmd_huge_pte(mm, pmd) (*__pmd_huge_pte(mm, pmd))
 
 #else
 
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 1ed35d258d2e..ed9277798631 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1382,7 +1382,7 @@ struct mm_struct {
 #ifdef CONFIG_MMU_NOTIFIER
 		struct mmu_notifier_subscriptions *notifier_subscriptions;
 #endif
-#if defined(CONFIG_TRANSPARENT_HUGEPAGE) && !defined(CONFIG_SPLIT_PMD_PTLOCKS)
+#ifdef CONFIG_MM_PMD_HUGE_PTE
 		pgtable_t pmd_huge_pte; /* protected by page_table_lock */
 #endif
 #ifdef CONFIG_NUMA_BALANCING
diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb..5a0db5a89615 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -647,7 +647,7 @@ static void check_mm(struct mm_struct *mm)
 		pr_alert("BUG: non-zero pgtables_bytes on freeing mm: %ld\n",
 				mm_pgtables_bytes(mm));
 
-#if defined(CONFIG_TRANSPARENT_HUGEPAGE) && !defined(CONFIG_SPLIT_PMD_PTLOCKS)
+#ifdef CONFIG_MM_PMD_HUGE_PTE
 	VM_BUG_ON_MM(mm->pmd_huge_pte, mm);
 #endif
 }
@@ -1110,7 +1110,7 @@ static struct mm_struct *mm_init(struct mm_struct *mm, struct task_struct *p)
 	RCU_INIT_POINTER(mm->exe_file, NULL);
 	mmu_notifier_subscriptions_init(mm);
 	init_tlb_flush_pending(mm);
-#if defined(CONFIG_TRANSPARENT_HUGEPAGE) && !defined(CONFIG_SPLIT_PMD_PTLOCKS)
+#ifdef CONFIG_MM_PMD_HUGE_PTE
 	mm->pmd_huge_pte = NULL;
 #endif
 	mm_init_uprobes_state(mm);
diff --git a/mm/Kconfig b/mm/Kconfig
index afff1b25b543..f0868970b367 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -611,10 +611,18 @@ config SPLIT_PTE_PTLOCKS
 config ARCH_ENABLE_SPLIT_PMD_PTLOCK
 	bool
 
+config ARCH_RUNTIME_PMD_FOLD
+	bool
+
 config SPLIT_PMD_PTLOCKS
 	def_bool y
 	depends on SPLIT_PTE_PTLOCKS && ARCH_ENABLE_SPLIT_PMD_PTLOCK
 
+config MM_PMD_HUGE_PTE
+	def_bool y
+	depends on TRANSPARENT_HUGEPAGE
+	depends on !SPLIT_PMD_PTLOCKS || ARCH_RUNTIME_PMD_FOLD
+
 #
 # support for memory balloon
 config BALLOON
