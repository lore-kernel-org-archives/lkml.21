Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335241;
	b=0O9lX+5ntlJThdnDHt0hHGoVsXeZTHoSiSVzqUsw5MnsU5NiDqd4IJuvRce45byoE1dg
	 qWv1T7uPHhKyxpeWDBOBnU/tln7TrAt35QKrs1NL44V192DuySjoJkAKf1nQaUDY8GpKx
	 QGWAQXZxZq1w30SDYZbjtp+I1xwEPMrOD1BwQ7UkbbF8lxX1ioZHw9OifGpfpz0Qk2Fd6
	 NcshhigOTiiZysTsOwBCZOa0nUa8lheaa03eO3SZNGU4D5SiIycMUDLkPS8TX2zxYLKLJ
	 DQ6n6WmYwMk9QPh4pxcGCc8UZeZoN8XWPyWdO1Xz3yQYnQac0FvFmtSejGugCAzMAAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/BeyLdN/6gbc0IU4uyZ0pvRJ2wIxoL5vensV6B0VioQ=;
	b=pemQvgLJqcmin2FlgjVWJ41ikG+5+h6KKrTWoKLT5Kynt20IfAouk2Ow8ywPfZ3g1jnW
	 jJH2ntUQX4Lbw/fAiRYXEzhjKXL4xPTyEKfV8fuf1ptA1hEdO2AbrgkYHIbVj9dNVIwMW
	 L0Dsmpdz9DLC3ROtW1oweKjPherWg7V3FT667SZb6jabj1avmcwhQKXSJsDMwDa4uMefM
	 hi5sAU4wDEDu/JZQ0zlI9J6QAjugzgWdPj6uTm1PPHQssSdXUEvu/iodS/5JUtHWZVvhk
	 wARdCG61ztltViEH2d7xJU+HaGWLwhzSuguIujQMBo625AYU4P1ASTk5et01oYGbI7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWvtSQZG;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA19606A6AF
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA19606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWvtSQZG
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4c685c751so2497197b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335239; x=1796940039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BeyLdN/6gbc0IU4uyZ0pvRJ2wIxoL5vensV6B0VioQ=;
        b=NWvtSQZGhxX7Zja4QulfWQDBvpGTjUHhV9zP8T1QJSWdwprIzhZ0/dkqvcfkm4QTVZ
         uOkorrESftYO+CkNEmtRLbppS9PP6HqthwIXJLJwkIRCePpglw4EH4ZKHgtZZ16jTLTO
         E79RnED/jgqPW7fPk0PYhqZaopEvNtc0QmhGG7zp9uYWJIXqrfQveUEiOyMx0rg0AI8i
         6gAa6XoVzxd44pZc1qlUbL/zZEpLqcffxswC7AtY29qo6chfwB9XKbwM510T0IYiqr8B
         PFbJ/3fBj9plbKiwjuPjGy2oA/L7uAwV3zBqnLKP/vu69Ha8kS8sVIa2p1SwpmGcSsdv
         n2oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335239; x=1796940039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BeyLdN/6gbc0IU4uyZ0pvRJ2wIxoL5vensV6B0VioQ=;
        b=uMZLuCxzbm1qn2xbkwvoFVD12sOMcCmv3pmmhQHhE4jfvtUMCrfuydqz+GezLAF4Ph
         JTZAsAuW54SMayJHbf+6W6D60/EhifXw9k2KTJsuZusH61esW6/QGf2raj/Hla297Cev
         /Vyit98yXqGyMp3T0XbSDdrex//8k3DpPHi3tAy4+wYALRSXwoQ/pUjLTKFrjp7Kwb/j
         wbiEU5aKM39jgTH0SYJQapFP5wxMhqBac+6g7PAU+ZY2NurliPss7e/JskiVt7Obpn9i
         uUWnStPw6EjQ3AcZSIcNfHnwlORRcKUMLz2JNp+R1vRC8PSp8YV2khBzwHFULd229B+V
         QCqQ==
X-Forwarded-Encrypted: i=1; AL+hErGGZB01DUi/V1wGTRhQhWEPTGzV9Y01VbLKykXjH8nTWtiokDpBhRCRMuxnWz6JKhZU/agliZtHFOVSQ0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/k5yM9OWDUADUKy3eP8DpFnjtpAkMOE6KWy5dk1QFqGRXit1w2
	3KapcBOUVEmn624cu8U8gcf2ChSAeYqM+qNP0IowOn1U+VuLokA0JJjJ
X-Gm-Gg: AZFdTZdZRWTGLegC8QlQ2UnPjuWMhSqPH9AzYXwn2PKA9zlVZ3TTR9MdoSbE3C1Y2oR
	GM58ncWXNhXxfJyhhQZYxn/3Aekn7AZ/GFPeXsoC++E9VYrPhy0pVL+dH0NPUUfaM7EJGOtRhmu
	ypkanedvwAG2tzGYsdIwt1rkOF4VTOQHv9Xsg8T+EnC7CZOPgA5Y6LMXVDjArjaXf7cwygtvKn+
	dc5pXLa6WKEycv+mXqwNm2AXcre+WadcZ7SP44Glp24w3XJMlvw1O2y0754Bl+219nSKHmGF/+N
	aeLqhfChzZ7tQf8RLnUya4o7xVdy9TSefLNF8+Y3uuNiDfe1GDRPl0j+InmVLmgZHCFymVND4wz
	yI+l7iWhu/dQOPhNOj/aP8Imlv3vRpAvsmsi3xAiWVdzMhLxFYEl6fwQPK3FlPto88JwFJsiDAZ
	YrxVVMLNZ/6sKuUXDF0s+2X3ZH8yi7e26KdVT2XKdDV51tX2zmwOi1zvc2Q00L3gmsJU4WV4Buh
	zxrkqKf4/bXw8WWak0aHsuuE99Gl2XHfN4xXHgxrSQ2xN5kliyA4DeN1zhTmYaz2GPNGfmCuI2b
	DpxWnGp3n84pijSPTZeiHQ71XVt0wIMOQHL8uh2b49BajXTSC2UVKVhOKFN2bjxofkaxDWNeNFD
	SwA0HmshusBNChMxYUQIe4wg1UzBNAwJOCUbQew==
X-Received: by 2002:a05:690c:287:b0:8b5:d802:58e4 with SMTP id 00721157ae682-8b660626d22mr1249377b3.24.1796335238685;
        Thu, 03 Dec 2026 14:00:38 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:73::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df4977sm987747b3.37.2026.12.03.14.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:38 -0800 (PST)
From: Nhat Pham <nphamcs@gmail.com>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Arnd Bergmann <arnd@arndb.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Jeff Layton <jlayton@kernel.org>,
	linux-doc@vger.kernel.org,
	cgroups@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Subject: [PATCH v7 14/20] mm, swap: defer memcg_table allocation for physical swap clusters
Date: Thu,  3 Dec 2026 14:00:04 -0800
Message-ID: <20261203220010.1302207-15-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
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

Stop allocating a memcg table for every physical swap cluster that only
ever holds vswap backings. The table costs SWAPFILE_CLUSTER *
sizeof(unsigned short) per cluster, 1 KB per 2 MB of swap on a 64-bit
kernel with 4 KB pages.

Such clusters never have their memcg_table read or written: vswap-layer
charging records on the vswap cluster's table, not the physical one.

Allocate eagerly for each vswap cluster and each new direct-use physical
cluster. A physical cluster otherwise allocates its owner table on the
first direct-use slot and skips it if all slots hold vswap backings.

If the existing cluster has no owner table, its locked swapcache folio
pins the new slots while allocation sleeps. Free the reservation if
allocation fails. Hibernation prepares the table before publishing a
raw slot.

Link: https://lore.kernel.org/all/sashiko-outbox-181084@kernel.org/
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/swapfile.c | 127 +++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 104 insertions(+), 23 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index a1eef85b9eb6..30c1eed8adfe 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/blkdev.h>
+#include <linux/cleanup.h>
 #include <linux/debugfs.h>
 #include <linux/mm.h>
 #include <linux/sched/mm.h>
@@ -481,12 +482,13 @@ static void swap_cluster_free_table(struct swap_cluster_info *ci)
  * physical bad-slot setup passes NULL because the device is not published.
  */
 static int swap_cluster_alloc_table(struct swap_info_struct *si,
-				    struct swap_cluster_info *ci,
+				    struct swap_cluster_info *ci, bool direct,
 				    gfp_t gfp, bool locked)
 {
 	struct swap_table *table = NULL;
 #ifdef CONFIG_MEMCG
 	struct swap_memcg_table *memcg_table = NULL;
+	bool vswap = si && swap_is_vswap(si);
 #endif
 #if !SWAP_TABLE_HAS_ZEROFLAG
 	unsigned long *zero_bitmap = NULL;
@@ -505,8 +507,19 @@ static int swap_cluster_alloc_table(struct swap_info_struct *si,
 		goto lock;
 
 #ifdef CONFIG_MEMCG
-	if (!mem_cgroup_disabled()) {
-		memcg_table = kzalloc_obj(*ci->memcg_table, gfp);
+	/*
+	 * Backing-only clusters keep quota owners on the virtual cluster.
+	 * Physical owner metadata is prepared on demand for direct use
+	 * and physical-slot statistics.
+	 */
+	if ((!vswap_is_enabled() || vswap || direct) &&
+	    !mem_cgroup_disabled()) {
+		gfp_t memcg_gfp = gfp;
+
+		if (direct && !vswap)
+			memcg_gfp &= ~__GFP_NOMEMALLOC;
+
+		memcg_table = kzalloc_obj(*ci->memcg_table, memcg_gfp);
 		if (!memcg_table)
 			goto lock;
 	}
@@ -601,7 +614,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
  */
 static struct swap_cluster_info *
 swap_cluster_populate(struct swap_info_struct *si,
-			 struct swap_cluster_info *ci)
+			 struct swap_cluster_info *ci, bool direct)
 {
 	int ret;
 
@@ -616,7 +629,7 @@ swap_cluster_populate(struct swap_info_struct *si,
 		lockdep_assert_held(&si->global_cluster_lock);
 	lockdep_assert_held(&ci->lock);
 
-	if (!swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
+	if (!swap_cluster_alloc_table(si, ci, direct, __GFP_HIGH | __GFP_NOMEMALLOC |
 					      __GFP_NOWARN, true))
 		return ci;
 
@@ -630,7 +643,7 @@ swap_cluster_populate(struct swap_info_struct *si,
 		spin_unlock(&si->global_cluster_lock);
 	local_unlock(&percpu_swap_cluster.lock);
 
-	ret = swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
+	ret = swap_cluster_alloc_table(si, ci, direct, __GFP_HIGH | __GFP_NOMEMALLOC |
 					     GFP_KERNEL, false);
 
 	/*
@@ -713,7 +726,7 @@ static void __free_cluster(struct swap_info_struct *si, struct swap_cluster_info
  * this returns NULL for an non-empty list.
  */
 static struct swap_cluster_info *isolate_lock_cluster(
-		struct swap_info_struct *si, struct list_head *list)
+		struct swap_info_struct *si, struct list_head *list, bool direct)
 {
 	struct swap_cluster_info *ci, *found = NULL;
 	u8 flags = CLUSTER_FLAG_NONE;
@@ -745,7 +758,7 @@ static struct swap_cluster_info *isolate_lock_cluster(
 	if (found && flags == CLUSTER_FLAG_FREE) {
 		VM_WARN_ON_ONCE(list != &si->free_clusters);
 		VM_WARN_ON_ONCE(cluster_table_is_alloced(found));
-		return swap_cluster_populate(si, found);
+		return swap_cluster_populate(si, found, direct);
 	}
 
 	return found;
@@ -920,7 +933,7 @@ static int swap_cluster_setup_bad_slot(struct swap_info_struct *si,
 	need_table = !ci->count;
 	/* Need to allocate swap table first for initial bad slot marking. */
 	if (need_table) {
-		ret = swap_cluster_alloc_table(alloc_si, ci, GFP_KERNEL, false);
+		ret = swap_cluster_alloc_table(alloc_si, ci, false, GFP_KERNEL, false);
 		if (ret)
 			goto out;
 	} else {
@@ -1173,7 +1186,9 @@ static bool swap_prefer_free_cluster(struct swap_info_struct *si)
 /* Try use a new cluster for current CPU and allocate from it. */
 static unsigned int alloc_swap_scan_cluster(struct swap_info_struct *si,
 					    struct swap_cluster_info *ci,
-					    struct folio *folio, unsigned long offset)
+					    struct folio *folio,
+					    unsigned long offset,
+					    bool *nomem)
 {
 	unsigned int next = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
 	unsigned long start = ALIGN_DOWN(offset, SWAPFILE_CLUSTER);
@@ -1202,6 +1217,19 @@ static unsigned int alloc_swap_scan_cluster(struct swap_info_struct *si,
 			if (!ret)
 				continue;
 		}
+#ifdef CONFIG_MEMCG
+		/* Hibernation needs owner metadata before publishing a raw slot. */
+		if (vswap_is_enabled() && !folio &&
+		    !mem_cgroup_disabled() && !ci->memcg_table) {
+			ci->memcg_table = kzalloc_obj(*ci->memcg_table,
+						      GFP_ATOMIC | __GFP_NOWARN);
+			if (!ci->memcg_table) {
+				if (nomem)
+					*nomem = true;
+				goto out;
+			}
+		}
+#endif
 		if (!__swap_cluster_alloc_entries(si, ci, folio, offset % SWAPFILE_CLUSTER))
 			break;
 		found = offset;
@@ -1211,7 +1239,15 @@ static unsigned int alloc_swap_scan_cluster(struct swap_info_struct *si,
 		break;
 	}
 out:
-	relocate_cluster(si, ci);
+	/*
+	 * On a discard-capable device, relocating a cluster whose memcg_table
+	 * allocation failed queues a discard for slots that were never used,
+	 * which folio_alloc_phys_swap() reads as progress and retries on.
+	 */
+	if (nomem && *nomem && !ci->count)
+		__free_cluster(si, ci);
+	else
+		relocate_cluster(si, ci);
 	swap_cluster_unlock(ci);
 	if (swap_is_vswap(si)) {
 		this_cpu_write(percpu_vswap_cluster.offset[order], next);
@@ -1232,18 +1268,25 @@ static unsigned int alloc_swap_scan_list(struct swap_info_struct *si,
 					 bool scan_all)
 {
 	unsigned int found = SWAP_ENTRY_INVALID;
+	bool nomem = false;
+	bool direct = !folio || !folio_test_swapcache(folio);
 
+	/*
+	 * In rare cases alloc_swap_scan_cluster() can fail due to
+	 * memcg_table allocation failure. Short-circuit to avoid looping
+	 * over the list indefinitely.
+	 */
 	do {
-		struct swap_cluster_info *ci = isolate_lock_cluster(si, list);
+		struct swap_cluster_info *ci = isolate_lock_cluster(si, list, direct);
 		unsigned long offset;
 
 		if (!ci)
 			break;
 		offset = cluster_offset(si, ci);
-		found = alloc_swap_scan_cluster(si, ci, folio, offset);
+		found = alloc_swap_scan_cluster(si, ci, folio, offset, &nomem);
 		if (found)
 			break;
-	} while (scan_all);
+	} while (scan_all && !nomem);
 
 	return found;
 }
@@ -1268,7 +1311,7 @@ static unsigned int vswap_alloc_cluster(struct swap_info_struct *si,
 	ci = &ci_dyn->ci;
 	spin_lock(&ci->lock);
 
-	if (swap_cluster_alloc_table(si, ci, GFP_ATOMIC | __GFP_NOWARN, true)) {
+	if (swap_cluster_alloc_table(si, ci, false, GFP_ATOMIC | __GFP_NOWARN, true)) {
 		spin_unlock(&ci->lock);
 		kfree(ci_dyn);
 		return SWAP_ENTRY_INVALID;
@@ -1292,7 +1335,7 @@ static unsigned int vswap_alloc_cluster(struct swap_info_struct *si,
 	}
 
 	offset = cluster_offset(si, ci);
-	return alloc_swap_scan_cluster(si, ci, folio, offset);
+	return alloc_swap_scan_cluster(si, ci, folio, offset, NULL);
 }
 
 static void swap_reclaim_full_clusters(struct swap_info_struct *si, bool force)
@@ -1307,7 +1350,7 @@ static void swap_reclaim_full_clusters(struct swap_info_struct *si, bool force)
 	if (force)
 		to_scan = swap_usage_in_pages(si) / SWAPFILE_CLUSTER;
 
-	while ((ci = isolate_lock_cluster(si, &si->full_clusters))) {
+	while ((ci = isolate_lock_cluster(si, &si->full_clusters, false))) {
 		offset = cluster_offset(si, ci);
 		end = min(si->max, offset + SWAPFILE_CLUSTER);
 		to_scan--;
@@ -1394,7 +1437,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 		if (cluster_is_usable(ci, order)) {
 			if (cluster_is_empty(ci))
 				offset = cluster_offset(si, ci);
-			found = alloc_swap_scan_cluster(si, ci, folio, offset);
+			found = alloc_swap_scan_cluster(si, ci, folio, offset,
+							NULL);
 		} else {
 			swap_cluster_unlock(ci);
 		}
@@ -1434,7 +1478,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	if (order < PMD_ORDER) {
 		/*
 		 * Scan only one fragment cluster is good enough. Order 0
-		 * allocation will surely success, and large allocation
+		 * allocation rarely fails, and large allocation
 		 * failure is not critical. Scanning one cluster still
 		 * keeps the list rotated and reclaimed (for clean swap cache).
 		 */
@@ -1449,7 +1493,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	/* Order 0 stealing from higher order */
 	for (int o = 1; o < SWAP_NR_ORDERS; o++) {
 		/*
-		 * Clusters here have at least one usable slots and can't fail order 0
+		 * Clusters here have at least one usable slots and rarely fail order 0
 		 * allocation, but reclaim may drop si->lock and race with another user.
 		 */
 		found = alloc_swap_scan_list(si, &si->frag_clusters[o], folio, true);
@@ -1670,7 +1714,7 @@ static swp_entry_t swap_alloc_fast(struct folio *folio)
 	if (ci && cluster_is_usable(ci, order)) {
 		if (cluster_is_empty(ci))
 			offset = cluster_offset(si, ci);
-		found = alloc_swap_scan_cluster(si, ci, folio, offset);
+		found = alloc_swap_scan_cluster(si, ci, folio, offset, NULL);
 	} else if (ci) {
 		swap_cluster_unlock(ci);
 	}
@@ -2058,7 +2102,8 @@ static bool vswap_alloc(struct folio *folio)
 		if (ci && cluster_is_usable(ci, order)) {
 			if (cluster_is_empty(ci))
 				offset = cluster_offset(vswap_si, ci);
-			alloc_swap_scan_cluster(vswap_si, ci, folio, offset);
+			alloc_swap_scan_cluster(vswap_si, ci, folio, offset,
+						NULL);
 		} else if (ci) {
 			swap_cluster_unlock(ci);
 		}
@@ -2079,8 +2124,37 @@ static bool vswap_alloc(struct folio *folio)
 	return false;
 }
 
+#ifdef CONFIG_MEMCG
+static int swap_cluster_alloc_memcg_table(swp_entry_t entry)
+{
+	struct swap_cluster_info *ci = __swap_entry_to_cluster(entry);
+	struct swap_memcg_table *table __free(kfree) = NULL;
+
+	if (mem_cgroup_disabled() || READ_ONCE(ci->memcg_table))
+		return 0;
+
+	/* The caller's locked folio pins the slots while allocation sleeps. */
+	table = kzalloc_obj(*table, GFP_ATOMIC | __GFP_NOWARN);
+	if (!table)
+		table = kzalloc_obj(*table, __GFP_HIGH | GFP_KERNEL);
+	guard(spinlock)(&ci->lock);
+	if (ci->memcg_table)
+		return 0;
+	if (!table)
+		return -ENOMEM;
+	WRITE_ONCE(ci->memcg_table, no_free_ptr(table));
+	return 0;
+}
+#else
+static int swap_cluster_alloc_memcg_table(swp_entry_t entry)
+{
+	return 0;
+}
+#endif
+
 static swp_entry_t folio_alloc_phys_swap(struct folio *folio)
 {
+	bool direct = !folio_test_swapcache(folio);
 	swp_entry_t entry;
 
 again:
@@ -2092,7 +2166,13 @@ static swp_entry_t folio_alloc_phys_swap(struct folio *folio)
 
 	if (!entry.val && !folio_order(folio) && swap_sync_discard())
 		goto again;
+	if (!entry.val)
+		return entry;
 
+	if (direct && swap_cluster_alloc_memcg_table(entry)) {
+		swap_cache_del_folio(folio);
+		return (swp_entry_t){};
+	}
 	return entry;
 }
 
@@ -2895,7 +2975,8 @@ swp_entry_t swap_alloc_hibernation_slot(int type)
 	if (pcp_si == si && pcp_offset) {
 		ci = swap_cluster_lock(si, pcp_offset);
 		if (cluster_is_usable(ci, 0))
-			offset = alloc_swap_scan_cluster(si, ci, NULL, pcp_offset);
+			offset = alloc_swap_scan_cluster(si, ci, NULL,
+							 pcp_offset, NULL);
 		else
 			swap_cluster_unlock(ci);
 	}
-- 
2.53.1-Meta

