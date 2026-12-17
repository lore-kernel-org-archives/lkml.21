Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482574;
	b=RM9yMspwAXgWoSPuFkruHQxepkROS9htV3AOFkUl7Acy+TRGJNzMLeV3X3mBocnxW5Al
	 dF1+W5k6aNGrONH/hRKkyDMtiGop3JjersN8U35XhpCSDSYMp76h1wFkwG+dWfW5JBswL
	 MaFCvVjN7NTs51DuETz77918e0pPKfF8i0bb14zgVrnrKE4aISaphNteU4/PGXPSuL+GI
	 ybWN6hv/PSuyY2O43mvo4r7zpImYVvkeXN65RSRe02uMksiwxyX9DAIaaqDoqIndGOmYv
	 Q3cTn+zGg180mDSnfSfzZREZg84UfJT1o69TaqKERiQTxT8pu25UShy//SOeRX2DlxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482574;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sqw/rxB32uuaTEhvQVXz2y78JlJTE78PxQD21pDjL9E=;
	b=DLd/nXiekYcs5p61uCJdzLsxZJSTEJQNr0uSJiQW1/eY+CqTv4leMZcaE7PX8AjWsvDk
	 SxM2eYc8wTSAvLEA5y1d+pr0pPtcv2FUlOlwt/tRmS0qar3IO7YGCzGXjuZsYxvihxWFz
	 On/FMtcqpCx617snIkYcxIk0MSkfM37XkCZC8mmaLfd30Bv9mapBntCTeV+Sfb78q6Ihx
	 Lo9vCTcj1nsgzM3W6BJ2yLH+HSOUIQ9d9IK/ISbF+eEQqYU0qVsqAXjwfYZQRhcQ4oL4m
	 rYQ4eNMTZMIYNW52r/G7HejKsv1ZyqUer2TB7HQkoyPUHi6BK+35abKyGFJiuMpNUDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=asWe+Hfj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JcJm6xa3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B565B606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B565B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=asWe+Hfj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JcJm6xa3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482572;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sqw/rxB32uuaTEhvQVXz2y78JlJTE78PxQD21pDjL9E=;
	b=asWe+HfjYKtqA7igDUw+brDjIAoTs3E10sAB5gsmJ/dLNs4XlKOxAOSHOILljqB0ycGNU5
	m7YBkoAVIscREMH9xzfn1DofX6iZ4g2rHFQWIdu4s4iQwMOh1LIrhoZhXZYBCWo0YlsR8I
	TNeDFNAhhVFLoRmzk7z7hB0aYMYh7Mk=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-96-3gmib2kLMgmo2Np9iTpi9Q-1; Thu, 17 Dec 2026 04:42:50 +0000
X-MC-Unique: 3gmib2kLMgmo2Np9iTpi9Q-1
X-Mimecast-MFC-AGG-ID: 3gmib2kLMgmo2Np9iTpi9Q_1797482569
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c1af55abb2so119446e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797482569; x=1798087369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sqw/rxB32uuaTEhvQVXz2y78JlJTE78PxQD21pDjL9E=;
        b=JcJm6xa3MQagNy3ZHj1fYHcbuJl06Xj+obBj8G50jgKlCAb7YRpOFKxJMStO3K7/fE
         aHQg+1nyIoV/YBFfx6Pcd4k0IQa3L4i24ZSkue/W+gklJDkv4Y6q+4I7oJ85Z8YA/F/H
         J8cLF4xAF8EwAaWnOYrculd/6aVl7ytgf4hqFh2VYBWUEBndAE7OIzNRsAFrRbnhvtLW
         LaY4uihafGhrWOoZK8AaKRrKrEnnQTgDpGkqZvvJotnj1RWd37FKQSLUmZIAAaLX1DDz
         EIXxczkQjvMQN4jYadpMa0LZJj7H4wNvkiSZuJdn3fDv0Ebd9cXwFzjG0DKRSdI+tT35
         SyzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482569; x=1798087369;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sqw/rxB32uuaTEhvQVXz2y78JlJTE78PxQD21pDjL9E=;
        b=PLXPc57sCqNh1S1MwLE2UjPKLzi8+mvEzqJYnTc8xAJzW4meL7OFFYp4n3kaTCUzt1
         7TJtGAsuVpY/U/ZDATVJj8EtkyvIf6ypzBTuoV470FPr/lpGcpdbpl17dQN5qDDWlvK/
         4yVg4XESYe1M/sH6JIC0mXBWBeBN3oaGsmYEpDAufh4aJITRI0YCh5kjZ6CnhqqqOzv2
         SbcOVHtuIvQ9JlewWUBlbwiaPz/QdcfCsqjsvqlWC6LNFCK6igpnUVqS2fTfyT8BIpzc
         G76NCSrZ9NNxtcA/vWjD5oYvStP83iWKXYPluEmtNZuFU2O8ut1Rdi+DpL6QgVqvomnn
         6g5g==
X-Forwarded-Encrypted: i=1; AL+hErG0wjBzp7yrevV8Ilm00wh6CK1mLfahrKsbm46/HXaPeYh0WO1sATZGpV65wgxrQjpCyQpOpbM8veumv1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC5DQVQd6Ie1bVHLoSk9+kexQbofUO7NOBlab4bq2oCNuPilpe
	9XVT5a2HgqLzT909PVnu9TvNkK7rz5nHs880I2puXi3a5ETN8+05iIkk8h7qnVsGf+v4Mr+ap6I
	zOYxKYPnKtBrcvw2wan+IOshkNYU9k1VvDfVQktQG+GqP88ISKLU36QOuhos5+Vyo
X-Gm-Gg: AZFdTZdvK6dCMUtzXJHVSRl2TyHUQRDpPAVWrQRyofwSBEq3MySyQdbWDng9DvXvQ7U
	vbyyzzP7Is4RO5Xgr4RpcyHpOoAgeJQYqo+QGXCYBJ8Tx+f4wOrdqaO1TBsVs//YchiWDUD19wb
	+p/k2FEWB4B2bRy4ypWdrdBqeOdFm0wV/SJYW/Vri1M4XfYFbg1p2u84E7A3OYHZtimJOKap/DO
	lG/AKa/4F0/SPXHK3PEEIRLHOazFb4X/9ui4apMY+vTT/JXlQ8a6xhtomG7gHzhbVWe7oziLAPC
	lHInivXtm2zMN/68D1nPspZcFQYYBP5q6pusV5NujceBX6S55b/IHhKxdOXNaKHjM9KEFiHj9tg
	U/iB0T05VSbRhMpttP8CLL3SNmy/8eNlxMsAGtIzqJ+NokS7mDYhcoKc6TtKsPcwOYG0jVsFv2G
	aioWCU
X-Received: by 2002:a05:6512:3ca9:b0:5c3:b25f:2c36 with SMTP id 2adb3069b0e04-5c55af2e860mr158939e87.66.1797482569056;
        Wed, 16 Dec 2026 20:42:49 -0800 (PST)
X-Received: by 2002:a05:6512:3ca9:b0:5c3:b25f:2c36 with SMTP id 2adb3069b0e04-5c55af2e860mr158918e87.66.1797482568585;
        Wed, 16 Dec 2026 20:42:48 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:42:47 -0800 (PST)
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
Subject: [PATCH v19 05/19] mm/hmm: implement rollback for device page migration in HMM pagewalk
Date: Thu, 17 Dec 2026 06:41:54 +0200
Message-ID: <20261217044208.3464597-6-mpenttil@redhat.com>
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

During the migration pagewalk, the PTE table could be cleared and/or
changed into PMD leaf or even another PTE table while dropped locks.

In these cases the possibly inserted migration ptes are gone. We have
to however undo the collecting done so far, so unlock the folios and
drop reference taken.

During the pagewalk we notice such scenarios if going to recollect a pfn
but have already committed to migrate the entry with HMM_PFN_MIGRATE, in
which case do rollback. Rollback clears HMM_PFN_VALID, HMM_PFN_MIGRATE
and HMM_PFN_COMPOUND, which is safe, as migration is entirely driven by
default_flags. The marker helpers are private to mm/hmm.c.

For the revisit to happen, our own migration entries are recognized at
pte and pmd level (marker plus the same page) and kept; after a fault
the walk restarts at the faulting page. Collected entries the walk
doesn't visit again stay collected and are released by finalize.

This comes before the collection itself, which the next patches add, so
that collection always has rollback in place. Until then it is a no-op.
The fault paths need no rollback: a migrating walk doesn't fault once it
holds collected folios, which hmm_range_need_fault() enforces from the
patch that adds collection. Nor does the walk come back to an entry it
collected at pte level: after the pte lock is dropped it goes on from
where it was, and a pmd that changed is handled again for the whole
range, rolling back what was collected.

This is the simple form of the rollback: the patches adding collection
gate it on a revisit of the range and, at the pmd level, run it after
the pmd lock is dropped. The checks for our own migration entries are
defensive: with the walk as it ends up, it doesn't meet them again.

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
 mm/hmm.c | 123 +++++++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 119 insertions(+), 4 deletions(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 11bd6014b360..0f8e1842445c 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -118,6 +118,33 @@ enum {
 			      HMM_PFN_P2PDMA_BUS,
 };
 
+/*
+ * hmm_pfn_collected() - is this pfn entry prepared for migration ?
+ * If collected the folio's refcount is increased and the folio
+ * is locked.
+ */
+static inline bool hmm_pfn_collected(unsigned long hmm_pfn)
+{
+	return (hmm_pfn & (HMM_PFN_VALID | HMM_PFN_MIGRATE)) ==
+		(HMM_PFN_VALID | HMM_PFN_MIGRATE);
+}
+
+/*
+ * hmm_pfn_rollback_collected() - undoes the collection of hmm_pfn
+ *
+ * Note for total rollback the folio's refcount has to be put
+ * and folio has to be unlocked.
+ */
+static inline unsigned long hmm_pfn_rollback_collected(unsigned long hmm_pfn)
+{
+	return hmm_pfn & ~(HMM_PFN_VALID | HMM_PFN_MIGRATE | HMM_PFN_COMPOUND);
+}
+
+static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *hmm_vma_walk,
+						    unsigned long start,
+						    unsigned long end,
+						    unsigned long *hmm_pfn);
+
 static int hmm_pfns_fill(unsigned long addr, unsigned long end,
 			 struct hmm_vma_walk *hmm_vma_walk, unsigned long cpu_flags)
 {
@@ -136,6 +163,8 @@ static int hmm_pfns_fill(unsigned long addr, unsigned long end,
 		}
 	}
 
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr, end, &range->hmm_pfns[i]);
+
 	compound = migrate && thp_migration_supported() &&
 		   (minfo & MIGRATE_VMA_SELECT_COMPOUND);
 
@@ -309,6 +338,10 @@ static int hmm_vma_handle_pmd(struct mm_walk *walk, unsigned long addr,
 		return hmm_record_fault(addr, end, required_fault, walk);
 	}
 
+	/* Entries collected from a vanished page table are gone */
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr,
+						end, hmm_pfns);
+
 	pfn = pmd_pfn(pmd) + ((addr & ~PMD_MASK) >> PAGE_SHIFT);
 	for (i = 0; addr < end; addr += PAGE_SIZE, i++, pfn++) {
 		hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
@@ -358,6 +391,15 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	if (!pte_present(pte)) {
 		const softleaf_t entry = softleaf_from_pte(pte);
 
+		/*
+		 * Our own migration entry, collected earlier in this walk:
+		 * keep the collected pfn, don't fault or roll it back.
+		 */
+		if (softleaf_is_migration(entry) && hmm_select_migrate(range) &&
+		    hmm_pfn_collected(*hmm_pfn) &&
+		    hmm_pfn_to_page(*hmm_pfn) == softleaf_to_page(entry))
+			return 0;
+
 		/*
 		 * Don't fault in device private pages owned by the caller,
 		 * just report the PFN.
@@ -464,6 +506,9 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 		if (softleaf_is_device_private_write(entry))
 			cpu_flags |= HMM_PFN_WRITE;
 
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk,
+							start, end,
+							hmm_pfns);
 		/*
 		 * Fully populate the PFN list though subsequent PFNs could be
 		 * inferred, because drivers which are not yet aware of large
@@ -505,6 +550,54 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 #endif  /* CONFIG_ARCH_HAS_PMD_SOFTLEAVES */
 
 #ifdef CONFIG_DEVICE_MIGRATION
+/*
+ * Due to dropping ptl locks for splitting for instance, would we
+ * overwrite already collected pfns? This could happen when pmd
+ * pointing to a page table has vanished and been replaced with
+ * a leaf pmd, or another page table. In that case unref and unlock
+ * the folios, the pfns of which were collected from the disappeared
+ * page tables.
+ *
+ * Migrate mode drives fault/migration requests only via range->default_flags.
+ * (HMM_PFN_VALID | HMM_PFN_MIGRATE) denotes a collected entry and can safely
+ * be cleared from hmm_pfn[].
+ *
+ * Rollback is only needed for entries the walk visits again, where a stale
+ * marker would be mistaken for our own migration entry. Collected entries
+ * that are not revisited stay marked, and the caller's migrate_vma_pages()
+ * and migrate_vma_finalize() release them even if their migration ptes
+ * vanished meanwhile.
+ */
+static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *hmm_vma_walk,
+						    unsigned long start,
+						    unsigned long end,
+						    unsigned long *hmm_pfn)
+{
+	struct hmm_range *range = hmm_vma_walk->range;
+	struct migrate_vma *migrate = range->migrate;
+	struct folio *fault_folio;
+	enum migrate_vma_info minfo;
+	struct folio *folio;
+	unsigned long i;
+
+	minfo = hmm_select_migrate(range);
+	if (!minfo)
+		return;
+
+	fault_folio = migrate->fault_page ?
+		page_folio(migrate->fault_page) : NULL;
+
+	for (i = 0; start < end; start += PAGE_SIZE, i++) {
+		if (hmm_pfn_collected(hmm_pfn[i])) {
+			folio = page_folio(hmm_pfn_to_page(hmm_pfn[i]));
+			if (folio != fault_folio)
+				folio_unlock(folio);
+			folio_put(folio);
+			hmm_pfn[i] = hmm_pfn_rollback_collected(hmm_pfn[i]);
+		}
+	}
+}
+
 static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
 					      pmd_t *pmdp,
 					      unsigned long start,
@@ -527,6 +620,13 @@ static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
 }
 
 #else
+static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *hmm_vma_walk,
+						    unsigned long start,
+						    unsigned long end,
+						    unsigned long *hmm_pfn)
+{
+}
+
 static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
 					      pmd_t *pmdp,
 					      unsigned long start,
@@ -672,11 +772,11 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	/*
 	 * After goto again the pmd is read again. A pte table is walked on
 	 * from addr. Anything else is handled for the whole range from start:
-	 * the pte table was freed (a pmd isn't collapsed over migration
+	 * the pte table was freed (a pmd isn't collapsed over our migration
 	 * entries), so whatever was collected in [start, addr) lost its
-	 * migration ptes with it. The collection added by later patches rolls
-	 * such entries back, unlocking and releasing their folios, before
-	 * their entries are written again; here nothing is collected yet.
+	 * migration ptes with it, and is rolled back, its folios unlocked and
+	 * released, before its entries are written again (see
+	 * hmm_vma_handle_migrate_prepare_rollback()).
 	 */
 again:
 	hmm_pfns = &range->hmm_pfns[(addr - range->start) >> PAGE_SHIFT];
@@ -706,8 +806,23 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	}
 
 	if (thp_migration_supported() && pmd_is_migration_entry(pmd)) {
+		/*
+		 * Our own migration entry, collected earlier in this walk.
+		 * Decided while the pmd lock (taken when migrating) still holds.
+		 */
+		bool own = minfo && hmm_pfn_collected(hmm_pfns_start[0]) &&
+			   hmm_pfn_to_page(hmm_pfns_start[0]) ==
+			   softleaf_to_page(softleaf_from_pmd(pmd));
+
 		hmm_vma_walk_pmd_unlock(hmm_vma_walk);
 
+		if (own)
+			return 0;
+
+		/* Not ours: entries collected from a vanished page table are gone */
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, start, end,
+							hmm_pfns_start);
+
 		/* Someone else's migration: when migrating, don't wait (see pte level) */
 		if (!minfo &&
 		    hmm_range_need_fault(hmm_vma_walk, hmm_pfns_start, npages, 0)) {
-- 
2.55.0

