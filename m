Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016122;
	b=IW0SNpO3C3PslLfOuLqW1jZBxMUPf8hY9WjNo7B8AFeRgwGZcIARZeGwVE7o4dGaF7um
	 WOu7Ce4/YMwtCMRWgRPNGaKQAvS8XVcn3HaKaS+cSHe5UUtN/b2RUT3RyIUrbE2tZkKVj
	 +qrEU7LPPlqHvO+/42SUat0pIMBLsl1RgvgvrWOq2B23FU81x7j+Gy8xJ4XWgsEzN9GWD
	 r4P4hbdXONbLpR6+4xhWLyDg1pJb5xZLTpBDwYFGgfGwv3iVJj37SPTZ07CwsUFj7VcRY
	 itRPT67a1kqIOqgA1GWaBqAw4qIZUV28TIEo1SxSdtCZR42NRQfyyAEHmVtnPbEQU7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gT+3GAHEWt3UI9VPmmYSqY5Y54wURIdgziYLKl8tqbk=;
	b=5c+XYGqG7VffzQV9m0/iYvasShvekuvn472t5tglGO9dUuXjyIOCvdII0m+6l1Ayx2Aj
	 PArUKXh6OpDZZV/rFv+m/+b1p7eb7yfL9Lb1WxpD0dEMZgYVGEkCt7ZNBu/5Oq87BhbBo
	 orzxiUDIohq6H6liENGg23dzw2rxxspc20sUYlZpMiKVI7/XcfbklLIFWqdkaDmhoCVKN
	 hf8Qmwj3uCn2VISR7JXnu8TwV/CFii+S58UxOJ9rcSCfeHkOa0byfswO+bYO53WPpsWUB
	 taq+oRceRtOjELnAO2q/K0AyBgYAqJl51BlCpOQWzjhBR0QdGCnA2OBnsWViOu3aseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m3PLxuTl;
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239BF606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239BF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m3PLxuTl
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bd7b85773fso1341550a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016120; x=1797620920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gT+3GAHEWt3UI9VPmmYSqY5Y54wURIdgziYLKl8tqbk=;
        b=m3PLxuTlG0EaFZ3mDbmRECm8PeM8yC+4PSWeDzYImGR76rr0KVHQX4xz6m04yXoqno
         YFWmm+Gs3L9iao3fR9OzSXG6C1hALGPGz59SpsTCbP4yaG2Tw1QZ9x6bZL37nesAqrvx
         sEssLQ2pvjfXQY2CwYnj5eo85Pf0tzzCoBwXaHu3/FGq70uek/p301uTpiIR3vroxdlg
         ngNNqGIctNlUsKAYr9xQw3zDAn/M8Uo+dtje3vLaNjUifRuK8pGNbO/cBcpDh4Ba9i+q
         g6JV7jqMfCNwhfrYe7LnfunRYPRQFTyLDgHAPn4IceHkzIGMkfum/AE88kPSd2uA8d4Z
         puqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016120; x=1797620920;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gT+3GAHEWt3UI9VPmmYSqY5Y54wURIdgziYLKl8tqbk=;
        b=H4eGjk9WfvjP5K4ts00g9Se8b5m2U60uvdbOocQZ3bd0IdWx54KiFzfgj+8yGeR8sr
         CRjzA4bWAVrFszK4j0S8a5JJc6x+hgb+0oPJwWew4wEUzi6oN5WO0hwsx6eHPmMLCUbN
         x1Ha84ff8WsHgoIMSWleSV4/qlmPYJyod7KWy3Q6sEdN8e35C6DcuDTD5kE3LCJIYS6k
         kPOxvTa3MsxjNCrCXwwKs2YT3df7LeTghW7Vtu8iVqBySvzs+dUpBOIEaOdjDwGxFiG+
         Nv7/I1VcotzW0ddhW/eXdpQPJ1dJW3/sHBd/927Up3TCcFZku5VGogg89tw5GHs/XhE6
         AAXg==
X-Forwarded-Encrypted: i=1; AL+hErHxUbVjS/wEygSFOyIbHHcglnBJfJT76TCJX68e+0hT43yLjtwfjElYxwjEoOXnA5xpENfo3hLOh0SZvVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmxodnjEcBMTFSGSFwOEMkipj8zL2JXtU3OtJyLM0OAFK+b9xf
	Jy066q86BTuErnT8cCjx9QeGH5kACsNPUrJQp+NA5DUkt8aoYQU0SZiQgbTwtVHJ7Zm+gDOkE/D
	Y9g==
X-Received: from edyc21.prod.google.com ([2002:aa7:df15:0:b0:6b7:b7c1:d2db])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:548b:b0:6ac:bd53:d29a
 with SMTP id 4fb4d7f45d1cf-6c169a09613mr2311278a12.3.1797016120453; Fri, 11
 Dec 2026 11:08:40 -0800 (PST)
Date: Fri, 11 Dec 2026 20:08:22 +0100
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
Message-ID: <20261211-kasan-optim-vrealloc-v1-4-68e5ef371b1c@google.com>
Subject: [PATCH 4/4] kasan: hw_tags: flatten __kasan_vrealloc()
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

Simplify the computation, with the aim of more straightforward and
maintainable code; no functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 29 ++++++++++++-----------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 90c0ece6b482..93d1959b0f19 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -380,7 +380,8 @@ void __kasan_poison_vmalloc(const void *start, unsigned=
 long size)
 void __kasan_vrealloc(const void *addr, const struct vm_struct *vm,
 		      unsigned long new_size)
 {
-	unsigned long old_size =3D vm->requested_size;
+	const bool init =3D false;
+	unsigned long old_size, rem_size;
=20
 	if (!(vm->flags & VM_ALLOC))
 		return;
@@ -388,22 +389,16 @@ void __kasan_vrealloc(const void *addr, const struct =
vm_struct *vm,
 	if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
 		return;
=20
-	if (new_size < old_size) {
-		unsigned long poison_start, poison_end;
-
-		poison_start =3D round_up(new_size, KASAN_GRANULE_SIZE);
-		poison_end =3D min(round_up(old_size, KASAN_GRANULE_SIZE),
-				 vm->nr_pages << PAGE_SHIFT);
-		if (poison_start < poison_end)
-			kasan_poison(addr + poison_start,
-				     poison_end - poison_start,
-				     KASAN_TAG_INVALID, false);
-	} else if (new_size > old_size) {
-		old_size =3D round_up(old_size, KASAN_GRANULE_SIZE);
-		if (new_size <=3D old_size)
-			return;
-		kasan_unpoison(addr + old_size, new_size - old_size, false);
-	}
+	old_size =3D round_up(vm->requested_size, KASAN_GRANULE_SIZE);
+	new_size =3D round_up(new_size, KASAN_GRANULE_SIZE);
+	/* Skip poisoning what page_alloc already poisons on free. */
+	rem_size =3D min(old_size, vm->nr_pages << PAGE_SHIFT);
+
+	if (new_size > old_size)
+		kasan_unpoison(addr + old_size, new_size - old_size, init);
+	else if (new_size < rem_size)
+		kasan_poison(addr + new_size, rem_size - new_size,
+			     KASAN_TAG_INVALID, init);
 }
=20
 #endif

--=20
2.56.1.987.g2ec0ab4260-goog

