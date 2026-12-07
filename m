Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678805;
	b=i6PIkUPlhJExRt1pt1PtQIMccAECBTp8Uad+9CX/ORbbnxNu+hhK4SHlgCBmAJmrDv1+
	 pwvq4261SmgiwigDyrLfvyf06dFASpv2xBx2mT9MDlpWJgDREDLb+npmUOMtpHOYUrpK9
	 N0wck84hKwjvz4OE8iTSFWOdTY/lucTbwG/lyDMP/KL+BvhPY0vwEShcCO73cHuqsr6a3
	 H/S6X/HjTNaqFoJCMJMgGX7iYY0iSPg4+4MKCX8vZLUxkumDAUQMlj/wrs+S8Q0jOyTW6
	 EebEOzNn2ssqMJZ7iD3Myi2RUhIrH7p6l9hbYU8YboLNgPZ4MTIAvQaZlz/oaADEVwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6C17pMh0Bjp9u8P2EP8KM2qzOzRdMr40+epo3w9cko4=;
	b=Llkuoy5zgs5LZyMB7Di8IyaS7kZHtVGgGpkioNolAwkkMP+X77Q7Im4ucXXwykbu4azq
	 4g8vUj4LNK/txyBjVEQ6y5Xq+r2cKHFkBqnM7rn0FhKrxEY7h0Si6VJKvx+RcbMLz4OcN
	 oZO3AMclYXkJ0Hq9kcHNsnHkLe7U2Ku0ZRiEgua1ADk9zHCR7OpXHjC9WzxRowAW9BRiC
	 wMygDv6kV1MrA7Q/v0R03Gv1/lP/1q75d3EKAyw28/UsJ12np1EQ/g26Euy9AD3aZ8PIu
	 JfNYboo1BztOa6rvfVGDKoEvEkhRfHDBPI6McpygaXTGD6cF9ThdFdGMnjSdT/kiGbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsWzSXvj;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8DB606A6B4
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA8DB606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsWzSXvj
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3875029077eso11257225eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678804; x=1797283604; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6C17pMh0Bjp9u8P2EP8KM2qzOzRdMr40+epo3w9cko4=;
        b=MsWzSXvjhEvck+kZKnmfImZYS305qjAge9GDCNYV/ySWk9L/THz/nbCJ8izLQmv30d
         fc06b8OfzN3frQ8RWV70PKHEk2G1hxj5nQs0SCELlrLxBqfM80+y2SU/gislOCJX2YZm
         9kuk9aIVTMpSvAmJ6FLh3niIaFBc+OIciyWRb3E37fUM/xzLOe+8B56SGng5/ArdOX2g
         viWZWkos6VsB7eSV8TTCeO2EYHY3bp2QAG55mlTuafzFnllAYlVjgyvPl1kCJbqqAeRM
         K7qhnCGgIiSo84N7opvUUePskG9lkMnAtIFQ8KjrvlnATAHpgWWcwQjgTYcGjlYFarJZ
         pJuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678804; x=1797283604;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6C17pMh0Bjp9u8P2EP8KM2qzOzRdMr40+epo3w9cko4=;
        b=lJFoqi5bIcbKnFMaCaD3cPp0RCoXzha1uyGi2bzOE85bDotjBcEU2wfmtxp51+l30d
         n5Ex9nZO2DX6JGUxpL4RyiEKlZdn8MJE0ZaOF6bdb0iqYomrZyeDH60eueS9Qc7evFr2
         9NtJn89KLsd+IC87JWt8VV8PPEL/PcgLSNXDYP9X7eki0nYMVPh1ZprVkV6bq+uLV6Tw
         pWxiqlWsnOs0wClLJIlJfOjI9gYLCy9fRC1Qc/rxPhSSdKz451jKcVqHV8Y3kLqeMaDt
         OuK1sxNsAhgbbikM2VGeMCoBi4iJ6nu6kJNW1GSgWNcfzYUnavRybzpixlSKQYiNlTm/
         YD+w==
X-Gm-Message-State: AB4q+uHjvFLpx9CMeuMY0bRLZf7mqu+epxO7myOFvlW4hdKXNLkHgxIN
	29LdUWW2j+Th/+Y1iQkpeGAGCKjXjZj7iu/8lwfZosAEevEcY+/xamZJcEkj3whpWsXjthQjxsa
	uuuOq1ChV4kJ8qEwcbo9npjA2Ans97ELKMNaWhonzLHbfWh4f0Dr19iVRGuST0arqJvpVfKCowW
	NOj+/Q7P2uIN3+OVPqBxndSIfqkS0qDV6+XyGpxnZkOXT0VAi1iA==
X-Received: from dyctb1.prod.google.com ([2002:a05:693c:39c1:b0:386:cb77:8766])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:63d4:b0:386:e392:5031
 with SMTP id 5a478bee46e88-387520db8fcmr11675618eec.14.1796678803559; Mon, 07
 Dec 2026 13:26:43 -0800 (PST)
Date: Mon,  7 Dec 2026 13:26:21 -0800
In-Reply-To: <20261207212625.1532012-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212625.1532012-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212625.1532012-5-irogers@google.com>
Subject: [RFC PATCH v3 4/8] x86: unwind_user: Support Minimal DWARF CFI user unwinding
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, jremus@linux.ibm.com, 
	indu.bhagat@oracle.com, wnliu@google.com, dylanbhatch@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Provide unwind_user_cfi_arch() in arch/x86/include/asm/unwind_user.h for
both 64-bit x86-64 (%rsp=7, %rbp=6, %rip=16) and 32-bit IA-32 compat
(%esp=4, %ebp=5, %eip=8) user tasks, and select HAVE_UNWIND_USER_CFI on
X86_64.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/x86/Kconfig                   |  1 +
 arch/x86/include/asm/unwind_user.h | 32 ++++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 3159852fd6b3..750aa61fec34 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -300,6 +300,7 @@ config X86
 	select HAVE_SYSCALL_TRACEPOINTS
 	select HAVE_UACCESS_VALIDATION		if HAVE_OBJTOOL
 	select HAVE_UNSTABLE_SCHED_CLOCK
+	select HAVE_UNWIND_USER_CFI		if X86_64
 	select HAVE_UNWIND_USER_FP		if X86_64
 	select HAVE_USER_RETURN_NOTIFIER
 	select VDSO_GETRANDOM			if X86_64
diff --git a/arch/x86/include/asm/unwind_user.h b/arch/x86/include/asm/unwind_user.h
index 165f5e250168..a41d72686564 100644
--- a/arch/x86/include/asm/unwind_user.h
+++ b/arch/x86/include/asm/unwind_user.h
@@ -4,6 +4,7 @@
 
 #ifdef CONFIG_UNWIND_USER
 
+#include <linux/unwind_dwarf_cfi.h>
 #include <asm/ptrace.h>
 #include <asm/uprobes.h>
 
@@ -15,6 +16,37 @@ static inline int unwind_user_word_size(struct pt_regs *regs)
 	return user_64bit_mode(regs) ? 8 : 4;
 }
 
+/**
+ * unwind_user_cfi_arch() - Populate x86/x86-64 DWARF register numbers
+ * @ws: User word size in bytes (8 for x86-64, 4 for i386).
+ * @arch: Output DWARF CFI architecture descriptor.
+ *
+ * Return: true if @ws is 4 or 8, false otherwise.
+ */
+static inline bool unwind_user_cfi_arch(unsigned int ws,
+					struct dwarf_cfi_arch *arch)
+{
+	if (ws == 8) {
+		*arch = (struct dwarf_cfi_arch){
+			.ws	= 8,
+			.sp_reg	= 7,	/* %rsp */
+			.fp_reg	= 6,	/* %rbp */
+			.ra_reg	= 16,	/* %rip */
+		};
+		return true;
+	}
+	if (ws == 4) {
+		*arch = (struct dwarf_cfi_arch){
+			.ws	= 4,
+			.sp_reg	= 4,	/* %esp */
+			.fp_reg	= 5,	/* %ebp */
+			.ra_reg	= 8,	/* %eip */
+		};
+		return true;
+	}
+	return false;
+}
+
 #endif /* CONFIG_UNWIND_USER */
 
 #ifdef CONFIG_HAVE_UNWIND_USER_FP
-- 
2.56.1.987.g2ec0ab4260-goog

