Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873102;
	b=snmoelv3krid3Vq0+xX1x5I4bgTBYC/jSul917DFMl0TKHuf3ye125X7V++vJo0YPm0O
	 qqGIoXkIgY2gMBTwHhuDoEVdiFvABYQuU8wbjmwxMW8NVjWyLP77C6L5HFbpojIKshQL8
	 W9Fi3/1ktaKsjBE9gtcFoJIXbgi1gtGXgupjEM4CvNXTF9dG1Snwu4xLJ+1VzmVxki2MH
	 9uzI8Fv1BFKWhBsBLmKsDZpUyuLxCePG0UzVCvRZ/X8VjQDVuI+khSxvfIR7YT0zW3qt3
	 evu96+OIuqeQ2ZvTjKE1o9df3rEtQhASNxT5fxPNidmBrmWaxnraI1ZCf4fi19Oj7Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FGj2VgRB9JA+7rqRImjJNlHxDgkeJRrYgUpYHaLmi+A=;
	b=ykGKIhinS6OudNWdQmsJeAfh+fDkBza6jujYKN2SPWPUbYGUg2Yod/fG/1hgmP4yJTnX
	 nkcyT1KK3ja5f8jcgfE3aOWJKgJwIfbz7EXkdCl7ZBdaCpbRbaoGwSz2CuCiFaq8tyDx8
	 Vy+uso0n4hRoUseChVnkseotJG39/7vZuvE3bdmPYQzifGPEiCAjx0PSh72wy5EHHmccI
	 2T5jnw0iEKWdegd92aWkzS3pIlQNusa7pMA+Ryduhx2+eb+sLjYSV26JpCFrwMAldI9yU
	 KL/dhn/DEU3so3j2bU7eHLgT4zF9VB9xTsRQsLVJH0+M0VcVCI+L8tfBiGUNsHytTIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p3cOswss;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F69B606A6BB
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F69B606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p3cOswss
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-49e379ab077so1354463fac.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873101; x=1797477901; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FGj2VgRB9JA+7rqRImjJNlHxDgkeJRrYgUpYHaLmi+A=;
        b=p3cOswssNCkqWEy63jmTCkNiE+sGI3j67mYsnehQBp5T4gCD8svSC25cXT8ZKRRy9G
         q3usxyjEwGb5CUNFzaOCfMD4rP1/FJQXtJIqGUrtEfDagvpkvJ7Ssqm6Ss01qNImRgB6
         RQAnQESiXGmIMjkopPhpOGtLQjdLkIr3hSE7gwRqqgcI5bQDnIYdFHBfHyiACXTnSdTP
         a2hdt7Mah7MmwXCwudMcf4fSLJxeV6ijj/intHOmhcttwdeO0l/3U+JiMza3bqQNGFtP
         hkAjRCuY2rIymdaHNflrktzzi56jR6665aV5HAS9LTky2Ni1AIPK4+9tKCbgyNrysI3r
         hWgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873101; x=1797477901;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FGj2VgRB9JA+7rqRImjJNlHxDgkeJRrYgUpYHaLmi+A=;
        b=LPdb+NasFGf7eM/UY2iqC+EE3KXgRamfHxpxoPSx14bkzLhOA88HnSf7VQqwAJBT8H
         rC/Aq5NJAOYwjwsPzwDjDSQiSJW6sQNCx00zKqBMf1QKP2am5g0/bop4KXbbGf7ODyK3
         GBzY9ZR6cGWFAftIHyFaQ6x/E0fiLX53vMTuvSVi1yZ9FQfI/ChVPwhX0zB/MZDWZqs9
         9J2gYKxzt+ePPdJiN1y9dLoOhcPIGRmYI+xcWyW4Wmj8x4HG4Wl7SHCqPHu5cFZkf22C
         ook+3GGDd5w7cX7GDVzwBe8GlMVFLL1HJPHIrqv3usoQbVxmQ2vTCIwsFSJ+XDkdpCTq
         eK2A==
X-Forwarded-Encrypted: i=1; AL+hErHiVyEGiWlBBVcB0bZ7WKX+0Zj4MsP0bM9Yxcbjv1QKlnhb2bIzGXwjupQu4U9Obgr+53vjF4WlK95gpl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+i4IBWjVGqEuN2lvJeOy2XncVEr7CnxsT4SXSyT0vOY7O3sXw
	m/dekRZh8MJZQ4Gj9MpjEeKcCnXvhSynYm411tRIz87uXn1SP7IJmfywuIhaMO7yqI3V5LzwW6E
	RQKuLmlVj3E8HISaBXbqAmQ==
X-Received: from oaclc20-n2.prod.google.com ([2002:a05:687c:3394:20b0:495:bb4d:1619])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:3233:b0:4ad:62ef:a6b9 with SMTP id 586e51a60fabf-4f50efe1fe0mr3295144fac.6.1796873101287;
 Wed, 09 Dec 2026 19:25:01 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:23 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-16-jthoughton@google.com>
Subject: [RFC PATCH v5 15/18] arm64: Implement vmemmap_update_pmd using AF trick
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

This routine is to be used for updating in-use, leaf-level PMDs in the
vmemmap without introducing a window where vmemmap accesses might fault.

Implementing this on arm64 requires some care: use the same access flag
trick that is used for vmemmap PTE updates. HAFT is not needed and the
TLB flushing routine remains identical, as we are not overwriting a
non-leaf PMD.

For systems that support BBML3, there is no need to use the AF
trick.

As with vmemmap_update_pte(), the TLBI loop defeats deferred TLB
flushing in HVO and issues TLBIs per update. This has not been an issue
in practice (and each vmemmap PMD is only split once); it can be further
optimized later if needed.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgalloc.h | 58 ++++++++++++++++++++++++++++++--
 1 file changed, 55 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pgalloc.h
index 421e07545cfd..54a68f7bdb53 100644
--- a/arch/arm64/include/asm/pgalloc.h
+++ b/arch/arm64/include/asm/pgalloc.h
@@ -125,9 +125,61 @@ pmd_populate(struct mm_struct *mm, pmd_t *pmdp, pgtable_t ptep)
 static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
 				     pte_t *pgtable)
 {
-	/* BBLM3 is required. Its presence has been checked. */
-	pmd_populate_kernel(&init_mm, pmdp, pgtable);
-	return 0;
+	const int max_attempts = 16;
+	int attempts = 0;
+	pmd_t old_pmd, new_pmd;
+
+	if (!system_supports_bbm_through_af())
+		return -EOPNOTSUPP;
+
+	if (system_supports_bbml3()) {
+		/*
+		 * BBML3 allows block->table transitions if the PTEs underneath
+		 * do not conflict with existing, potentially cached
+		 * translations.
+		 */
+		pmd_populate_kernel(&init_mm, pmdp, pgtable);
+		return 0;
+	}
+
+	new_pmd = __pmd(__phys_to_pmd_val(__pa(pgtable)) |
+			PMD_TYPE_TABLE | PMD_TABLE_AF | PMD_TABLE_UXN);
+
+	old_pmd = pmdp_get(pmdp);
+
+	do {
+		if (WARN_ON_ONCE(!pmd_valid(old_pmd)))
+			return -EINVAL;
+
+		if (WARN_ON_ONCE(!pmd_leaf(old_pmd)))
+			return -EINVAL;
+
+		/* We should never get a contiguous PMD here. */
+		if (WARN_ON_ONCE(pmd_cont(old_pmd)))
+			return -EINVAL;
+
+		if (pmd_young(old_pmd)) {
+			/* __ptep_clear_young() returns the overwritten PTE */
+			old_pmd = pte_pmd(pte_mkold(__ptep_clear_young((pte_t *)pmdp)));
+
+			/*
+			 * A non-contiguous block entry is cached as a single
+			 * TLB entry, and invalidating any address it maps
+			 * removes it (see unmap_hotplug_pmd_range()). Flushing
+			 * the whole PMD_SIZE range is unnecessary and may
+			 * escalate to flush_tlb_all().
+			 */
+			flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
+		}
+	/*
+	 * Translations without AF cannot be cached, so we can replace
+	 * them without BBM.
+	 */
+	} while (!try_cmpxchg_relaxed(&pmd_val(*pmdp), &pmd_val(old_pmd),
+				      pmd_val(new_pmd)) &&
+		 ++attempts < max_attempts);
+
+	return attempts == max_attempts ? -EAGAIN : 0;
 }
 
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog

