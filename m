Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018331;
	b=Kq5YYh3wi/qgXa+EuSKAV3oxdyOWYPGNZ4HLTvuNxlCRq411eQVdvci6yDmEiPKmE7lV
	 GUxgXxTr/+r1rX3LAn19lHPcc7wIErR1kGk42iDs7umHblty2zK5wDB2EvB6zLox/K7G7
	 ynrCjRaEw/mauAoc+vwEEv2jDSoRywjvNz31C3Gp13HU0Hx4k9XWbMEWbkXR9fWrCxuYE
	 CIpHZjzGqVtUDcK89vbfVL3ZZk67geLNz5DSvu03QLxgFlzvsarUYtfzfqrvf+a+JKpeK
	 Ch4UWkOEw3UgJrJilAqw2AR3dNmlUDX0v/wQkJN1Q6H5e7Yecyj+iDAKl5Xif/1Kq6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mGrWk+4ii4q9QIlIZG70oZbVQUwO1Uu9f0yqnY75FlE=;
	b=QsXC2I7/prMlP+C2jS0qFmgXjGhWw4ydaAKaNCN/fjVCEK1GSpt02DrpZqYWVSzIahbX
	 JZ2N6OJ/bvRR+gxeat/rkeZh58ULTdvcYzlopf0G4KhYymQQ/dS+qyn5VjoXkX0c/UJ2P
	 Ru7cg2M5TJOIbk/QlxmrlsNrQPyJzAve6+81MTxrq4LbO2N3dvcgEjGbehHHs7AOFYrnh
	 vneHSsJNd5VdxIvd/slqXiR0uudlcDd7R0rbzwLP1/Gq9n4TUVznLE/hZozmckkS/O7gA
	 Qo1jQVYGYgJzLp2SGlHRw8SgEimBOJ3nt9Rewgkz0YEiOEBbpPjUby37WytWMNpWU6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EfWkfpat;
	arc=none smtp.remote-ip=209.85.208.72
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DE6606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2DE6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EfWkfpat
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6bbc9761891so1349370a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018329; x=1797623129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mGrWk+4ii4q9QIlIZG70oZbVQUwO1Uu9f0yqnY75FlE=;
        b=EfWkfpatMHWreskiTKIIKbgFqnzNudsmCLu9Icf02Q4Z+hIXJfLwvlJDA4mA1frNX2
         DLttIih0CR2v7lrsxMIDojahwFk3PUFUSGZRy3xA2RHMF4tBoYIfwN07xAiqWEMaFlLu
         UNenHwvxtliJjcQgpzrVREHowXoDo95KbpGFZaiOuWwad8JBXQ0CAyyq3fCBnnIpT7xL
         xOKrPnMTfb0Tfmu99S4jNZmuJUCpR9rFN4r1BeN7LVnGA0yVb8niOcgKOlRO7XXNvjIe
         VI3ou5dXkq/ILEgXJlPAVAdLyGy48YVtkUDrTAwuYIRvWbkk8uQr3D777vkF0V7KtC8z
         bHYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018329; x=1797623129;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGrWk+4ii4q9QIlIZG70oZbVQUwO1Uu9f0yqnY75FlE=;
        b=GamVyHeWirFiH3qt7fNk/4I4zrHmXGnJJo4wgghFl4Led1NmXRVEHV8ph98sLLPG7d
         JyZbJ+FDnSdCzf2crGjE9edJV1VKU2PDt7oHakzRFJV6yHkoQdAgfA3+nvnKQlMFnHER
         jSfY2kgFFezTYpv3lXSLjkeFsk2799WEQ6cyypdka4E746C5fRlpUazyc9Y7f9dHLBTp
         Sa5pJO8L+OcDyieIiYX9NUi9JjpcHVQAKW6Dy+U/wt8PkAnj2zxXsh0miMy78Elr0n8R
         +rZaSH2RlhjsPnWSQvw2gzdkRGaFUji5/s2snZWEmlx1pLO1nRZ0n2avb/fCJZ+qQg5r
         tHMw==
X-Forwarded-Encrypted: i=1; AL+hErEvJc/KwCe6J8wF2RHM+y7oVzBpp2kxiHM5DOM2OGUoMIm96eDf8mz+XNgCNDjmd+DqLlDPsRvFKaGpTq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqVN1YAhe+gec2UrL1oXmv6bsT9bd+NsjW4qjZUOVVnu7Kq8jO
	59SJf9WoCT5q9xgtqYQjOmZGKaNCqSvMRRiw05blHsvPU6iujPH5wFJ+Z+uj8UzgBkxaPqzHwnL
	+RQ==
X-Received: from edgi3-n2.prod.google.com ([2002:a05:6402:a583:20b0:6bb:eae5:a95f])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:3554:b0:6bb:3e3f:2cc5
 with SMTP id 4fb4d7f45d1cf-6c168f555bdmr2526752a12.3.1797018329140; Fri, 11
 Dec 2026 11:45:29 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:10 +0100
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-1-7503207c0d31@google.com>
Subject: [PATCH 1/4] mm: Pass gfp to user_alloc_needs_zeroing()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Mark Rutland <mark.rutland@arm.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Samridh <samridh@modal.com>, linux-mm@kvack.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

user_alloc_needs_zeroing() controls whether user pages get zeroed and is
commonly called on pages that were just allocated. The allocator can
zero pages itself, in which case there is no need to zero them again.

Therefore, pass to it the GFP flags for the allocation it is being
called to evaluate, such that it can detect whenever the allocator
already zeroed the page and return false accordingly.

Note that it already covered the special case init_on_alloc=3D1, so this
only further extends this pattern. Architectures with aliasing caches
are not affected. It's also worth pointing out that the comments above
the calls to this helper from vma_alloc_anon_folio_pmd() and
alloc_anon_folio() were already describing what this change implements.

Update the callers, none of which currently allocates with __GFP_ZERO.

This enables the helper to adapt to future changes to the GFP flags.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/highmem.h | 5 +++--
 include/linux/mm.h      | 4 ++--
 mm/huge_memory.c        | 2 +-
 mm/memory.c             | 2 +-
 mm/shmem.c              | 5 ++++-
 5 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index c3240f70471d..17c3a588d619 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -321,9 +321,10 @@ struct folio *vma_alloc_zeroed_movable_folio(struct vm=
_area_struct *vma,
 				   unsigned long vaddr)
 {
 	struct folio *folio;
+	gfp_t gfp =3D GFP_HIGHUSER_MOVABLE;
=20
-	folio =3D vma_alloc_folio(GFP_HIGHUSER_MOVABLE, 0, vma, vaddr);
-	if (folio && user_alloc_needs_zeroing())
+	folio =3D vma_alloc_folio(gfp, 0, vma, vaddr);
+	if (folio && user_alloc_needs_zeroing(gfp))
 		clear_user_highpage(&folio->page, vaddr);
=20
 	return folio;
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 5ed148df78c5..c7d4128102da 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5667,7 +5667,7 @@ static inline void mseal_mmap_page_zero(void) {}
  * user_alloc_needs_zeroing checks if a user folio from page allocator nee=
ds to
  * be zeroed or not.
  */
-static inline bool user_alloc_needs_zeroing(void)
+static inline bool user_alloc_needs_zeroing(gfp_t gfp)
 {
 	/*
 	 * for user folios, arch with cache aliasing requires cache flush and
@@ -5677,7 +5677,7 @@ static inline bool user_alloc_needs_zeroing(void)
 	if (cpu_dcache_is_aliasing() || cpu_icache_is_aliasing())
 		return true;
=20
-	return !want_init_on_alloc(0) && !want_init_on_free();
+	return !want_init_on_alloc(gfp) && !want_init_on_free();
 }
=20
 int arch_get_shadow_stack_status(struct task_struct *t, unsigned long __us=
er *status);
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5cc21030aa6c..5d3abfbbaa27 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1385,7 +1385,7 @@ static struct folio *vma_alloc_anon_folio_pmd(struct =
vm_area_struct *vma,
 	* make sure that the page corresponding to the faulting address will be
 	* hot in the cache after zeroing.
 	*/
-	if (user_alloc_needs_zeroing())
+	if (user_alloc_needs_zeroing(gfp))
 		folio_zero_user(folio, addr);
 	/*
 	 * The memory barrier inside __folio_mark_uptodate makes sure that
diff --git a/mm/memory.c b/mm/memory.c
index 7a0ed3a9ed2d..19b689889455 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5519,7 +5519,7 @@ static struct folio *alloc_anon_folio(struct vm_fault=
 *vmf)
 		 * that the page corresponding to the faulting address
 		 * will be hot in the cache after zeroing.
 		 */
-		if (user_alloc_needs_zeroing())
+		if (user_alloc_needs_zeroing(gfp))
 			folio_zero_user(folio, vmf->address);
 		return folio;
 next:
diff --git a/mm/shmem.c b/mm/shmem.c
index 5f43bce205ff..09657868401d 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2819,6 +2819,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 	struct folio *folio;
 	int error;
 	bool alloced;
+	gfp_t alloc_gfp;
 	unsigned long orders =3D 0;
=20
 	if (WARN_ON_ONCE(!shmem_mapping(inode->i_mapping)))
@@ -2904,6 +2905,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 			if (folio_test_pmd_mappable(folio))
 				count_vm_event(THP_FILE_ALLOC);
 			count_mthp_stat(folio_order(folio), MTHP_STAT_SHMEM_ALLOC);
+			alloc_gfp =3D huge_gfp;
 			goto alloced;
 		}
 		if (PTR_ERR(folio) =3D=3D -EEXIST)
@@ -2918,6 +2920,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 		folio =3D NULL;
 		goto unlock;
 	}
+	alloc_gfp =3D gfp;
=20
 alloced:
 	alloced =3D true;
@@ -2939,7 +2942,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 		long i, n =3D folio_nr_pages(folio);
=20
 		/* init_on_alloc already zeroed a new folio. */
-		if (!alloced || user_alloc_needs_zeroing()) {
+		if (!alloced || user_alloc_needs_zeroing(alloc_gfp)) {
 			for (i =3D 0; i < n; i++)
 				clear_highpage(folio_page(folio, i));
 			flush_dcache_folio(folio);

--=20
2.56.1.987.g2ec0ab4260-goog

