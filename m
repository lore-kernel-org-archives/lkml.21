Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110273;
	b=P0lB4OzD0oCv+pcznEWypqqqY1OL/OyjV2Blrxgg9U8w4Elh5oO0GTZslrDPydnSjipq
	 XgvrXdpFywpo7y2PnRtRrp/yk3NR/82djfUI0S5DY9oIbJh/cBhbnWM4Pvtl2EAvuYfTE
	 aPxUVDa3QnPk0Ng1yUV3n/MxA6gz5pFJVLcOVNuIwnQQvvEAezGlDLvsOhRoSOPbYFwSU
	 ew9fXRAPkvkWEPacq2wFmyfw2r/YfImvndMjNEAIF8b3+x5EfHlq5ao9n8EEsPvPMptEG
	 EXb3TiGsgsM+4L2Wz43G29kyqowyKW18bZv8NQ4uX8LezbS7im5Seh1Hd00uxn4kcXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NsSuKpDaXv9Jo18WISzyGS9YP8bnpnk8iY6s9s7QeJc=;
	b=IP5KEpPUP78VzHJ2xjzPOnxdvnzH5f/narO5s7nfcsvZIqQPaV7IhMBGCDSXzdP34c8x
	 tNaECSIZdl9/Gb9XHkVK2nn4FGUn1sMgX8VK6Ku4/kG86mDn8P2gk2PuDbyfwgDhCHYiR
	 UDz09aJZ0fIaoqhpdX64VRL7d1Z9LQODVorLL8feodAkzEJR5Jc3SMJD7zz3O/yvsGIl9
	 /uc0Ks8sDFSqG64qxQWuQPbHNN5i1gojqjR6zJ+AdxpDe2y9Qg57YAgX7yDBNfAvBfNE1
	 ocN51rdFASVnSrPqpkw2kMx8AnJ8Rm/jwDfKttV2ZNq50a6LKhf+MPxr0MXEdlkPzpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1ZBHiSt;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040EB606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 040EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1ZBHiSt
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f242854902so1802324b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798110272; x=1798715072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsSuKpDaXv9Jo18WISzyGS9YP8bnpnk8iY6s9s7QeJc=;
        b=J1ZBHiStf0mWCuaik3wXp+wS7cbQyuZdhKeHWzvGrYbUgJyUP/O7inKl/qVceJAeYu
         D3RCZlxYVgDOzGAeeG35hz6m6bv0BcB9c6ynSsmCdxcNqGXhkKTsruSWYP++/h33bsai
         RA2E6fZsh7gs+XkXsbfIiZp7OdThZLF6uG/agAomAXveWsjcx64Z+kxQmuxyyfUKugD6
         tAwVEPRaZVOYvbip7Ui1WWTPCjsN3Z7BZpXZ6WLXf9qWCfHTNS1tELHCftbY9ntxZjG6
         /YYT4axpZoeMaEXpPnOTBOQOP+xlz2E4r8Dtmjh0cXpHCeih3Nesd2sk60HfyUGgiIYw
         wuLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110272; x=1798715072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsSuKpDaXv9Jo18WISzyGS9YP8bnpnk8iY6s9s7QeJc=;
        b=UypNMRCXc//EsJiKtTE/pX13kDVMNVfqTbETz0NJb0z77ecDWXndjnZKJ9zUfdgSG7
         0oJOoioAhsGhEZynIUR0CfMCtM2HkeLUVloFzcxgumo6hW0nmt9zv74WV/R2FCdR00/D
         ABNEISgWzNR8yDkpLv3w0odyQJJnr+MM9NxpruR2dAHllA5QDF2DSehhpMG1ii/4Pm4S
         A0nq1n6JqNo1/04NAOHV3k3fFmA6FV4qiO3/gnQQnycgve6mpzJOFEf98l2cME0f+v1U
         hmZcCLTEzj3p+rfJUtOqoTscJjGU5wCNvwHcH6IKcjzC1Ax5QrrpR74SFyAD/d8V0C1R
         +IbQ==
X-Forwarded-Encrypted: i=1; AL+hErG/KaLXTXjM9Eu/ufM5i1aGQ4YdZOWlCQVCzoubsEQdD/hZBuR4t+RLRUMEsyQJL/5azhXmSRspL18oeG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKsK6ABeOFUJeHT1VdAT2VadM0sgKfBwFl813FGRD+N/9zOiyI
	3edERBPbTISagAKc4fOP4HgDndRk6S26Uq4a5wY389c521mNA85chWvU
X-Gm-Gg: AZFdTZeCBepX6HqJSqSPWa8xDeGRtrLj6ngzJeLlvxlvDQq/ypv/ejFmK8RHu1a8tQR
	7T9byPk8Wxnj513U2LQ+I7x+pz5WMoOSSCNqlcfVuGEPB6SfzCBJg0jagLLe+pdi4E6gS1Yl9R4
	GfEpKqbm+wWD78NicvocVBqwzfJmQLePW5vuQZB4I+kWAFmKq8fZZPbhqsr5tYJFMwGsX7IV1mE
	GfYnHZYre+QNCfdNrVwunXbl2e4krIkI9ROAAQSs81GVvPVGg2FsT9F/VkpBMxptpPBzruo84wj
	erYpoX2yDseGAO7Fh0ViOTo4mDYcpcFjOoNeEU4ziSAvDkP7IApZFnY8vxNO1A4C9MJbAX3JX20
	aq7xQu9dj6BdS9eSJ2m1dMKgM4Qj/x/FSVcThOLqUraz3lYzcLRWcwx/JUOBrYhNNTlmws0BSSx
	KGmvFmieC3TRRqYn6trQ/zrc169wOOgRwYVjYgoCFwpjrslrmrYdXdox6cvL//r3fXdjJYsxU8W
	siTlUNnRcwebai2ijllMd3TSbzJnJun4p3KY3uq0pfj4UeWKWpj2+uPoXflmqS0k5vmnjyhf3xo
	UCa7JLVcGsa5oFg9UqnwOhC9tU+mC86cEnSqQ3TEpOtZBQJpospUQ+I3VliMsvbxTlA3jEXTC9Z
	CCkzMVHGT1g==
X-Received: by 2002:a05:6a00:4386:b0:8f2:42b5:6a40 with SMTP id d2e1a72fcca58-8f274d78cd8mr7222766b3a.22.1798110272102;
        Thu, 24 Dec 2026 03:04:32 -0800 (PST)
Received: from localhost.localdomain ([14.116.239.34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628ee1esm12874560b3a.47.2026.12.24.03.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:04:31 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Zi Yan <ziy@nvidia.com>,
	Jinjiang Tu <tujinjiang@huawei.com>,
	Miaohe Lin <linmiaohe@huawei.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH] mm/memory_hotplug: handle hwpoisoned large folios in do_migrate_range()
Date: Thu, 24 Dec 2026 19:04:20 +0800
Message-ID: <20261224110420.1256975-1-zyhengzhang@gmail.com>
X-Mailer: git-send-email 2.43.7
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

From: Ziheng Zhang <zyhengzhang@tencent.com>

Commit 397f6d14f9c3 ("mm/memory_hotplug: fix hwpoisoned large folio
handling in do_migrate_range()") avoided passing large non-hugetlb
folios to unmap_poisoned_folio() by skipping them. When memory_failure()
cannot split a large folio to order-0, it exits at MF_MSG_UNSPLIT_THP
with PG_has_hwpoisoned and PG_lru still set. A later offline_pages()
then loops forever on the same PFN because scan_movable_pages() keeps
picking it up via PageLRU() and do_migrate_range() skips it. This is
easy to hit with a THP that was transiently pinned (e.g., via vmsplice)
during memory_failure(), or with a large block size filesystem like XFS
where mapping_min_folio_order() > 0 prevents splitting to order-0 even
without pins.

For pure anonymous large folios, try-lock and split to order-0 with
split_folio() as suggested in [1]. On the next pass, healthy subpages
migrate and the poisoned subpage goes through the existing order-0
hwpoison path, leaving no page-table mappings or cache references. Check
folio_expected_ref_count() + 1 first so a transient pin retries without
repeatedly unmapping and remapping the folio in
__folio_freeze_split_anon().

For file-backed or swapcache large folios, log the folio and return
-EBUSY instead of spinning. Folios with min_order_for_split() > 0 cannot
be split to order-0, and even when min_order_for_split() == 0,
memory_failure() returned before removing the folio from the page or
swap cache (shmem and dirty swapcache keep poisoned folios cached via
MF_DELAYED anyway). Splitting them here would leave a poisoned order-0
folio in the cache while offline skips it, allowing
remove_pfn_range_from_zone() or memory removal to poison or free a live
struct page. Pre-existing order-0 MF_DELAYED folios (such as order-0
shmem) have the same cache-lifetime issue, which is out of scope here.

That earlier commit avoided aborting offlining so a concurrent
memory_failure() would not fail an offline. Because memory_failure()
sets PG_has_hwpoisoned before taking folio_lock(), do_migrate_range()
can still win folio_trylock() on a file-backed or swapcache folio in
that window and return -EBUSY once; retrying the offline succeeds. Once
a folio has actually exited at MF_MSG_UNSPLIT_THP, failing with -EBUSY
avoids hanging sysfs offline, ACPI hot-remove, or virtio-mem unplug, and
offlining works again after the file is truncated or unlinked.

Fixes: 397f6d14f9c3 ("mm/memory_hotplug: fix hwpoisoned large folio handling in do_migrate_range()")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-mm/8c9719f0-c072-40bb-b7f6-6f2cc41a31dc@redhat.com/ [1]
Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
Tested on next-20261221 (LOCKDEP + DEBUG_VM) in QEMU: unpinned anon THP
splits and offlines; transiently pinned anon THP retries without split
churn and offlines once unpinned; XFS 16K LBS and tmpfs huge=always both
return -EBUSY while cached (tmpfs pread returns -EIO) and tmpfs offlines
after unlink.

Disclosure: An LLM coding assistant helped analyze the code paths and
draft the patch/changelog. All code changes and patch details were
reviewed and verified by the author.

 mm/memory_hotplug.c | 69 ++++++++++++++++++++++++++++++++++++---------
 1 file changed, 55 insertions(+), 14 deletions(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index eee55e6ef52e..a670275d8a7d 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1861,13 +1861,14 @@ static int scan_movable_pages(unsigned long start, unsigned long end,
 	return 0;
 }
 
-static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
+static int do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 {
 	struct folio *folio;
 	unsigned long pfn;
 	LIST_HEAD(source);
 	static DEFINE_RATELIMIT_STATE(migrate_rs, DEFAULT_RATELIMIT_INTERVAL,
 				      DEFAULT_RATELIMIT_BURST);
+	int ret = 0;
 
 	for (pfn = start_pfn; pfn < end_pfn; pfn++) {
 		struct page *page;
@@ -1885,12 +1886,46 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 			pfn = folio_pfn(folio) + folio_nr_pages(folio) - 1;
 
 		if (folio_contain_hwpoisoned_page(folio)) {
-			/*
-			 * unmap_poisoned_folio() cannot handle large folios
-			 * in all cases yet.
-			 */
-			if (folio_test_large(folio) && !folio_test_hugetlb(folio))
+			if (folio_test_large(folio) && !folio_test_hugetlb(folio)) {
+				int split_ret = 0;
+
+				/*
+				 * unmap_poisoned_folio() cannot handle large
+				 * non-hugetlb folios. Split pure anonymous LRU
+				 * folios to order-0 so the next pass can
+				 * migrate healthy subpages and unmap the
+				 * poisoned one; abort with -EBUSY for
+				 * file-backed or swapcache folios to avoid
+				 * leaving poisoned pages cached across offline.
+				 */
+				if (!folio_test_lru(folio) ||
+				    !folio_trylock(folio))
+					goto put_folio;
+
+				if (folio_test_large(folio) &&
+				    folio_test_lru(folio)) {
+					if (!folio_test_anon(folio) ||
+					    folio_test_swapcache(folio))
+						ret = -EBUSY;
+					else if (folio_ref_count(folio) ==
+						 folio_expected_ref_count(folio) + 1)
+						split_ret = split_folio(folio);
+				}
+				folio_unlock(folio);
+
+				if (ret && __ratelimit(&migrate_rs)) {
+					pr_warn("cannot offline hwpoisoned large folio pfn %lx\n",
+						folio_pfn(folio));
+					dump_page(&folio->page,
+						  "hwpoison large folio");
+				} else if (split_ret && __ratelimit(&migrate_rs)) {
+					pr_warn("failed to split hwpoisoned pfn %lx ret:%d\n",
+						folio_pfn(folio), split_ret);
+					dump_page(&folio->page,
+						  "hwpoison split failed");
+				}
 				goto put_folio;
+			}
 			if (folio_test_lru(folio) && !folio_isolate_lru(folio))
 				goto put_folio;
 			if (folio_mapped(folio)) {
@@ -1911,6 +1946,10 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 		}
 put_folio:
 		folio_put(folio);
+		if (unlikely(ret)) {
+			putback_movable_pages(&source);
+			return ret;
+		}
 	}
 	if (!list_empty(&source)) {
 		nodemask_t nmask = node_states[N_MEMORY];
@@ -1919,7 +1958,7 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 			.gfp_mask = GFP_KERNEL | __GFP_MOVABLE | __GFP_RETRY_MAYFAIL,
 			.reason = MR_MEMORY_HOTPLUG,
 		};
-		int ret;
+		int mig_ret;
 
 		/*
 		 * We have checked that migration range is on a single zone so
@@ -1935,13 +1974,14 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 		node_clear(mtc.nid, nmask);
 		if (nodes_empty(nmask))
 			node_set(mtc.nid, nmask);
-		ret = migrate_pages(&source, alloc_migration_target, NULL,
-			(unsigned long)&mtc, MIGRATE_SYNC, MR_MEMORY_HOTPLUG, NULL);
-		if (ret) {
+		mig_ret = migrate_pages(&source, alloc_migration_target, NULL,
+					(unsigned long)&mtc, MIGRATE_SYNC,
+					MR_MEMORY_HOTPLUG, NULL);
+		if (mig_ret) {
 			list_for_each_entry(folio, &source, lru) {
 				if (__ratelimit(&migrate_rs)) {
 					pr_warn("migrating pfn %lx failed ret:%d\n",
-						folio_pfn(folio), ret);
+						folio_pfn(folio), mig_ret);
 					dump_page(&folio->page,
 						  "migration failure");
 				}
@@ -1949,6 +1989,7 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 			putback_movable_pages(&source);
 		}
 	}
+	return 0;
 }
 
 static int __init cmdline_parse_movable_node(char *p)
@@ -2085,10 +2126,10 @@ int offline_pages(unsigned long start_pfn, unsigned long nr_pages,
 			ret = scan_movable_pages(pfn, end_pfn, &pfn);
 			if (!ret) {
 				/*
-				 * TODO: fatal migration failures should bail
-				 * out
+				 * TODO: other fatal migration failures should
+				 * bail out as well
 				 */
-				do_migrate_range(pfn, end_pfn);
+				ret = do_migrate_range(pfn, end_pfn);
 			}
 		} while (!ret);
 
-- 
2.43.7

