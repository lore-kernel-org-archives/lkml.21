Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516366;
	b=zeNv9URl1WDWZ1D4ZFEQ/DkDTAtNsbp5ljAvcaeJn70t0ezkrlKh3tjAp4qk6nfOOeC6
	 CG4FtTryduTI3IfIEVCO6tWSY9l1wr6gCmgrjZi7LgsWLVoBlBPHtDAN1xngiw4yr/6P6
	 Ve/6bHdiY2jwiI+qED6h8ABIHi+jHC3XeYIcnOyJ+jFyFHPo2dAMhstOIG0CoFefkAg6T
	 iU/zMcqDGk/5a3O8+jHjzfhxLixnGF6KTEKT71Bs7umLu15+HlOR+2ffwumyMytcft3Y/
	 w3+q622KXMjthaFqO0iAw4ob9JKNIL2ngFXGj1XmZyjc63ImHkVbE8eZ0FnRX+9eIPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=baGvluFCsvEbhNSOtuijOAm/HVBzzN/ANdMlTPUN7nc=;
	b=EaIjiY5nH0QZSRGORmD+3DyhLs4QRfldrCBecKlN+26XdqWEvJNLq4bZiwpn0Oa8o8hq
	 sR6QHpjnck3wgiYUGUhBSFUlncNZ4tdOymZhrqPku/+l3W+SpQImaLnf965Pbtc1ZfTCM
	 45Z7D9XXwFXHM9z41JlO9R9cr7XV1bKgEHLakT9gqk8lUJK7mWU2HEDDoj9tHI3Z8U3tq
	 +vXpTOIHx+wirP8bHwP21U61GX/QxdGqF22lcQfrph89N35wbnBRLCqPs9wc5hqLVXE65
	 aw9pacEt7AYNAsbbzqO4YdPS+E1WC0w3hYriVV+P6g/o9FSlLlIxvaYRs3qQZR3aAhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yIsFSB5y;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315AE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yIsFSB5y
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5690bc00e9so1003953666b.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516364; x=1799121164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baGvluFCsvEbhNSOtuijOAm/HVBzzN/ANdMlTPUN7nc=;
        b=yIsFSB5yiK09aYDRA2ceSEqHxBWpVBGvyb67UNrJcP5Qq+6sorLuDxw1ghCiNiM1an
         8QiiWNZL0hAotMHwIcmoZCZcwfN8XGyXOp9BPP8cr02esjblCRMfKGYjKBKOKd2gWKQn
         sppstzYxez7ekFvsnAsDAv2GSN7XeEFgGd4R5ObuWUN8qXbR5/wKJT905KRQfl3PnAuX
         8SYW7ZfreH6rj/R4lTTfvKtbeFASYtUu8aLniPveXAwymQ8DHMgZn52WAkI3C8qAk61W
         bEofNgfiNkSAlqY8GGEFE1dvolglTziiRlm8vLulfOg8qfpdSth0qU15JyqEeAQARoVd
         XdOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516364; x=1799121164;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=baGvluFCsvEbhNSOtuijOAm/HVBzzN/ANdMlTPUN7nc=;
        b=o9+bLnGk3eSwtjd42rex4b0HkN9BnS4MvX5HEJlGn5v95XESEImJIYeBbC5OhJJvh5
         O9BK2JS3k5wYhCD/blkk58l6MUnopbMTFDnUKsJxT0A8XMz5OW/rXWFPRluDI7Vf6gq2
         YoPYhj358Tkz9ae0Om4Q4u2aHHWTu5VvmsFsDPZA3xrxRcPGhW8H7YZupuVSoWi5CriR
         /LCeYaCZzjMZXRa4q7ixMkmSeGi6kZfbTbRDAmxfkCxPJOtRyqcNdqF2+CC6ALARGci2
         pV3169m/9o2NT7Kx3EJZoUGvPGs7FCbiHR7YTM935OOl5pBBnfoz09VRRWAlHxgWfq5h
         Sq8Q==
X-Forwarded-Encrypted: i=1; AL+hErFIuEkVw3oVLG6QxCxAgjNC1vLOtsfU+GFBcrKl0KENVxrFu6/ISDkhKlb7X/AiC40Ny2tDplG1uogjU/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFutaRF0iTxq1ffkLZdRXnePVceKJ1Njt9kjGGTr7IkeHJDJdNO
	Vk4IokUfzx9jR+P4L1wfQw9Uv0IBKv78J2PPblOjZwzFVhq1XSzYIu23
X-Gm-Gg: AZFdTZeIct65gNsmQnyX9J5zcookTG4oD69axI2EP3cyR8y/lYgPgKnmyVDIA/ymOQy
	t12q5nqSw+3x3XDYv/ML+1G2Sk5lcykdfbG9ic/uyOKIf+hsZc45Ov7wfqH4M68ZeXPMBgbGCt/
	1r8cFM1F4KkwrJ1DgJ2rEJzCPti2iClzqPFTQzRLGv4b72Dd2Iyj6TMT7EhGh9AcPcAkZhgy5/1
	zGaYH61ZJ25OQKyEXs5lphP2DwksWcrs3H1mEve8DOtc4OF3SRROiC/TF/Mj0jvgPAJyazMA/lI
	Rx4yW0wtGbz7FwHwCMzeYBlXzJlZeo/4mf2WO8ZL1ZSNDQC+WjN2x9bJlfJTh+cZcGLxWmScG9/
	V18CiuMc6LemDuFi/T3pteZqVdGch1f2Rdkfx3Qs4XQMWejxCRm/OfuLjaDqdZVBUkUFTgR+SEd
	qAYfzbhc7hZEy6ofBGE/QRJtNIUPcTYhOmFLgcBDs0XsbED2eu5E7RZ++a0/AG4UDsjERtpJ0tU
	wuyClh/qrbXVfBnaDtmQfESimeQwuzZLqETDUj8DhWJzscAfxRjjjYPO1+LuzB34pkbdVFg1z3H
	Cc6a8hJl9hJlewO065RowooqpJ1bNV4H9VvYOUJpp15scSQmT1IW2h4k4A==
X-Received: by 2002:a17:907:1ca7:b0:c55:9daa:8e5f with SMTP id a640c23a62f3a-c59ea92e37amr1332446966b.49.1798516364136;
        Mon, 28 Dec 2026 19:52:44 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm844758766b.17.2026.12.28.19.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:52:43 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: conor@kernel.org,
	rabenda.cn@gmail.com,
	alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] riscv: errata: use the T-Head cache operations on the SF21H8898
Date: Tue, 29 Dec 2026 04:52:37 +0100
Message-ID: <20261229035237.69657-1-matjss3346@gmail.com>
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

The T-Head C908 cores of the Siflower SF21H8898 implement Zicbom, so the
kernel uses cbo.clean and friends for devices that do not snoop the
caches. But there the data of a clean can still be on its way to the
memory after a fence, and even after the write to a device register that
follows it. The device then reads what was in the memory before.

About one of 120,000 packets sent by all four cores at once left the
Ethernet port with parts of older packets. In floods of 200-byte UDP
packets:

  without the patch                   57 bad packets of 6.9 million
  th.sync.s before the descriptor      0 of 7.0 million
  with the patch                       0 of 9.2 million

An earlier test with IPsec traffic showed that dma_wmb() or mb() in that
place do not help.

The cache operations for the older T-Head cores end with th.sync.s. The
C908 has the same instructions, so use these operations there too. They
take precedence over the Zicbom ones in the kernel. Also hide Zicbom
from user space and KVM guests on the cores that need these operations,
since they would use the same instructions without th.sync.s. This has
to be known before the ISA extensions are read, so the erratum now needs
the early boot alternatives.

Han Gao ran the same test on the C908 cores of a Zhihe A210 (mimpid
0x100d000), without a bad packet in 179 million. The SF21H8898 has an
early revision of the C908 (C908R0S2). So only do this for the mimpid of
the SF21H8898.

Suggested-by: Qingfang Deng <qingfang.deng@linux.dev>
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
An AI assistant (Claude) helped to find the bug, write the patch and
test it.

v4:
- hide Zicbom from user space and KVM guests on the cores that use the
  T-Head cache operations, as asked by Conor Dooley.
- only for the mimpid of the SF21H8898, since the A210 is not affected
  (tested by Han Gao). The SF21H8898 has the early C908R0S2 revision
  (thanks to Qingfang Deng).
- the note about the AI assistant is here now, not in the commit message.
- tested the receive path too: without th.sync.s after cbo.inval there was
  no bad packet of 8.4 million, so only cbo.clean shows the problem here.
- new numbers from a test without IPsec, which is in the thread of v3:
  https://lore.kernel.org/linux-riscv/20261221160058.4581-1-matjss3346@gmail.com/
- v3: https://lore.kernel.org/linux-riscv/20261221121140.36526-1-matjss3346@gmail.com/

v3:
- write the id of the C908 so that it fits into unsigned long on 32-bit
  kernels too, no other change (warning from the kernel test robot).
- v2: https://lore.kernel.org/linux-riscv/20261219133601.1600094-1-matjss3346@gmail.com/

v2:
- use the existing T-Head cache operations instead of a new erratum that
  adds th.sync.s after the Zicbom ones, as suggested by Qingfang Deng.
- v1: https://lore.kernel.org/linux-riscv/20261218194613.2895424-1-matjss3346@gmail.com/

On the Canaan K230 (mimpid 0x50000) Han saw no bad packet of 82 million
either, but Linux only runs on one core there, and with one core I do not
see any on the SF21H8898.

Tested on 6.18.68 on a Banana Pi BPI-RV2. On for-next I only built it,
because the SoC is not supported in mainline. I have no errata document
from T-Head, so the description is based on the tests.

 arch/riscv/Kconfig.errata           |  1 +
 arch/riscv/errata/thead/errata.c    | 17 +++++++++++++++--
 arch/riscv/include/asm/cpufeature.h |  2 ++
 arch/riscv/kernel/cpufeature.c      | 22 ++++++++++++++++++++++
 4 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
index 4f77b3c6d7fd..e64a92dde575 100644
--- a/arch/riscv/Kconfig.errata
+++ b/arch/riscv/Kconfig.errata
@@ -145,6 +145,7 @@ config ERRATA_THEAD_CMO
 	bool "Apply T-Head cache management errata"
 	depends on ERRATA_THEAD && MMU
 	select DMA_DIRECT_REMAP
+	select RISCV_ALTERNATIVE_EARLY
 	select RISCV_DMA_NONCOHERENT
 	select RISCV_NONSTANDARD_CACHE_OPS
 	default y
diff --git a/arch/riscv/errata/thead/errata.c b/arch/riscv/errata/thead/errata.c
index 6f1c683f0ec0..920be48560b9 100644
--- a/arch/riscv/errata/thead/errata.c
+++ b/arch/riscv/errata/thead/errata.c
@@ -24,6 +24,10 @@
 #define CSR_TH_SXSTATUS		0x5c0
 #define SXSTATUS_MAEE		_AC(0x200000, UL)
 
+/* the C908 of the Siflower SF21H8898 */
+#define THEAD_C908_ARCH_ID	(BIT(BITS_PER_LONG - 1) | 0x09140d00)
+#define SIFLOWER_SF21_IMPID	0x8a000
+
 static bool errata_probe_mae(unsigned int stage,
 			     unsigned long arch_id, unsigned long impid)
 {
@@ -112,11 +116,20 @@ static bool errata_probe_cmo(unsigned int stage,
 	if (!IS_ENABLED(CONFIG_ERRATA_THEAD_CMO))
 		return false;
 
-	if (arch_id != 0 || impid != 0)
+	/*
+	 * The C908 has Zicbom, but in the SF21H8898 a fence does not wait
+	 * until the data of a cache clean has reached the memory. th.sync.s
+	 * does. The C908 of the Zhihe A210 (impid 0x100d000) is not affected.
+	 */
+	if ((arch_id != THEAD_C908_ARCH_ID || impid != SIFLOWER_SF21_IMPID) &&
+	    (arch_id != 0 || impid != 0))
 		return false;
 
-	if (stage == RISCV_ALTERNATIVES_EARLY_BOOT)
+	if (stage == RISCV_ALTERNATIVES_EARLY_BOOT) {
+		/* a fence after cbo.* is not enough, so hide Zicbom completely */
+		riscv_isa_disable_zicbom();
 		return false;
+	}
 
 	if (stage == RISCV_ALTERNATIVES_BOOT) {
 		riscv_cbom_block_size = L1_CACHE_BYTES;
diff --git a/arch/riscv/include/asm/cpufeature.h b/arch/riscv/include/asm/cpufeature.h
index b89321b8181f..66036e6589a8 100644
--- a/arch/riscv/include/asm/cpufeature.h
+++ b/arch/riscv/include/asm/cpufeature.h
@@ -54,6 +54,8 @@ extern u32 thead_vlenb_of;
 
 void __init riscv_user_isa_enable(void);
 
+void riscv_isa_disable_zicbom(void);
+
 void riscv_clear_hypervisor_csr(void);
 
 #define _RISCV_ISA_EXT_DATA(_name, _id, _subset_exts, _subset_exts_size, _validate) {	\
diff --git a/arch/riscv/kernel/cpufeature.c b/arch/riscv/kernel/cpufeature.c
index 42abd59c2cca..aa7ed9d58d6a 100644
--- a/arch/riscv/kernel/cpufeature.c
+++ b/arch/riscv/kernel/cpufeature.c
@@ -35,9 +35,21 @@
 static bool any_cpu_has_zicboz;
 static bool any_cpu_has_zicbop;
 static bool any_cpu_has_zicbom;
+static bool zicbom_unusable;
 
 unsigned long elf_hwcap __read_mostly;
 
+/*
+ * Called by the errata code, also with the MMU off, when the Zicbom
+ * operations of the CPU are not enough to make DMA coherent. The kernel
+ * then uses vendor cache operations, and user space and guests must not
+ * see Zicbom either.
+ */
+void riscv_isa_disable_zicbom(void)
+{
+	zicbom_unusable = true;
+}
+
 /* Host ISA bitmap */
 DECLARE_BITMAP(riscv_isa, RISCV_ISA_EXT_MAX) __read_mostly;
 
@@ -1255,6 +1267,16 @@ void __init riscv_fill_hwcap(void)
 		}
 	}
 
+	if (zicbom_unusable && any_cpu_has_zicbom) {
+		unsigned int cpu;
+
+		for_each_possible_cpu(cpu)
+			clear_bit(RISCV_ISA_EXT_ZICBOM, hart_isa[cpu].isa);
+		clear_bit(RISCV_ISA_EXT_ZICBOM, riscv_isa);
+		any_cpu_has_zicbom = false;
+		pr_info("Zicbom disabled, vendor cache operations are used instead\n");
+	}
+
 	/*
 	 * We don't support systems with F but without D, so mask those out
 	 * here.

base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
-- 
2.47.3

