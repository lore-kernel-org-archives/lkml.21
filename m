Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154795;
	b=L4I8Rdfs1uj1V/qJl/yO0J292MgqkgGrPs9D1YMazonK/VyEu2KfSsbzHDgAyQR5foVM
	 iTsbsE4GVnN/z0M6LDDteHxUqw918VOVclqs58otpn6ZpI7HdL0fC1Uwm50vUtvDC9gll
	 QZHcCsgvR1yzA3SSJatiyI0GWlT8RFCXIDurWH6fqX74ktxhB/gVYy5n3HTvyewhBMX1X
	 JNiyXSp7EtmVpG2v9mSgLH0MVlTQiWfrzPOPE+TiyHb3ZS5HiuSRrsszCuR8Tr1RgLGGg
	 pyto+Nq4jY7ggK4vanmigsjOEuUaysqlF49s89IY2gDz91sHVCzOJb7nixCMmAyYjIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154795;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=i2z6WRgqDcjULDsMHX2gBnCagAK5iBwneBA3OzhdKfE=;
	b=SuKQQEGMjcm5VrqybonnMknMIg6iSQU2LA83eZNmXl/UscEFW8XHF5MxoMsFeXXt4Zy4
	 jPu/LJWlF00zR8PqhhNPIq+uAKFCD8AdUG/tKGfHZiBfw88U0tFajMrVRW0GX2SMkjYoc
	 m7NKQWMP0rBC1XGLsw5hdNS/YMhdHUX/V5Se6Q5FDa6+RbARI18g4rkFqV4PGJWcrb7oR
	 lP0wSx5EZ7osrKwIYmoHjrfKEFPrJpWtPUSJWUYmUjF+nuz4VvX4RuANAgKT3ETdY2Obg
	 qM3XidzH/YlB2RJaTcafEFhzW7MHCVcsRRbRChx573C7MpzOZ3rAGDRyO87bB/IliBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIDAT2YZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB56606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIDAT2YZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594D41F01563;
	Sun, 13 Dec 2026 09:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154795;
	bh=i2z6WRgqDcjULDsMHX2gBnCagAK5iBwneBA3OzhdKfE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MIDAT2YZY1gto09LCYpmDcVprmACJ1j82f5OnTbL0HSSU30ZI9KLH6L8ktSmhoQVn
	 3WvbZ5/9gXYlOqFKuniK69NZhdy3f6F1X5jUBFn+sJABc+QB+8eSBm6SqlxQIbltQY
	 5XUBxdNGcTW8qpazEOFNq0ORrJzIeRbXaGc7fixr8wSu5cdWfj1B3T2UOWTwFKJMhh
	 tSseFOSCCl/Ej0Ge7FwApECXsWzYiAjc0r0QK893iLXqUjN2bXl4KpJp8h1nwKg+gF
	 opdNfHggue17gipClgdJ5Azq5Qx7y4RcXZKcO2DiA0PuLl8l1BkZKOEiv9xNWh06mt
	 h8keOTUgEX+/g==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Sun, 13 Dec 2026 11:39:48 +0200
Subject: [PATCH 1/2] userfaultfd: keep clean THPs clean in UFFDIO_MOVE
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-fixes-uffd-move-v1-1-41bf8de56e45@kernel.org>
References: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
In-Reply-To: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev

Since commit 75cb1cca2c88 ("mm: userfaultfd: correct dirty flags set for
both present and swap pte") UFFDIO_MOVE keeps the dirty bit of moved PTEs,
but move_pages_huge_pmd() still marks every moved THP dirty. It follows a
comment about mremap() that is not true: move_huge_pmd() keeps the PMD as
is.

A THP is clean after MADV_FREE. If it is moved before anybody writes to it,
the destination PMD becomes dirty and the THP is no longer lazyfree.

Reclaim then swaps the THP out or keeps it instead of discarding it, and
smaps shows it as Private_Dirty rather than LazyFree.

Keep the dirty bit of the source PMD, like move_present_ptes() does for
PTEs.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-de372846-99e0-49f6-856e-afb1e25d81df
Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/huge_memory.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 15acb509d3e46..5c5201d590188 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2983,8 +2983,9 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		src_folio->index = linear_anon_page_index(dst_vma, dst_addr);
 
 		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
-		/* Follow mremap() behavior and treat the entry dirty after the move */
-		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);
+		if (pmd_dirty(src_pmdval))
+			_dst_pmd = pmd_mkdirty(_dst_pmd);
+		_dst_pmd = pmd_mkwrite(_dst_pmd, dst_vma);
 		_dst_pmd = move_soft_dirty_pmd(_dst_pmd);
 	} else {
 		pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);

-- 
2.53.0

