Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016117;
	b=gFf8DdVZTTbZLbv/6hiOapw+VTRspQgPVn+QD5lcTDJn+RcYe846cT+TmLaWYk0Uevl8
	 KyighOuAvjnZTN7V4F7mahvdnZzwKGF4KrZKx/8HBk4RKCM5+MGZmZe72Gvlv9mDyhWha
	 ZoUmwo39/Xda9lXCcCA57XVA0AQiwJJD5MGzC4OQ5qzf8hEzWUdbYj7gVZSQSHmu8kMcG
	 Qy6UClFqEuDBlyxt+WSUccN5VxWOORN1H07DIPqxNWSrGlkXmXPWpfgdcEE30NHOSBZRp
	 DtQXtjvuHfSxTYjYtYLZABn0qezh89rjdX8EQye8pcvKfPg1A5Bs+rKR00QOUFRJOSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TF4g2WOEY2dM8am9iuf9n1oyxurHiNYAKCHxp//QhmY=;
	b=ZvSW76tdB5/C/zaxCgU7oFcgb5YVNlI5LBzfDT3JbxzHzJDpNtQyuyBwLDdSXbCu4v8b
	 hELZjZL3/IWWPGZZ4K1Id1Q/WKVTW0FCNIv4j0qhyCVp8ucPWm9CXQegTbTeJbps1GdKq
	 eY4jQIgsU2ZddEok1k23gzUC0X/rX1xcMn0Fnl9+RRH+pKmq1RXDLEEqrc8XX1kUolqg9
	 4/JMjyI7sz8iKUDSnXye6v0pp4IL9VEYwCVboxNUTPgfrJ60wlRxl2ZRgnlL+Rat3c8MY
	 M9N6v8lcOXD9qy+p6+WQi8HOPxJLFgqY/UV5110h/4s7cldaiYvOkN9NcJyem1DdAMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="W/0tHYY4";
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BDF606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BDF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W/0tHYY4
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c55ca99608aso102479166b.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016116; x=1797620916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TF4g2WOEY2dM8am9iuf9n1oyxurHiNYAKCHxp//QhmY=;
        b=W/0tHYY48RYviRmnu2AxPxBl0w96hgIB74Yd6Btu8fzy40OU6ju9FTYC0K3XBuGcO8
         hQaIhQT2FkZeT7x/MzDg2OYF/ToW5poyz3Kuuv5W9N3cKl+WC4XX1p8cPO6+OvaeGdZF
         1MB7lCKwTLD68B3C+T7JQTjvwRn10274RTQYajXIRnCtpaRcKdH5THwUu6G06dLFN/Tz
         pT3nkL7SQ6i8grnDCYgjdhRS2SFb4CS9FNqlrPlF6pkTUOlV1f70QOyZ9MmSTsQcX2rC
         b28el0vaUS9siNZob5plYzAMZvBdg0YHSAFnmZyv6uqIwpP12UpdXPESoPZE2HgOQNOO
         CyOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016116; x=1797620916;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TF4g2WOEY2dM8am9iuf9n1oyxurHiNYAKCHxp//QhmY=;
        b=Th9EBo0iaMKEGFWIXAzOVtdC5LRTx6rblFNXHmbqGK7UzEHCes7xwO5IA8m0w9Uf8x
         wiUqq13v/k8Kor386tGX0017H4VkXsL67XVAnbWSXm50bBCxTB3jCzGSca6Be502pNis
         ViV+/hcH7qzXri/ErlOYtkVOt9k1ISi9t2u5ScxBdUQEfBwZ+XPEH5PVBTCwlFaxh0co
         40aFlmreMsSnTABlOjwFKgISLccLm3gEgkpaJrx3guwjiMV1gFowQ5DMFetd0bpzInHa
         VqkpI4ZAdKQkZzgYXpuEd00Xj1Dq4q/jSgzz9ZJagKxMs1RGMplAXjnMaKXasvG34Nj7
         a3hw==
X-Forwarded-Encrypted: i=1; AL+hErEHem9xraqTseVHTPa8c8BMczh3bEcChozMp/urIo62pT9rMcbFexyBt0aCt1E7b+8SAcKGYB1MFpdnHgU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pz5Wf7M84Hvn6RfEUq7rHrmLYwPszOFCVvT4zQq0B3+1XhCLd
	j8JWpF+iM0Z2xexbpDwAO9GH7OzHHfhn1OWJECELl11XOV8sskFstyhsMCorflHE9aRy+gbumck
	mUQ==
X-Received: from ejga18.prod.google.com ([2002:a17:906:2b12:b0:c4d:228d:54ad])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3d0d:b0:c55:90dd:4aae
 with SMTP id a640c23a62f3a-c55d0cd3383mr277291866b.5.1797016115601; Fri, 11
 Dec 2026 11:08:35 -0800 (PST)
Date: Fri, 11 Dec 2026 20:08:19 +0100
In-Reply-To: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-kasan-optim-vrealloc-v1-0-68e5ef371b1c@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-optim-vrealloc-v1-1-68e5ef371b1c@google.com>
Subject: [PATCH 1/4] kasan: move __kasan_vrealloc() out of common.c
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

Since the function behaves differently for HW_TAGS and as other
__kasan_*_vmalloc() are already implemented differently by shadow.c and
hw_tags.c, move it alongside those; no functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/common.c  | 41 -----------------------------------------
 mm/kasan/hw_tags.c | 30 ++++++++++++++++++++++++++++++
 mm/kasan/shadow.c  | 23 +++++++++++++++++++++++
 3 files changed, 53 insertions(+), 41 deletions(-)

diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index b0df3a8d34ee..185b5bfe4753 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -620,45 +620,4 @@ void __kasan_unpoison_vmap_areas(struct vm_struct **vm=
s, int nr_vms,
 			__kasan_unpoison_vmalloc(addr, size, flags | KASAN_VMALLOC_KEEP_TAG);
 	}
 }
-
-void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
-		      unsigned long new_size)
-{
-	unsigned long old_size =3D vm->requested_size;
-
-	if (new_size < old_size) {
-		if (IS_ENABLED(CONFIG_KASAN_HW_TAGS)) {
-			unsigned long poison_start, poison_end;
-
-			if (!(vm->flags & VM_ALLOC))
-				return;
-			if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
-				return;
-
-			poison_start =3D round_up(new_size, KASAN_GRANULE_SIZE);
-			poison_end =3D min(round_up(old_size, KASAN_GRANULE_SIZE),
-					 vm->nr_pages << PAGE_SHIFT);
-			if (poison_start < poison_end)
-				kasan_poison(addr + poison_start,
-					     poison_end - poison_start,
-					     KASAN_TAG_INVALID, false);
-			return;
-		}
-
-		kasan_poison_last_granule(addr, new_size);
-
-		new_size =3D round_up(new_size, KASAN_GRANULE_SIZE);
-		old_size =3D round_up(old_size, KASAN_GRANULE_SIZE);
-		if (new_size < old_size)
-			__kasan_poison_vmalloc(addr + new_size,
-					old_size - new_size);
-	} else if (new_size > old_size) {
-		old_size =3D round_down(old_size, KASAN_GRANULE_SIZE);
-		__kasan_unpoison_vmalloc(addr + old_size,
-					new_size - old_size,
-					KASAN_VMALLOC_PROT_NORMAL |
-					KASAN_VMALLOC_VM_ALLOC |
-					KASAN_VMALLOC_KEEP_TAG);
-	}
-}
 #endif
diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 4e1c2ff51305..4cff897ec10d 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -373,6 +373,36 @@ void __kasan_poison_vmalloc(const void *start, unsigne=
d long size)
 	 */
 }
=20
+void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
+		      unsigned long new_size)
+{
+	unsigned long old_size =3D vm->requested_size;
+
+	if (new_size < old_size) {
+		unsigned long poison_start, poison_end;
+
+		if (!(vm->flags & VM_ALLOC))
+			return;
+		if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
+			return;
+
+		poison_start =3D round_up(new_size, KASAN_GRANULE_SIZE);
+		poison_end =3D min(round_up(old_size, KASAN_GRANULE_SIZE),
+				 vm->nr_pages << PAGE_SHIFT);
+		if (poison_start < poison_end)
+			kasan_poison(addr + poison_start,
+				     poison_end - poison_start,
+				     KASAN_TAG_INVALID, false);
+	} else if (new_size > old_size) {
+		old_size =3D round_down(old_size, KASAN_GRANULE_SIZE);
+		__kasan_unpoison_vmalloc(addr + old_size,
+					 new_size - old_size,
+					 KASAN_VMALLOC_PROT_NORMAL |
+					 KASAN_VMALLOC_VM_ALLOC |
+					 KASAN_VMALLOC_KEEP_TAG);
+	}
+}
+
 #endif
=20
 void kasan_enable_hw_tags(void)
diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
index d286e0a04543..4cd3ef4a792d 100644
--- a/mm/kasan/shadow.c
+++ b/mm/kasan/shadow.c
@@ -651,6 +651,29 @@ void __kasan_poison_vmalloc(const void *start, unsigne=
d long size)
 	kasan_poison(start, size, KASAN_VMALLOC_INVALID, false);
 }
=20
+void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
+		      unsigned long new_size)
+{
+	unsigned long old_size =3D vm->requested_size;
+
+	if (new_size < old_size) {
+		kasan_poison_last_granule(addr, new_size);
+
+		new_size =3D round_up(new_size, KASAN_GRANULE_SIZE);
+		old_size =3D round_up(old_size, KASAN_GRANULE_SIZE);
+		if (new_size < old_size)
+			__kasan_poison_vmalloc(addr + new_size,
+					       old_size - new_size);
+	} else if (new_size > old_size) {
+		old_size =3D round_down(old_size, KASAN_GRANULE_SIZE);
+		__kasan_unpoison_vmalloc(addr + old_size,
+					 new_size - old_size,
+					 KASAN_VMALLOC_PROT_NORMAL |
+					 KASAN_VMALLOC_VM_ALLOC |
+					 KASAN_VMALLOC_KEEP_TAG);
+	}
+}
+
 #else /* CONFIG_KASAN_VMALLOC */
=20
 int kasan_alloc_module_shadow(void *addr, size_t size, gfp_t gfp_mask)

--=20
2.56.1.987.g2ec0ab4260-goog

