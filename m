Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140813;
	b=cM+eiiNskUkApzn0TMCdwEWZop6aZTQ42Rw98ExhXqnHQqg8l6fOUPZjmFl9Trenw94P
	 65FnpaEHyp/3ayAqzDfsSi0kqs91ccErjQeXcQwhwjMz/wBl6kHTOsyOCQnyseTpeLBNB
	 UfsfuxVhApRpSQ2wwQpvRxNRNGYt8y8alWXUyKea9dJbTNhNUXZZ6+FyPYkio8T87T4b+
	 wmxn8iJkYif0eLfuVfwArBpn3Fhi9fv9yJE8Q7JqWgp5w7BRSqUnjAaPzoLTTLw7Gb+Nh
	 BDAPgno/uBlTITOJXdDlD0U+tI/QmF9WP/moBPDwSJcU/XzUsc6X8DPabbVoSeg7qEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Yf8heE88s9AXUk9J/sVvtXE6Ws/D27ztst4xhiLhzBA=;
	b=oyg0jVLor8QL19XmAvU289naqsnZTEFmZ0U3HdE4imzPdjOqym/bFlsYZvGGge1DsQ3v
	 zomyN44+CXYGcIPeFZYjM+1BqjO0NxXq1ScXhw48HQMoiDmYt+JQjvYatVU24O4bbgtyJ
	 UuiyfnIibSucYpiRQ0Pr0W4KdF947AOfa02IYgzQHZiBzYbpcj0DLktr0roRSwrOI+2Uc
	 VOHCrBZZH6Cj8Ab34aihi4g3opvqdhoKcBI54Pl5ZVtyhB4IACvE9zZgrQTxBWCMl5s29
	 5hXA/FdzsFVAOsFbJEwMaOdLwUthr3UnwCWzpsI///g6mlbe6AKMLQQ0pFBtwG6OIUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bquNSw0Q;
	arc=none smtp.remote-ip=209.85.208.72
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BAC606A330
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BAC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bquNSw0Q
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b3f6d9827eso4846966a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796140811; x=1796745611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Yf8heE88s9AXUk9J/sVvtXE6Ws/D27ztst4xhiLhzBA=;
        b=bquNSw0QUVI1z5AymmyZYxWWlhHxaaWpTQfMvsthcvrpS8J932ZR+jWmZ59LiUisFj
         unaHtoURozPzUkJNf7XtgmHxo+Vq9x/SWApbZRtscpkoPJrqZNacCaqGcccsNrAp8kBv
         kI0jjYohZ2SkmWb5EBo8XXw0E3xFow7zFVzBoAvoh6PZd7PDNJg1ou7pyScUHJ9xlbpQ
         W5AAJomD7wbewSVSbO2KFSN/umyiIPnrPmRhJjB+eO/DrUjz85s2JeBH50oSIOFllZDZ
         IyCKnx9YIZosCXlVslNWUa+uChFc8bLfHvKSv9II24r0vxFbkYbWQuG/FyOcm5fbxdXY
         +L8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140811; x=1796745611;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yf8heE88s9AXUk9J/sVvtXE6Ws/D27ztst4xhiLhzBA=;
        b=pBSR9zI9azpXxX1YM1oR01CGpNUtNoZjCsz2+t8pzpuU9TEo0gzJXwyJhcRWkhVZiu
         PVMYQQq+B+3ziuGMFdU91qeajdu3CGxeXKvq29E8D8xtXefR75bbNHiVrTi8o13cN5NG
         DVbIo7aSvlY437pY7Mjsw3BHhx4og4RVc4O7ARMCGHwDz4WdcabCsgc3p/Iyvao35zG7
         7Tw296gg6pP9kY4Glel74WBhiSNsW5zDQ8YfC7aSFJr+cR9XrS2Q1bFmKEhGNMufZBwt
         JOWSZ+Fc3idrBSuGkctZ5EajJmrmS2VeLASTynCTWnMng7YUsKHF6QaiSaXrCaaBamDh
         Ky7A==
X-Forwarded-Encrypted: i=1; AL+hErEEcwgPRvFe6c0pI6seUmDRROh5dwZ6qTUjEqx79Fj2eIiqWGj8mbdBO5B6uQutUpDgE0uSdLw2cwVgALA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+89DEd7S6jqIxaJEl5MYcYvUxSKxdiqH3RTeLvVO3wU7IE1KRF
	9QOy+2V/6brsGExFo+Smjv4NjXxozIvwxtcgsX/868XxFo2QrS4JFKKJSu2ek7Vn6qtlD0eU/Kg
	Htw==
X-Received: from edf28.prod.google.com ([2002:a05:6402:21dc:b0:6ba:7b6b:4d4b])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:c4cb:10b0:6b4:bd6d:2eef
 with SMTP id 4fb4d7f45d1cf-6ba37ac7adbmr20212848a12.0.1796140810870; Tue, 01
 Dec 2026 08:00:10 -0800 (PST)
Date: Tue, 01 Dec 2026 16:59:35 +0100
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
Message-ID: <20261201-kasan-poison-pages-v1-1-6b262a1e4c2f@google.com>
Subject: [PATCH 1/4] kasan: rename kasan_[un]poison_pages() as hooks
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

These functions are page_alloc lifecycle hooks, called exclusively from
__free_pages_prepare() and post_alloc_hook(), and are more than raw
page-poisoning primitives, as their name would suggest by analogy with
kasan_[un]poison().

Therefore, rename them to kasan_page_{alloc,free}(), matching
kasan_slab_{alloc,free}() and page_table_check_{alloc,free}(), which
clarifies their allocator-hook semantics and frees up their previous
names for upcoming page-granularity tagging helpers.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/kasan.h | 24 ++++++++++++------------
 mm/kasan/common.c     |  8 ++++----
 mm/page_alloc.c       |  6 +++---
 3 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index c1ac7971601e..d1a7bbb8c217 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -110,20 +110,20 @@ static __always_inline void kasan_unpoison_range(cons=
t void *addr, size_t size)
 		__kasan_unpoison_range(addr, size);
 }
=20
-void __kasan_poison_pages(struct page *page, unsigned int order, bool init=
);
-static __always_inline void kasan_poison_pages(struct page *page,
-						unsigned int order, bool init)
+void __kasan_page_free(struct page *page, unsigned int order, bool init);
+static __always_inline void kasan_page_free(struct page *page,
+					    unsigned int order, bool init)
 {
 	if (kasan_enabled())
-		__kasan_poison_pages(page, order, init);
+		__kasan_page_free(page, order, init);
 }
=20
-bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool in=
it);
-static __always_inline bool kasan_unpoison_pages(struct page *page,
-						 unsigned int order, bool init)
+bool __kasan_page_alloc(struct page *page, unsigned int order, bool init);
+static __always_inline bool kasan_page_alloc(struct page *page,
+					     unsigned int order, bool init)
 {
 	if (kasan_enabled())
-		return __kasan_unpoison_pages(page, order, init);
+		return __kasan_page_alloc(page, order, init);
 	return false;
 }
=20
@@ -410,10 +410,10 @@ static __always_inline bool kasan_check_byte(const vo=
id *addr)
 #else /* CONFIG_KASAN */
=20
 static inline void kasan_unpoison_range(const void *address, size_t size) =
{}
-static inline void kasan_poison_pages(struct page *page, unsigned int orde=
r,
-				      bool init) {}
-static inline bool kasan_unpoison_pages(struct page *page, unsigned int or=
der,
-					bool init)
+static inline void kasan_page_free(struct page *page, unsigned int order,
+				   bool init) {}
+static inline bool kasan_page_alloc(struct page *page, unsigned int order,
+				    bool init)
 {
 	return false;
 }
diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 0c198ad895b4..b9f58320eff1 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -150,7 +150,7 @@ static void unpoison_page_alloc(struct page *page, unsi=
gned int order,
 		page_kasan_tag_set(page + i, tag);
 }
=20
-bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool in=
it)
+bool __kasan_page_alloc(struct page *page, unsigned int order, bool init)
 {
 	if (unlikely(PageHighMem(page)))
 		return false;
@@ -163,7 +163,7 @@ bool __kasan_unpoison_pages(struct page *page, unsigned=
 int order, bool init)
 	return true;
 }
=20
-void __kasan_poison_pages(struct page *page, unsigned int order, bool init=
)
+void __kasan_page_free(struct page *page, unsigned int order, bool init)
 {
 	if (likely(!PageHighMem(page)))
 		kasan_poison(page_address(page), PAGE_SIZE << order,
@@ -343,7 +343,7 @@ void __kasan_kfree_large(void *ptr, unsigned long ip)
 {
 	check_page_allocation(ptr, ip);
=20
-	/* The object will be poisoned by kasan_poison_pages(). */
+	/* The object will be poisoned by kasan_page_free(). */
 }
=20
 static inline void unpoison_slab_object(struct kmem_cache *cache, void *ob=
ject,
@@ -469,7 +469,7 @@ void * __must_check __kasan_kmalloc_large(const void *p=
tr, size_t size,
 	if (unlikely(ptr =3D=3D NULL))
 		return NULL;
=20
-	/* The object has already been unpoisoned by kasan_unpoison_pages(). */
+	/* The object has already been unpoisoned by kasan_page_alloc(). */
 	poison_kmalloc_large_redzone(ptr, size, flags);
=20
 	/* Keep the tag that was set by alloc_pages(). */
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..24a4d8f10de9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1192,7 +1192,7 @@ static int free_tail_page_prepare(struct page *head_p=
age, struct page *page)
  * 2. The allocation was not unpoisoned due to __GFP_SKIP_KASAN, with the
  *    exception of pages unpoisoned by kasan_unpoison_vmalloc.
  * 3. The allocation was excluded from being checked due to sampling,
- *    see the call to kasan_unpoison_pages.
+ *    see the call to kasan_page_alloc.
  *
  * Poisoning pages during deferred memory init will greatly lengthen the
  * process and cause problem in large memory systems as the deferred pages
@@ -1433,7 +1433,7 @@ static __always_inline bool __free_pages_prepare(stru=
ct page *page,
 	 * page becomes unavailable via debug_pagealloc or arch_free_page.
 	 */
 	if (!skip_kasan_poison) {
-		kasan_poison_pages(page, order, init);
+		kasan_page_free(page, order, init);
=20
 		/* Memory is already initialized if KASAN did it internally. */
 		if (kasan_has_integrated_init())
@@ -1853,7 +1853,7 @@ inline void post_alloc_hook(struct page *page, unsign=
ed int order,
 		init =3D tag_clear_highpages(page, 1 << order, /* clear_pages=3D */init)=
;
=20
 	if (!should_skip_kasan_unpoison(gfp_flags) &&
-	    kasan_unpoison_pages(page, order, init)) {
+	    kasan_page_alloc(page, order, init)) {
 		/* Take note that memory was initialized by KASAN. */
 		if (kasan_has_integrated_init())
 			init =3D false;

--=20
2.56.1.839.g22a8290db9-goog

