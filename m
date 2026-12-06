Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585771;
	b=ronCcWtUTD4WX3xpCpWRwmiL7mLLW+zF72nfcN5nfmXWs3nQK+V7ICSxgPn02GyGNYfx
	 HdzAXTokUpXwKm8A0jAA97SYJAP6uH89F870sNsVGZISqgwq+SXE7gr4zC5KeMP2SQmqv
	 DWFmMcsT0flKQD6E5XI7XZ7dDDzfeUXNGs/CbMFB6/M22Ug6SqebYMcdiBCPu0bvIL4Ql
	 NnrVcgVvnFDxza8QjylL3+B7PAYK5C+A9jnBWbtn6+bgDV0cfAPcW7ouv6aqAgdCADVOm
	 T2pOMWtzpIZ/rAkfuOJ7e54uMZbHzTq3S9naI3pE/9varCg7Byx4rSyah4MTDGHdB9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Z8NVbrkXZHasz2Fj0EMXWOjsqlkH6Z4cnN7unk045M=;
	b=Tjoa3EzqBXLUczL2ozSkCaJmvTvQUCZD80FvO1sm0DN/70uNTQShg8hhWJ0T5IwLjA8x
	 3LQ/BAfiU+/1Lqn5SGICgdPV0D0ieBx+9KqMaeGVyMUM/yl8n+tDcmOmC09xGH+AGlETI
	 IqwhtfDNDFTmHFfl/M1KKalzaKUi9Ed6lrEGoZWq68AxEIYAT5XKoNDXMpPzZmeRrxzIi
	 WlYnzuU4QWdb8oND0CAdJfE1aHJ/jEuEYqKWG+fBjPqASU1juaX28s8ggUbaElcm9pw/W
	 yhbKKvyy4Nh1rDJRgPeSE/Jb0RxQntsigj2wq8gL8gw0a19aNArXDh4NeFOaZHnI6CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNC+59Ke;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF988606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF988606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNC+59Ke
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso2470621f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585769; x=1797190569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Z8NVbrkXZHasz2Fj0EMXWOjsqlkH6Z4cnN7unk045M=;
        b=WNC+59Kepcg8eZQ8B1ObM+LS0R7YxxiqExK3Vzp/ztNsXxuypnVJofs4s8FHd9JQcn
         YtbmVVO2M31LDw8/nUe3WoMLB2u0BTqib+Z/xqum76S63N2m0SJghJ5MtZAtW3BcTIig
         NWF/pVXfWihTZNKLQjfhhatyGCzkN6JCC3ltp/9FVyL1MoM0VwDjEt4oPxgpw1KgUGuO
         D6Pfd7jpTaBZ+iG+6NOT3cVYeISvQ/t9ZN522AqIEWmxBQg6P6qYthBWQKKkzIooeVAH
         UIzTO+wapkBJSgE8UoVqX5FrzJrIH2lNP929mj8HwCcY5HvOYzzKRZUIM/QNXufqsstU
         9HxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585769; x=1797190569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Z8NVbrkXZHasz2Fj0EMXWOjsqlkH6Z4cnN7unk045M=;
        b=kUjgAaAhinMIUuzbu7QxwBHCjpj00krElx+Z1vWEhrd8RA/d43kaePcbLd0yG0MYL/
         EPF+zx9gH5QkkkXXNbdp8HxLz++MSQP8SZGQDB0xLUC88nEThKBVJE228v0fHnZecYND
         Se/iY1QhAiCRvMjHFc/4RUEVJBVEoQG/EyCX82yXgbzmm47yiWFnklt4Gz944vdnl/NS
         h8Z5wI2O5ZpIDGylEwh1Q5WRk1vSQp1Lu5ZptnDGHCx8CntHOgfzegE7DLjpAVg7Yfvk
         QHaV+zL42Td8qkIaG61RU2IEX5ev8PFrfl6XBqtU+5e34XuyFjfYCc+A5N5K4USmxhhZ
         U0bQ==
X-Forwarded-Encrypted: i=1; AL+hErGpX5TeHDx4+R/A3V/GYXTx0v9po03foBrOzfQ5o9AR/41ABGklQ/XydKnf4GpPVEOQ8OocFTlGlJdJHTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQJttqK/4rb6ev57YkzX78jDJlwM8GfgiZpIlTDhDLwrGi9haT
	Ib25Wgom3bjfmLRmDBzDqqUD2hVd5k3Lu2OEPVcZGLDZfMvLn7sqP8Ht
X-Gm-Gg: AZFdTZepvEAk2ajn5b9zu87fQR7H8kTxQto0klJUGJ78ZpOjm45k/DgBp3csQFicyTa
	/AV+NDAGGOWzW/FLUFi2MD14Nabt7+u/us67sItCyYcwWhNQ0S3QKLKdsPMSvdoynuAVYwm+kJh
	Zl03yVe/LGI6GFLbsZ7xo3UJTnN47EMwrulWEO7mxvnociEuTceOY5GcTjWxwxkHrh4gNBzuFEM
	sFA1vTTj6E/2nGvQy9wEfWmw1otM1PSxivXkrasnYtRRaDAhVWy7/T/iKrOP5rkyO0ugOu8Q7qW
	46bBsTp77ROxBMAj3KnEO9RR4/JRjroo/10WVc/hZBwt3ZCdAOX0xLxPWiv8nLLFYyQ6d4gSJ4p
	2p61zBgeqGJ2RrSQN5JfkIkW34abYn/fHtLbgnIV8bMbn8BlKcZdkuEo2tT2g5Wfr2iiG5VTdYC
	aCChjgG8FAT5oRBBrHpd8fS3KmSRn4gwIUbg+CqcmHA/NnZYwnrvPQs5U9YsnT7IVkt4Mg5P63Q
	rVyODS4807xqzUqn1vre2yCidxiLMW/aSsd+NqnAlgQzXE2tVtQqwIW3ZsFjfkyU3++uizYJB42
	BlIX5wVnnziF1dqZQxh7PidrJenQL28LypKXvkEakkVieeYo21sfWsdJ1lqqhAJfIzVxqBG/TI7
	q7KKhfuBuGxvDbR3E2jMi+b56h7sOFNFDh79uokE=
X-Received: by 2002:a05:6000:2308:b0:4a6:9f2f:414b with SMTP id ffacd0b85a97d-4d1ea1d5dccmr18525665f8f.32.1796585769187;
        Sun, 06 Dec 2026 11:36:09 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm18641661f8f.0.2026.12.06.11.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:36:08 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: chenhuacai@kernel.org
Cc: kernel@xen0n.name,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	guodongtai@kylinos.cn,
	lianyangyang@kylinos.cn,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH v2] LoongArch: cleanup dead static ftrace files
Date: Sun,  6 Dec 2026 19:35:45 +0000
Message-ID: <20261206193545.14291-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Linux v6.17 removed static ftrace for architectures that support dynamic
ftrace in commit 9b4d5d330fcd ("ftrace: Make DYNAMIC_FTRACE always enabled
for architectures that support it"). Now, the DYNAMIC_FTRACE config option
can not be disabled when FUNCTION_TRACER=y, which makes ftrace.c and
mcount.S dead code. Accordingly, the '#ifndef CONFIG_DYNAMIC_FTRACE'
static condition in arch/loongarch/include/asm/ftrace.h will always be
false.

Let's remove this dead code.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
Changes since v1:
- cleanup the dead '#ifndef CONFIG_DYNAMIC_FTRACE' (sashiko/Jinyang)

Link to v1:
https://lore.kernel.org/all/20261203193302.2572186-1-julianbraha@gmail.com/
---
 arch/loongarch/include/asm/ftrace.h |  10 ---
 arch/loongarch/kernel/Makefile      |   9 +--
 arch/loongarch/kernel/ftrace.c      |  73 --------------------
 arch/loongarch/kernel/mcount.S      | 101 ----------------------------
 4 files changed, 2 insertions(+), 191 deletions(-)
 delete mode 100644 arch/loongarch/kernel/ftrace.c
 delete mode 100644 arch/loongarch/kernel/mcount.S

diff --git a/arch/loongarch/include/asm/ftrace.h b/arch/loongarch/include/asm/ftrace.h
index f4caaf764f9e..27260eb4135d 100644
--- a/arch/loongarch/include/asm/ftrace.h
+++ b/arch/loongarch/include/asm/ftrace.h
@@ -16,14 +16,6 @@
 
 #ifndef __ASSEMBLER__
 
-#ifndef CONFIG_DYNAMIC_FTRACE
-
-#define mcount _mcount
-extern void _mcount(void);
-extern void prepare_ftrace_return(unsigned long self_addr, unsigned long callsite_sp, unsigned long old);
-
-#else
-
 struct dyn_ftrace;
 struct dyn_arch_ftrace { };
 
@@ -39,8 +31,6 @@ static inline unsigned long ftrace_call_adjust(unsigned long addr)
 
 void prepare_ftrace_return(unsigned long self_addr, unsigned long *parent);
 
-#endif /* CONFIG_DYNAMIC_FTRACE */
-
 #ifdef CONFIG_HAVE_DYNAMIC_FTRACE_WITH_ARGS
 struct ftrace_ops;
 
diff --git a/arch/loongarch/kernel/Makefile b/arch/loongarch/kernel/Makefile
index 6260c15adaba..afc2c3dc0f1e 100644
--- a/arch/loongarch/kernel/Makefile
+++ b/arch/loongarch/kernel/Makefile
@@ -27,13 +27,8 @@ CFLAGS_traps.o		+= $(call cc-disable-warning, override-init)
 CFLAGS_perf_event.o	+= $(call cc-disable-warning, override-init)
 
 ifdef CONFIG_FUNCTION_TRACER
-  ifndef CONFIG_DYNAMIC_FTRACE
-    obj-y += mcount.o ftrace.o
-    CFLAGS_REMOVE_ftrace.o = $(CC_FLAGS_FTRACE)
-  else
-    obj-y += mcount_dyn.o ftrace_dyn.o
-    CFLAGS_REMOVE_ftrace_dyn.o = $(CC_FLAGS_FTRACE)
-  endif
+  obj-y += mcount_dyn.o ftrace_dyn.o
+  CFLAGS_REMOVE_ftrace_dyn.o = $(CC_FLAGS_FTRACE)
   CFLAGS_REMOVE_inst.o = $(CC_FLAGS_FTRACE)
   CFLAGS_REMOVE_time.o = $(CC_FLAGS_FTRACE)
   CFLAGS_REMOVE_perf_event.o = $(CC_FLAGS_FTRACE)
diff --git a/arch/loongarch/kernel/ftrace.c b/arch/loongarch/kernel/ftrace.c
deleted file mode 100644
index 8c3ec1bc7aad..000000000000
--- a/arch/loongarch/kernel/ftrace.c
+++ /dev/null
@@ -1,73 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * Copyright (C) 2022 Loongson Technology Corporation Limited
- */
-
-#include <linux/init.h>
-#include <linux/ftrace.h>
-#include <linux/syscalls.h>
-#include <linux/uaccess.h>
-
-#include <asm/asm.h>
-#include <asm/asm-offsets.h>
-#include <asm/cacheflush.h>
-#include <asm/inst.h>
-#include <asm/loongarch.h>
-#include <asm/syscall.h>
-
-#include <asm-generic/sections.h>
-
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-
-/*
- * As `call _mcount` follows LoongArch psABI, ra-saved operation and
- * stack operation can be found before this insn.
- */
-
-static int ftrace_get_parent_ra_addr(unsigned long insn_addr, int *ra_off)
-{
-	int limit = 32;
-	union loongarch_instruction *insn;
-
-	insn = (union loongarch_instruction *)insn_addr;
-
-	do {
-		insn--;
-		limit--;
-
-		if (is_ra_save_ins(insn))
-			*ra_off = -((1 << 12) - insn->reg2i12_format.immediate);
-
-	} while (!is_stack_alloc_ins(insn) && limit);
-
-	if (!limit)
-		return -EINVAL;
-
-	return 0;
-}
-
-void prepare_ftrace_return(unsigned long self_addr,
-		unsigned long callsite_sp, unsigned long old)
-{
-	int ra_off;
-	unsigned long return_hooker = (unsigned long)&return_to_handler;
-
-	if (unlikely(ftrace_graph_is_dead()))
-		return;
-
-	if (unlikely(atomic_read(&current->tracing_graph_pause)))
-		return;
-
-	if (ftrace_get_parent_ra_addr(self_addr, &ra_off))
-		goto out;
-
-	if (!function_graph_enter(old, self_addr, 0, NULL))
-		*(unsigned long *)(callsite_sp + ra_off) = return_hooker;
-
-	return;
-
-out:
-	ftrace_graph_stop();
-	WARN_ON(1);
-}
-#endif	/* CONFIG_FUNCTION_GRAPH_TRACER */
diff --git a/arch/loongarch/kernel/mcount.S b/arch/loongarch/kernel/mcount.S
deleted file mode 100644
index b6850503e061..000000000000
--- a/arch/loongarch/kernel/mcount.S
+++ /dev/null
@@ -1,101 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * LoongArch specific _mcount support
- *
- * Copyright (C) 2022 Loongson Technology Corporation Limited
- */
-
-#include <linux/export.h>
-#include <asm/ftrace.h>
-#include <asm/regdef.h>
-#include <asm/stackframe.h>
-
-	.text
-
-#define MCOUNT_S0_OFFSET	(0)
-#define MCOUNT_RA_OFFSET	(SZREG)
-#define MCOUNT_STACK_SIZE	(2 * SZREG)
-
-	.macro MCOUNT_SAVE_REGS
-	PTR_ADDI	sp, sp, -MCOUNT_STACK_SIZE
-	PTR_S		s0, sp, MCOUNT_S0_OFFSET
-	PTR_S		ra, sp, MCOUNT_RA_OFFSET
-	move		s0, a0
-	.endm
-
-	.macro MCOUNT_RESTORE_REGS
-	move		a0, s0
-	PTR_L		ra, sp, MCOUNT_RA_OFFSET
-	PTR_L		s0, sp, MCOUNT_S0_OFFSET
-	PTR_ADDI	sp, sp, MCOUNT_STACK_SIZE
-	.endm
-
-SYM_FUNC_START(_mcount)
-	la.pcrel	t1, ftrace_stub
-	la.pcrel	t2, ftrace_trace_function	/* Prepare t2 for (1) */
-	PTR_L		t2, t2, 0
-	beq		t1, t2, fgraph_trace
-
-	MCOUNT_SAVE_REGS
-
-	move		a0, ra				/* arg0: self return address */
-	move		a1, s0				/* arg1: parent's return address */
-	jirl		ra, t2, 0			/* (1) call *ftrace_trace_function */
-
-	MCOUNT_RESTORE_REGS
-
-fgraph_trace:
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-	la.pcrel	t1, ftrace_stub
-	la.pcrel	t3, ftrace_graph_return
-	PTR_L		t3, t3, 0
-	bne		t1, t3, ftrace_graph_caller
-	la.pcrel	t1, ftrace_graph_entry_stub
-	la.pcrel	t3, ftrace_graph_entry
-	PTR_L		t3, t3, 0
-	bne		t1, t3, ftrace_graph_caller
-#endif
-
-SYM_INNER_LABEL(ftrace_stub, SYM_L_GLOBAL)
-	jr		ra
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-SYM_INNER_LABEL(ftrace_graph_func, SYM_L_GLOBAL)
-	bl		ftrace_stub
-#endif
-SYM_FUNC_END(_mcount)
-EXPORT_SYMBOL(_mcount)
-
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-SYM_FUNC_START(ftrace_graph_caller)
-	MCOUNT_SAVE_REGS
-
-	PTR_ADDI	a0, ra, -4			/* arg0: Callsite self return addr */
-	PTR_ADDI	a1, sp, MCOUNT_STACK_SIZE	/* arg1: Callsite sp */
-	move		a2, s0				/* arg2: Callsite parent ra */
-	bl		prepare_ftrace_return
-
-	MCOUNT_RESTORE_REGS
-	jr		ra
-SYM_FUNC_END(ftrace_graph_caller)
-
-SYM_FUNC_START(return_to_handler)
-	/* Save return value regs */
-	PTR_ADDI	sp, sp, -PT_SIZE
-	PTR_S		a0, sp, PT_R4
-	PTR_S		a1, sp, PT_R5
-	PTR_S		zero, sp, PT_R22
-
-	move		a0, sp
-	bl		ftrace_return_to_handler
-
-	/* Restore the real parent address: a0 -> ra */
-	move		ra, a0
-
-	/* Restore return value regs */
-	PTR_L		a0, sp, PT_R4
-	PTR_L		a1, sp, PT_R5
-	PTR_ADDI	sp, sp, PT_SIZE
-
-	jr		ra
-SYM_FUNC_END(return_to_handler)
-#endif /* CONFIG_FUNCTION_GRAPH_TRACER */
-- 
2.56.1

