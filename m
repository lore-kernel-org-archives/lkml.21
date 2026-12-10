Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903707;
	b=yFNGwHNEzj7KwQdkt90gDcj9QIERm+JNP3Xq13gzDoyjss3BJeHoDfv5Pg4mRkqT4XiJ
	 I7w7zonq6hVGirBVNFxed29257YlDo5zFi9eJAo1xSF15Z84Fjzb1JS1PK2DIx5AFN6Ib
	 zUmhnIsUiQSft1ggN4janUEQcp1X17eI9deuBIA8St8zIfLlOlHjHYxtluNwIjLtpmhs1
	 l4A0XtPA9M9jneqaIl78XJBX+j5GWhfDO8PZumyFlkX+Dpg2GKRKQHRlj11E5Y8ZARJZL
	 TEXchTvQ8J9jW/uE63IxcuSH9slRG0GCZIimevS+Ru8HnUFvzUXPTdqTSLmB8KKgWGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903707;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=UMp3h/CNGznhGVuXAvBliTKmlvtSdxOSgno7Xs8yNJo=;
	b=ZFw5VZdP1JmExYwF95tjDwArEn+Rn3xWjocm0uHdxpAmmLJbvNQ20E6W0BfH+VPJUYHM
	 8pyFOE+5n0yOAMaX3ccciN9dNhtTAm7VJiESYWyiWMJGvBpWwkvsQbPG44HK+G3OdTuIp
	 C19tCbKGED9TdDJPk1t3CV9VHeHYGWKWMbO5KBpMEK+nLdJJjHBw+tx4secGwf80VQBGU
	 BRmrGIbtJmSFhbYks3VVYar1BAQZ1W8jufDBZSgJtfma5hJZYO6qfbe+ujtnWafZ0jd3a
	 rdlGwotNjz4KSUClgCPTxJzG7M5P/+Md1ObUGuV/pcAg3RJ2cSnE4FXHiLw58gu4QMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FUNXtNDx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EVnIw4PD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zduVobed;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Ab+pjNv;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5730A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5730A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FUNXtNDx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EVnIw4PD;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zduVobed;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Ab+pjNv
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 7DAF21F7D9;
	Thu, 10 Dec 2026 11:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796903705; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UMp3h/CNGznhGVuXAvBliTKmlvtSdxOSgno7Xs8yNJo=;
	b=FUNXtNDxsYXVphFvvgtrInTo+TtVvVe/5bkFPpHcdmUvfbgyT2Z5H1+LCX9mU4HCimy8Or
	CcMyDL0gT3TAzfDyYiAJi5ipUFguCeW1Nm/x8SXH0T106mJxNAAPRy4g1rhD1ZmFLgmzUt
	V53mLku6OpbZlFnb2Sc2BJIUplL0yRk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796903705;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UMp3h/CNGznhGVuXAvBliTKmlvtSdxOSgno7Xs8yNJo=;
	b=EVnIw4PDw4loMaJlY7ogW8GXV5NXeuaVG47VPNG16Ju1U19SV2IizZXUtS1OXiFZgfXCJJ
	4NHkwms6L335F4CQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796903704; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UMp3h/CNGznhGVuXAvBliTKmlvtSdxOSgno7Xs8yNJo=;
	b=zduVobedsffRqssN5D39JUFpJpU7qThkq15scHDNSnIr8qeH2/gCEP06+Ko0JEnQONkZE4
	A7nMnxtsXLgYHDwG62oB7XAgvxUqWcAr5g5Gq09wPHVNiaOe8zUjc+lXNzeCorHqBRWoTJ
	NjRMXwDvQypBDQWnMfNmKIobBioB9A0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796903704;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UMp3h/CNGznhGVuXAvBliTKmlvtSdxOSgno7Xs8yNJo=;
	b=1Ab+pjNvmU4VnK4C5/B1gKkcgPp/Gg74LI3WfLrqVSZ0wW2UjXsJrd4Bf7gpu1P+UdHju7
	3Kb++GSxerTkVcAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 74C4913527;
	Thu, 10 Dec 2026 11:55:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id l2r5AxeTGmuNWAAAD6G6ig
	(envelope-from <clopez@suse.de>); Thu, 10 Dec 2026 11:55:03 +0000
From: =?UTF-8?q?Carlos=20L=C3=B3pez?= <clopez@suse.de>
To: david@kernel.org,
	ljs@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Carlos=20L=C3=B3pez?= <clopez@suse.de>,
	"Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Peter Feiner <pfeiner@google.com>
Subject: [PATCH v4] mm: avoid write faults on dirty shmem after unprotect
Date: Thu, 10 Dec 2026 12:50:09 +0100
Message-ID: <20261210115008.623294-3-clopez@suse.de>
X-Mailer: git-send-email 2.51.3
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
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[13];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

When UFFDIO_WRITEPROTECT unprotects a dirty shmem range, its pages
should become writable right away, as intended by commit 931298e103c2
("mm/userfaultfd: rely on vma->vm_page_prot in uffd_wp_range()").
Instead they stay read-only, and the next write to each of them faults.
The same happens when mprotect() restores PROT_WRITE after a soft-dirty
reset via clear_refs, and on NUMA hinting faults.

This is because vma_wants_manual_pte_write_upgrade() returns false for
these mappings, so MM_CP_TRY_CHANGE_WRITABLE is never set. It calls
vma_wants_writenotify(), which compares vma->vm_page_prot with the
protection derived from the VMA flags, and the two never match once
writenotify has cleared the write bit.

The comparison was meant to catch protection bits from a driver's
->mmap() that pgprot_modify() would drop. Since the fixes commit below,
vma_set_page_prot() applies pgprot_modify() before the check, so the
comparison only fails in the case above. Remove it.

Unprotecting 1 GiB of dirty shmem with UFFDIO_WRITEPROTECT and then
writing it, in a VM (median of 5 boots, 10 runs each):

                 unprotect   write    faults
  before           3.7 ms   157.4 ms  262144
  after            6.1 ms     5.5 ms       0

Fixes: 64e455079e1b ("mm: softdirty: enable write notifications on VMAs after VM_SOFTDIRTY cleared")
Link: https://lore.kernel.org/r/20261112142039.907090-3-clopez@suse.de
Signed-off-by: Carlos López <clopez@suse.de>
---
v4:
- Split out of the KVM series (David) [1].
- Remove comparison instead of passing the recomputed protection
  (Lorenzo).
- Describe the userspace cases and add before/after numbers (David).

Benchmark: dirty a 1 GiB memfd, write-protect with UFFDIO_WRITEPROTECT,
time the unprotect, then time rewriting it and count faults. Patched
and unpatched kernels are booted alternately with pinned vCPUs. The
same test with soft-dirty and mprotect() gives similar numbers. Private
anonymous memory, as a control, is unchanged. Unprotect is slower
because change_protection() now makes all dirty PTEs writable.

[1] https://lore.kernel.org/r/91f70794-470e-4d37-bd84-023e832f36ea@kernel.org

 mm/mmap.c                       | 2 +-
 mm/vma.c                        | 8 +-------
 mm/vma.h                        | 4 ++--
 tools/testing/vma/include/dup.h | 4 ++--
 4 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/mm/mmap.c b/mm/mmap.c
index 7618e72766a5..7d2b8086f82a 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -84,7 +84,7 @@ void vma_set_page_prot(struct vm_area_struct *vma)
 	pgprot_t vm_page_prot;
 
 	vm_page_prot = vma_pgprot_modify(vma->vm_page_prot, vma_flags);
-	if (vma_wants_writenotify(vma, vm_page_prot)) {
+	if (vma_wants_writenotify(vma)) {
 		vma_flags_clear(&vma_flags, VMA_SHARED_BIT);
 		vm_page_prot = vma_pgprot_modify(vm_page_prot, vma_flags);
 	}
diff --git a/mm/vma.c b/mm/vma.c
index c82e9306b11a..f2f4254b1a98 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -2280,7 +2280,7 @@ bool vma_needs_dirty_tracking(struct vm_area_struct *vma)
  * to the private version (using protection_map[] without the
  * VM_SHARED bit).
  */
-bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot)
+bool vma_wants_writenotify(struct vm_area_struct *vma)
 {
 	/* If it was private or non-writable, the write bit is already clear */
 	if (!vma_is_shared_writable(vma))
@@ -2290,12 +2290,6 @@ bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot)
 	if (vm_ops_needs_writenotify(vma->vm_ops))
 		return true;
 
-	/* The open routine did something to the protections that pgprot_modify
-	 * won't preserve? */
-	if (pgprot_val(vm_page_prot) !=
-	    pgprot_val(vma_pgprot_modify(vm_page_prot, vma->flags)))
-		return false;
-
 	/*
 	 * Do we need to track softdirty? hugetlb does not support softdirty
 	 * tracking yet.
diff --git a/mm/vma.h b/mm/vma.h
index 3fc3b47a954b..4c9b5208cb18 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -568,7 +568,7 @@ struct vm_area_struct *copy_vma(struct vm_area_struct **vmap,
 struct anon_vma *find_mergeable_anon_vma(struct vm_area_struct *vma);
 
 bool vma_needs_dirty_tracking(struct vm_area_struct *vma);
-bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot);
+bool vma_wants_writenotify(struct vm_area_struct *vma);
 
 int mm_take_all_locks(struct mm_struct *mm);
 void mm_drop_all_locks(struct mm_struct *mm);
@@ -598,7 +598,7 @@ static inline bool vma_wants_manual_pte_write_upgrade(struct vm_area_struct *vma
 	 * permissions as we properly have to handle COW.
 	 */
 	if (vma->vm_flags & VM_SHARED)
-		return vma_wants_writenotify(vma, vma->vm_page_prot);
+		return vma_wants_writenotify(vma);
 	return !!(vma->vm_flags & VM_WRITE);
 }
 
diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
index dc4927d26296..806132565de8 100644
--- a/tools/testing/vma/include/dup.h
+++ b/tools/testing/vma/include/dup.h
@@ -1484,7 +1484,7 @@ struct vm_area_struct *vma_iter_next_range(struct vma_iterator *vmi)
 	return mas_next_range(&vmi->mas, ULONG_MAX);
 }
 
-bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot);
+bool vma_wants_writenotify(struct vm_area_struct *vma);
 
 /* Update vma->vm_page_prot to reflect vma->vm_flags. */
 static inline void vma_set_page_prot(struct vm_area_struct *vma)
@@ -1495,7 +1495,7 @@ static inline void vma_set_page_prot(struct vm_area_struct *vma)
 	/* testing: we inline vm_pgprot_modify() to avoid clash with vma.h. */
 	vm_page_prot = pgprot_modify(vma->vm_page_prot, vm_get_page_prot(vm_flags));
 
-	if (vma_wants_writenotify(vma, vm_page_prot)) {
+	if (vma_wants_writenotify(vma)) {
 		vm_flags &= ~VM_SHARED;
 		/* testing: we inline vm_pgprot_modify() to avoid clash with vma.h. */
 		vm_page_prot = pgprot_modify(vm_page_prot, vm_get_page_prot(vm_flags));
-- 
2.51.3

