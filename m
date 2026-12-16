Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395119;
	b=bdaUMb3WSpxhouASt5ysheHoI48MFdxLawvtgE6GPnS6ZJhHj1zT6rgip4dgYFSa+5Vt
	 z+pkuDCmUaQCSqVVkPj3MHy63aOzK3prusf3oCag30TQe99PwSjhitbaojwmU5rsBDkQx
	 mbi54KDskMmYOgiECfjQ8ptMdW+dqNqfbuoXA/eQbfyrdKvGd5yopsjKwBg5u9prYkRR8
	 QG5D+8rIIs3YvpI++y4fqLI+FkC3BNEL0Nk1nY0N2nTv3/pIUuvnvnqmPagqqk3M19EH2
	 gRXxm7Xwe2TqMHCMdw6Unvoo4sJ35+UCcL9fjDreOx8ENSUfpBEexX4jA5Tn03nyLYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7+SzUDjiCPK5nHwoR8YrSD7Bl9eF7GNZZMX5LWh8xV0=;
	b=uAq972zxKhgzGXcMUy/6H0jd7PjZvJdsfgifbCrYPgCwI9m6d18qPlT2OulZN2e8+J98
	 Do6pljUrpmTsDc92Z84uf1SsIKuRyth+LugOPPIgNlrkK9FOC5sYsJdHI6qASNdtPrPe7
	 bjOG7EZN5C/wrg3gU7kcWQdVgMp5zTh3kZgZ1xpu9t07WN6B7Yb4OssvkER3oGdg0qi25
	 kJyW7gZPE8uIJaWMj0rV6LzX7XX5ydLJ9L/BY6Ur8jKKMMBAEdBCSjVmDUUcitknCCS0O
	 Eb0wfFeUXbkOULr0LIaF0Pjmvs1XQzV7WYvz6I4upnYKrusUJAuvU4Qd2tAKib+m4wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3lOZ4f5;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F2B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3lOZ4f5
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b5850629so823516a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395118; x=1797999918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+SzUDjiCPK5nHwoR8YrSD7Bl9eF7GNZZMX5LWh8xV0=;
        b=p3lOZ4f5AO28OXHqy0GyiqFgplp73CeW95okOFsRnybQa5cqskFnAkVJeYFZP2/K02
         E97/USdmiYNESfDQGj1ISvB7AFGGsQHbFi4hvwGR0y5tqF+klyr1KA1tJFtCFY/eMqWa
         O4rirLkmBMimMrRwXIDsbrZr6lS8x0BfpFmbvzMXKiyYU788uY7d+asWoGIhRSO/gqlF
         GbDPV5i7uAr7htReVAGtcAUqWUDiwXlgGqRXAoWEaSixzIC68BLxAaf0RkQgiPSw9LYv
         riSgMe2AP/nvmafJsBFxiUFzEZprudGgkX0JkWNdbHCEdYqIH+/doRY7pLzufeKTmpIN
         EfOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395118; x=1797999918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+SzUDjiCPK5nHwoR8YrSD7Bl9eF7GNZZMX5LWh8xV0=;
        b=HsL41khq6himmA6hQ/zN/5/neK4rOkWDCVJ5ZJnUPMxdlWJNYmdA9ljMyBdqE0NwBI
         phL7KKJcymAVDBC81zu5Ys9EgyInR1XqexsmRPHvfbACngeu2hxezKH4G6RBnEgXDm/F
         jQkDQkw1uusH5lS7Ew8RZ0NRWigfrCLSJTYzmw3asKtWb50KpFtPF9xSFxKy9xNKZLrP
         yRmCqhP70Y/8X0Uu9aGKY/+o5yrxlBLtt6GgFIkQKBPIPdC9QrN7r1iiWmxWzJR8ddzk
         ojhgLrA+INTc4HCNf69o9q+qaijbewJsfowY1088uHJ5sGjRdF25Pa5JZVLc1qnZ2Ny4
         lpTA==
X-Forwarded-Encrypted: i=1; AL+hErES8jbkm5WJvEmFksfJsxZ7VLvARz0OvwdJiXA10Otj8u3XHFzugwUIsGg4Dp4PQss47CouYWPEZw7JDWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt0TyUUMMvywhx+UPTZqJPWS85sDjGI2CgW/KfqFRK5TKpLSoJ
	DnF1PSFwogX4ZBiZHFh5vEqjjSZnCGOUva7ckSbjE2Jk7/7wd8ZtS/xv
X-Gm-Gg: AZFdTZfslr12yymPh6OKvWynj9UqZiIFDHV6pShuISqQRsUxTTFKF6RXYFWpfJ/VoB/
	vhuzxcelRfhJMPIXb9OTpRagC2dbZGZE8qhmHHnsbLCfdDKEpEHFsG/1ghfOV7uOFF6BLW4YgT3
	Mb9Xmr+ci4csqlX0NLWRzNmzNdOV4rbYyOt8Cx37ghNfQC3EZBx3GShTW2XYJZMsFIgRWwWCI3P
	a5yLnwO6vWfv5EGa3rKIMbAp/F/vTqcdmJRYYnUFQcS3fHPIUpMyRYPXpfj1D+SiL1ltOe3ATfe
	YQR2TkIZzolt9b8HlN3IPANlwkG6xDHR+Z/pf4KE/0LCJ+wpZaRnV9Ab05uq0soF9JklvkYZcRh
	sn1OFfEsYdOoNGSl6kqNwzcrtzpkiYQW2LTQSk87QtsI0ZHbOdBAjwGSQi4ceK3Qa+XliskkB38
	idfJLLj2UGLcJbQvcxx50jhF3866tfJxeDT0/V4c3R7yVJYyHjtZ24AhJYGfq8o5ah5D+Dqa1ch
	F5X9N7Wi1HaI14Fc5eR8Sr3dGTuvOJrQD66lc05qzVKG1fVwcf1uixY0QWmw8cRaD3JRAe9akwe
	/6RGM2z8wWAjQQdTUTUAAzCjaRRmuoxuwQLJXuk2kHwP/fjIke2L4Vlm+RvrJd4=
X-Received: by 2002:a05:6a00:1808:b0:8e3:ea71:84d0 with SMTP id d2e1a72fcca58-8f09d9bec48mr963513b3a.0.1797395117785;
        Tue, 15 Dec 2026 20:25:17 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm3741724b3a.6.2026.12.15.20.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:25:17 -0800 (PST)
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
Subject: [PATCH v3 3/3] mm/mlock: wait for migration entries during the mlock walk
Date: Wed, 16 Dec 2026 12:24:30 +0800
Message-ID: <20261216042430.3383748-2-chenwandun1@gmail.com>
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

Compaction can install migration entries before mlock marks a VMA locked.
For mlock(), the subsequent __mm_populate() can fault in the pages and
wait for migration to complete. However, for mlock2() with MLOCK_ONFAULT
or mlockall() with MCL_ONFAULT, populate_vma_page_range() skips
VM_LOCKONFAULT VMAs. As a result, the syscall can return while migration
is still in progress.

A subsequent access to these pages may have to wait for migration to
complete without priority inheritance, causing latency spikes on RT
kernels.

Fix this by waiting for migration entries during the mlock walk when
compact_unevictable_allowed is set to 0.

Suggested-by: Vlastimil Babka <vbabka@suse.cz>
Link: https://lore.kernel.org/lkml/c8793c0f-7156-4cb7-9e6e-7909397e2fff@kernel.org
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 include/linux/leafops.h | 11 +++++++++++
 mm/mlock.c              | 32 +++++++++++++++++++++++++-------
 2 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/include/linux/leafops.h b/include/linux/leafops.h
index 4c1476ae3234..2f91c0ec695d 100644
--- a/include/linux/leafops.h
+++ b/include/linux/leafops.h
@@ -626,6 +626,17 @@ static inline bool pmd_is_migration_entry(pmd_t pmd)
 	return softleaf_is_migration(softleaf_from_pmd(pmd));
 }
 
+/**
+ * pte_is_migration_entry() - Does this PTE entry encode a migration entry?
+ * @pte: PTE entry.
+ *
+ * Returns: true if the PTE encodes a migration entry, otherwise false.
+ */
+static inline bool pte_is_migration_entry(pte_t pte)
+{
+	return softleaf_is_migration(softleaf_from_pte(pte));
+}
+
 /**
  * softleaf_is_valid_pmd_entry() - Is the specified softleaf entry obtained from
  * a PMD one that we support at PMD level?
diff --git a/mm/mlock.c b/mm/mlock.c
index 1c70a7829394..83f93ec5ec18 100644
--- a/mm/mlock.c
+++ b/mm/mlock.c
@@ -25,6 +25,7 @@
 #include <linux/memcontrol.h>
 #include <linux/mm_inline.h>
 #include <linux/secretmem.h>
+#include <linux/leafops.h>
 
 #include "internal.h"
 
@@ -341,6 +342,7 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long addr,
 {
 	struct vm_area_struct *vma = walk->vma;
 	const bool lock = walk->private;
+	const bool wait_migration = lock && !compaction_allow_unevictable();
 	spinlock_t *ptl;
 	pte_t *start_pte, *pte;
 	pte_t ptent;
@@ -348,13 +350,22 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long addr,
 	unsigned int step = 1;
 	unsigned long start = addr;
 
+retry:
 	ptl = pmd_trans_huge_lock(pmd, vma);
 	if (ptl) {
-		if (!pmd_present(*pmd))
+		const pmd_t pmdval = pmdp_get(pmd);
+
+		if (!pmd_present(pmdval)) {
+			if (wait_migration && pmd_is_migration_entry(pmdval)) {
+				spin_unlock(ptl);
+				pmd_migration_entry_wait(vma->vm_mm, pmd);
+				goto retry;
+			}
 			goto out;
-		if (is_huge_zero_pmd(*pmd))
+		}
+		if (is_huge_zero_pmd(pmdval))
 			goto out;
-		folio = pmd_folio(*pmd);
+		folio = pmd_folio(pmdval);
 		if (folio_is_zone_device(folio))
 			goto out;
 		if (lock)
@@ -366,14 +377,21 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long addr,
 
 	start_pte = pte_offset_map_lock(vma->vm_mm, pmd, addr, &ptl);
 	if (!start_pte) {
-		walk->action = ACTION_AGAIN;
-		return 0;
+		if (pmd_none(pmdp_get_lockless(pmd)))
+			return 0;
+		goto retry;
 	}
 
 	for (pte = start_pte; addr != end; pte++, addr += PAGE_SIZE) {
 		ptent = ptep_get(pte);
-		if (!pte_present(ptent))
-			continue;
+		if (!pte_present(ptent)) {
+			if (!wait_migration ||
+			    !pte_is_migration_entry(ptent))
+				continue;
+			pte_unmap_unlock(start_pte, ptl);
+			migration_entry_wait(vma->vm_mm, pmd, addr);
+			goto retry;
+		}
 		folio = vm_normal_folio(vma, addr, ptent);
 		if (!folio || folio_is_zone_device(folio))
 			continue;
-- 
2.43.0

