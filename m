Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509863;
	b=mtlt74Y6S0outMATkbZJZFqGonx4Rl587HyUArVLFKyaqTAtfZEFfo6rRo9KQwtVopCd
	 Y4cQAWlpp+XZ2cImh1xRGrc2EmnoF7fOz7u5UwEIVColLYREMiy/kVWExsMW0Jak9bnwS
	 Avn2DQ1u2YXyApHJo8E2BGZTU0bj/VtMU0Z6FYK3kFzuMwBKteNFNtK/WQdhdyyh3yw7R
	 eABLGI7Ao6ij1C+JgQ7jZxLNilRZ3neGAC+lg9IJ0XvF8XvomeEBDod6zYcXuA9juGlRo
	 q8zp/lQYjiVakJpdpnbt6M5K7T29htUgztdGXAjjjU4L7Mp3pF0YnrfaKhFYoeXy3gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=aURJUWcxBcYMgMqHiBjVoi1R6LuykJ7CqumR2qcVmoU=;
	b=X46my20OwgS9eiN4+6IgDLRtUxAgNAWiRaSUBhVL/zIwNGkX9ZSl8JoYtb75iTWbTl6l
	 3g/8USZ0tGh4IdPO256WuOseh0W2m9AP8iQh0Aw7QVXT0WJrSYPjSBle2G5whezXERCOj
	 r5I8M+HT+C0J+miR+Beimhs7nC+Z/wYRg+xavbnGKp6aLqvdL10bfsqIzttZMDMngnhS/
	 wkr1dY9B1EtDDu+ROZ7G4FGB2pfGu5OYY6pJwyuRrJWMUcK3DkSOSq8y0KReogkm5Hj8Z
	 gyTKudsQTJxMippHrNKFbTwuE20yM3VJp3lyTC24qd/3xLShFvXNdJE35Ke7e/tcF1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SS5Ikdvi;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7F9606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7F9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SS5Ikdvi
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so519783a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509861; x=1798114661; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aURJUWcxBcYMgMqHiBjVoi1R6LuykJ7CqumR2qcVmoU=;
        b=SS5IkdviSVuSRmmx8abb6hBFdKwBQaSIPu1GFeLV7hrBgagQAgzcSiGWT/CF1ZWaCg
         KimhZrWOZ7Es+4ZAMsFb3jHneaytVRSE3MsL2drBbiGPLlCDe1b3WjHwiUQ0BXQ1FnXW
         C8ilKi2BlwHB+Lc3Oun/oQ3MNIcb22B34xCF7+wCcPq52ZkDPHYUVQsr+8GIyqPDALDX
         1ScNrpzMtdx//rCYp1J0/HAE1ym/MB8liOuW0Y44yTety8QV5E5LlnlbaGJ2G/3sRQZG
         lrjPg1BHw4VDO9HAAKjLyjFggXuNy6OHv382fVYoUQg+d6RvR26c4svqP97ibGWBbYRs
         Sfpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509861; x=1798114661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aURJUWcxBcYMgMqHiBjVoi1R6LuykJ7CqumR2qcVmoU=;
        b=sdjO5A/hfz60/CaWOljuUwpPz8IDVoScxZCUzPsAempNkeRIRcqZHK847P6v//f4nz
         LiNUnaqcE3MkMoWY8ZN/VR9JPZd1vfJzD+lxCVZv74A1sZ5YzpnKMcDt7R22ubt0p4iT
         pr4ZRwQbBPEz2SxMCVtAQcfjQAcuri2+C9p7+pie8Dj3KSHIm2hFHcfok5lIaU7q7irw
         Ym1FqgheH5SJLjnXPv7A/oJncwhKrh2BC5pRNeyOGh2vwAZW4G06Qknn1atjjYC++Xpe
         QWgVKNcJhJMvhDg6ns4+uHMNCc9PmaVS1K/2HxypZBgHeTfQqhFvPrlMvGYzOcvN/Jjd
         7qxw==
X-Gm-Message-State: AB4q+uFD/+DmK8Nrt3Rwx56GUevX0TkGZpnNJy5XTDAPyJHMZ4ykB0Au
	rZvSOAY4mrCQNaVE4/89TUysEVTx5CaLPkteC8iR7GB3GvJ3zvZZB0M6
X-Gm-Gg: AZFdTZcb2XPqOVzxp96ZPRkj5vHrrCRNcWDvhKfyXTVg6VV/rJc9z/W8wFiybjEBrKZ
	yFRvXs7jbc/ldV/Sn5QLgRall+pcB21lqt3mmwDkJU6OO7Lsu+k/38ul5F9SzaxGuIcD3CNVMwE
	ozmZRtV82sFq/shiMmFP/DIcWksXvSWDN8fElZHIvZV3CIIQ4jjtrqr/0TJ61heo7kJ3zDvOQGC
	q3sbNIjzqMWt3VIcDRXveHJ0Ckt4XZRteD1luaJRWY2d1xxVpBTon1rVGZpgXwZmXOVyeguqMVB
	2y2vz5ZX/APWlT6WUGvnSd89LiAgVXjhVXlGYnffxIOkD3f1PxHLirQ5vRImt9OzRfRt1wAE2+m
	Is94EsqrwrPeDfCGuiEEXYV/ZC53VZLqN6WTrXSx0+fhXnefNYE4loE5ijyh3FzznbtVjzs3dCg
	lyIOgVtL+v2RUCbiDndqG2PBk5J8O+Ed588hEXw7JRfFvwA9cJZJy5sbEgL6rJ03+An935VmZ0Y
	18CIwqXRKzRiDXbFgpgLd07NqROhy+iQ5NAdE4K/mNZKkpPfKlKyV9LdFR1dUnV9khB1jIoYgm3
	68oJtsMPQesPQUB5onOP19f2DZbs9UFRC4FqSvHKUxI=
X-Received: by 2002:a05:6a21:820b:b0:414:2a07:9549 with SMTP id adf61e73a8af0-429e8d98c32mr2005273637.28.1797509861375;
        Thu, 17 Dec 2026 04:17:41 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:17:40 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Date: Thu, 17 Dec 2026 20:17:02 +0800
Subject: [PATCH RFC 1/5] mm: thp: add PARTIAL_THP base operation and
 configuration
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-partial-huge-v1-1-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
In-Reply-To: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
X-Mailer: b4 0.15.2

Partial THP prepares to allocate a 2M folio for anonymous page
mappings. It waits for all 512 pages to be ready, then transfers them
into a huge pmd with a lazy TLB flush; the lazy TLB flush reduces the
IPI interrupt storm.

On the first anonymous page fault in a PMD range where the VMA is
2M-aligned, a single PMD-sized (2M) compound page is allocated and
split into 512 individual 4K pages. Once all 512 pages are mapped, it
is transferred into a huge pmd. A large folio can also be split and
reclaimed by deferred shrink.

This improves physical memory contiguity for anonymous mappings while
retaining normal 4K PTE granularity, which is compatible with swap,
migration, mprotect, and other per-page operations. The pmd SOFTW4 bit
is used to mark a partial pmd.

This patch only adds the configuration items and the MMU page table
flags for PMD/SWAP_PTE; these page table flags are used to mask the
partial state for allocate, free, split and merge of the huge pmd.

Add a "partial" switch into the THP operation modes.

Signed-off-by: Olice Zou <olicezou@tencent.com>
---
 arch/x86/include/asm/pgalloc.h       | 18 +++++++++++++++
 arch/x86/include/asm/pgtable.h       | 21 ++++++++++++++++++
 arch/x86/include/asm/pgtable_types.h |  5 +++++
 include/linux/huge_mm.h              |  6 +++++
 include/linux/page-flags.h           |  3 +++
 include/linux/swap.h                 | 10 +++++++--
 include/linux/swapops.h              | 20 +++++++++++++++++
 include/trace/events/mmflags.h       |  9 +++++++-
 mm/Kconfig                           | 16 ++++++++++++++
 mm/huge_memory.c                     | 43 ++++++++++++++++++++++++++++++++++++
 10 files changed, 148 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/pgalloc.h b/arch/x86/include/asm/pgalloc.h
index c88691b15f3c..01bcd04b2882 100644
--- a/arch/x86/include/asm/pgalloc.h
+++ b/arch/x86/include/asm/pgalloc.h
@@ -82,6 +82,24 @@ static inline void pmd_populate(struct mm_struct *mm, pmd_t *pmd,
 	set_pmd(pmd, __pmd(((pteval_t)pfn << PAGE_SHIFT) | _PAGE_TABLE));
 }
 
+#ifdef CONFIG_PARTIAL_THP
+/**
+ * pmd_populate_partialthp - Install PTE table with _PAGE_PARTIAL_THP in
+ * single store, Like pmd_populate(), but sets _PAGE_PARTIAL_THP along
+ * with _PAGE_TABLE in a single set_pmd() store.  This ensures lockless
+ * page table walkers never see a non-none PMD without _PAGE_PARTIAL_THP.
+ */
+static inline void pmd_populate_partialthp(struct mm_struct *mm, pmd_t *pmd,
+					struct page *pte)
+{
+	unsigned long pfn = page_to_pfn(pte);
+
+	paravirt_alloc_pte(mm, pfn);
+	set_pmd(pmd, __pmd(((pteval_t)pfn << PAGE_SHIFT) |
+			  _PAGE_TABLE | _PAGE_PARTIAL_THP));
+}
+#endif /* CONFIG_PARTIAL_THP */
+
 #if CONFIG_PGTABLE_LEVELS > 2
 extern void ___pmd_free_tlb(struct mmu_gather *tlb, pmd_t *pmd);
 
diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtable.h
index 000fc6c1ca37..9fb07cfd174c 100644
--- a/arch/x86/include/asm/pgtable.h
+++ b/arch/x86/include/asm/pgtable.h
@@ -588,6 +588,23 @@ static inline pmd_t pmd_mkwrite_novma(pmd_t pmd)
 pmd_t pmd_mkwrite(pmd_t pmd, struct vm_area_struct *vma);
 #define pmd_mkwrite pmd_mkwrite
 
+#ifdef CONFIG_PARTIAL_THP
+static inline unsigned long pmd_partial_thp(pmd_t pmd)
+{
+	return pmd_flags(pmd) & _PAGE_PARTIAL_THP;
+}
+
+static inline pmd_t pmd_mk_partthp(pmd_t pmd)
+{
+	return pmd_set_flags(pmd, _PAGE_PARTIAL_THP);
+}
+
+static inline pmd_t pmd_clear_partial(pmd_t pmd)
+{
+	return pmd_clear_flags(pmd, _PAGE_PARTIAL_THP);
+}
+#endif /* CONFIG_PARTIAL_THP */
+
 /* See comments above mksaveddirty_shift() */
 static inline pud_t pud_mksaveddirty(pud_t pud)
 {
@@ -1024,7 +1041,11 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 
 static inline int pmd_bad(pmd_t pmd)
 {
+#ifdef CONFIG_PARTIAL_THP
+	return (pmd_flags(pmd) & ~(_PAGE_USER | _PAGE_ACCESSED |  _PAGE_PARTIAL_THP)) !=
+#else
 	return (pmd_flags(pmd) & ~(_PAGE_USER | _PAGE_ACCESSED)) !=
+#endif
 	       (_KERNPG_TABLE & ~_PAGE_ACCESSED);
 }
 
diff --git a/arch/x86/include/asm/pgtable_types.h b/arch/x86/include/asm/pgtable_types.h
index b1a669e775f4..d37c2770eb3a 100644
--- a/arch/x86/include/asm/pgtable_types.h
+++ b/arch/x86/include/asm/pgtable_types.h
@@ -126,6 +126,11 @@
 #define _PAGE_SOFTW4	(_AT(pteval_t, 0))
 #endif
 
+#ifdef CONFIG_PARTIAL_THP
+#define _PAGE_PARTIAL_THP	(_AT(pteval_t, 1) << _PAGE_BIT_SOFTW4)
+#else
+#define _PAGE_PARTIAL_THP	(_AT(pteval_t, 0))
+#endif
 /*
  * The hardware requires shadow stack to be Write=0,Dirty=1. However,
  * there are valid cases where the kernel might create read-only PTEs that
diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
index fac05120ab77..f24a8bf8ceb3 100644
--- a/include/linux/huge_mm.h
+++ b/include/linux/huge_mm.h
@@ -55,6 +55,9 @@ enum transparent_hugepage_flag {
 	TRANSPARENT_HUGEPAGE_DEFRAG_REQ_MADV_FLAG,
 	TRANSPARENT_HUGEPAGE_DEFRAG_KHUGEPAGED_FLAG,
 	TRANSPARENT_HUGEPAGE_USE_ZERO_PAGE_FLAG,
+#ifdef CONFIG_PARTIAL_THP
+	TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG,
+#endif
 };
 
 struct kobject;
@@ -185,6 +188,9 @@ extern unsigned long transparent_hugepage_flags;
 extern unsigned long huge_anon_orders_always;
 extern unsigned long huge_anon_orders_madvise;
 extern unsigned long huge_anon_orders_inherit;
+#ifdef CONFIG_PARTIAL_THP
+extern unsigned long huge_anon_orders_partial;
+#endif
 
 static inline bool hugepage_global_enabled(void)
 {
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index b0ddc652e76c..a1580df86e00 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -122,6 +122,9 @@ enum pageflags {
 #endif
 #ifdef CONFIG_ARCH_USES_PG_ARCH_3
 	PG_arch_3,
+#endif
+#ifdef CONFIG_PARTIAL_THP
+	PG_partial_thp,
 #endif
 	__NR_PAGEFLAGS,
 
diff --git a/include/linux/swap.h b/include/linux/swap.h
index a3a98dc474c3..65d57ea9417b 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -48,7 +48,7 @@
  */
 #define SWP_PTE_MARKER_NUM 1
 #define SWP_PTE_MARKER     (MAX_SWAPFILES + SWP_HWPOISON_NUM + \
-			    SWP_MIGRATION_NUM + SWP_DEVICE_NUM)
+			    SWP_MIGRATION_NUM + SWP_DEVICE_NUM + SWP_THP_PARTIAL_NUM)
 
 /*
  * Unaddressable device memory support. See include/linux/hmm.h and
@@ -69,6 +69,12 @@
 #define SWP_DEVICE_EXCLUSIVE (MAX_SWAPFILES+SWP_HWPOISON_NUM+SWP_MIGRATION_NUM+2)
 #else
 #define SWP_DEVICE_NUM 0
+#ifdef CONFIG_PARTIAL_THP
+#define SWP_THP_PARTIAL_NUM 1
+#define SWP_THP_PARTIAL_FLAG (MAX_SWAPFILES+SWP_HWPOISON_NUM+SWP_MIGRATION_NUM)
+#else
+#define SWP_THP_PARTIAL_NUM 0
+#endif
 #endif
 
 /*
@@ -102,7 +108,7 @@
 #define MAX_SWAPFILES \
 	((1 << MAX_SWAPFILES_SHIFT) - SWP_DEVICE_NUM - \
 	SWP_MIGRATION_NUM - SWP_HWPOISON_NUM - \
-	SWP_PTE_MARKER_NUM)
+	SWP_THP_PARTIAL_NUM - SWP_PTE_MARKER_NUM)
 
 /*
  * Magic header for a swap area. The first part of the union is
diff --git a/include/linux/swapops.h b/include/linux/swapops.h
index 603f9e3f909c..8b301dad21d3 100644
--- a/include/linux/swapops.h
+++ b/include/linux/swapops.h
@@ -167,6 +167,13 @@ static inline swp_entry_t make_device_exclusive_entry(pgoff_t offset)
 
 #endif /* CONFIG_DEVICE_PRIVATE */
 
+#ifdef CONFIG_PARTIAL_THP
+static inline swp_entry_t make_thp_partial_private_entry(pgoff_t offset)
+{
+	return swp_entry(SWP_THP_PARTIAL_FLAG, offset);
+}
+#endif
+
 #ifdef CONFIG_MIGRATION
 
 static inline swp_entry_t make_readable_migration_entry(pgoff_t offset)
@@ -250,6 +257,19 @@ static inline swp_entry_t make_migration_entry_dirty(swp_entry_t entry)
 
 #endif	/* CONFIG_MIGRATION */
 
+#ifdef CONFIG_PARTIAL_THP
+/**
+ * softleaf_is_thp_partial() - Is this leaf entry a partial THP placeholder?
+ * @entry: Leaf entry.
+ *
+ * Returns: true if the leaf entry is a partial THP entry, otherwise false.
+ */
+static inline bool softleaf_is_thp_partial(swp_entry_t entry)
+{
+	return swp_type(entry) == SWP_THP_PARTIAL_FLAG;
+}
+#endif
+
 #ifdef CONFIG_MEMORY_FAILURE
 
 /*
diff --git a/include/trace/events/mmflags.h b/include/trace/events/mmflags.h
index 3c153b3ad845..4cd422c7b937 100644
--- a/include/trace/events/mmflags.h
+++ b/include/trace/events/mmflags.h
@@ -105,6 +105,12 @@ TRACE_DEFINE_ENUM(___GFP_LAST_BIT);
 #define IF_HAVE_PG_MLOCK(_name)
 #endif
 
+#ifdef CONFIG_PARTIAL_THP
+#define IF_HAVE_PARTIAL_THP(_name) ,{1UL << PG_##_name, __stringify(_name)}
+#else
+#define IF_HAVE_PARTIAL_THP(_name)
+#endif
+
 #ifdef CONFIG_MEMORY_FAILURE
 #define IF_HAVE_PG_HWPOISON(_name) ,{1UL << PG_##_name, __stringify(_name)}
 #else
@@ -157,7 +163,8 @@ IF_HAVE_PG_HWPOISON(hwpoison)						\
 IF_HAVE_PG_IDLE(idle)							\
 IF_HAVE_PG_IDLE(young)							\
 IF_HAVE_PG_ARCH_2(arch_2)						\
-IF_HAVE_PG_ARCH_3(arch_3)
+IF_HAVE_PG_ARCH_3(arch_3)						\
+IF_HAVE_PARTIAL_THP(partial_thp)
 
 #define show_page_flags(flags)						\
 	(flags) ? __print_flags(flags, "|",				\
diff --git a/mm/Kconfig b/mm/Kconfig
index afff1b25b543..05500b95a43c 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -867,11 +867,27 @@ choice
 	  memory footprint of applications without a guaranteed
 	  benefit.
 
+	config PARTIAL_THP
+		bool "partial"
+	help
+	  When enabled, on the first anonymous page fault in a PMD range
+	  where the VMA is 2M-aligned, the kernel will allocate a single
+	  PMD-sized (2M) compound page, split it into 512 individual 4K
+	  pages, wait for all 512 pages to be mapped, then transfer them
+	  into a huge pmd; pages can also be reclaimed by deferred shrink.
+
+	  This improves physical memory contiguity for anonymous mappings
+	  while retaining normal 4K PTE granularity, which is compatible
+	  with swap, migration, mprotect, and other per-page operations.
+
+	  If unsure, say N.
+
 	config TRANSPARENT_HUGEPAGE_NEVER
 		bool "never"
 	help
 	  Disable Transparent Hugepage by default. It can still be
 	  enabled at runtime via sysfs.
+
 endchoice
 
 choice
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a94df..bac80f0efdcc 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -90,6 +90,7 @@ static struct shrinker *huge_zero_folio_shrinker;
 unsigned long huge_anon_orders_always __read_mostly;
 unsigned long huge_anon_orders_madvise __read_mostly;
 unsigned long huge_anon_orders_inherit __read_mostly;
+unsigned long huge_anon_orders_partial __read_mostly;
 static bool anon_orders_configured __initdata;
 
 static inline bool file_thp_enabled(const struct vm_area_struct *vma)
@@ -421,12 +422,29 @@ static ssize_t enabled_show(struct kobject *kobj,
 	const char *output;
 
 	if (test_bit(TRANSPARENT_HUGEPAGE_FLAG, &transparent_hugepage_flags))
+#ifdef CONFIG_PARTIAL_THP
+		output = "partial [always] madvise never";
+#else
 		output = "[always] madvise never";
+#endif
 	else if (test_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
 			  &transparent_hugepage_flags))
+#ifdef CONFIG_PARTIAL_THP
+		output = "partial always [madvise] never";
+#else
 		output = "always [madvise] never";
+#endif
+#ifdef CONFIG_PARTIAL_THP
+	else if (test_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG,
+			  &transparent_hugepage_flags))
+		output = "[partial] always madvise never";
+#endif
 	else
+#ifdef CONFIG_PARTIAL_THP
+		output = "partial always madvise [never]";
+#else
 		output = "always madvise [never]";
+#endif
 
 	return sysfs_emit(buf, "%s\n", output);
 }
@@ -448,13 +466,22 @@ static const char * const anon_enabled_mode_strings[] = {
 enum global_enabled_mode {
 	GLOBAL_ENABLED_ALWAYS	= 0,
 	GLOBAL_ENABLED_MADVISE	= 1,
+#ifdef CONFIG_PARTIAL_THP
+	/* PARTIAL must match its slot in thp_flags[] below. */
+	GLOBAL_ENABLED_PARTIAL	= 2,
+	GLOBAL_ENABLED_NEVER	= 3,
+#else
 	GLOBAL_ENABLED_NEVER	= 2,
+#endif
 };
 
 static const char * const global_enabled_mode_strings[] = {
 	[GLOBAL_ENABLED_ALWAYS]		= "always",
 	[GLOBAL_ENABLED_MADVISE]	= "madvise",
 	[GLOBAL_ENABLED_NEVER]		= "never",
+#ifdef CONFIG_PARTIAL_THP
+	[GLOBAL_ENABLED_PARTIAL]	= "partial",
+#endif
 };
 
 static bool set_global_enabled_mode(enum global_enabled_mode mode)
@@ -462,6 +489,9 @@ static bool set_global_enabled_mode(enum global_enabled_mode mode)
 	static const unsigned long thp_flags[] = {
 		TRANSPARENT_HUGEPAGE_FLAG,
 		TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
+#ifdef CONFIG_PARTIAL_THP
+		TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG,
+#endif
 	};
 	enum global_enabled_mode m;
 	bool changed = false;
@@ -1155,11 +1185,24 @@ static int __init setup_transparent_hugepage(char *str)
 		set_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
 			&transparent_hugepage_flags);
 		ret = 1;
+#ifdef CONFIG_PARTIAL_THP
+	} else if (!strcmp(str, "partial")) {
+		clear_bit(TRANSPARENT_HUGEPAGE_FLAG,
+			  &transparent_hugepage_flags);
+		clear_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
+			&transparent_hugepage_flags);
+		set_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG, &transparent_hugepage_flags);
+		ret = 1;
+#endif
 	} else if (!strcmp(str, "never")) {
 		clear_bit(TRANSPARENT_HUGEPAGE_FLAG,
 			  &transparent_hugepage_flags);
 		clear_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
 			  &transparent_hugepage_flags);
+#ifdef CONFIG_PARTIAL_THP
+		clear_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG,
+			&transparent_hugepage_flags);
+#endif
 		ret = 1;
 	}
 out:

-- 
2.34.1

