Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844928;
	b=szWBTVww3Ti1crgsxUGfkfxMLmPRBnoGNM3MS12yIUdSRgq9Fud171/LosO6f+7kbf5r
	 5CQIQKu4gQ3XkeD4c0BpnficLBJFspj8yxnuRQRLnwN+g4Z5PS8AlW5Dfu+9wpEBce+bm
	 TmPmQIpH8NyCbiiyvkoJKfXOkSi2HNG7UytsMc//g/mWBIhLIhWkg27Eq9/NJRhtzPiNW
	 L2ecQxyyRAbRtzUtn2n8v4AiGq8XvawNKzAiZZtKe2Af/A1Ehg7UAQYnNECRw+3kaciof
	 dU0wDb+o6G0rktp/U29SHBt89dNYSAXhDje/CE5g/sShv3n+nAajCA86rKrO8kcnwaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844928;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ckLeWbPcJlLRX7MbiZoGx+QjGhyLIBANTTvhaxBteA=;
	b=4byPAO7ogQTqKkZtLdrFrucDrhuBNK7IRuV9FzoRNFAHRMynDFNuBYS4AtUGM9HXZlcq
	 HauU01jmmQ3omvTsO0P97dCygoV/bRhjoaKZ00/XLZwGXknK7ZeQ8DHxY+eWpicDHpdGO
	 /KwLxFaxxt4DbYE0kEGsQSXoyGdsVzIm2IDOQjb6Sr9vvn0hY1H0Scz4cT18j7K8UPOAU
	 gqf4idmbJ+fS+Jw7wFewoMTZVWB1jPtRFfi0hE4nYyf4ZBeQ48aWBowpwnA/JYIQWtl89
	 iZIvMGRQ6ZL0Tn4eO6ZmchDg3DD1Q5hXGp8G3s0mvDHZ9vpa3+aNnuVqN8EeclEQzYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DBvQdXrI;
	arc=none smtp.remote-ip=91.218.175.223
Received: from mta0.migadu.com (out-223.mta0.migadu.com [91.218.175.223])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F1A606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DBvQdXrI
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=B3sy9lZrDsoZuZd0fQMTPqfohZns+L2tIFUQs8UgjNs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796844925; v=1; x=1797449725;
 b=DBvQdXrInfRjblDsWj6WTNdLjOwDKaqCXAUpHCcwbabsmn9uSdAhLnPylbMP5atJMJCzu1fg
 PE+67WsmeEpAnozb2qspilmAwAdDW6pU+kX6gmTYEU7/AgPz4fRx4H5N9nOH0SkwoqeOodb5eZq
 nwVXi41JmV2mby8Ao4wXULhc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 207b89e21c38db7a;
	Wed, 09 Dec 2026 19:35:20 +0000
X-Mizu-Trace-ID: 207b89e21c38db7a
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	Meta kernel team <kernel-team@meta.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/4] mm/memory: free the swap cache folio that a KSM copy leaves behind
Date: Wed,  9 Dec 2026 11:35:03 -0800
Message-ID: <20261209193504.737094-4-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209193504.737094-1-shakeel.butt@linux.dev>
References: <20261209193504.737094-1-shakeel.butt@linux.dev>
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

When do_swap_page() finds a swap cache folio that it may not map,
ksm_might_need_to_copy() gives it a copy to map instead. This happens
for a KSM folio that lost its stable node or while KSM is unmerging, and
for a folio that another process mapped into an unrelated anon_vma.
do_swap_page() maps the copy and drops the swap count of the original,
which stays in the swap cache. If that was the last reference to its
slots and nothing maps it, the original is an orphan. Only LRU reclaim
would free it, and with it its slots and their memcg ID.

This happens to KSM pages that unrelated processes share. After the
page is swapped out, the first process to fault maps the swap cache
folio into its own anon_vma. If that process exits, every later fault on
the slot by an unrelated process gets a copy, and the last one leaves
the original behind.

Free the original with folio_free_orphan_swap() while it is still
locked; if it is under writeback, that queues it. The check covers all
slots of the folio, because one of the sharing processes can swap the
slot in as part of a large folio, and the copy takes only one page.

Two unrelated processes share 4,096 KSM pages, which are swapped out.
One faults them in and exits, then the other faults them in. That left
4,096 orphans before this patch and none after. The test used only
small folios.

Fixes: 5ad6468801d2 ("ksm: let shared pages be swappable")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/memory.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..5bde063857f7 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5369,6 +5369,12 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 
 	folio_unlock(folio);
 	if (unlikely(folio != swapcache)) {
+		/*
+		 * The copy is mapped and the slot's count was dropped. If
+		 * nothing maps swapcache and its slots have no references
+		 * left, only reclaim would remove it from the swap cache.
+		 */
+		folio_free_orphan_swap(swapcache);
 		/*
 		 * Hold the lock to avoid the swap entry to be reused
 		 * until we take the PT lock for the pte_same() check
-- 
2.53.1-Meta

