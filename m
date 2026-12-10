Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873078;
	b=u56PC/L/1H8Sa8laCL1Rn+YR8kxApyWMpiFCvXpnyMAGXDhrMDGSs9CiiZLj8gvTsYxs
	 Dk4WiYXAKQ5owCdU+7yo3SZ2TqXrATgOj06W0p+uw9PJnqga2Mo9dj1a7cGTgkPuPXMC+
	 LgOY34iL8y7jonNXrmqQjXyuhKxCZMOvH5BBS7fRCJE8E4QzjP08D0hE6p4reqivoyqSP
	 /NGSgmCymRbv2a9rnT+4gTJCMkKxrb5knqKo848lFzRHDzxNOvYER+bkUpddsNQdaO06w
	 p+ehpmKGX+krkhJQo/mWl9ukv/rl59HLkaqMAORyUufOkV+K+Ho/lDddH1/GQLmFiLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Kp3lo1I3Qe22/QvhsftdSGU63mXkfARdVatVjFB5oXU=;
	b=vw+Irn465jE7Euo9kMvXbL3bzO4XFILiG6gLwMeFL79u840/VwPquEmpZYqs4LlTwIbT
	 sSbieGc0EcDciaf9PMVtyk7DamI1QWAIVLuTSpiQ0RfZPsRPFflwNQZcV229eWOlN8O0G
	 CxQO6/igxVcsDECVcwBsDq5th1RoxG+/he/7dm5Il3quA5cgz16A9khGGN9teT1yjXF7c
	 tiQUeYxMlX1iylPvv9yBXAarRyvuH6RiDuISluxVtCXMfeidStnDwGEQVPjd83A/6TU7H
	 VJUvO3trMNZJOXu4cmgcNUsmz3fXEBdSxZBu1Ptil+RfEresyiYeFVX8dUWSN2nVd3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Q/066cYu";
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA0D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q/066cYu
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so23732725ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873077; x=1797477877; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kp3lo1I3Qe22/QvhsftdSGU63mXkfARdVatVjFB5oXU=;
        b=Q/066cYusHQgwCyFlxex765b67nLxx2VyA/4S3Iy12JLXA1LrI1aw7pw28RvDLBjym
         UGh7Gv3C0BB37UU6VbONb4kc3HKtzgjw1IZc4i1d3dn4on9wXpb/7WYi18GbU7+RjZyj
         cp14P1yWeBdWmgmjkfpH+fboDbgqtIAPAzoilo0dF2UaJCoCf0KiKGeSXj2X3AFXc8Uu
         y5gVOjuQImJoQGUAcjiGpXWxWgb24y9tuo0vVmeWlHT7Aoc2DuwbSLrs0dfBGbgJro+q
         jVfKxyNsjGS+5vqHIiYCQOTgW9DunubTHdEwWgWVzRSOsulOlzfz8vWR/FG/WYQSyt6w
         QzzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873077; x=1797477877;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kp3lo1I3Qe22/QvhsftdSGU63mXkfARdVatVjFB5oXU=;
        b=GXCHl9sPvQcogcAkGcQthtAA6RiDujQLuA8pdOzRTS7lr5pWl2/aABXsnYBIIrpLST
         AhEBUc9+6WWQ9L2RmMXKVnbqMtuB1Vin9u60q1N9o6w9zPIkvAOwEomBcO+L8HEkGDdY
         +Gmak9l1OgAcGieRmumzVq6Wbvbn5S3jqkkrGUe3Pv3Y0bI/JtidWtp8crPsOHwinUgs
         vWZ6IZYwcXXW3TPHYMQosY1hw5w/8RSbXO+rkgoEQsBT0z02vBU9etXHpqxSOq/8ahNL
         xG3xLrsYCfs2W6hINJxj78sDAVHnqvqQfccCrpR/RCYQ8gQqtxG+MCWHCsK+d2AhNaGb
         UEUQ==
X-Forwarded-Encrypted: i=1; AL+hErHdedJ8ZdJuL5vBbdt0E3diAzXWdtCG1OXSJ3wdbu90nCnu9x8Bio8WxG3T5i1kCDo+HJD2GkW8PCeOhtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7Vu+7/aD4sz67hew0vyP4KgQncZ9WhaolOH4bKuuiIUYsxeaz
	C4RzonYRhfEVNN90CmLGHGOgBG3kiYcffoA8aehY8dufBnRWx6eG455EgpLjocMahZYhL4sDh9t
	i0cR2K6urpltrBxOYakZcSw==
X-Received: from plnx13.prod.google.com ([2002:a17:902:820d:b0:2e1:2a71:d15b])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f551:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f42c34ab6bmr48414535ad.7.1796873076614;
 Wed, 09 Dec 2026 19:24:36 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:09 +0000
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
Message-ID: <20261210032427.1373164-2-jthoughton@google.com>
Subject: [PATCH v5 01/18] arm64/pgtable: Clear AF with LDCLR on supported systems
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

Replace the cmpxchg loop with atomic64_fetch_andnot_relaxed, which, on
systems with LSE atomics, should end up as LDCLR.

This is somewhat overdue. In recent versions of the architecture, if a
system supports FEAT_LSE, forward progress guarantees for exclusive
monitors and cmpxchg loops are relaxed.

Mechanically, I would love to write test_and_clear_bit_relaxed(), but no
such function exists (test_and_clear_bit() has full ordering, which is
also undesirable). Implementing test_and_clear_bit_relaxed() properly is
a pretty large change; use atomic64 instead, as pte_t contains a u64.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgtable.h | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index ce51c1b9be22..4285b7e7a6a7 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1252,17 +1252,11 @@ static inline void __pte_clear(struct mm_struct *mm,
 static inline bool __ptep_test_and_clear_young(struct vm_area_struct *vma,
 		unsigned long address, pte_t *ptep)
 {
-	pte_t old_pte, pte;
+	atomic64_t *pteval = (atomic64_t *)&pte_val(*ptep);
+	s64 af_mask = PTE_AF;
 
-	pte = __ptep_get(ptep);
-	do {
-		old_pte = pte;
-		pte = pte_mkold(pte);
-		pte_val(pte) = cmpxchg_relaxed(&pte_val(*ptep),
-					       pte_val(old_pte), pte_val(pte));
-	} while (pte_val(pte) != pte_val(old_pte));
-
-	return pte_young(pte);
+	/* Atomically clear PTE_AF, checking that it was set before. */
+	return af_mask & atomic64_fetch_andnot_relaxed(af_mask, pteval);
 }
 
 static inline bool __ptep_clear_flush_young(struct vm_area_struct *vma,
-- 
2.56.1.987.g2ec0ab4260-goog

