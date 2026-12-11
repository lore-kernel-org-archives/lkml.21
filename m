Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016120;
	b=fESW3tEpQj678TnL4GILfRjcELlBHY6CvC7a1u3FG4xTySHQyQjfVUldIFTwgVykKeBk
	 NnZRLF8u5e2eZaw3lKbD7f9dBrRMqQk2PqcQmFw20Ai8iFTQQkKYSuY2Ir8Qi+eheI58X
	 mgsBIw+oofMITogz3LzDCTVEprak0/H0ip8b9WhBOHQyg+mDApO7XG55nugf0qwGl6XPj
	 nr8bBcfE2URJJk1M5qMap6JYoGgk8LzsTCOjezAzS0ZewVO+DVCYC2HjdaFw2oaMD6xox
	 LRpiImPRY18NgYhHmNhyyApll3NC1pkolsnUkoEmxGm/E4u69QmMBy1ykEHraD8PSbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Q4fkBb2mZ7PIUr0qwZVfWwxxKLnY4zbP65dk1X8KX8c=;
	b=M8NHRjv0svULwXEu/Rh2bHzJdksDz/6G8ki8/Q/BtprO73eo9YRMUIL0yLsWK4unN3f6
	 WmkVQ75Oq53FDsClgNJqCHW8yImv9QIAsZBRFHGAIE3U7ZqrHRsjCB5iZmx3Lp3bU2MQs
	 LXbk8S9ZlgkK3GrOCgNMlyXEbZo/WMnXaKZLIUEmm3eiwK55uSFNjttO8lWjiUNLoCeQs
	 coaVoqoKz3ZIHZFvlZK2Cp3FPDKTERoiS9TuwTyv4xGmY5L9pRmVOnR1TY6haynjRWbrc
	 Xt7XQYK97hIKzzAXqQFilJspnLtjm4tNeADA8ZqcLNOxh+/w74oyMYBvC8BFM+/pQyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z1ll9jOg;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC5F606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC5F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z1ll9jOg
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c514c051a65so143190466b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016119; x=1797620919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q4fkBb2mZ7PIUr0qwZVfWwxxKLnY4zbP65dk1X8KX8c=;
        b=Z1ll9jOgB6mqRSxp6Kz6ihLPVJybkIY+zwZgMQfZACYusCd/DrqUmKMUjAcHZ9IPL2
         LRYuGAx03KSGO84D38H1qTXy3bi0OHWqvOzEAtbKeUb9KUVfJVSUzfK/KR3RRoYZRpMo
         GBuwCFlEZ+Bf9+KyTFPfB7bAQLrQSmbjno5OPBEXsBBc0UddikICIxoD/mZaY98Bp9pH
         TZ0l8BDRzXoA15vPlvXxLK1pOFpUhl2EKx5XnFA4mX29+2jsp+T/51fzpMzno0nxbXdt
         e/Qax5+vRBMxoq32nGU2Vx90vNMMfbtCPxaLawWZt1M/CVJc9iAjKUKDu88MjFaDKqLz
         hpBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016119; x=1797620919;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q4fkBb2mZ7PIUr0qwZVfWwxxKLnY4zbP65dk1X8KX8c=;
        b=Up5O6ZkYoRBTKU6rIWG86N9HK5y98a492UMmu3dLXZomapeCGPEiLlGNKA+713bOol
         03aauYoG3UEO7vgWeiqQpKTtVjiTQyihyRDIJOiPXg6lBhCwNyNcE6EcBH5prMZkmRaY
         evwyzy5M21B0G9eXAOTun1bS/TgY4zfumHp6XJVNqOhe9alFmOYiNySAfr7KcuJvYYzy
         qI6WxmOK4vyL6XB/ofpJjmSDlpcG+rnRtg2Lp3wo22uWwnu6CDjET1acMs/59Md8Gfen
         S+L3iuzESz5bw9s4S+uGPW2hFIETHPvaHqswPscoJv4+hrLhSza7CkyRml36Vve7FlDk
         VCzA==
X-Forwarded-Encrypted: i=1; AL+hErG5ZpWTDIVEl50fiHUQ30ec2J6IsQaTy+CmC5wqhVYOYwtv+1K6Q+IgfylQEIriEkIc3gKprYKlcPt2unU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz5o890pIOQXXxXBNgJ7RUVPYCUpSzKK8JT//Vgvm7SmfqIQFB
	chpPbsqbJoBplspuiR4fkk+l/l/OJmqVh9aNn4uowHXYNiOCMNDOgufH/MahgVrlPN3ohMV48IA
	rHQ==
X-Received: from ejbjo18.prod.google.com ([2002:a17:906:f6d2:b0:c55:86db:ba6d])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:728f:b0:c51:df9b:8836
 with SMTP id a640c23a62f3a-c55d1131572mr237070866b.8.1797016118418; Fri, 11
 Dec 2026 11:08:38 -0800 (PST)
Date: Fri, 11 Dec 2026 20:08:21 +0100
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
Message-ID: <20261211-kasan-optim-vrealloc-v1-3-68e5ef371b1c@google.com>
Subject: [PATCH 3/4] kasan: hw_tags: optimize vrealloc() unpoison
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

On an in-place vrealloc() grow, calling __kasan_unpoison_vmalloc():

- calls unpoison_vmalloc_pages(), which walks the vmap tree to update
  new pages, but vrealloc_node_align_noprof() guarantees there are none
- poisons (redzone) granules beyond new_size, even though they were
  already poisoned during the original allocation

So just call kasan_unpoison() on the newly-allocated part directly.

Hoist the VM_ALLOC and KASAN_TAG_KERNEL checks outside of the if-else
since kasan_unpoison(), unlike __kasan_unpoison_vmalloc(), does not
contain those checks and needs to be guarded by them.

This removes the only VM_ALLOC caller that passed a non-page-aligned
start address to __kasan_unpoison_vmalloc(), which will enable a future
optimization of that function.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 44df8ca4f624..90c0ece6b482 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -373,19 +373,24 @@ void __kasan_poison_vmalloc(const void *start, unsign=
ed long size)
 	 */
 }
=20
+/*
+ * This function assumes that no new pages were added to 'vm', which align=
s with
+ * the current implementation of vrealloc_node_align_noprof(), its sole ca=
ller.
+ */
 void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
 		      unsigned long new_size)
 {
 	unsigned long old_size =3D vm->requested_size;
=20
+	if (!(vm->flags & VM_ALLOC))
+		return;
+
+	if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
+		return;
+
 	if (new_size < old_size) {
 		unsigned long poison_start, poison_end;
=20
-		if (!(vm->flags & VM_ALLOC))
-			return;
-		if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
-			return;
-
 		poison_start =3D round_up(new_size, KASAN_GRANULE_SIZE);
 		poison_end =3D min(round_up(old_size, KASAN_GRANULE_SIZE),
 				 vm->nr_pages << PAGE_SHIFT);
@@ -397,11 +402,7 @@ void __kasan_vrealloc(const void *addr, const struct v=
m_struct *vm,
 		old_size =3D round_up(old_size, KASAN_GRANULE_SIZE);
 		if (new_size <=3D old_size)
 			return;
-		__kasan_unpoison_vmalloc(addr + old_size,
-					 new_size - old_size,
-					 KASAN_VMALLOC_PROT_NORMAL |
-					 KASAN_VMALLOC_VM_ALLOC |
-					 KASAN_VMALLOC_KEEP_TAG);
+		kasan_unpoison(addr + old_size, new_size - old_size, false);
 	}
 }
=20

--=20
2.56.1.987.g2ec0ab4260-goog

