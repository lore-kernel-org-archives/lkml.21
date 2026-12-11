Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015906;
	b=frm+NCHezIfu5C3MLFp1ek9/TsNacASCkBN6UGEUZbQ4YPuy3do+OboaXFwlqNuDW01Q
	 DZrzohjfsfaZOL5BuF/jhDNmQas1/iDAMEnbXZ6OZkwJzasvUokejsHKqaekDlRqgeGgi
	 20Kwp2j5Jtd9jckCbAhNEQSN2sEzoAJn8Rec3rgE6SkfIuFD4K3F7UaFATc3mc7OeLQJW
	 iZt0954mqVJG54lpnhkr8jiTvGdZbyZ2CYlV/Eg3nubON457hOLiPzJpP0LwGSrg4IEJP
	 4LqZQFPDgcb5hcHIk8cJmZNJmRWlnPnsl455Q8qjgGz+A5TKUO+rIpmsvIQb/ahnoNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Tbd5p6MJXDKXcAj1JnkNkZCMW6ygpeyFZK8Q/9Qh29w=;
	b=pizussuTsi7/kUWTYbkyV0ZDP9d4KO5PbzyX/feIQveUQgAbT1RBnkqynbOS1232W5tI
	 bz4HtbchS8JBdDZv0/TKWu5IZlRayoes5tWNQUPZAQVQCKiueZMJ/Wtj/TtSQgLVsZnC3
	 u+iv2o2Hq2DfGjMvqAqGLS+V5CBqFkxQnsZEicr0qy6JWkMU4stCFBM4EXdZvipnscTVr
	 uUlIBaRn8ySwWt5A6xiwIziymTik7Uhp4q8Cb7SkTtUbr2PeGbIOyp39wRJStI2EpobW5
	 hpbj3ZkHaUjmWmEWjRUmcx6AMqc5f1gDGB3LqT8vJSDQxirZqP8JLWODbtQlJQAImFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Vmb/ctml";
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7A5606A690
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E7A5606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vmb/ctml
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c540ed8974cso53990666b.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015904; x=1797620704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tbd5p6MJXDKXcAj1JnkNkZCMW6ygpeyFZK8Q/9Qh29w=;
        b=Vmb/ctmlURqB0sLWbAxZ98cHJgp57q38BzwjsODMy8c12/Bt3gTtg6eyeO4OedInN1
         J78cNjDwAlJutmLRhhjSkIK5Z1aCa/5WtJXbb2Tyg3gJKOK0orWWCOmhdC+AX8/DML96
         OwLKI0/B/IPJnosMXlkU2LocEX3mwzZ3/SpsjHcPNH9mCMutp0P2oKmrUJ8zi7/XU3ir
         X/+x94D9rbhw5eQhB+oy4LLIQkaTMk2FRk1j6TD0rHpUrBKBfpNEcO3UekZ2J+lSh8Nr
         3driKp6Dc6PiI6zbLAWinsht3PQ8cE8jZQ9tafibe73kdTW5gAWNkAGNdUnpzS4MlJ+U
         01og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015904; x=1797620704;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tbd5p6MJXDKXcAj1JnkNkZCMW6ygpeyFZK8Q/9Qh29w=;
        b=d2qy7wRTGj3wEX84C361UwcNy9QIH6+xVB0ykQwW+Qen3UT1flIQWPKny+p1z+s2+5
         pTRg4Yq232CfStequbgZPQ64lMZ2bsR057XQcz4QZrB/2R9qjUhLnZo8PTcIm3pRt/fy
         YIux1IgnXaBV1pVT01YMQk1Bkt9MrjWGV57NTZGwkxGVAeXedCCQ8JKfLaD5bdTfTcN+
         fQhwTAQjt0LsY0XfKO8nUoOhmOgAfH8mRqlk35AD+L9ojrQw+pz/kocS6un75Ko7wHXA
         nuDq8IpLq+Ow5zvYTyy3eRMzeLqeY4MOsBNWJfRPWhGMsIGfIOmpQGkPcXP0J2qgcP/O
         YRIA==
X-Forwarded-Encrypted: i=1; AL+hErFLtWrh3HTwkNw5huBI0hJ0OKPQ4Nhamap+HT8XmGXCCCjim8L3JxQJAXF2eWv9ZJMQxaJReI+NDGKBRnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mvG8Nkmd3OAXu7yRwP4OYgaEroXNGO3QHoDINs8yEFCQt/dMX
	FrA4qCowdOSBhJfUNKF7Lvv7Fu8QSlt0TyHKrTwOi83S/q0je5MwPWiuznE4ocBrlAUwEJ7f6HG
	Ysg==
X-Received: from ejcdi4.prod.google.com ([2002:a17:906:7304:b0:c52:505c:7633])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:d05:b0:c34:c5e8:1dc5
 with SMTP id a640c23a62f3a-c55d112c29amr329441466b.20.1797015904255; Fri, 11
 Dec 2026 11:05:04 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:57 +0100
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
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-5-ed7a0adbd1cd@google.com>
Subject: [PATCH 5/5] kasan: check kasan_vmalloc_enabled() in hooks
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

Harden the vmalloc hook wrappers by checking that vmalloc KASAN is
active, not just KASAN, which can have distinct states under
KASAN_HW_TAGS. Drop the now-redundant kasan_vmalloc_enabled() checks
from __kasan_unpoison_vmalloc() and __kasan_vrealloc().

This avoids out-of-line calls while introducing no functional changes as
kasan_vmalloc_enabled() is false without KASAN_VMALLOC, and otherwise
for non-HW_TAGS, is the previous kasan_enabled().

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/kasan.h | 8 ++++----
 mm/kasan/common.c     | 2 --
 mm/kasan/hw_tags.c    | 3 ---
 3 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index d0a297fe967e..942fc4dda0b3 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -625,7 +625,7 @@ static __always_inline void *kasan_unpoison_vmalloc(con=
st void *start,
 						unsigned long size,
 						kasan_vmalloc_flags_t flags)
 {
-	if (kasan_enabled())
+	if (kasan_vmalloc_enabled())
 		return __kasan_unpoison_vmalloc(start, size, flags);
 	return (void *)start;
 }
@@ -634,7 +634,7 @@ void __kasan_poison_vmalloc(const void *start, unsigned=
 long size);
 static __always_inline void kasan_poison_vmalloc(const void *start,
 						 unsigned long size)
 {
-	if (kasan_enabled())
+	if (kasan_vmalloc_enabled())
 		__kasan_poison_vmalloc(start, size);
 }
=20
@@ -644,7 +644,7 @@ static __always_inline void
 kasan_unpoison_vmap_areas(struct vm_struct **vms, int nr_vms,
 			  kasan_vmalloc_flags_t flags)
 {
-	if (kasan_enabled())
+	if (kasan_vmalloc_enabled())
 		__kasan_unpoison_vmap_areas(vms, nr_vms, flags);
 }
=20
@@ -655,7 +655,7 @@ static __always_inline void kasan_vrealloc(const void *=
addr,
 					   const struct vm_struct *vm,
 					   unsigned long new_size)
 {
-	if (kasan_enabled())
+	if (kasan_vmalloc_enabled())
 		__kasan_vrealloc(addr, vm, new_size);
 }
=20
diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 4fa5a6f439d7..b0df3a8d34ee 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -630,8 +630,6 @@ void __kasan_vrealloc(const void *addr, const struct vm=
_struct *vm,
 		if (IS_ENABLED(CONFIG_KASAN_HW_TAGS)) {
 			unsigned long poison_start, poison_end;
=20
-			if (!kasan_vmalloc_enabled())
-				return;
 			if (!(vm->flags & VM_ALLOC))
 				return;
 			if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index f6bc184bc4ae..4e1c2ff51305 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -305,9 +305,6 @@ void *__kasan_unpoison_vmalloc(const void *start, unsig=
ned long size,
 	u8 tag;
 	unsigned long redzone_start, redzone_size;
=20
-	if (!kasan_vmalloc_enabled())
-		return (void *)start;
-
 	/*
 	 * Don't tag non-VM_ALLOC mappings, as:
 	 *

--=20
2.56.1.987.g2ec0ab4260-goog

