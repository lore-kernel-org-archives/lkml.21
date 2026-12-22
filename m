Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955876;
	b=5Je/3DkJj3np5IwqjxnbbJE2+wDWY+VuF0iyzCWOQcrLyzI6/XN+kSK5d4r+EmdCrN3E
	 PV74G6nWHyfspavZplNNymbtq59UePqzK1RJEjIkcFz/ajxRrM9dWleUDhZQdevu1inMM
	 pdNEMzBHiJZyHNBoS2g7mTpp/Uz3WyfbLEeCbNpWpV85xeCeKfefZ4UhjuoQ12FMfTJOF
	 BeYU7ZHgizTRhpJU8O4jLWQUnZTZ/qbGZ4B+7ojLaGf7XusDQwChw80nm75cjD6jiRZu0
	 DNRmwUW/CYDSh9scA85ILvEALT15yGf6H2TdaGSLuaoycgagmsABj3Uyfa33wnX2EBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955876;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RlLp6KMhpwrypz1JPSS1MMORYvyTe9M+/1KWkyYONxE=;
	b=5Id2/A5r5OPLc4m8ihCV9Fbf9Fvcg8Z1Y7cvyJbD3KfuZsFM2rfXfUgXl15pDQ3J8QDU
	 PwNb1rCaz3VRy1XPVTNal+4sT+DdvcNFFUvti65FhC6pq73uHWs+jopIkhiCgmfdxQuU3
	 isfOulMPbFzEMsOOaW8lHOVHpqTLZKflRJ+NLzu430RDhOTK+oveOBP7J8aq44Zqs5/Mu
	 oafkzXTow3EXLDCnOWZCuVxg3WRJiSpxLWdkI6HVX031staBj67UPHlLU31YSpn+NTftI
	 JNdNIKhdlU3RgmSrL9q8EfFXM/JDjpqU1/CjwqkWsj1hhAXJI+MSZBJwnRT+4kNGG9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YrgTmIg2;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 398B6606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 398B6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YrgTmIg2
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0672A1576;
	Tue, 22 Dec 2026 08:11:13 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4E1513F628;
	Tue, 22 Dec 2026 08:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955875; bh=IT1HGPmIdsOLiOmM3YGBKvBDzt1nkyKXB/s4hcvwZZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YrgTmIg2fZilLW9MUEmwOTMf4C+Z+joIgOC47lHCC9Q8lbcXkuxaSEoKm0+bTr6XV
	 q4pvQLHQ0lXTE7lQmwdxKSodnF6EXLjUWb3YjmPrK+vBPzIQQXsQC+vpgVTWrLOvRY
	 39GGt/glTE75t5PEPAughXzv4iknelSscGTbfvyQ=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] mm: kmemleak: track partial frees until the scanning has stopped
Date: Tue, 22 Dec 2026 16:10:56 +0000
Message-ID: <20261222161059.2390225-6-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222161059.2390225-1-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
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

kmemleak_free_part() does nothing once kmemleak_enabled is cleared, even
if a scan is still in progress. Similarly, delete_object_part() leaves
the original object in place if it fails to allocate the metadata for
the remaining parts, which also disables kmemleak. If this happens when
vrealloc() shrinks an allocation, the scan can access the unmapped pages
and page fault.

Use kmemleak_free_enabled for both partial-free hooks and always remove
the original object, even if split metadata allocation fails.
__delete_object() waits for any scan of the object before the tail is
unmapped.

Fixes: 5ea8ec74c57c ("mm/vmalloc: free unused pages on vrealloc() shrink")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3b938e86-d841-4808-8931-cd320d86f1c7
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index d04372931f3a..a85c8697de87 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -922,13 +922,12 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
 	kmemleak_addr_t start, end;
 	unsigned long flags;
 
+	/*
+	 * Kmemleak is disabled if these fail but the original object must still
+	 * be removed as a scan in progress may access the memory being freed.
+	 */
 	object_l = __alloc_object(GFP_KERNEL);
-	if (!object_l)
-		return;
-
 	object_r = __alloc_object(GFP_KERNEL);
-	if (!object_r)
-		goto out;
 
 	raw_spin_lock_irqsave(&kmemleak_lock, flags);
 	object = __find_and_remove_object(ptr, 1, objflags);
@@ -942,11 +941,11 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
 	ptr = object_tree_addr(ptr, objflags);
 	start = object_tree_addr(object->pointer, objflags);
 	end = start + object->size;
-	if ((ptr > start) &&
+	if (object_l && ptr > start &&
 	    !__link_object(object_l, object->pointer, ptr - start,
 			   object->min_count, objflags))
 		object_l = NULL;
-	if ((ptr + size < end) &&
+	if (object_r && ptr + size < end &&
 	    !__link_object(object_r, ptr + size, end - ptr - size,
 			   object->min_count, objflags))
 		object_r = NULL;
@@ -962,7 +961,6 @@ static void delete_object_part(kmemleak_addr_t ptr, size_t size,
 #endif
 	}
 
-out:
 	if (object_l)
 		mem_pool_free(object_l);
 	if (object_r)
@@ -1235,7 +1233,7 @@ void __ref kmemleak_free_part(const void *ptr, size_t size)
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_free_enabled) && ptr && !IS_ERR(ptr))
 		delete_object_part((unsigned long)ptr, size, 0);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free_part);
@@ -1426,7 +1424,7 @@ void __ref kmemleak_free_part_phys(phys_addr_t phys, size_t size)
 {
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
-	if (READ_ONCE(kmemleak_enabled))
+	if (READ_ONCE(kmemleak_free_enabled))
 		delete_object_part(phys, size, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_free_part_phys);
