Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741873;
	b=mSI2zW60cJxlvyFjfsIfU//xeKxxjkaeUptueoFFfgQEIMo6NimH7pH2vogwpm390tF9
	 wIir7ISJII4eS2tjD/db9JLU14mUq5gx9SfxdYyNmqSo6Vb3++R31glCVhJ53oCrPcKNF
	 71eZhkITUTiWsIVyl5XSkvbKkz6yKYWi9IR3j94kNrw4tP4HoHgFfydRnNcxDIX+mvhbX
	 +CbiHcpUodoi04e/AlrehsUTiMfNLnYFisDPAjVag7zJ7Zu3hS8o6cr8oCASWEKfSc0gX
	 H3ZgjvlxtvHRUE9gijdyRFebVcutcdhKZRxR13pq8G+eyVfohBZue4z8IhWrvLyJQQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4hk6N2lX8gV2+a55LDiz94YXnoEEMecL5hd+JoQvqVU=;
	b=0otI2PgkUekmZfuX1jhErK87qN/4wxFQcFf98iI0VYvsu5BxnS5rbVROCu9El+9yz2S7
	 G+r1uldCoA7s2tLvQtki+OWKOqxExDuP3UMp7DK6CvjDBc6zZMokGRTldxTqtnMr4/GVy
	 GaEneY+RRfkkPA/ItQtcUkDmcW/06iKt1l+yO3OHl2zyp/CTAHlJ17jLfvst4MBkAS9Zf
	 LfQiYhqy1gTMp4OCdgf2Y363SHgtTnocdSvs5OvSkzwz3sqoCVA0PotxcpKDl31TCmy4x
	 gbRcgX1vaHOAGJP9gabTgjcS5AOrbr0SUsS2MF+MNUO0h89a780Z2NKfIByjfylvl4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HRKIXHtG;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F7360A2609
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F7360A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HRKIXHtG
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c514c051a65so422965466b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741871; x=1797346671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4hk6N2lX8gV2+a55LDiz94YXnoEEMecL5hd+JoQvqVU=;
        b=HRKIXHtG7nWdyJvPUi9gSFsZ+bzd/AN4fgWuJ0GcG/QylUCedyPp2ayraW8aeE7yYQ
         +rHGLUONvl2ynfvUV+Xx83JaBcpRseHcrc3x01LtW90Veq7W0mbHBXcCxOULrc+1g+8J
         vynBfti/dgBl8G7OOrSJrJF5l+fBsp08MkL+YUsnM7mYQctaLv4piGK4qcTJ1qcEvO6O
         RakQ7WzkE0E1hwKWYyABS/FfQ2RokC69yRQhmEe95xqyQndh13bwTolZX+UcjW2Ch7bu
         NHCYKr66y1MWMbP128TsEshNvDVcHrrynay1TCoCnEz5gL1Efz9jKiJyGYwYjBh0s37X
         cRIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741871; x=1797346671;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hk6N2lX8gV2+a55LDiz94YXnoEEMecL5hd+JoQvqVU=;
        b=hzpb2Gub9nFLLGd8UngBM7o4VrDgouUQe3YDYIlfGukUG5SenMnxXMZM9/bQR0YV76
         kAYLyI1jCcr6OSQEtWgmn60gKxMvrGewcYlC8Jul9cFljx4YkcT25rhnaRgIR6tTXmFp
         jC2Acjt6MymhmAKMJZoJmBuuK/Q8j4Es08PX9SBDvp7pVIA1GWAq4arBwSqFDFCVGxW1
         dotY2D+TTPla3dlwFYWDuZIa1Knrm1XoBSITg39nRSpyv/d6bVpCB9p/SVN0HhNHooBd
         MrrpprB873VwKo7BBaD52WUpxYh/FdWRJRejp3XSPt3C72gQ5s1EmTEmIWTHAwup7Elj
         TSVw==
X-Forwarded-Encrypted: i=1; AL+hErHMHxdtU3ytdwmHsi5mg+91CIMU2/G8GimbZiJaUWAvwDF3LTB/yEvKfCgXQ/rUeMlfwgDFGnLqUVbOBoY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hl0kjukcnu4xz31sxv8gvO4tpJTwuGIE6/BrkmXvts2Jbk1P6
	nEoBhioxO+gRNIabaYl9nYRJZMOOZQHs+rtC/H6iCE6mgJgLlByva2Nmo+IgO6nl2YVJKjH4K5E
	APA==
X-Received: from ejbgx21.prod.google.com ([2002:a17:906:f1d5:b0:c52:6baa:3945])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:9c8a:b0:c40:b59:f
 with SMTP id a640c23a62f3a-c5262542f24mr897973066b.47.1796741871360; Tue, 08
 Dec 2026 06:57:51 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:52 +0100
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
Message-ID: <20261208-mte-better-tco-v1-6-58c53f87610a@google.com>
Subject: [PATCH 6/8] arm64: Check MTE state only once in nofault access
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Only check system_uses_mte_async_or_asymm_mode() once per use of the
__{get,put}_kernel_nofault() macros: if true, unconditionally set TCO
without any superfluous ALTERNATIVE(ARM64_MTE).

This shrinks the generated code, simplifies the macro, and improves code
correctness (no theoretical race between completion of the macro and
updates to the static branches) and readability.

Mark the MSR as clobbering "memory" so that the compiler does not
reorder it with the potentially-faulting access or the surrounding
regular kernel accesses.

Adapt load_unaligned_zeropad() in the same way.

Drop the now-unused __mte_{enable,disable}_tco_async() helpers.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-kasan.h      | 25 ----------------
 arch/arm64/include/asm/uaccess.h        | 52 +++++++++++++++++++++--------=
----
 arch/arm64/include/asm/word-at-a-time.h | 24 +++++++++++----
 3 files changed, 53 insertions(+), 48 deletions(-)

diff --git a/arch/arm64/include/asm/mte-kasan.h b/arch/arm64/include/asm/mt=
e-kasan.h
index 5b834dfb7588..5a10ec2ac6f9 100644
--- a/arch/arm64/include/asm/mte-kasan.h
+++ b/arch/arm64/include/asm/mte-kasan.h
@@ -48,23 +48,6 @@ static inline void mte_enable_tco(void)
 	asm volatile(ALTERNATIVE("nop", SET_PSTATE_TCO(1), ARM64_MTE));
 }
=20
-/*
- * These functions disable tag checking only if in MTE async mode
- * since the sync mode generates exceptions synchronously and the
- * nofault or load_unaligned_zeropad can handle them.
- */
-static inline void __mte_disable_tco_async(void)
-{
-	if (system_uses_mte_async_or_asymm_mode())
-		mte_disable_tco();
-}
-
-static inline void __mte_enable_tco_async(void)
-{
-	if (system_uses_mte_async_or_asymm_mode())
-		mte_enable_tco();
-}
-
 /*
  * These functions are meant to be only used from KASAN runtime through
  * the arch_*() interface defined in asm/memory.h.
@@ -197,14 +180,6 @@ static inline void mte_enable_tco(void)
 {
 }
=20
-static inline void __mte_disable_tco_async(void)
-{
-}
-
-static inline void __mte_enable_tco_async(void)
-{
-}
-
 static inline u8 mte_get_ptr_tag(void *ptr)
 {
 	return 0xFF;
diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uacc=
ess.h
index ab76e3f89be1..7f1ac7280c8d 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -287,24 +287,32 @@ do {									\
 #define get_user	__get_user
=20
 /*
- * We must not call into the scheduler between __mte_enable_tco_async() an=
d
- * __mte_disable_tco_async(). As `dst` and `src` may contain blocking
- * functions, we must evaluate these outside of the critical section.
+ * We must not call into the scheduler between setting and clearing TCO.
+ * As `dst` and `src` may contain blocking functions, we must evaluate
+ * these outside of the critical section.
  */
 #define __get_kernel_nofault(dst, src, type, err_label)			\
 do {									\
-	__label__ __gkn_label;						\
+	__label__ __gkn_label, __gkn_label_tco;				\
 	__typeof__(dst) __gkn_dst =3D (dst);				\
 	__typeof__(src) __gkn_src =3D (src);				\
 	type __gkn_val;							\
-	__mte_enable_tco_async();					\
-	__raw_get_mem("ldr", __gkn_val,					\
-		      (__force type *)(__gkn_src), __gkn_label, K);	\
-	__mte_disable_tco_async();					\
+	if (system_uses_mte_async_or_asymm_mode()) {			\
+		asm volatile(SET_PSTATE_TCO(1) ::: "memory");		\
+		__raw_get_mem("ldr", __gkn_val,				\
+			      (__force type *)(__gkn_src),		\
+			      __gkn_label_tco, K);			\
+		asm volatile(SET_PSTATE_TCO(0) ::: "memory");		\
+	} else {							\
+		__raw_get_mem("ldr", __gkn_val,				\
+			      (__force type *)(__gkn_src),		\
+			      __gkn_label, K);				\
+	}								\
 	*((type *)(__gkn_dst)) =3D __gkn_val;				\
 	break;								\
+__gkn_label_tco:							\
+	asm volatile(SET_PSTATE_TCO(0) ::: "memory");			\
 __gkn_label:								\
-	__mte_disable_tco_async();					\
 	goto err_label;							\
 } while (0)
=20
@@ -383,23 +391,31 @@ do {									\
 #define put_user	__put_user
=20
 /*
- * We must not call into the scheduler between __mte_enable_tco_async() an=
d
- * __mte_disable_tco_async(). As `dst` and `src` may contain blocking
- * functions, we must evaluate these outside of the critical section.
+ * We must not call into the scheduler between setting and clearing TCO.
+ * As `dst` and `src` may contain blocking functions, we must evaluate
+ * these outside of the critical section.
  */
 #define __put_kernel_nofault(dst, src, type, err_label)			\
 do {									\
-	__label__ __pkn_err;						\
+	__label__ __pkn_err, __pkn_err_tco;				\
 	__typeof__(dst) __pkn_dst =3D (dst);				\
 	__typeof__(src) __pkn_src =3D (src);				\
 	type __pkn_val =3D *((type *)(__pkn_src));			\
-	__mte_enable_tco_async();					\
-	__raw_put_mem("str",  __pkn_val,				\
-		      (__force type *)(__pkn_dst), __pkn_err, K);	\
-	__mte_disable_tco_async();					\
+	if (system_uses_mte_async_or_asymm_mode()) {			\
+		asm volatile(SET_PSTATE_TCO(1) ::: "memory");		\
+		__raw_put_mem("str", __pkn_val,				\
+			      (__force type *)(__pkn_dst),		\
+			      __pkn_err_tco, K);			\
+		asm volatile(SET_PSTATE_TCO(0) ::: "memory");		\
+	} else {							\
+		__raw_put_mem("str", __pkn_val,				\
+			      (__force type *)(__pkn_dst),		\
+			      __pkn_err, K);				\
+	}								\
 	break;								\
+__pkn_err_tco:								\
+	asm volatile(SET_PSTATE_TCO(0) ::: "memory");			\
 __pkn_err:								\
-	__mte_disable_tco_async();					\
 	goto err_label;							\
 } while(0)
=20
diff --git a/arch/arm64/include/asm/word-at-a-time.h b/arch/arm64/include/a=
sm/word-at-a-time.h
index d7a3b69dc8c6..be51e81e1f9d 100644
--- a/arch/arm64/include/asm/word-at-a-time.h
+++ b/arch/arm64/include/asm/word-at-a-time.h
@@ -10,6 +10,9 @@
 #include <linux/bitops.h>
 #include <linux/wordpart.h>
=20
+#include <asm/mte-kasan.h>
+#include <asm/sysreg.h>
+
 struct word_at_a_time {
 	const unsigned long one_bits, high_bits;
 };
@@ -41,12 +44,10 @@ static inline unsigned long zero_bytemask(unsigned long=
 bits)
  * and the next page not being mapped, take the exception and
  * return zeroes in the non-existing part.
  */
-static inline unsigned long load_unaligned_zeropad(const void *addr)
+static __always_inline unsigned long __load_unaligned_zeropad(const void *=
addr)
 {
 	unsigned long ret;
=20
-	__mte_enable_tco_async();
-
 	/* Load word from unaligned pointer addr */
 	asm(
 	"1:	ldr	%0, %2\n"
@@ -55,9 +56,22 @@ static inline unsigned long load_unaligned_zeropad(const=
 void *addr)
 	: "=3D&r" (ret)
 	: "r" (addr), "Q" (*(unsigned long *)addr));
=20
-	__mte_disable_tco_async();
-
 	return ret;
 }
=20
+static inline unsigned long load_unaligned_zeropad(const void *addr)
+{
+	unsigned long ret;
+
+	/* We handle synchronous exceptions so only use TCO in non-sync MTE. */
+	if (system_uses_mte_async_or_asymm_mode()) {
+		asm volatile(SET_PSTATE_TCO(1) ::: "memory");
+		ret =3D __load_unaligned_zeropad(addr);
+		asm volatile(SET_PSTATE_TCO(0) ::: "memory");
+		return ret;
+	}
+
+	return __load_unaligned_zeropad(addr);
+}
+
 #endif /* __ASM_WORD_AT_A_TIME_H */

--=20
2.56.1.987.g2ec0ab4260-goog

