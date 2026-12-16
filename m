Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395094;
	b=GAX6OA7IFaDGvANxxxm9nurgVHjP+treGz5kNikGzoYRdBCGxIQSuaXc4ypTGYX7/G7R
	 kngLbfTiuwGYWrVqII90pUMCowlOeb6Tv0b9KrcMHQLLrYf3Qx+Iuv8uOzmMShALKsDIJ
	 7a1oPSMLVTHCcrWEq8G+/U2zqdIY/Edxc4aYxjMy4TFPZMrwD0SQzDpAFBrZAa2IAOFJS
	 baiXi8NiOy54ES+b0T64J1FBygDyFvIyjX8b1iHCp1XXzpVDzTyGcQgSRhQsKN9FVIBwp
	 ETtCIQ1GiSLzOsXS20mWg44JjoYeqkB12LzlisCEvxA/rA2m8P/xpJd43u0HnlsAZZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tFHrA4mEKGi9nR4EL5rol/XzRZXikxb7nOZmIxzuOig=;
	b=cvtaMdEBBqoIyNuGui7BaIavb0ZWuc3vjTgchCIUC3N9YY6+KhveEwCGN2hoDlyn60fC
	 LnmlJ40eZDjdzK0z7m3ZefGjDcY9WXzLQQTAoyEXalAiFoi4OwRV63IFKPqp3kefqVqnm
	 7ULWmHz5A092S7FKPOsiypg1XUI977TAxGjtVCn3OCnC8Uyya2XNWZc50dfi2ysuwAHrB
	 T4kbMp7TdVKAIqPCE3/cgKd14Zy07Z/9fabNNcGSgIg7pQjkHEt/j6rqNXybjSkdKVv4P
	 IiqeRUnoB39fr2YEtViS1OslMWm9XouKyQiFT74wmewEjprsmygLXLSgleNUbt4EOLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEe5VqYI;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540A2606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540A2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEe5VqYI
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso7155955ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395092; x=1797999892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFHrA4mEKGi9nR4EL5rol/XzRZXikxb7nOZmIxzuOig=;
        b=fEe5VqYImB1uQbr9ewWhDZbNccKzX1cI4V9Nx8xjXjph5Y623+oJ0xrpg49whE/amL
         kpjJZqmM6WFydwcw6n37S7mtatQENiksqgzYf69EWtDYx4KfRK1UaJ5pFOuvJVAvWSK8
         xXyJrO4Ikdc8qaKpvKezbyK11BHfTx6YIkJaA0nxZNGec69xpZpxxQzmwgXZP/uPbUSN
         W9b2/nfVM8NSdoqz3tjOkmfl1b6kbfbV8IkmMkdkRbspZ+uLYyDvVx4RLl3oGF3ad19u
         K3/ZGkjB5V5kJE2PgscE1PwgUuYsOi1xKF3VokFy0A9IbioBJ/9VVQfa4E9FEnDSP2Hm
         mqsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395092; x=1797999892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFHrA4mEKGi9nR4EL5rol/XzRZXikxb7nOZmIxzuOig=;
        b=AuMlWLdPptletUOQjLzyeF24Z4NRoEBGH1kRCmKVlxRi4mYtKS2XZQGBOWqru3tWHd
         WhxaKM4WGmWqf+x7XtJspDO4Jwr0dxccT0X1emtMpJcfcvHEOH+xjlRLan19VzFHtRRv
         b/2McV7I9N+50S8rAsS1RzjXta0aKZsEylAnuKs1mEBWY46B72fnt7c/AKvrfV50U9kz
         B/y4W5KQm6hpyf8rXF5BRLHkSyrZOON6zLGFsbHeXxbIfx9uc9UF5kHdwy0pnQtaN+bD
         DCxG5hZIZg9X5itkZriMJTAMxm8I9RbWoMISf4swyVIMQITICYwGtvOLtGyxxencCiIG
         p+7g==
X-Forwarded-Encrypted: i=1; AL+hErEw75u49WJCC8LdyrECQiDEB5fgBuj1sGFO0dND4+JQf0PeQshRz0DFcc2tBcmTbeCmeYU2Xn/ksd7bEwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUgUSbJPswn60iMuovtKuxJighMweBaEX6dZTH/tUs/bhnFkMb
	yQ/3pT8AtSbsRIqeIEt3ebObs1MWpd5ayItW8YYjxfumbzVRNw8eAF4s
X-Gm-Gg: AZFdTZceoW7cF1a6+oYv6UDyUDGiIvOtdKKXkcLMB1Rxk4GJjZ7yQDdaDxuqNMi1qTK
	L7rC++7ldFcltAtlUTiXfNJw5zb0EJoYnn0hdvu2GOnRPJxRKeQKtYhBAbFi0tv9aQpkc+shkVY
	IzrY2TLWC71rn3uueIWNSEylSD9Zz5ZhpE12DKzi/xOIjsmpQmlSGJdT0hA5Tb8jhCO7oPBqH2e
	Y7DjNQywVyYDz+TQ7a8nGrz8XzeOrpBxN/f5c4+cKIYKxh2ZHxkAAgXxvNC/lrJHVIlndl9+yUu
	nWYMVS2Q7giGGvU+nuUfj2sdW559kJ8zmdjdtTIlGfyu9i1UIkDs7g4FIPaV0yarr38rw/jdNLW
	tlD7/2msuVDp4oNb/3tfG7jgoZVEwDiHdajlPNcpa5u011ftp2E6Sm7uR7gQPxtiZZKy/xhyY3j
	BSZKSmr5Gc8CALA3li7f1upuXRfSgZF0V04VtcOPUXuNkBfTszY313CowbFuxdSpSdPHtknjVSP
	/gXNJSjI18VcjTYg2o3oyshNXQ2Od9djuvU4aDQawlvpH1WTpFp8a7sFIOhSeGjN2+XREss03Pw
	QvHlCx26TU38soTPZ943GQl9wpANS292GLKBN7AYGke2cn7UBsWS0PDbp4c/CsI=
X-Received: by 2002:a05:6a00:421b:b0:8e9:395e:9348 with SMTP id d2e1a72fcca58-8f08a4366a5mr857011b3a.1.1797395091490;
        Tue, 15 Dec 2026 20:24:51 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab74110sm3581472b3a.57.2026.12.15.20.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:24:50 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: david@kernel.org,
	vbabka@kernel.org,
	rostedt@goodmis.org,
	hannes@cmpxchg.org,
	akpm@linux-foundation.org,
	ljs@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	hughd@google.com,
	Alexander.Krabler@kuka.com
Cc: liam@infradead.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	surenb@google.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	apopple@nvidia.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	riel@surriel.com,
	harry@kernel.org,
	lance.yang@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 2/3] mm/migrate: skip mlocked folios during compaction migration
Date: Wed, 16 Dec 2026 12:24:29 +0800
Message-ID: <20261216042430.3383748-1-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216041725.3378564-1-chenwandun1@gmail.com>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

With compact_unevictable_allowed=0, compaction can still select folios
mapped into VMAs marked with VMA_LOCKED_BIT and install migration entry.
Installing migration entries into such VMAs stalls later accesses on RT
kernels [1].

Cases of compaction selecting PG_mlocked folios:
1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,
   which checks only PG_unevictable, can select a folio in that window.
   Even if isolation checks both flags, mlock can set PG_mlocked after
   the check [2].

2. Partial munlock() can leave PG_mlocked clear on a large folio while
   other PTEs still map it in locked VMAs.

Check PG_mlocked at isolation, migration setup and before splitting, and
check VMA_LOCKED_MASK under the page table lock before installing migration
entries during compaction.

Link: https://lore.kernel.org/lkml/c372e68f-2bfc-45b6-a431-01bf55717247@gmail.com/ [2]
Reported-by: Alexander Krabler <Alexander.Krabler@kuka.com>
Closes: https://lore.kernel.org/all/DU0PR01MB10385345F7153F334100981888259A@DU0PR01MB10385.eurprd01.prod.exchangelabs.com/ [1]
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 mm/compaction.c | 11 +++++++++--
 mm/internal.h   | 17 +++++++++++++++++
 mm/migrate.c    | 14 ++++++++++++--
 mm/rmap.c       |  7 +++++++
 4 files changed, 45 insertions(+), 4 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index 883d1102057a..1c307adf735a 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1116,7 +1116,8 @@ isolate_migratepages_block(struct compact_control *cc, unsigned long low_pfn,
 		is_unevictable = folio_test_unevictable(folio);
 
 		/* Compaction might skip unevictable pages but CMA takes them */
-		if (!(mode & ISOLATE_UNEVICTABLE) && is_unevictable)
+		if (!(mode & ISOLATE_UNEVICTABLE) &&
+		    (is_unevictable || folio_test_mlocked(folio)))
 			goto isolate_fail_put;
 
 		/*
@@ -1928,6 +1929,12 @@ typedef enum {
  * compactable pages.
  */
 static int sysctl_compact_unevictable_allowed __read_mostly = CONFIG_COMPACT_UNEVICTABLE_DEFAULT;
+
+bool compaction_allow_unevictable(void)
+{
+	return READ_ONCE(sysctl_compact_unevictable_allowed);
+}
+
 /*
  * Tunable for proactive compaction. It determines how
  * aggressively the kernel should compact memory in the
@@ -2095,7 +2102,7 @@ static isolate_migrate_t isolate_migratepages(struct compact_control *cc)
 	unsigned long low_pfn;
 	struct page *page;
 	const isolate_mode_t isolate_mode =
-		(sysctl_compact_unevictable_allowed ? ISOLATE_UNEVICTABLE : 0) |
+		(compaction_allow_unevictable() ? ISOLATE_UNEVICTABLE : 0) |
 		(cc->mode != MIGRATE_SYNC ? ISOLATE_ASYNC_MIGRATE : 0);
 	bool fast_find_block;
 
diff --git a/mm/internal.h b/mm/internal.h
index 3cb66ab63bbc..1fcdf119d2bf 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -948,6 +948,23 @@ static inline void compaction_context_exit(struct compaction_context *ctx)
 	else if (ctx->capture)
 		WRITE_ONCE(cur_ctx->capture, NULL);
 }
+
+bool compaction_allow_unevictable(void);
+
+static inline bool should_skip_mlocked(void)
+{
+	return current->compaction_context && !compaction_allow_unevictable();
+}
+#else
+static inline bool compaction_allow_unevictable(void)
+{
+	return true;
+}
+
+static inline bool should_skip_mlocked(void)
+{
+	return false;
+}
 #endif
 
 struct cma;
diff --git a/mm/migrate.c b/mm/migrate.c
index 05372c7ced35..83084d75e529 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1307,8 +1307,14 @@ static int migrate_folio_unmap(struct folio *src, struct folio *dst,
 	if (!migrate_try_lock_folio(src, mode))
 		goto out;
 	locked = true;
-	if (folio_test_mlocked(src))
+	if (folio_test_mlocked(src)) {
+		if (should_skip_mlocked()) {
+			rc = -EBUSY;
+			goto out;
+		}
+
 		old_folio_state |= FOLIO_WAS_MLOCKED;
+	}
 
 	if (folio_test_writeback(src)) {
 		/*
@@ -1643,7 +1649,11 @@ static inline int try_split_folio(struct folio *folio, struct list_head *split_f
 
 	if (!migrate_try_lock_folio(folio, mode))
 		return -EAGAIN;
-	rc = split_folio_to_list(folio, split_folios);
+
+	if (folio_test_mlocked(folio) && should_skip_mlocked())
+		rc = -EBUSY;
+	else
+		rc = split_folio_to_list(folio, split_folios);
 	folio_unlock(folio);
 	if (!rc)
 		list_move_tail(&folio->lru, split_folios);
diff --git a/mm/rmap.c b/mm/rmap.c
index df260924a075..a1161acfea34 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2489,6 +2489,7 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 {
 	struct mm_struct *mm = vma->vm_mm;
 	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, address, 0);
+	const bool skip_mlocked = should_skip_mlocked();
 	bool anon_exclusive, writable, ret = true;
 	pte_t pteval;
 	struct page *subpage;
@@ -2531,6 +2532,12 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 	mmu_notifier_invalidate_range_start(&range);
 
 	while (page_vma_mapped_walk(&pvmw)) {
+		if (skip_mlocked && vma_test_any_mask(vma, VMA_LOCKED_MASK)) {
+			ret = false;
+			page_vma_mapped_walk_done(&pvmw);
+			break;
+		}
+
 		/* PMD-mapped THP migration entry */
 		if (!pvmw.pte) {
 			__maybe_unused unsigned long pfn;
-- 
2.43.0

