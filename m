Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866616;
	b=yVS4AEDs2STWdNYBujQcJIQK348G5JOa+1IiDTvWKO//EZeXmEvIWTkLQNo6f+ZtOkzk
	 7+RS6k69HJtv/s/PODFvVMpeCN+AKjx+UgDTmvu3mAa9jCPnLqLswwsSXecqiwYkBRfVy
	 ehSVjBTnUUm2lBkO/KTsNuXIyYHfCXPkiMFmR9pEi0ly/StuPgovgy2MVSxqOxz1r41IU
	 nEbjnjrTd9FErj8PqeXb5Zzz2/oruHCFwwJNFFB5Byurk7AQknQ4ZnEUfTOrfB543yoSq
	 x2GJ4sKaCq7Ueh4SzKVIsQB6BqAdL54+ZUIEqcbPYSHso6LtkfebIJfD6I8lbceX/Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866616;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OQLsK2Zbwr6JvaIk0XlgjO9AiVDXh6PEucwGAI15k8E=;
	b=yQrEfPlDDlE+lX0m4ipAKb7ZaO/UeC0XhrN+0tcANZ/UYiPHUS2xs5Q2R5gO0eVnejdK
	 QBeXsUVGcaREo6ML/6hmly8RGFnhiZ6JWTyz+nWH301GlEMC0Nzz18B0FthNdDLKMzI6b
	 N+hI2gX6E6sp9G8pPaTUHb/fmMzgUnqowZuwGD3vkYAY73M30eKegytNAvrwUcefewL6H
	 KXpGGlc+/j8Kn86I9hvyYoWc7PN+CE6u1ury/UtSRl0wMke17eolcb1Q3VXj57Vtsb4rq
	 nUeMmuWwviOC3y+VUU1xay+UicNJtnz4ADIozmpxtLCKOIOh1bJynmBEKGKO2VUx3fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eDOavxGI;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93D9606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E93D9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eDOavxGI
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866613; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=OQLsK2Zbwr6JvaIk0XlgjO9AiVDXh6PEucwGAI15k8E=;
	b=eDOavxGIXA6iBFx1YC0WmJh2h2n1v4aVeRAY7bOS6N6gLjE/HuGGdGuKOQLLRfrKB/GaBfYBAnSoDmFaI366K0ay2HklcuD3rrUWmLLeD7spMu09UfQmC8iTvdm+ElEU77uwVnLk8Hqzyo9pJRuvzxt7F0qYRn6N7Lb7aK/rwzg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGuxupC_1796866611;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGuxupC_1796866611 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:36:53 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/4] mm: shmem: poison the full folio range on swapin error
Date: Thu, 10 Dec 2026 09:36:35 +0800
Message-ID: <cb7e57dbeb20f8bf734bb96954665c8436a9304d.1796866196.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
References: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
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

shmem_set_folio_swapin_error() can poison a large swap entry, but drops
swap references and accounting for the entire cached folio. If the large
swap entry has been split, the remaining entries refer to freed swap slots.

A possible race is, initially, S is an order-2 large swap entry and the
swap cache is empty. On synchronous swap devices, three swapins of the
same index can race:

  CPU0 (stale order)      CPU1 (allocation)      CPU2 (split)
  read order=2; pause
                         locked order-0 folio
                                                find order-0 folio
                                                split S -> S..S+3
                                                wait on order-0 folio lock
                         memcg charge fails
                         delete/unlock order-0 folio
  resume with order=2
  allocate order-2 folio
  swap read fails
  head S still matches
  poison only S
  drop refs for S..S+3

The large swap entry retains [poison, S+1, S+2, S+3]. Later accesses can
use stale swap references, and freeing them can decrement info->swapped
again.

To fix this issue, validate and poison the full folio range under the
xarray lock before releasing its swap references and updating accounting,
as shmem_add_to_page_cache() does.

Additionally, propagate the -EEXIST caused by a concurrent large swap
entry split and hole punch from shmem_set_folio_swapin_error() to evict
the mismatched folio and retry, so that a !uptodate large folio does not
remain stuck in the swap cache, causing later accesses to the remaining
pages to keep failing with -EIO and swapoff to spin forever in shmem_unuse_inode().

This issue is hard to hit in practice, so it's not urgent.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d56c15f0-6bb7-4cb0-8a5c-716115caab8d
Fixes: 5c241ed8d031 ("mm/shmem, swap: improve cached mTHP handling and fix potential hang")
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 64 +++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 49 insertions(+), 15 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 40fa7e3e507f..50ebd49a0cc7 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2469,22 +2469,43 @@ static void shmem_replace_folio(struct folio **foliop, struct folio *new)
 	folio_put_refs(old, nr_pages + 1);
 }
 
-static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
-					 struct folio *folio, swp_entry_t swap)
+static int shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
+		struct folio *folio, swp_entry_t swap, gfp_t gfp)
 {
 	struct address_space *mapping = inode->i_mapping;
-	swp_entry_t swapin_error;
-	void *old;
-	int nr_pages;
-
-	swapin_error = make_poisoned_swp_entry();
-	old = xa_cmpxchg_irq(&mapping->i_pages, index,
-			     swp_to_radix_entry(swap),
-			     swp_to_radix_entry(swapin_error), 0);
-	if (old != swp_to_radix_entry(swap))
-		return;
+	XA_STATE_ORDER(xas, &mapping->i_pages, index, folio_order(folio));
+	swp_entry_t swapin_error = make_poisoned_swp_entry();
+	const unsigned long nr_pages = folio_nr_pages(folio);
+	swp_entry_t iter;
+	void *entry;
+
+	gfp &= GFP_RECLAIM_MASK;
+	do {
+		iter = swap;
+		xas_lock_irq(&xas);
+		xas_for_each_conflict(&xas, entry) {
+			if (entry != swp_to_radix_entry(iter)) {
+				xas_set_err(&xas, -EEXIST);
+				goto unlock;
+			}
+
+			iter.val += 1UL << xas_get_order(&xas);
+		}
+
+		/* Require complete coverage by the expected swap entries. */
+		if (iter.val - nr_pages != swap.val) {
+			xas_set_err(&xas, -EEXIST);
+			goto unlock;
+		}
+
+		xas_store(&xas, swp_to_radix_entry(swapin_error));
+unlock:
+		xas_unlock_irq(&xas);
+	} while (xas_nomem(&xas, gfp));
+
+	if (xas_error(&xas))
+		return xas_error(&xas);
 
-	nr_pages = folio_nr_pages(folio);
 	folio_wait_writeback(folio);
 	folio_put_swap(folio, NULL);
 	swap_cache_del_folio(folio);
@@ -2493,6 +2514,8 @@ static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
 	 * for the freed swap pages.
 	 */
 	shmem_recalc_inode(inode, 0, -nr_pages);
+
+	return 0;
 }
 
 static int shmem_split_large_entry(struct inode *inode, pgoff_t index,
@@ -2739,8 +2762,19 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 failed:
 	if (shmem_confirm_swap(mapping, index, swap) < 0)
 		error = -EEXIST;
-	if (error == -EIO)
-		shmem_set_folio_swapin_error(inode, index, folio, swap);
+	if (error == -EIO) {
+		int ret;
+
+		/*
+		 * Propagate -EEXIST to evict the mismatched folio and retry, in case
+		 * a !uptodate large folio remains stuck in the swap cache, causing
+		 * later accesses to the surviving pages to keep failing with -EIO
+		 * and an endless swapoff retry loop.
+		 */
+		ret = shmem_set_folio_swapin_error(inode, index, folio, swap, gfp);
+		if (ret)
+			error = ret;
+	}
 	/*
 	 * A large folio that does not fit the mapping, e.g. because its swap
 	 * entries were freed and reused, would be found again on every retry.
-- 
2.47.3

