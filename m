Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256984;
	b=bO9GVgk+S+FpLrlqqQz96gFXCi6aoLk1x4PpsxzamwEGAJ66LOo85uXfYre/XyHwuos/
	 vktN2aaTAP08PMOcBdAhnmhBGY0QgGlx+DP7Q2NCzh0Sl6C4GGmDozAqQNsCpwtzBCSwl
	 0mjn3u/t6lrwOtsDwemJHNjvCMcSbalu0KuoGMtxJFrCiSatoxYDGiqb0jXEhnzqo1Ztv
	 Q1807BXjvyMI598mQGUMxa2jojhIrMtC3azWXP7SepoZ2wkuB20+Tr57Dfs6n7oY9+RFX
	 lVX/y859cAVwfz1h3yaHMp2HzuVCZmo2nFfKCJ6x/RTb0wNXpPQ4ujp2ylgp4gud2BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256984;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailer:X-Mutt-Fcc;
	bh=9kKPxwb6umjAQYE3xBv1MhRGVGFr/cGYlk2+LXqiFRY=;
	b=BqLBoxgxGYML3RZNtAVaEZ2nvcRjRH7u3JiM+xui4z/FyRTZPqD7OW2QPxHvtfTrXSnr
	 R542SrbaRU+ekE0gK5zsamXP3gJ+wvP6rKOwB3zg7pTuhMwdcu9wqpo7zmnV9HbFq37HR
	 tFeX+HIkt02gIfKBZ8gyrZIpNgqnZjP1SrV9W5mCr/8VU3LcuFytsD1KxOPjtnoC4aZIG
	 t7W93qQoZt9eU7kZKO9XWNTP2OLThnjm4/nhWcieFa66+ZGe367uFVh3/p6tLRMxzghVc
	 8G604ZLTYCHBjfN/hkVgMXuq7hegDyu53TZZ055ZVxNJ7fxAMTEJLL5BxCHDqc1zs5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZeYknPT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fFCFxa2G;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06FF606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06FF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VZeYknPT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fFCFxa2G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256982;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9kKPxwb6umjAQYE3xBv1MhRGVGFr/cGYlk2+LXqiFRY=;
	b=VZeYknPTI8f8hKSxGFxvk3aUYwKk6jxr5az00h7EbPO8QhWOLhT5+fU/qwCFgwjCDggHjO
	WbtIEiCUPM/zOq326abcZBLif/dTBtfpyoFD8fRFeVxGogvaCCBwtQKOTKHdk6XweJY+yd
	SPtTAibaj9MDQ77rXuUH/3b0tW4Iq0g=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-558-FTi5RhDsNcO0x21dGcVfBQ-1; Mon, 14 Dec 2026 14:03:00 +0000
X-MC-Unique: FTi5RhDsNcO0x21dGcVfBQ-1
X-Mimecast-MFC-AGG-ID: FTi5RhDsNcO0x21dGcVfBQ_1797256979
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so1879446f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256979; x=1797861779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9kKPxwb6umjAQYE3xBv1MhRGVGFr/cGYlk2+LXqiFRY=;
        b=fFCFxa2GL5wIGq65/uaJ25NC/xjss9o8tKUsFi9fijqEYSE4xwr9seiZGU+a5n3q2f
         4fjhxpX2i7K/aYLQ7MR1kF+IjjJ73j3X2Nwv/yfGxMiJnz7Dfqilghsa93Bmo1a7H+uG
         fOhojhOYyxqtWXmz7f7Z2J0IaS9CCbn23Lx0Z4Q5f3IbWL3+QmZjYdSNeIpYnBqZUS7H
         BG7aNsLodKO/Fxqph19PECxPND5Z2m0VzDIxb1UH/gWuqjeEQIw8U21D+FHX6yTvmgoD
         xrdUbzYSzn6Dr3aTe51+6Twi2f2RlnPn4rfCIgshdqKKJ375/TAi97KTcHOmAgC119mJ
         sjXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256979; x=1797861779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9kKPxwb6umjAQYE3xBv1MhRGVGFr/cGYlk2+LXqiFRY=;
        b=KccU5X7RdQLbGLkJbwx2g+7sg7dWxigG8NzjjnZbehvua83S90Kh6wzhY8b8kYyqE0
         QvGAxtCaJAoCPpmnAvI5f/xE7amRDlA/dmFPjyutaliV06BaITBlbKF8yLNt0yX/PhVr
         nyWPVEe1rQvyGnMh9DfpDqXnBXpML13tyOjqxRtLrTLD/dk8NMtNQH+uEwjdtbjmghZP
         P+2vCrZHgRtv5NzObxW5sr+yCtTw88tIzHnng/uCvaLXt9eqpCV4RFJa7L2pYYWFJS3X
         atJmoZWlLOXG2nE/kSedsd2WncS9m6UkvIToIfwY21ohQ2RWGNL9WExYpfltOS5lP2EK
         U+CA==
X-Gm-Message-State: AB4q+uFD518cSZBtSI18N4KWWBzuIr6WLGzS4E9G3lBLwIDc+54P573m
	SU2MXpJQ9oQr5fvqndXRGazmTB92XzgR9+8OUcW0I8jNoBqUlugO/4A8bD14khYpPkufNAi0hQ1
	2EY7Tliw/QyjpaMJN/NPgJmugPCxsa7697J7O0cC8xKlZSMClllL7Eeq3Ywa1cv2ekbB66cnIm4
	UhoH6aT3eJt6DnlraGestTJ063mN0WsrwZkwhQ8jcLLNA=
X-Gm-Gg: AZFdTZfkUoiLDSFLF1vF8Igr8fIIXiKmDd7CvAYuvSRLHKBb2njXpiOvA+XyvJ061L7
	3CWUOi4EGNd+rN/Fd7nV37uHnxbS8aaZlfsymJ8VFlML+dMJGYeLD0UiRv4PfY/VLluvOhFw6f4
	q8osv0wzMujvisDX1rOmDhRPN2RBvgEWTg3uZ7bTopOBtlAVy3lpA9nbR0vbhdm3D3QEuphJXh+
	oWxruvxfFogyjEMGWmAC5k+B+saWWFUe958RZLDJPyPpVI7ihneXp092W4nY13nF5HbrOM3l3zH
	/ZGMYiu+bbpHYmdPeDa47DHK6gnBwtKMX4ZPmxAI7g5R19dlsJFVqm7QAfFNqGvWxVS8WfBvULH
	Bcq8gdckA91zyS1GLXSDSWm/us0+D+FU9mQRJ1yrZKQ==
X-Received: by 2002:a05:6000:2dc9:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4e4e7fa8218mr12091525f8f.41.1797256979126;
        Mon, 14 Dec 2026 06:02:59 -0800 (PST)
X-Received: by 2002:a05:6000:2dc9:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4e4e7fa8218mr12091393f8f.41.1797256977972;
        Mon, 14 Dec 2026 06:02:57 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1528b3sm10698111f8f.4.2026.12.14.06.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:57 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:54 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>
Subject: [PATCH v12 04/11] mm: add PG_zeroed page flag and buddy merge
 tracking
Message-ID: <745dfb0ebae9f8dbb5863e9a6353f708589902a8.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

Add PG_zeroed (aliased to PG_private_2) to track pages whose contents
are known to be zero.  Propagate it through buddy merges and splits.
Upon folio allocation, PG_zeroed is cleared and its value is transferred
to BIT(2) in lru.next.

This bit, in turn, is tested by the new folio_init_user(). If clear, the
helper zero-initializes the folio. If set, it skips clearing the
contents.

Clear the aliased flag on free so filesystem state cannot be mistaken
for zeroed contents.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 include/linux/highmem.h    | 23 +++++++++++++++++++++++
 include/linux/mm.h         | 29 +++++++++++++++++++++++++----
 include/linux/page-flags.h | 15 ++++++++++++++-
 mm/page_alloc.c            | 38 ++++++++++++++++++++++++++++++++------
 4 files changed, 94 insertions(+), 11 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index d7aac9de1c8a4..030917cad9b4b 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -303,6 +303,29 @@ static inline void clear_user_highpages(struct page *page, unsigned long vaddr,
 #endif
 }
 
+#if defined(CONFIG_TRANSPARENT_HUGEPAGE) || defined(CONFIG_HUGETLBFS)
+/**
+ * folio_init_user - Initialize a freshly allocated folio for userspace.
+ * @folio: The folio freshly allocated from the buddy allocator.
+ * @addr_hint: The address accessed by the user or the base address.
+ *
+ * The caller must not have written to the folio or repurposed folio->lru
+ * since allocation: the pre-zeroed marker is only valid until then.
+ * Preserve known-zero contents, but initialize KMSAN metadata that the
+ * allocator may have poisoned. Otherwise, clear the folio if required.
+ */
+static inline void folio_init_user(struct folio *folio, unsigned long addr_hint)
+{
+	if (folio_is_zeroed(folio)) {
+		kmsan_unpoison_memory(folio_address(folio), folio_size(folio));
+		return;
+	}
+
+	if (user_alloc_needs_zeroing())
+		folio_zero_user(folio, addr_hint);
+}
+#endif /* CONFIG_TRANSPARENT_HUGEPAGE || CONFIG_HUGETLBFS */
+
 #ifndef vma_alloc_zeroed_movable_folio
 /**
  * vma_alloc_zeroed_movable_folio - Allocate a zeroed page for a VMA.
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 9f167950926a1..18f51eedb5b47 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3321,6 +3321,26 @@ static inline void clear_page_pfmemalloc(struct page *page)
 	page->lru.next = NULL;
 }
 
+static inline bool page_is_zeroed(const struct page *page)
+{
+	return (uintptr_t)page->lru.next & BIT(2);
+}
+
+static inline bool folio_is_zeroed(const struct folio *folio)
+{
+	return (uintptr_t)folio->lru.next & BIT(2);
+}
+
+static inline void set_page_zeroed(struct page *page)
+{
+	page->lru.next = (void *)((uintptr_t)page->lru.next | BIT(2));
+}
+
+static inline void clear_page_zeroed(struct page *page)
+{
+	page->lru.next = (void *)((uintptr_t)page->lru.next & ~BIT(2));
+}
+
 /*
  * Can be called by the pagefault handler when it gets a VM_FAULT_OOM.
  */
@@ -5689,11 +5709,12 @@ int arch_lock_shadow_stack_status(struct task_struct *t, unsigned long status);
 
 /* Mask used for checking in page_pool_page_is_pp() below. page->pp_magic is
  * OR'ed with PP_SIGNATURE after the allocation in order to preserve bit 0 for
- * the head page of compound page and bit 1 for pfmemalloc page, as well as the
- * bits used for the DMA index. page_is_pfmemalloc() is checked in
- * __page_pool_put_page() to avoid recycling the pfmemalloc page.
+ * the head page of compound page, bit 1 for pfmemalloc page, and bit 2 for
+ * zeroed page, as well as the bits used for the DMA index.
+ * page_is_pfmemalloc() is checked in __page_pool_put_page() to avoid
+ * recycling the pfmemalloc page.
  */
-#define PP_MAGIC_MASK ~(PP_DMA_INDEX_MASK | 0x3UL)
+#define PP_MAGIC_MASK ~(PP_DMA_INDEX_MASK | 0x7UL)
 
 #ifdef CONFIG_PAGE_POOL
 static inline bool page_pool_page_is_pp(const struct page *page)
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index b0ddc652e76cc..39cd5911a2188 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -153,6 +153,9 @@ enum pageflags {
 	 */
 	PG_fscache = PG_private_2,	/* page backed by cache */
 
+	/* Page contents are known to be zero (host-zeroed or balloon) */
+	PG_zeroed = PG_private_2,
+
 	/* XEN */
 	/* Pinned in Xen as a read-only pagetable page. */
 	PG_pinned = PG_owner_priv_1,
@@ -686,6 +689,16 @@ FOLIO_FLAG_FALSE(idle)
  */
 __PAGEFLAG(Reported, reported, PF_NO_COMPOUND)
 
+/*
+ * PageZeroed() tracks pages whose contents are known to be zero.
+ * Set on free-list pages by the balloon driver or page reporting.
+ * The allocator uses this to skip redundant zeroing.
+ */
+__PAGEFLAG(Zeroed, zeroed, PF_HEAD)
+SETPAGEFLAG(Zeroed, zeroed, PF_NO_COMPOUND)
+CLEARPAGEFLAG(Zeroed, zeroed, PF_NO_COMPOUND)
+#define __PG_ZEROED (1UL << PG_zeroed)
+
 #ifdef CONFIG_MEMORY_HOTPLUG
 PAGEFLAG(VmemmapSelfHosted, vmemmap_self_hosted, PF_ANY)
 #else
@@ -1189,7 +1202,7 @@ static __always_inline void __ClearPageAnonExclusive(struct page *page)
  * alloc-free cycle to prevent from reusing the page.
  */
 #define PAGE_FLAGS_CHECK_AT_PREP	\
-	((PAGEFLAGS_MASK & ~__PG_HWPOISON) | LRU_GEN_MASK | LRU_REFS_MASK)
+	((PAGEFLAGS_MASK & ~(__PG_HWPOISON | __PG_ZEROED)) | LRU_GEN_MASK | LRU_REFS_MASK)
 
 /*
  * Flags stored in the second page of a compound page.  They may overlap
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index a8cac5e01066c..681aa8d2939e9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -987,10 +987,21 @@ static inline void __free_one_page(struct page *page,
 			change_pageblock_range(buddy, order, migratetype);
 		}
 
-		combined_pfn = buddy_pfn & pfn;
-		page = page + (combined_pfn - pfn);
-		pfn = combined_pfn;
-		order++;
+		{
+			bool page_zeroed = PageZeroed(page);
+			bool buddy_zeroed = PageZeroed(buddy);
+
+			__ClearPageZeroed(page);
+			__ClearPageZeroed(buddy);
+
+			combined_pfn = buddy_pfn & pfn;
+			page = page + (combined_pfn - pfn);
+			pfn = combined_pfn;
+			order++;
+
+			if (page_zeroed && buddy_zeroed)
+				__SetPageZeroed(page);
+		}
 	}
 
 done_merging:
@@ -1379,7 +1390,7 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 					continue;
 				}
 			}
-			tail_page->flags.f &= ~PAGE_FLAGS_CHECK_AT_PREP;
+			tail_page->flags.f &= ~(PAGE_FLAGS_CHECK_AT_PREP | __PG_ZEROED);
 		}
 	}
 	if (folio_test_anon(folio)) {
@@ -1398,7 +1409,8 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 	}
 
 	page_cpupid_reset_last(page);
-	page->flags.f &= ~PAGE_FLAGS_CHECK_AT_PREP;
+	/* Clear the aliased PG_private_2 bit when freeing allocated pages. */
+	page->flags.f &= ~(PAGE_FLAGS_CHECK_AT_PREP | __PG_ZEROED);
 	page->private = 0;
 	reset_page_owner(page, order);
 	page_table_check_free(page, order);
@@ -1508,6 +1520,7 @@ static void split_large_buddy(struct zone *zone, struct page *page,
 			      unsigned long pfn, int order, fpi_t fpi)
 {
 	unsigned long end = pfn + (1 << order);
+	bool zeroed = PageZeroed(page);
 
 	VM_WARN_ON_ONCE(!IS_ALIGNED(pfn, 1 << order));
 	/* Caller removed page from freelist, buddy info cleared! */
@@ -1519,6 +1532,8 @@ static void split_large_buddy(struct zone *zone, struct page *page,
 	do {
 		int mt = get_pfnblock_migratetype(page, pfn);
 
+		if (zeroed)
+			__SetPageZeroed(page);
 		__free_one_page(page, pfn, zone, order, mt, fpi);
 		pfn += 1 << order;
 		if (pfn == end)
@@ -1701,6 +1716,7 @@ static inline unsigned int expand(struct zone *zone, struct page *page, int low,
 {
 	unsigned int size = 1 << high;
 	unsigned int nr_added = 0;
+	bool zeroed = PageZeroed(page);
 
 	while (high > low) {
 		high--;
@@ -1718,6 +1734,8 @@ static inline unsigned int expand(struct zone *zone, struct page *page, int low,
 
 		__add_to_free_list(&page[size], zone, high, migratetype, false);
 		set_buddy_order(&page[size], high);
+		if (zeroed)
+			__SetPageZeroed(&page[size]);
 		nr_added += size;
 	}
 
@@ -1876,6 +1894,13 @@ static void prep_new_page(struct page *page, unsigned int order, gfp_t gfp_flags
 		set_page_pfmemalloc(page);
 	else
 		clear_page_pfmemalloc(page);
+
+	if (PageZeroed(page)) {
+		__ClearPageZeroed(page);
+		set_page_zeroed(page);
+	} else {
+		clear_page_zeroed(page);
+	}
 }
 
 /*
@@ -3140,6 +3165,7 @@ int __isolate_free_page(struct page *page, unsigned int order)
 	}
 
 	del_page_from_free_list(page, zone, order, mt);
+	__ClearPageZeroed(page);
 
 	/*
 	 * Set the pageblock if the isolated page is at least half of a
-- 
MST

