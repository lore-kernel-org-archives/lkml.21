Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172119;
	b=oKPYCyVDRJHQbK2SSAajvvaKq2LXFOuzzQX0HZbl9tEHczZtjPS55Cl4Gh8ffnRsbCZ9
	 dKrVABtm0KzQza+Sw9Af06UZyNYdrOhNkpOa4ReOTYZzb852Zc5U6qcbergd40CB+aPuO
	 Ryi9RBHM4FTkuNL6S6QrBTDDheV+LdfZtax9+Fekm9HCuVAepKQuTCKGx+9LABK49+9Aq
	 p3d7qBCQjpX+WyC1jxjLkFIXeAWndr7aVVI7gIh8tnGP1AuRiIyG8hUOWfNu1mFRo9W7b
	 mDL3L7SOt8lEMMXXa/VCtRGH+HgAU8Lx80fCT6xLvh9g4nDFhW1q+JSaLVxbt56AW7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172119;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=3GPq8FMV8ujGMwbLcWJN0oNjAH7VDviHg+OzMwGM588=;
	b=MHklQB08C8mWzjZWY9j6cu56EBwT3J8rD42kLF4R7W8RDYTFfuihRdOE5qDt8T5Z5CH3
	 Iz86k3c70DXmF4kRN4l5qoEyCOYKdlUNVKp5egaQZC0XnuTihoGikEOWAw3uAaLUUDzeB
	 2OAHa9L8wGnTlTTj+MoCgsRhlaQwZSeRItW/E+f0M5MY+EZr7GHkOW/rhOANGcfeieanB
	 EC9e6Bbhi8sfO1ix0sX+d+hmyVUMXnvH8vaoE8TKJxgJ/fVxx7WaAzmtcPwLlJsqkWSIp
	 030uHP9xxRyeezbofq/83orUv/KyFBEjfWHBT07+cdu/AuSPmNt8ojg7Z3NHOliFiPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8juADDs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA1B606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8juADDs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0BD61F01562;
	Sun, 13 Dec 2026 14:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797172119;
	bh=3GPq8FMV8ujGMwbLcWJN0oNjAH7VDviHg+OzMwGM588=;
	h=From:Date:Subject:To:Cc;
	b=S8juADDsZVPTbi0NHV17nvxz45TppDvsD60av8zAtjqdfsFTupbzQvp6tX5qCe1Ts
	 3Dr1hvy/lVJ0RdkjAcE/2O9QMFhLgAWBYyE5CIV0gljo01dXY2BKPqMJmrwrHHk4d2
	 2lMVwl+JHsesAmK1JUhEirR7mQHhe90/d9kTywl2VTmo4DTK4WiHqC/4nnGSI8w+Ei
	 bc3uhGljzc2orw3ahHuaQn4zIgjBWaPbHB1YCLLbi/9hCkqrH/z76oZWw0scpxvoRp
	 sxcXOl/0FraKaU6rMbvAHUsTTHLCYOjOPjjB1PL1KAb5835JcJVxDf+PI0GJXmqMSW
	 R/K4QFBgBTN/w==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Sun, 13 Dec 2026 16:28:34 +0200
Subject: [PATCH RFC] userfaultfd: drop the temporary hugetlb folio from
 UFFDIO_COPY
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
Message-Id: <20261213-uffd-hugetlb-fault-in-v1-1-11c2f8393dff@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBBFf6XM2kGTQLBuBT/ArbhI0kkTaVLJQ
 4XSfzfV5TncexbIlDxlOHULJHr57OfYgO06ME7FkdAPjYEfuGSccazWDujqSGXSaFWdCvqIkgs
 hj5b1otfQvs9E1n9+3RtcL2e4/2Wu+kGmbMVtplUm1ElF4zYVwlzCPgSM9IZ1/QLPXUBCnQAAA
 A==
X-Change-ID: 20261212-uffd-hugetlb-fault-in-623368f1939b
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Peter Xu <peterx@redhat.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev

When UFFDIO_COPY into hugetlb can't copy the source with page faults
disabled, hugetlb_mfill_atomic_pte() frees the destination folio and
allocates a temporary one. mfill_atomic_hugetlb() then drops the locks and
copies the source into the temporary folio with page faults enabled.

The temporary folio is not accounted anywhere. It bypasses the subpool,
hugetlb cgroup and memcg limits. When the pool has no unreserved pages, it
comes from the buddy allocator and ignores nr_overcommit_hugepages. A
thread holds it for as long as the fault on the source takes, and the
source can be a FUSE file or a range registered with another userfaultfd.

For example, with nr_hugepages=1 and no overcommit, 16 threads that copy
into the same huge page from a source with a blocked fault take 16 huge
pages on top of the pool.

Gigantic pages have the opposite problem. They can't come from the buddy
allocator, so when all free pages are reserved the temporary folio can't be
allocated and UFFDIO_COPY fails with -ENOMEM.

The temporary folio was added because a folio that holds a reservation
can't be kept while the locks are dropped.

Instead of copying into a temporary folio, fault in the source with
fault_in_readable() and retry the copy with page faults disabled.

Unlike the copy into the temporary folio, which faults in the source a page
at a time, the retry may never succeed: it needs the whole source of a huge
page to be present at once, which is not possible, for example, for a 1G
source in a memcg that can't hold all of it. Limit the number of retries
and fail with -ENOMEM when they run out, like UFFDIO_COPY did for gigantic
pages when it couldn't allocate the temporary folio.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-0c323c88-9e95-4ab2-a993-4753fcce30a4
Fixes: 8cc5fcbb5be8 ("mm, hugetlb: fix racy resv_huge_pages underflow on UFFDIO_COPY")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
This is an RFC because it changes user-visible behaviour.

Faulting in the source and retrying the copy works as long as the source
of a huge page fits in memory. When it doesn't, e.g. for a 1G page with
the source in a memcg that can't hold all of it, UFFDIO_COPY now fails
with -ENOMEM after a few retries. Before, such a copy succeeded if the
pool had a spare page to use as the temporary folio.

Pinning the source with GUP instead of faulting it in would avoid the
retries, but it needs a separate copy from the pinned pages, and a source
that doesn't fit can't be pinned either.

Pinning also limits where the source pages can reside because GUP
refuses VM_IO and VM_PFNMAP mappings.

Generally, anon and shmem can also use fault_in_readable() instead of
copying with the locks dropped. This would allow dropping
mfill_retry_state and its checks at the expense of an extra page
allocation.
---
 include/linux/hugetlb.h |  6 ++---
 mm/hugetlb.c            | 72 +++----------------------------------------------
 mm/userfaultfd.c        | 33 ++++++++++++++---------
 3 files changed, 25 insertions(+), 86 deletions(-)

diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 2d06d648b2f66..7e1f7e1afae52 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -144,8 +144,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			     struct vm_area_struct *dst_vma,
 			     unsigned long dst_addr,
 			     unsigned long src_addr,
-			     uffd_flags_t flags,
-			     struct folio **foliop);
+			     uffd_flags_t flags);
 #endif /* CONFIG_USERFAULTFD */
 long hugetlb_reserve_pages(struct inode *inode, long from, long to,
 			   struct vm_area_struct *vma, vma_flags_t vma_flags);
@@ -395,8 +394,7 @@ static inline int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 					   struct vm_area_struct *dst_vma,
 					   unsigned long dst_addr,
 					   unsigned long src_addr,
-					   uffd_flags_t flags,
-					   struct folio **foliop)
+					   uffd_flags_t flags)
 {
 	BUG();
 	return 0;
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da08a90fb..b0c81b6ba275c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6559,29 +6559,6 @@ vm_fault_t hugetlb_fault(struct mm_struct *mm, struct vm_area_struct *vma,
 /*
  * Can probably be eliminated, but still used by hugetlb_mfill_atomic_pte().
  */
-static struct folio *alloc_hugetlb_folio_vma(struct hstate *h,
-		struct vm_area_struct *vma, unsigned long address)
-{
-	struct mempolicy *mpol;
-	nodemask_t *nodemask;
-	struct folio *folio;
-	gfp_t gfp_mask;
-	int node;
-
-	gfp_mask = htlb_alloc_mask(h);
-	node = huge_node(vma, address, gfp_mask, &mpol, &nodemask);
-	/*
-	 * This is used to allocate a temporary hugetlb to hold the copied
-	 * content, which will then be copied again to the final hugetlb
-	 * consuming a reservation. Set the alloc_fallback to false to indicate
-	 * that breaking the per-node hugetlb pool is not allowed in this case.
-	 */
-	folio = alloc_hugetlb_folio_nodemask(h, node, nodemask, gfp_mask, false);
-	mpol_cond_put(mpol);
-
-	return folio;
-}
-
 /*
  * Used by userfaultfd UFFDIO_* ioctls. Based on userfaultfd's mfill_atomic_pte
  * with modifications for hugetlb pages.
@@ -6590,8 +6567,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			     struct vm_area_struct *dst_vma,
 			     unsigned long dst_addr,
 			     unsigned long src_addr,
-			     uffd_flags_t flags,
-			     struct folio **foliop)
+			     uffd_flags_t flags)
 {
 	const int vm_shared = dst_vma->vm_flags & VM_SHARED;
 	const bool is_continue = uffd_flags_mode_is(flags, MFILL_ATOMIC_CONTINUE);
@@ -6617,10 +6593,6 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	if (!is_continue) {
 		filemap_invalidate_lock_shared(mapping);
 		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
-			if (*foliop) {
-				folio_put(*foliop);
-				*foliop = NULL;
-			}
 			ret = -EFAULT;
 			goto out;
 		}
@@ -6654,7 +6626,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 		if (IS_ERR(folio))
 			goto out;
 		folio_in_pagecache = true;
-	} else if (!*foliop) {
+	} else {
 		/* If a folio already exists, then it's UFFDIO_COPY for
 		 * a non-missing case. Return -EEXIST.
 		 */
@@ -6670,7 +6642,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			goto out;
 		}
 
-		/* fallback to copy_from_user outside mmap_lock */
+		/* Let the caller fault in the source outside mmap_lock */
 		if (unlikely(copy_folio_from_user(folio, (const void __user *)src_addr, false))) {
 			ret = -ENOENT;
 			/* Free the allocated folio which may have
@@ -6678,44 +6650,6 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			 */
 			restore_reserve_on_error(h, dst_vma, dst_addr, folio);
 			folio_put(folio);
-
-			/* Allocate a temporary folio to hold the copied
-			 * contents.
-			 */
-			folio = alloc_hugetlb_folio_vma(h, dst_vma, dst_addr);
-			if (!folio) {
-				ret = -ENOMEM;
-				goto out;
-			}
-			*foliop = folio;
-			/* Set the outparam foliop and return to the caller to
-			 * copy the contents outside the lock. Don't free the
-			 * folio.
-			 */
-			goto out;
-		}
-	} else {
-		if (vm_shared &&
-		    hugetlbfs_pagecache_present(h, dst_vma, dst_addr)) {
-			folio_put(*foliop);
-			ret = -EEXIST;
-			*foliop = NULL;
-			goto out;
-		}
-
-		folio = alloc_hugetlb_folio(dst_vma, dst_addr, false);
-		if (IS_ERR(folio)) {
-			folio_put(*foliop);
-			ret = -ENOMEM;
-			*foliop = NULL;
-			goto out;
-		}
-		ret = copy_user_large_folio(folio, *foliop, dst_addr, dst_vma);
-		folio_put(*foliop);
-		*foliop = NULL;
-		if (ret) {
-			restore_reserve_on_error(h, dst_vma, dst_addr, folio);
-			folio_put(folio);
 			goto out;
 		}
 	}
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index d445749f97430..604ca09617aec 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -731,6 +731,12 @@ static int mfill_atomic_pte_poison(struct mfill_state *state)
 }
 
 #ifdef CONFIG_HUGETLB_PAGE
+/*
+ * A huge page is copied with page faults disabled, so its whole source must
+ * be present at once, and that may never happen.
+ */
+#define MFILL_HUGETLB_MAX_RETRIES	3
+
 /*
  * mfill_atomic processing for HUGETLB vmas.  Note that this routine is
  * called with either vma-lock or mmap_lock held, it will release the lock
@@ -745,11 +751,11 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
 					      uffd_flags_t flags)
 {
 	struct mm_struct *dst_mm = dst_vma->vm_mm;
+	unsigned int retries = 0;
 	ssize_t err;
 	pte_t *dst_pte;
 	unsigned long src_addr, dst_addr;
 	long copied;
-	struct folio *folio;
 	unsigned long vma_hpagesize;
 	pgoff_t idx;
 	u32 hash;
@@ -770,7 +776,6 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
 	src_addr = src_start;
 	dst_addr = dst_start;
 	copied = 0;
-	folio = NULL;
 	vma_hpagesize = vma_kernel_pagesize(dst_vma);
 
 	/*
@@ -850,7 +855,7 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
 		}
 
 		err = hugetlb_mfill_atomic_pte(dst_pte, dst_vma, dst_addr,
-					       src_addr, flags, &folio);
+					       src_addr, flags);
 
 		hugetlb_vma_unlock_read(dst_vma);
 		mutex_unlock(&hugetlb_fault_mutex_table[hash]);
@@ -858,23 +863,27 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
 		cond_resched();
 
 		if (unlikely(err == -ENOENT)) {
+			size_t left;
+
 			up_read(&ctx->map_changing_lock);
 			uffd_mfill_unlock(dst_vma);
-			VM_WARN_ON_ONCE(!folio);
 
-			err = copy_folio_from_user(folio,
-						   (const void __user *)src_addr, true);
-			if (unlikely(err)) {
-				err = -EFAULT;
+			err = -ENOMEM;
+			if (++retries > MFILL_HUGETLB_MAX_RETRIES)
+				goto out;
+
+			err = -EFAULT;
+			left = fault_in_readable((const char __user *)src_addr,
+						 vma_hpagesize);
+			if (left)
 				goto out;
-			}
 
 			dst_vma = NULL;
 			goto retry;
-		} else
-			VM_WARN_ON_ONCE(folio);
+		}
 
 		if (!err) {
+			retries = 0;
 			dst_addr += vma_hpagesize;
 			src_addr += vma_hpagesize;
 			copied += vma_hpagesize;
@@ -891,8 +900,6 @@ static __always_inline ssize_t mfill_atomic_hugetlb(
 out_unlock_vma:
 	uffd_mfill_unlock(dst_vma);
 out:
-	if (folio)
-		folio_put(folio);
 	VM_WARN_ON_ONCE(copied < 0);
 	VM_WARN_ON_ONCE(err > 0);
 	VM_WARN_ON_ONCE(!copied && !err);

---
base-commit: 1bfff9916632e78274678a161cd701e73af2957a
change-id: 20261212-uffd-hugetlb-fault-in-623368f1939b

--
Sincerely yours,
Mike.

