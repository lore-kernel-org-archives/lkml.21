Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657775;
	b=oExtWBYBOWDwndOyDQiyX3Lr2YfMmBk9NOrkQWvUm9ADlHLoij+dizobvDw1wSgFeb/5
	 1mbnSb1KlmwUIhlR2h5beq5kskYtTzJCpd2nH9GCZAKtwjgpizhr7+Zt2ihbdyEQicprH
	 sljbclRKfQp04MgYqE1XBF7n3DEgJTMcTcjtVjy7cRYAbj0VTGccAWyDK3TyCDppXpWPW
	 pFFqRhBcm5sypjnCOyL2laFUT6xSyn34sGhfsKeEyeltydp0+hxaga/op7BXTcGmT61go
	 Bz5JaQiSheNQwdjWvooGMAbkPGEcpLoWsTRGl2j7MA86xZYwbvR8fqnyXwmOrO1MaJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=;
	b=t6RP8U4km4IV4xb+eco0hfO+jrlhoQBFwdF5lYGkGkPSAsxw6j5ZULA8B5gplrZnkbiD
	 mYl8sls+IqlEvsrthw6o5DBuDA8J7aepT8eHKXPUhD5QagaTyHLxkyBMpohBXsLu2plcc
	 dP9SlfjM0QvtZ3LjyEI2XNcEXWJ14F8uPPh4GxO52k0QW7xLSxBH/wdOw3kxKEdFAM3Di
	 ZKRJbBb8XM6qJiDRWGDNSyPPSRdgieX3uEWZbKEZYSCw6L0BiuSxeVBu3ictp5fYugplX
	 9erOKJzIC4RnUKy1gKy+KWDGazwl71GnBcFLQBFoDsa8oJ6q12RuvlHY6clCaChomoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=mK8wBhRw;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64800606A33E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64800606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=mK8wBhRw
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so32668815e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796657774; x=1797262574; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=;
        b=mK8wBhRw+Nf3MDvGp/+C6pqOybzftSg4hAOaSMMrBbH6HTO5btifW2fkaLBZa0eDfi
         oxaWgJW7P32x+YBKXA2g0AcnHRuhEWeku+qr2vtMdySl+9xpavqatQVX/A9Ut04MfhBi
         CA2yxUgc2xhZ5lB1g5fzbKa2+jzw+sDcP4+tCMHDIZOHmDdeIPwGayPDII7LGrSiLdRM
         azh67FrcnOkK/QwP8WM4QH5TpvnsYaFOje15T1OFpYn0hnf0yTc8EMBZowpzy6aYmI+l
         CHDBiJV3jGH5NEqfVcbCZZWgOv49+HwzYu1Puq6RtKcS5tuv0nhBOAPZtNATZ6xrpAZZ
         VTxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657774; x=1797262574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=;
        b=PhSLmzx7yZJ4r5/43bNRJ6vKMMsywruZA5TpoGUZcds2hC9eurOdPKgWSk7rwk9UJF
         bDOYIOwORmPIJSJJqUtMpPJ2pYyJKjGM4cC968B/cfHjWqhlYILQg2PsKRiaiQINp2xt
         kPJWDfQ7Iyu6T0NgtgbTy2Jivroe0VARmlZOyxx9ATB0KDhq4O4v7sE31V1qqrq+fHiA
         bmjPRyRHtQmhnrkFOWBAAJ586i9JWmoQXt5SGEU0Q3wvd1l+RoMCdtkxhqmFw+QOwBYC
         mg5EYHKky8mMA5//zPi27TG9E9hoU9omJNSh/kLDmf35/mjbW0gpTksVDvdrR7Y+LjDn
         J0QQ==
X-Forwarded-Encrypted: i=1; AL+hErEbcdK3iXHJI6k0PP+UMq6AEHqOYdv3BBI/iliINz4qG4Mmi6JbVxy5rXhk6+d/JyvIyU4TQ8G/PNGSK0c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ewmM0JnTK4OWse8R2Tx7VvV6yh/79zGzb7ARgr6/iywNLZHKh
	D0QIjZW/r0fnYH6jvco5hX5rxDRGEx1OWXOhczBvOgyBq5g51jHHEOknmwMU/Erl7XM=
X-Gm-Gg: AZFdTZcimzjNz5vDPbYCNJSuSi7HsP//0mOyew8VVKfCwaWnGA2So86XFymVdLxiBqF
	saXnGjs3c8awuk3nf/oIHH39KyJd9tpuvjaAPySch5aQd1Fs6Z9RZwh6PBEHUUnC09FXGLmZPIG
	GYOjPVYkPjgCQ16LdPBZcXBRzPombxFqFsY22TtUHAr0w862MybB4wsvaMNOFvREjpjhq87YX81
	IyczoyGIAJ54sh01Vfx5Sk5fOZkcIsxocDIOm/QYB/0CYhEy13zjebi7kwLucItz+rSdWHgTaPe
	JctTshaDd00Wr6znGB3aSDzYFSJXeHjvwsLQ9C3Enl7Sr5CrW80G/+ApPMuToS2XlkqS772JrGX
	z8pLKf0yTFU8lZ9Ob30rkcjF706JQn96bDcnUy54eZMI/dFFV7upOU1ENs4PeGwi03pl2M0XPNg
	9saxE1RRQYWisnxlqkoxXqCIWvzdq8hVLm/0BgU4ZJUpDqPKnxTGV9cwkzrHoJeC7qfSgjHteUi
	xvxtT1/+d7ZTvLEeXar58TW+d+2INvazrrQt1r7lpGFTrpWZw6S+9fCdxidXVpOscRyKP6dZMIs
	lRQGZt5mQDSqKzslPoBCzPXWWo0uT3SISo8Bv53cREWZKDw9HuQd7ey6kUUDMzI=
X-Received: by 2002:a05:600d:82d1:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bbeb8c45a9mr264776735e9.17.1796657773629;
        Mon, 07 Dec 2026 07:36:13 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm127814355e9.4.2026.12.07.07.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:13 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Mon, 07 Dec 2026 17:35:51 +0200
Subject: [PATCH v2 1/2] mm/page_alloc: add release_cma_pageblocks()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-kho-runtime-disable-v2-1-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
In-Reply-To: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657768; l=6400;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=GADHCxg27XDQgw3o1dsYirRq4ftOM9pfXP0nIb9CNrg=;
 b=LrfAVsva2NkqNps9ovrW6Szv5vpG6wU2nujmbltYd26T47yhxZ3kJSArHz+Mk2viNkTg5Niat
 YNm9E+3fjXLAugEuOFFf8d4R+0XLtycesiqSaTqzd4oCGz88H3jnihJ
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=

From: Avi Kivity <avi@scylladb.com>

Pageblocks handed to the page allocator with init_cma_reserved_pageblock()
stay MIGRATE_CMA forever. KHO uses this for its bootmem areas, so that they
only ever hold movable allocations, but it has no way to give that memory
back for general use when kexec handover is not needed.

Add release_cma_pageblocks() to convert a MAX_ORDER_NR_PAGES aligned range
of MIGRATE_CMA pageblocks back to MIGRATE_MOVABLE. Free pages are moved to
the movable free lists and zone->cma_pages is adjusted; allocated pages
stay in place and are freed as movable later.

Since free buddies can span several pageblocks, all pageblocks of a
MAX_PAGE_ORDER chunk that belong to a zone are converted under a single
hold of its zone->lock; buddies never straddle zones, so the lock is
switched when the zone changes. Isolated pageblocks only get their
migratetype updated: their free pages sit on the isolate free list and are
moved to the new migratetype on unisolation. Offline pageblocks and
pageblocks that straddle a zone boundary are skipped, and memory hotplug
is held off while converting.

zone->cma_pages could only change during boot so far. Update it with
WRITE_ONCE() and have auto_movable_stats_account_zone() read it once.

The range must not belong to a CMA area managed by mm/cma.c.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 mm/memory_hotplug.c |  9 ++++--
 mm/mm_init.h        |  1 +
 mm/page_alloc.c     | 85 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 92 insertions(+), 3 deletions(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d2..83266da20bd77 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -788,14 +788,17 @@ static void auto_movable_stats_account_zone(struct auto_movable_stats *stats,
 	} else {
 		stats->kernel_early_pages += zone->present_early_pages;
 #ifdef CONFIG_CMA
 		/*
 		 * CMA pages (never on hotplugged memory) behave like
-		 * ZONE_MOVABLE.
+		 * ZONE_MOVABLE. They can be released concurrently by
+		 * release_cma_pageblocks(), so read them only once.
 		 */
-		stats->movable_pages += zone->cma_pages;
-		stats->kernel_early_pages -= zone->cma_pages;
+		unsigned long cma_pages = READ_ONCE(zone->cma_pages);
+
+		stats->movable_pages += cma_pages;
+		stats->kernel_early_pages -= cma_pages;
 #endif /* CONFIG_CMA */
 	}
 }
 struct auto_movable_group_stats {
 	unsigned long movable_pages;
diff --git a/mm/mm_init.h b/mm/mm_init.h
index 0034e37dbabd6..685b9a271a5be 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -40,10 +40,11 @@ struct zone *pfn_to_zone(unsigned long pfn, int nid);
 void init_cma_reserved_pageblock(struct page *page);
 #endif
 
 #ifdef CONFIG_CMA
 void init_cma_pageblock(struct page *page);
+void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_pfn);
 #else
 static inline void init_cma_pageblock(struct page *page)
 {
 }
 #endif
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913c..c104a10416f9a 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2050,10 +2050,95 @@ static int move_freepages_block(struct zone *zone, struct page *page,
 
 	return res;
 
 }
 
+#ifdef CONFIG_CMA
+/**
+ * release_cma_pageblocks - convert MIGRATE_CMA pageblocks to MIGRATE_MOVABLE
+ * @start_pfn: first pfn of the range, aligned to MAX_ORDER_NR_PAGES
+ * @end_pfn: end of the range (exclusive), aligned to MAX_ORDER_NR_PAGES
+ *
+ * Hand pageblocks set up with init_cma_reserved_pageblock() back to the
+ * page allocator for general use. Free pages are moved to the movable free
+ * lists; allocated pages stay where they are and will be freed as movable.
+ * Pageblocks that are not MIGRATE_CMA, not online, or that straddle a zone
+ * boundary are skipped.
+ *
+ * The range must not belong to a CMA area managed by mm/cma.c.
+ */
+void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_pfn)
+{
+	unsigned long chunk, pfn, flags;
+	struct zone *zone = NULL;
+	int new_mt;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
+		return;
+
+	get_online_mems();
+	/* Read under mem_hotplug_lock, which build_all_zonelists() runs under. */
+	new_mt = page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
+						   MIGRATE_MOVABLE;
+	/*
+	 * Free buddies can span several pageblocks up to MAX_PAGE_ORDER, so
+	 * convert all pageblocks of a MAX_PAGE_ORDER chunk that belong to a
+	 * zone under a single hold of its zone->lock, to never expose a buddy
+	 * that straddles pageblocks of different migratetypes. Buddies never
+	 * straddle zones, so the lock can be switched when the zone changes.
+	 */
+	for (chunk = start_pfn; chunk < end_pfn; chunk += MAX_ORDER_NR_PAGES) {
+		for (pfn = chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
+		     pfn += pageblock_nr_pages) {
+			struct page *page = pfn_to_online_page(pfn);
+
+			if (!page)
+				continue;
+
+			if (page_zone(page) != zone) {
+				if (zone)
+					spin_unlock_irqrestore(&zone->lock, flags);
+				zone = page_zone(page);
+				spin_lock_irqsave(&zone->lock, flags);
+			}
+
+			if (__get_pfnblock_flags_mask(page, pfn,
+					PAGEBLOCK_MIGRATETYPE_MASK) != MIGRATE_CMA)
+				continue;
+			/*
+			 * Only zone->lock of the pageblock's first page is held;
+			 * leave a pageblock that straddles into another zone as
+			 * it is, like move_freepages_block() would.
+			 */
+			if (!zone_spans_pfn(zone, pageblock_end_pfn(pfn) - 1))
+				continue;
+
+			if (get_pageblock_isolate(page)) {
+				/*
+				 * Free pages sit on the isolate free list and
+				 * will be moved to the pageblock's (new)
+				 * migratetype on unisolation.
+				 */
+				__set_pfnblock_flags_mask(page, pfn, new_mt,
+						PAGEBLOCK_MIGRATETYPE_MASK);
+			} else if (WARN_ON_ONCE(move_freepages_block(zone, page,
+						MIGRATE_CMA, new_mt) < 0)) {
+				continue;
+			}
+			WRITE_ONCE(zone->cma_pages,
+				   zone->cma_pages - pageblock_nr_pages);
+		}
+		if (zone) {
+			spin_unlock_irqrestore(&zone->lock, flags);
+			zone = NULL;
+		}
+		cond_resched();
+	}
+	put_online_mems();
+}
+#endif /* CONFIG_CMA */
+
 #ifdef CONFIG_MEMORY_ISOLATION
 /* Look for a buddy that straddles start_pfn */
 static unsigned long find_large_buddy(unsigned long start_pfn)
 {
 	/*

-- 
2.56.1

