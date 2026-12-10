Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873085;
	b=Kz9FL6aKdODpiwThRBOdEnIJQ07PyDKNeyrPx4FSP1LP0IDD3gzAZcsdb7ed69TOlmt9
	 tCJmlL7txLOfRP2yYyzog0NsAipuZWvpkAKx5R9gyXntsINpYwNWoj1Eft6DkPWeT5fsF
	 C5Jm7PGskizSeO8yyPXvkHVbUYca2v+zvmEPMSbcaFfZvFgxkmTiS6pWpZdcA/nUf/f52
	 qRfGWd/LBnAfj7rcWN+OVKw4ApWxS1s0JxFL++AayeeFc+2+B70g0xitk049BVUFR4dts
	 rebHTxjzSIaMQWw9gWGWKTZlWmEtb+fhiBdIL67VOQGd4d18U6JTKlBCF+jUxBEmRKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CYhTLBaGQgKP71BAHoVWcAmHdOeYRKEwTzt6kFcbNsk=;
	b=YIU1d9M5EZ7CvB5D+od6NUxiHBZdlHfP9D8+aINA5QcaX1A+30kmdVuG544EIuYXvrZn
	 NpRkXc1qobgqZEzgOaW1+/o8ayzX2yI0KxMuqGxinBCJS/Il3Ck48qG2oIi0PaErhV+jY
	 udP3wf05RsnoctTqgWGM3VRdoNM7xI22R0TYuFfiFY/eJGgiKSlQnEsshMrnqDKAuqbtc
	 aUOpEDniyTuXd/bQKMIf3b5JAm1r6Cbe0cJnd3dX70QG7uJX7wEL2PQcP7mrJAkW+Ez0a
	 y8ebJWwGJTa3JTUkRb0wLkLvgyVwpBBmLf3CF50q3m6bB9UG0e1koBvSUTu0xmEGqAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jPvkdoOW;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB564606A6A6
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB564606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jPvkdoOW
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4db3db8687fso2065653b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873083; x=1797477883; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CYhTLBaGQgKP71BAHoVWcAmHdOeYRKEwTzt6kFcbNsk=;
        b=jPvkdoOWWOy8GsC53jhRueSmt3f/o9nFOMbMU15rHFIzPLQuFRmb4xpfacfRBhdHyl
         HYeksLTymBTzvikPmIhwy5IUG4do3hcKdG6G712oD73/L2VjverdjDBO2XIpeF6xTA3t
         X9MB0npAzqHUqBpPu3iONH40wZEMA0WXb/sqlGiySR9bvwgj4yEDeJj7arZldihlO6LF
         zpLwwIj4WOjzUV4IQ1Sa1Xx8tNkh8JKWwtZnJCv7xDNEcTy82ckqHDL0s8vj9MPvFAOu
         qvGg6M2dc0sumGkY8PvHaiRG4Tx7cNBvWFrMUUAYdysl3SAcdbH6Z7EuEz4aw7cqGSnA
         K5CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873083; x=1797477883;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CYhTLBaGQgKP71BAHoVWcAmHdOeYRKEwTzt6kFcbNsk=;
        b=XhQHoo0bpRRlUqcXm00Q3JstRIrbelhaN6gkJQBfRMKbSr2Dnt2c8sw9ezTExEeR4H
         As1R1eLGeViQSPLQ5TElWFvicBlF7S8V+Z4UV1lqtKXqZmuvWdmQD3N45wixGBEK2D5o
         SO0Fl0ddPb7XBWQE6IAMw/jbgv31cU78qHMYIlzYE+qQ5fC1FZh7e5gTfNSebdRGkzGU
         j+6Oq/EA8weDFQ3BB10/sH6oy6eWM06YQ9x3Ipkai+RvDuu1xqJWu38rDCRiMKqvpN4i
         qdwVS5lu1j78TbHzek+8efRPD6yrWlMU+41+9wrmEZQvmdKDofqOF3lMpwaaghsFXYgg
         9y3w==
X-Forwarded-Encrypted: i=1; AL+hErHMHXw/A7x5M/+QukvwxctZ5tS2U7qpP7KFhdcwML4Hal36az2PsHVb7OeZ+731zKUjrA+jCD/DQSmEWVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBJuHlRXq1IfxTLICagIKcp3Dz2vQ+jjO0KnCTxKHaylkJd1d4
	pbEW3/x2ur69GoNu3UTJNDrTwb14mQDSZc+iIKPD7gxTsGjf01bbXIntvyHLmZexz3KvdeYAriZ
	3SzzgrXXO7Y+2spPGYEgEVw==
X-Received: from iock20.prod.google.com ([2002:a05:6602:8754:b0:9ea:45c1:e7a2])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1820:b0:500:5e36:3a9d with SMTP id 5614622812f47-57f93eb1f9cmr4285902b6e.30.1796873083445;
 Wed, 09 Dec 2026 19:24:43 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:13 +0000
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
Message-ID: <20261210032427.1373164-6-jthoughton@google.com>
Subject: [PATCH v5 05/18] hugetlb_vmemmap: Allow architectures to dynamically
 disallow HVO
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

For arm64, only some platforms support HVO. Add an arch hook,
arch_supports_vmemmap_remap(), to prevent HVO from taking effect if the
architecture lacks support. The hook is not HugeTLB-specific, so it can
also be used by other users of in-place vmemmap remapping (e.g. FS-DAX).

Check it in hugetlb_vmemmap_optimizable(), so that hstates are not
treated as optimizable (e.g. by the HugeTLB allocation and freeing paths,
or when registering the HVO sysctl) when the architecture does not
support HVO. Also check it in hugetlb_vmemmap_optimize_folio(), which
does not check the hstate.

It may be the case that arch_supports_vmemmap_remap() returns false at
first but eventually returns true. This is the case on arm64, where
support depends on a system-wide CPU capability that is not yet known
when bootmem hugepages are allocated. Such architectures cannot pre-HVO
bootmem hugepages, so they must disable the section-based vmemmap
optimization in their vmemmap population path with
section_vmemmap_optimization_disable(). Their bootmem hugepages are then
optimized when they are gathered instead.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/pgtable.h | 16 ++++++++++++++++
 mm/hugetlb_vmemmap.c    |  3 +++
 mm/hugetlb_vmemmap.h    |  3 +++
 3 files changed, 22 insertions(+)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index d785dcd06a89..4ecb3c358c98 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -485,6 +485,22 @@ static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
 }
 #endif
 
+#ifndef arch_supports_vmemmap_remap
+/*
+ * arch_supports_vmemmap_remap - Whether in-use vmemmap mappings may be remapped.
+ *
+ * Vmemmap optimizations, such as the HugeTLB vmemmap optimization (HVO),
+ * remap vmemmap page table entries while they are in use. Architectures that
+ * can only do this under certain runtime conditions may override
+ * this hook. It may return false early during boot and true later. Once
+ * it becomes true, it must not start returning false.
+ */
+static inline bool arch_supports_vmemmap_remap(void)
+{
+	return IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION);
+}
+#endif
+
 #ifndef __HAVE_ARCH_PTEP_SET_ACCESS_FLAGS
 extern int ptep_set_access_flags(struct vm_area_struct *vma,
 				 unsigned long address, pte_t *ptep,
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index a4fe5e835333..440692f8cc3d 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -576,6 +576,9 @@ void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 	if (!READ_ONCE(vmemmap_optimize_enabled))
 		return;
 
+	if (!arch_supports_vmemmap_remap())
+		return;
+
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	__hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, 0);
 	free_vmemmap_page_list(&vmemmap_pages);
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index c75faf3e5510..09d69da7aba7 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -74,6 +74,9 @@ static inline bool hugetlb_vmemmap_optimizable(const struct hstate *h)
 	if (!IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP))
 		return false;
 
+	if (!arch_supports_vmemmap_remap())
+		return false;
+
 	return vmemmap_optimizable_order(huge_page_order(h));
 }
 #endif /* _LINUX_HUGETLB_VMEMMAP_H */
-- 
2.56.1.987.g2ec0ab4260-goog

