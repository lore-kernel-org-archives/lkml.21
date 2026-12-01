Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140815;
	b=ajpCg+lsRtepFzB8/KAAcQ1SsPyNDZ4VgCWV9vf9pibMfsuOJV8z+wSX8F7KBTIV200D
	 rMc+896CW1J6RaJU2KLr2Vl1+0beQYCyzaXmkQGDaB9RbW1npOszbmBcjJbQ/AMgfFU3U
	 DcLcwAqI/VWpPvaCeZFvP0x1+nX8rif8Np9xn9rLYS2SDTrZMmsZVBNK4qJGTjTOTojHH
	 wZtqqi7Zxi9rc/9cFGqgFlzbUZOi+3T6uizx+Xg2b8MnFjbsp8uL1X5ht66l/V1WbMBdA
	 iHCfMDuxAZGR2gsV5sBLhG4MmFMoahgWMvMGZ1KBv7m7snlXNanE6cVMsK95PrBv5vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1N+Y6iZq5JDoG4LGQZ1CZKXbfUTffL0lPvi++uz9WmQ=;
	b=OhS8I3UCF7r3uc5r9b/IcpreAFd1grcr0m+v1gXtk8dhgNeWC4JcvoGS2U2YP4w1gyQr
	 fDuS0iClbOapZLrE7GtH4whUtZzLWcuqs1VqRqjbq0vEH9673e2zqIjS+MnLeS/Ubtby3
	 LnVQ0RMgIORaozpgokMkm0j7z/ZCJfpOQ0Nczj9CifnHooBSxy9AeavrxzKhLmH24w9hQ
	 4kKbo/1GjxWunSjEkY3taQrskk+u+CuZW6POSlUtnZO99ucdope0mxb8HHxH6XBj7KCtk
	 1PPIyhqK49ad6w3gX+/r1AcNvaR0PBtrVrOirNO3FLxgDhF/CkzGU+7TLB1Pk3QvFZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QBoDVtzv;
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8576606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8576606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QBoDVtzv
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b897016acbso4782077a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796140813; x=1796745613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1N+Y6iZq5JDoG4LGQZ1CZKXbfUTffL0lPvi++uz9WmQ=;
        b=QBoDVtzvD6HaZwKGakLJs2k785RoxqjZIR7seRuxN1Pj+l6x2YqahoVhYl4369i0iB
         qy7iejQALp+pZ/D/YWCJlnHgtIBr5WidM2YtnpF9WWQ6YN7lED7sEcNGb14w6t1vA1MP
         vygVN+xmTiIEkaZqWO+bsBQ5yDA6y4gXHv5CM25FghKZw5l6gwGO74W2Bdad8Sto/Nqb
         4LpWu60pCeLlkWPL00mMCpyxgrBTQ5lf6/LppenakBma38gZ+4x1ySdXv4vUEImtdP+d
         esbhIgvPwIQgBe6AxRTSpdna4V2snzg9q+tQFbOPNM11+pf7mVp5Vy9huy/BwWmTlhNQ
         KvVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140813; x=1796745613;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1N+Y6iZq5JDoG4LGQZ1CZKXbfUTffL0lPvi++uz9WmQ=;
        b=IBHozU4EkKxeN7SK3OxQZMwNmRTgZWRfOX7eZZVNT7XV+0H/diqHMUVOAuZEslzwhv
         VENnHUOWayv6K9FfY61WvU+vtJigzDJNOoYNsaYFtq3gWmyFp2p9qT2qX9PgwDqtzuGk
         7lHtf7/T/tbb/L3c3gPC+WX45XPTqv4SPP4hK3kqnVRRN1dcdn69sWML+X2X7I1dKLUj
         Oyko09hvUIOuQtE0CU89EKzce8PXn1sWEnA/hXJTdF93aavH5W738CRZwVk+MwXjELvJ
         +uiuUaxgsCVcAlQJqVZ0tlLXW6HokyFPGm1zocpZMEsZBrHHGAtbsXzSeFNSarEJa95q
         NfLA==
X-Forwarded-Encrypted: i=1; AL+hErHLxIOZBKvBhYYJ+oM9Qz0UwkU1F5xXkTGiBPfJ4APCzRDUAbKo5+qZ80waqLfSnwDW5RuS1l/8q1C8blU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0byYJ1BvIkYMYmUlfFf+S+cot5vaprMqtVSfAKDOEvSOjCh61
	GBHkPRo78bdvSRI+8Z8g5E7bUVMnSLRmSHQpI/ssrBAbQJ+Sd7xGz9PX3V2cemtXnw8UgwiPPB8
	vcA==
X-Received: from ejzg6.prod.google.com ([2002:a17:906:c186:b0:c46:d0cd:9aae])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:9555:b0:c50:52b5:e17
 with SMTP id a640c23a62f3a-c513a5e1d53mr2586099466b.13.1796140813006; Tue, 01
 Dec 2026 08:00:13 -0800 (PST)
Date: Tue, 01 Dec 2026 16:59:37 +0100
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
Message-ID: <20261201-kasan-poison-pages-v1-3-6b262a1e4c2f@google.com>
Subject: [PATCH 3/4] kasan: factor out __kasan_unpoison_vmalloc redzone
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

Add a dedicated function for tagging up to the next page boundary.

Dedupe flag accesses with a more concise local 'init' variable.

This prepares for a change to __kasan_unpoison_vmalloc, to improve
both reviewability of that patch and readability of the final code.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index a848eb2f9910..8efe6b1f88a7 100644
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
@@ -316,14 +317,24 @@ static void init_vmalloc_pages(const void *start, uns=
igned long size)
 	}
 }
=20
+static void poison_redzone(const void *start, bool init)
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
 	if (!kasan_vmalloc_enabled()) {
-		if (flags & KASAN_VMALLOC_INIT)
+		if (init)
 			init_vmalloc_pages(start, size);
 		return (void *)start;
 	}
@@ -348,7 +359,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 	 * For non-VM_ALLOC allocations, page_alloc memory is tagged as usual.
 	 */
 	if (!(flags & KASAN_VMALLOC_VM_ALLOC)) {
-		WARN_ON(flags & KASAN_VMALLOC_INIT);
+		WARN_ON(init);
 		return (void *)start;
 	}
=20
@@ -357,7 +368,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 	 * The kernel doesn't tolerate having the PC register tagged.
 	 */
 	if (!(flags & KASAN_VMALLOC_PROT_NORMAL)) {
-		WARN_ON(flags & KASAN_VMALLOC_INIT);
+		WARN_ON(init);
 		return (void *)start;
 	}
=20
@@ -365,18 +376,14 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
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
+	poison_redzone(start + size, init);
=20
 	/*
 	 * Set per-page tag flags to allow accessing physical memory for the

--=20
2.56.1.839.g22a8290db9-goog

