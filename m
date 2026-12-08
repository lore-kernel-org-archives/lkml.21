Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741876;
	b=WG59U/Db28pMWZNZ8nhKQSNvHauqkMxjlW/1c39b07vT9I2dNifSiRNY1W+YFrQJPZuS
	 mepgtLqJXM/7apCgEp4MItOgobQeMBup/KeJjm9saqFvgJ/htFBZZa1LvIYOIwr4udWIx
	 kwcX35MeG8TX6DVXqaLM23BAmiEdoHNiI5NVMLePd1OD4A9Lzosl8oEWqh0Mnh8Tu4LBD
	 /msQex5plgoPiiVmABTpdvdWd0DYKNYWWefejrIdpH1CkaV1Gs8OQNDpL4OINPSRxRUci
	 tuREBA3VyWxaF0pQ//qWZhB3uikigBdY42deD/zupGskvf1U0ekQ5lCnW8Ihm/0AVYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zBVRINbexuWRlJ2nNz6HHVqYJs1H9HshBzgzHF4brlU=;
	b=mw5GzR/O9g/VWkL2OwnORrEtn2qWzo5Zq8m4ysAinJ/Cv1qEoqZRmBXveoonVgJ8HHzB
	 hkDrlGKl66WYnJbmUWD26mFu34pVFbDGB6GI6vgWfTFw8Os2zdTN7qZahDrSiq7ljU0ma
	 z6c8GMtHjheDoCskags0PbaJkCgTiywTtjCuvUz3vPLM4YEXgJNxOYMfQ8/dbVFa3AFst
	 1xUhZQ0w2OzOip2OdsfSRVevyUqIFMf+n2DqYFW8Z5EujNB/qVkcpLwNjKQlqVWiu1b/6
	 PLsj/35Dqs4mFO0W0DTXpSCUv8LenZKkAeWuMSou5MH3go2ldk2Dq07m0idmZSWEU0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WOk37Dag;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A742960A2620
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A742960A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WOk37Dag
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5581cc1d81so80058666b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741874; x=1797346674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zBVRINbexuWRlJ2nNz6HHVqYJs1H9HshBzgzHF4brlU=;
        b=WOk37Dagzl2XThfhrcMAZBojjn0rTALevj+ihBdqlq5lmVCY6Qc6bJkljvRH7CzE0i
         v5n3zGp/DiffN2wAwucbfWhzJVWwFSzrAWFaMaKYRBR9Il2j05jGlz8/zHXPFzy3XaDd
         i+CR9K62KTrbsGwrdDYhj676WImyx9FjVskIk4zPiD2Fwe+qFiGi499J7mnU17A11JNE
         7bij4ZBPgOYVIHMkf75W3sLIsxXGRLda4//yNsiq6lsQw73CriZnzq0FrJ9+WUCnivuA
         Uy4VzY7H2pD9ER3KfvXo/TsdQAVu2+1ygELes9YvLU0Jhhu63sE7VxYXjeLdjp1pV6Mt
         wi9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741874; x=1797346674;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBVRINbexuWRlJ2nNz6HHVqYJs1H9HshBzgzHF4brlU=;
        b=fnSIEpZlj8DzqZH47pquXKZXGY5MsHSWyrmxFTULqtMOoHCZi9pe1izvYvpGJFlblC
         UfjQvjWgqOycoMVmsgecGrb7S+FlPFNTRxitJZ/9B8d4rU1m17BbC59hwos5GF2dFlcW
         phxBuPkLB9ZcJ5SoLHaJZronObUhBwSXzirtXXsa/nZGStvGNQREVMad9l4Y8CEy1+Uo
         J0cB/YjceD2C9PHnyJ3R3y6tTjMDOFq/KFMSAj26KOGttjy7dd9kWsGGOIZBomX1BjNf
         x2RMFXlGd2WXfYYeml86hQQ6ko89WhnVrt0n5mnu6SiEBZOo02bsacyntSTAshMjRp7e
         mmtg==
X-Forwarded-Encrypted: i=1; AL+hErHUgsQKy0oRTQ3j4MCl2OkX1PE3kBSS5nOm8zLPhhieWZTkbYV5DpRX0iuoAVJOLBlL6ps9PIe0reZ4tIs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oxawzK9GTGYDbr/AjWq4uW8yaD2sqNDCnARr9BOXHs6yg2Kf6
	ikIolP2oP0X+URHIslMTUSVCPj3/EIfYIqmkVUeXK37gwu/M0KvrTUfRsPZ4o4QpwiT/ZgIRFpi
	05Q==
X-Received: from ejbwr9.prod.google.com ([2002:a17:907:7009:b0:c54:2c97:fdb4])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3d89:b0:c55:8652:d131
 with SMTP id a640c23a62f3a-c558652d5fcmr131780066b.10.1796741873718; Tue, 08
 Dec 2026 06:57:53 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:54 +0100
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
Message-ID: <20261208-mte-better-tco-v1-8-58c53f87610a@google.com>
Subject: [PATCH 8/8] arm64: Move arch_suppress_tag_checks*() to kasan.h
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Since commit e34f1e2ee098 ("kasan: drop empty tagging-related defines"),
the workaround using the macro indrection isn't necessary anymore and
KASAN helpers can be declared as proper C functions so do so.

Move them out of memory.h and into the KASAN-specific header. Get rid of
the !IS_ENABLED(CONFIG_KASAN_HW_TAGS) and ALTERNATIVE(ARM64_MTE), since
both were unnecessary as HW_TAGS is always true when the symbols are
called and ARM64_MTE is always available when HW_TAGS is in use.

Note that we select kasan.h over mte-kasan.h, as the first step of a
migration away from the latter, which violates the standard mm<-->arch
isolation split (note that mm/kasan/kasan.h directly includes it) and
also leaks into the rest of arm64 (see mte.c and mte.h depending on it,
making most of arm64 depend on it transiently). Having KASAN arch
routines in asm/kasan.h solves both of these issues.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/kasan.h     | 15 +++++++++++++++
 arch/arm64/include/asm/memory.h    |  2 --
 arch/arm64/include/asm/mte-kasan.h | 22 ----------------------
 3 files changed, 15 insertions(+), 24 deletions(-)

diff --git a/arch/arm64/include/asm/kasan.h b/arch/arm64/include/asm/kasan.=
h
index b167e9d3da91..4f40401a0647 100644
--- a/arch/arm64/include/asm/kasan.h
+++ b/arch/arm64/include/asm/kasan.h
@@ -8,6 +8,7 @@
 #include <asm/memory.h>
 #include <asm/mte-kasan.h>
 #include <asm/pgtable-types.h>
+#include <asm/sysreg.h>
=20
 #define arch_kasan_set_tag(addr, tag)	__tag_set(addr, tag)
 #define arch_kasan_reset_tag(addr)	__tag_reset(addr)
@@ -22,5 +23,19 @@ void kasan_init(void);
 static inline void kasan_init(void) { }
 #endif
=20
+#ifdef CONFIG_KASAN_HW_TAGS
+
+static inline void arch_suppress_tag_checks_start(void)
+{
+	set_pstate_tco(1);
+}
+
+static inline void arch_suppress_tag_checks_stop(void)
+{
+	set_pstate_tco(0);
+}
+
+#endif /* CONFIG_KASAN_HW_TAGS */
+
 #endif
 #endif
diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/memor=
y.h
index a2b7a33966ff..4d11e41aeb87 100644
--- a/arch/arm64/include/asm/memory.h
+++ b/arch/arm64/include/asm/memory.h
@@ -314,8 +314,6 @@ static inline const void *__tag_set(const void *addr, u=
8 tag)
 #define arch_enable_tag_checks_async()		mte_enable_kernel_async()
 #define arch_enable_tag_checks_asymm()		mte_enable_kernel_asymm()
 #define arch_enable_tag_checks_write_only()	mte_enable_kernel_store_only()
-#define arch_suppress_tag_checks_start()	mte_enable_tco()
-#define arch_suppress_tag_checks_stop()		mte_disable_tco()
 #define arch_force_async_tag_fault()		mte_check_tfsr_exit()
 #define arch_get_random_tag()			mte_get_random_tag()
 #define arch_get_mem_tag(addr)			mte_get_mem_tag(addr)
diff --git a/arch/arm64/include/asm/mte-kasan.h b/arch/arm64/include/asm/mt=
e-kasan.h
index 5a10ec2ac6f9..e69d75a3359d 100644
--- a/arch/arm64/include/asm/mte-kasan.h
+++ b/arch/arm64/include/asm/mte-kasan.h
@@ -34,20 +34,6 @@ static inline bool system_uses_mte_async_or_asymm_mode(v=
oid)
=20
 #ifdef CONFIG_ARM64_MTE
=20
-static inline void mte_disable_tco(void)
-{
-	if (!IS_ENABLED(CONFIG_KASAN_HW_TAGS))
-		return;
-	asm volatile(ALTERNATIVE("nop", SET_PSTATE_TCO(0), ARM64_MTE));
-}
-
-static inline void mte_enable_tco(void)
-{
-	if (!IS_ENABLED(CONFIG_KASAN_HW_TAGS))
-		return;
-	asm volatile(ALTERNATIVE("nop", SET_PSTATE_TCO(1), ARM64_MTE));
-}
-
 /*
  * These functions are meant to be only used from KASAN runtime through
  * the arch_*() interface defined in asm/memory.h.
@@ -172,14 +158,6 @@ int mte_enable_kernel_store_only(void);
=20
 #else /* CONFIG_ARM64_MTE */
=20
-static inline void mte_disable_tco(void)
-{
-}
-
-static inline void mte_enable_tco(void)
-{
-}
-
 static inline u8 mte_get_ptr_tag(void *ptr)
 {
 	return 0xFF;

--=20
2.56.1.987.g2ec0ab4260-goog

