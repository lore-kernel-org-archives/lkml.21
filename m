Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741875;
	b=buzlmd8g6dWzzj/F+ZGWUa2MNSXXYvfAcEcW7Ddd06J44i7EPd7JEODHzjlW3JHOrpgu
	 P/09+7w7/1kwg6JygbCmnNkn4U0ynHTQqH//wPIrAlpkEfCToJLTpXC+f6UcNmWuXhNkJ
	 k9nHjz08npvlCTgpLjPgrYy22Q1JYI4WC0xsvsUiK5hclRkN30QOroL2Ti0o8d0TS25np
	 WS6pWvFh70F7zS75ePP9GNOdtSYSFnVXZzOFj4H/wLYjqsn7Fi+YOUyu8RREHxsM1ndWh
	 zs4w3x/uzQpwHB52dl/GwyP14F3rgtzh2LGVkPL/wLfzGnRiYjyMuUiKCVa1D0xHfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=C//Zxg+yamSrBif/Whs4C/XUaZqK//KcU0/jH4bChx0=;
	b=yDz31dPoXTIw0FBLUGYrA6X4Lzv8QzML78rlvqvW15NUAEWhCgJWWdjCvS9q4juESKI+
	 wqtGDZPUYqHQG7pgHPoQtkRo6xz29xln45FhQ5hDHR6/ScvSSKzl3W/dobJKxV1cp3PDH
	 4vATJ4ezHKS0XUOfLxUkayOO9bUjgdyEHGfEEec3J7xhjthxAPWhuuHUEWexOD5YUPawH
	 pyjutDBhsOaVqrtVLzhrsK9lcHy7DLcEEGW175WqoPqAL1MgS4HF4J1sTODVJfjwWQDX2
	 bs7HbvTw3BeEgWlsU/A9ZlpqEzHCVE6HdXi7EzdRAb7GxEH8SR+UcXF1ujdJqC80gQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AcuIhRol;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB3E60A2619
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB3E60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AcuIhRol
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5581cc1d81so80056966b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741873; x=1797346673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C//Zxg+yamSrBif/Whs4C/XUaZqK//KcU0/jH4bChx0=;
        b=AcuIhRolQpo/qMwG58HyFCow7pM+GFsc6OZPXnGBP9UxuVwPCuMTSBDBAx7ROJp3so
         Cj5AduFwSaciE54MNgy9sMQqaJzWd8OI84iMuKMPHrJRMtNLQ0M5zyMFnKDwACnOzgm6
         Qe1O8vrm3I5D2Ye/C6lhaUERB5q80Vf2/5Vgq2vnycKceJrLAllUg+M5cQxeT0VXZWAq
         x2699kCeCdYrMRxLEjPpNHFHUqXrxRn9gw371mt6f/cjIvDeTePJ35DiElOmo9G7fCTd
         Bj26EO8T19QBhbLSaIJqsYh6mlPbfAkNsX9900jWTkr1AhkmVklcxfDiPi5yQ24kpHak
         dvPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741873; x=1797346673;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C//Zxg+yamSrBif/Whs4C/XUaZqK//KcU0/jH4bChx0=;
        b=DykfKukjKAtQfSiYvafvs1lAmDiNDCY3Tzr5Ps61nu1FSB35d6ShWDYv9WH+zoTpcR
         0QfO9KixwmDuum5eGQ8Krs0Y1GOXiX7Y7UsVsLKq34EZ6ftd+9WycgiFfiYwPN7DRLK4
         PNbV2QtDKiQTHfW7qTEzahuHejmjGG+TVyKN8DJrqNJY6s5nNtJF4p+JVo6DdmQk/heE
         7kCbyr6xQaWQbbQO6CuzuHs1FPKgzWBvMkRY7oT1RQMzWKGr6hxrg0Wec0D5cYXmgz0Y
         Fr4TEl3kgpxpvKjcKz/OzHyywIzJXdMYgyviya51ufzdnoTvHv9w3e72B65AQ6dOQjAJ
         VhXQ==
X-Forwarded-Encrypted: i=1; AL+hErFc4GQHWLO4HWN1uE7oXLPM/bOtg09Q04SKMBesBubz8Qhry5tSBjPgqy6pHS63t1GePPxTtt+MjhD+lAg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GcIdSGGY/+/FF8j6FRgJAyOqeJdmMVZkZAvA1prA1Vn0MgHd+
	5ZK0jG8f7SnDUPEB5kqfDz5k4HOaUrln25lihNDlmgLDpErbJiJfn69kYByWiUt54S9r5dgTn0q
	WZA==
X-Received: from ejbg19.prod.google.com ([2002:a17:906:3493:b0:c55:83a1:59fb])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:9c89:b0:c3f:dce3:20d5
 with SMTP id a640c23a62f3a-c52621ff886mr915571666b.22.1796741872767; Tue, 08
 Dec 2026 06:57:52 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:53 +0100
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
Message-ID: <20261208-mte-better-tco-v1-7-58c53f87610a@google.com>
Subject: [PATCH 7/8] arm64: Introduce set_pstate_tco() helper macro
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Add a helper for setting the PSTATE bit, similar to other existing ones.

Prevent the compiler from reordering it w.r.t. memory accesses through
the "memory" clobber. This is particularly relevant for this helper, as
there are multiple tight sections where the kernel sets/unsets it in
close succession.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte.h            |  2 +-
 arch/arm64/include/asm/sysreg.h         |  2 ++
 arch/arm64/include/asm/uaccess.h        | 16 ++++++++--------
 arch/arm64/include/asm/word-at-a-time.h |  4 ++--
 4 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index ff3d78329be0..a78b7c9afc66 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -243,7 +243,7 @@ static inline bool mte_disable_tco_entry(struct task_st=
ruct *task)
 	 */
 	if (kasan_hw_tags_enabled() ||
 	    (task->thread.sctlr_user & (1UL << SCTLR_EL1_TCF0_SHIFT))) {
-		asm volatile(SET_PSTATE_TCO(0));
+		set_pstate_tco(0);
 		return true;
 	}
=20
diff --git a/arch/arm64/include/asm/sysreg.h b/arch/arm64/include/asm/sysre=
g.h
index 7cba1216efd2..e719ce01fd05 100644
--- a/arch/arm64/include/asm/sysreg.h
+++ b/arch/arm64/include/asm/sysreg.h
@@ -105,6 +105,8 @@
 #define set_pstate_uao(x)		asm volatile(SET_PSTATE_UAO(x))
 #define set_pstate_ssbs(x)		asm volatile(SET_PSTATE_SSBS(x))
 #define set_pstate_dit(x)		asm volatile(SET_PSTATE_DIT(x))
+#define set_pstate_tco(x) \
+	asm volatile(SET_PSTATE_TCO(x) ::: "memory")
=20
 /* Register-based PAN access, for save/restore purposes */
 #define SYS_PSTATE_PAN			sys_reg(3, 0, 4, 2, 3)
diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uacc=
ess.h
index 7f1ac7280c8d..4744acb51e2f 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -140,13 +140,13 @@ static inline void __uaccess_disable_mte(void)
 	 * kernel MTE fault. LDTR/STTR don't have this risk as they use TCF0.
 	 */
 	if (kasan_hw_tags_enabled())
-		asm volatile(SET_PSTATE_TCO(1) ::: "memory");
+		set_pstate_tco(1);
 }
=20
 static inline void __uaccess_enable_mte(void)
 {
 	if (kasan_hw_tags_enabled())
-		asm volatile(SET_PSTATE_TCO(0) ::: "memory");
+		set_pstate_tco(0);
 }
=20
 static inline void uaccess_disable_privileged(void)
@@ -298,11 +298,11 @@ do {									\
 	__typeof__(src) __gkn_src =3D (src);				\
 	type __gkn_val;							\
 	if (system_uses_mte_async_or_asymm_mode()) {			\
-		asm volatile(SET_PSTATE_TCO(1) ::: "memory");		\
+		set_pstate_tco(1);					\
 		__raw_get_mem("ldr", __gkn_val,				\
 			      (__force type *)(__gkn_src),		\
 			      __gkn_label_tco, K);			\
-		asm volatile(SET_PSTATE_TCO(0) ::: "memory");		\
+		set_pstate_tco(0);					\
 	} else {							\
 		__raw_get_mem("ldr", __gkn_val,				\
 			      (__force type *)(__gkn_src),		\
@@ -311,7 +311,7 @@ do {									\
 	*((type *)(__gkn_dst)) =3D __gkn_val;				\
 	break;								\
 __gkn_label_tco:							\
-	asm volatile(SET_PSTATE_TCO(0) ::: "memory");			\
+	set_pstate_tco(0);						\
 __gkn_label:								\
 	goto err_label;							\
 } while (0)
@@ -402,11 +402,11 @@ do {									\
 	__typeof__(src) __pkn_src =3D (src);				\
 	type __pkn_val =3D *((type *)(__pkn_src));			\
 	if (system_uses_mte_async_or_asymm_mode()) {			\
-		asm volatile(SET_PSTATE_TCO(1) ::: "memory");		\
+		set_pstate_tco(1);					\
 		__raw_put_mem("str", __pkn_val,				\
 			      (__force type *)(__pkn_dst),		\
 			      __pkn_err_tco, K);			\
-		asm volatile(SET_PSTATE_TCO(0) ::: "memory");		\
+		set_pstate_tco(0);					\
 	} else {							\
 		__raw_put_mem("str", __pkn_val,				\
 			      (__force type *)(__pkn_dst),		\
@@ -414,7 +414,7 @@ do {									\
 	}								\
 	break;								\
 __pkn_err_tco:								\
-	asm volatile(SET_PSTATE_TCO(0) ::: "memory");			\
+	set_pstate_tco(0);						\
 __pkn_err:								\
 	goto err_label;							\
 } while(0)
diff --git a/arch/arm64/include/asm/word-at-a-time.h b/arch/arm64/include/a=
sm/word-at-a-time.h
index be51e81e1f9d..dfc7203d9249 100644
--- a/arch/arm64/include/asm/word-at-a-time.h
+++ b/arch/arm64/include/asm/word-at-a-time.h
@@ -65,9 +65,9 @@ static inline unsigned long load_unaligned_zeropad(const =
void *addr)
=20
 	/* We handle synchronous exceptions so only use TCO in non-sync MTE. */
 	if (system_uses_mte_async_or_asymm_mode()) {
-		asm volatile(SET_PSTATE_TCO(1) ::: "memory");
+		set_pstate_tco(1);
 		ret =3D __load_unaligned_zeropad(addr);
-		asm volatile(SET_PSTATE_TCO(0) ::: "memory");
+		set_pstate_tco(0);
 		return ret;
 	}
=20

--=20
2.56.1.987.g2ec0ab4260-goog

