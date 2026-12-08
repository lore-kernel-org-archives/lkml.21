Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707805;
	b=ucDnjdidY8a0b2OHNt2b+wclGLjl2S/B5eFVMs7Rip+ti1SyggAa1EoMXw6yeSHum0ci
	 2Ii1CS8NsPYEysya8hjSKhLsOB7pObFwbQh0MLt9Xs4dlvT+r59Zq1ArqCH6LqPvjpPgI
	 BrCEbqEEi1EKzzycDSlnU4mfMAeGgXZYDTGC6AZ4XlBn/CDvLF9JShFZrxpp9pX7QcG1t
	 RDJETgWrriK9uRFqxCO2GWRWKVDPONrNKgqHtvkLEz53GFZtwvAX/9uvdwzBwP4CjwWHd
	 uz4rowwgtuwk3vHva7zKFXy/+U3KwTyqZpD7jeFs46DoXBcsnlJE3lPsfIDXCEjaVkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707805;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0HrEiBUvkAltBhFwwMuwEpP2u6fNhUfptyS8P5yvVbg=;
	b=Bdhp6QyNWYm/Z7Pc/c53BfvxYP9MyAlXfItBqjIUro9I58dZIahkgCXi6Cux3MM/7Wzz
	 Tph+ECD6n2enwpqlGfXRY2Hz5S3esqKaqTXg8ePK1DvIu11gntScG3rWxUEBpk6JfEGON
	 B9bbdge6yU6iWmiBIJFVH4p2AB+3AogdoOUQfuSmob1++U/pJT+9BC27Uk9igbnPtSCtN
	 dyXsR02Oct6oBJ46sB3HZLS+M5DefRxLxqawrYL6CDg93ZhR/tpq3KRmmj4cjwD+OReZP
	 fYBJQUzQWw+7AhP1Kyg4c6bsmcuY0TNeJLrRRjJBAEA7NnfkogPEtnSBeyPPEK45Ajw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FN7QlOIx;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EC2606A681
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4EC2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FN7QlOIx
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796707802; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0HrEiBUvkAltBhFwwMuwEpP2u6fNhUfptyS8P5yvVbg=;
	b=FN7QlOIxzmGIgfEzB+YWyCw5R8s310DAUUUmUV6MIRxUdHqtNtT4zHCqgS+wqwKNyDYY7HImMDo7+glQR8rMcGrLGzxF3e5cuwoaXmCIxCoPu8s9gT4OWd5voZ5ecUB66x5bYv9AxMsXHBmhnrovaW1E/7xOMVW9kRLAtjHcG2s=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGfixO7_1796707800;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGfixO7_1796707800 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 13:30:01 +0800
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
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] mm: shmem: poison the full folio range on swapin error
Date: Tue,  8 Dec 2026 13:29:42 +0800
Message-ID: <5f47be772b4dda51863ead86bf4f331fd4075b17.1796703590.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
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

Validate and poison the full folio range under the xarray lock before
releasing its swap references and updating accounting.

This issue is hard to hit in practice, so it's not urgent.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d56c15f0-6bb7-4cb0-8a5c-716115caab8d
Fixes: 5c241ed8d031 ("mm/shmem, swap: improve cached mTHP handling and fix potential hang")
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 36 ++++++++++++++++++++++++++----------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 43950f087701..315070c33e6d 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2474,18 +2474,34 @@ static void shmem_set_folio_swapin_error(struct inode *inode, pgoff_t index,
 					 struct folio *folio, swp_entry_t swap)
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
+	XA_STATE_ORDER(xas, &mapping->i_pages, index, folio_order(folio));
+	swp_entry_t swapin_error = make_poisoned_swp_entry();
+	const unsigned long nr_pages = folio_nr_pages(folio);
+	swp_entry_t iter = swap;
+	void *entry;
+
+	xas_lock_irq(&xas);
+	xas_for_each_conflict(&xas, entry) {
+		if (entry != swp_to_radix_entry(iter)) {
+			xas_set_err(&xas, -EEXIST);
+			goto unlock;
+		}
+
+		iter.val += 1UL << xas_get_order(&xas);
+	}
+
+	/* Require complete coverage by the expected swap entries. */
+	if (iter.val - nr_pages != swap.val) {
+		xas_set_err(&xas, -EEXIST);
+		goto unlock;
+	}
+
+	xas_store(&xas, swp_to_radix_entry(swapin_error));
+unlock:
+	xas_unlock_irq(&xas);
+	if (xas_error(&xas))
 		return;
 
-	nr_pages = folio_nr_pages(folio);
 	folio_wait_writeback(folio);
 	folio_put_swap(folio, NULL);
 	swap_cache_del_folio(folio);
-- 
2.47.3

