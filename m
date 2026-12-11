Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020652;
	b=GdmgvPpoAiLlLBU93EYTYQ3jtXwqQAoyHQWK2cpTg6f+Ya/sJ4GCvvXXV0OKIpykJMKl
	 O5CffBrrzz0r8JG+Hun/2rbvb4qhi+Zv8ZB9eLnfOojfGSnw35IRP2AXxB4lik6/zk5d5
	 IA6wYvdcqyE8vbIKxamnfxDWHlsEKbKkAuuKOj59Od75MbT5yBplGLhef6kJKiQBNLCRt
	 gejUVh/EFF4A/ja4y1DyQprfEbWCpH3ITH4DrKGh7wVQhXtQoFsH2APaX+ZuXHG7XinL/
	 7IcKCrWMb9KbbUhPRs7S5o+hISr2Wqu8ZMq2/V5JgBjx366wOnHWF8fLx7yqNGFXWwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=77U5AxdIzeIRJhIdMqKTwWROHu180jhKLcf6UlUFvuM=;
	b=1JMCNp/2tpImj9I26f4x66Yw8z9lXlMEy7o+u4JkAoXI2gKi2uF5tvPUEajpySk39+FM
	 E5b5yI8Pb05DRzqKrVnfHZEXVxySqWiganl5uyDdH/moV/m48jP11c716vMGPtxBCMldT
	 t4QV6/WAS7pWGfW6/XaMnnk6rmNDrwkyP2P/zuSlAeICg90H99O8gyur1nDHFr/pg0HWw
	 ipAd63UkrdE4TKM6ksLTzrWM8CU85ThXbTFSJn4cvVbWH10izM3Ji1Dr+8kRQg3vyoV0v
	 fsf+9qYwW9b7kJI69twuFQPSBXpRURDbQ6xSNmo1ddYKbbq+cTrzNo+db8qixxEdKOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VWmKjsBw;
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E7A606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E7A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VWmKjsBw
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bab3771146so1275765a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020651; x=1797625451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=77U5AxdIzeIRJhIdMqKTwWROHu180jhKLcf6UlUFvuM=;
        b=VWmKjsBwgzt9MmrnqZm81Wqe8h8hEL5hXTt+mZgJOMXen71P20cpOREZqt2ed2U3qb
         5hR8H2vfztQ0IsWSqqKWrHnkBRghrIDyrJzEaVM6lrY8tAwgA1V1+v1Bcc4Tddgr8HCB
         3OzPBIcpUKqRZh4tPQAn+U1YuF95GyU9p7MOTr6PINqyuj4uZEYsuAuOOiqS1VpMJUar
         X/Oqx4HhJI/Az/bOdJyEPD02gpGQNtB7M3zCC1rf+Gva/bE5Ot0lVYM28tKPST8ObJNZ
         aV1zlgMfQgJtxWYd87tFlriKQ3qQFbUI1QzXJnFC2dD6hTqXWGlbzJyXXyVLK2ezvyeM
         vvlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020651; x=1797625451;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77U5AxdIzeIRJhIdMqKTwWROHu180jhKLcf6UlUFvuM=;
        b=gHqc5fNQM6PjM1Cc5qVfZI7Y3bXHxtFQXJVc9SAsJT/AOl+s4qaEznjzSlPqKfw5Zj
         q7cGFNcxzotqh4a+x6TgfiQ7WGpP8/4qpPydFiC7U1sb1eHjHnxGotTi9fck3Y16SLQQ
         LZT1e3HVqWtTrhKmHzudTw18xkIIgqHJ00E1+zI/EQzON1kXZRl7KG1SHZpyTyuIN/hV
         VNzdBbB3uh4TO8Yx3Hkyef7G0T+CLQ3VgDDd5qD7yCtwvCOUkeSvH0fjd8P8O4jOj9PW
         KshDAiAknKK8c5GwjDqRIhFr5Xq77uFdjmce0t8xK5xzIJre9DNlKhsHf1JRShYeX0HJ
         BvPg==
X-Forwarded-Encrypted: i=1; AL+hErGq+z1tcQTErlrZzO9q6SM+uKS5O4NDEyzGGq5Gs731c5R8A1+XCLuJbKj0uMZYCcjy+Skvyrx/IWH1ruQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGUBbf/6rFDOIQUExn8fkhrPTrMqRDZpV7Ac/BxGeAn65kUi2K
	rcP+YUfRzN5Zal+lD+fHM9khyXlEeK49qzHyf/GvLD9HqU0D+X+Apo9zb1LkKIAvRGaLVBlV4Fo
	Phg==
X-Received: from edvf4.prod.google.com ([2002:a05:6402:1604:b0:6bb:1f33:f068])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:c891:20b0:6bc:6c6b:350e
 with SMTP id 4fb4d7f45d1cf-6c16d26a54dmr1829675a12.19.1797020650467; Fri, 11
 Dec 2026 12:24:10 -0800 (PST)
Date: Fri, 11 Dec 2026 21:20:46 +0100
In-Reply-To: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mte-batch-thp-alloc-v1-1-96b812f08912@google.com>
Subject: [PATCH 1/2] arm64: Add helper for batch-unlocking of MTE pages
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Steven Price <steven.price@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Dev Jain <dev.jain@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Prepare for a change which will batch tag initialization, moving from
per-page lock-tag-unlock to full-range (or subrange batched) lock-all,
tag-all, unlock-all. The last step will be handled by the helper this
change introduces, mte_finalize_pages().

For now, use it to implement the existing set_page_mte_tagged().

Note that the new name favors a terminology based on the action/process
(initialization =3D lock+tag+finalize) instead of using the overloaded
term "tagged", which can be confusing since all pages are already
"tagged" (i.e. mapped as Normal Tagged Memory) but also haven't yet been
"tagged" (i.e. poisoned by KASAN or colored by userspace).

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte.h | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index c63a077f50ca..e970e1e77699 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -36,16 +36,22 @@ void mte_free_tag_storage(char *storage);
 /* simple lock to avoid multiple threads tagging the same page */
 #define PG_mte_lock	PG_arch_3
=20
-static inline void set_page_mte_tagged(struct page *page)
+static inline void mte_finalize_page_nosync(struct page *page)
 {
 	VM_WARN_ON_ONCE(folio_test_hugetlb(page_folio(page)));
+	set_bit(PG_mte_tagged, &page->flags.f);
+}
=20
+static inline void mte_finalize_pages(struct page *page, unsigned long npa=
ges)
+{
 	/*
 	 * Ensure that the tags written prior to this function are visible
 	 * before the page flags update.
 	 */
 	smp_wmb();
-	set_bit(PG_mte_tagged, &page->flags.f);
+
+	for (unsigned long i =3D 0; i < npages; i++)
+		mte_finalize_page_nosync(page + i);
 }
=20
 static inline bool page_mte_tagged(struct page *page)
@@ -110,7 +116,7 @@ size_t mte_probe_user_range(const char __user *uaddr, s=
ize_t size);
 /* unused if !CONFIG_ARM64_MTE, silence the compiler */
 #define PG_mte_tagged	0
=20
-static inline void set_page_mte_tagged(struct page *page)
+static inline void mte_finalize_pages(struct page *page, unsigned long npa=
ges)
 {
 }
 static inline bool page_mte_tagged(struct page *page)
@@ -156,6 +162,11 @@ static inline int mte_ptrace_copy_tags(struct task_str=
uct *child,
=20
 #endif /* CONFIG_ARM64_MTE */
=20
+static inline void set_page_mte_tagged(struct page *page)
+{
+	mte_finalize_pages(page, 1);
+}
+
 #if defined(CONFIG_HUGETLB_PAGE) && defined(CONFIG_ARM64_MTE)
 static inline void folio_set_hugetlb_mte_tagged(struct folio *folio)
 {

--=20
2.56.1.987.g2ec0ab4260-goog

