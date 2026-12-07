Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677654;
	b=uul1e9zUCy2Nb6Ha8uSq7R4mGEj57QLQlRpN7AAaqEQKX89WgAvp38ahiNy2B2KtxUoO
	 4tHOkWkAK+7bTXBVyYnt1Kn23IbU+w7jYki8KbA/xji7EeUTx3sVLO8XZrkM0wAtTVJQy
	 1GC40Xt24ArFLa69HLFkIaIqy4lP/Tm4oadcZXq+Qc4xaer6PIs0fuIrxlMwN+ryANzEn
	 SdcIpj/5iI4rJp6PFkybsDbpLvAuidWXJNr2gT8PgytOOs+qLFkHkkFKxP55fU98jhU8H
	 XlewUH52A2Zg/eRCUC0jns/My28bvMdEApEp2T+HZ3K72D8mlasVkkjvE68gI/OJlHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677654;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aqOOGU5PLf0Zc5JnsinqCYlMUJv/dYoGaz8C5b09kds=;
	b=XvsOrssGtEqxnsBQ/2YFIZsckSDJMmMff0tt8YOfFsg3bKGOgXQ0b5O5mb0PL4Eo6oyF
	 s7R6nGhsUyamiYUEkxj83xvR4AAA/JdA1OsxDYC4gyfxxEgNDj07vhC6B4/S9fWDA+A//
	 GFYdHeQC3TO4CxRvU0qBZLu+P1PZrCiUXPQ8RtQIzM8cf+nxVB7oYlvEhaqJEjB5UmHQj
	 QpWrpMBtlb7CHlC0KS0D19IGAKacybct/qNLlpK1DlKp2woONioSjv5Y9a/M0WxqustmY
	 y/rcAn2HsRCZ8R8k4B9xfGRRztIy4PuLoR9q5LhA7G81zwlzKLDotucwb/K1W5c+jpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nrFCYrlq;
	arc=none smtp.remote-ip=91.218.175.33
Received: from mta0.migadu.com (out-33.mta0.migadu.com [91.218.175.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBEF606A697
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBEF606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nrFCYrlq
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1hL1aKABrueHW8TDQSJ/i+1vjavt8xHKO4K3f1uV0Yk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796677650; v=1; x=1797282450;
 b=nrFCYrlqF/PdNjzzzlcnpr7n68j6462Au1e1Ssmlz7SskxEmigz75jHcC+H35qYN6e08PPUj
 TlDKGXFfNZZhRxVJM0HhtoQS7WC3sxrluriW9N520KYtbbLnVtaEZAetp9b06CjLrOoRM7J07+f
 rFPIIA6ggyRkavfeG4hdAKAA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f1425913bb0d5f74;
	Mon, 07 Dec 2026 21:07:27 +0000
X-Mizu-Trace-ID: f1425913bb0d5f74
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	chrisl@kernel.org,
	kasong@tencent.com,
	shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	alex@ghiti.fr,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
Date: Mon,  7 Dec 2026 13:07:23 -0800
Message-ID: <20261207210723.703678-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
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

Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
synchronous devices") made the allocator take free clusters before
nonfull ones on non-synchronous devices, so that the slots of a reclaim
batch are contiguous and their writes can be merged.

With zswap, swapout normally doesn't write to the device, so there is
nothing to merge. But slots still pin metadata: a cluster keeps its
swap and memcg tables until all 512 of its slots are free, and the
zswap xarray needs a node for every 64-slot range with an entry.
Preferring free clusters spreads long-lived entries across the device,
so the metadata grows with the device size rather than with the amount
of swapped memory.

On a Meta production host with a 256G swapfile behind zswap, replaying
two hours of swap slot allocations and frees with free-first populates
more than twice as many clusters as nonfull-first, ~180M of extra
metadata, and it is still taking fresh clusters at the end. Left
running, it would populate the whole swapfile, for 640M of swap tables
alone.

Let's treat zswap like a synchronous device and fill nonfull clusters
first when it is enabled. Discard devices keep spreading their writes.
The cost is that pages zswap still sends to the device, on a rejected
store or on writeback, may merge less well.

In a VM with a 768M swapfile and a mix of short- and long-lived swap
entries, free-first ends up with all 384 clusters populated; with this
patch, 129 are, against the 122 needed.

zswap_is_enabled() can change at runtime, so evaluate the policy once
per allocation attempt. Otherwise, a toggle between the two checks in
cluster_alloc_swap_entry() could skip the free list entirely.
---
 mm/swapfile.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index d59fa82208620a..76cae521135cee 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
 
 /*
  * Prefer a new cluster over a nonfull one if the device needs discard, to
- * spread out the writes, or if it is not synchronous, to keep the slots
- * of a swapout batch contiguous so that its writes can be merged.
+ * spread out the writes, or if swapout writes directly to an asynchronous
+ * backing device, to keep the slots of a swapout batch contiguous so that its
+ * writes can be merged.  When zswap is enabled, swapout stores pages in memory
+ * rather than submitting contiguous device writes, so reuse nonfull clusters
+ * first to avoid fragmenting swap tables and zswap XArray nodes across the
+ * entire swapfile.
  */
 static bool swap_prefer_free_cluster(struct swap_info_struct *si)
 {
-	return (si->flags & SWP_PAGE_DISCARD) ||
-	       !(si->flags & SWP_SYNCHRONOUS_IO);
+	if (si->flags & SWP_PAGE_DISCARD)
+		return true;
+	if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
+		return false;
+	return true;
 }
 
 /* Try use a new cluster for current CPU and allocate from it. */
@@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	struct swap_cluster_info *ci;
 	unsigned int order = likely(folio) ? folio_order(folio) : 0;
 	unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
+	bool prefer_free;
 
 	/*
 	 * Swapfile is not block device so unable
@@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	}
 
 new_cluster:
-	if (swap_prefer_free_cluster(si)) {
+	prefer_free = swap_prefer_free_cluster(si);
+	if (prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
@@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 			goto done;
 	}
 
-	if (!swap_prefer_free_cluster(si)) {
+	if (!prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
-- 
2.53.1-Meta

