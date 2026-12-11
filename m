Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016119;
	b=jSiIkCIgCR1M3iGMu8E974TgxHnJD82vPs8MGX0nv9NpCovnEivf6KuTqHrm1mgJCL7X
	 gpilCeVLAs76ozPnaQODbF7tLSy7ecuOqcGqhaXuRlSNJ91SZ/nUkZPlVRahM0nsUypZM
	 s/+u2/xSDfkvzig03VwpwDRhQL09/grCx7sznJFH3A77LsDOB+KgCZ9JFarCgI+O3hOLH
	 +TTScFzXq1eRbiql/+0jFTRJrd9tXVCKyPIOlFH8iIAdp0km0AgdFSB/NBYclGhflT98q
	 rqwaNYNf2RBl6wAhPsF3Nek8/v//sxuSUqK6ZrkVJGRPRQacBrHVFxj//xtHlUTaVSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GHfD8I0idanqFIr1SJS/5GMcGPzR16vj3tSUASIYhgc=;
	b=InTvaM2nu8qePQ8v/H/7DIQRS9orFYRxkkCqCpJzw17RRWDOiL4nvKdmKchEbGRv8LwN
	 TqI3u8LeJCtTQt0W2qrqs9RIVdnw6DHebZHGr5UCzgE3zgbMCVHjSBIbZxg9IuWAXMQ9Q
	 e9JI54Wvgxh1CTv1QtJG3SYRC8F68mdDbq+eFmhUTaZBeyKyKbxqlfUfSRvpRjyrVKdNh
	 MKhQ4RXE0AXzG0Vc5J+D0N/qZjEaBBqmIMVyYa/ubxZPUMZX2iy8j37IsLwwFYad+ryfs
	 iKMuyas6bdJTOmHqennmbf8Ihl7Bzfu71J9rIbytKi1Tj4+dXth6Wm4vy4CNykcP0Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="W/2nd777";
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C815D606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C815D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W/2nd777
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5593d26e60so120546566b.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016117; x=1797620917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GHfD8I0idanqFIr1SJS/5GMcGPzR16vj3tSUASIYhgc=;
        b=W/2nd777qO/bcVu3xs+EPZ7X11P4u5tIJP8OKf8v/eGfujVqKWt8PQbPE8Q+rlXfSW
         6UpEkOqmWj60/ki81mBviGoETV43sMY7/hsfcn9JUF1shXGLYQkF8IT8aEhC+84YZKsA
         CGvsmskXsNj2BQ+rNjbtxiV2kPhxw5WNFyYuN1DWjWrTjUd6JCj9Xp2keGyYnhwgnXuU
         73hD9BQzTSoI4yoQ8Wos1YowHVK9dfpE7M2LN8xdXsHhyynhU5O7YtD+yVNXlrvEqMuA
         xPjiV2NVeLZvx2bEkckcL33QmY+iV3/lbFYE21c8OggAlSjQo8JDJhCRheiKCNiR8xoS
         Cbeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016117; x=1797620917;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GHfD8I0idanqFIr1SJS/5GMcGPzR16vj3tSUASIYhgc=;
        b=ueWy4NqOQ0XnyhxwNrpbmU3rN5C2qVaiwRHYhDeyjJb/NEhVaLndhj1pzwtoJg4NbB
         xg4nekfxFsFnJQXilmxYoRmL43Do3RugaYIGbBfovBhv1u84a4KvTBkvyWJcIo2z4oHo
         wFe3ThN4tv20qYlx/SJGX5T4HRq2Lu3FkAKPNcgT18OrQrs6JpINyVvx6jGLnpjbObPq
         uNkYeZ+UQjr+2GXnPmufos8ofF9AOO0Faz/j/BdGGAFy6mAs8uVoL2JmHZVW1HVPOb22
         abtbXfSQ6ft1O2YLQVWydA2ppfercHDDTVyKyeqNrTocQjbREU0SnZHu/8oQZBIPKvpy
         7/Mg==
X-Forwarded-Encrypted: i=1; AL+hErHaWEMzwBt1B+zJWE/loYD6sX1Z2v9EiL/m5ykNCZDuBdNG1nhRt7kUqrigBlVnRC3op2Y9IiV/ubp/cR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWkR3fCOuco3FTL3VrfxiomAIYLfwtygo5fgONaYtczyuNcrbs
	ffWNMcF6i2O6rIHLEAAR14bRM7uH032fCRfFZLf/PKg96fiisKrqUky28clyJ7zymPdBIBgyU0W
	Vgw==
X-Received: from ejrd19.prod.google.com ([2002:a17:906:7f13:b0:c55:8b42:51f2])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:8e17:b0:c55:c3e1:1ece
 with SMTP id a640c23a62f3a-c55d10ee40cmr267132866b.20.1797016116997; Fri, 11
 Dec 2026 11:08:36 -0800 (PST)
Date: Fri, 11 Dec 2026 20:08:20 +0100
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
Message-ID: <20261211-kasan-optim-vrealloc-v1-2-68e5ef371b1c@google.com>
Subject: [PATCH 2/4] kasan: hw_tags: skip partial unpoisoning in vrealloc()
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

The use of round_down() when the function was still in common.c was to
also cover last granule unpoisoning. However, HW_TAGS doesn't use
partial-granule shadow bytes and tags whole granules. Therefore,
unpoisoning the already-unpoisoned last granule of the old allocation is
wasteful.

Fix it by unpoisoning from the first granule past the old allocation.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/hw_tags.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
index 4cff897ec10d..44df8ca4f624 100644
--- a/mm/kasan/hw_tags.c
+++ b/mm/kasan/hw_tags.c
@@ -394,7 +394,9 @@ void __kasan_vrealloc(const void *addr, const struct vm=
_struct *vm,
 				     poison_end - poison_start,
 				     KASAN_TAG_INVALID, false);
 	} else if (new_size > old_size) {
-		old_size =3D round_down(old_size, KASAN_GRANULE_SIZE);
+		old_size =3D round_up(old_size, KASAN_GRANULE_SIZE);
+		if (new_size <=3D old_size)
+			return;
 		__kasan_unpoison_vmalloc(addr + old_size,
 					 new_size - old_size,
 					 KASAN_VMALLOC_PROT_NORMAL |

--=20
2.56.1.987.g2ec0ab4260-goog

