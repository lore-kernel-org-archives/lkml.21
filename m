Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244885;
	b=WAgDJPsKYfY/+8xVbaLoi+sHfkCQEuVT5koNYcNOOmGwf+0M58nyhBUdmtYAoASIWh+Q
	 jRKXZkz9DtysD3yPGp6pQ1DqsbfIHtF73bDTku6NE0AYoZGV1XyVxks72Zs0NP7pWH52K
	 rLhMTpWheVLProJCW6N6tuiHAhXQPS4UOpYCi8rfsGGJNxu529lzmNtBcU6BzKcd5gPPC
	 U81DCqJPb6xIZY+uzDiNlmpsyQu09Yis/JqvV080RmSQsa64HAWLgpxLteOOITOjBQ/hR
	 lPw3O7afM0z3rBF3+XpqdFyAyYjvp/k4EUci31kS2Z2D05HTIQCAPJ6Skb2omPvlYmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244885;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yGPd47BFJ+6B//cDueZTc7AifLI5EYcuPxE4SeU/rpA=;
	b=g/X1SZglqopJvQUsFCWKCKK3SbipfcmqxuvKHHgEsQ99frB0Jgz6Glfz5keit9Rfp/6l
	 z2+P5UP0iOCnxJ+80/gMKr3oD3i32+gXfIWv5/5scHwP48RInivBL3dDWxa0MKeujwtCn
	 cUE7Iyp7aFO8ZR1wKKFWMZDo4FZXiDoIJaNj1ca+DD0GGYvMao7fUYhIYfKySvDT8v0wh
	 ohXBG+q0UuQVEVsY8EIJ52s/y9o7CFTmvqRLL6FLNfY/AHYO1LeL2BxYuX89VJMHX3d87
	 9WZIo8/2Or89cLnkLHqS9LdmK48JZNLNFwBVYeaM1hi0wtjY4XHMvrkrUAmEbqVvO7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UKy5D9pB;
	arc=none smtp.remote-ip=95.215.58.167
Received: from mta1.migadu.com (out-167.mta1.migadu.com [95.215.58.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFED606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CFED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UKy5D9pB
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FpN150MY9NJFHa0DoX2Hz7hMA2yadFZ5f6S+4PDFWc8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244882; v=1; x=1797849682;
 b=UKy5D9pB0zG4e8gkRD2uMEqoa3c3XCRaNLgyBIv7lcHCSShYGg8VbSIUeuu2dug0FBua4RcZ
 R1aiU3vjuPTFHjN+UTruoAyqulX0YHGjCHtCvO5Si8+vArcO5I/whJRaUxF9wJi1h1ss+FfkpYQ
 Wvupx4eOw6dbkbtzPTsnjGfw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 2b6dbf84073041e8;
	Mon, 14 Dec 2026 10:41:22 +0000
X-Mizu-Trace-ID: 2b6dbf84073041e8
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 2/6] mm/ksm: factor out ksm_scan_to_next_mm_slot() from scan_get_next_rmap_item()
Date: Mon, 14 Dec 2026 18:41:16 +0800
Message-Id: <20261214104116.403528-1-xu.xin@linux.dev>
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

Extract the logic for advancing ksm_scan.mm_slot to the next mm in the
list and cleaning up mm_slots without mergeable VMAs into a dedicated
helper ksm_scan_to_next_mm_slot().

No functional change intended.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
---
 mm/ksm.c | 93 ++++++++++++++++++++++++++++++++------------------------
 1 file changed, 54 insertions(+), 39 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index 9bc15dd98475..4f35a69d65fd 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2767,6 +2767,59 @@ static struct page *ksm_scan_vma_next_page(struct vm_area_struct *vma,
 	return NULL;
 }
 
+/*
+ * Advance ksm_scan.mm_slot to the next mm in the list, and clean up the
+ * current mm_slot if no VM_MERGEABLE areas were found.
+ *
+ * Called with mmap_read_lock(mm) held, and returns with it released.
+ */
+static void ksm_scan_to_next_mm_slot(struct ksm_mm_slot *mm_slot,
+				struct mm_struct *mm, bool should_remove_mm)
+{
+	struct mm_slot *slot;
+
+	spin_lock(&ksm_mmlist_lock);
+	slot = list_entry(mm_slot->slot.mm_node.next, struct mm_slot, mm_node);
+	ksm_scan.mm_slot = mm_slot_entry(slot, struct ksm_mm_slot, slot);
+	if (should_remove_mm) {
+		/*
+		 * We've completed a full scan of all vmas, holding mmap_lock
+		 * throughout, and found no VM_MERGEABLE: so do the same as
+		 * __ksm_exit does to remove this mm from all our lists now.
+		 * This applies either when cleaning up after __ksm_exit
+		 * (but beware: we can reach here even before __ksm_exit),
+		 * or when all VM_MERGEABLE areas have been unmapped (and
+		 * mmap_lock then protects against race with MADV_MERGEABLE).
+		 */
+		mm_slot_remove(&mm_slot->slot);
+		spin_unlock(&ksm_mmlist_lock);
+
+		mm_slot_free(mm_slot_cache, mm_slot);
+		/*
+		 * Only clear MMF_VM_MERGEABLE. MMF_VM_MERGE_ANY is the
+		 * per-process setting inherited across exec, so it must
+		 * stay set until userspace disables it with
+		 * prctl(PR_SET_MEMORY_MERGE, 0). A later mergeable VMA
+		 * re-registers the mm through ksm_vma_flags().
+		 */
+		mm_flags_clear(MMF_VM_MERGEABLE, mm);
+		mmap_read_unlock(mm);
+		mmdrop(mm);
+	} else {
+		mmap_read_unlock(mm);
+		/*
+		 * mmap_read_unlock(mm) first because after
+		 * spin_unlock(&ksm_mmlist_lock) run, the "mm" may
+		 * already have been freed under us by __ksm_exit()
+		 * because the "mm_slot" is still hashed and
+		 * ksm_scan.mm_slot doesn't point to it anymore.
+		 */
+		spin_unlock(&ksm_mmlist_lock);
+	}
+}
+
+
+
 static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 {
 	struct mm_struct *mm;
@@ -2874,45 +2927,7 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
 	 */
 	remove_trailing_rmap_items(ksm_scan.rmap_list);
 
-	spin_lock(&ksm_mmlist_lock);
-	slot = list_entry(mm_slot->slot.mm_node.next,
-			  struct mm_slot, mm_node);
-	ksm_scan.mm_slot = mm_slot_entry(slot, struct ksm_mm_slot, slot);
-	if (ksm_scan.address == 0) {
-		/*
-		 * We've completed a full scan of all vmas, holding mmap_lock
-		 * throughout, and found no VM_MERGEABLE: so do the same as
-		 * __ksm_exit does to remove this mm from all our lists now.
-		 * This applies either when cleaning up after __ksm_exit
-		 * (but beware: we can reach here even before __ksm_exit),
-		 * or when all VM_MERGEABLE areas have been unmapped (and
-		 * mmap_lock then protects against race with MADV_MERGEABLE).
-		 */
-		mm_slot_remove(&mm_slot->slot);
-		spin_unlock(&ksm_mmlist_lock);
-
-		mm_slot_free(mm_slot_cache, mm_slot);
-		/*
-		 * Only clear MMF_VM_MERGEABLE. MMF_VM_MERGE_ANY is the
-		 * per-process setting inherited across exec, so it must
-		 * stay set until userspace disables it with
-		 * prctl(PR_SET_MEMORY_MERGE, 0). A later mergeable VMA
-		 * re-registers the mm through ksm_vma_flags().
-		 */
-		mm_flags_clear(MMF_VM_MERGEABLE, mm);
-		mmap_read_unlock(mm);
-		mmdrop(mm);
-	} else {
-		mmap_read_unlock(mm);
-		/*
-		 * mmap_read_unlock(mm) first because after
-		 * spin_unlock(&ksm_mmlist_lock) run, the "mm" may
-		 * already have been freed under us by __ksm_exit()
-		 * because the "mm_slot" is still hashed and
-		 * ksm_scan.mm_slot doesn't point to it anymore.
-		 */
-		spin_unlock(&ksm_mmlist_lock);
-	}
+	ksm_scan_to_next_mm_slot(mm_slot, mm, ksm_scan.address == 0);
 
 	/* Repeat until we've completed scanning the whole list */
 	mm_slot = ksm_scan.mm_slot;
-- 
2.34.1

