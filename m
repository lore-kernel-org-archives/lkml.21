Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136998;
	b=g1Z6GB0M2Xh/sgOCdowptq+XeqfDdCZRZrEEPQvTvJacBj4NO7uYEnW7kA0FH9QbY0AG
	 D8uufLowXvAYXIj1Cx23u9Ss+cHT50FnzE6E+sj4nCUp6A48aIzutDUV1aHPzRUlJb0sy
	 xJdYTu4l9iInl5hstLuL/G9b7Cs98n4PWXmpEixo4Hl6qh2h3xX7k19rWMmiCKKiIeApE
	 wjOhywZ/IFPCSgKnyBB03i+YRXyM9U7AHcDIzt0XGbGvRnbyirt9ASGQC7HX4bm39GW2g
	 SnSKbKuAY6QzerMiGJXm9w8lQqzzdCa9ckDyYTx6iZExrFwQ7flKwPwkS2LX+k4+7Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8cSWHcdUADXeUUij9RkS9ab9O2pyBLSkm4cFLHUu77E=;
	b=GLwRNmEQgPt9Y7rt0xeJXSVZrRUWwRS4kD7SgOl7RecqM6RBO4Rv349Nrb0MFyn+Nb7m
	 lE5FPuldAjBgCKO4sAaV/lyXbWFeqL8kDIABotTDZOjqYXtlMCLnVAsBgTSzAk8m6Xe8A
	 Q/og8Csc/H7LLopHOrDBwMcbeqkPN7D7R0UXby0eJnGzuIgYfyjAetW1p23Oy2EGVDN88
	 04JYpXpKN9Fe2lTF0Am7oqKf0tnFyH87K+FlFzUt2Odqa74zquLHVEVCVmLwy55TtX7DN
	 3t4wxDh1n+xPdql2xY2cYIqwlY+yf5ShLPvVDl9qx9JPyOjEujdP0eDnkSfkWR2iA6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VcUEPM9+;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3E5606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3E5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VcUEPM9+
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50e035a2d5so1097364466b.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136997; x=1796741797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8cSWHcdUADXeUUij9RkS9ab9O2pyBLSkm4cFLHUu77E=;
        b=VcUEPM9+lLT6GOeAHxUv7WDhBvSSse/aZcXuIKX6S/tsKaiE14r8IDksXVWC++d1ag
         c0cPdaCTKOq7H5UHvkEOKRpVCYmWUoy2SNrVu9+eZ+xIq03k8BmzTzeTqUiFfUElYVrY
         WZMlSnSsGnipAVGpjRjt2BKlso1jCDPylUXzP4apzMgS9zbV9Yu7E/kGz/tKgxsmzemI
         yaHAm2bIu1I3+lmEk88vh7MPhEDHWeLRdjm2lvok2aFwwfnuYyVkrvSXhmZtH3iCgFjU
         Mb0GN35TRlNXzfuS91PHYMp06qlLpqMtOC0vsAp+ZjP2ymwgrbT+fc6tZ7efoGLyCjDa
         GxZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136997; x=1796741797;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8cSWHcdUADXeUUij9RkS9ab9O2pyBLSkm4cFLHUu77E=;
        b=k2Dq5qcqACeZXyRC+zambZlzthfNsyZ1Hq1SQfBfwH21dcpbsrg4yvJ+Ig2m+s1Suz
         eSoWD0KTiULRFqpdfDRHe3X6IB9SejWMop6smRbuR3us9x5yflmuMml03ruPsS9tuo5p
         k5j+V6JH7c0DoZXN5I7yKPMNR6gyYmlgpyO/+d41if1heFr8ViXU/9pHMx1y0k/5slSn
         C49rGqPauAwvf4xUA3l9bda67DtU+4OvUpSOoatJrOyBuUjY0gahYsINa//L+WpUHSPH
         6U1ReAdytqopeG0uosqGnCbSMUtQP7rqldbcgpRdxZBE1BckjiyZe6PRxmjo9vwCxv3y
         Tw4Q==
X-Forwarded-Encrypted: i=1; AL+hErGknAZHOKNepNKHs4Pz22DvSJWWNrP8Z8TFZeewPmd94s51DZW5o0+E35mrvBzAgHYRhw9onpuRgisdooI=@vger.kernel.org
X-Gm-Message-State: APuU4Z93pYKaeN9lK/JCyMRzgtWBPRSyPPpQEaCg6Afcwg17zcuxeivY
	3T10Qb0QQRVEkq9bj7FRhGb8k1aaLvfJP9g4EqyZF/GwE6WhHYs458NM3pRd4X1D6fx8cPEDpLC
	E4w==
X-Received: from ejl10-n1.prod.google.com ([2002:a17:906:514a:10b0:c40:695:b1d])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:608c:b0:c2e:6a4f:a88b
 with SMTP id a640c23a62f3a-c513a1f5c8cmr2988312066b.0.1796136996282; Tue, 01
 Dec 2026 06:56:36 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:23 +0100
In-Reply-To: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-helpers-v1-1-5aab4a7a7ebc@google.com>
Subject: [PATCH 1/3] arm64: Introduce mte_tag_[clear_]highpage[s]()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kvmarm@lists.linux.dev, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Add mte_tag_[clear_]page[s]() wrappers for struct page *, named after
the linux/highmem.h APIs.

Use this API in place of the legacy (void *)-based API where beneficial.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 36 ++++++++++++++++++++++++++++++++=
+++-
 arch/arm64/kernel/mte.c              |  7 ++-----
 arch/arm64/kvm/mmu.c                 |  2 +-
 arch/arm64/mm/fault.c                |  4 ++--
 4 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index f491682ba418..112ee5f3fe86 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -8,6 +8,8 @@
 #ifndef __ASM_MTE_TAGGING_H
 #define __ASM_MTE_TAGGING_H
=20
+#include <linux/mm.h>
+
 #include <asm/mte.h>
=20
 #ifdef CONFIG_ARM64_MTE
@@ -47,6 +49,24 @@ static __always_inline void mte_clear_pages(void *addr, =
unsigned long npages)
 	mte_tag_clear_pages(addr, npages, 0);
 }
=20
+static __always_inline void mte_tag_highpages(struct page *page,
+					      unsigned int npages, u8 tag)
+{
+	mte_tag_pages(page_address(page), npages, tag);
+}
+
+static __always_inline void mte_tag_clear_highpages(struct page *page,
+						    unsigned int npages, u8 tag)
+{
+	mte_tag_clear_pages(page_address(page), npages, tag);
+}
+
+static __always_inline void mte_clear_highpages(struct page *page,
+						unsigned int npages)
+{
+	mte_clear_pages(page_address(page), npages);
+}
+
 #define mte_clear_page_tags(p)		mte_tag_page(p, 0)
 static __always_inline void mte_tag_page(void *addr, u8 tag)
 {
@@ -58,10 +78,24 @@ static __always_inline void mte_tag_clear_page(void *ad=
dr, u8 tag)
 	mte_tag_clear_pages(addr, 1, tag);
 }
=20
-#define mte_zero_clear_page_tags(p)	mte_clear_page(p)
 static __always_inline void mte_clear_page(void *addr)
 {
 	mte_clear_pages(addr, 1);
 }
=20
+static __always_inline void mte_tag_highpage(struct page *page, u8 tag)
+{
+	mte_tag_highpages(page, 1, tag);
+}
+
+static __always_inline void mte_tag_clear_highpage(struct page *page, u8 t=
ag)
+{
+	mte_tag_clear_highpages(page, 1, tag);
+}
+
+static __always_inline void mte_clear_highpage(struct page *page)
+{
+	mte_clear_highpages(page, 1);
+}
+
 #endif /* __ASM_MTE_TAGGING_H */
diff --git a/arch/arm64/kernel/mte.c b/arch/arm64/kernel/mte.c
index 0aadaabbe31e..f39f1025a5e9 100644
--- a/arch/arm64/kernel/mte.c
+++ b/arch/arm64/kernel/mte.c
@@ -39,10 +39,7 @@ EXPORT_SYMBOL_GPL(mte_async_or_asymm_mode);
=20
 void mte_clear_folio_tags(struct folio *folio)
 {
-	unsigned long i;
-
-	for (i =3D 0; i < folio_nr_pages(folio); i++)
-		mte_clear_page_tags(page_address(folio_page(folio, i)));
+	mte_tag_highpages(folio_page(folio, 0), folio_nr_pages(folio), 0);
 }
=20
 void mte_sync_tags(pte_t pte, unsigned int nr_pages)
@@ -67,7 +64,7 @@ void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 	/* if PG_mte_tagged is set, tags have already been initialised */
 	for (i =3D 0; i < nr_pages; i++, page++) {
 		if (try_page_mte_tagging(page)) {
-			mte_clear_page_tags(page_address(page));
+			mte_tag_highpage(page, 0);
 			set_page_mte_tagged(page);
 		}
 	}
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 0ae2e19d0bc6..e532ddb03963 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1628,7 +1628,7 @@ static void sanitise_mte_tags(struct kvm *kvm, kvm_pf=
n_t pfn,
=20
 	for (i =3D 0; i < nr_pages; i++, page++) {
 		if (try_page_mte_tagging(page)) {
-			mte_clear_page_tags(page_address(page));
+			mte_tag_highpage(page, 0);
 			set_page_mte_tagged(page);
 		}
 	}
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index e093e8473b5e..73320c11de64 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -1072,9 +1072,9 @@ bool tag_clear_highpages(struct page *page, int numpa=
ges, bool clear_pages)
 	for (int i =3D 0; i < numpages; i++, page++) {
 		WARN_ON_ONCE(!try_page_mte_tagging(page));
 		if (clear_pages)
-			mte_zero_clear_page_tags(page_address(page));
+			mte_clear_highpage(page);
 		else
-			mte_clear_page_tags(page_address(page));
+			mte_tag_highpage(page, 0);
 		set_page_mte_tagged(page);
 	}
 	return false;

--=20
2.56.1.839.g22a8290db9-goog

