Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015905;
	b=o04lo8cM1Grx+UAClajfRZ1jakn1rEQ4XL6RJfdsAhsqQSAh+K/LfDLxZ85zZ/N/Gv6i
	 Exj44XhNi9EJ3MeLav2cFZ1ZLrnctiTYW4AUNBM8MRFUnkvJ8cbBWKcJblo/66cEfsICb
	 4A5K4YucnQGERselGUmeGjFD0OA+FACGFpLVsNOgUEDwr6oKXX2/w26jeVIsBWQd4TZmS
	 sLCun17W8oQJIMuL0wuAecKbAzjWQZZgbmxevN111YaRF1XLLVhiateIpQ7z+huLEmAGa
	 eq78bgVNSwAuUE7RrIm+PQ1OElVkdGXbg+DFmH5PDmfRCRQxdbHzuJJyegJ5HYqGofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zGI2kwXnb046oVemrq6HVPuzuMOVYnub9LoCu1MCF3s=;
	b=hV5joP8kc6O/srSxeV4/xIxKZ1AXTJ0fCqorzDsBl+ppjW6EulEKjDeV9UZ/7PTO6g84
	 GB2kz1W67A/J5x6HChCJySoAcmjJt/8SiozDnCoK+dZPnp/Yc9uk2UJ0c0of9n4lWMw4g
	 LK/aeBtWjpgnZILmsSj5YfGUoM7t4z0Zy/xc6uga+xLVsCtpBwywU36AvpslH9qhNF22a
	 7XP2yoAlei3V7bTKZEGb42v7y5ZpZeyznNKOJwaM+mo67pR0g2dhqEc293kuevRVL9Upk
	 VY7+yRIUP2JpP0rAujFNyskf2aJr7vcEvbMCaqOi5suufWiyT5DMbgbHL6q7T1NXkwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RcgHY81q;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06866606A69B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06866606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RcgHY81q
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c514c051a65so142854466b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015903; x=1797620703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zGI2kwXnb046oVemrq6HVPuzuMOVYnub9LoCu1MCF3s=;
        b=RcgHY81qzMseBXt6Rr5ydw1MGWCs5TrVKrsjruimlFhhDQ1NIJKkhbno4Dk4b980mL
         ruS3OcOzrUM+xBGKmagaMf6yfR06kgM2/PWxliyVc2VyTMrfb/S4fT8l4oO5OotlWRpN
         w+fIX+M8M6/xYOPtA6AOI7BfxF47i9MxRwE3hccMwPqXm4eLQjyQgykPR5WqKTpjwRLZ
         YcyFQ6gfll2azVFiVM4TzVY9jih8bhYtFZndb+cWER9JP48NeQSal9lo++xuir+0MDmY
         G5KU808O8V9k92MISeFvlHN6lDEUJLM5+ye079ZkFgDSfp52p1l5qz3fOzMZRPQa5qMb
         dqzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015903; x=1797620703;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGI2kwXnb046oVemrq6HVPuzuMOVYnub9LoCu1MCF3s=;
        b=H2MrToLVK4AHBfJ8SPb/az5KoQuMxtOFzwNOGLfI7qSzS6Y9VMwdsx0YrJfjZQatza
         /1Rd9RXL1KVa9UJIafxxtc3S/9CEgOAEAI/BgJo31P8D/uMZivuRaSHQhd8frlpp1Z4o
         Og6KV+SXu6WGXYa2bIKD8UvzIBxqaFzXx96SnIOq/ep205J1wICrSKz2OQyziqS2Q3f/
         W5v7CsWNoIZxdjhcs3+pIXLatbpFmwE0vdxbHyJ9LydwdNibjDKMMKPzzSjH18tCeXyY
         lGRsgm7Xqp2d1QCWNOkHJpjVzDlUKqY+6Ynu5gTe+SOmX4HWL0yR9SqdX8qjfJ8pBs2c
         9mow==
X-Forwarded-Encrypted: i=1; AL+hErHo4GRfOhxIDd7Uogu8eAdECbF9ZodW2Qo7L8phK5RGm9uyMOebg8q3LqxsdkmyVnfnb+tdX5Tv9oKbj1I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/u/iH4sCK5mrBiYMJPBSmjfeuSAdUxQwNzq4NT9jxCH0WyI+9A
	bo0FtbKlj3tN5vajhVD1F8GC1zfAJxWwLA+YmUDaBHBRZmMxGH8+b+uebXMmB94AMj/T6gwGAQj
	sMg==
X-Received: from ejrp18.prod.google.com ([2002:a17:906:6a92:b0:c51:9af7:3169])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1b21:b0:c55:6e5d:5972
 with SMTP id a640c23a62f3a-c55d154ce00mr236271366b.44.1797015903156; Fri, 11
 Dec 2026 11:05:03 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:56 +0100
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
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-4-ed7a0adbd1cd@google.com>
Subject: [PATCH 4/5] kasan: reflect KASAN in kasan_vmalloc_enabled()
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

Make kasan_vmalloc_enabled() imply kasan_enabled(), which simplifies
both callers and the implementation. In particular, it removes the
complicated handling of the static key across build configs.

The invariant remains: kasan_vmalloc_enabled() is only true if built
with CONFIG_KASAN_VMALLOC and kasan_enabled(), and, under KASAN_HW_TAGS,
when kasan.vmalloc !=3D off, but from simpler code; no functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/kasan-enabled.h | 13 ++++++-------
 mm/kasan/hw_tags.c            | 24 +++++++++---------------
 mm/vmalloc.c                  |  3 ---
 3 files changed, 15 insertions(+), 25 deletions(-)

diff --git a/include/linux/kasan-enabled.h b/include/linux/kasan-enabled.h
index 4f9e76b37bfe..be306f081efa 100644
--- a/include/linux/kasan-enabled.h
+++ b/include/linux/kasan-enabled.h
@@ -46,22 +46,21 @@ static inline bool kasan_hw_tags_enabled(void)
 }
 #endif /* CONFIG_KASAN_HW_TAGS */
=20
-#if defined(CONFIG_KASAN_HW_TAGS)
-#if defined(CONFIG_KASAN_VMALLOC)
-DECLARE_STATIC_KEY_TRUE(kasan_flag_vmalloc);
-#else
+#if defined(CONFIG_KASAN_VMALLOC) && defined(CONFIG_KASAN_HW_TAGS)
 DECLARE_STATIC_KEY_FALSE(kasan_flag_vmalloc);
-#endif
=20
 static __always_inline bool kasan_vmalloc_enabled(void)
 {
-	/* Static branch is never enabled with CONFIG_KASAN_VMALLOC disabled. */
+	/*
+	 * As kasan_init_hw_tags() calls kasan_enable() first, before enabling
+	 * this static branch, the following implies kasan_enabled().
+	 */
 	return static_branch_likely(&kasan_flag_vmalloc);
 }
 #else
 static __always_inline bool kasan_vmalloc_enabled(void)
 {
-	return IS_ENABLED(CONFIG_KASAN_VMALLOC);
+	return IS_ENABLED(CONFIG_KASAN_VMALLOC) && kasan_enabled();
 }
 #endif
=20
diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 4e647ded035a..f6bc184bc4ae 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -54,11 +54,9 @@ EXPORT_SYMBOL_GPL(kasan_mode);
=20
 /* Whether to enable vmalloc tagging. */
 #ifdef CONFIG_KASAN_VMALLOC
-DEFINE_STATIC_KEY_TRUE(kasan_flag_vmalloc);
-#else
 DEFINE_STATIC_KEY_FALSE(kasan_flag_vmalloc);
-#endif
 EXPORT_SYMBOL_GPL(kasan_flag_vmalloc);
+#endif
=20
 /* Whether to check write accesses only. */
 static bool kasan_flag_write_only;
@@ -258,22 +256,18 @@ void __init kasan_init_hw_tags(void)
 		break;
 	}
=20
-	switch (kasan_arg_vmalloc) {
-	case KASAN_ARG_VMALLOC_DEFAULT:
-		/* Default is specified by kasan_flag_vmalloc definition. */
-		break;
-	case KASAN_ARG_VMALLOC_OFF:
-		static_branch_disable(&kasan_flag_vmalloc);
-		break;
-	case KASAN_ARG_VMALLOC_ON:
-		static_branch_enable(&kasan_flag_vmalloc);
-		break;
-	}
-
 	kasan_init_tags();
=20
 	/* KASAN is now initialized, enable it. */
 	kasan_enable();
+#ifdef CONFIG_KASAN_VMALLOC
+	/*
+	 * Enable the branch right after kasan_enable(), so that kasan_enabled()
+	 * is always implied by kasan_vmalloc_enabled(), with no extra check.
+	 */
+	if (kasan_arg_vmalloc !=3D KASAN_ARG_VMALLOC_OFF)
+		static_branch_enable(&kasan_flag_vmalloc);
+#endif
=20
 	pr_info("KernelAddressSanitizer initialized (hw-tags, mode=3D%s, vmalloc=
=3D%s, stacktrace=3D%s, write_only=3D%s)\n",
 		kasan_mode_info(),
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index e2df276660d4..b902ac616745 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4198,9 +4198,6 @@ static gfp_t vmalloc_fix_flags(gfp_t flags)
=20
 static inline bool should_skip_vmalloc_kasan(gfp_t flags)
 {
-	if (!kasan_enabled())
-		return true;
-
 	if (!kasan_vmalloc_enabled())
 		return true;
=20

--=20
2.56.1.987.g2ec0ab4260-goog

