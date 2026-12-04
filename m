Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412556;
	b=5PKkPpsR5jybOHnfG9ge8SZLP3ELbhQKQAF6HqlwnaL5BM5HGVE6evUkRGt1RtG/zDiv
	 JAKkaU2KgKFFNeDlCUO+op04cVtDyttRcHjszpGO77eMDEQFyRSe/ek/uK/svx9zkOPAq
	 fxnLwfKsjPy1hEbGcZAQ9cpA0epTy7sDZ+cl40ZniGPfrLjIkimTgWTmK2LRuVLGXqrRG
	 h9kPfbRJQH84yaqj1ZoEvHTgbL66vnthoeEWklj5o6GhhPl96+Y3ofJ/sQFFOxJKmDfy4
	 BvknNK4jXA/cinUaA7XWOiBveR0VjVN+njbHnBDqDiaUy0ac0EoeNNVH71FgTKvU+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=JDdTxYRAAER7JeY9D1cAdb6jiz83Jp6cSxpJGIKKYZg=;
	b=D0Lul1qVOvg6/rs5GxCS4XhZFbe20nDSNUOoURR9ZbPOl0BJ1bwQXoTQe2KUOg8r6vsq
	 R1w7Ro+WF5BS77TeEH43kI0u2TGTFWVBQRnX9zZ3QM4ajbvhwbYQsNlHaaSPX0fbZwayD
	 pvNl2JVSDLFhacwigLxN+RwNU1pN38CdcVdYltrcd6vCCNSsi0LWN+43S3x/lYccMqYvq
	 IJhelbNm2kaSuvEumnQqjDi8Q4x/KUOSn4XOArgT19tiPCpuWFbmRlSsdpgPGUZR0uSbY
	 H5KsMBy4e1VTD03qBMvpjggZFLmkcmN10TgdxeUQ4S1zSw/Ne+cAdIpKNxXD63a129A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RsFipWw3;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24204606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24204606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RsFipWw3
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so1917180eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412555; x=1797017355; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JDdTxYRAAER7JeY9D1cAdb6jiz83Jp6cSxpJGIKKYZg=;
        b=RsFipWw3wzzHgOqrlB1EthUa5PMWtOTQiF7B455jUWO3vSS4jYg+5u9YgZAbaOcMBS
         DdeIj/IKPHPr1MJ3EZsgaBds5QkhZ0e5UP/K6puQL/qcHRcp/Q2+EONsVqFZhuyWTBwq
         TRed/u6KWu30qbVv7TDxim58DkuXqIJ7+6KQ73HIuu3UGBXQlVSnRzRp72H/bgr/P2do
         yQlK5KmAqgidFZXZtlHMnWYOMKLPhX/cY5Fn3mVcWNo38/ZnOV89JHpBvocLyRVMKafd
         oR31GOWazeiyfJiI8jLN3t6ApxmUJxLbg9wGGDoSoKkLPpwutxFJe6IBipjIcYv6/Ah6
         xk3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412555; x=1797017355;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JDdTxYRAAER7JeY9D1cAdb6jiz83Jp6cSxpJGIKKYZg=;
        b=h+e08a3Y8mhxEZQAYGxC+rnerF91bzUbFAXoSYnedH3GdnNoXm+aQbeir6teHTxlSK
         9Cj9Iyi2RbC3vGkEG1SNiibCa5gwIpLfFcGn1qIBTBgwirsEvi7xjg04GaNbaT6vgxJo
         pkLs1RPKJIkvKaEhaAPfx/H/POW1vonY2QH9Oe5aMocG+etW9ATigEetzJbIK2F/Zd+n
         vooq7lSNJjOWia95ZS5zCm5kQuPglPQe2TMMJAXx6c+afUSj9+ppOz1K7hPCHQd7FbP5
         GZwbkQeWC2Hkud99RQgMdQfCXJ/69nIfqiSOFVX3wHfgZlc5iWLzQLBiWoFkPAydBmH6
         VWSA==
X-Forwarded-Encrypted: i=1; AL+hErHTvi69jHmKeeJ4P6odT6lSfytH9MjSTGEKIj1BUTJz3F9R731LR3c31dp8KrYscplsRFpX6pu7TFLNDJY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FB/Z6EEclKDQbHiMWBzH5lFh/G9c1kWKLYraOM11vsH3hWyeV
	U9rblewEjWJP2MtZWutC00m5sw/eVuG/fWXxp1J8rGkCP/2+ZSpcISDrX3DeAWbvqjpchkIwBnw
	pow==
X-Received: from dlbvv2.prod.google.com ([2002:a05:7022:5f02:b0:1b5:ca58:64cc])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:1113:b0:15a:4155:3d9d
 with SMTP id a92af1059eb24-1b5d71202b6mr2753182c88.31.1796412554854; Fri, 04
 Dec 2026 11:29:14 -0800 (PST)
Date: Fri,  4 Dec 2026 19:29:12 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204192912.513546-1-elkin@google.com>
Subject: [PATCH v5] mm/migrate_device: consolidate compound folio handling
From: Elkin Cruz <elkin@google.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Hui Su <sh_def@163.com>, rppt@kernel.org, vbabka@kernel.org, 
	Balbir Singh <balbirs@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Hui Su <sh_def@163.com>

Commit dc41e961a269 ("mm/migrate_device: avoid out-of-bounds writes for
compound folios") added handling for compound folios that do not fit in
the remaining PFN array.

migrate_device_range() and migrate_device_pfns() duplicate the logic for
locking device PFNs, encoding compound folios, and handling this boundary
condition.

A compound folio cannot be represented partially for migration. Use
WARN_ON_ONCE() when one does not fit in the remaining PFN array, while
retaining the defensive handling: release the current folio's lock and
reference, clear the remaining entries, and stop collecting.

Move the shared collection and encoding logic into a helper so both
interfaces handle compound folios consistently. Keep the reference,
lock, size lookup, and PFN encoding together so cleanup acts on the folio
whose reference and lock were acquired. Also use memset() for compound
folio tail entries instead of open-coding the clearing loop.

If a PFN cannot be referenced or its folio cannot be locked, leave that
source entry clear and continue at page granularity. Compound tail pages
have a zero page->_refcount, so folio_get_nontail_page() cannot acquire
them. They are therefore skipped one slot at a time. This preserves
collection of later allocated pages in a device chunk containing free
PFNs.

Document that an encountered compound folio must fit entirely in the
remaining range or PFN array.

Link: https://lore.kernel.org/r/c99ca53a-73ef-4a0c-8738-eba1cc89bea2@kernel.org
Link: https://lore.kernel.org/r/60634ab5-3fcc-42fb-8722-4ba6771acfda@kernel.org
Suggested-by: David Hildenbrand <david@kernel.org>
Signed-off-by: Hui Su <sh_def@163.com>
[elkin@google.com: rebase onto next-20261204 to retain pin_anon_rmap()]
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v5 (refreshed by Elkin Cruz):
- Rebase Hui Su's v4 onto next-20261204 as requested by David
  Hildenbrand.
- Retain pin_anon_rmap() from commit 11990871862e ("mm/migrate_device:
  fix use-after-free of the anon rmap") inside
  migrate_device_collect_folio(), checking WARN_ON_ONCE(nr > remaining)
  before pin_anon_rmap() to avoid an unnecessary pin/unpin on truncated
  compound folios.

Testing on v5:
- W=1 compile-tested (mm/migrate_device.o) against next-20261204 only.
  No KUnit tests were run.
- Disclosure: I had AI assistance for this effort. I checked that the
  code seemed sensible and adapted well from Hui's v4. It was
  compile-tested against next-20261204.

v4 (Hui Su): https://lore.kernel.org/linux-mm/20260924041210.13d04b8be24495fc593665283d2e4453d449502f@163.com/
Related thread (withdrawn): https://lore.kernel.org/r/20261125222713.1450385-1-elkin@google.com

Prior v4 testing note (Hui Su, on x86_64 with KASAN):
- 7/7 private-device HMM THP cases passed on the exact v4 tree.
- Local KUnit validation covered success, get/trylock failure, and
  truncated compound-folio paths.

Changes in v4:
- Fold migrate_device_pfn_lock() into migrate_device_collect_folio() so
  the folio whose reference and lock are acquired is also used for size
  and cleanup decisions.
- When a PFN cannot be referenced or its folio cannot be locked, leave
  only the current entry clear and continue at page granularity. Compound
  tails have a zero page->_refcount, so folio_get_nontail_page() cannot
  acquire them.
- Use WARN_ON_ONCE() with defensive cleanup when a compound folio does
  not fit in the remaining array, as suggested by David Hildenbrand.
- Document that a compound folio occupies consecutive page-granular
  entries and must fit entirely in the remaining PFN array.

Changes in v3:
- Keep the source entry zero when migrate_device_pfn_lock() fails instead
  of setting MIGRATE_PFN_COMPOUND, while still consuming and clearing all
  slots belonging to the compound folio.
- Use VM_WARN_ON_ONCE() for the truncated compound-folio invariant while
  keeping defensive cleanup independent of CONFIG_DEBUG_VM, as suggested
  by Balbir Singh.

Changes in v2:
- Fix the helper parameter indentation and keep the declaration to two
  lines, as suggested by David Hildenbrand.

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9

 mm/migrate_device.c | 101 +++++++++++++++++++++++---------------------
 1 file changed, 52 insertions(+), 49 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index a953e7acbea6..4e9de8160cb0 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1416,27 +1416,55 @@ void migrate_vma_finalize(struct migrate_vma *migrate)
 }
 EXPORT_SYMBOL(migrate_vma_finalize);
 
-static unsigned long migrate_device_pfn_lock(unsigned long pfn)
+/*
+ * Collect a device folio into the page-granular PFN array.
+ *
+ * Return the number of entries consumed. Return 1 with a clear source entry
+ * if the current PFN cannot be referenced, locked, or have its anonymous
+ * rmap pinned. Return 0 if a compound folio does not fit in the remaining
+ * array and collection should stop.
+ */
+static unsigned int migrate_device_collect_folio(unsigned long *src_pfn,
+		unsigned long pfn, unsigned long remaining)
 {
-	unsigned long src_pfn = migrate_pfn(pfn) | MIGRATE_PFN_MIGRATE;
+	unsigned long entry = migrate_pfn(pfn) | MIGRATE_PFN_MIGRATE;
 	struct folio *folio;
+	unsigned int nr;
+
+	*src_pfn = 0;
 
 	folio = folio_get_nontail_page(pfn_to_page(pfn));
 	if (!folio)
-		return 0;
+		return 1;
 
 	if (!folio_trylock(folio)) {
 		folio_put(folio);
-		return 0;
+		return 1;
 	}
 
-	if (!pin_anon_rmap(folio, &src_pfn)) {
+	nr = folio_nr_pages(folio);
+
+	if (WARN_ON_ONCE(nr > remaining)) {
 		folio_unlock(folio);
 		folio_put(folio);
+		memset(src_pfn, 0, remaining * sizeof(*src_pfn));
 		return 0;
 	}
 
-	return src_pfn;
+	if (!pin_anon_rmap(folio, &entry)) {
+		folio_unlock(folio);
+		folio_put(folio);
+		return 1;
+	}
+
+	*src_pfn = entry;
+
+	if (nr > 1) {
+		*src_pfn |= MIGRATE_PFN_COMPOUND;
+		memset(src_pfn + 1, 0, (nr - 1) * sizeof(*src_pfn));
+	}
+
+	return nr;
 }
 
 /**
@@ -1457,36 +1485,22 @@ static unsigned long migrate_device_pfn_lock(unsigned long pfn)
  * migrating pages that aren't free before unmapping them. Drivers may then
  * allocate destination pages and start copying data from the device to CPU
  * memory before calling migrate_device_pages().
+ *
+ * A compound folio must fit entirely in the remaining range.
  */
 int migrate_device_range(unsigned long *src_pfns, unsigned long start,
 			unsigned long npages)
 {
-	unsigned long i, j, pfn;
+	unsigned long i, pfn;
 
 	for (pfn = start, i = 0; i < npages; pfn++, i++) {
-		struct page *page = pfn_to_page(pfn);
-		struct folio *folio = page_folio(page);
-		unsigned int nr = 1;
+		unsigned int nr;
 
-		src_pfns[i] = migrate_device_pfn_lock(pfn);
-		nr = folio_nr_pages(folio);
-		if (nr > npages - i) {
-			if (src_pfns[i] & MIGRATE_PFN_MIGRATE) {
-				unpin_anon_rmap(folio, src_pfns[i]);
-				folio_unlock(folio);
-				folio_put(folio);
-			}
-			memset(&src_pfns[i], 0,
-			       (npages - i) * sizeof(*src_pfns));
+		nr = migrate_device_collect_folio(&src_pfns[i], pfn, npages - i);
+		if (!nr)
 			break;
-		}
-		if (nr > 1) {
-			src_pfns[i] |= MIGRATE_PFN_COMPOUND;
-			for (j = 1; j < nr; j++)
-				src_pfns[i+j] = 0;
-			i += j - 1;
-			pfn += j - 1;
-		}
+		i += nr - 1;
+		pfn += nr - 1;
 	}
 
 	migrate_device_unmap(src_pfns, npages, NULL);
@@ -1502,34 +1516,23 @@ EXPORT_SYMBOL(migrate_device_range);
  *
  * Similar to migrate_device_range() but supports non-contiguous pre-populated
  * array of device pages to migrate.
+ *
+ * Entries for different folios may be non-contiguous, but a compound folio
+ * must occupy consecutive page-granular entries and fit entirely in the
+ * remaining PFN array.
  */
 int migrate_device_pfns(unsigned long *src_pfns, unsigned long npages)
 {
-	unsigned long i, j;
+	unsigned long i;
 
 	for (i = 0; i < npages; i++) {
-		struct page *page = pfn_to_page(src_pfns[i]);
-		struct folio *folio = page_folio(page);
-		unsigned int nr = 1;
+		unsigned long pfn = src_pfns[i];
+		unsigned int nr;
 
-		src_pfns[i] = migrate_device_pfn_lock(src_pfns[i]);
-		nr = folio_nr_pages(folio);
-		if (nr > npages - i) {
-			if (src_pfns[i] & MIGRATE_PFN_MIGRATE) {
-				unpin_anon_rmap(folio, src_pfns[i]);
-				folio_unlock(folio);
-				folio_put(folio);
-			}
-			memset(&src_pfns[i], 0,
-			       (npages - i) * sizeof(*src_pfns));
+		nr = migrate_device_collect_folio(&src_pfns[i], pfn, npages - i);
+		if (!nr)
 			break;
-		}
-		if (nr > 1) {
-			src_pfns[i] |= MIGRATE_PFN_COMPOUND;
-			for (j = 1; j < nr; j++)
-				src_pfns[i+j] = 0;
-			i += j - 1;
-		}
+		i += nr - 1;
 	}
 
 	migrate_device_unmap(src_pfns, npages, NULL);
-- 
2.56.1.987.g2ec0ab4260-goog

