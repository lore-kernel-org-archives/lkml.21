Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100960;
	b=GDGT3EEEQfdMEU2dsAWygoAm91w3+jQngs/52w91DFhpIlVsKQECFGYIqWSTUh/K6z9j
	 QiiOm48ngYwPMr5OuwG9nBuYNvuA3Y0a7nSUjKLkNs7rS4bkPNljTk+t1GC7wYau/gppp
	 SavDBY1bY/ZE/f2i0AFEzRWNlkShLKbg4Vq2U24k3O/crDYMw41M6LwKlgCFVcQe3txxc
	 s8q4DxpDqPs9l+p83x6UlF/+6q3uOnLWqhTePkhZcbaCwfY0vSUlLLjJEbJxKg90KmDd8
	 wc3TMHoIu0XF4vBeQJ5UK88o6UUG7Wg4mwtFwlyMpcMq5tOhPE1eyAImTn3j2BLMfzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100960;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KwPVT2jgMn6ww+lqANZA9iZEExa7bCB0ysd94smbwwU=;
	b=xjnD5fLVMIlZWG2IFsoYLUX0U68YIb912eHRO+hQUo4UiSP2X/UXLhp7e8u/9uf4wZnX
	 02A/VhqwCymiao00kHV3HtuUiECHc2VNkZxQ03KUe9VaHGLXDGVpJdf9S7xBSCb5p0/oa
	 PxA6LNM0xgsHKXtOQvq32g+/S3tkq59s2Nb8ePs3c837kkKt1ZmkYj7fPlBYBRmeUG4An
	 DTuRNhsLN6xD6MKX7ca/nMgg/vRsAQF4IJfrwSufO/fnz70dEvUvf1DuP0v6iAC/XXwmR
	 8w/MptZpx6hxELROKwTCLYYHhz7EagcIB15s3VItTOrjFFDEUj41aOj+dGWxmP2UC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jJ4JUCeC;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=D6shTSVr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B3D606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B3D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jJ4JUCeC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=D6shTSVr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100960;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KwPVT2jgMn6ww+lqANZA9iZEExa7bCB0ysd94smbwwU=;
	b=jJ4JUCeCIKA+Z+UlhrTcEwMRIOt71CheJUTgOODMGb65Nj2Yg8UMUBdBt+eMwcqcbnysLX
	Y2TZ3QfUSK2REPly7LC3OfBqVLD35ESkNKATofmq6gY2SjOuQ8h2u0IJIXkB0xMgwSSFpl
	/6+v9+9V+doL5CceBlgVQ140wkBCoMs=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-500-vD1RqDNKPLS84uLk34RuXQ-1; Tue, 1 Dec 2026 04:55:57 +0000
X-MC-Unique: vD1RqDNKPLS84uLk34RuXQ-1
X-Mimecast-MFC-AGG-ID: vD1RqDNKPLS84uLk34RuXQ_1796100956
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c35382e6b4so850400e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796100956; x=1796705756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KwPVT2jgMn6ww+lqANZA9iZEExa7bCB0ysd94smbwwU=;
        b=D6shTSVrCB8IJ1EULUssmwDE1JeVmgrKqsn0NwUyvrECKHn+TVw9ArwvYxHncra0o6
         iZEeXi7bDOJ2jN+Q2dCAWogEi9IK6sZJAyvAW4IFHEg0IJU43SOryMzubSBcpY77L1va
         r8GZK/t1ubI/gkjCRoD1WLAjERUismNxuLoks3omwXe1yAaPJqcc/qE2gqfRuRP+g4FN
         bRPi/w3wAZao8L9AINS0cVlj031OyAZxrSrS8VqaSQvJPYYPMZOMTNbaXesKvZCTM6g9
         vC14dvT1HFwQTp6xHHI5+f6OBdkDr2srH8kQkEeLSR1YORbJScSxOR0hc31zUYvNpksg
         UvvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100956; x=1796705756;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KwPVT2jgMn6ww+lqANZA9iZEExa7bCB0ysd94smbwwU=;
        b=TpkLvaN4BxDdXsflORyiJb4YCCNWGkTq60Kh2g4A5QLukkwBfcgCkH8papBXfcfbbL
         0jl1M2owSDL91Lv6uNEYm8Yf5Y7QMXtu3a/SdkH42hVLN0Mu0GDKg6f/gvLm95PF2/BL
         rgsf/AgZod+6R06T0eehjgmTzCYPa65XvB53uatbOs3ai5kXQe4oRVLRMOD+dmJespMI
         X86HlknMm6wtB42Pfmc5Gn10NswL+fc/ukF0ihJEtbtYWDrkiyr/5e2qPp7F0AjKAI7l
         a5HevoB/oSo413cJ7HAfowJqTmIRySDWM0WFtdemuSb1ZSZtdwj00+Ecu/OLZ/vIZ8Ur
         hc8Q==
X-Forwarded-Encrypted: i=1; AL+hErHgt2za6E3eMN8N5llhzhOTwnYtDP6OikUK9rXM0dmiEvqBRuK2lpl28a9oUOTssI2dA04yE3BEFhUmqEY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+B184zG5X6M9OJOYJPlUW7ME2ubxnul1tV4rVx21Wet+GKzV7J
	M9bd4/SD2njv87iAB6esrYVOT9jJyxcqYR0pm8qpldmChyIsZ9GgxAzEPOfsC53XWyFF4dbsQOb
	upcjj8cRIG/a+cF8fghC68ep5ueDJNL5VS1ekuNT0MqdaP+BGWb9meW7RB7+W3jWr
X-Gm-Gg: AZFdTZfgdnnX0Xt3UF2HonLo75tXCoEmhu2HpRLDAMe4OPcQ+qAYZuO2gl3yL6/UrIg
	aKC3hNswWWMXqnq55LvFr7o4I/m4sWju4G+avCA3UAO2SfpieC+BLORLXkFjhrx+xB3t/qGnuSe
	xGE0RNpiSwAhhC7p/KsrQeGQe7PPelfzWQmQsu0yQ6WsSar/8vOBZpA8tLT/Npa5zaz2SRFpebQ
	24a1ejoAF6ahaGcaW8oJmrArK/j5cGo/EKExItqmpwN3dKIjHbeW6EoT2x3QtVFdfqoF8/EPfv6
	4GGSPE+HK71LfRSCz8A6gn57eP7Z+ejbUD9JsQlzOLgNlvEWvNHnsyUJUUQZqTsTjQ4hvykNdVy
	0sYTn4bq1SPFHlJjrLyfjvbScN18zjtbtG+MACtfHAmj1sdnfV5mIAXHfu0FCWbM4QucVrQ==
X-Received: by 2002:a05:6512:2398:b0:5c1:ae7f:2ea6 with SMTP id 2adb3069b0e04-5c1bc7b5e0amr10661377e87.19.1796100956115;
        Mon, 30 Nov 2026 20:55:56 -0800 (PST)
X-Received: by 2002:a05:6512:2398:b0:5c1:ae7f:2ea6 with SMTP id 2adb3069b0e04-5c1bc7b5e0amr10661373e87.19.1796100955645;
        Mon, 30 Nov 2026 20:55:55 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:55:55 -0800 (PST)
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
Subject: [PATCH v18 02/14] mm: add helper to convert HMM pfn to migrate pfn
Date: Tue,  1 Dec 2026 06:55:19 +0200
Message-ID: <20261201045531.3622535-3-mpenttil@redhat.com>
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
 include/linux/hmm.h     | 29 +++++++++++++++++-----
 include/linux/migrate.h |  3 ++-
 mm/migrate_device.c     | 55 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 80 insertions(+), 7 deletions(-)

diff --git a/include/linux/hmm.h b/include/linux/hmm.h
index 6f04e3932f5b..4f56f3419cb4 100644
--- a/include/linux/hmm.h
+++ b/include/linux/hmm.h
@@ -13,6 +13,8 @@
 
 struct mmu_interval_notifier;
 
+struct migrate_vma;
+
 /*
  * On output:
  * 0             - The page is faultable and a future call with 
@@ -27,13 +29,22 @@ struct mmu_interval_notifier;
  * HMM_PFN_P2PDMA_BUS - Bus mapped P2P transfer
  * HMM_PFN_DMA_MAPPED - Flag preserved on input-to-output transformation
  *                      to mark that page is already DMA mapped
+ * HMM_PFN_MIGRATE    - The entry is to be migrated. Note, HMM_PFN_MIGRATE
+ *                      alone without HMM_PFN_VALID denotes the
+ *                      empty page.
+ *                      This flag optionally together with HMM_PFN_COMPOUND
+ *                      are indicators for migrate_hmm_range_setup() to
+ *                      setup the migrate pfns.
+ * HMM_PFN_COMPOUND   - The entry represents a > 0 order page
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
@@ -48,11 +59,15 @@ enum hmm_pfn_flags {
 	HMM_PFN_P2PDMA     = 1UL << (BITS_PER_LONG - 5),
 	HMM_PFN_P2PDMA_BUS = 1UL << (BITS_PER_LONG - 6),
 
-	HMM_PFN_ORDER_SHIFT = (BITS_PER_LONG - 11),
+	/* Migrate request */
+	HMM_PFN_MIGRATE    = 1UL << (BITS_PER_LONG - 7),
+	HMM_PFN_COMPOUND   = 1UL << (BITS_PER_LONG - 8),
+	HMM_PFN_ORDER_SHIFT = (BITS_PER_LONG - 13),
 
 	/* Input flags */
 	HMM_PFN_REQ_FAULT = HMM_PFN_VALID,
 	HMM_PFN_REQ_WRITE = HMM_PFN_WRITE,
+	HMM_PFN_REQ_MIGRATE = HMM_PFN_MIGRATE,
 
 	HMM_PFN_FLAGS = ~((1UL << HMM_PFN_ORDER_SHIFT) - 1),
 };
@@ -107,6 +122,7 @@ static inline unsigned int hmm_pfn_to_map_order(unsigned long hmm_pfn)
  * @default_flags: default flags for the range (write, read, ... see hmm doc)
  * @pfn_flags_mask: allows to mask pfn flags so that only default_flags matter
  * @dev_private_owner: owner of device private pages
+ * @migrate: structure for migrating a range of a VMA
  */
 struct hmm_range {
 	struct mmu_interval_notifier *notifier;
@@ -117,6 +133,7 @@ struct hmm_range {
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
index b4660eeb975a..5db01a728fce 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1567,3 +1567,58 @@ int migrate_device_coherent_folio(struct folio *folio)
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
+			migrate->src[i] = migrate_pfn(page_to_pfn(hmm_pfn_to_page(pfn)));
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

