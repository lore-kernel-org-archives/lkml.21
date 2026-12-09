Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818369;
	b=LP3JLxm911ReZqVfkNOgKdnUaZGuuWMpSGRZIywBciOebCALFuSOTf6jknnFtV8FQdZn
	 DPdZn8DvFJvpQndf74q6qtzoI9eFZrq9B/IHQOdtS3+8pVb8pvivR3spz50DdP5tl5qBc
	 OOME78Nr2hJvBcDaCFyZtDnBbu2MF2tiVN6Cc0GpVUmBX72Ii324YajpfyTdZiSEvAmoB
	 cMw6zoFl9/naRpfKM/1iltZ+Qz0JNSB79dEU39gqADNHGelCNUfpn6GrsX/qT3A1p/gNU
	 NrNDIqCLsc9UM982fUCFSMPNaITvtLSDbyarKle4QX0w5rkrK0JnTzT9TV4unx8NLgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818369;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5Ej0IaJ7N0YxHk1MoGZNwJ5FdKO1jSxjBzw/ikLvyTA=;
	b=lZ1v6MLNlUHcOgFU2hA0yk5vNbaRUC/NvNClJd0nViv4sO0Hbf5M2h5KFsiPJgU4Ko9x
	 2iEDoTNG1hqIWT9nXr9yrkSC7rNN0n/OeqZoxpVkVamVGmVnBOtM0alWTWDq+/K9fuA5P
	 9Cu0VB04YsNjW93ZZTqWfCtKEOqRsJDjFBHJE4ydRvZMPv7VBLPm+y6b08bgMByd4pQRI
	 te8bgyiXgqV1LsEtxuWcINk9IpXE27hgzbaVeBzUMfVBFmbNXsN1nsNJaVMZkk1r1seyF
	 /qETQ/M4t4QL4N4mNDeMf6pbZOBollbm07EFqx5x/HKu4DBKSwNLuXOH6o8XwjdNjzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="O/gI/TuE";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE643606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE643606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O/gI/TuE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=5E
	j0IaJ7N0YxHk1MoGZNwJ5FdKO1jSxjBzw/ikLvyTA=; b=O/gI/TuErhBI1XunAO
	CM2kNDZQdFUtiNF/jIllqMOzCeB1XIlFuJLuvGeIlEmQ+p6aSAJd4JRD8bS/4NjV
	eHPIL9CO6DpLnlu+KnsHFF+8CiBSy9Ja9L3kqYCDmVcrJGt57/LGYNxMZf5TWy42
	9REQiiCyhD/iSAYiKNUqqWPk4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDngqJzRRlrNcYpKw--.45950S2;
	Wed, 09 Dec 2026 20:11:33 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: akpm@linux-foundation.org,
	liam@infradead.org,
	ljs@kernel.org
Cc: vbabka@kernel.org,
	jannh@google.com,
	pfalcato@suse.de,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>
Subject: [PATCH] mm/mincore: batch page-cache lookups for page-table holes
Date: Wed,  9 Dec 2026 20:11:28 +0800
Message-Id: <20261209121128.2132438-1-wangxuewen_ky@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:QCgvCgDngqJzRRlrNcYpKw--.45950S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF13tr4xKF47KrW7uF1xZrb_yoWrtry3pF
	WkCrs8t3y8GFW3tF13Ar12qr13A393GF4rJFW7W34fA3Z8X3WY9r4Syw1Uur47ArykuF1x
	Xay5tr1kuFyUZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjmhrUUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbC8BWPeGsZRXW7tAAA3f

From: Xuewen Wang <wangxuewen@kylinos.cn>

Page-table holes currently query the page cache one index at a time,
repeating lookups and reference operations within large folios.

Use find_get_entries() to batch these lookups and fill each folio span
once. For shmem swap entries, continue batching adjacent indices. If a
gap may cover a multi-index swap entry, release the batch and use scalar
lookups for the remaining range. Release referenced folios through
folios_put() without draining per-CPU LRU queues.

Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
---
64 MiB KVM queries on Xeon 6766E and Kunpeng 920:
CPU time change versus the unpatched baseline (negative is faster).

                                      Xeon     Kunpeng
  Resident large folios, tmpfs        -98.55%    -98.91%
  Resident large folios, ext4         -90.48%    -93.01%
  Order-0, cold swap                  -15.53%    -30.25%
  Large-folio prep, cold swap          +0.38%    -58.63%
  Order-0, swap cache retained         -9.65%     +0.55%
  Large-folio prep, cache retained     +0.42%     +0.01%

Resident-file results query page-table holes. Large-folio preparation
means >90% compound pages before swap-out; reclaim may split them.
Warm swap retains swap-cache pages; cold swap evicts them with guest
memory pressure and verifies zero residency bits during measurement.

Medians of boot medians, 11 samples of 128 calls after three warmups.
Regular and warm-swap cases: eight and four boots per variant,
respectively; cold swap: sixteen on Xeon and eight on Kunpeng.

Functional, folio-split and concurrent swap/truncate/punch/regrow checks
passed on both platforms. Separate x86 Generic KASAN and helper
ASan/UBSan checks passed. x86/arm64 builds were warning-free and
i386 mincore.o compiled.

 mm/mincore.c | 75 ++++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 73 insertions(+), 2 deletions(-)

diff --git a/mm/mincore.c b/mm/mincore.c
index 3ed3ce06adf2..41b0fa69fd63 100644
--- a/mm/mincore.c
+++ b/mm/mincore.c
@@ -9,6 +9,7 @@
  * The mincore() system call.
  */
 #include <linux/pagemap.h>
+#include <linux/folio_batch.h>
 #include <linux/gfp.h>
 #include <linux/pagewalk.h>
 #include <linux/mman.h>
@@ -136,12 +137,82 @@ static int __mincore_unmapped_range(unsigned long addr, unsigned long end,
 	return nr;
 }
 
+/* Only used for page-table holes; single-page PTE lookups stay scalar. */
+static noinline_for_stack unsigned long
+mincore_file_range(struct address_space *mapping, pgoff_t first,
+		   unsigned long nr, unsigned char *vec)
+{
+	struct folio_batch fbatch;
+	pgoff_t indices[FOLIO_BATCH_SIZE];
+	pgoff_t index = first, last = first + nr - 1;
+
+	memset(vec, 0, nr);
+	folio_batch_init(&fbatch);
+	while (index <= last) {
+		pgoff_t batch_start = index;
+		unsigned int i;
+		unsigned long done = nr;
+
+		if (!find_get_entries(mapping, &index, last, &fbatch, indices))
+			break;
+		for (i = 0; i < folio_batch_count(&fbatch); i++) {
+			struct folio *folio = fbatch.folios[i];
+			unsigned long offset = indices[i] - first;
+			unsigned long pages, count;
+			unsigned char present;
+
+			if (xa_is_value(folio)) {
+				if (!shmem_mapping(mapping))
+					continue;
+				vec[offset] = mincore_swap(radix_to_swp_entry(folio), true);
+				/* A gap may belong to a multi-index swap entry. */
+				if (i + 1 < folio_batch_count(&fbatch)) {
+					if (indices[i + 1] == indices[i] + 1)
+						continue;
+				} else if (index == indices[i] + 1) {
+					continue;
+				}
+				done = offset + 1;
+				break;
+			}
+			pages = folio_nr_pages(folio);
+			count = min(nr - offset, pages - (indices[i] & (pages - 1)));
+			present = folio_test_uptodate(folio);
+			if (count == 1)
+				vec[offset] = present;
+			else
+				memset(vec + offset, present, count);
+		}
+		folio_batch_remove_exceptionals(&fbatch);
+		folios_put(&fbatch);
+		/* Swap entries can cover multiple indices: retain scalar lookup. */
+		if (done != nr)
+			return done;
+		/* A folio ending at ULONG_MAX wraps the next index to zero. */
+		if (index <= batch_start)
+			break;
+	}
+	return nr;
+}
+
 static int mincore_unmapped_range(unsigned long addr, unsigned long end,
 				   __always_unused int depth,
 				   struct mm_walk *walk)
 {
-	walk->private += __mincore_unmapped_range(addr, end,
-						  walk->vma, walk->private);
+	struct vm_area_struct *vma = walk->vma;
+	unsigned long nr = (end - addr) >> PAGE_SHIFT;
+
+	if (vma->vm_file && nr > 1) {
+		unsigned long done;
+
+		done = mincore_file_range(vma->vm_file->f_mapping,
+					  linear_page_index(vma, addr), nr, walk->private);
+		walk->private += done;
+		addr += done << PAGE_SHIFT;
+	}
+	if (addr < end)
+		walk->private += __mincore_unmapped_range(addr, end,
+							  vma, walk->private);
 	return 0;
 }
 
-- 
2.25.1

