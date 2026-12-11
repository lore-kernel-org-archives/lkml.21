Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015737;
	b=SKCqgE+S3LRmnSIQrdUSD+oDjlprdLm0OqqDF7erbfEO/wY3qUlOI7a138bQZQ+CLTJn
	 5f+Ek68kkt+uU7ck2F3fP7ipeZV1IyfPnfdoewqyeL19xQtVSMHgB33dWdL4TUx+pjs07
	 F0V+6ezHhh0VEgGllbB0A/qQb91XphLmg6ZZhmiGB5eKYYB0mTuUFCiWHpy7Qahucf/Y6
	 FwCrNgeMUl2bJaBsIehglz/NE2V0ffci5TNHFbfFC9Xzk5eXLJ4VqSg1lQCGMawCGaiII
	 K3HC1nnpmyJz+xkk7HxydEg3LcENEWsZI1A1enzUdyXgqWeCX5By9S6Hh/fEcZtSSmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1eTCFtqP9ik8aw3pqndk2M3GB8XZQLXmZU9QOJqtNJQ=;
	b=VhXOtzylGljW0yw+Oa+2+/CPG0Rp3510ebPaiZFtXUczcxWiD4dRYceRNIA6aL+q+pXI
	 Jqd2VfQ0MgZ+oEREu6T/dmXQvu0RY2+KTX7On5XR7ZnaXsopwXxqgsqG8PVk1WX//x+J+
	 7K9tZB0aTHWawWj7scBdKV7fqg24dSwNdDdLlNB/PLXUHhRyKkBLI24e0pSb4dtP3ImC4
	 3u52Dr88keCsfmxVokHW103/U4yqYqybSwnqmKg1EllB8TfdPxFkcdiRg0kStSp7yIIu1
	 GE8nG7cuKGknV8bnmPfruMZbboMr7FCiCB1jtzBJon1gHhKqobOo6H9wU68DKEHrBSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Kqz4j3I/";
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73005606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73005606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kqz4j3I/
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c554260764aso111361166b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015736; x=1797620536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1eTCFtqP9ik8aw3pqndk2M3GB8XZQLXmZU9QOJqtNJQ=;
        b=Kqz4j3I/WdAhfWBfEidE2/CU5CwafjBRnuMoXFVYRCTsmAVHzrHgTwf2wtFKi+Zkte
         HbkdhBH8C+eeGA1hP9utC9oC0u8xIUyO3MPfB70KikzXY9aflduWEhXPjtgBUJCDgMYz
         KnoiIAX8BBnGOUvhtcYGX1xSeB5UzaESsOZ5K2quadvEB+fJLN7WjSHWkQoI5wtMsos1
         Sh5Wi8u4qBBkOWpLjiMc7d0egos3nah2Aa90AgBcrFFZVuh1zzRdaQ0KHcL0gYPq/K4m
         T+FDTyX3xMkqcNMVIxO8I+qKOKQjZV9mst7iOUetASD+I1A+SFQnL99VCKneL1oYyDal
         UQ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015736; x=1797620536;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1eTCFtqP9ik8aw3pqndk2M3GB8XZQLXmZU9QOJqtNJQ=;
        b=QnD+h4MSa3cF/UiS2R6A/A4sUn2kCGT0rzar7iqCRbSCHbcfF3jEH99sSVuGYJkboI
         0cMqPz9/YYrB/EVco8NelszlhSQnmaBSuKN/Y0UXpWq993P8KT+MAwJNqxF3ZAKX1sba
         J24z8L8G3d5wZjDyEDl2Sf7Zj1F2RyejFN5bJ0qUH3/ecfNFNPZhfNVJg2KBUT3vPG0m
         KAEgNWPemi9C5hKUhYUBQNGKKm0JrOgjOFQPgz1jwDaYNDFhb5tCOclLWWGmidafo9GY
         Ej68lwUApntQu//hxZsgWRxD6Xu8dock4uvjOsHBYA93Hz/3N1cb/wl2P33+cDN1kMrb
         PnaQ==
X-Forwarded-Encrypted: i=1; AL+hErG6+0Bj+n/apK5YiEA8TJ2gofK99im48Yss9eYPclUbdfv+CLo6W7sLOIv3BcuHtrJ3Ff0P9ZPoVWPFekE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIf3dysn45ZWpIKv1eko75UpDihC737u1EuhS9fa80/P29iqzG
	/UeSHly54k2Cat5DLAl3DduQ5WEI5hV40i+OV/UIqdMkmiYaeI4GNuGlI7Lm43kxjx+zvc2J5Bb
	LpA==
X-Received: from ejbqt4.prod.google.com ([2002:a17:906:ece4:b0:c33:12e4:e7d0])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:c02:b0:c46:2987:2169
 with SMTP id a640c23a62f3a-c55d114761fmr284157266b.24.1797015735473; Fri, 11
 Dec 2026 11:02:15 -0800 (PST)
Date: Fri, 11 Dec 2026 20:01:42 +0100
In-Reply-To: <20261211-kasan-fix-vrealloc-v1-0-609635090743@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-kasan-fix-vrealloc-v1-0-609635090743@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-vrealloc-v1-1-609635090743@google.com>
Subject: [PATCH 1/2] kasan: pass struct vm_struct to kasan_vrealloc()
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

Prepare for CONFIG_KASAN_HW_TAGS poisoning shrunk vrealloc() regions by
giving __kasan_vrealloc() access to vm->nr_pages and vm->flags; no
functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/kasan.h | 16 ++++++++--------
 mm/kasan/common.c     |  6 ++++--
 mm/vmalloc.c          |  4 ++--
 3 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index c1ac7971601e..d0a297fe967e 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -648,15 +648,15 @@ kasan_unpoison_vmap_areas(struct vm_struct **vms, int=
 nr_vms,
 		__kasan_unpoison_vmap_areas(vms, nr_vms, flags);
 }
=20
-void __kasan_vrealloc(const void *start, unsigned long old_size,
-		unsigned long new_size);
+void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
+		      unsigned long new_size);
=20
-static __always_inline void kasan_vrealloc(const void *start,
-					unsigned long old_size,
-					unsigned long new_size)
+static __always_inline void kasan_vrealloc(const void *addr,
+					   const struct vm_struct *vm,
+					   unsigned long new_size)
 {
 	if (kasan_enabled())
-		__kasan_vrealloc(start, old_size, new_size);
+		__kasan_vrealloc(addr, vm, new_size);
 }
=20
 #else /* CONFIG_KASAN_VMALLOC */
@@ -688,8 +688,8 @@ kasan_unpoison_vmap_areas(struct vm_struct **vms, int n=
r_vms,
 			  kasan_vmalloc_flags_t flags)
 { }
=20
-static inline void kasan_vrealloc(const void *start, unsigned long old_siz=
e,
-				unsigned long new_size) { }
+static inline void kasan_vrealloc(const void *addr, const struct vm_struct=
 *vm,
+				  unsigned long new_size) { }
=20
 #endif /* CONFIG_KASAN_VMALLOC */
=20
diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 4187606a88cf..9b56bb69d0a8 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -621,9 +621,11 @@ void __kasan_unpoison_vmap_areas(struct vm_struct **vm=
s, int nr_vms,
 	}
 }
=20
-void __kasan_vrealloc(const void *addr, unsigned long old_size,
-		unsigned long new_size)
+void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
+		      unsigned long new_size)
 {
+	unsigned long old_size =3D vm->requested_size;
+
 	if (new_size < old_size) {
 		kasan_poison_last_granule(addr, new_size);
=20
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index aeb1cd4a5385..d4bac018571f 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4644,8 +4644,8 @@ void *vrealloc_node_align_noprof(const void *p, size_=
t size, unsigned long align
=20
 			vm_area_free_pages(vm, new_nr_pages, old_nr_pages);
 		}
+		kasan_vrealloc(p, vm, size);
 		vm->requested_size =3D size;
-		kasan_vrealloc(p, old_size, size);
 		return (void *)p;
 	}
=20
@@ -4658,8 +4658,8 @@ void *vrealloc_node_align_noprof(const void *p, size_=
t size, unsigned long align
 		 * already been zeroed at initial allocation time or during
 		 * realloc shrink time.
 		 */
+		kasan_vrealloc(p, vm, size);
 		vm->requested_size =3D size;
-		kasan_vrealloc(p, old_size, size);
 		return (void *)p;
 	}
=20

--=20
2.56.1.987.g2ec0ab4260-goog

