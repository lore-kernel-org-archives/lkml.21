Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244954;
	b=FwBD95PN/TgPfqadhSkIi90Y0NPF3Q42X2ic8SFcK43gb6EkUp04Nko8+WV/6g+gMx51
	 oEDzjZ8cXeHPq/6gMwtWZu1Ss6Lt5KhDFkIoGnFOjqcI618ZsfEGJg0MXeLY5bw8xlf57
	 QK/Hr8oMF7059PNoJ/ApgpFJI9UnSecwdAixRf+Tm0HMKKJPaPIWQ5lHh3d7mzJIyhwh3
	 VB1TTYh6+oSZ4no5EKvUNNUYghqyeLStYU2bMQh0MvnZFhfxcS4DNFGKNP4TDUCaX81zt
	 Xl1aQioWkeUmMrjwK9D2o43P11NY9jx32fvAHNrJCEIdxtZ9qanN/8dEjp580eHvlrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244954;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wqtDytkmrhWX83FtUeOzr/h6PTCK9Er++gcCzfRH6RY=;
	b=g8kXdlFr/d7frXnTHROGIZNW0bkwBC9twCKvxqbwc8fNT05MBuBVbVrwrzwku3nyWSEi
	 QOAr20Vlh9S66MFgW0SiVSgzLnbcKY51P61ma8/pbwmqaql8goF402cv0zPj3AnQr1Jz2
	 Acj2MXSvAdQRC4a0PVrRxcJ38V6tTg6KDLXSxNrjYmAINDQ6u1eFv1/xg2Zrd76FXDtxO
	 XWc++VwkboG2xyPq230Qrg8Zi287OIJcXDtuRmURETe5zDbUgjPRI+o4q2InzyuqjiToU
	 FaXflXu3W4pmS8Mp23XAxfKtODKyHOt1RWCBwFCRXSg9aWL29Yw8U6adr07icrlkV6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Yb9+F3/N";
	arc=none smtp.remote-ip=95.215.58.204
Received: from mta1.migadu.com (out-204.mta1.migadu.com [95.215.58.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61300606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61300606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yb9+F3/N
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=t5K6DdlJMPVxwqu+fHG1ucFDEqlhiQkNhBNytGDcUMc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244951; v=1; x=1797849751;
 b=Yb9+F3/NtQjP9FsifAgKW6F8nHaHeOMYDSaGzFu2XLgoPqaYTj62/QCZ6RgFRjkB0PAE5++0
 z71qTI0G8PrZN2C82HIfdx1ITxpLFb+9fPQxLrP/G1Q3XqrzYsDyl4ilC1YDFfJ8o/pVjvpPVcs
 2LzJTxLwCTq294pnZ/r901eA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 006b31ffcb68ed01;
	Mon, 14 Dec 2026 10:42:30 +0000
X-Mizu-Trace-ID: 006b31ffcb68ed01
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Jinjiang Tu <tujinjiang@huawei.com>
Subject: [PATCH v3 4/6] ksm: add only_merge_zero_pages to merge only empty anonymous pages
Date: Mon, 14 Dec 2026 18:42:19 +0800
Message-Id: <20261214104219.403744-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214103817.402352-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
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

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Add a new sysfs attribute, /sys/kernel/mm/ksm/only_merge_zero_pages,
which, when enabled, makes ksmd merge only empty (zeroed) anonymous
pages with the kernel zero page and skip the stable and unstable trees
entirely for pages that carry data.

The attribute requires use_zero_pages to be 1, and the two are kept
consistent by symmetric constraints: it cannot be enabled while
use_zero_pages is 0 (-EINVAL), and use_zero_pages cannot be turned off
while it is active (-EBUSY). Both store handlers take ksm_thread_mutex
around their check-and-set so that a concurrent write to the two
attributes cannot leave use_zero_pages=0 and only_merge_zero_pages=1,
a state in which ksmd would scan and checksum pages but never merge
any. The new attribute can be changed at any time, but the new mode
only takes effect at the start of the next scan cycle: the scan
cycle in progress continues merging under the previous mode.

This is aimed at memory-constrained systems such as Android and
embedded devices, where zero-filled anonymous pages are the largest
source of duplicate anonymous memory. Merging them with the kernel
zero page frees a significant amount of physical memory, and skipping
the tree operations for data-bearing pages reduces both the CPU time
and the rhashtable memory footprint of ksmd. It also shrinks the KSM
side-channel attack surface, since only zero pages are ever merged.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
Co-developed-by: Jinjiang Tu <tujinjiang@huawei.com>
Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
---
 Documentation/admin-guide/mm/ksm.rst |  33 ++++-
 mm/ksm.c                             | 185 ++++++++++++++++++++++++++-
 2 files changed, 212 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/mm/ksm.rst b/Documentation/admin-guide/mm/ksm.rst
index 079db28bfc5b..80d058034897 100644
--- a/Documentation/admin-guide/mm/ksm.rst
+++ b/Documentation/admin-guide/mm/ksm.rst
@@ -131,10 +131,41 @@ use_zero_pages
         KSM for some workloads, for example if the checksums of pages
         candidate for merging match the checksum of an empty
         page. This setting can be changed at any time, it is only
-        effective for pages merged after the change.
+        effective for pages merged after the change. Turning this off
+        while ``only_merge_zero_pages`` is enabled fails with EBUSY;
+        clear ``only_merge_zero_pages`` first.
 
         Default: 0 (normal KSM behaviour as in earlier releases)
 
+only_merge_zero_pages
+        specifies whether ksmd should only merge empty (zeroed)
+        anonymous pages, with the kernel zero page, and skip the stable
+        and unstable trees entirely for pages that carry data. This
+        requires ``use_zero_pages`` to be 1; it cannot be enabled while
+        ``use_zero_pages`` is 0, and ``use_zero_pages`` cannot be turned
+        off while it is enabled (the write fails with EBUSY).
+
+        This is useful on memory-constrained systems (e.g. Android and
+        embedded devices) where the main source of duplicate anonymous
+        memory is zero-filled pages produced by userspace allocators
+        (for example the zeroing of freshly allocated Java objects and
+        buffers in the ART heap, ``calloc``/``memset`` in native code,
+        and pre-allocated media buffers). Merging only those pages
+        avoids the per-page cost of searching and inserting into the
+        stable and unstable trees for data-bearing pages, which reduces
+        the CPU and memory overhead of ksmd. It also shrinks the KSM
+        side-channel attack surface, since only zero pages are ever
+        merged and the sharing state of data-bearing pages is no longer
+        observable through KSM.
+
+        This setting can be changed at any time, though it only takes
+        effect at the start of the next full scan cycle. Pages scanned
+        during the remainder of the current cycle will continue to be
+        processed under the previous mode (so non-zero pages may still
+        be merged until the next cycle begins).
+
+        Default: 0 (normal KSM behaviour)
+
 max_page_sharing
         Maximum sharing allowed for each KSM page. This enforces a
         deduplication limit to avoid high latency for virtual memory
diff --git a/mm/ksm.c b/mm/ksm.c
index bf8ef2df1d04..db05db980314 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -297,6 +297,13 @@ static unsigned int zero_checksum __read_mostly;
 /* Whether to merge empty (zeroed) pages with actual zero pages */
 static bool ksm_use_zero_pages __read_mostly;
 
+/*
+ * When set, ksmd only merges empty (zeroed) anonymous pages with the kernel
+ * zero page and skips the stable/unstable tree entirely for pages that carry
+ * data. This requires ksm_use_zero_pages to be enabled.
+ */
+static bool ksm_only_merge_zero_pages __read_mostly;
+
 /* Skip pages that couldn't be de-duplicated previously */
 /* Default to true at least temporarily, for testing */
 static bool ksm_smart_scan = true;
@@ -1657,6 +1664,23 @@ static int try_to_merge_with_zero_page(struct ksm_rmap_item *rmap_item,
 	return err;
 }
 
+static void direct_merge_with_zero_page(struct mm_struct *mm,
+					 unsigned long addr,
+					 struct page *page)
+{
+	struct vm_area_struct *vma;
+
+	mmap_read_lock(mm);
+	vma = find_mergeable_vma(mm, addr);
+	if (vma) {
+		int err = try_to_merge_one_page(vma, addr, page,
+					    ZERO_PAGE(addr));
+		trace_ksm_merge_one_page(page_to_pfn(ZERO_PAGE(addr)),
+					 NULL, mm, err);
+	}
+	mmap_read_unlock(mm);
+}
+
 /*
  * try_to_merge_with_ksm_page - like try_to_merge_two_pages,
  * but no new kernel page is allocated: kpage must already be a ksm page.
@@ -2941,6 +2965,98 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 	return NULL;
 }
 
+static struct page *scan_get_next_page(struct mm_struct **mm,
+				       unsigned long *addr)
+{
+	struct ksm_mm_slot *mm_slot;
+	struct mm_slot *slot;
+	struct vm_area_struct *vma;
+	struct vma_iterator vmi;
+
+	if (list_empty(&ksm_mm_head.slot.mm_node))
+		return NULL;
+
+	mm_slot = ksm_scan.mm_slot;
+	if (scan_should_start_new_cycle()) {
+		advisor_start_scan();
+		trace_ksm_start_scan(ksm_scan.seqnr, ksm_rmap_items);
+
+		/*
+		 * A number of pages can hang around indefinitely in per-cpu
+		 * LRU cache, raised page count preventing write_protect_page
+		 * from merging them: drain them here as
+		 * scan_get_next_rmap_item() does.
+		 */
+		lru_add_drain_all();
+
+		mm_slot = scan_get_first_mm();
+		if (!mm_slot)
+			return NULL;
+next_mm:
+		ksm_scan.address = 0;
+	}
+
+	slot = &mm_slot->slot;
+	*mm = slot->mm;
+	vma_iter_init(&vmi, *mm, ksm_scan.address);
+
+	mmap_read_lock(*mm);
+	if (ksm_test_exit(*mm))
+		goto no_vmas;
+
+	for_each_vma(vmi, vma) {
+		if (!vma_test(vma, VMA_MERGEABLE_BIT))
+			continue;
+		if (ksm_scan.address < vma->vm_start)
+			ksm_scan.address = vma->vm_start;
+		if (!vma_has_anon_rmap(vma))
+			ksm_scan.address = vma->vm_end;
+
+		while (ksm_scan.address < vma->vm_end) {
+			struct page *tmp_page;
+			struct folio *folio;
+
+			if (ksm_test_exit(*mm))
+				goto no_vmas;
+
+			tmp_page = ksm_scan_vma_next_page(vma, ksm_scan.address,
+							  &ksm_scan.address,
+							  &folio);
+			if (tmp_page) {
+				flush_anon_page(vma, tmp_page, ksm_scan.address);
+				flush_dcache_page(tmp_page);
+
+				*addr = ksm_scan.address;
+				ksm_scan.address += PAGE_SIZE;
+				mmap_read_unlock(*mm);
+				return tmp_page;
+			}
+			ksm_scan.address += PAGE_SIZE;
+			cond_resched();
+		}
+	}
+
+	if (ksm_test_exit(*mm)) {
+no_vmas:
+		ksm_scan.address = 0;
+	}
+
+	ksm_scan_to_next_mm_slot(mm_slot, *mm, ksm_scan.address == 0);
+
+	/* Repeat until we've completed scanning the whole list */
+	mm_slot = ksm_scan.mm_slot;
+	if (!scan_should_start_new_cycle())
+		goto next_mm;
+
+	advisor_stop_scan();
+
+	trace_ksm_stop_scan(ksm_scan.seqnr, ksm_rmap_items);
+	ksm_scan.seqnr++;
+	return NULL;
+}
+
+static bool ksm_scan_zero_mode;
+
 /**
  * ksm_do_scan  - the ksm scanner main worker function.
  * @scan_npages:  number of pages we want to scan before we return.
@@ -2948,15 +3064,32 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 static void ksm_do_scan(unsigned int scan_npages)
 {
 	struct ksm_rmap_item *rmap_item;
+	struct mm_struct *mm;
+	unsigned long addr;
 	struct page *page;
 
 	while (scan_npages-- && likely(!freezing(current))) {
 		cond_resched();
-		rmap_item = scan_get_next_rmap_item(&page);
-		if (!rmap_item)
-			return;
-		cmp_and_merge_page(page, rmap_item);
-		put_page(page);
+
+		/* It's safe to switch scanning-mode only at the start of cycle */
+		if (scan_should_start_new_cycle())
+			ksm_scan_zero_mode = ksm_only_merge_zero_pages;
+
+		if (ksm_scan_zero_mode) {
+			page = scan_get_next_page(&mm, &addr);
+			if (!page)
+				return;
+			if (pages_identical(page, ZERO_PAGE(addr)))
+				direct_merge_with_zero_page(mm, addr, page);
+			put_page(page);
+		} else {
+			rmap_item = scan_get_next_rmap_item(&page);
+			if (!rmap_item)
+				return;
+			cmp_and_merge_page(page, rmap_item);
+			put_page(page);
+		}
+
 		ksm_pages_scanned++;
 	}
 }
@@ -3837,12 +3970,53 @@ static ssize_t use_zero_pages_store(struct kobject *kobj,
 	if (err)
 		return -EINVAL;
 
+	mutex_lock(&ksm_thread_mutex);
+	if (!value && ksm_only_merge_zero_pages) {
+		mutex_unlock(&ksm_thread_mutex);
+		return -EBUSY;
+	}
 	ksm_use_zero_pages = value;
+	mutex_unlock(&ksm_thread_mutex);
 
 	return count;
 }
 KSM_ATTR(use_zero_pages);
 
+static ssize_t only_merge_zero_pages_show(struct kobject *kobj,
+					  struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%u\n", ksm_only_merge_zero_pages);
+}
+static ssize_t only_merge_zero_pages_store(struct kobject *kobj,
+					   struct kobj_attribute *attr,
+					   const char *buf, size_t count)
+{
+	int err;
+	bool value;
+
+	err = kstrtobool(buf, &value);
+	if (err)
+		return -EINVAL;
+
+	/*
+	 * Take ksm_thread_mutex so that this check-and-set is serialized
+	 * against use_zero_pages_store(), which reads ksm_only_merge_zero_pages
+	 * under the same lock.
+	 */
+	mutex_lock(&ksm_thread_mutex);
+	if (value && !ksm_use_zero_pages) {
+		mutex_unlock(&ksm_thread_mutex);
+		pr_warn_once("ksm: only_merge_zero_pages can only be enabled "
+			     "when use_zero_pages is 1\n");
+		return -EINVAL;
+	}
+	ksm_only_merge_zero_pages = value;
+	mutex_unlock(&ksm_thread_mutex);
+
+	return count;
+}
+KSM_ATTR(only_merge_zero_pages);
+
 static ssize_t max_page_sharing_show(struct kobject *kobj,
 				     struct kobj_attribute *attr, char *buf)
 {
@@ -4168,6 +4342,7 @@ static struct attribute *ksm_attrs[] = {
 	&stable_node_dups_attr.attr,
 	&stable_node_chains_prune_millisecs_attr.attr,
 	&use_zero_pages_attr.attr,
+	&only_merge_zero_pages_attr.attr,
 	&general_profit_attr.attr,
 	&smart_scan_attr.attr,
 	&advisor_mode_attr.attr,
-- 
2.34.1

