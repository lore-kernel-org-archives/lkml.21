Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623195;
	b=jPfgObvqHK6IxU3k8L/yJKMvRWBQAQo2BN/gSL/9bcr0/COrk09PFe6XbWE8//jvYnpw
	 XMCnsGpyu+Q/KdY7835gIUHtMC+0pdLYruBeXDwmpXymZpAx1gZkBX/rpkjLsZzn6pYwL
	 DvM0i0bRbxPdDEy4m4AmgrJEcskJBvOJjeIVFgpdyuKXcBq185r3A4fJwYkqsGPWspaLx
	 EK8zvCT0miWCny/1tKozkqGYeb4kgSXAUoq0Av2uy9kY+IloIV0qAhFkHdaigOylXiwOa
	 CVPPKKSO40ejN3ubMSB1SgLYIP1q/EO8GBy4anDmfKt6g4CgIqTcLLgPm8LBJ2hPtmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o1xKltvi9ZKEfvPm80aDDchau97ca9Hk6f1BRGLK+lo=;
	b=5enUEbz0xH4iGvJoAu8JIpVyqxa9GDqWfuaPhWNrsGI8CcLSlqA7NmbatXvBbBFgonUU
	 30OuvOF5OVX4vEtz5u+0kV5nPyAwBbCx6qtfNrQJVOk5Wo/Uwu8rDlID0jPir06FFcV1G
	 WUQjCTll+O/bE8d4hK60HX2MEdbhrJtfjuudHniqNNYrV/PTbK6FdJBWxX+7NR5K2R+ic
	 ABVgMnouDKvCx9keebeOuIhd1GP0udZlrReZQou3c76+o/5v/koQdeZRl7/tSR/JjhH4f
	 uvMTH0Mw5/Mje1LIXD7R0XpwAn8FT0oYzoR5AnPV+y6ABTgjk51QVw6deTuV+WnE6aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8FvverD;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DDA606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DDA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8FvverD
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c516a574bffso409452566b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623193; x=1798227993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o1xKltvi9ZKEfvPm80aDDchau97ca9Hk6f1BRGLK+lo=;
        b=j8FvverDamg8B6KnGw8WoaWBK6VoTqpYEBpdJtAohIt0tajAV4Rv6VvFv5WXOuSXjt
         Svtio1Vmh3KNzim8GMCUm5DFz1xk2Im+kxF+zjlLYgOGosilfzlGD2UDoJsOMjNwRB5h
         Yz66incHyNamsMyZAGR8VVAufkFBQQHMpVvUICoUr9z70+Qe/FWsPp/RQzmgbPJftV1w
         6bgvIRqpQIOxyYOduwGLxDvf7E26WflK0ZuKZTsoKBSfygVykYJATg2ArIEDZ7RUWNdR
         uvo8yN+D+8zKZiSt25R0Nnala/nfUcLXMW2jersE/mn+aaLuE+JNzqQlJDgCmMrlpjSC
         V+sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623193; x=1798227993;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o1xKltvi9ZKEfvPm80aDDchau97ca9Hk6f1BRGLK+lo=;
        b=Wy+DjZ2LlP12SYnZj5TO1MMc571t4jg8Vc86HZ1SkbrK9puOnfc44fLpGp6HXbbF6J
         z9Nrkz1/3yb5t6tT01JWswQBTxCCIKjjgXPvO2Sk1C8x3h3MrtFGuyp7FNiRYq1Tze7Y
         s1wTaWsf4ljjxf/N2dbyHc717UYI8h131JMGrlBBFsbJ53wq1oZ4WaexqRavNH/EfL9J
         SyPozRtCYCuTdJQZIuKE5UpIn/Znm0sdAlA14/h4uShknNhgyjlY/otKXGYUqkkqBk0R
         XBGfdSugo+GDusOYNhcgNTq+ausk5iOSIoOhpBBwerWYqKLn4stp5R9rJW/WrF5o8g+g
         jvBA==
X-Forwarded-Encrypted: i=1; AL+hErGR2YNF5ekyZvzzPIef9FGYeY7BmB5fFO4FAWUYOOSCh2JJEggU3iSLSRCnmUMJAdsBB/7rMOpSIgCJRBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6G8myPxKvjfva3CIgqE3JD4aEu6fvdu7yQ28ahLy9NJkIFj/L
	Mm+Blg27jJAp5xHp73Z9lfVakgE0POKsVTq+SvG5t/dWOnmeJljeXP434yFfxxbfwDc=
X-Gm-Gg: AZFdTZcGq2psMFK6YGQA0ig63EWyP3ehTwUUEACjJbo6BhLbH7h9HPlrljGdKmXxrjR
	vucweaOhX701IYlj6cBf3/CdG/LYVQlEMP8rSdlR0/GyK0Pauo9KlHVLb0UE7WAah2yVqiee2qe
	hysWjRhIcEw7VCO8lf7HUY1p5Gw1JlsNX7Rq20+0Ve5fEFy/N9AfjINN1ZraLhbf/ZOwwKf4yqh
	Wu81LSxFWj+w/h9JR/V2WXYAWyxxcYJgsq8vT8wOP5+to99HIa6IVViMUJUAGYKN1QOl01id6Zc
	9lxbPvdSZ++fYcTWa8F00mhZ2hc/dEnwIxEayiyPchrNcXN94NIcsZsknTLo/naW/AeJSb4tkMw
	d3oWnd5g/f+125G7uFGZwXHaBsogk+nUryhxk7KwohVQyFdJQiDzzb1yuVNgB2AExOCETvFgbfD
	8Y/3i9xYvJq99gbncpGQGdVf807qS0yGTwC52B976gv8NDdmqr1tUbaI8WGg1U0XRUigESkaWBc
	KY6nj65xw58vQsiesWcLCows732jBdt1InYTAHYyC1H4Yh8mdzBNyIRU7pXzjl21JHAKv1rPUEF
	I9aC8fA9wejmMrIX7A0oz0tMFlvErBjdlBEv3kWFiGxvVooKl6a3a9sIbA==
X-Received: by 2002:a17:906:478e:b0:c50:5275:fb97 with SMTP id a640c23a62f3a-c56a37a2f40mr445694566b.47.1797623193316;
        Fri, 18 Dec 2026 11:46:33 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.224])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c089cd56sm77575866b.44.2026.12.18.11.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:46:33 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] riscv: errata: wait for cache operations on the T-Head C908
Date: Fri, 18 Dec 2026 19:46:13 +0000
Message-ID: <20261218194613.2895424-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The C908 implements Zicbom, so the kernel uses cbo.clean and friends for
devices that do not snoop the caches. But on this core the data of a
clean can still be on its way to the memory after a fence, and even
after the write to a device register that follows it. The device then
reads what was in the memory before.

On a Siflower SF21H8898 about one of 140,000 packets sent by the CPU
left the Ethernet port with 16 to 200 bytes of old memory contents.

In floods of 200-byte packets, with this between dma_map_single() and
the write of the descriptor:

  nothing     23 bad packets of 3.4 million
  dma_wmb()   13 of 1.4 million
  mb()         8 of 1.4 million
  th.sync.s    0 of 2.0 million

The cache operations for the older T-Head cores end with th.sync.s
already. Do the same after the Zicbom ones on the C908. With this patch
there was no bad packet in 2.9 million.

An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
I found this with IPsec: the bad packets failed the integrity check, and
a capture showed old plaintext, or parts of older packets, where the
ciphertext should be.

Tested on 6.18.68 on a Banana Pi BPI-RV2. On for-next I only built it,
with and without ERRATA_THEAD, because the SoC is not supported in
mainline. I have no other board with a C908 (such as the K230) and no
errata document from T-Head, so the description is based on the tests.

 arch/riscv/Kconfig.errata                    | 14 ++++++++++++++
 arch/riscv/errata/thead/errata.c             | 17 +++++++++++++++++
 arch/riscv/include/asm/errata_list.h         | 14 +++++++++++++-
 arch/riscv/include/asm/errata_list_vendors.h |  3 ++-
 4 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
index 4f77b3c6d7fd..98487cbfca3c 100644
--- a/arch/riscv/Kconfig.errata
+++ b/arch/riscv/Kconfig.errata
@@ -154,6 +154,20 @@ config ERRATA_THEAD_CMO
 
 	  If you don't know what to do here, say "Y".
 
+config ERRATA_THEAD_CMO_SYNC
+	bool "Apply T-Head C908 cache management completion errata"
+	depends on ERRATA_THEAD && RISCV_ISA_ZICBOM
+	default y
+	help
+	  The C908 implements Zicbom, but a fence does not wait until the
+	  data of a cache clean has reached the memory. A device that does
+	  not snoop the caches can then read stale data.
+
+	  This will add the T-Head instruction that waits for it, th.sync.s,
+	  after the cache operations.
+
+	  If you don't know what to do here, say "Y".
+
 config ERRATA_THEAD_PMU
 	bool "Apply T-Head PMU errata"
 	depends on ERRATA_THEAD && RISCV_PMU_SBI
diff --git a/arch/riscv/errata/thead/errata.c b/arch/riscv/errata/thead/errata.c
index 6f1c683f0ec0..aad22defd98b 100644
--- a/arch/riscv/errata/thead/errata.c
+++ b/arch/riscv/errata/thead/errata.c
@@ -24,6 +24,8 @@
 #define CSR_TH_SXSTATUS		0x5c0
 #define SXSTATUS_MAEE		_AC(0x200000, UL)
 
+#define THEAD_C908_ARCH_ID	0x8000000009140d00UL
+
 static bool errata_probe_mae(unsigned int stage,
 			     unsigned long arch_id, unsigned long impid)
 {
@@ -127,6 +129,18 @@ static bool errata_probe_cmo(unsigned int stage,
 	return true;
 }
 
+static bool errata_probe_cmo_sync(unsigned int stage,
+				  unsigned long arch_id, unsigned long impid)
+{
+	if (!IS_ENABLED(CONFIG_ERRATA_THEAD_CMO_SYNC))
+		return false;
+
+	if (arch_id != THEAD_C908_ARCH_ID)
+		return false;
+
+	return stage != RISCV_ALTERNATIVES_EARLY_BOOT;
+}
+
 static bool errata_probe_pmu(unsigned int stage,
 			     unsigned long arch_id, unsigned long impid)
 {
@@ -178,6 +192,9 @@ static u32 thead_errata_probe(unsigned int stage,
 
 	errata_probe_cmo(stage, archid, impid);
 
+	if (errata_probe_cmo_sync(stage, archid, impid))
+		cpu_req_errata |= BIT(ERRATA_THEAD_CMO_SYNC);
+
 	if (errata_probe_pmu(stage, archid, impid))
 		cpu_req_errata |= BIT(ERRATA_THEAD_PMU);
 
diff --git a/arch/riscv/include/asm/errata_list.h b/arch/riscv/include/asm/errata_list.h
index 6fdb445c0f45..f34bb5d59800 100644
--- a/arch/riscv/include/asm/errata_list.h
+++ b/arch/riscv/include/asm/errata_list.h
@@ -135,7 +135,17 @@ asm volatile(ALTERNATIVE(						\
 #define ALT_THEAD_PMA(_val)
 #endif
 
+/*
+ * On the T-Head C908 the data of a CBO can still be on its way to the memory
+ * after a fence. th.sync.s waits until all cache operations have finished.
+ */
+#define ALT_THEAD_CMO_SYNC()						\
+asm volatile(ALTERNATIVE("nop", ".long 0x0190000b", THEAD_VENDOR_ID,	\
+		ERRATA_THEAD_CMO_SYNC, CONFIG_ERRATA_THEAD_CMO_SYNC)	\
+		: : : "memory")
+
 #define ALT_CMO_OP(_op, _start, _size, _cachesize)			\
+do {									\
 asm volatile(ALTERNATIVE(						\
 	__nops(5),							\
 	"mv a0, %1\n\t"							\
@@ -149,7 +159,9 @@ asm volatile(ALTERNATIVE(						\
 	: : "r"(_cachesize),						\
 	    "r"((unsigned long)(_start) & ~((_cachesize) - 1UL)),	\
 	    "r"((unsigned long)(_start) + (_size))			\
-	: "a0")
+	: "a0");							\
+	ALT_THEAD_CMO_SYNC();						\
+} while (0)
 
 #define THEAD_C9XX_RV_IRQ_PMU			17
 #define THEAD_C9XX_CSR_SCOUNTEROF		0x5c5
diff --git a/arch/riscv/include/asm/errata_list_vendors.h b/arch/riscv/include/asm/errata_list_vendors.h
index 02b5ab0d23a8..a3b13771a2c5 100644
--- a/arch/riscv/include/asm/errata_list_vendors.h
+++ b/arch/riscv/include/asm/errata_list_vendors.h
@@ -19,7 +19,8 @@
 #define	ERRATA_THEAD_MAE 0
 #define	ERRATA_THEAD_PMU 1
 #define	ERRATA_THEAD_GHOSTWRITE 2
-#define	ERRATA_THEAD_NUMBER 3
+#define	ERRATA_THEAD_CMO_SYNC 3
+#define	ERRATA_THEAD_NUMBER 4
 #endif
 
 #ifdef CONFIG_ERRATA_MIPS
-- 
2.47.3

