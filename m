Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100969;
	b=Ylyf/k5R/0M4U60DMC5lCLg/7jDhiTv6ejsX8f14oPn3ViL4D259mJvU3sKXbw6tJr5y
	 xIMnJBkwGmfCzDYDkfbAnonb836B/qlC5rsJYhxAnZCJ6vbzFY4nd9J6axuN/S08s4wb+
	 I8a2rwUXlDJS/xHD6tCMh0r89Yyhwu6cbQtILOsQOiLMaAZ01dJ6p8auy3AURw70Y+pWw
	 SnR3aXCiO0m/lslF5O6JE7G+F/Svg9fouvvyJk/5tMtGhrruYMMUqKVYmGe+22St0OPw6
	 Kpk8ky6Jk30MGI81m9NdxOsT/QNEoTZ7phtUv9dLtpmtHRHGJ9n2HryI+g7Uq2UITdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100969;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dMJXuIfdsZGZnFamIyHLU5QOuVkM3ZpwXltjf4PL9I4=;
	b=lcOM4h9T84nQl805WgaLwBmx2jwS+9NXuDaHOwB96UfC+FcWzWivOLAJ2mkKYRl1+d5g
	 k9RMccVd5Dwko/TlNGKSSym936ZmMN2oCXh/vDxex6cy68FhG5/w1XMKX3XetYK+dYmAF
	 8TsTle2+DyNkgEP+0LqjBVtmtiAaUb8FJBMnIhX8mWHu9lkJH2WXibU20z9n88ZwNTgfl
	 lpcmoG2hGSgPu/MLP4/9taV4wNy4zhOGtGHNpE6wpIItu5S0QOX4tVztHKdWphBo9i+Rb
	 YFKZoqRqbEtlMkgCJob6G5V6s3nquP1C3wkElfgFVcBL/olU94CS5s60nsBMZIw67eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JySVAHIM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Foi5kIT8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45221606A334
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45221606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JySVAHIM;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Foi5kIT8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100969;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dMJXuIfdsZGZnFamIyHLU5QOuVkM3ZpwXltjf4PL9I4=;
	b=JySVAHIMSuP8s296MB8OuuxvGWx1aKWPYKmUS0IOdQ5hJFcbOZ1CqZAB/bhT4bs6p3TjiO
	S+gQuNlKCyYWSRg7fcgSK5qLA3WSF1+cl1RpEyP5VI2nNzYvpHFRjoz3ObFNfuCMVtJ1vk
	IDoZAOKR4TpeOBZxhyc3sVz6g6Nu6cA=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-6UuBIqGPPSuikfpS9vRkdA-1; Tue, 1 Dec 2026 04:56:06 +0000
X-MC-Unique: 6UuBIqGPPSuikfpS9vRkdA-1
X-Mimecast-MFC-AGG-ID: 6UuBIqGPPSuikfpS9vRkdA_1796100965
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c3617caf7dso229298e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796100965; x=1796705765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dMJXuIfdsZGZnFamIyHLU5QOuVkM3ZpwXltjf4PL9I4=;
        b=Foi5kIT8dTeOcWiKLKkG1Ovf1EldPrGAuqkrTDN7jy+HD9eTOQ0X/LBQUXW4XQVoVD
         MKP9URVANygvkYyWGxQuiVUBn0+TzCWmg5jnNR6CXNgHyb7u31tkRGSZ0IsGwPvTAIX4
         J7VsJK9Wv+eLuOcxVd0WhkmTI9guZ5+OmmJc9TsUAOp7WBknohY0gHOEynFEDyYgAF/X
         f4cEcQrFtAzhrDqMW1Qz9u0v1VxPdlagTNUVkBjSU+Tb95Ur0JHTVJfYSQejFwUapS+z
         OILVrQvmooPQ2IvwOsfqAaJ7H4Lxsu8qGfI5fFwXUGZaoMYa1Hke+uWwRJRWohjhfnPK
         OGjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100965; x=1796705765;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dMJXuIfdsZGZnFamIyHLU5QOuVkM3ZpwXltjf4PL9I4=;
        b=D0n9s5H2xJT0jjME9m9SBTJtZ4pNi6tf0hseskEIIBXTqEnPlbXhmHhpKEL/7L9TD0
         cKLZmGuWu1iVzVFAEH5K5VgD/bwQ42VYE9GM5Pt68I3F/yYN3HFYMGn/14N66X6ndZNS
         TqboMs7VDJZv/r5ldgqUa3wIhFgogFsQeNJzJi5ms+rlE0Bq1e69Um98WBVFGNth3AuR
         jHR159yl5G2ihegpctcN4U2qfWvRLfebFZUnWP3pux/AGec3upOzszeZuj3LW3lQLLoy
         GYfJTleS7MEtV9vaOqs8+RdtLTHyjjhdd7P7q3FBaOWlggOTuAPBlrr10I5WGDzehkKq
         /WEg==
X-Forwarded-Encrypted: i=1; AL+hErExRAYiQx0SSH7xS9IFuXT4rrwxWTn8WYpKYU6Bf9KQdmAn35+8hy0ysePmjNSpn9heIDb/wH56jjkbTko=@vger.kernel.org
X-Gm-Message-State: APuU4Z84fk+rj6fl/CgH+L6wrph/iIbTOkyrFoAY7EG8pg00EdNNpCTK
	xccKaAlRAtENS3OJP5kuJf/MDV5xReG9DmFEekcRIwaZXAOmekX5DS+PHCTJRLaTvWj+uIqgXVH
	Dq9o2mZO4b+gNAEMVpNk7XQqyT1PdIr1czDt45j8iDFiIpxFrmZ+O9hwJvMLtpSxe
X-Gm-Gg: AZFdTZcpwYT4OmjM8YnwQiWusHH5Dtt6DI83G8kjRhQjPvA0LE+hhhAxL1P+8RluBr7
	97obAlM+QbC7TyjTfGo3hwZ20PcMoJ0e9GhB98uLwXlec02IvWvj9JR4GsSdkBMc84zFC+z+wFx
	1HelsyQmIlqUo3D5SCoHdCjHIL+xTP4dU3gMS9ve0KjRaCufESQb8Wd5lkH82g93A5lPvfkToCO
	ZyBHt+W/7mkQJH5ACWOYpQFUvun+NrjdXuTZWfaANCRPIRW9McTf3mSWh9FHZdkD0NuhTQfx8nU
	SHZvktmfLezAQnj80X4tZHAVz183/yN5ad5qLF7cMaJhlbGAjr1Wl1hk5Aw6LGI112Dptg1EOUN
	iBjQUfH4/KF1baH9id1JBJ3eW4Q/BzJVqc5Pf1zUWjCRljDzufieh1D9QFPo4jul6kPFvAQ==
X-Received: by 2002:a05:6512:1192:b0:5bf:f40e:b54 with SMTP id 2adb3069b0e04-5c1bc89c40cmr10599682e87.56.1796100965196;
        Mon, 30 Nov 2026 20:56:05 -0800 (PST)
X-Received: by 2002:a05:6512:1192:b0:5bf:f40e:b54 with SMTP id 2adb3069b0e04-5c1bc89c40cmr10599658e87.56.1796100964670;
        Mon, 30 Nov 2026 20:56:04 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:56:03 -0800 (PST)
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
Subject: [PATCH v18 05/14] mm/hmm: implement rollback for device page migration in HMM pagewalk
Date: Tue,  1 Dec 2026 06:55:22 +0200
Message-ID: <20261201045531.3622535-6-mpenttil@redhat.com>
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
pte and pmd level (marker plus the same page) and kept. When migrating,
a fault covers only the faulting page, so that our own migration entries
and caller owned device private pages later in the range are never
faulted; the walk then restarts at that page. Collected entries the walk
doesn't visit again stay collected and are released by finalize.

This comes before the collection itself, which the next patches add, so
that collection always has rollback in place. Until then it is a no-op.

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
 mm/hmm.c | 137 ++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 136 insertions(+), 1 deletion(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 747319b4ae81..273d0e364fd7 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -89,6 +89,33 @@ enum {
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
@@ -105,6 +132,8 @@ static int hmm_pfns_fill(unsigned long addr, unsigned long end,
 		}
 	}
 
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr, end, &range->hmm_pfns[i]);
+
 	if (migrate && thp_migration_supported() &&
 	    (minfo & MIGRATE_VMA_SELECT_COMPOUND) &&
 	    IS_ALIGNED(addr, HPAGE_PMD_SIZE) &&
@@ -233,6 +262,9 @@ static int hmm_vma_walk_hole(unsigned long addr, unsigned long end,
 			spin_unlock(hmm_vma_walk->ptl);
 			hmm_vma_walk->pmdlocked = false;
 		}
+		/* Entries collected from a vanished page table are gone */
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr, end,
+							hmm_pfns);
 		return hmm_record_fault(addr, end, required_fault, walk);
 	}
 	return hmm_pfns_fill(addr, end, hmm_vma_walk, 0);
@@ -268,6 +300,9 @@ static int hmm_vma_handle_pmd(struct mm_walk *walk, unsigned long addr,
 	cpu_flags = pmd_to_hmm_pfn_flags(range, pmd);
 	required_fault =
 		hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, cpu_flags);
+	/* Entries collected from a vanished page table are gone */
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr,
+						end, hmm_pfns);
 	if (required_fault) {
 		if (hmm_vma_walk->pmdlocked) {
 			spin_unlock(hmm_vma_walk->ptl);
@@ -325,6 +360,15 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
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
@@ -408,6 +452,9 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 
 	new_pfn_flags = pte_pfn(pte) | cpu_flags;
 out:
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr,
+						addr + PAGE_SIZE,
+						hmm_pfn);
 	*hmm_pfn = (*hmm_pfn & HMM_PFN_INOUT_FLAGS) | new_pfn_flags;
 	return 0;
 
@@ -418,7 +465,19 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	} else {
 		pte_unmap(ptep);
 	}
-	/* Fault any virtual address we were asked to fault */
+	/*
+	 * This pte needs a fault, so it is not our migration entry: a pfn
+	 * collected here earlier is gone, roll it back before faulting.
+	 */
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr,
+						addr + PAGE_SIZE, hmm_pfn);
+	/*
+	 * Fault any virtual address we were asked to fault. When migrating,
+	 * only this page: later ptes may be our own migration entries or
+	 * caller owned device private pages, which must not be faulted.
+	 */
+	if (hmm_select_migrate(range))
+		end = addr + PAGE_SIZE;
 	return hmm_record_fault(addr, end, required_fault, walk);
 }
 
@@ -445,6 +504,9 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 		if (softleaf_is_device_private_write(entry))
 			cpu_flags |= HMM_PFN_WRITE;
 
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk,
+							start, end,
+							hmm_pfns);
 		/*
 		 * Fully populate the PFN list though subsequent PFNs could be
 		 * inferred, because drivers which are not yet aware of large
@@ -466,6 +528,10 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 				spin_unlock(hmm_vma_walk->ptl);
 				hmm_vma_walk->pmdlocked = false;
 			}
+			/* Entries collected from a vanished page table are gone */
+			hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk,
+								addr, end,
+								hmm_pfns);
 			return hmm_record_fault(addr, end, required_fault, walk);
 		}
 		else
@@ -489,6 +555,54 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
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
@@ -511,6 +625,13 @@ static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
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
@@ -650,12 +771,26 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	if (thp_migration_supported() && pmd_is_migration_entry(pmd)) {
 		unsigned int required_fault =
 			hmm_range_need_fault(hmm_vma_walk, hmm_pfns_start, npages, 0);
+		/*
+		 * Our own migration entry, collected earlier in this walk.
+		 * Decided while the pmd lock (taken when migrating) still holds.
+		 */
+		bool own = minfo && hmm_pfn_collected(hmm_pfns_start[0]) &&
+			   hmm_pfn_to_page(hmm_pfns_start[0]) ==
+			   softleaf_to_page(softleaf_from_pmd(pmd));
 
 		if (hmm_vma_walk->pmdlocked) {
 			spin_unlock(hmm_vma_walk->ptl);
 			hmm_vma_walk->pmdlocked = false;
 		}
 
+		if (own)
+			return 0;
+
+		/* Not ours: entries collected from a vanished page table are gone */
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, start, end,
+							hmm_pfns_start);
+
 		/* Someone else's migration: when migrating, don't wait (see pte level) */
 		if (required_fault && !minfo) {
 			hmm_vma_walk->last = addr;
-- 
2.55.0

