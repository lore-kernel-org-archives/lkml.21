Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482565;
	b=jNQYgSEn2PEyxzCABW9PN4GCz71mQsL2XB+pc+bt0O1/YnpLpZf7d2SiVb9zBJfGkW1j
	 CSqq07bf4iXiJOmGratDxnI9C3BDxF9htQBVAz7ztJ2SXQcbkR4nckPEl/fhw9wUciKL8
	 pSUEC5BweBbcbx7albXj2mWOTQtXRc0thjb3Rn6Z+FE701/3OT5lXurdH6zEwvgRhAChA
	 tkKpGaQsuxuxC9P2hCNVQqKGRSefx6Axh05l4OsxEsaOU3m/uzxdg9pbqeA5o4oDCaJPO
	 vQpuqalTrgDRD0wcQ2+sjX07KzmxgmHFt6+NHr0JHfiprXmFSlPutMStXacNG8C7T5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482565;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/ifApK/lB0mGon4vCBeh0Vww03mfz5KM7B0PDsyPSD4=;
	b=lbzJqoFaoaYDvoVR3/TsoECyh3/LZ64QahKXYEzzlzMjY04AVEK2hv2E5iD527SUvsic
	 cGfefK1sgEBO6ArvOxumxlnlA3pEEZtrF+MMEndjP1ib8d8ELgZeUMp19EkFQ8kf0a/A7
	 WOs6QFUyttbG/n+ZablWMhZdmD5uWZPjK5RLMeRddl5+aWdi5WWBX6n/YybPNg73Zrfj6
	 6Bn3D1aM56q1tCg29QAvHkPLZ6ZSzgqP/WQw46lWQof4JJ70HZ76GbaOILPgirWEhCqpe
	 3WsuWVn4bS9HB5wobCpxJqnR/hiM76oE0Af1DnTZgSuWXnQGaayiItkwCRjddwbDBTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g5LKSqZB;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VDwc6XHN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4B0606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4B0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g5LKSqZB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VDwc6XHN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482563;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/ifApK/lB0mGon4vCBeh0Vww03mfz5KM7B0PDsyPSD4=;
	b=g5LKSqZBnOhmyuNY+75iyopbmrbDCMAVT91tWUzJW9/angfueV0HdJacVEAQBCfH6oh+3t
	CdMJoJFflxTX1yIKgDPxi2YBBHixDY8MY8/4PhygOX9PNO/NpKoOclQPWYCDgUuBpSZF1B
	7xEBvIV/pBDyGrBE2Ly5D2Suop6/va4=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-609-1wFstq3LNtOJK32SSh352A-1; Thu, 17 Dec 2026 04:42:41 +0000
X-MC-Unique: 1wFstq3LNtOJK32SSh352A-1
X-Mimecast-MFC-AGG-ID: 1wFstq3LNtOJK32SSh352A_1797482560
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c161813a6fso109177e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797482560; x=1798087360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ifApK/lB0mGon4vCBeh0Vww03mfz5KM7B0PDsyPSD4=;
        b=VDwc6XHNiPvZb7QM0htjeGjGqz8pfR0qd2qOCxEM7vjMyKnZ0nH9hgyB2sTB+1WSGg
         Bj1g6Fls+eICez6UKYPXEJydt29N0P/2dmiBcgicpphyw6q+5LCJQJNVkjQwxoMM8EUk
         CiWwysvIevoaUdCSiIwXKvWU3TcAFkS0+PoQY7N3u7GYNSb93hIRpuniZq69efrxHtrw
         3oeXiQgzH0XxC5iok7E7UM6UkPaYaddKWFum5jS/5Zlt+OxqF5W2r8DvW1LIXI7CfZhG
         casPz/sA67c8fKQOxzDQO0csmgdxifjmnpC6jqVCpVpti6NrfjeEXd6c10mPiOvAyXxi
         BoLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482560; x=1798087360;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ifApK/lB0mGon4vCBeh0Vww03mfz5KM7B0PDsyPSD4=;
        b=NsUetNyhorIG9RRRmRHrjwWQbnCou8vvTq6+JTN1bhYpOpcY0LvkwGA8zE/PNAyE24
         EEOQEqtzL4rQEsOqLlZ2noPzt3Avz1RTi6BJdIwjRUnaEqVco393KBZSxUSzKCG/GYM3
         XP5SBO6NYCoGghCyZ7nHEcmHWbpkCIPw98DLglPmE31Ro5uVyYp3/jW0zN0T8+XPz2i/
         0gpB2RjvuE9OOZZ3eA0vAMc9CJqisSbSvH42R8NFkKQdn8TMTkfUvyIXmhtrNWSwcNTg
         LuINoLLRiAFXzK2mePOyjIKXCbgDd57RzP9VU47J/6OFkSSbuIUyYbr9/pswCAhGtMdj
         Zmcw==
X-Forwarded-Encrypted: i=1; AL+hErFuk0ubNqmS1sPqnnT14w+EyqtwiY586mXiOEESONXpOv4wH3sPihlC9vS4AqNXpWpKaYyXMhsgmQlnwvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGI7KeQNSjP5km1QN4rZLeaJvzDbwoQAuUa0jDYy2nG7PniBsj
	/lnepiltfnNiPs9o6Yy0/wrP0xHDVYj3cBdf4I6lECuP06nVpbkmU8J7u4ofZJbC4/+xcAAP9Ds
	oaNWJRS4+Fug7LNPFWOXGN0kyZbTMyORnChtW6zsKQL3LddCItI+85gOG9wnPOnbw
X-Gm-Gg: AZFdTZfl7AVaSUyM7jqxAEJ057LznpdaD8nrrk43wYvkWS9JhcqKKtBFggjb/pwZCUj
	/Tj/EmL9Y4BwlW+DecrpRrdPgkO2EnSk4oxIhyARqhRdcBEj0q9yducCNi6IBtWjUdWzv9Krauz
	PaBsx4tcrQmguMhTYWlHgk7pSgDfPYufj1j9GtIlCVTfgKBXRnQ1VxGe9gS16ZPLN3EdSksa2QQ
	z2aZOhnGTEflOEyEAifu6wwfG7DZ26WC+vBZpLzmVIuP5Cjv75wDrihFWzXOhDBY3sGcfp5cPa1
	C//Ofz9w7QkfcBrZnAGId89y4gsjvkGdSdJ+VRMhjKw0FnPFRJ3fTH8JaHew4uiC01tW0igTDQb
	xY1hYE5REbcKNAiPsNioYh8WmFyM8eV15DKZnT7Dmy48pJBqF1JRPcMIGdSEomI1JbIG2Fdv6x1
	laHlby
X-Received: by 2002:a05:6512:10c2:b0:5c5:5203:7054 with SMTP id 2adb3069b0e04-5c55af17dc5mr173004e87.53.1797482560141;
        Wed, 16 Dec 2026 20:42:40 -0800 (PST)
X-Received: by 2002:a05:6512:10c2:b0:5c5:5203:7054 with SMTP id 2adb3069b0e04-5c55af17dc5mr172983e87.53.1797482559697;
        Wed, 16 Dec 2026 20:42:39 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:42:39 -0800 (PST)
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
Subject: [PATCH v19 02/19] mm: add helper to convert HMM pfn to migrate pfn
Date: Thu, 17 Dec 2026 06:41:51 +0200
Message-ID: <20261217044208.3464597-3-mpenttil@redhat.com>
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

The unified HMM/migrate_device pagewalk does the "collecting"
on the HMM side, so we need a helper to transfer pfns to the
migrate_vma world.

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
 include/linux/hmm.h     | 39 ++++++++++++++++++++++----
 include/linux/migrate.h |  3 +-
 mm/migrate_device.c     | 61 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 97 insertions(+), 6 deletions(-)

diff --git a/include/linux/hmm.h b/include/linux/hmm.h
index 6f04e3932f5b..0ff4b4a69282 100644
--- a/include/linux/hmm.h
+++ b/include/linux/hmm.h
@@ -13,6 +13,8 @@
 
 struct mmu_interval_notifier;
 
+struct migrate_vma;
+
 /*
  * On output:
  * 0             - The page is faultable and a future call with 
@@ -27,13 +29,25 @@ struct mmu_interval_notifier;
  * HMM_PFN_P2PDMA_BUS - Bus mapped P2P transfer
  * HMM_PFN_DMA_MAPPED - Flag preserved on input-to-output transformation
  *                      to mark that page is already DMA mapped
+ * HMM_PFN_MIGRATE    - The entry is to be migrated. Note, HMM_PFN_MIGRATE
+ *                      alone without HMM_PFN_VALID denotes the
+ *                      empty page.
+ *                      This flag optionally together with HMM_PFN_COMPOUND
+ *                      are indicators for migrate_hmm_range_setup() to
+ *                      setup the migrate pfns.
+ * HMM_PFN_COMPOUND   - With HMM_PFN_MIGRATE: the entry is collected whole, a
+ *                      large folio or, without HMM_PFN_VALID, a pmd sized
+ *                      hole (the map order only tells how the CPU maps a
+ *                      page, and holes have none)
  *
  * On input:
- * 0                 - Return the current state of the page, do not fault it.
- * HMM_PFN_REQ_FAULT - The output must have HMM_PFN_VALID or hmm_range_fault()
- *                     will fail
- * HMM_PFN_REQ_WRITE - The output must have HMM_PFN_WRITE or hmm_range_fault()
- *                     will fail. Must be combined with HMM_PFN_REQ_FAULT.
+ * 0                   - Return the current state of the page, do not fault it.
+ * HMM_PFN_REQ_FAULT   - The output must have HMM_PFN_VALID or hmm_range_fault()
+ *                       will fail
+ * HMM_PFN_REQ_WRITE   - The output must have HMM_PFN_WRITE or hmm_range_fault()
+ *                       will fail. Must be combined with HMM_PFN_REQ_FAULT.
+ * HMM_PFN_REQ_MIGRATE - For default_flags only, request to migrate the range,
+ *                       according to hmm_range.migrate.flags
  */
 enum hmm_pfn_flags {
 	/* Output fields and flags */
@@ -48,11 +62,24 @@ enum hmm_pfn_flags {
 	HMM_PFN_P2PDMA     = 1UL << (BITS_PER_LONG - 5),
 	HMM_PFN_P2PDMA_BUS = 1UL << (BITS_PER_LONG - 6),
 
+	/*
+	 * Migrate request. Device migration needs ZONE_DEVICE, only 64 bit:
+	 * elsewhere the flags are 0 and the pfn field keeps its width.
+	 */
+#ifdef CONFIG_DEVICE_MIGRATION
+	HMM_PFN_MIGRATE    = 1UL << (BITS_PER_LONG - 7),
+	HMM_PFN_COMPOUND   = 1UL << (BITS_PER_LONG - 8),
+	HMM_PFN_ORDER_SHIFT = (BITS_PER_LONG - 13),
+#else
+	HMM_PFN_MIGRATE    = 0,
+	HMM_PFN_COMPOUND   = 0,
 	HMM_PFN_ORDER_SHIFT = (BITS_PER_LONG - 11),
+#endif
 
 	/* Input flags */
 	HMM_PFN_REQ_FAULT = HMM_PFN_VALID,
 	HMM_PFN_REQ_WRITE = HMM_PFN_WRITE,
+	HMM_PFN_REQ_MIGRATE = HMM_PFN_MIGRATE,
 
 	HMM_PFN_FLAGS = ~((1UL << HMM_PFN_ORDER_SHIFT) - 1),
 };
@@ -107,6 +134,7 @@ static inline unsigned int hmm_pfn_to_map_order(unsigned long hmm_pfn)
  * @default_flags: default flags for the range (write, read, ... see hmm doc)
  * @pfn_flags_mask: allows to mask pfn flags so that only default_flags matter
  * @dev_private_owner: owner of device private pages
+ * @migrate: structure for migrating a range of a VMA
  */
 struct hmm_range {
 	struct mmu_interval_notifier *notifier;
@@ -117,6 +145,7 @@ struct hmm_range {
 	unsigned long		default_flags;
 	unsigned long		pfn_flags_mask;
 	void			*dev_private_owner;
+	struct migrate_vma      *migrate;
 };
 
 /*
diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index c6cce7925b9b..b778f8bba5a3 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -3,6 +3,7 @@
 #define _LINUX_MIGRATE_H
 
 #include <linux/mm.h>
+#include <linux/hmm.h>
 #include <linux/mempolicy.h>
 #include <linux/migrate_mode.h>
 #include <linux/hugetlb.h>
@@ -203,7 +204,7 @@ void migrate_device_pages(unsigned long *src_pfns, unsigned long *dst_pfns,
 			unsigned long npages);
 void migrate_device_finalize(unsigned long *src_pfns,
 			unsigned long *dst_pfns, unsigned long npages);
-
+void migrate_hmm_range_setup(struct hmm_range *range);
 #endif /* CONFIG_MIGRATION */
 
 #endif /* _LINUX_MIGRATE_H */
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index b4660eeb975a..1afd146b71ce 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1567,3 +1567,64 @@ int migrate_device_coherent_folio(struct folio *folio)
 		return 0;
 	return -EBUSY;
 }
+
+/**
+ * migrate_hmm_range_setup() - prepare to migrate a range of memory
+ * @range: contains pointer to struct migrate_vma to be set up.
+ *
+ * When collecting has been done with hmm_range_fault(), this
+ * should be called next, and completes range->migrate by
+ * populating migrate->src[] and migrate->dst[]
+ * using range->hmm_pfns[].
+ * Also, migrate->cpages and migrate->npages get initialized.
+ * After migrate_hmm_range_setup(), range->migrate is good
+ * for the rest of the migrate_vma_* flow.
+ *
+ * Called with the mmap lock still held from hmm_range_fault(), which must
+ * stay held until migrate_vma_finalize(), in sleepable context and without
+ * the driver's notifier lock: unmapping the collected pages can sleep and
+ * invalidate. Each collected entry holds a locked folio reference, released
+ * by migrate_vma_pages() and migrate_vma_finalize().
+ */
+void migrate_hmm_range_setup(struct hmm_range *range)
+{
+	struct migrate_vma *migrate = range->migrate;
+
+	if (!migrate)
+		return;
+
+	migrate->npages = (migrate->end - migrate->start) >> PAGE_SHIFT;
+	migrate->cpages = 0;
+
+	for (unsigned long i = 0; i < migrate->npages; i++) {
+		unsigned long pfn = range->hmm_pfns[i];
+
+		/*
+		 * We are only interested in entries to be
+		 * migrated.
+		 */
+		if (!(pfn & HMM_PFN_MIGRATE)) {
+			migrate->src[i] = 0;
+			migrate->dst[i] = 0;
+			continue;
+		}
+
+		migrate->cpages++;
+
+		/* HMM_PFN_MIGRATE without HMM_PFN_VALID denotes the special zero page */
+		if (pfn & HMM_PFN_VALID)
+			migrate->src[i] = migrate_pfn(pfn & ~HMM_PFN_FLAGS);
+		else
+			migrate->src[i] = 0;
+
+		migrate->src[i] |= MIGRATE_PFN_MIGRATE;
+		migrate->src[i] |= (pfn & HMM_PFN_WRITE) ? MIGRATE_PFN_WRITE : 0;
+		migrate->src[i] |= (pfn & HMM_PFN_COMPOUND) ? MIGRATE_PFN_COMPOUND : 0;
+		migrate->dst[i] = 0;
+	}
+
+	if (migrate->cpages)
+		migrate_vma_unmap(migrate);
+
+}
+EXPORT_SYMBOL(migrate_hmm_range_setup);
-- 
2.55.0

