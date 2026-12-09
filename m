Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800281;
	b=zr9FjmxuH045Hbov29eNXzXFeJ9wrYzA0QJNG9yr87V8Tu9PTDIWfozgr47oe9I+lshB
	 O+W+0/5PheKYVfo+ioAv6PomFef1+79lB+VRYgnFAm3wa2F0W0D86AsN31xoLG/5kmzoH
	 6YNi5nruUTInS8p0nUDg28O8G+LNkyZ/M4Xr3juChGisMRPXevA6YwFZ4UBlFczF5K8BD
	 DyCLgpEw1U89z4l+7IwU2thvlnQhMYyPG4ZyEb04yjn7Wqnfl6XBP3V7v4mO5/HreMwH0
	 5VKVlzCOIi2a50qQIEH2wFKMR42QOlcPzI/mXz9Hea0OjXHPul4EeSthl9qYkNj6xxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800281;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zvvy/cOXz2rht/oFg5mXyIZhmJcYmyRq3bX/pcQYyds=;
	b=As6pB0pwAmLuhe++XaTHUU7WcUIRhBL2cCaJkpohzplmzkrAFAbk23nwvAqrkB3fnC6F
	 Ox69H5QaFpDyApPyp8FLpvqRRqyYFMVd71pPhQF6hOP5PyiZknXuQE2ntnpTuHR2q2Tvo
	 vtKxt0VoRposrgW9ummFKC5btvRpA9ycqXk+UWe6MPdBLRVh7DF2lfwnwqlFXmVesiDDj
	 uZH/8ny6Cm3iWZYv0T6xQGhZT+5W4Ye6pvUvX/FQKGG2M304ua3LlKfbcXwE1f7nJ70rQ
	 2I4JGxSHceBEhQalpxD6k8cLdvcYu4PLGinxiMDimMCjiBT3uKAnVCnwBxCAp7TDjmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ykU4BC1A;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA3F606A699
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA3F606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ykU4BC1A
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796800269; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Zvvy/cOXz2rht/oFg5mXyIZhmJcYmyRq3bX/pcQYyds=;
	b=ykU4BC1AMXqL/scM8INJ/t6FvYXbLOrtQjZ1Lr8wCTcCnt8vDvMfl8sFebh9H7O81GoTw2ckWPjnBBvZHXYZSgdzilTEGS0rp5KF5qROe2IG5OB+oofq68qneBkywFuN03+5R059wpBVxVnfSXYDWXGIBL+pnwDX7xLoU1VdXIE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R221e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGsNgM6_1796800267;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsNgM6_1796800267 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:11:08 +0800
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
Subject: [PATCH v2 2/4] mm: shmem: poison the full folio range on swapin error
Date: Wed,  9 Dec 2026 15:10:48 +0800
Message-ID: <79f1f08b14883e5645f76c07cacacdc1eb0355db.1796799525.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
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
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 64 +++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 49 insertions(+), 15 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index b2907c5cbe7b..69e77cbea3cd 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2470,22 +2470,43 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
 	return error;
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
@@ -2494,6 +2515,8 @@ static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
 	 * for the freed swap pages.
 	 */
 	shmem_recalc_inode(inode, 0, -nr_pages);
+
+	return 0;
 }
 
 static int shmem_split_large_entry(struct inode *inode, pgoff_t index,
@@ -2731,8 +2754,19 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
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

