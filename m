Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100982;
	b=SxD6y4y/I1HunUUXqD0vpKj5TBPmDpKfusFnHSP5llfNmZ4TSigQqt9JIRegHho5Ix1m
	 9fjaMiiJP+VsD+LWBN/JvO/qeE+DmJesr4SqOWmFBgJoZwO0NbYgf1wWJGX0fPOChPHs2
	 m/iEc8XU43aaApIeDgX5y0figAjz9TDCG53w1Pu1Nzp9VwUp167LFwLM7q5fWVHc07g81
	 FcTpatXlym/2/z3Q/q1wznG9aPPaT6eAdrzdac3tSNFqCf3Za+U343nTdwQkNvStKjFuA
	 Hgq+Nzf3jBDtBy8J97QQfezdvO9WEClxRafQjfM5NiE5/z6Tb8VofWmfngiI17PLMtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100982;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CXaK3LPJxJts03sL4iOOwVfddGsBacsAISfbN/chsCU=;
	b=xlEvUJxA7V5W/vr4EvYexX0rhFTAAWvzdQQS49q7jRPmDskzSNJhSb/IvhdrMdnudtl4
	 1FSXS+/rVPUwoSsCIGbrJTeeutFkSWjnSzAEivcUHCaIiRrjQyS7Otm/D4o4X2skvJFPn
	 Ly2FGwN399XxZNbxS6axxONhPI8rCiZ0/igctXQmi9kubgF4H/PmKXNjsXYip/lGLe9yv
	 4xWWOgjfRaNjUl/iU2BTSGzLGCf2phZKGrBNOWq7XReCXA9izzP8H8qdCePyA2FrgW1Co
	 KpyfLswY77ZwMdewTUcqpFuJVA/bA39TaeSs/rs1w7piKMNBZfdGNjyY2Pdrtpag2hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i6GBFG3S;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SbcTwiZV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489C9606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i6GBFG3S;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SbcTwiZV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100981;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CXaK3LPJxJts03sL4iOOwVfddGsBacsAISfbN/chsCU=;
	b=i6GBFG3SGwR9CgSAQ4WJpDmVjhibzznUR7b54JacRDtZsSJQYELm1NuNj7+NFlVjutf3Nj
	fdjPLNlCBsqnw2VzAY5ooO0svXVnwcz5poXQjerbGGxBSBZU+J4dknJiUJjVpgVMUpspCg
	tLo9tMg1KkHfvyqE/GWy2QojHCHJQhI=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-150-NMpdCHN7P624HPc8pL7Cuw-1; Tue, 1 Dec 2026 04:56:18 +0000
X-MC-Unique: NMpdCHN7P624HPc8pL7Cuw-1
X-Mimecast-MFC-AGG-ID: NMpdCHN7P624HPc8pL7Cuw_1796100977
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3adf57a6f70so45876101fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796100977; x=1796705777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CXaK3LPJxJts03sL4iOOwVfddGsBacsAISfbN/chsCU=;
        b=SbcTwiZVPZaBckF8hMht1Fb/0aRSBVlqUfEG5krP3p0mnqJEEB6c3teYPacjBQlrpf
         +PY9vUhqj2ri7n60bnP8HCiFyaYdr1ftMaTzYNOLC+Zyt3nMWQG9zLjus48Y6E/TBgyE
         qHAUZHX4sK8nRLqt4sQdN35PymnS4YDv865a7VW0UZqWvh+LH6vWMQp2qUusWDwl2j3A
         Ke7aJuuNe71nWtJHQwRYRXVPNRNT13Ks1U/6jeDXL2nm7EqTts7/dpdtgFBbUC9dkBMK
         vEoPiQEvocZFfzZGTA+Ywb6h1R47MCo1c0JVKcuWQ1AnKZ0fn8cWcHolRC4S7tyo7657
         IhvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100977; x=1796705777;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CXaK3LPJxJts03sL4iOOwVfddGsBacsAISfbN/chsCU=;
        b=2PtTSiZi6ISdfkL2T8Z0V3DHUbvOI9RwR8UambSWSJ3WSeLeEuq/VLZFGsDYB0Spvo
         qwropwZYpHMd2mPC2/MaPf/bZf9qtBeoKx+xhQjKzqDgQKwYEFBPJ2V6W3wvclXs3Wce
         kMsgRUYO3yFlqCee3iRLMWmTm40gt6gCXXRNcAwVgIqkC4blXg2uMI03XXGpj0PCsX85
         cRCcSJxUaEK6XCJ59PTffFcBaXCvIrkJgUjpBfkY3Se5c9e7QrhGxgMbuC5QGv6N5nWe
         XfL9V3v85BCZ3vgUGIoIuru5EMtUMTso7m/1surR9mTwdy3jfB/wim/Q32ApU2B8UA6I
         oyJQ==
X-Forwarded-Encrypted: i=1; AL+hErGi7n3F3biRar7x65QYGg30dG1RQAty2XQFrcDLCLvh+EtQm7phqif99qiRh15++RPJCqMREX0TE64EMn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+SvLZo6uYenHUDP96jsiFA7B193iUkaT80iTLCLftU5EbAnbh
	xul8qiki2IaJB9Z4pb5Rt6vTdzBc/bqQQwoDMUZ0FEvoUjq7jocdsjoYG2iJByjtmJtaiii2fCq
	GcQYWzugzXnOzW3YAHVMxNGd0XWM2BBeNpsFVCzPnn+XuX7JW7XQGxjSp7HuqZU4Q
X-Gm-Gg: AZFdTZfE6ViaFA46jb8w+Txpv7hdxlrQ78iy2H3dzk7bHuy7ix9njJMRJqrSAFhb1DM
	10ABI5zHDGhmubVS+lo8z+T3GtNdUEkEyjoYAHiN3gC18pllwY/RpSyhHbKMQyp3zw65EKtTh4X
	QsegKn/s8NLQpf9+rMepom7K8W5YEA/BKeWaJvHgDoN6H3RTSVGb47bDxuFuCMAJ3j2KpbhmYGU
	cs1cyhzRdVI8ELuiMb3YHQBtWNTLtd7D8gExe/+t1Oh6Ld1S5T/c7qa42toFAPdddzxbHnpEY2L
	mAVsZIFEVbA1J1iOIOD3PQadIwMg5IShRLYAnEZIqrKrvcWKZa4nLAVJU9z5onnhtiO+T2oGjh3
	vlcox7WTS/Bqt+4BgoTUcvI8hYRkfIq7ku5RKr0wUZKWNQ04as0/2vMO+Kf4xD0hSB/YPCw==
X-Received: by 2002:a05:6512:a85:b0:5bf:b7d8:dc0c with SMTP id 2adb3069b0e04-5c1bc8ceda9mr10304046e87.56.1796100976503;
        Mon, 30 Nov 2026 20:56:16 -0800 (PST)
X-Received: by 2002:a05:6512:a85:b0:5bf:b7d8:dc0c with SMTP id 2adb3069b0e04-5c1bc8ceda9mr10304019e87.56.1796100975901;
        Mon, 30 Nov 2026 20:56:15 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:56:15 -0800 (PST)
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
Subject: [PATCH v18 09/14] mm: enable device page migration from HMM pagewalk
Date: Tue,  1 Dec 2026 06:55:26 +0200
Message-ID: <20261201045531.3622535-10-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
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

HMM pagewalk has now the machinery to do the first phase of
device page migration, collecting the pfns and installing
migration ptes.

Enable migration in hmm_range_fault(), and change migrate_vma_setup() to
use HMM pagewalk path. Two new flags, MIGRATE_VMA_FAULT and
MIGRATE_VMA_WRITE, let migrate_vma_setup() callers fault in missing
pages, for read or for write, in the same walk. Without them, pages that
aren't present (swapped out, or another device's private pages) are
skipped, and shared pages after fork are migrated as they are, for every
process mapping them and read-only. MIGRATE_VMA_FAULT faults the missing
pages in, and MIGRATE_VMA_WRITE also breaks the sharing first, so the
device gets an exclusive writable copy, without a separate
hmm_range_fault() or GUP pass. When faulting, shared pages are collected
only after such a write fault: with MIGRATE_VMA_FAULT alone they stay in
place, as the walk can't hold a folio another process can fault on while
it sleeps in a fault itself (see the pte level collection commit). If a
fault fails, the partial collection is undone and migrate_vma_setup()
returns the error. Drivers that migrate on device fault use
hmm_range_fault() with HMM_PFN_REQ_MIGRATE directly, as the test_hmm and
nouveau changes later in this series do.

Only anonymous folios are collected now. The old collector also took
file folios, which could only move to system memory; no in-tree user
migrates those.

migrate_vma_setup() refuses shadow stack vmas up front, as in the
pending "mm/migrate_device: refuse to migrate shadow stacks". It also
refuses the fault flags together with a fault page: from
migrate_to_ram() the fault page is locked by do_swap_page(), and nested
faults must not start under it.

Without the fault flags, migrate_vma_setup() still fails only on invalid
arguments or an unsupported vma. nouveau's migrate_to_ram() leaks its
src/dst arrays when migrate_vma_setup() fails or collects nothing; that
is pre-existing (since c32287471077) and fixed by a later patch in this
series.

Also, the migrate_vma_collect*() based paths are now unused,
so delete them.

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
 include/linux/migrate.h                      |  10 +-
 include/linux/mmu_notifier.h                 |   3 +-
 mm/hmm.c                                     |  42 +-
 mm/migrate_device.c                          | 593 +++----------------
 6 files changed, 129 insertions(+), 523 deletions(-)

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
index 9513d1697232..b13600876083 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -188,6 +188,8 @@ enum migrate_vma_info {
 	MIGRATE_VMA_SELECT_DEVICE_PRIVATE = 1 << 1,
 	MIGRATE_VMA_SELECT_DEVICE_COHERENT = 1 << 2,
 	MIGRATE_VMA_SELECT_COMPOUND = 1 << 3,
+	MIGRATE_VMA_FAULT = 1 << 4,
+	MIGRATE_VMA_WRITE = 1 << 5,
 };
 
 struct migrate_vma {
@@ -230,10 +232,14 @@ struct migrate_vma {
  * here next to struct migrate_vma, which they use, and the !CONFIG_MIGRATION
  * stubs above let mm/hmm.c build without #ifdefs.
  */
-/* Migration collection in hmm_range_fault() is enabled later in the series */
 static inline enum migrate_vma_info hmm_select_migrate(struct hmm_range *range)
 {
-	return MIGRATE_VMA_SELECT_NONE;
+	enum migrate_vma_info minfo;
+
+	minfo = (range->default_flags & HMM_PFN_REQ_MIGRATE) ?
+		range->migrate->flags : 0;
+
+	return minfo;
 }
 
 static inline void *hmm_migrate_pgmap_owner(struct hmm_range *range)
diff --git a/include/linux/mmu_notifier.h b/include/linux/mmu_notifier.h
index 5db78e5761c5..1d5115df2bbc 100644
--- a/include/linux/mmu_notifier.h
+++ b/include/linux/mmu_notifier.h
@@ -39,7 +39,8 @@ struct mmu_interval_notifier;
  * @MMU_NOTIFY_RELEASE: used during mmu_interval_notifier invalidate to signal
  * that the mm refcount is zero and the range is no longer accessible.
  *
- * @MMU_NOTIFY_MIGRATE: used during migrate_vma_collect() invalidate to signal
+ * @MMU_NOTIFY_MIGRATE: used during migration collection (migrate_vma_setup(),
+ * or hmm_range_fault() with HMM_PFN_REQ_MIGRATE) invalidate to signal
  * a device driver to possibly ignore the invalidation if the
  * owner field matches the driver's device private pgmap owner.
  *
diff --git a/mm/hmm.c b/mm/hmm.c
index d2f5909940d3..c97ab0e4271e 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -1804,8 +1804,46 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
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
+ * reported, and if a large folio can't be locked for splitting or can't be
+ * split, the rest of its pmd range is not walked further (not faulted or
+ * collected), even with HMM_PFN_REQ_FAULT. Entries under another migration
+ * are not waited for, as that could deadlock: they are reported as 0 (not
+ * valid) and not collected. When faulting, a folio shared with other
+ * processes (after fork, or KSM) is not collected but left as reported (see
+ * hmm_migrate_collectable()); a write fault gives this process its own copy
+ * first. Callers check HMM_PFN_VALID and HMM_PFN_MIGRATE per entry.
+ *
+ * Other tasks' faults on collected pages wait until the migration is
+ * finalized, so the caller must not hold locks across the call that it
+ * takes again before migrate_vma_finalize().
+ *
+ * On success, the caller calls migrate_hmm_range_setup() and then either
+ * completes the migration (prepare destination pages, migrate_vma_pages(),
+ * update device mappings as needed, migrate_vma_finalize()) or aborts it as
+ * below. Either way migrate_vma_finalize() must be called.
+ *
+ * On any error, including -EBUSY, the caller must call
+ * migrate_hmm_range_setup(), migrate_vma_pages() with no valid destination
+ * entries, and migrate_vma_finalize() to abort the partial migration before
+ * retrying. A migrating call clears range->hmm_pfns on entry and does not
+ * resume a previous attempt.
+ *
+ * The mmap read lock must remain held until the migration has either been
+ * completed or aborted.
  */
 int hmm_range_fault(struct hmm_range *range)
 {
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 5db01a728fce..81fa96e92b94 100644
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
 
@@ -687,8 +186,12 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
  * migrate_vma_setup() - prepare to migrate a range of memory
  * @args: contains the vma, start, and pfns arrays for the migration
  *
- * Returns: negative errno on failures, 0 when 0 or more pages were migrated
- * without an error.
+ * Returns: -EINVAL on invalid arguments, -EFAULT for a VM_IO or VM_PFNMAP
+ * vma; with MIGRATE_VMA_FAULT or MIGRATE_VMA_WRITE, the hmm_range_fault()
+ * error (e.g. -EFAULT, -EPERM, -ENOMEM) if a fault fails, or -EINTR if a
+ * fatal signal is pending after a fault; 0 otherwise. A 0 return does not
+ * imply anything was collected; on return @args->cpages holds the number of
+ * pages prepared for migration (possibly 0). See the note on faulting below.
  *
  * Prepare to migrate a range of memory virtual address range by collecting all
  * the pages backing each virtual address in the range, saving them inside the
@@ -698,6 +201,29 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
  * corresponding src array entry.  Then restores any pages that are pinned, by
  * remapping and unlocking those pages.
  *
+ * By default migrate_vma_setup() is best-effort: virtual addresses that cannot
+ * be collected are left with an empty src[] entry and the rest of the range
+ * still proceeds. Only anonymous memory is collected.
+ *
+ * The optional flags MIGRATE_VMA_FAULT and MIGRATE_VMA_WRITE in @args->flags
+ * additionally fault in missing pages before collecting them, for read and for
+ * write respectively. If such a fault fails, the whole range is aborted: the
+ * partial collection is rolled back, @args->src is cleared, @args->cpages and
+ * @args->npages are reset to 0, and migrate_vma_setup() returns the error.
+ * Pages that just can't be collected (a folio that can't be locked or split,
+ * an entry under another migration) don't abort the range; their src[]
+ * entries stay empty, as without the flags. When faulting,
+ * pages shared with other processes (e.g. after fork) are only collected once
+ * a write fault has given this process its own copy: with MIGRATE_VMA_FAULT
+ * alone they stay in place.
+ *
+ * The faults are those the CPU would take: empty entries of anonymous memory
+ * get system pages, which are then collected and copied, rather than being
+ * left empty for device memory as below. In a vma that isn't anonymous a fault
+ * can have side effects, such as dirtying page cache, while only anonymous
+ * folios are collected. The fault flags can't be combined with
+ * @args->fault_page.
+ *
  * The caller should then allocate destination memory and copy source memory to
  * it for all those entries (ie with MIGRATE_PFN_VALID and MIGRATE_PFN_MIGRATE
  * flag set).  Once these are allocated and copied, the caller must update each
@@ -712,14 +238,14 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
  * consequences for the userspace process, so it must be avoided if at all
  * possible.
  *
- * For empty entries inside CPU page table (pte_none() or pmd_none() is true) we
- * do set MIGRATE_PFN_MIGRATE flag inside the corresponding source array thus
- * allowing the caller to allocate device memory for those unbacked virtual
- * addresses.  For this the caller simply has to allocate device memory and
- * properly set the destination entry like for regular migration.  Note that
- * this can still fail, and thus inside the device driver you must check if the
- * migration was successful for those entries after calling migrate_vma_pages(),
- * just like for regular migration.
+ * For empty entries inside CPU page table (pte_none() or pmd_none() is true),
+ * unless the fault flags fault them in, we do set MIGRATE_PFN_MIGRATE flag
+ * inside the corresponding source array thus allowing the caller to allocate
+ * device memory for those unbacked virtual addresses.  For this the caller
+ * simply has to allocate device memory and properly set the destination entry
+ * like for regular migration.  Note that this can still fail, and thus inside
+ * the device driver you must check if the migration was successful for those
+ * entries after calling migrate_vma_pages(), just like for regular migration.
  *
  * After that, the callers must call migrate_vma_pages() to go over each entry
  * in the src array that has the MIGRATE_PFN_VALID and MIGRATE_PFN_MIGRATE flag
@@ -751,14 +277,27 @@ int migrate_vma_setup(struct migrate_vma *args)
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
@@ -771,15 +310,37 @@ int migrate_vma_setup(struct migrate_vma *args)
 		return -EINVAL;
 	if (args->fault_page && !PageLocked(args->fault_page))
 		return -EINVAL;
+	/*
+	 * From migrate_to_ram() the fault page is locked by do_swap_page():
+	 * don't start nested faults under it.
+	 */
+	if (args->fault_page &&
+	    (args->flags & (MIGRATE_VMA_FAULT | MIGRATE_VMA_WRITE)))
+		return -EINVAL;
 
 	memset(args->src, 0, sizeof(*args->src) * nr_pages);
 	args->cpages = 0;
 	args->npages = 0;
 
-	migrate_vma_collect(args);
+	if (args->flags & MIGRATE_VMA_FAULT)
+		range.default_flags |= HMM_PFN_REQ_FAULT;
 
-	if (args->cpages)
-		migrate_vma_unmap(args);
+	if (args->flags & MIGRATE_VMA_WRITE)
+		range.default_flags |= HMM_PFN_REQ_FAULT | HMM_PFN_REQ_WRITE;
+
+	ret = hmm_range_fault(&range);
+
+	migrate_hmm_range_setup(&range);
+
+	/* Remove migration PTEs */
+	if (ret) {
+		migrate_vma_pages(args);
+		migrate_vma_finalize(args);
+		memset(args->src, 0, sizeof(*args->src) * nr_pages);
+		args->cpages = 0;
+		args->npages = 0;
+		return ret;
+	}
 
 	/*
 	 * At this point pages are locked and unmapped, and thus they have
-- 
2.55.0

