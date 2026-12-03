Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306171;
	b=xDA9InoPIbQohcOh5GXcnj4mLLCdfjDvgna6QQ6RU4Hteg3ODA1To9Xf/tmlITGVvEBo
	 xVWRN8X73R3yDweshju1+ZB3HHcB7xxvzHuf6RSzXS4UQNKyRPPu+DMhTYCO/arCV0dWI
	 d/Utii3OOihP1RmFAFyXTFb80FECTi7VqWnB+up4i7hFnji0nBxo16TxhQe/7uJUWKyFv
	 KLjp9WQVy1jl9y59h1sn4dpg5WFGyRuWO9cboAQJf0F6mlMx4G9Bp2ng6J2sQslLUNAAX
	 4vXjqtwkIWmT0Kx6xODc/4HgXci3/VB6S3zDsNunD5Ng/9xrLRyuf7V9I13ZYdeBTFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
	b=kEPwrfTJ5yt6dpgzSEH3jLwWp5O4Mr/LBsXSk1RFHqvdYGCJytN+rxB3kSAXnqUX9xp9
	 U6wzUWxNLpsXS9fawgKnB63fOF3LmCZ5fry9fEea66/nJaMRLu3cdnQGWXJr4vzxDgOQP
	 vv15/TPNhzMK67Dhx5v/kNBJSyuDSaRB5P+wZTnnyuKf3n/odm8ZEZVlUv6mzHxl/Fqpl
	 vbR8hCY16etGAQNqgWFQGOgYaw5cQ9hYHKxGBRYEQU3Ys3GIaFZOHfD3GcRJuh7IpCERH
	 PrSYWf6icqJcpk7MhdMjYZ7bPEnjwugoWoJgfK59Qa04z0a0F8b+kmOIY0N7NwCB5Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="b/i+ORzw";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B29E606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B29E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=b/i+ORzw
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1186c9e40so297785a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306170; x=1796910970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
        b=b/i+ORzwkZGJnu6upH4006nDVvtng2AO6WPJTtz84cvKbEOcPAYB8ExRY1xIKcIss0
         EWhZJpnLf+7FwqwfUD62x5J0FeUAVR35nr5YMccXHGMsc6mmezyUciNFYod5l/dNadJt
         NvF64lihFUm5aSNsJKgt/M1dyi05Dj6eebLpBY2UL4rTsGeXafbXeqHV7oYviNupLi2q
         gCrUyiX0QF23+yaCdD8oT0YuVJP9D10M2eIqIXK68PpiRBF16BDvWW9MqP1zEdO738KY
         IVsh9OeLNEXoOA6e72k1XuXEZJMArEmf0LROg/jumhz2RBJUrooGFuAqNMZNx7hpKJ0A
         7dHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306170; x=1796910970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
        b=smlsCqP/c4vk8FQyUgxlH2xF7aoT94g2l5awWh8cUNqKwCbgwx61mKpnmZUodQVtQ2
         l9d2oqEb/sSId/hB6JbUys8om8g8Dzm5ohGks+VjfTEjWwq2bHDvaRldXZSJnEmj542d
         aFDY7ciNEC/w4ML75A+5BsGKgCPRQ/KLA+hhnEZNAjRR20lhC9NU5KByLfznp4BIcE/5
         mWs7IwKKSNK6MCbqHdBCGOgmG2vrHGZUKrdA0lNS9QYZbyAk/rkzgOp0vlWzn8l7aAhs
         Q+iJHtoBE1jQXIwb6bczqEcpOPKgXv4Ia1UiumYXXqAlzN2Q0d/O0qmML6Uk/sFemzZQ
         y6ew==
X-Forwarded-Encrypted: i=1; AL+hErFSGt5sTPhbqBeiW/3iAy2u2oSYDATpTYXPoUvIKnfBPLH6C2wxNsFJXzltSpBnQt4WdsrWiMO7aZt7Klw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ClePTNHe2VcOjQyABJY9RJ/qJ/rRUGOzgkdJMgDWHt//HPoKx
	5fJJ3zVkfhd8EMBMzLxbrWrQu/4KiRZUR52GP0fT45AAwaICk2z9j946uhovBVXPS64=
X-Gm-Gg: AZFdTZebJyPHcKXLPcEoHmsQRBZA5zywtEhi9zI4Wjc+T/tsCByJ8d8Raes7nfkd+FQ
	emEDWF/305wbUQ/lzqvzLH5iMllxQauHtNguChQ8ziUJBBmDKKDnjPRwENTasnTDRopcFS2jd2b
	CTY/IVE0KMTgxv+mD0Nk04fODqYBPCk1mal3yyTt9qfY0ZcHBE0zoAhLUKFOHjYvcxEj1sNZEiP
	isj0AKwwPnayt60F1egtaGQIb2M6tfuTe05no67C2klOrNT4W62onOOvw+mZRtJpuZcp2LLeWJF
	8lVH24pBhhmZpBw/e1tgDOQvdmXG7TzFPwo9GzaWgGl/HuuiToIscBW7C7Y7akcSjn9Nj4PvslZ
	qIQqsLN7IAqrlHqlNRl0NAr6TXWOy1oyTD3f9LMwYiz8l3PfFr2o6tigU9sb9DDpf5Ah/7jfeLo
	2q9PW0QJMj10TZHoOqel9vi7/Xp7edasd4y6xmB0/X+bOitdaljXUwYlYpdFNO5migT+rn/l4se
	Zl/mIkzCHD7DR244Ut+jyfog9p6InYsRDENHiHrk9AkTQTP1ua/J3esMesGPapf3BHVgBEEVPdG
	dFQ8htkSxJZJdpv1DzLP1ivTSq03TKwHQ4qUQydtsEKy1q3k1BU4PKqeyhdnLNsQC9JA2NjBPpi
	8cRfSXBgYgkj1+g==
X-Received: by 2002:a05:6a21:9191:b0:3fb:1bfb:ff29 with SMTP id adf61e73a8af0-4014e74d624mr52106577637.69.1796306169610;
        Thu, 03 Dec 2026 05:56:09 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.55.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:09 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v11 03/10] riscv: add common primitives for preemptible this_cpu operations
Date: Thu,  3 Dec 2026 21:53:21 +0800
Message-Id: <20261203135328.32990-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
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

Void RMW and add-return operations need the same atomic updates, while
exchange operations can share the AMO execution. Provide common
primitives for these paths to avoid separate implementations of the
same address handling and atomic instructions.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 131 ++++++++++++++++++++++++++++++++
 1 file changed, 131 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 3cd60ef18815e..a5ceedc934b54 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -4,12 +4,15 @@
 #define __ASM_PERCPU_H
 
 #include <linux/bits.h>
+#include <linux/compiler.h>
 #include <linux/stringify.h>
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
+#include <asm/hwcap.h>
 
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
 
@@ -55,6 +58,134 @@
 #define __PCPU_GPRS_END(gprs)						\
 	"sh zero, " gprs "\n"
 
+#define __PCPU_OP_CONTEXT()						\
+	struct thread_info *__ti = (struct thread_info *)current;	\
+	unsigned long __off, __addr
+
+#define PERCPU_8_16_GET_SHIFT(pcp)					\
+	(((__force unsigned long)(pcp) & 0x3) * BITS_PER_BYTE)
+#define PERCPU_8_16_GET_MASK(sz)	GENMASK((sz) - 1, 0)
+#define PERCPU_8_16_GET_PCP32(pcp)					\
+	((void __percpu *)((__force unsigned long)(pcp) & ~0x3UL))
+
+#ifdef CONFIG_AS_HAS_OPTION_ARCH
+#define __PCPU_AMO_OPTION(isa)					\
+	".option push\n"					\
+	".option arch, +" isa "\n"
+#define __PCPU_AMO_OPTION_END					\
+	".option pop\n"
+#else
+#define __PCPU_AMO_OPTION(isa)
+#define __PCPU_AMO_OPTION_END
+#endif
+
+/*
+ * Keep address generation and the AMO in one recoverable region. A real
+ * output register is required even when the caller discards the old value,
+ * to favor execution near the CPU for CPU-local data.
+ */
+#define __PERCPU_AMO(insn, isa, ret_arg, pcp_arg, val_arg)		\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		__PCPU_AMO_OPTION(isa)					\
+		insn " %[ret], %[val], 0(%[addr])\n"			\
+		__PCPU_AMO_OPTION_END				\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [val] "r" (val_arg)		\
+		: "memory");						\
+									\
+} while (0)
+
+/* Generate RMW helpers returning the new value; void interfaces discard it. */
+#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
+static __always_inline unsigned long					\
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	u##sz tmp;							\
+									\
+	__PERCPU_AMO("amo" #name #sfx, "a", tmp, pcp, (u##sz)val);	\
+									\
+	tmp = tmp op val;						\
+	return tmp;							\
+}
+
+#define __PERCPU_8_16_OP_CASE(name, sz, sfx, op)			\
+static __always_inline unsigned long					\
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 val_trunc = val & field_mask;				\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, field;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		u##sz tmp;						\
+									\
+		__PERCPU_AMO("amo" #name #sfx, "zabha",			\
+			     tmp, pcp, (u##sz)val);			\
+									\
+		tmp = tmp op val;					\
+		return tmp;						\
+	}								\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[field], %[old], %[mask]\n"			\
+		"srl %[field], %[field], %[shift]\n"			\
+		#name " %[field], %[field], %[val]\n"			\
+		"and %[field], %[field], %[field_mask]\n"		\
+		"sll %[field], %[field], %[shift]\n"			\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[field]\n"				\
+		"sc.w %[new], %[new], 0(%[addr])\n"			\
+		"bnez %[new], 0b\n"					\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [old] "=&r" (old), [new] "=&r" (new),			\
+		  [field] "=&r" (field)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp32), [mask] "r" (mask),			\
+		  [shift] "r" (shift), [val] "r" (val_trunc),		\
+		  [field_mask] "r" (field_mask),			\
+		  [inv_mask] "r" (~mask)				\
+		: "memory");						\
+									\
+	return (u##sz)(field >> shift);					\
+}
+
+#define _pcp_wrap(op, pcp, ...)						\
+({									\
+	(void)op(&(pcp), __VA_ARGS__);					\
+})
+
+#define _pcp_wrap_return(op, pcp, args...)				\
+({									\
+	__auto_type __pcp_ptr = &(pcp);					\
+									\
+	(TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);		\
+})
+
+#undef __PERCPU_AMO
+#undef __PERCPU_AMO_OP_CASE
+#undef __PCPU_AMO_OPTION
+#undef __PCPU_AMO_OPTION_END
+#undef __PERCPU_8_16_OP_CASE
+#undef PERCPU_8_16_GET_SHIFT
+#undef PERCPU_8_16_GET_MASK
+#undef PERCPU_8_16_GET_PCP32
+#undef __PCPU_OP_CONTEXT
+
 #include <asm-generic/percpu.h>
 
 #endif /* __ASM_PERCPU_H */
