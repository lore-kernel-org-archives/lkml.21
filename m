Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016487;
	b=fQRtQ3R4gQJWva83wJh3hxs4Q5x41KhPVxhGzCYQpY2iu3RQKLhOSBhubtebz94QeNAn
	 sYkX8AbyXdscQA/cSEjMs2xk+MBFcCf4Eu+3qPwVJyN/XfLNdFidap8C6xFOfbNlnq8h4
	 hUEGw538kGfoIJHGJ1mNxYcoP45/tIy6LxkCgOaeaVSBlsqeUB9J2B/BCxIfaJ84FYvzm
	 NlDuO6P5HElgou0tprRjk251v/WHvy+X+Y1tWnL0EX6QNILcOAtNIol/1a8sZv9Czces5
	 QdHRfa9HOh7eWJm/ZHAWgKQiMtj44M1+SCBZi/YzvLPwExs1/g30SCM2BF5X58zd3EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aCCYRvYkzPDq0FBKnF5nQ+FmbeWL7EqA0WRzQWdJPwM=;
	b=nsmO020Ow4jV0NqAHf9YZgZebzSAsHYiU+vuTRTIjGP7EHHVcGXZAmz/Gg1BRIUt1rqp
	 aAKP6aJGuYdKbhsWNWnphHgFKAUDy9PlcC8hwGxLHzhtPGI2iC7LzQxH8ikTgdyP6CqTA
	 HteLOL+lVavzpBWLyuuBglPk0HrzjMmFSn6kpGnUuSRaj7rHXSWKS6/qhd7JqxYIsYOCx
	 dD0zzQSkjDgpWPdrpVZ6LH9d7qGsyRW3UUjiGJvFs5SLl5y1xqH1kv2hLVSUKS2R61Yhc
	 OC9jRlVEVCmwK+OWH2r3WdF8+RKgmnQFxnqQyeHeZx8W36XjCcq9tkehFn9qVZeTMzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F+5MIkLr;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEC3606A692
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAEC3606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F+5MIkLr
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-490c1867460so660033f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016485; x=1797621285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aCCYRvYkzPDq0FBKnF5nQ+FmbeWL7EqA0WRzQWdJPwM=;
        b=F+5MIkLrVOGew26MtodrSUpjvj0KM/yDaEIZ1QIqzzuXvDvGqRhjVMKtUFOuyvp/TU
         1rH2oMqtW2tActINPx6LJL/EELH7Cwq7R06g2Ar6AK7xhEO8c8sv5PlywaxdT1uaOOlg
         CX0bLuAqU8DfHygLsreLLse30LXnm3c1edK6UNYK/0dQZGeMGQoZtMdXUmC1GbRR0kSZ
         dwedYjFhqbB2HJmtRCZwIq76+mhz6lOaBowq6cd/L2EA2ATHLegg/c7qWF4iTKGkN3Hc
         lE8k2ybAv1Ap+V3sOsnxqW2BJd9qshZ3LAJKVUouei7pxBK1IESDfMbkPxZaHbOXbQWH
         pklA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016485; x=1797621285;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aCCYRvYkzPDq0FBKnF5nQ+FmbeWL7EqA0WRzQWdJPwM=;
        b=qZ6Gmh1muA36w59lry7vbmEPrvlNjWzZDO1gIdyv8YdJvDnl+Rv7eaNKZdsM5M0bY4
         qO+Z0OQ4IcaKjNC/GykhABklhVgZpL3z1VEWV1K4YwdbnBWeMSOjgRKcY0CMRrPDfNem
         o+q2wIv1qL7C2FWEK28Rhq89dlebHXqOcaUaFiIgzF5D5+q96iEenqeNDUhHgvQvSuRD
         jkUGmsnvZw1i7ggSP8S40OzOXhffeitADN0c7gUiSR8g89oFOHZiuRFLI32aV0cI8hU9
         A9cZ0dc9oTAJK2qMbkG4HohaMbdqCdirfAdIzlA/j5OIWblgAc6kX+Ap0wYAgHGggdkD
         8/0Q==
X-Forwarded-Encrypted: i=1; AL+hErGHqgT+dVcY1gEKwbuQE5tvPUXpHxwUx6VaepaZIKtIItzuCXO2IzSyE4uxgCsAqSHRUraLU6FpPYxRVQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/2xb0kffjmQ5W8c051Is3hDPaYJovMAPTJBXbVLnQFZq1vojd
	ctiJPPve0yfCjCwxfsB+yjC6Gbmytf9P7cW1hgh+n85zl9UJFsg7qlO+TUbPZ7CumNw4UM0qfPz
	SWw==
X-Received: from wrrn10.prod.google.com ([2002:adf:fe0a:0:b0:4ac:76d6:ff4f])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6000:1841:b0:4b3:e605:15d6
 with SMTP id ffacd0b85a97d-4e340949765mr6942194f8f.55.1797016485088; Fri, 11
 Dec 2026 11:14:45 -0800 (PST)
Date: Fri, 11 Dec 2026 20:14:21 +0100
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
Message-ID: <20261211-kasan-poison-pages-v2-3-8f41913b6705@google.com>
Subject: [PATCH v2 3/4] kasan: factor out __kasan_unpoison_vmalloc redzone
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

Add a dedicated function for tagging up to the next page boundary.

Dedupe flag accesses with a more concise local 'init' variable.

This prepares for a change to __kasan_unpoison_vmalloc, to improve
both reviewability of that patch and readability of the final code.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 93d1959b0f19..4dfbcf7c6937 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -9,6 +9,7 @@
 #define pr_fmt(fmt) "kasan: " fmt
=20
 #include <kunit/visibility.h>
+#include <linux/align.h>
 #include <linux/init.h>
 #include <linux/kasan.h>
 #include <linux/kernel.h>
@@ -299,11 +300,21 @@ static void unpoison_vmalloc_pages(const void *addr, =
u8 tag)
 	}
 }
=20
+static void poison_page_redzone(const void *start, bool init)
+{
+	size_t size;
+
+	start =3D PTR_ALIGN(start, KASAN_GRANULE_SIZE);
+	size =3D (size_t)(PTR_ALIGN(start, PAGE_SIZE) - start);
+
+	kasan_poison(start, size, KASAN_TAG_INVALID, init);
+}
+
 void *__kasan_unpoison_vmalloc(const void *start, unsigned long size,
 				kasan_vmalloc_flags_t flags)
 {
+	bool init =3D flags & KASAN_VMALLOC_INIT;
 	u8 tag;
-	unsigned long redzone_start, redzone_size;
=20
 	/*
 	 * Don't tag non-VM_ALLOC mappings, as:
@@ -325,7 +336,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 	 * For non-VM_ALLOC allocations, page_alloc memory is tagged as usual.
 	 */
 	if (!(flags & KASAN_VMALLOC_VM_ALLOC)) {
-		WARN_ON(flags & KASAN_VMALLOC_INIT);
+		WARN_ON(init);
 		return (void *)start;
 	}
=20
@@ -334,7 +345,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 	 * The kernel doesn't tolerate having the PC register tagged.
 	 */
 	if (!(flags & KASAN_VMALLOC_PROT_NORMAL)) {
-		WARN_ON(flags & KASAN_VMALLOC_INIT);
+		WARN_ON(init);
 		return (void *)start;
 	}
=20
@@ -342,18 +353,14 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
 	start =3D set_tag(start, tag);
=20
 	/* Unpoison and initialize memory up to size. */
-	kasan_unpoison(start, size, flags & KASAN_VMALLOC_INIT);
+	kasan_unpoison(start, size, init);
=20
 	/*
 	 * Explicitly poison and initialize the in-page vmalloc() redzone.
 	 * Unlike software KASAN modes, hardware tag-based KASAN doesn't
 	 * unpoison memory when populating shadow for vmalloc() space.
 	 */
-	redzone_start =3D round_up((unsigned long)start + size,
-				 KASAN_GRANULE_SIZE);
-	redzone_size =3D round_up(redzone_start, PAGE_SIZE) - redzone_start;
-	kasan_poison((void *)redzone_start, redzone_size, KASAN_TAG_INVALID,
-		     flags & KASAN_VMALLOC_INIT);
+	poison_page_redzone(start + size, init);
=20
 	/*
 	 * Set per-page tag flags to allow accessing physical memory for the

--=20
2.56.1.987.g2ec0ab4260-goog

