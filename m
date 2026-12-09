Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844922;
	b=0/SlZpxMmF89ysMcUyMDVAXPffC1VzaWJi4+V2l0EOolqbrQy2fsiTTLYF+oHQAjkAjn
	 o2EZjJEEqE7/JEuoo33RvUqbIjBwde41IRdGSBMKbNDEu5h6l+aOFFm4RtqCtR9zSakYT
	 rQZXnb99Zkbq7MmPyWYnhC1krUgRX2bTdKapMtg/OsgM5m0zr3F4/uSFkaDxQZQxaxfhl
	 /RhH+vjuuBpq8I360gNJ107UnYqgMzemBn9O7KmIZgNL02FqzPg4nwYGITPvxRT5fgGvv
	 b4fNyl/4MQwGAj29ESX8S6aBYXzOHaQez4HyAtevaxvx+8SfVPUcBOeMZ/z+Xo6pE+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844922;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w+yhBrWxeMHi7aW8Im71Amb1/KnNqOYS77VvpvmfaZ0=;
	b=lrimgZjLylJkwpmixLEuc4qbJg9EGmef1raVDvngzURvq6CZ3JmJYp+vQ/cU/OUg3S+U
	 A0rkXTiqiNhJwdKsl0T2N7h/PGgdaXLTJW/UO0IrolRoF+ahM2Vd/TCUFoSatbRB3R+/U
	 tVYLjZ+yxlEZNkyvV3iGY/Wz0LcB4coWz48nbE8huTCyfLVtpgnG+g+Z2AtXCFd+M8djA
	 N2xUd+fC+c1HxOoMzRKbPqQ20GQzKD51xfSb7jm6RKDKspUdD+g00vFGckC/MjfzJcWpo
	 5WO9aqWIEDsEYHOFZtTWFHydVpLMIo0wgDVfoM81oAWVWt9RaJGIjacSdip7ghOwNaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AHH409tN;
	arc=none smtp.remote-ip=91.218.175.218
Received: from mta0.migadu.com (out-218.mta0.migadu.com [91.218.175.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E104606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E104606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AHH409tN
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l9qy2tBy8rDIePnvBhMmRYvWQzzPw8Bg0nA4KABobbM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796844919; v=1; x=1797449719;
 b=AHH409tN/hKXFtMBwoKP43DK4ubL+tm+XzwxMie/ApybRC7SsiGLLvr+lBsxmy6A1imgH0QW
 dzHrSt/jyBqlPFZ9KR1hsWFswkBhrUL7RdphAEihNY7UO2hEDCG0mSFZy9FbXYMlm5e5lyw9E3j
 iCE6G+4xyo7Ls1QINlfpRZjc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 14a60d965402256e;
	Wed, 09 Dec 2026 19:35:16 +0000
X-Mizu-Trace-ID: 14a60d965402256e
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
Subject: [PATCH v2 2/4] mm: free swap cache that migration or a split leaves unmapped
Date: Wed,  9 Dec 2026 11:35:02 -0800
Message-ID: <20261209193504.737094-3-shakeel.butt@linux.dev>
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

Migration and large folio splits replace the PTEs of a folio with
migration entries, and remove_migration_ptes() restores them afterwards.
Zapping a migration entry neither drops a swap count nor calls
free_swap_cache(). So if the process exits in between, the folio comes
back unmapped. If it is in the swap cache and its slots have no
references, it is an orphan that only LRU reclaim frees. This goes back
to when migration switched from swap entries to migration entries.

Free the swap of such a folio at the end of remove_migration_ptes(),
with folio_free_orphan_swap(). Every caller holds the folio lock, and
the folio is not under writeback: migration waits for writeback or gives
up, and a folio under writeback is not split. So the swap is normally
freed right away. The rmap walk also sees the PTEs that fork copied, so
nothing can map the folio again after it, except KSM for a KSM folio,
which is safe.

Splits have one more gap. __folio_split() frees the swap of unmapped
after-split folios, but not of the one it hands back to the caller. And
a folio that was already unmapped, such as a THP swapped out whole, is
split without remove_migration_ptes(). So if part of such a THP was
unmapped while its other slots were still in use, the folio the caller
gets back can be an orphan. Run the same helper on it in
__folio_split(). It has no slot references, and no caller needs it to
stay in the swap cache.

In a VM with 1,200 short-lived cgroups under global memory pressure, the
migration check found 0 to 12 orphans per run. A THP that was swapped
out whole, then partly unmapped and split through debugfs, left an
orphan before this patch and none after.

Fixes: 6c5240ae7f48 ("[PATCH] Swapless page migration: modify core logic")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/huge_memory.c | 10 ++++++++--
 mm/migrate.c     |  9 +++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 15acb509d3e4..4f1912ce8b5e 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -4450,6 +4450,14 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
 	 */
 	for (new_folio = folio; new_folio != end_folio; new_folio = next) {
 		next = folio_next(new_folio);
+		/*
+		 * Free the swap of an after-split folio that nothing maps and
+		 * whose slots have no references, the one kept for the caller
+		 * included: an unmapped folio is split without
+		 * remove_migration_ptes().
+		 */
+		if (!ret && is_swapcache)
+			folio_free_orphan_swap(new_folio);
 		if (new_folio == page_folio(lock_at))
 			continue;
 
@@ -4459,8 +4467,6 @@ static int __folio_split(struct folio *folio, unsigned int new_order,
 		 * lru_lock, so we defer folio_put() on tail pages until
 		 * after the split completes.
 		 */
-		if (is_swapcache && !folio_mapped(new_folio))
-			folio_free_swap(new_folio);
 		folio_unlock(new_folio);
 		folio_put(new_folio);
 	}
diff --git a/mm/migrate.c b/mm/migrate.c
index d033f149d696..997e86748ce4 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -494,6 +494,15 @@ void remove_migration_ptes(struct folio *src, struct folio *dst,
 		rmap_walk_locked(dst, &rwc);
 	else
 		rmap_walk(dst, &rwc);
+
+	/*
+	 * If the process exited while the folio was unmapped for migration
+	 * or a split, no PTE points to it now: zapping a migration entry
+	 * neither drops a swap count nor calls free_swap_cache(). Every
+	 * caller holds the folio lock, and the folio is not under writeback,
+	 * so this normally frees the swap right away.
+	 */
+	folio_free_orphan_swap(dst);
 }
 
 /*
-- 
2.53.1-Meta

