Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015738;
	b=gLIjRTMl9F+BX40TBQUOjP7141eEnqiK8MjNMoUE8Xkmg0HiTOswX6MoyWY0GOFM+q/S
	 vsbbkr3IPaf6h9b1kD5PYlZFwBBVyLOcXF2Tv34x6AT+HBa45jfIe/m82eOWVD8elvtBa
	 cyYPxv+QKXXxmzqdJOvWi+U97LDsotMscyEBiSieHr3lF0fNQpaFRsccC7zQ9qYx5svAW
	 JgqaRjwCqC7nHa61UMAfmqKudC9DdS+IyfH7Q5rF9soIvLtcG96GB/BDMFlKZ3FcxHFMt
	 Ga7BBpTGoHZogpbCLV4vm4SvuD/0ub4xPw9yFdsygnQj1yD2Emrg2YjWw49A2xt6Rlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FcIH753BDM8TDFRHC9Z0vy4IvikGCTPgC4u5kYTeyE0=;
	b=OIYADTjToIZcA3kUmqyK9/k6PJas4KZHDzQJZEj4NdcV02js4FnemaTnjbtS9s4jIRBC
	 AY1ny8/jjaNYVWAKui/oazn3eblrHfYkpPQIIl19u701gWECMngqwsZyK42qPTgtpBj5n
	 7kxbn6aWaoC/QUCETBrpHHfuNttAYLO24b+RiydiZWKu0tepetAoioO3ZFANotG89D3Xw
	 okcUJAQucofN2VWfvJuUWrOl1xEvk+o/HRXkZkrf6OiLNg7C6uZYZ3AkSJLsGNMGb+y2j
	 e/D5cx4SWMSkhN3yfsN2nGjbdxXr7TvOU8mAlMhrlB0wIaNQOWDDq66ZCu0wgR2KqbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LtQZx0X7;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E80606A684
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E80606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LtQZx0X7
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5269b18f50so113331166b.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015737; x=1797620537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FcIH753BDM8TDFRHC9Z0vy4IvikGCTPgC4u5kYTeyE0=;
        b=LtQZx0X7+2Gs+rCCHR5mUOVPtmsXR/KyC4LE2vOYlAt5rRH6A/niqvXcRgucAR7Zkz
         5UUc1x34/G3fQsR/nBUNaXrFgIYUO+5X41gkhjcVqJhwLsRcTjndVBd0DipL12Q/FVIY
         lmMqOCbVIN4zJUDX/ef4EDH5rGw9EAABBT3iX+qe5KH3KY4fI/Y4i8CN1agaKg/DMgBQ
         rlbmNHHAfzb9L5UXJYSa9NpXf3so/KDltiRm/EHDVeZDl7UqCVq4MHIcHV3aktQm1tQh
         hr7J9IEz/zpA/H0ewsogvqWAxq6zAzWvqTEDuOLP9RscY2qYSY/bJRBIswA0lcXS7Qdh
         J2nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015737; x=1797620537;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FcIH753BDM8TDFRHC9Z0vy4IvikGCTPgC4u5kYTeyE0=;
        b=gq56AdjhUJ2YTief3nFwvy2bJjiLeJcMGPPGKs0kgxx49m1MEgvm8b+aGs1OXgzSNW
         BjzsCC2Ull6AezNCK3gMcwX7Jt8rdynj7EACuyplu14hfqf+mnmxVAScv3N7wz3lhZjd
         yCxj2qr5eJwKGyXYsWsx+6zY0VGdUu2vkp2seqHsFW/d7vCieG9P7pQFghgST01Zl08f
         m8t1tTqf648kRBtRs/ieLhvZ1Oro1jCSZmJh4AP2MHpTnSl0MFUOdMRLxxotrCrc2KU1
         Fs1xvbx0OkktB9ZNraXz3qEPNdGfoiyDDnbZSLHZneB08q3VK0whk4Si0A18S3j+8pjl
         eljQ==
X-Forwarded-Encrypted: i=1; AL+hErE/eSZFv6jPKS6J1M0GiT8/KxBRNQuphq07WePAzGQe3RIusD48OB8HWGcsSXsrvjw0Q1mTzmuxlz0sJaw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+F9zFJ7GnSc2IvhhSDq6Ce2RfZmfFr1Cnmo61AIK4gl4+d2ydv
	O3qQy97KKB7FOmFa2N2rT0ZFNMiY/LU5TwXNZavSd38hQVvgISvy4pYF7HA6y2FrIVAMQIy0Ry9
	yXQ==
X-Received: from ejpg1.prod.google.com ([2002:a17:906:7c41:b0:c55:9076:da8a])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:7281:b0:c52:5d38:c205
 with SMTP id a640c23a62f3a-c55d11ff86dmr313341166b.35.1797015736544; Fri, 11
 Dec 2026 11:02:16 -0800 (PST)
Date: Fri, 11 Dec 2026 20:01:43 +0100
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
Message-ID: <20261211-kasan-fix-vrealloc-v1-2-609635090743@google.com>
Subject: [PATCH 2/2] kasan: hw_tags: fix shrunk vrealloc() poisoning
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

When vrealloc() shrinks an allocation, __kasan_vrealloc() poisons the
freed tail with __kasan_poison_vmalloc(). Since that is an empty stub
under HW_TAGS, the tail doesn't actually get poisoned. This misses OOBs
and causes the vmalloc_oob KUnit test to fail on shrunk buffers.

Since page_alloc poisons the backing physical pages once they are
unmapped from the vmalloc area (which is why __kasan_poison_vmalloc() is
empty), __kasan_vrealloc() only needs to re-poison the uppermost
remaining page, hence rounding poison_end.

Therefore, under HW_TAGS and vmalloc KASAN, use kasan_poison() on the
still-mapped shrunk granules directly in __kasan_vrealloc(), when the
allocation actually carries a vmalloc tag.

Fixes: d699440f58ce ("mm: fix vrealloc()'s KASAN poisoning logic")
Fixes: 9b47d4eea3f7 ("mm/kasan: fix KASAN poisoning in vrealloc()")
Cc: stable@vger.kernel.org
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/common.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 9b56bb69d0a8..4fa5a6f439d7 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -627,6 +627,26 @@ void __kasan_vrealloc(const void *addr, const struct v=
m_struct *vm,
 	unsigned long old_size =3D vm->requested_size;
=20
 	if (new_size < old_size) {
+		if (IS_ENABLED(CONFIG_KASAN_HW_TAGS)) {
+			unsigned long poison_start, poison_end;
+
+			if (!kasan_vmalloc_enabled())
+				return;
+			if (!(vm->flags & VM_ALLOC))
+				return;
+			if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
+				return;
+
+			poison_start =3D round_up(new_size, KASAN_GRANULE_SIZE);
+			poison_end =3D min(round_up(old_size, KASAN_GRANULE_SIZE),
+					 vm->nr_pages << PAGE_SHIFT);
+			if (poison_start < poison_end)
+				kasan_poison(addr + poison_start,
+					     poison_end - poison_start,
+					     KASAN_TAG_INVALID, false);
+			return;
+		}
+
 		kasan_poison_last_granule(addr, new_size);
=20
 		new_size =3D round_up(new_size, KASAN_GRANULE_SIZE);

--=20
2.56.1.987.g2ec0ab4260-goog

