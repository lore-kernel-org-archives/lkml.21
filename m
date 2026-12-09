Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804170;
	b=ZRB94Il1J/sN+3iSlpbzcVkY/3f2o9jhn9EVDx6Io9+o5ME8K1pCNAk8TgZRWvU9zY7m
	 ZvbrLFXL/FFQRfBGKy1SifCm62D14ulZJlmebcPevg6HLvUbFJ+7zu/EjsE12WUG4kS96
	 +tei8xq0m2YVzD/r7mvEk9GN7L+0jx8am2+9k/yFvltYfrLIj4gZPtC+v0FHT7vE0wrf4
	 OPFu/l9Oj+xYs0aeO0tXYLt4ycvZ4HPoHdoCtyaCtt/XVzjHE0XzHY4XhUMZtvkdyus0G
	 Q3+FWs6ujzbME/7hCLRT4wL/1OcNDyUc0KJsXIQNmPuFCzAOoY9O4Dbhp43AtMdI9mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804170;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ClhDGViSv/adUSJa52YCtQwLLUOYBzIKgxW3E8P3ynA=;
	b=rGFwp6q5ewfaMF7DVEELMetSTezZR3mCbde0PEQD5+BUqW5c/qisjEG550Dh6cJvz6bz
	 GD+yOouWKkaKRTEeu4URtwakMrtzrwfn3gV7RVsSqsSg8D5hUKk1BMblk7x/wIKD7vIJ0
	 6htCh5VEKxhwum3siyXKfWtqkeoe1rqRw5eqybFnkGDdl0aDU03tl5kmXy6Ym9i8bBVkT
	 Lsj/STEIpcz6KMMKHj0DTSDZ1zko80ufZPp5QvVAWLwprV5yO4zIoc1Vv788WmFH9g14z
	 IAZxsuR1lRRNKynukJEA+mTcEuXRiCuQXIlff0GsIdoIHcfko+oKG6AqSxVj+g8+67g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ustc.edu;
	spf=pass smtp.mailfrom=ustc.edu;
	dkim=pass header.d=ustc.edu header.i=@ustc.edu header.a=rsa-sha256 header.s=default header.b=Fa5YgCPg;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D670606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D670606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ustc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ustc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ustc.edu header.i=@ustc.edu header.a=rsa-sha256 header.s=default header.b=Fa5YgCPg
Received: from localhost (unknown [101.226.143.244])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7047ebf9c;
	Wed, 9 Dec 2026 16:16:03 +0800 (GMT+08:00)
From: Chunsheng Luo <luochunsheng@ustc.edu>
To: Hugh Dickins <hughd@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Chunsheng Luo <luffyluo@tencent.com>
Subject: [PATCH] shmem: avoid materializing holes in private shmem mappings
Date: Wed,  9 Dec 2026 16:15:55 +0800
Message-ID: <20261209081555.763924-1-luochunsheng@ustc.edu>
X-Mailer: git-send-email 2.43.7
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
X-HM-Tid: 0aa259dfb8c503a2kunm76e7aa1337cdd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHhkfVkNMHkpJGkpPSRhCH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVSUlNVUpPSFVJT09ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=Fa5YgCPgkLrXPSeSnbaxcetJ0Gft59+fGm0+X9NzeWaL9FeU/MM28fi+BqlFwKKsEFioxKxuM4OqOU01J3IxZfbZQrDbQfiZuglbizBwu3VuGvSzYFsFFxVU//GYZ1Z/N9wYqrevHm8WVhaBP3CbUa1igDG2wsERWxm/rj4iR8Y=; c=relaxed/relaxed; s=default; d=ustc.edu; v=1;
	bh=ClhDGViSv/adUSJa52YCtQwLLUOYBzIKgxW3E8P3ynA=;
	h=date:mime-version:subject:message-id:from;

From: Chunsheng Luo <luffyluo@tencent.com>

A hole in a private mapping of a tmpfs file is logically all-zeroes. The
fault path nevertheless allocated a page-cache folio to back it, which
accounted i_blocks and, on a write fault, was then COW'd into a private
anonymous page - charging memory twice for zero data.

This matters for sandbox workloads that keep a sparse VM memory template
in tmpfs and restore many sandboxes from it with mmap(MAP_PRIVATE): as the
guest reads and writes its memory, the template's holes are replaced by
real page-cache folios even though the mapping is private, so the template
stops being sparse and tmpfs memory usage keeps growing.

Handle the hole directly in shmem_fault():

 - read fault: map the shared zero page read-only, mirroring the
   zero-page path in do_anonymous_page();

 - write fault: zero-fill the already preallocated COW page and finish
   the fault with VM_FAULT_DONE_COW.

Shared mappings and non-hole pages keep using the existing
shmem_get_folio_gfp() path. The hole handling is skipped when
mm_forbids_zeropage() is set, the mapping's pgoff is out of the file's
i_size, or a swap entry is present.

Signed-off-by: Chunsheng Luo <luffyluo@tencent.com>
---
 mm/shmem.c | 98 +++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 97 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 3129210eab96..dddf55665b14 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2715,9 +2715,63 @@ static vm_fault_t shmem_falloc_wait(struct vm_fault *vmf, struct inode *inode)
 	return ret;
 }
 
+/*
+ * Map the shared zero page read-only for a private read fault on a hole.
+ * This mirrors the zero-page path in do_anonymous_page(): a hole in a
+ * private mapping is logically all-zeroes and must not be materialized
+ * into the page cache.
+ */
+static vm_fault_t shmem_fault_zeropage(struct vm_fault *vmf)
+{
+	struct vm_area_struct *vma = vmf->vma;
+	struct mm_struct *mm = vma->vm_mm;
+	unsigned long addr = vmf->address;
+	pte_t entry;
+	vm_fault_t ret = 0;
+
+	if (pte_alloc(mm, vmf->pmd))
+		return VM_FAULT_OOM;
+
+	entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
+
+	vmf->pte = pte_offset_map_lock(mm, vmf->pmd, addr, &vmf->ptl);
+	if (!vmf->pte)
+		return VM_FAULT_NOPAGE;
+
+	if ((vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) ?
+	    !pte_same(ptep_get(vmf->pte), vmf->orig_pte) :
+	    !pte_none(ptep_get(vmf->pte))) {
+		update_mmu_tlb(vma, addr, vmf->pte);
+		goto unlock;
+	}
+
+	if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
+		ret = VM_FAULT_SIGBUS;
+	if (ret)
+		goto unlock;
+
+	if (userfaultfd_missing(vma)) {
+		pte_unmap_unlock(vmf->pte, vmf->ptl);
+		return handle_userfault(vmf, VM_UFFD_MISSING);
+	}
+
+	if (userfaultfd_wp(vma) &&
+	    (vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) &&
+	    pte_marker_uffd_wp(vmf->orig_pte))
+		entry = pte_mkuffd_wp(entry);
+
+	set_ptes(mm, addr, vmf->pte, entry, 1);
+	update_mmu_cache_range(vmf, vma, addr, vmf->pte, 1);
+	ret = VM_FAULT_NOPAGE;
+unlock:
+	pte_unmap_unlock(vmf->pte, vmf->ptl);
+	return ret;
+}
+
 static vm_fault_t shmem_fault(struct vm_fault *vmf)
 {
-	struct inode *inode = file_inode(vmf->vma->vm_file);
+	struct vm_area_struct *vma = vmf->vma;
+	struct inode *inode = file_inode(vma->vm_file);
 	gfp_t gfp = mapping_gfp_mask(inode->i_mapping);
 	struct folio *folio = NULL;
 	vm_fault_t ret = 0;
@@ -2734,6 +2788,48 @@ static vm_fault_t shmem_fault(struct vm_fault *vmf)
 	}
 
 	WARN_ON_ONCE(vmf->page != NULL);
+
+	/*
+	 * A hole in a private mapping is logically all-zeroes. Avoid
+	 * materializing it into the page cache (which would account i_blocks
+	 * and, on a write fault, still COW into a private anonymous page,
+	 * costing double memory): map the shared zero page for reads, and
+	 * zero-fill the COW page for writes.
+	 */
+	if (!(vma->vm_flags & VM_SHARED) &&
+	    vmf->pgoff <= (MAX_LFS_FILESIZE >> PAGE_SHIFT) &&
+	    ((loff_t)vmf->pgoff << PAGE_SHIFT) < i_size_read(inode)) {
+		folio = filemap_get_entry(inode->i_mapping, vmf->pgoff);
+		if (!folio) {
+			if (unlikely(userfaultfd_missing(vma)))
+				return handle_userfault(vmf, VM_UFFD_MISSING);
+
+			if (vmf->flags & FAULT_FLAG_WRITE) {
+				/* Private write: zero-fill the COW page. */
+				if (WARN_ON_ONCE(!vmf->cow_page))
+					return VM_FAULT_SIGBUS;
+				clear_user_highpage(vmf->cow_page,
+						   vmf->address);
+				__folio_mark_uptodate(
+					page_folio(vmf->cow_page));
+				ret = finish_fault(vmf);
+				if (!ret)
+					return VM_FAULT_DONE_COW;
+				/*
+				 * do_cow_fault() only releases vmf->cow_page
+				 * if @ret carries VM_FAULT_ERROR.
+				 */
+				return ret;
+			}
+
+			/* Private read: map the shared zero page. */
+			if (!mm_forbids_zeropage(vma->vm_mm))
+				return shmem_fault_zeropage(vmf);
+		} else if (!xa_is_value(folio)) {
+			folio_put(folio);
+		}
+	}
+
 	err = shmem_get_folio_gfp(inode, vmf->pgoff, 0, &folio, SGP_CACHE,
 				  gfp, vmf, &ret);
 	if (err)
-- 
2.43.7

