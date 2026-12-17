Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482589;
	b=u+0Ez4iwG73lPaVah+RsaP/tNMT+0atXP0IAjWoWYSDq9NBMaKdF/7xSnZ1pbbV1e7Id
	 JHCsgfEq1pGJ8kQSr16FTZmiUlVkzgg1zaH0FfFzweK5212nWOeL6QOH0/gkzTlksT77j
	 Z/tt8LnotCmJJKmikdMolSo8FnbeV30ywtoykuK9LblGcf9iI7VHiLayBwhWw4o1+3WRw
	 G91r9jW3gkBwDSatR6YyL/I9qZhfIX3k5y/nbssMXP66bLQoDMyM8LngxHi+miiyQYLP8
	 Osa/RpZdJ4xJVHWtimbeDwwuFMKpExa0R2c6dOorZti7ts6XxBhoqmoS9hUXZwI2QyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482589;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I1SbjrFh/AjLJVclcSrjDuIgHkPXNdC8ppaoE2t2aSg=;
	b=s8zrvRP7GKOjrTUfWhu/KSLPvDSIFS/xu1OVIBXW0tQIpJf5n5ZE9C/h9q74XeZdp0YW
	 zukkvNYXaO2JdMqE6yaSviNq+S09VyD87xrOXfYHjwgrCYia/ZG+ELwfj/V8Pn2z6QcS4
	 YWZbpOnr9uUSWkF97GAQiRzbZ0bphVwsf/V73BZoSMcph77Gn0KQTzz1pKH9tTvliqdV3
	 20i8I7Okwq/uIA992c1CG915el5dqJ0JT8tdOPZl/lnDQxMIkezm2mNqPRo12KZLbpXK+
	 yeUnv3zbR1H2FdxRWFiJtg5Aim9WQYUTA3tUH1hP0W9RWVC5r7CB/JJ6Tzljmvmhz+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FzJDRkzC;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UAzhMDmx;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAED6606A324
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAED6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FzJDRkzC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UAzhMDmx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482587;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I1SbjrFh/AjLJVclcSrjDuIgHkPXNdC8ppaoE2t2aSg=;
	b=FzJDRkzCBHDpXPXBNFk3T6+vbPUuMVrB62WoHoLBidDxx/DePnCU7ypV1IIZzzTxZJYl/F
	hhIkTYDlfYLsqlfpkzRm2PSYstX2xDBjtvrd/kuKfbSW8MB4As7AXPtHSPIYrPeFzKjIQY
	fhZgfbDS68+OhMp8F+xN7lE1vI3RINM=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-528-qm3TbLIMNf-JQXeBBS-INA-1; Thu, 17 Dec 2026 04:43:06 +0000
X-MC-Unique: qm3TbLIMNf-JQXeBBS-INA-1
X-Mimecast-MFC-AGG-ID: qm3TbLIMNf-JQXeBBS-INA_1797482584
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3b0257265eeso1297571fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797482584; x=1798087384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I1SbjrFh/AjLJVclcSrjDuIgHkPXNdC8ppaoE2t2aSg=;
        b=UAzhMDmxo9pb6RxMxZHZ8daAK1xSyAyZv4ZgG7EgBmhmksk8+dUU3ItCtyzeYR1F18
         zeepOkjMs/Bfmxb/mMgkXs1T+IcJ3kdye+Xo8fRqooFsH611t63b7Vk8HHiPy+G/XmBx
         oviZDB3tK/XbW1qyX1++/WNvtt5ys3KhXNYDgYQ8tOfBCrslMfDlo4bDggquIRRoluCB
         Q6B82Nx4DCqzsPcE22RGM9TfaGk8RyY7ZeNlp7+uErcN31w/twmTkqH6T8fDdWiR1j6s
         apapaT9a7gJfTEZA3QJJO7IKV7+5sqY5AoCgnK9VeN6KFqJx8wk5QTzZZmZNFi5sFkMb
         MQJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482584; x=1798087384;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1SbjrFh/AjLJVclcSrjDuIgHkPXNdC8ppaoE2t2aSg=;
        b=HodJOy56Ot4Q7DapKPii33CiCiY+pN4l/6mwkLln5YSfkFy94zuIEHyMsJCpo7vfUa
         u9B6PSyVvQDDvm6gB6w9L7wLwMUD3+2bq+dt+fytKKDcZC+EID+RF+7/p/3n7LaX9bIS
         XTbQohcua0E4CTP9nf26Wak9j9rkHjYl5cswkVIK11OOk7ey4ny2Q/Yusc5ZLkkijSsy
         EevQdOyosfOmnr0VZqbRDdD+xJDEUkWT23216vBt06H0C8KdsZYRJ06953Sxtc57uGIy
         szYEluEyDFRtXtVXi2G/QAssBV4+NzLtu/Dx01ux2twWW8TyThJiwAaQg8YuSDqxP8k2
         0GNg==
X-Forwarded-Encrypted: i=1; AL+hErFAs74X96dNL0xHXKFZdn+RgOp/hGd/yoEiGHXSXhwmKlPeleEDHo/7ZbfI2ufCqfOGItnWE9MkxxYW6JE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa3C+heZcrgf6rmebSFtvz7WMZC9KFmUjIdvup6JXRKpWGl46p
	AyWarnY/2/bOuI+QOTjDW6J/nwJa+ugGQvOBIw5DSFmkGDhzeyG44mLxSy2QJHQ7CoMuJkIreh0
	LJojGCF9vVhhqo5x33oa+Z2kQrPxpLaS0fbs0vZa9NDbHvhhHVUChdhJ6r5rpAnsY
X-Gm-Gg: AZFdTZdWHQsldDywDPtF9v9wJNABahK2u8MFaYmEw6lzycFb4zr8l0LyvmVzSZFk2Yb
	HMM+3PfUjAchpRPDWH+/uW65Rdu9WoQDx9Q1egMwLSQCfoQomTbmIk0ydDSLGpGEZMvK0kNUTmP
	0eGs557VQ8gG9SuorzEIysbYmFmz+xtgaO3MBn5XBtpapPFQDHqfxFpJ3KtpKFqdOpl8Myue0R7
	O+t89jM4ephLpEQSBKTyotyqXUiNfWW+Xkn7Q+KACw+smwur1T4HKNr9XSSg8iWoUa8xoG6aQlM
	l1M2DT4y3CdeFohvMNYU/Momdh/wymi8UHcXJuN09uY4gqMoBGKn5lmBSoxIxooxhK/ourryKV1
	8Qo5IcZ40ZLsgoqpGfCrXDd6eqm/l1jPK/OzZY+oVedP3CAxcpM5iyDkcnYVm0jeoLrbgv2ohba
	7SsBS3
X-Received: by 2002:a05:6512:3044:b0:5c3:a142:bab4 with SMTP id 2adb3069b0e04-5c55aefc2afmr164554e87.16.1797482584220;
        Wed, 16 Dec 2026 20:43:04 -0800 (PST)
X-Received: by 2002:a05:6512:3044:b0:5c3:a142:bab4 with SMTP id 2adb3069b0e04-5c55aefc2afmr164530e87.16.1797482583632;
        Wed, 16 Dec 2026 20:43:03 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:01 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 09/19] mm: enable device page migration from HMM pagewalk
Date: Thu, 17 Dec 2026 06:41:58 +0200
Message-ID: <20261217044208.3464597-10-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Mika Penttilä <mpenttil@redhat.com>

Enable migration in hmm_range_fault() and switch migrate_vma_setup() to
the HMM pagewalk. migrate_vma_setup() doesn't fault: as before, pages
that aren't present (swapped out, or another device's private pages)
are skipped. Drivers that migrate on device fault call hmm_range_fault()
with HMM_PFN_REQ_MIGRATE, as the test_hmm and nouveau changes later in
this series do.

A migrating walk arms the invalidation at the start of each pass, as
migrate_vma_collect() did before its walk, in a vma where something can
be collected: the caller asks to migrate, so there normally is. A pass
that ends in a fault has collected nothing under it; with the
fault-ahead that is at most one pass per pte table.

On an error, including -EBUSY, hmm_range_fault() restores the migration
entries and releases what it collected itself, so no caller runs the
migration machinery (isolation, unmapping other mappings) just to undo
it.

Only anonymous folios are collected now. The old collector also took
file folios, which could only move to system memory; no in-tree user
migrates those. Shadow stack vmas are refused.

migrate_vma_setup() still fails only on invalid arguments or an
unsupported vma. nouveau's migrate_to_ram() leaks its src/dst arrays
when migrate_vma_setup() fails or collects nothing; that is pre-existing
(since c32287471077) and fixed by a later patch in this series.

With hmm-tests' benchmark_thp_migration, migrate_vma_setup() through
the new walk is on par with the old collector to device memory, and
1.5x faster back to system memory with THPs (same test_hmm invalidation
rules).

The migrate_vma_collect*() paths are now unused, so delete them.

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 arch/powerpc/include/asm/book3s/64/pgtable.h |   2 +-
 drivers/gpu/drm/drm_pagemap.c                |   2 +-
 include/linux/migrate.h                      |  12 +-
 include/linux/mmu_notifier.h                 |   7 +-
 mm/hmm.c                                     |  59 +-
 mm/migrate_device.c                          | 549 ++-----------------
 6 files changed, 109 insertions(+), 522 deletions(-)

diff --git a/arch/powerpc/include/asm/book3s/64/pgtable.h b/arch/powerpc/include/asm/book3s/64/pgtable.h
index dff8790a047d..c821d305aefc 100644
--- a/arch/powerpc/include/asm/book3s/64/pgtable.h
+++ b/arch/powerpc/include/asm/book3s/64/pgtable.h
@@ -1334,7 +1334,7 @@ static inline pmd_t pmdp_huge_get_and_clear(struct mm_struct *mm,
 	 * entries. This can happen at 2 places:
 	 * - When the address space is being unmapped zap_huge_pmd(), and we
 	 *   encounter non-present pmds.
-	 * - migrate_vma_collect_huge_pmd() could calls this during migration
+	 * - hmm_vma_handle_migrate_prepare_pmd() could call this during migration
 	 *   of device-private pmd entries.
 	 */
 	if (!pmd_present(*pmdp)) {
diff --git a/drivers/gpu/drm/drm_pagemap.c b/drivers/gpu/drm/drm_pagemap.c
index bbef0c225b7e..1d1785f349cf 100644
--- a/drivers/gpu/drm/drm_pagemap.c
+++ b/drivers/gpu/drm/drm_pagemap.c
@@ -948,7 +948,7 @@ static int drm_pagemap_migrate_populate_ram_pfn(struct vm_area_struct *vas,
 		 * A large source folio is always collected whole, at its head
 		 * page, PMD aligned and flagged MIGRATE_PFN_COMPOUND: anything
 		 * else is split before it reaches us, either by
-		 * migrate_vma_collect_pmd() or, for the eviction path, by
+		 * the migration collection in mm/hmm.c or, for the eviction path, by
 		 * migrate_device_pfns(). Both the order-0 fallback below and
 		 * drm_pagemap_migrate_populate_src_pages() rely on that, as
 		 * they index the folio from @i.
diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 3bc7315f9eb8..c40490f07076 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -236,10 +236,18 @@ struct migrate_vma {
  * here next to struct migrate_vma, which they use, and the !CONFIG_MIGRATION
  * stubs above let mm/hmm.c build without #ifdefs.
  */
-/* Migration collection in hmm_range_fault() is enabled later in the series */
 static inline enum migrate_vma_info hmm_select_migrate(struct hmm_range *range)
 {
-	return MIGRATE_VMA_SELECT_NONE;
+	enum migrate_vma_info minfo;
+
+	/* The collection in mm/hmm.c is built with device migration only */
+	if (!IS_ENABLED(CONFIG_DEVICE_MIGRATION))
+		return MIGRATE_VMA_SELECT_NONE;
+
+	minfo = (range->default_flags & HMM_PFN_REQ_MIGRATE) ?
+		range->migrate->flags : 0;
+
+	return minfo;
 }
 
 static inline void *hmm_migrate_pgmap_owner(struct hmm_range *range)
diff --git a/include/linux/mmu_notifier.h b/include/linux/mmu_notifier.h
index 5db78e5761c5..141fe6025b75 100644
--- a/include/linux/mmu_notifier.h
+++ b/include/linux/mmu_notifier.h
@@ -39,9 +39,12 @@ struct mmu_interval_notifier;
  * @MMU_NOTIFY_RELEASE: used during mmu_interval_notifier invalidate to signal
  * that the mm refcount is zero and the range is no longer accessible.
  *
- * @MMU_NOTIFY_MIGRATE: used during migrate_vma_collect() invalidate to signal
+ * @MMU_NOTIFY_MIGRATE: used during migration collection (migrate_vma_setup(),
+ * or hmm_range_fault() with HMM_PFN_REQ_MIGRATE) invalidate to signal
  * a device driver to possibly ignore the invalidation if the
- * owner field matches the driver's device private pgmap owner.
+ * owner field matches the driver's device private pgmap owner. A driver
+ * collecting through hmm_range_fault() with its own notifier must ignore the
+ * invalidation of its own migration (see hmm_range_fault()).
  *
  * @MMU_NOTIFY_EXCLUSIVE: conversion of a page table entry to device-exclusive.
  * The owner is initialized to the value provided by the caller of
diff --git a/mm/hmm.c b/mm/hmm.c
index 6600aac21ecd..20f26ac72881 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -1863,8 +1863,10 @@ static int __hmm_vma_walk_pmd(pmd_t *pmdp,
 			return r;
 		}
 
-		r = hmm_vma_handle_migrate_prepare(walk, pmdp, ptep, addr, hmm_pfns,
-						   &hmm_vma_walk->unmapped);
+		/* Only a collecting walk prepares the entry for migration */
+		r = minfo ? hmm_vma_handle_migrate_prepare(walk, pmdp, ptep, addr,
+							   hmm_pfns,
+							   &hmm_vma_walk->unmapped) : 0;
 		if (r == HMM_MIGRATE_REWALK || r == HMM_MIGRATE_SKIP) {
 			HMM_ASSERT_UNLOCKED(hmm_vma_walk);
 			/*
@@ -2172,6 +2174,10 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 
 	mmap_assert_locked(mm);
 
+	/* Already invalidated: nothing is walked, cleared or released */
+	if (range->notifier &&
+	    mmu_interval_check_retry(range->notifier, range->notifier_seq))
+		return -EBUSY;
 	/*
 	 * Migration takes its requests only from default_flags, so the input
 	 * pfns carry nothing. Clear them before the walk, so that collected
@@ -2311,17 +2317,56 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
  * the notifier may run meanwhile, or the migration uses a notifier of its
  * own (see Documentation/mm/hmm.rst).
  *
- * On any error, including -EBUSY, nothing stays collected, so the caller
- * doesn't call migrate_hmm_range_setup(). A migrating call clears
- * range->hmm_pfns before the walk and does not resume a previous attempt.
+ * On any error, including -EBUSY, nothing stays collected (the migration
+ * entries are restored and the folios released), so the caller doesn't
+ * call migrate_hmm_range_setup(). A migrating call clears range->hmm_pfns
+ * before the walk and does not resume a previous attempt.
  *
  * This is similar to get_user_pages(), except that it can read the page tables
  * without mutating them (ie causing faults).
  *
  * The mmap lock must be held by the caller and will remain held on return.
  * New users should prefer hmm_range_fault_unlocked_timeout() unless they
- * specifically need to keep the mmap lock held across the call. This helper
- * cannot support VMAs whose fault handlers need to drop the mmap lock.
+ * specifically need to keep the mmap lock held across the call like while
+ * migrating. This helper cannot support VMAs whose fault handlers need to
+ * drop the mmap lock.
+ *
+ * If want to do migration after faulting, call hmm_range_fault() with
+ * range.default_flags of HMM_PFN_REQ_MIGRATE, and optionally
+ * HMM_PFN_REQ_FAULT|HMM_PFN_REQ_WRITE, and initialize range->migrate field.
+ * range->migrate->vma will be populated during the call,
+ * and must be stable across the whole migrate process, which is
+ * why mmap_lock must be held around this call.
+ *
+ * When HMM_PFN_REQ_MIGRATE is set, migration collection may be partial on
+ * return and the caller takes responsibility for completing or aborting it.
+ * Collection is then best effort: a folio that can't be locked is left as
+ * reported, as is a large folio that can't be split. Entries under another
+ * migration
+ * are not waited for, as that could deadlock: they are reported as 0 (not
+ * valid) and not collected. Once folios have been collected nothing more is
+ * faulted, as a fault can run another driver's migrate_to_ram() that may
+ * wait for them: such entries are left as reported, while an entry that
+ * can't be faulted in at all still fails with -EFAULT. So before collecting
+ * anything in a pte table, the walk faults what that table needs further on
+ * first. Empty entries and the
+ * zero page of an anonymous vma are collected as holes without faulting,
+ * except in a vma registered for userfaultfd missing faults or for a write
+ * to a read-only vma. Faulting is refused (-EINVAL) when @range->migrate has
+ * a fault_page. Callers check HMM_PFN_VALID and HMM_PFN_MIGRATE per entry.
+ *
+ * Other tasks' faults on collected pages wait until the migration is
+ * finalized, so until migrate_vma_finalize() the caller must not take a lock
+ * that such a faulting task may hold.
+ *
+ * On success, the caller calls migrate_hmm_range_setup() and then either
+ * completes the migration (prepare destination pages, migrate_vma_pages(),
+ * update device mappings as needed, migrate_vma_finalize()) or aborts it
+ * (migrate_vma_pages() with no valid destination entries, then
+ * migrate_vma_finalize()).
+ *
+ * The mmap read lock must remain held until the migration has either been
+ * completed or aborted.
  */
 int hmm_range_fault(struct hmm_range *range)
 {
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index d37648813380..179a8c1e28d5 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -18,507 +18,6 @@
 #include <asm/tlbflush.h>
 #include "internal.h"
 
-static int migrate_vma_collect_skip(unsigned long start,
-				    unsigned long end,
-				    struct mm_walk *walk)
-{
-	struct migrate_vma *migrate = walk->private;
-	unsigned long addr;
-
-	for (addr = start; addr < end; addr += PAGE_SIZE) {
-		migrate->dst[migrate->npages] = 0;
-		migrate->src[migrate->npages++] = 0;
-	}
-
-	return 0;
-}
-
-static int migrate_vma_collect_hole(unsigned long start,
-				    unsigned long end,
-				    __always_unused int depth,
-				    struct mm_walk *walk)
-{
-	struct migrate_vma *migrate = walk->private;
-	unsigned long addr;
-
-	/* Only allow populating anonymous memory. */
-	if (!vma_is_anonymous(walk->vma))
-		return migrate_vma_collect_skip(start, end, walk);
-
-	if (thp_migration_supported() &&
-		(migrate->flags & MIGRATE_VMA_SELECT_COMPOUND) &&
-		(IS_ALIGNED(start, HPAGE_PMD_SIZE) &&
-		 IS_ALIGNED(end, HPAGE_PMD_SIZE))) {
-		migrate->src[migrate->npages] = MIGRATE_PFN_MIGRATE |
-						MIGRATE_PFN_COMPOUND;
-		migrate->dst[migrate->npages] = 0;
-		migrate->npages++;
-		migrate->cpages++;
-
-		/*
-		 * Collect the remaining entries as holes, in case we
-		 * need to split later
-		 */
-		return migrate_vma_collect_skip(start + PAGE_SIZE, end, walk);
-	}
-
-	for (addr = start; addr < end; addr += PAGE_SIZE) {
-		migrate->src[migrate->npages] = MIGRATE_PFN_MIGRATE;
-		migrate->dst[migrate->npages] = 0;
-		migrate->npages++;
-		migrate->cpages++;
-	}
-
-	return 0;
-}
-
-/**
- * migrate_vma_split_folio() - Helper function to split a THP folio
- * @folio: the folio to split
- * @fault_page: struct page associated with the fault if any
- *
- * If @folio is not the folio containing @fault_page, the caller must hold a
- * reference on @folio. The helper consumes that reference.
- *
- * Returns 0 on success
- */
-static int migrate_vma_split_folio(struct folio *folio,
-				   struct page *fault_page)
-{
-	int ret;
-	struct folio *fault_folio = fault_page ? page_folio(fault_page) : NULL;
-
-	/*
-	 * The lock and the reference of the fault handler stay with the
-	 * folio which holds the fault page after the split.
-	 */
-	if (folio == fault_folio)
-		return split_huge_page(fault_page);
-
-	folio_lock(folio);
-	ret = split_folio(folio);
-	folio_unlock(folio);
-	folio_put(folio);
-
-	return ret;
-}
-
-/** migrate_vma_collect_huge_pmd - collect THP pages without splitting the
- * folio for device private pages.
- * @pmdp: pointer to pmd entry
- * @start: start address of the range for migration
- * @end: end address of the range for migration
- * @walk: mm_walk callback structure
- * @fault_folio: folio associated with the fault if any
- *
- * Collect the huge pmd entry at @pmdp for migration and set the
- * MIGRATE_PFN_COMPOUND flag in the migrate src entry to indicate that
- * migration will occur at HPAGE_PMD granularity
- */
-static int migrate_vma_collect_huge_pmd(pmd_t *pmdp, unsigned long start,
-					unsigned long end, struct mm_walk *walk,
-					struct folio *fault_folio)
-{
-	struct mm_struct *mm = walk->mm;
-	struct folio *folio;
-	struct migrate_vma *migrate = walk->private;
-	spinlock_t *ptl;
-	int ret;
-	unsigned long write = 0;
-
-	ptl = pmd_lock(mm, pmdp);
-	if (pmd_none(*pmdp)) {
-		spin_unlock(ptl);
-		return migrate_vma_collect_hole(start, end, -1, walk);
-	}
-
-	if (pmd_trans_huge(*pmdp)) {
-		if (!(migrate->flags & MIGRATE_VMA_SELECT_SYSTEM)) {
-			spin_unlock(ptl);
-			return migrate_vma_collect_skip(start, end, walk);
-		}
-
-		folio = pmd_folio(*pmdp);
-		if (is_huge_zero_folio(folio)) {
-			spin_unlock(ptl);
-			return migrate_vma_collect_hole(start, end, -1, walk);
-		}
-		if (pmd_write(*pmdp))
-			write = MIGRATE_PFN_WRITE;
-	} else if (!pmd_present(*pmdp)) {
-		const softleaf_t entry = softleaf_from_pmd(*pmdp);
-
-		if (!softleaf_is_device_private(entry) ||
-		    !(migrate->flags & MIGRATE_VMA_SELECT_DEVICE_PRIVATE)) {
-			spin_unlock(ptl);
-			return migrate_vma_collect_skip(start, end, walk);
-		}
-
-		folio = softleaf_to_folio(entry);
-		if (folio->pgmap->owner != migrate->pgmap_owner) {
-			spin_unlock(ptl);
-			return migrate_vma_collect_skip(start, end, walk);
-		}
-
-		if (softleaf_is_device_private_write(entry))
-			write = MIGRATE_PFN_WRITE;
-	} else {
-		spin_unlock(ptl);
-		return -EAGAIN;
-	}
-
-	folio_get(folio);
-	if (folio != fault_folio && unlikely(!folio_trylock(folio))) {
-		spin_unlock(ptl);
-		folio_put(folio);
-		return migrate_vma_collect_skip(start, end, walk);
-	}
-
-	if (thp_migration_supported() &&
-		(migrate->flags & MIGRATE_VMA_SELECT_COMPOUND) &&
-		(IS_ALIGNED(start, HPAGE_PMD_SIZE) &&
-		 IS_ALIGNED(end, HPAGE_PMD_SIZE))) {
-
-		struct page_vma_mapped_walk pvmw = {
-			.ptl = ptl,
-			.address = start,
-			.pmd = pmdp,
-			.vma = walk->vma,
-		};
-
-		unsigned long pfn = page_to_pfn(folio_page(folio, 0));
-
-		migrate->src[migrate->npages] = migrate_pfn(pfn) | write
-						| MIGRATE_PFN_MIGRATE
-						| MIGRATE_PFN_COMPOUND;
-		migrate->dst[migrate->npages++] = 0;
-		migrate->cpages++;
-		ret = set_pmd_migration_entry(&pvmw, folio_page(folio, 0));
-		if (ret) {
-			migrate->npages--;
-			migrate->cpages--;
-			migrate->src[migrate->npages] = 0;
-			migrate->dst[migrate->npages] = 0;
-			goto fallback;
-		}
-		migrate_vma_collect_skip(start + PAGE_SIZE, end, walk);
-		spin_unlock(ptl);
-		return 0;
-	}
-
-fallback:
-	spin_unlock(ptl);
-	if (!folio_test_large(folio))
-		goto done;
-	ret = split_folio(folio);
-	if (fault_folio != folio)
-		folio_unlock(folio);
-	folio_put(folio);
-	if (ret)
-		return migrate_vma_collect_skip(start, end, walk);
-	if (pmd_none(pmdp_get_lockless(pmdp)))
-		return migrate_vma_collect_hole(start, end, -1, walk);
-
-done:
-	return -ENOENT;
-}
-
-static int migrate_vma_collect_pmd(pmd_t *pmdp,
-				   unsigned long start,
-				   unsigned long end,
-				   struct mm_walk *walk)
-{
-	struct migrate_vma *migrate = walk->private;
-	struct vm_area_struct *vma = walk->vma;
-	struct mm_struct *mm = vma->vm_mm;
-	unsigned long addr = start, unmapped = 0;
-	spinlock_t *ptl;
-	struct folio *fault_folio;
-	pte_t *ptep;
-
-again:
-	/* The fault page is in another folio once its folio has been split */
-	fault_folio = migrate->fault_page ?
-		page_folio(migrate->fault_page) : NULL;
-
-	/* [start, addr) is collected if we get here after splitting a folio */
-	if (pmd_trans_huge(*pmdp) || !pmd_present(*pmdp)) {
-		int ret = migrate_vma_collect_huge_pmd(pmdp, addr, end, walk, fault_folio);
-
-		if (ret == -EAGAIN)
-			goto again;
-		if (ret == 0) {
-			if (unmapped)
-				flush_tlb_range(walk->vma, start, end);
-			return 0;
-		}
-	}
-
-	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
-	if (!ptep)
-		goto again;
-	lazy_mmu_mode_enable();
-	ptep += (addr - start) / PAGE_SIZE;
-
-	for (; addr < end; addr += PAGE_SIZE, ptep++) {
-		struct dev_pagemap *pgmap;
-		unsigned long mpfn = 0, pfn;
-		struct folio *folio;
-		struct page *page;
-		softleaf_t entry;
-		pte_t pte;
-
-		pte = ptep_get(ptep);
-
-		if (pte_none(pte)) {
-			if (vma_is_anonymous(vma)) {
-				mpfn = MIGRATE_PFN_MIGRATE;
-				migrate->cpages++;
-			}
-			goto next;
-		}
-
-		if (!pte_present(pte)) {
-			/*
-			 * Only care about unaddressable device page special
-			 * page table entry. Other special swap entries are not
-			 * migratable, and we ignore regular swapped page.
-			 */
-			entry = softleaf_from_pte(pte);
-			if (!softleaf_is_device_private(entry))
-				goto next;
-
-			page = softleaf_to_page(entry);
-			pgmap = page_pgmap(page);
-			if (!(migrate->flags &
-				MIGRATE_VMA_SELECT_DEVICE_PRIVATE) ||
-			    pgmap->owner != migrate->pgmap_owner)
-				goto next;
-
-			folio = page_folio(page);
-			if (folio_test_large(folio)) {
-				int ret;
-
-				/* migrate_vma_split_folio() consumes this reference */
-				if (folio != fault_folio)
-					folio_get(folio);
-				lazy_mmu_mode_disable();
-				pte_unmap_unlock(ptep, ptl);
-				ret = migrate_vma_split_folio(folio,
-							  migrate->fault_page);
-
-				if (ret) {
-					if (unmapped)
-						flush_tlb_range(walk->vma, start, end);
-
-					return migrate_vma_collect_skip(addr, end, walk);
-				}
-
-				goto again;
-			}
-
-			mpfn = migrate_pfn(page_to_pfn(page)) |
-					MIGRATE_PFN_MIGRATE;
-			if (softleaf_is_device_private_write(entry))
-				mpfn |= MIGRATE_PFN_WRITE;
-		} else {
-			pfn = pte_pfn(pte);
-			if (is_zero_pfn(pfn) &&
-			    (migrate->flags & MIGRATE_VMA_SELECT_SYSTEM)) {
-				mpfn = MIGRATE_PFN_MIGRATE;
-				migrate->cpages++;
-				goto next;
-			}
-			page = vm_normal_page(migrate->vma, addr, pte);
-			if (page && !is_zone_device_page(page) &&
-			    !(migrate->flags & MIGRATE_VMA_SELECT_SYSTEM)) {
-				goto next;
-			} else if (page && is_device_coherent_page(page)) {
-				pgmap = page_pgmap(page);
-
-				if (!(migrate->flags &
-					MIGRATE_VMA_SELECT_DEVICE_COHERENT) ||
-					pgmap->owner != migrate->pgmap_owner)
-					goto next;
-			}
-			folio = page ? page_folio(page) : NULL;
-			if (folio && folio_test_large(folio)) {
-				int ret;
-
-				/* migrate_vma_split_folio() consumes this reference */
-				if (folio != fault_folio)
-					folio_get(folio);
-				lazy_mmu_mode_disable();
-				pte_unmap_unlock(ptep, ptl);
-				ret = migrate_vma_split_folio(folio,
-							  migrate->fault_page);
-
-				if (ret) {
-					if (unmapped)
-						flush_tlb_range(walk->vma, start, end);
-
-					return migrate_vma_collect_skip(addr, end, walk);
-				}
-
-				goto again;
-			}
-			mpfn = migrate_pfn(pfn) | MIGRATE_PFN_MIGRATE;
-			mpfn |= pte_write(pte) ? MIGRATE_PFN_WRITE : 0;
-		}
-
-		if (!page || !page->mapping) {
-			mpfn = 0;
-			goto next;
-		}
-
-		/*
-		 * By getting a reference on the folio we pin it and that blocks
-		 * any kind of migration. Side effect is that it "freezes" the
-		 * pte.
-		 *
-		 * We drop this reference after isolating the folio from the lru
-		 * for non device folio (device folio are not on the lru and thus
-		 * can't be dropped from it).
-		 */
-		folio = page_folio(page);
-		folio_get(folio);
-
-		/*
-		 * We rely on folio_trylock() to avoid deadlock between
-		 * concurrent migrations where each is waiting on the others
-		 * folio lock. If we can't immediately lock the folio we fail this
-		 * migration as it is only best effort anyway.
-		 *
-		 * If we can lock the folio it's safe to set up a migration entry
-		 * now. In the common case where the folio is mapped once in a
-		 * single process setting up the migration entry now is an
-		 * optimisation to avoid walking the rmap later with
-		 * try_to_migrate().
-		 */
-		if (fault_folio == folio || folio_trylock(folio)) {
-			bool anon_exclusive;
-			pte_t swp_pte;
-
-			if (pte_present(pte))
-				flush_cache_page(vma, addr, pte_pfn(pte));
-			anon_exclusive = folio_test_anon(folio) &&
-					  PageAnonExclusive(page);
-			if (anon_exclusive) {
-				pte = ptep_clear_flush(vma, addr, ptep);
-
-				if (folio_try_share_anon_rmap_pte(folio, page)) {
-					set_pte_at(mm, addr, ptep, pte);
-					if (fault_folio != folio)
-						folio_unlock(folio);
-					folio_put(folio);
-					mpfn = 0;
-					goto next;
-				}
-			} else {
-				pte = ptep_get_and_clear(mm, addr, ptep);
-			}
-
-			migrate->cpages++;
-
-			/* Set the dirty flag on the folio now the pte is gone. */
-			if (pte_present(pte) && pte_dirty(pte))
-				folio_mark_dirty(folio);
-
-			/* Setup special migration page table entry */
-			if (mpfn & MIGRATE_PFN_WRITE)
-				entry = make_writable_migration_entry(
-							page_to_pfn(page));
-			else if (anon_exclusive)
-				entry = make_readable_exclusive_migration_entry(
-							page_to_pfn(page));
-			else
-				entry = make_readable_migration_entry(
-							page_to_pfn(page));
-			if (pte_present(pte)) {
-				if (pte_young(pte))
-					entry = make_migration_entry_young(entry);
-				if (pte_dirty(pte))
-					entry = make_migration_entry_dirty(entry);
-			}
-			swp_pte = swp_entry_to_pte(entry);
-			if (pte_present(pte)) {
-				if (pte_soft_dirty(pte))
-					swp_pte = pte_swp_mksoft_dirty(swp_pte);
-				if (pte_uffd(pte))
-					swp_pte = pte_swp_mkuffd(swp_pte);
-			} else {
-				if (pte_swp_soft_dirty(pte))
-					swp_pte = pte_swp_mksoft_dirty(swp_pte);
-				if (pte_swp_uffd(pte))
-					swp_pte = pte_swp_mkuffd(swp_pte);
-			}
-			set_pte_at(mm, addr, ptep, swp_pte);
-
-			/*
-			 * This is like regular unmap: we remove the rmap and
-			 * drop the folio refcount. The folio won't be freed, as
-			 * we took a reference just above.
-			 */
-			folio_remove_rmap_pte(folio, page, vma);
-			folio_put(folio);
-
-			if (pte_present(pte))
-				unmapped++;
-		} else {
-			folio_put(folio);
-			mpfn = 0;
-		}
-
-next:
-		migrate->dst[migrate->npages] = 0;
-		migrate->src[migrate->npages++] = mpfn;
-	}
-
-	/* Only flush the TLB if we actually modified any entries */
-	if (unmapped)
-		flush_tlb_range(walk->vma, start, end);
-
-	lazy_mmu_mode_disable();
-	pte_unmap_unlock(ptep - 1, ptl);
-
-	return 0;
-}
-
-static const struct mm_walk_ops migrate_vma_walk_ops = {
-	.pmd_entry		= migrate_vma_collect_pmd,
-	.pte_hole		= migrate_vma_collect_hole,
-	.walk_lock		= PGWALK_RDLOCK,
-};
-
-/*
- * migrate_vma_collect() - collect pages over a range of virtual addresses
- * @migrate: migrate struct containing all migration information
- *
- * This will walk the CPU page table. For each virtual address backed by a
- * valid page, it updates the src array and takes a reference on the page, in
- * order to pin the page until we lock it and unmap it.
- */
-static void migrate_vma_collect(struct migrate_vma *migrate)
-{
-	struct mmu_notifier_range range;
-
-	/*
-	 * Note that the pgmap_owner is passed to the mmu notifier callback so
-	 * that the registered device driver can skip invalidating device
-	 * private page mappings that won't be migrated.
-	 */
-	mmu_notifier_range_init_owner(&range, MMU_NOTIFY_MIGRATE, 0,
-		migrate->vma->vm_mm, migrate->start, migrate->end,
-		migrate->pgmap_owner);
-	mmu_notifier_invalidate_range_start(&range);
-
-	walk_page_range_vma(migrate->vma, migrate->start, migrate->end,
-			&migrate_vma_walk_ops, migrate);
-
-	mmu_notifier_invalidate_range_end(&range);
-	migrate->end = migrate->start + (migrate->npages << PAGE_SHIFT);
-}
-
 /*
  * migrate_vma_check_page() - check if page is pinned or not
  * @page: struct page to check
@@ -533,8 +32,8 @@ static bool migrate_vma_check_page(struct page *page, struct page *fault_page)
 
 	/*
 	 * One extra ref because caller holds an extra reference, either from
-	 * folio_isolate_lru() for a regular folio, or migrate_vma_collect() for
-	 * a device folio.
+	 * folio_isolate_lru() for a regular folio, or the migration collection
+	 * in mm/hmm.c for a device folio.
 	 */
 	int extra = 1 + (page == fault_page);
 
@@ -687,8 +186,11 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
  * migrate_vma_setup() - prepare to migrate a range of memory
  * @args: contains the vma, start, and pfns arrays for the migration
  *
- * Returns: negative errno on failures, 0 when 0 or more pages were migrated
- * without an error.
+ * Returns: -EINVAL on invalid arguments, which include a VM_PFNMAP or
+ * VM_MIXEDMAP vma (not mm backed), -EFAULT for a VM_IO vma; 0 otherwise.
+ * A 0 return does not imply anything was collected; on
+ * return @args->cpages holds the number of pages prepared for migration
+ * (possibly 0).
  *
  * Prepare to migrate a range of memory virtual address range by collecting all
  * the pages backing each virtual address in the range, saving them inside the
@@ -698,6 +200,11 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
  * corresponding src array entry.  Then restores any pages that are pinned, by
  * remapping and unlocking those pages.
  *
+ * By default migrate_vma_setup() is best-effort: virtual addresses that cannot
+ * be collected are left with an empty src[] entry and the rest of the range
+ * still proceeds. Only anonymous memory is collected. Nothing is faulted in:
+ * pages that aren't present are skipped.
+ *
  * The caller should then allocate destination memory and copy source memory to
  * it for all those entries (ie with MIGRATE_PFN_VALID and MIGRATE_PFN_MIGRATE
  * flag set).  Once these are allocated and copied, the caller must update each
@@ -751,14 +258,27 @@ int migrate_vma_setup(struct migrate_vma *args)
 {
 	const struct vm_area_struct *vma = args->vma;
 	long nr_pages = (args->end - args->start) >> PAGE_SHIFT;
+	struct hmm_range range = {
+		.notifier = NULL,
+		.hmm_pfns = args->src,
+		.dev_private_owner = args->pgmap_owner,
+		.migrate = args,
+		.default_flags = HMM_PFN_REQ_MIGRATE
+	};
+	int ret;
 
 	args->start &= PAGE_MASK;
 	args->end &= PAGE_MASK;
+	range.start = args->start;
+	range.end = args->end;
+
 	if (!vma)
 		return -EINVAL;
 	/* The migrate_vma page walk has no hugetlb support. */
 	if (!vma_is_mm_backed(vma) || vma_is_hugetlb(vma) || vma_is_dax(vma))
 		return -EINVAL;
+	if (vma_test_single_mask(vma, VMA_SHADOW_STACK))
+		return -EINVAL;
 	if (nr_pages <= 0)
 		return -EINVAL;
 	if (args->start < vma->vm_start || args->start >= vma->vm_end)
@@ -772,14 +292,25 @@ int migrate_vma_setup(struct migrate_vma *args)
 	if (args->fault_page && !PageLocked(args->fault_page))
 		return -EINVAL;
 
-	memset(args->src, 0, sizeof(*args->src) * nr_pages);
+	/*
+	 * When anything is selected, hmm_range_fault() clears args->src
+	 * itself before its walk: without a notifier, faults or a lock drop,
+	 * nothing fails before that. Otherwise clear it here: the walk may
+	 * stop early and migrate_hmm_range_setup() reads every entry.
+	 */
+	if (!args->flags)
+		memset(args->src, 0, sizeof(*args->src) * nr_pages);
 	args->cpages = 0;
 	args->npages = 0;
 
-	migrate_vma_collect(args);
+	ret = hmm_range_fault(&range);
+	if (ret) {
+		/* Nothing stays collected on error */
+		memset(args->src, 0, sizeof(*args->src) * nr_pages);
+		return ret;
+	}
 
-	if (args->cpages)
-		migrate_vma_unmap(args);
+	migrate_hmm_range_setup(&range);
 
 	/*
 	 * At this point pages are locked and unmapped, and thus they have
-- 
2.55.0

