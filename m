Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741872;
	b=VOtlcsXBwy6YzMwAfr6LqUHjePaQSsvG00uAKXkG9N92ZA+TKYwjCUegOn/fzmfwpZ0o
	 /tTuXIfr7ege9m4s0TE462XOtbLuY/zi5bczFtM1F16zJNV+FnaangM2iG4XPlLmlAbhy
	 lIvQI2nzS3QsMUWJTp6+7+pFdqj0aUvrNhQhEozkYkATJ+vUxD1Y1XxhDA6DJt06x4VeE
	 kTCuK3500ey5ECgiNEPKLRkNz5/wBC2vxqtQKTOrB+0LDkzgdCWlHfw0zUVqbyYaane2i
	 bX6ZIRaeL6BfICxU1H/g4a0gEgQIrfxbTx+FMXHe61Wdamn1uCkB/eDHowVxoLbCyXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ms1kVVX5q7PHSVGw0leDLu0/pOE9f96nQGuFwkBe6uI=;
	b=Li6Ux0CzuY2jZMxMhxfCHMUFdbomgN9Mrw0JwOe9wJoyLm2PUFjHYV7pWCNgcqFzg5k/
	 L01qaoXWzaien9SrzqpcjjmemVW5NPFemoFcSPUBqNj+7805mO9jQMYnzNDNE/Wj5DvZA
	 XDffOw9ypvbR96C3SGKTU2+xW0i7dtShKJQ5l9QOKO/qYJRbAdYd4h1G/rn5KxeiDACg5
	 4tuoyLwWGD1LmtV8P2kP3C6BRF+gcawmCSzeqc8VKhVvcrANfqabQw3whAfU4o+/LBzHr
	 hnRoHMSvMzPlxlWMEfiNiM2sFdp3m9LjyzRqvlAQra7vKJPk0IhN2RZi20H3U7V/VzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KFP/dbzF";
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2A1606A690
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB2A1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KFP/dbzF
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c52763ecaa5so44062566b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741870; x=1797346670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ms1kVVX5q7PHSVGw0leDLu0/pOE9f96nQGuFwkBe6uI=;
        b=KFP/dbzFWJleeZ12md2L/36ZEmVuzMbBgNRxIPHhOPYX0kKk9xVIz4k5zzCeyg0wJ3
         ZV4hCqbl48pfzwsmycakExasTFME6zHMnqJbgj0yul0sTMzl6Gp3vYB85c5OvfP2/V5Y
         V9nRqI1HV7/YMGb/VwSWVNMBJKLNgn8tCTPs3wPHTM/Jyaei2E1Wd24Ftw7Tmaqr0Xcp
         CE0KH9MnJ3fid6AFzm/wvQfuA1XFRhilxeM/7kg7OVx+3JiUnTpLDVDvl+Mut9dtiyIK
         iORwt7fiZhm1bulxOGEcOCX954/UEWnTZWBw0hAKBKok5r7vlIxjUgblI2xcjjuWcqU5
         FdVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741870; x=1797346670;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ms1kVVX5q7PHSVGw0leDLu0/pOE9f96nQGuFwkBe6uI=;
        b=ltMVPyOhsFRZ+j9vHcYs786TeN8JJ/x4MgilcpDUqaoUKC1wfgICpcarwb+95TfF6H
         OiE4S4OA7H3t75hRUCakW1YunvbeA5Te+qXg2RPZTPGWbNzt9yv7FkyKx4myLi5xIDBK
         N8p6GG+vCQQsVK7iD4sbt477JPQ44m2ZVl/th2vip9nbXnS8xo84/cI2SWKOwkSY6yaB
         Ki1aafGJtKzVR8zCfKpZ0znJa4TP5zf48T7StToAnfJrVWBR7tBBqDfbETbBZxHmBkNq
         CM6KuKIvWKSnwSb12h8bWHw7d0YhEoP7FzYKdiqspG4KOYH79OsEtybeoFxkcTY+RQnd
         5+6g==
X-Forwarded-Encrypted: i=1; AL+hErHd9M1zpB8mxjjrhSPqqo75en7mgrOx/it321kLiGCxKUNKm+noi9/Dl+Fyy8RZADih1wsqtYf24JEcJJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKaupcdYeETrorNLnz6AyhIeev+zxXTfgwmIjzZd5WQR3fdlnr
	BOgQzXupAUTwC6gWjFBlntByQFe++D8nxeGNo/5mjbqO//Iwm5yQqdAsd+uWkOOG+kry0V+KmlO
	N+w==
X-Received: from ejcup33.prod.google.com ([2002:a17:907:cca1:b0:c55:71bf:94d2])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:9603:b0:c51:f967:649c
 with SMTP id a640c23a62f3a-c52624e2ae8mr1012831866b.8.1796741870077; Tue, 08
 Dec 2026 06:57:50 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:51 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-5-58c53f87610a@google.com>
Subject: [PATCH 5/8] arm64: Limit nofault TCO section to single access
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Commit e60beb95c08b ("arm64: mte: Enable TCO in functions that can read
beyond buffer limits") guarded the __raw_{get,put}_mem() calls in
__{get,put}_kernel_nofault() using PSTATE.TCO to prevent asynchronous
tag check faults on the untrusted address.

Then, commit 94902d849e85 ("arm64: uaccess: avoid blocking within
critical sections") hoisted the evaluation of the pointer expressions
((dst) and (src)) out of the TCO-guarded section but left the derefs
(*(dst) and *(src)) inside it.

As a result, those execute with PSTATE.TCO set (under async/asymm MTE),
suppressing KASAN tag checks on the caller's regular kernel buffer.
Instead, read (resp. write) the kernel value before (resp. after) the
__mte_enable_tco_async() (resp. __mte_disable_tco_async()) call.

The generated code goes from

     50: nop                // static_branch(b 0x78)
     54: ldr     x9, [x20]  // untrusted load (*src)
     58: str     x9, [x19]  // regular store (*dst)
     5c: nop                // static_branch(b 0x80)
     ...
     78: nop  // ALTERNATIVE(msr tco, #1)
     7c: b       0x54
     80: nop  // ALTERNATIVE(msr tco, #0)
     84: b       0x60

to the single-instruction section (excluding the branches):

     50: nop                // static_branch
     54: ldr     x9, [x20]
     58: nop                // static_branch

The next commit removes the superfluous branching and alternatives.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/uaccess.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uacc=
ess.h
index 63749429356a..ab76e3f89be1 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -296,10 +296,12 @@ do {									\
 	__label__ __gkn_label;						\
 	__typeof__(dst) __gkn_dst =3D (dst);				\
 	__typeof__(src) __gkn_src =3D (src);				\
+	type __gkn_val;							\
 	__mte_enable_tco_async();					\
-	__raw_get_mem("ldr", *((type *)(__gkn_dst)),			\
+	__raw_get_mem("ldr", __gkn_val,					\
 		      (__force type *)(__gkn_src), __gkn_label, K);	\
 	__mte_disable_tco_async();					\
+	*((type *)(__gkn_dst)) =3D __gkn_val;				\
 	break;								\
 __gkn_label:								\
 	__mte_disable_tco_async();					\
@@ -390,8 +392,9 @@ do {									\
 	__label__ __pkn_err;						\
 	__typeof__(dst) __pkn_dst =3D (dst);				\
 	__typeof__(src) __pkn_src =3D (src);				\
+	type __pkn_val =3D *((type *)(__pkn_src));			\
 	__mte_enable_tco_async();					\
-	__raw_put_mem("str", *((type *)(__pkn_src)),			\
+	__raw_put_mem("str",  __pkn_val,				\
 		      (__force type *)(__pkn_dst), __pkn_err, K);	\
 	__mte_disable_tco_async();					\
 	break;								\

--=20
2.56.1.987.g2ec0ab4260-goog

