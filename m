Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016485;
	b=XeAjJrXYN5uaeh4PuCfBTFEeqypq631CXVdtCgcmWrBZiw0rEx2bBktjSz5wVE3/gSB+
	 7eL8tkyoxoOQUYROePkMqDJXxVG3yOMWcww9ueVQ0xiiM0na2cuKnzmzYGhXT5e730YUD
	 cdl8MvVHFeGHZe/jWtDNW8YbbUXNWd8U0eV5rfhaPwDNdth3HEj7AFQoDQAonWI1nFbTU
	 c/MH33iTyaircSg4Sl+PPt1uebEpdKm0olxxJumfCr/gQ1K5tDXmDkSLUJqp5ueE92mtW
	 nmh9timOmU45Uo4cogi7GevV6U7O44+izPDW+XaFZjdSxKGkziHbJ04Q9TpDpUjfPew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=276/SPj32kBJxrGewxtSxYDM8IMqfGOBQ39Hed1Btdo=;
	b=mmri0fVeCUNgYzFRyNdRoAOiBAqSCfxwlEW9kJl32vsIxJ1ciqtbQCrM/cgaIi9N30QP
	 6MFxK/gNRDdJAMtPNCG0DZx/bVokoudZcdalWi1wO7nSAJk+rvLcgRmX/zp4/QgQl+OiQ
	 AYGNkMkmiX2llqFaLhI7YNO7xAeSXuA4K9lMIN65Xd3eyJnUB8kO3U+T32Xxjad1FyoR+
	 EcQI/L+tpljn3Tp1+dx0cBrBhbXWpeYgWIdDSxfGLuJImwdZdbzLh/HMq9Ch/PJWd6w2/
	 IMEULYqtBi5OAU0V7gBw6fa0+BZJB21gOJPkKUXijMdsy8OOrTl+icBYQT9kAEMSb3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SVbSSVVG;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841ED606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841ED606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SVbSSVVG
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5572868505so157659566b.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016484; x=1797621284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=276/SPj32kBJxrGewxtSxYDM8IMqfGOBQ39Hed1Btdo=;
        b=SVbSSVVGd1UMYZMAdgJoIDq8zYbzZyvyLrRvk95r0H2uhPTN2WxMa7rgNFWYV6A8b8
         xHgfvwRZ65M/OSXJ8NUITZenH4nAfCDkCfBXt83JR8qaWmSyh3nwoC/z7GFJSgc+SSaO
         I1NLpR7ZoHmRs0Zb+0OqS4+Gd5zzKguvNqQCTEp5+sqG6JxUb/BnizxIcMCJhMj48G//
         CElhxKnJx7On3R4u0DHRg1haMi5TS85E551OVtLFQzM418h7WB14hBnPPZmkyrfu5MTQ
         94Qp3ycpLzHo+4KbLRzHCd/Q0sKNb+16GK1oqWvNJ530z6Av674trCtZbb6esUMnlrxs
         tCXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016484; x=1797621284;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=276/SPj32kBJxrGewxtSxYDM8IMqfGOBQ39Hed1Btdo=;
        b=wwm+iD53GTCR6VjChW3t3sR4rIqELEact+49nOs0IB9efErJPNDrOWYMRpKtmpb3DG
         rJSIUrO3aPL3Exz90ARXivEkKxI8mcjqMX5ETsUjhjxYbvyatl40W7hb6IfSyI0mritt
         CckKiCAKyV7nIawAyCgMeaVm2NJHWPFiTYnL1WuEwJe9iZRmnAsaz9+9DgvVRy1NkXBx
         Xp3x+3sRsAvO04ugGXadeKauz31odihwm7X29Q0zMZvKFDmgXzFQr2NypYTkSFFhOx1h
         bmY4mTZ88EFXFVxbU/u8necSnWKQ86Kr303IxZFJBY74FCOkIp/bbcDW3QzBlUN8Ohtk
         B6wQ==
X-Forwarded-Encrypted: i=1; AL+hErHsLfAlhItUIJHRVSOttuq+MpredHX3jSbFjfzWhcY6Zp00YyidMt4ABJbEzlHDnfm1V7N1G1wn/Z/KLkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPc/4wyuq+JgGOLCxEcvTWrp6NSxY5L1QtkIVbdPZdJgCKej4+
	N9GV45FUNN7lbgqv8Egv/QXXDCfZArSgxXj7MkeDjam7gyLLf5/So8d2d9ao5MhuNuom+y2D6vh
	Y5g==
X-Received: from ejcwt6.prod.google.com ([2002:a17:907:b806:b0:c2e:2d7a:5fbe])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3ea0:b0:c55:8df1:402d
 with SMTP id a640c23a62f3a-c55d11998b8mr257309766b.35.1797016483796; Fri, 11
 Dec 2026 11:14:43 -0800 (PST)
Date: Fri, 11 Dec 2026 20:14:20 +0100
In-Reply-To: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-poison-pages-v2-2-8f41913b6705@google.com>
Subject: [PATCH v2 2/4] kasan: add page-granularity (un)poison helpers
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Harry Yoo <harry@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Multiple KASAN callers deal with whole-page ranges, which they pass
directly into the byte-granularity kasan_[un]poison() API. However,
certain KASAN implementations such as MTE (HW_TAGS on arm64) already
provide optimized page-granularity routines, for tagged user memory.

Therefore, introduce a KASAN abstraction for such arch APIs, which are
expected to perform better (purpose-built & I-cache resident if user MTE
is active) and lead to more compact KASAN code by replacing the inlined
arch_set_mem_tag_range() and its unnecessary head/tail handling code.

Fall back to the byte-granularity API if this API isn't supported. For
now, that includes arm64 but a future change will switch it over.

Convert whole-page users to the new API, slightly improving readability.

Note that npages=3D=3D0 is short-circuited since there's nothing to do,
permitting arch_set_mem_tag_pages() to directly wrap arch routines that
assume a non-zero page count.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/common.c | 19 ++++++++++---------
 mm/kasan/kasan.h  | 56 +++++++++++++++++++++++++++++++++++++++++++++++++++=
++++
 2 files changed, 66 insertions(+), 9 deletions(-)

diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index a24db9a51106..c0a16596e350 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -144,8 +144,8 @@ static void unpoison_page_alloc(struct page *page, unsi=
gned int order,
 	unsigned long i;
=20
 	tag =3D kasan_random_tag();
-	kasan_unpoison(set_tag(page_address(page), tag),
-		       PAGE_SIZE << order, init);
+	kasan_unpoison_pages(set_tag(page_address(page), tag),
+			     1U << order, init);
 	for (i =3D 0; i < (1UL << order); i++)
 		page_kasan_tag_set(page + i, tag);
 }
@@ -166,19 +166,19 @@ bool __kasan_page_alloc(struct page *page, unsigned i=
nt order, bool init)
 void __kasan_page_free(struct page *page, unsigned int order, bool init)
 {
 	if (likely(!PageHighMem(page)))
-		kasan_poison(page_address(page), PAGE_SIZE << order,
-			     KASAN_PAGE_FREE, init);
+		kasan_poison_pages(page_address(page), 1U << order,
+				   KASAN_PAGE_FREE, init);
 }
=20
 void __kasan_poison_slab(struct slab *slab)
 {
 	struct page *page =3D slab_page(slab);
+	unsigned long nr =3D compound_nr(page);
 	unsigned long i;
=20
-	for (i =3D 0; i < compound_nr(page); i++)
+	for (i =3D 0; i < nr; i++)
 		page_kasan_tag_reset(page + i);
-	kasan_poison(page_address(page), page_size(page),
-		     KASAN_SLAB_REDZONE, false);
+	kasan_poison_pages(page_address(page), nr, KASAN_SLAB_REDZONE, false);
 }
=20
 void __kasan_unpoison_new_object(struct kmem_cache *cache, void *object)
@@ -525,7 +525,7 @@ bool __kasan_mempool_poison_pages(struct page *page, un=
signed int order,
 	if (check_page_allocation(ptr, ip))
 		return false;
=20
-	kasan_poison(ptr, PAGE_SIZE << order, KASAN_PAGE_FREE, false);
+	kasan_poison_pages(ptr, 1U << order, KASAN_PAGE_FREE, false);
=20
 	return true;
 }
@@ -552,7 +552,8 @@ bool __kasan_mempool_poison_object(void *ptr, unsigned =
long ip)
 	if (unlikely(PageLargeKmalloc(page))) {
 		if (check_page_allocation(ptr, ip))
 			return false;
-		kasan_poison(ptr, page_size(page), KASAN_PAGE_FREE, false);
+		kasan_poison_pages(ptr, compound_nr(page), KASAN_PAGE_FREE,
+				   false);
 		return true;
 	}
=20
diff --git a/mm/kasan/kasan.h b/mm/kasan/kasan.h
index c6ebe8d07de8..157bf3f0e0ae 100644
--- a/mm/kasan/kasan.h
+++ b/mm/kasan/kasan.h
@@ -445,6 +445,11 @@ static inline const void *arch_kasan_set_tag(const voi=
d *addr, u8 tag)
=20
 #ifdef CONFIG_KASAN_HW_TAGS
=20
+#ifndef arch_set_mem_tag_pages
+#define arch_set_mem_tag_pages(addr, npages, tag, init) \
+	arch_set_mem_tag_range((addr), (size_t)(npages) << PAGE_SHIFT, (tag), (in=
it))
+#endif
+
 #define hw_enable_tag_checks_sync()		arch_enable_tag_checks_sync()
 #define hw_enable_tag_checks_async()		arch_enable_tag_checks_async()
 #define hw_enable_tag_checks_asymm()		arch_enable_tag_checks_asymm()
@@ -456,6 +461,8 @@ static inline const void *arch_kasan_set_tag(const void=
 *addr, u8 tag)
 #define hw_get_mem_tag(addr)			arch_get_mem_tag(addr)
 #define hw_set_mem_tag_range(addr, size, tag, init) \
 			arch_set_mem_tag_range((addr), (size), (tag), (init))
+#define hw_set_mem_tag_pages(addr, npages, tag, init) \
+			arch_set_mem_tag_pages((addr), (npages), (tag), (init))
=20
 void kasan_enable_hw_tags(void);
=20
@@ -516,6 +523,30 @@ static inline void kasan_unpoison(const void *addr, si=
ze_t size, bool init)
 	hw_set_mem_tag_range(kasan_reset_tag(addr), size, tag, init);
 }
=20
+static inline void kasan_poison_pages(const void *addr, unsigned long npag=
es,
+				      u8 value, bool init)
+{
+	if (!npages)
+		return;
+	if (WARN_ON((unsigned long)addr & ~PAGE_MASK))
+		return;
+
+	hw_set_mem_tag_pages(kasan_reset_tag(addr), npages, value, init);
+}
+
+static inline void kasan_unpoison_pages(const void *addr, unsigned long np=
ages,
+					bool init)
+{
+	u8 tag =3D get_tag(addr);
+
+	if (!npages)
+		return;
+	if (WARN_ON((unsigned long)addr & ~PAGE_MASK))
+		return;
+
+	hw_set_mem_tag_pages(kasan_reset_tag(addr), npages, tag, init);
+}
+
 static inline bool kasan_byte_accessible(const void *addr)
 {
 	u8 ptr_tag =3D get_tag(addr);
@@ -548,6 +579,31 @@ void kasan_poison(const void *addr, size_t size, u8 va=
lue, bool init);
  */
 void kasan_unpoison(const void *addr, size_t size, bool init);
=20
+/**
+ * kasan_poison_pages - mark the page range as inaccessible
+ * @addr: page range start address, must be aligned to PAGE_SIZE
+ * @npages: page count
+ * @value: value that's written to metadata for the range
+ * @init: whether to initialize the memory range (only for hardware tag-ba=
sed)
+ */
+static inline void kasan_poison_pages(const void *addr, unsigned long npag=
es,
+				      u8 value, bool init)
+{
+	kasan_poison(addr, (size_t)npages << PAGE_SHIFT, value, init);
+}
+
+/**
+ * kasan_unpoison_pages - mark the page range as accessible
+ * @addr: page range start address, must be aligned to PAGE_SIZE
+ * @npages: page count
+ * @init: whether to initialize the memory range (only for hardware tag-ba=
sed)
+ */
+static inline void kasan_unpoison_pages(const void *addr, unsigned long np=
ages,
+					bool init)
+{
+	kasan_unpoison(addr, (size_t)npages << PAGE_SHIFT, init);
+}
+
 bool kasan_byte_accessible(const void *addr);
=20
 #endif /* CONFIG_KASAN_HW_TAGS */

--=20
2.56.1.987.g2ec0ab4260-goog

