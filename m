Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326787;
	b=Yk8EgaOVf+7Zwh9qCWaNsQYtoRrel/If4vqK4PbafNydjBSWDzfrUIYdXcAcusGII+s0
	 2uwaDwnQEnMDhpRivXg7JXNMhyDdaQXiib67q1rvU4XObWU9sWj+wBkSR0OYjK8CFouY0
	 2Rzqa5qQcfIhBktuXw4Ok1lm+0BsjUKwwz7J7jN8SMAy4iMCv6m204QNkIMri4c/noVZ/
	 /xAe/OWjgjSSGRIOfJdcg09ezNK2FwDcLzUva/e9LUJU2oz1hZtsEmErhPQHjDx5saFQC
	 Ewnrqpsm9TLNY0Ryzxj2ZTFzdewlIj2yaUt7lajV524yX4NIGMBGtB2H7EP+C1fETSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ofANmqTDY7fN3FTwDSfz43ETIJnCHAoUSu0H+DcCmMo=;
	b=dtnlIHN4hRsIiOHeqq4ZQlYAku8Ig9aYCVQvN9l0XnF5glb7XsgUKXztzhxZ/CvLFek1
	 kNC2LFrSnAOyBg/xLpF9gAqxZF/lIenlq7FOBPV4NmDqZ9cv154jLadn8KW04xQ5N1Fu6
	 hJp/r2RUc+PQAvHNQV4/xFSzygStxeljetO3GNHWUDK2NL9bFhLZUeaVGcU5wQuqiHZXX
	 H/VYze2RdDowPg+wSoKTurHdPoZ1RhXFgsw8hWoPiwSwfofNm1MAWtfA65odjGqHA1ltm
	 oevsQJ5DUOL5eza8ZKWbMLA2I7ZpkcMzAkAxn4yEkfIXOUvDI1TP6xI8QrfRkYtRSog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeqNS75X;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5257460A3826
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5257460A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeqNS75X
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so312052a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326786; x=1796931586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofANmqTDY7fN3FTwDSfz43ETIJnCHAoUSu0H+DcCmMo=;
        b=aeqNS75XRbVn4MljYl2ZC3WpztfYr5yI1dXd3OTP2rFT5ncqX81vOwQ1jlEGBuyizv
         exKljtZS6FzNydbcl9YL2SDJwLUlE4cV8QC8fIDoG6oI9AoA7KAF3eEDmvoXcXtqYgsE
         TbCZSIqfmnWS0S69Tic1RWIL7AQOgZU+LjtSTn9yhNrbbATpCkZ/iKBszdyVa537phhW
         7Yq+jxjQDvi2/g3cqd391nhKBCbUWTAxsvLrE9hIuAO47GfDbx6oCtwJnQCRMKwv96NF
         lwv1r9M3JrylAnFHKNLjKlpSj9wv3VcdhoPN0uU9DyEzMWvC4lB0gjtsTNtt8vnLBXHh
         IrAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326786; x=1796931586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofANmqTDY7fN3FTwDSfz43ETIJnCHAoUSu0H+DcCmMo=;
        b=IUGx3aRbzMdl7eiEIYmE46dUMPjKwVeEsH2kN7b1H32KeJ0LNI7E/HuhuKQPAGQzke
         vc2TB3/ggmfjoIdXnp3jIS8C9gneERAzRp4OOqLjZVw29kVIfbkGCEqvg5ttz9beGbyq
         hIprp0o++VT+Tvb7U6zyyyQ6pobhY9UTcB6itAPlC8rYIMOOcvoopLk1b0/deFV3mAnb
         8llUwugOVtaEKdzIi3CCYSyOk8xkrOZ96SRck1aI7yvP3NojMZCencdcakyx2oT5adBt
         lGsBEpPV45DQ/5wHTuOSlOY3IK+cU8dEIbgLlNwLhFlYXvh6DWMhzXxKajww2tRh3NYx
         s9Yg==
X-Forwarded-Encrypted: i=1; AL+hErGRuQIMiSdayzeK8QDKPD9IOXuCQcSXj162C20qX2hkCY3cYPK2RKODD2lm3VSLHHj4HIz58iBfGJqpY8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CTNF/TlBbU72j9H/4auVZBq4miEfkA0YkSnL18SapwWyBEnD7
	x/QhyUTWJj8yJwSZ/VvuG/SDfCvsmG4fK5Lzvb8/9hejiLK1ZixLZ29U99whJlTRfnM=
X-Gm-Gg: AZFdTZe72EaEugtHnUU8kQQEIydnMPKoGHsRn7TFxUZeaJG1v0ZYVw8pZ1EGa9Z//zh
	csKl2MKShhVF7leyJrRfYDfqOOlnsPCFo8FHfc0BFrsf1qmFmRLvElgcKRjHlIqygwtNYRXJeP7
	nqh2wFZkgLZQiBKgxaL0XC5W7rWSWR4Q+YI3cOnIbtaxSECcaTCidFhBEVWomUYkKs4BzdvxAC7
	y1jYWeCpjnAkyyF9hv6xl8iwjqkNhtEHRy8oNuOlaDWUoJ8MS5jkoiOVw6zpEkMJO1SKS1wscJs
	vp5vC65F+ZTafe8vI9rAO+oDD8x+OI9/82vB+sv5AYRl2G7v6acN99iDumLv0RWFIlKnke8VZpW
	ONnZBJyhjUeq8P2xbBH9/0lJG+z3yThpfDdRBT3dOAu2B9MhVQC8dvqHGDkHCkOcu16z+omJYyq
	xFsUuoOatr3Z9wJhIVFVJOAZql7yXGXql3rjqHG56tv9E9y3KicQSLZiGMoiLxzBiovnP/QBrOt
	2GEeY/KyWBBva2A+pKHwx+NE1DcFkFXVWm6ygfy++vyiZ/OoNpQpXdPMcZN9hTExBInbdD8St9n
	fQXemsTM96LHyL+rI8l68HX20rhM/FEI6KKp8WvQGTlHoUGZUk9pPk4sSik15CqUZWxn7nBPKTx
	96h77b/6TSP+1i3mgqA==
X-Received: by 2002:a05:600c:3b0e:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bbe1990930mr62134635e9.13.1796326384609;
        Thu, 03 Dec 2026 11:33:04 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe9ff9774sm1329085e9.0.2026.12.03.11.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:33:04 -0800 (PST)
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
Subject: [PATCH] LoongArch: cleanup dead static ftrace files
Date: Thu,  3 Dec 2026 19:33:02 +0000
Message-ID: <20261203193302.2572186-1-julianbraha@gmail.com>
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
mcount.S dead code.

Let's remove these dead files, and their impossible Makefile branch.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 arch/loongarch/kernel/Makefile |   9 +--
 arch/loongarch/kernel/ftrace.c |  73 ------------------------
 arch/loongarch/kernel/mcount.S | 101 ---------------------------------
 3 files changed, 2 insertions(+), 181 deletions(-)
 delete mode 100644 arch/loongarch/kernel/ftrace.c
 delete mode 100644 arch/loongarch/kernel/mcount.S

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

