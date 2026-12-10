Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873092;
	b=Ha0NzbuB0x/TNfW1NCg5x1cZcqxxQO6JlS5Kbmoahs/0RBXhTFQ5XgQcbLRK2Punw8/C
	 ym7moCEaw+XII/EMKZtxWg8ah6dg+T7EZB3x+TWmJoy4owgciGKDrft69ICiRtsqS1CF/
	 ECEUL2iryJj8CEE7WXXuMOHZSnti5Gk4u63J1uH384PbV9+5boGFLRkksVzeiisX/ZLGk
	 PT3ePtpzR1azLhsHJ2caAewy6TjS7naFEDrPlHLD4KLEkIQ5Dd8tHH6EIzxZA1at5I/gm
	 mFGnkJUfmv69sXbqvTQcPiwMv8b0F2GXsniM2NR/PPfVI5uFLP2fZEVJdWVE268dDlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fIchP7ZfsTnddJN9uux837PmSW4eY6d+IhnIntbXRX8=;
	b=SzALbCdKYQjsb6CGLb+pFetxnZG4VxxumNckaBba1S+O/IgQ+ohh9s7q+fM4UP5rTsk2
	 /nygua2gAq9H0xJwQ0ljyfcjXqiHlkhnHeR2wmJ4998JsLSlhs6P8Bge5aT0WXZ2gYNxl
	 rITgwCv00aXuM2mUWCPROXecii/LqSOC/t1qxTbc/lcraGefir2woZpCVJ+XdnnNlrz5S
	 HJ1e+gu5iN5nevPrIaomoZO931wmrqrZxW9D7k5dJjXhWBZIXi6xpJ9W5fTI76sMl/W+a
	 6w0PisrDaG49NLvAHpWkcX9kf94NxfVgkstDUcubZmLBpEs7f7SnxQbfFKp7I4nRx4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="NfDmFb/3";
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D34B606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D34B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NfDmFb/3
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so2380136a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873091; x=1797477891; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fIchP7ZfsTnddJN9uux837PmSW4eY6d+IhnIntbXRX8=;
        b=NfDmFb/3L2fwsIB2db8f8vfJiQFJuShcGe5hRO+WtDMPyaQPxOebDoVhksIfK1yPtF
         O13OiTgR8jlUoX6QCqyS+8VLTw2AFMUwNjnbad48va4SH5PxMmPdVUigFDI5Gn0IoSBu
         LBrSiDnbwL3rFI72jGQEnwSfEvwllE9lFPYRMNT6o7rkGCrphcDTcl61XyCsLvQzmm4z
         jUSdIxwX7vv/O+2NsMsZkhD9oIBYfSbtdWBnnPBXz2usdG4RgSzGauXiq8zr4gRVI+Gc
         V2LMOPm5diwZGfo6mhS6sLs03zjaN4hkdlOJ4qdqZsJO9EHOhdm7DYcickPSfFuaiv19
         +9wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873091; x=1797477891;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fIchP7ZfsTnddJN9uux837PmSW4eY6d+IhnIntbXRX8=;
        b=oaQ/mna7TgEmbknARrLwtC5ZnhCXEWFgkEuxLR4GKyLJ3u8r0NZqI4Noakn+/jUrL6
         aGW29V7AkSCl4GMlZW3HG0ZKEA4NwdYzwVBcofS0MnCb0b8yEwvh7vq5++X1y6SmnZGf
         SH31fYGbTwXRPAK+f0FowxVgLKogemHApVLWD7fa8ZNcTwWWyn4HifZWYeqL9qdZzfHB
         kFOp0zv+nD1GjBdyCeV83lwPw4m0s5qM8aYa6+l6DrNKge6YMQwpYlEKM89S8tWgPJ1a
         mWizvwungKJK2ULBbDgz1ztqGaEHFVdL3xnZTdiUD1TPrsZiVEPOxAw/eN31OhToPZxZ
         a2Tw==
X-Forwarded-Encrypted: i=1; AL+hErE7a/+NkP2+NH1+I41nn544lyrh94sIqysNhDH/cZKbOlh7XGApKCYq0SLgbz3KpX+cVlD5BEompdYcYM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD+/XZHhilbbKnvRagRGMu4sGupUmcMQM+oU6XG9RT9PT8S9vj
	N1x24ccyBfAX46gex9NAW7vELhYFCtDIy2t6kNRVqDKMK3rPvDFFcLvNkIBsf+aB+sXWBWsQMa3
	Nk83Q8eavmQUtWneFQRn/lg==
X-Received: from pjua7.prod.google.com ([2002:a17:90a:cb87:b0:3b4:51c7:396f])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1d43:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b86f57a0a3mr4794572a91.62.1796873090686;
 Wed, 09 Dec 2026 19:24:50 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:17 +0000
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
Message-ID: <20261210032427.1373164-10-jthoughton@google.com>
Subject: [PATCH v5 09/18] arm64: Implement vmemmap_update_pte using the AF trick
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

vmemmap_update_pte() must modify vmemmap PTEs without introducing a
time window where other CPUs on the system might fault.

Normally a break-before-make sequence is required to avoid conflicts
with cached translations. However, if we can guarantee that the existing
translation cannot be cached, a BBM sequence is not needed.

Translations with the AF unset may not be cached (see Arm ARM Rule
DWZCQ); the implementation of vmemmap_update_pte() on arm64 takes
advantage of this fact to replace a PTE without BBM and therefore
without leaving a window open where PE might fault on this translation.

Of course, if some CPUs on the system do not support HW AF management,
clearing the AF will introduce potential faults.
system_supports_bbm_through_af() will return false if any CPUs on the
system do not support HW AF.

Note that issuing a TLB invalidation per PTE in this loop defeats the
deferred TLB flushing in HVO (VMEMMAP_DEFER_TLB_FLUSH) and can issue a
large number of TLBIs. This has not been an issue in practice; if it
becomes one, it can be further optimized later (e.g. by batching the AF
clears).

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgtable.h | 60 +++++++++++++++++++++++++++++---
 1 file changed, 56 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 4285b7e7a6a7..199ca086b430 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1249,14 +1249,24 @@ static inline void __pte_clear(struct mm_struct *mm,
 	__set_pte(ptep, __pte(0));
 }
 
-static inline bool __ptep_test_and_clear_young(struct vm_area_struct *vma,
-		unsigned long address, pte_t *ptep)
+/*
+ * Atomically clear the Accessed flag. Return the old value of the PTE.
+ */
+static inline pte_t __ptep_clear_young(pte_t *ptep)
 {
 	atomic64_t *pteval = (atomic64_t *)&pte_val(*ptep);
 	s64 af_mask = PTE_AF;
 
-	/* Atomically clear PTE_AF, checking that it was set before. */
-	return af_mask & atomic64_fetch_andnot_relaxed(af_mask, pteval);
+	/* Atomically clear PTE_AF. */
+	u64 oldval = atomic64_fetch_andnot_relaxed(af_mask, pteval);
+
+	return __pte(oldval);
+}
+
+static inline bool __ptep_test_and_clear_young(struct vm_area_struct *vma,
+		unsigned long address, pte_t *ptep)
+{
+	return pte_young(__ptep_clear_young(ptep));
 }
 
 static inline bool __ptep_clear_flush_young(struct vm_area_struct *vma,
@@ -1921,6 +1931,48 @@ static inline void clear_young_dirty_ptes(struct vm_area_struct *vma,
 
 #endif /* CONFIG_ARM64_CONTPTE */
 
+#define vmemmap_update_pte vmemmap_update_pte
+static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
+				     const pte_t pte)
+{
+	const int max_attempts = 16;
+	int attempts = 0;
+	pte_t old_pte;
+
+	if (!system_supports_bbm_through_af())
+		return -EOPNOTSUPP;
+
+	/* This routine is only to be used for valid-to-valid transitions. */
+	if (WARN_ON_ONCE(!pte_valid(pte)))
+		return -EINVAL;
+
+	old_pte = __ptep_get(ptep);
+
+	do {
+		if (WARN_ON_ONCE(!pte_valid(old_pte)))
+			return -EINVAL;
+
+		/* We should never get a contiguous PTE here. */
+		if (WARN_ON_ONCE(pte_valid_cont(old_pte)))
+			return -EINVAL;
+
+		if (pte_young(old_pte)) {
+			/* __ptep_clear_young() returns the overwritten PTE */
+			old_pte = pte_mkold(__ptep_clear_young(ptep));
+
+			flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
+		}
+	/*
+	 * Translations without AF cannot be cached, so we can replace
+	 * them without BBM.
+	 */
+	} while (!try_cmpxchg_relaxed(&pte_val(*ptep), &pte_val(old_pte),
+				      pte_val(pte)) &&
+		 ++attempts < max_attempts);
+
+	return attempts == max_attempts ? -EAGAIN : 0;
+}
+
 #define __HAVE_ARCH_VMAP_PTE_SET_HUGE
 void vmap_pte_set_huge(pte_t *ptep, unsigned long addr, phys_addr_t phys,
 		       pgprot_t prot, unsigned long size);
-- 
2.56.1.987.g2ec0ab4260-goog

