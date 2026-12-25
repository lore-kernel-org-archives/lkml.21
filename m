Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174408;
	b=ZfQ7VY8qcpCZLWT1VeKbFOJTcXgV32PBJ0OSBIEdXoMmxyremb4l7oQNkx1yxxPFhNdR
	 nSwV6cuWlg86u/DXhlpKos0pNOG7qNaz+LBHviR1GZwmacXTYwFvjvjqKWir7TSYnovoi
	 r8hcjheCG2i7XJeAiwQYv3/N60mMQ92b/HltPmAE2gV5MWKunKy7cQ5i8HOM8CP2B6Ux2
	 wTj5CvAA64YodWXCtMr2AWYq/RcOZAE9Oe16FUK49Abw5eOutKacyaVol4gym8wJF0XWh
	 nXnICt4EsaOjLzFaCTH/JHhn2slOGIsbP9nbhPQx2Ojr76JkdgmNOwM9VgwaLVLTUmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFyKyQ2Od9DxCtwGX8YWLO562+Jkg95UagH8Figo1ak=;
	b=MdYX3EU8nRHWqP0tqrvWZscbTUVpuFc0DYLwfDmRpdawAPFSH4xntMpz1V0V8YLPypib
	 OcJug6PWZjLTvo5woYQE189Jvw7RsmLaOZhz+8+u8rytvsQIfO6RT3LTrNkBiLd5zLb4c
	 /xZeiJbFdN/S4He+DMoLqvYWU41fGnEEctHv7X72hKny5f8bAlp+sXWjqKUIwe2cdrj8n
	 xZgyTbZSkZFB9lhYsNQi0d4863OqgBAiHM0T9gDmJMp0sOcp+wvUJH6jgMeqcAEr5nScd
	 Ym+4Gv079mCsH/dGGzLBTm6RN/k2JFqzP6HBYeP6+o38fvQvyLDNJ3OrpeFgxejlDdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=k8AeBeUf;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E5A606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E5A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=k8AeBeUf
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4206568eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798174408; x=1798779208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFyKyQ2Od9DxCtwGX8YWLO562+Jkg95UagH8Figo1ak=;
        b=k8AeBeUfifoMtf9hFy7UCaKniJcaWR2y8JiL7vocyjbk2Xw/cWPfaZafKDVq7FPsfB
         XlHl+kRUVZ7UBo/ISPffsRVwa1r/indoZOTbCp/MAqowxmjiYwjEvhWs+s1BQCWLqhLo
         4Ga6o2CJ5WRW6jH5HX4q/E7WP5E4hYA1xb4yK+QHIu07OIkq1s9RmAu66zMEEUxiWUpf
         w+XwJAxY3fTRmOK8spDwUq8/XZC8wjPWAEzk7cvl7D8W29JVcv36NgaFX/w08R3f5He/
         RqYQsqTtrj8w8NE2oLd9J/V//jfkXzTEKqcfgRQyaGeV94IGACtISDJ96HM2RzsVXPDu
         iBMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174408; x=1798779208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFyKyQ2Od9DxCtwGX8YWLO562+Jkg95UagH8Figo1ak=;
        b=znsarjFk3teebcyqWW7dsaSA85V80alikzUWxKCrOYMG9HVnBmN4rDMO2nlEnCa89E
         BNFWX/TAPymFBLHiiFaMEmHRhlxSLUzCawF12KkIpBpY8YCTNwB4FWCYsSrc9SpYakZm
         c7EanW9aoCrMlhuZJuWMKwTnK1gX4yT91PUYYHf32BMSXaYZHoueybcgvKUorVlsrmF2
         0LLlD8249xbxUeJtuyjjnZkxJHNpqHYWsZiUZnYSIICIciIx/rTgH+YfmBP/Lw2ToIkZ
         z0mUT2sY2E70qT4QFofJwyhPPc4/qdoGwacwCHJ0cwJjqgyY8wRa33/YOAqz7l72N6QQ
         9+HQ==
X-Forwarded-Encrypted: i=1; AL+hErF42MU4KzbIvqFHJS/9Hm17b6vQdDG2X9dWiWxitbQj5Rs4JnNSCEOLWXu99uXXSLE+rf9mqsqXgViNlZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uESLCQB5kfYk9azh0G3znUBfdIBwHAwxcR1qJF/C8qB5t9JOmLU
	aQrk/dcrf2alHrVZgV8WGYHJklnfLFRPBTl0WWJA7iTjrT88seomoOmtf6yjmhBN9uY4jiu32FQ
	bofhh9plFBA==
X-Gm-Gg: AZFdTZcBuLhv964dtsJTP++EYn0wHXS/MAndy3JHXJjOJYWPxTY3Nj15SuPleayqsS7
	T1j24SNdbSDLoXuc6ha9jFkL9FtkEedobZC5wb4wcNv+M9FNTitmRQNaaxTPAjgQekw5J4G42LG
	9q9GHnvsb6Dn1DsYLtTv8HS1umIU+wiiz3KPBkWmq7y5U+EjmBVFI9eVV8C8VZ9aHOIH62VSgiU
	PZw9Psa63RvQBkGpGeJsN+WUnMVrgtJQ2h6ydqm5JolaLnmQ80jefpPmBoW2AR3j1/kwcFv8zVE
	ni7ICcAOb1TNkxzk6FEPXmnboCLg0VGwykue/jshbUaitPK775f7c6iB1hMefaL7rXh+kH1NA0O
	Uwr0tloIRBr+ipW/4vWw9jJaCazODQAdcG+6m2lQK/YvXcZHWr2UDaW5G+wcaobA5b9+p7OWQIy
	0XZKcpe6t4DurgMgdKiIbTGLY8IzKdEqbZ000n+Moq/5txzSH2AapJraRQBUfaOYU86XkCV3fo2
	BTrA9hMhCvWVTSiS74P+i2NppWCrfWnfuHmz5oAs7HzHoA5t4+b7EbfDVxzQpVDajdQfps/zlgD
	R/DHgCxL1eHac+bxeEKbsGyzB/2eFexlC1WsbIYhJNpQl4FDqXLJgUPr421wZIzbiAmkwF5Olii
	JFLk2qGjSfqlHP7cTH2yYpVXtBlLcbmCDY5Y=
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr15521732eec.1.1798174407584;
        Thu, 24 Dec 2026 20:53:27 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm56322467eec.17.2026.12.24.20.53.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:53:27 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 1/4] riscv: lib: Implement memchr() with Zbb word scanning
Date: Fri, 25 Dec 2026 12:53:06 +0800
Message-Id: <20261225045309.91635-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261225045309.91635-1-cuiyunhui@bytedance.com>
References: <20261225045309.91635-1-cuiyunhui@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a Zbb word scan to memchr() for buffers of at least 64 bytes.
With an RV64 C prototype of the scan, time per entry fell by
about 5% when find listed a bindfs mount containing 4,096 entries
with 224-byte names.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/string.h |  6 +++
 arch/riscv/lib/Makefile         |  3 ++
 arch/riscv/lib/memchr.S         | 79 +++++++++++++++++++++++++++++++++
 3 files changed, 88 insertions(+)
 create mode 100644 arch/riscv/lib/memchr.S

diff --git a/arch/riscv/include/asm/string.h b/arch/riscv/include/asm/string.h
index 764ffe8f64797..6d50bec9d5684 100644
--- a/arch/riscv/include/asm/string.h
+++ b/arch/riscv/include/asm/string.h
@@ -20,6 +20,12 @@ extern asmlinkage void *memmove(void *, const void *, size_t);
 extern asmlinkage void *__memmove(void *, const void *, size_t);
 
 #if !(defined(CONFIG_KASAN_GENERIC) || defined(CONFIG_KASAN_SW_TAGS))
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB) && \
+	!defined(__DISABLE_EXPORTS)
+#define __HAVE_ARCH_MEMCHR
+extern asmlinkage void *memchr(const void *, int, size_t);
+#endif
+
 #define __HAVE_ARCH_STRCMP
 extern asmlinkage int strcmp(const char *cs, const char *ct);
 
diff --git a/arch/riscv/lib/Makefile b/arch/riscv/lib/Makefile
index f668b98970bda..288a70a14bad0 100644
--- a/arch/riscv/lib/Makefile
+++ b/arch/riscv/lib/Makefile
@@ -4,6 +4,9 @@ lib-y			+= memcpy.o
 lib-y			+= memset.o
 lib-y			+= memmove.o
 ifeq ($(CONFIG_KASAN_GENERIC)$(CONFIG_KASAN_SW_TAGS),)
+ifeq ($(CONFIG_RISCV_ISA_ZBB)$(CONFIG_TOOLCHAIN_HAS_ZBB),yy)
+lib-y			+= memchr.o
+endif
 lib-y			+= strcmp.o
 lib-y			+= strlen.o
 lib-y			+= strncmp.o
diff --git a/arch/riscv/lib/memchr.S b/arch/riscv/lib/memchr.S
new file mode 100644
index 0000000000000..d7ac3f1643965
--- /dev/null
+++ b/arch/riscv/lib/memchr.S
@@ -0,0 +1,79 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <linux/linkage.h>
+#include <asm/alternative-macros.h>
+#include <asm/asm.h>
+#include <asm/hwcap.h>
+
+#if __riscv_xlen == 64
+#define REPEAT_BYTE_01	0x0101010101010101
+#else
+#define REPEAT_BYTE_01	0x01010101
+#endif
+
+/* void *memchr(const void *s, int c, size_t n) */
+SYM_FUNC_START(memchr)
+	andi	a1, a1, 0xff
+	li	t0, 64
+	bltu	a2, t0, .Lbytes
+	ALTERNATIVE("nop", "j .Lzbb", 0, RISCV_ISA_EXT_ZBB,
+		    CONFIG_RISCV_ISA_ZBB)
+
+.Lbytes:
+	beqz	a2, .Lnot_found
+.Lbyte_loop:
+	lbu	t0, 0(a0)
+	beq	t0, a1, .Lreturn
+	addi	a0, a0, 1
+	addi	a2, a2, -1
+	bnez	a2, .Lbyte_loop
+.Lnot_found:
+	li	a0, 0
+.Lreturn:
+	ret
+
+	.option push
+	.option arch,+zbb
+.Lzbb:
+	/* Align the pointer using bytes from the start of the buffer. */
+	neg	t0, a0
+	andi	t0, t0, SZREG-1
+	beqz	t0, .Lword_setup
+	sub	a2, a2, t0
+.Lprefix:
+	lbu	t1, 0(a0)
+	beq	t1, a1, .Lreturn
+	addi	a0, a0, 1
+	addi	t0, t0, -1
+	bnez	t0, .Lprefix
+
+.Lword_setup:
+	li	t1, REPEAT_BYTE_01
+	mul	t1, a1, t1
+	srli	t2, a2, LGREG
+	andi	a2, a2, SZREG-1
+	li	t3, -1
+.Lword_loop:
+	REG_L	t0, 0(a0)
+	xor	t0, t0, t1
+	orc.b	t0, t0
+	bne	t0, t3, .Lmatch
+	addi	a0, a0, SZREG
+	addi	t2, t2, -1
+	bnez	t2, .Lword_loop
+	j	.Lbytes
+
+.Lmatch:
+	/* A matching byte is zero in the ORC.B result. */
+	not	t0, t0
+#ifdef CONFIG_CPU_BIG_ENDIAN
+	clz	t0, t0
+#else
+	ctz	t0, t0
+#endif
+	srli	t0, t0, 3
+	add	a0, a0, t0
+	ret
+	.option pop
+SYM_FUNC_END(memchr)
+EXPORT_SYMBOL(memchr)
-- 
2.39.2 (Apple Git-143)

