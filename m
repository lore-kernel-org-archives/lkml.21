Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015901;
	b=M+k0DVQlCG8PXzrd9Lx/j+fIqjzyiUqjaojyL8xHOsIJZUSUtJg1GU40/3+E2h1KuJiG
	 Q6HaVhTq7Pm85B64xSFUHJ9TQDmgSGfTTxzyVOeWIvghjia1cf1DoQ3uoeJ1QtXueneX0
	 m6O2GPKKSSA86I+qag0uGEpq+IpuetXtAyTeIo+TvgOYw8EZncUyLajkWpE1vuJWvyxiK
	 7nXFd695Y0O/tlYiV5rlxvX+HaSMxkE+Rk5/q7RVqCVThUjCTX9sGiusGQiKjC3Iu6T6p
	 nBNjP89oPat6iBPWAuEZa+rk+HnAArSgAY/cRb5vcsakkWXv62RFGSQWBIvDDOdZSUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=o/hSiCqTwAummc33xopXEF4FTL6V8IEOUTXpnk0/V44=;
	b=lyg//Wbb1pNVle1JUEMyiyUz3/Vdxz0pf/ps8p7VFhzt845Yh5Ff7Cd85ydMPKJO4pOQ
	 SLdgqJalAh/8qfZkmK7uNTUi7NOWigvjdH93t5Szw0KMChPsHPHbrCwqIx8e88nroibgQ
	 eFLoVv8uyygeKHV1xDwybYqgr2wxiGhg01z0si9dLMyuCzAHepeQtflvQG4EJNX86Er8o
	 HQQlOzKws54rTM50efUVYsH+euhzZvU54L7Rc9uBjsNYoGg19PXN5yTBce6Mio8dyS9rK
	 aGg4lPMGQNzOR1uguAanT+BPV4JarFWmLOb+hLGMpeZ9AWU5Ls73HlkxTAwbPpC/K8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OJCw6rjI;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAD7606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAD7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OJCw6rjI
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c554807b1ccso112400366b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015900; x=1797620700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o/hSiCqTwAummc33xopXEF4FTL6V8IEOUTXpnk0/V44=;
        b=OJCw6rjIWqydec3oJ3cvKpPunrU/yzrQxc5tXzom0DsgecHpfMFwI0GExaTdOvyCnf
         hcQR/sffmkQ6bQ9/6V6ToODf49gwfdclU1Zai/3uTdUz17NjmiXw0Rm4x/dwW8j900hG
         o/XlcpbI9GpMjkL7/wHjGY0kVpWmYOWENNZ85Vu7ENAuk0GZCIAs59eNeYBBJdjuk8PE
         VlgcJySjnhyrEAVv+0PHXT9/QCwYk9PlApOET24YiW+zvxgrfbSAmNz+dmpJIcVnKpYy
         L2ZQhpKW/DdSxC2KtN5qf75t9aSf3Ssce9GUT6BhHd7bl2Z1vviUQHrp1+hMxOB6RgXw
         lxmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015900; x=1797620700;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/hSiCqTwAummc33xopXEF4FTL6V8IEOUTXpnk0/V44=;
        b=zpah9fryWKbSdBHg8iIapRUYUGILPURvHMjKlgnpghaCw30RBX6m7HL9dOOK0jV6Ee
         1lDmgl0zcPActJmMtFxZD2FsEXgBhZ+kARDT0FBbYr+mDhBMREJg7GsXcrBio/JG+Pr1
         D4L3jQvE1ejzyt7wQAP6/IQmm0h1Xv/LNtp3htxphiugt9V9gSHugWzAbb636MxHSVYn
         qqx4mF+yfxfttJIlWiiS9Kiduh4Zt9DRO6NqIACh6fSvtIYO1e53fCOboEbI21ce8PUj
         F23Ze3bST42uKLSpae5U+xAqJffZSpDQwNFS4OaEWloxd8+6jNZIcT6dLeB/gfU8Gu2/
         +y9g==
X-Forwarded-Encrypted: i=1; AL+hErFjVQVC2dcXaQgnI3nz/RrWAplQeLaj+SCq6wkTzL5Q5R8qyUcHco/eiCgLDJvgbo+qstFmoWmqmVn+MjA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kSV7en+X8huS5BOytriq9YqYvUlUhqq4gYw5EUpXody+lFnhE
	fG4j15270taaa3SRBlB8TRJ2Ie2JnxkT/jmyNir/oLPSh4xAowJmJF1INoCh8syHY1pYwb/lFe2
	ukQ==
X-Received: from ejcxh7.prod.google.com ([2002:a17:907:d707:b0:c51:2661:f999])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:7917:b0:c52:4ce6:5e58
 with SMTP id a640c23a62f3a-c55d120a3f6mr276005566b.38.1797015899902; Fri, 11
 Dec 2026 11:04:59 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:53 +0100
In-Reply-To: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-1-ed7a0adbd1cd@google.com>
Subject: [PATCH 1/5] kasan: make kasan_vmalloc_enabled() public
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Move it out of the private mm/kasan/kasan.h to linux/kasan-enabled.h,
enabling upcoming calls from mm/vmalloc.c and public headers.

Note the need to mimic the static key definitions in hw_tags.c; a future
change will also clean that up and unify the different paths.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/kasan-enabled.h | 19 +++++++++++++++++++
 mm/kasan/kasan.h              | 13 -------------
 2 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/include/linux/kasan-enabled.h b/include/linux/kasan-enabled.h
index 9eca967d8526..4f9e76b37bfe 100644
--- a/include/linux/kasan-enabled.h
+++ b/include/linux/kasan-enabled.h
@@ -46,4 +46,23 @@ static inline bool kasan_hw_tags_enabled(void)
 }
 #endif /* CONFIG_KASAN_HW_TAGS */
=20
+#if defined(CONFIG_KASAN_HW_TAGS)
+#if defined(CONFIG_KASAN_VMALLOC)
+DECLARE_STATIC_KEY_TRUE(kasan_flag_vmalloc);
+#else
+DECLARE_STATIC_KEY_FALSE(kasan_flag_vmalloc);
+#endif
+
+static __always_inline bool kasan_vmalloc_enabled(void)
+{
+	/* Static branch is never enabled with CONFIG_KASAN_VMALLOC disabled. */
+	return static_branch_likely(&kasan_flag_vmalloc);
+}
+#else
+static __always_inline bool kasan_vmalloc_enabled(void)
+{
+	return IS_ENABLED(CONFIG_KASAN_VMALLOC);
+}
+#endif
+
 #endif /* LINUX_KASAN_ENABLED_H */
diff --git a/mm/kasan/kasan.h b/mm/kasan/kasan.h
index 43d608899544..c6ebe8d07de8 100644
--- a/mm/kasan/kasan.h
+++ b/mm/kasan/kasan.h
@@ -32,8 +32,6 @@ static inline bool kasan_stack_collection_enabled(void)
=20
 #include "../slab.h"
=20
-DECLARE_STATIC_KEY_TRUE(kasan_flag_vmalloc);
-
 enum kasan_mode {
 	KASAN_MODE_SYNC,
 	KASAN_MODE_ASYNC,
@@ -46,12 +44,6 @@ extern unsigned long kasan_page_alloc_sample;
 extern unsigned int kasan_page_alloc_sample_order;
 DECLARE_PER_CPU(long, kasan_page_alloc_skip);
=20
-static inline bool kasan_vmalloc_enabled(void)
-{
-	/* Static branch is never enabled with CONFIG_KASAN_VMALLOC disabled. */
-	return static_branch_likely(&kasan_flag_vmalloc);
-}
-
 static inline bool kasan_async_fault_possible(void)
 {
 	return kasan_mode =3D=3D KASAN_MODE_ASYNC || kasan_mode =3D=3D KASAN_MODE=
_ASYMM;
@@ -82,11 +74,6 @@ static inline bool kasan_sample_page_alloc(unsigned int =
order)
=20
 #else /* CONFIG_KASAN_HW_TAGS */
=20
-static inline bool kasan_vmalloc_enabled(void)
-{
-	return IS_ENABLED(CONFIG_KASAN_VMALLOC);
-}
-
 static inline bool kasan_async_fault_possible(void)
 {
 	return false;

--=20
2.56.1.987.g2ec0ab4260-goog

