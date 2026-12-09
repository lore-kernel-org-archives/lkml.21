Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844935;
	b=NtN3WxxkPTlp6dsi+WbE7QcFnVTltrzCEGrP8g48ERGUMs+XgTylf4ZZxlxemcsXqCZ/
	 LS6MeBwjlgrfXDaF8FNtpndzl85/eEt25bkY2Qn3Z1iBUc2oFxBWevYpB9wk6vqldN9jp
	 hWl3End0Qbdsy826O8T4DUe5jK9IIvHS/tH1wLKCLetiKPu4t6YP3rkwKtZ9rNnXXqfnK
	 3tRSFPbunTAbTapUbdrhS5oIhZWKaiFRCUPfb8twJemKVw57diEXGxe95e7AAXdvcwuRo
	 RaJckl4g7oLU27SQrPlu65HMrj5LB4nZCvZOAUssp2jTKgeIovDzawXCdFHnCMYPdmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844935;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cP7hzRvhN8P4XTqyA0HzxSCj8JZFY4iBUinhV1VzVhA=;
	b=19X7vGlDW1GRAz/iahGWQpfMXAjGgc1oQ16EMivfrFZbg2jJwhGEu10uecyLvE8c1g+e
	 smoZIsq/fDnagdOdJEwi88Zi+hxqstujCejc6SscLbmwur75pc6L1lMouhxTFp1wNj4zE
	 hKtW5V8LpHl1jM9CmAv8bJhevSXyQnA9NaDD5lLFEpgmuGQWCP0kd6s3xM5AyjenZpEdS
	 Ni2+6oaWHnaZIpl6QFdijMDkwNceNyQGiqB6fKsgA0ff+xlTIYg35c7KslnE4gfqCY0ZD
	 42Gjyskxzwp7Z4PZn+yWcqYPqiDSU8N9IACU8CsO1e4baV1d0wNubF4FZII7Q/78WBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="fw/xxtz2";
	arc=none smtp.remote-ip=95.215.58.218
Received: from mta1.migadu.com (out-218.mta1.migadu.com [95.215.58.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38307606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38307606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fw/xxtz2
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Tep7WQOWyu6sndrOWzghsjrG/uDn72Y17cLxBxWe1qk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796844932; v=1; x=1797449732;
 b=fw/xxtz2ewWf0uvlJF2rWj3QK/A18kRLZuyF6RKI4vXc+KuO7cBt63NsNBgVVSmHRMpDN0bR
 Wg556MN8i1grM0QxVXZrnnBjK/A78ZVvoftclUjGclwAq7n9PuVPaAlntZXw/lDY1fLdAdsUxGb
 OnBRi13f5SKRT4oppe5DTkP0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d6a6e82c1c391a6e;
	Wed, 09 Dec 2026 19:35:27 +0000
X-Mizu-Trace-ID: d6a6e82c1c391a6e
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
Subject: [PATCH v2 4/4] mm/vmscan: don't give swap to an anon folio that nothing maps
Date: Wed,  9 Dec 2026 11:35:04 -0800
Message-ID: <20261209193504.737094-5-shakeel.butt@linux.dev>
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

When a process exits while reclaim has some of its folios isolated, the
folios lose their mappings, but reclaim's reference keeps them alive.
shrink_folio_list() still gives such a folio swap. If something else
also holds a reference, such as the exiting task's TLB gather, pageout()
returns PAGE_KEEP. The folio then goes back to the LRU in the swap
cache, unmapped and with no slot references. No swap count ever dropped,
so nothing queues it. It is an orphan from the start, and keeps its
slots and memcg ID until reclaim comes back, which may not happen below
a cgroup protected by memory.low.

In a VM that runs short-lived cgroups under global memory pressure, 53
of the 64 orphans left after three runs got their swap this way, 51 of
them from kswapd.

An unmapped anon folio that is not in the swap cache has no page table
or shmem entry pointing to it, so don't give it swap. If reclaim holds
the last reference, free the folio right away, like a lazyfree folio:
it counts as reclaimed and does not go back to the LRU. A KSM stable
node holds no reference, so this covers KSM folios too. If something
else still holds the folio, it is kept or activated as before, and is
freed when that reference goes away; under MGLRU, the retry of clean
folios in evict_folios() can then free it. The check runs right before
the swap allocation, after the split of a partially mapped folio, so it
also catches an unmapped first page of such a folio. Its tail pages are
counted when they come around, as on the other paths after a split.

The last mapping can also go away after that check, while reclaim holds
the folio lock, so the exiting task's free_swap_cache() can't free the
folio. So check again after the unmap step: if the folio got swap in
this pass and is now an orphan, free its slots with
folio_free_orphan_swap() and keep it.

shrink_list() in Linux 2.6.12-rc2 already allocated swap before checking
page_mapped(), so there is no Fixes tag.

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/vmscan.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5f95176f7969..7982d5e67aa0 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1386,6 +1386,7 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 		struct folio *folio;
 		enum folio_references references = FOLIOREF_RECLAIM;
 		bool dirty, writeback;
+		bool new_swap = false;
 		unsigned int nr_pages;
 
 		cond_resched();
@@ -1589,6 +1590,28 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 				    split_folio_to_list(folio, folio_list))
 					goto activate_locked;
 			}
+			/*
+			 * If nothing maps the folio, its last mapping went
+			 * away, usually because its process exited, and no page
+			 * table or shmem entry refers to it, so it needs no
+			 * swap. If reclaim holds the last reference, free it
+			 * now, like a lazyfree folio. Otherwise keep it: it is
+			 * freed when the other reference goes away, or KSM maps
+			 * it again and a later pass swaps it out. This runs
+			 * after the split above, so it also catches an unmapped
+			 * first page of a partially mapped folio; its tail
+			 * pages are counted when they come around.
+			 */
+			if (!folio_mapped(folio)) {
+				if (nr_pages > 1 && !folio_test_large(folio)) {
+					sc->nr_scanned -= (nr_pages - 1);
+					nr_pages = 1;
+				}
+				if (!folio_ref_freeze(folio, 1))
+					goto keep_locked;
+				folio_unlock(folio);
+				goto free_it;
+			}
 			ret = folio_alloc_swap(folio);
 			if (ret) {
 				int __maybe_unused order = folio_order(folio);
@@ -1624,6 +1647,7 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 			 * flag for the folio solves the problem.
 			 */
 			folio_mark_dirty(folio);
+			new_swap = true;
 		}
 
 		/*
@@ -1677,6 +1701,17 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 			}
 		}
 
+		/*
+		 * If the folio got swap above but is an orphan now, its last
+		 * mapping went away in the meantime, before try_to_unmap() or
+		 * while it ran. No swap count will drop for it, and the
+		 * unmapping task's free_swap_cache() found it either not yet
+		 * in the swap cache or locked by us; it may have queued it.
+		 * Free the slots and keep the folio, as above.
+		 */
+		if (new_swap && folio_free_orphan_swap(folio))
+			goto keep_locked;
+
 		/*
 		 * Folio is unmapped now so it cannot be newly pinned anymore.
 		 * No point in trying to reclaim folio if it is pinned.
-- 
2.53.1-Meta

