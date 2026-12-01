Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140814;
	b=1hQ3zJ+QoFl71N+ZieuMnMox4V4U+2cUIEFMeb38DTtE3Ooi+W3a2JjqrlZ1eDS2HOfy
	 pbxmDyUF9eG5ovMOERqw7rxnA8rwPn6Rj4AZpaKLRFaiwz3l/76hfgPC1aIFTUXpcBzJJ
	 3jTzmeVPLIJp5VphGfqsoJWE/+gGgbONvhVNXfhpYFBhFnGQKYhJWMSyQV7ZsdeB3GN7x
	 HpAgM8EMJYR0Rew+WCTyFCtPucKLnLGHHGAkJMQ6x3idGUQnfScsMkKWdLN9n3zW6Qlkh
	 GvMXS3pHYVfzHZrVdpTbSLfIttscVsvoMeaWuDc2jUipNLYe6AnDtMCWbh2iGi7uPDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rW6vxiSx+qNo8BvH/5CXqpUpLHuKbPAX/U5U05Rq3FQ=;
	b=wO2N7/dkM63CvVaQ7KY8g8GDdM44X7d3VaUwWlACQ4vxYhYealzCD3SFDCKegjLUHIAN
	 DNaHzk+z2273HLFIpPFAPROI35rBIVsByNEc8nsSVCXVOSAg8GMg4QhKIsxbQbSkuUgEs
	 OG52tJ6HqTjVfHJNefB1cp116GAigCHg1vfp6j1jxn5sSj72r0fLVugDPWxEq1jpbNGjG
	 uheG+0T1mriSuZECu0q95f2GbPLuXiZGt82bNx342eOn1VqlCGrd5u8ZNqFpPRtubmWH1
	 lYRhCbzUh63lNqaapMaVaE4E34yr4A5wWrC6Br6svkTiA8cnsuqOVgjyq2oc//0pZNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HLzpv64S;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3CF606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD3CF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HLzpv64S
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c505f26e9e1so909923466b.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796140812; x=1796745612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rW6vxiSx+qNo8BvH/5CXqpUpLHuKbPAX/U5U05Rq3FQ=;
        b=HLzpv64SzXi2t42bryjos/GoGXCRbKgKHJlkcW6gEbM7n1b5axkwb21wkjF4JV5ykz
         bvdJZevu5adxvKU5oh2CLzxGNRJ44rH2Ola6b3XVznKABEHMfSH79lQLhJnrhj2v/KTq
         mNP52VKghTRqDgp0vZwm7Pj9le6lfym5JeO+bYmM71/VrTPxzh3QGy9IkOY03qG3r9qE
         8pj/p6hjG2ojD8LyKKfeEh1diA0Vn+NlVNefoR1QZlXYuul2E11IN2UB+9tiRzkiJMNR
         PUUJWPj5xp6cDhlt74qCd0TTO+c6YEvo+EGk8VW8vyNMPz1t/d4PNXl5EiPo/45QlY4p
         VWtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140812; x=1796745612;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rW6vxiSx+qNo8BvH/5CXqpUpLHuKbPAX/U5U05Rq3FQ=;
        b=JTQHRMhLgudqpQSJPQLiKIExaYFnbjM3/CByuxskQXjTXj+saFqYXd3bwMWrVtBvV5
         D2dFmHiW1K2wMLpa9wJJBheKCsEcWa5aT8bIztJlxb23jEot2TkBU48Te6lp2h6r+7Ud
         u5acOUimpkvTmEfBFzKPCxRwG3q5RvzhgrjUc495stUhToeZeXQRh+UJjHXl+LaHa/uH
         +lRbkiNjoT/4QVsKhayL3mmV9haQl7nOCtGPeOGo5ucf9IUEAKYopB2sUFm5v+N1NBah
         MB9zHWr37f3EvTP8re/wJrddrb++zyts3EiEUNAobOZd4Tm9rEQ6Us/dh02lhX2DscBg
         L8kw==
X-Forwarded-Encrypted: i=1; AL+hErE/duZoM0UmiEf3C+ixgVc3qmZT0J/zmG4FLcDCXxXretrvbW8pBrR862lc9Jh17Y3QMkjtNF8lN5XnBKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nwTRSZp5+dfoTWJ2nx7SSLvVPnKpedhaxMKLanoiK4MBJYPOW
	kz+j7aemZtmNMZ1UtebR9KTjVoBCMPlpuj0sJUetLc2IlDW424YVLPk8g4lucho80K29vIFwJF8
	vvQ==
X-Received: from ejeo4.prod.google.com ([2002:a17:906:8c4:b0:c50:4283:8716])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:7309:b0:c51:f5a3:b77d
 with SMTP id a640c23a62f3a-c51f5a3b7e8mr793597466b.1.1796140811972; Tue, 01
 Dec 2026 08:00:11 -0800 (PST)
Date: Tue, 01 Dec 2026 16:59:36 +0100
In-Reply-To: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-kasan-poison-pages-v1-2-6b262a1e4c2f@google.com>
Subject: [PATCH 2/4] kasan: add page-granularity (un)poison helpers
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, 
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
index b9f58320eff1..574146d852b4 100644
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
index 43d608899544..ee31fedad722 100644
--- a/mm/kasan/kasan.h
+++ b/mm/kasan/kasan.h
@@ -458,6 +458,11 @@ static inline const void *arch_kasan_set_tag(const voi=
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
@@ -469,6 +474,8 @@ static inline const void *arch_kasan_set_tag(const void=
 *addr, u8 tag)
 #define hw_get_mem_tag(addr)			arch_get_mem_tag(addr)
 #define hw_set_mem_tag_range(addr, size, tag, init) \
 			arch_set_mem_tag_range((addr), (size), (tag), (init))
+#define hw_set_mem_tag_pages(addr, npages, tag, init) \
+			arch_set_mem_tag_pages((addr), (npages), (tag), (init))
=20
 void kasan_enable_hw_tags(void);
=20
@@ -529,6 +536,30 @@ static inline void kasan_unpoison(const void *addr, si=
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
@@ -561,6 +592,31 @@ void kasan_poison(const void *addr, size_t size, u8 va=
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
2.56.1.839.g22a8290db9-goog

