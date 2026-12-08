Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741868;
	b=EW/8KhYKVhwuA3Dr1lZNs+X/ZN+bKWA8hSGvCtOGnAWmwYeCtMyJui0T8xMcNhqrLpHD
	 Rz9fi+rryGh3y3eJ8mGeB0yoXznSrYzyy942v3H6FoXkK+KJADXH7BnCuxNR382jZ4enN
	 b23BEsWdwuc9Bntl2I9ihj+xfz5ocY0mQgr3usDOCEogAko6gpxZjtfVBVIH7UUhO/HCh
	 BtgxCNDYV56HP6Zl/ZlpcnfS7RduJLcLkzAG/dYRPJ0XuNUiWvM1eMwP+xu/ftABTKbet
	 v+BqgKwKotc0El0K+xB+7JdgFFJZXOaFVWYSx14/JP6ztSHjjXpVxJHXyMcOwmfRCBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EVeynIFdhlo5b0re/2CZ/Zoo67FnaTeL91/uUr5Lanc=;
	b=aOt76MI27Yf5jQBG5tqq5hFuzF7FsNzX6M9l5PDcW6uQtaalcnZOjaK/gYG9N2XFbxXx
	 QbQHx8wuCuFWfWnSnCEkb7aHHYyzLJZoiipK0cxv6WrSjOlb/Wk8sOQt2TXxF5E/MpeBo
	 3dbt58BMbDnScbOXQ2rQ1i8lDzTQ8oKUse8BM8Pchd8CEeQcy6FOUfrNIGhHHGh5Zv561
	 EwCqIqVv5EjCRKhm3WwpDFijfpQLVCB61YxBZ1lVAprqVXGI0O7WkYUJGwDWw/kewOqBf
	 0IYqWqydhrzOIg3Ekb/9Qt+tvDRbQ4UyW6L+3MLt8NQCL5hT+pAaW+AFjrCjuN0Kwvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="aqbJf/YK";
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288EA606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288EA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aqbJf/YK
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc0a182ed9so5093685e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741866; x=1797346666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EVeynIFdhlo5b0re/2CZ/Zoo67FnaTeL91/uUr5Lanc=;
        b=aqbJf/YKX6qHkNhVEFO9WvUHcdwUAXYZM8976XyxllhLaBGk7bKxzY2d+usit2vtpG
         X+hIrjtJ5BqdDKngZ5OCURx1ITRgcG/IJI3AvJIeS+acX+WAhBY2Hgwv247zmbaS6Moo
         qx/hCbQVcE1LJEFuM5Nuh2eqPA0MPZ8Gz0Gc5rB014Wj9zg0EpWcd0Q3HLZhGyEKsFdF
         RxJeYeNLJt2s6MBW2z/ZLL46Vt27q1RWfj/puRGQh2E7ji/6mHKbQUuaPcgujnOpAi66
         imuaguAob9moMPgMB1IgVrpZ0FGOl4jp5w4luvGjZotkXKLsSBfHz1q1VzQnt1S5vs/W
         l/Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741866; x=1797346666;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EVeynIFdhlo5b0re/2CZ/Zoo67FnaTeL91/uUr5Lanc=;
        b=eC40M6FkvkvaODYgZ0KAW/ZPwbol3mdaznKFmo/hciDwugs4jSJJvJSjSbxrSYI6PV
         H2x74u9f6ugi2+6tblUH7ks1sfXJWKV7pbb0GDOyKMzMdqZ5bNEz4ikpBFZKggjQn9bF
         s3cDJCTs7ulX3fjcQC37tZXAGwo9kIcQxH8j1Qvqa8NxYoHkMvR1AGvbFsE67BwAMbFm
         +W56Hdlf2RH/vmPdmIdlgfURCioa8Yfe7zLMFyXVlfA2j2bBuxjeCRNelTR+hinc1O7h
         dsiH0/LxJB+ZSzcUQVbt1OPwhPpTPCE8eo7RpurkMIaHU+TOzT8uHmkudMfXtzs4Pf9/
         VUoA==
X-Forwarded-Encrypted: i=1; AL+hErGXwzk3lI7KhXnAnRxlV50YP3HnezOi5O6dYyPDybtcl4MA1UrDXDQNP8FxfalGgkxwMTuIgFNdUwQb278=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zTKcgFSGIdIMy6POxOiL07ariRklb155XjC0o1rionhGNsK9i
	FpFi30V0iHHCU5pwtLru/6TVdd2TxQ9f76Xyva1ae7OqbkmMqccC28Ufk5CwO/Dh6snYcbjzhpH
	nFg==
X-Received: from wmjl3.prod.google.com ([2002:a7b:c343:0:b0:4bb:76bb:3497])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:3113:b0:4bb:6f41:39be
 with SMTP id 5b1f17b1804b1-4bbeb8b1578mr307792875e9.15.1796741866438; Tue, 08
 Dec 2026 06:57:46 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:48 +0100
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
Message-ID: <20261208-mte-better-tco-v1-2-58c53f87610a@google.com>
Subject: [PATCH 2/8] arm64: Skip TCO toggle on uaccess with EL1 MTE off
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

PSTATE.TCO toggling can be expensive but uaccess_*_privileged() (used in
futex(), for example) were doing it unconditionally when built with
KASAN_HW_TAGS and running on MTE-capable CPUs. This was unnecessary when
'kasan=3Doff', adding overhead despite the care taken to keep TCO set in
mte_disable_tco_entry().

Instead, only toggle TCO if EL1 accesses risk triggering tag faults.

Name the new helpers by following the example of __uaccess_*_hw_pan().
Specifically, this favors a simpler terminology ("re-enabling MTE")
over confusing double-negations ("disabling the override").

Relocate the comment explaining the use of TCO during privileged uaccess
out of the KASAN header and next to the code it documents.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-kasan.h | 17 -----------------
 arch/arm64/include/asm/uaccess.h   | 21 +++++++++++++++++++--
 2 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/include/asm/mte-kasan.h b/arch/arm64/include/asm/mt=
e-kasan.h
index de910f1c19e1..5b834dfb7588 100644
--- a/arch/arm64/include/asm/mte-kasan.h
+++ b/arch/arm64/include/asm/mte-kasan.h
@@ -34,23 +34,6 @@ static inline bool system_uses_mte_async_or_asymm_mode(v=
oid)
=20
 #ifdef CONFIG_ARM64_MTE
=20
-/*
- * The Tag Check Flag (TCF) mode for MTE is per EL, hence TCF0
- * affects EL0 and TCF affects EL1 irrespective of which TTBR is
- * used.
- * The kernel accesses TTBR0 usually with LDTR/STTR instructions
- * when UAO is available, so these would act as EL0 accesses using
- * TCF0.
- * However futex.h code uses exclusives which would be executed as
- * EL1, this can potentially cause a tag check fault even if the
- * user disables TCF0.
- *
- * To address the problem we set the PSTATE.TCO bit in uaccess_enable()
- * and reset it in uaccess_disable().
- *
- * The Tag check override (TCO) bit disables temporarily the tag checking
- * preventing the issue.
- */
 static inline void mte_disable_tco(void)
 {
 	if (!IS_ENABLED(CONFIG_KASAN_HW_TAGS))
diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uacc=
ess.h
index 9f5bd9c69c24..fbd848955fb3 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -16,6 +16,7 @@
  */
 #include <linux/bitops.h>
 #include <linux/kasan-checks.h>
+#include <linux/kasan-enabled.h>
 #include <linux/string.h>
=20
 #include <asm/asm-extable.h>
@@ -132,9 +133,25 @@ static inline void __uaccess_enable_hw_pan(void)
 	asm(ALTERNATIVE("nop", SET_PSTATE_PAN(1), ARM64_HAS_PAN));
 }
=20
+static inline void __uaccess_disable_mte(void)
+{
+	/*
+	 * Privileged uaccess uses TCF so a bad user address tag could trigger a
+	 * kernel MTE fault. LDTR/STTR don't have this risk as they use TCF0.
+	 */
+	if (kasan_hw_tags_enabled())
+		asm volatile(SET_PSTATE_TCO(1) ::: "memory");
+}
+
+static inline void __uaccess_enable_mte(void)
+{
+	if (kasan_hw_tags_enabled())
+		asm volatile(SET_PSTATE_TCO(0) ::: "memory");
+}
+
 static inline void uaccess_disable_privileged(void)
 {
-	mte_disable_tco();
+	__uaccess_enable_mte();
=20
 	if (uaccess_ttbr0_disable())
 		return;
@@ -144,7 +161,7 @@ static inline void uaccess_disable_privileged(void)
=20
 static inline void uaccess_enable_privileged(void)
 {
-	mte_enable_tco();
+	__uaccess_disable_mte();
=20
 	if (uaccess_ttbr0_enable())
 		return;

--=20
2.56.1.987.g2ec0ab4260-goog

