Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463352;
	b=u4Rg4o3nG9DDKnFxCR6AjBUQ0huizpZ9tluZiQER1zYz+yJhfoUcDUkwEPDSp+yWfGN3
	 5Dr4fpSgnol73LLJn7IyBPjzZb83rOX3NlbLsS+CSSFJY03EJ7ZuMoEEz8Q7F6ytrxzYm
	 V5HXCrtZqjulgY2iOqSImCgJKHoBBvnXrW6h5wqMbyrmjpclOwZDYIrxOOpa9fpozXijR
	 BrPBjJYhnyuU5g/4JPMRcD7h//CA17JRr4iK+olaJlF1LpuIv6XolUJbnuEF1SdY4VTnd
	 iFkXFm98vrUQnFUmPDusQLTIeKcNl6sTMCom3EfOOK4lrEtnVjGzsFHu8B83S+iEeaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463352;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=2gOL+fM2ikwoESFK09S459sWlOCxP0Cw+GG6AneIdOs=;
	b=mPWJ7jE4nRyipUWGWhbOx7+hMDRbZiVO+TmiYSoZAnO1pvYBPP5k7+GCCdb8rDjYhStR
	 TsGwoS+CUsO9YA6GUX2oQNNkG0iasBt2ybTqIfhhCAa1aU5LtGH+U2RPUEtLp/D7xHadu
	 +VsUF3m++cPHFibdLyXD0WV9ys/5WY8kkrrllUBEc+4MpwfKXGd4LrUs5Pr4XzcAJgHXX
	 CopUcYaxXmENVDO/PMa4fIX6gnxIGycGMoOYqUgG0lP3REVKPidPuTT+7BdQ9hTbuBDJm
	 vdkO4oimU2IZX1IpIIPaCmxzDd77J423F28VULBYYknSRG+7ZPOoucONb5iTxsxuyaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=S2+QfrO6;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7418606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7418606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=S2+QfrO6
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=2gOL+fM2ikwoESFK09S459sWlOCxP0Cw+GG6AneIdOs=;
	b=S2+QfrO6opJ3tNjCi1Ji7x5EXjbdKSxh5g9l8x9JQ19lPc+qszIxk2siVx1gDrUF/+6P0MzAC
	d18bOYb53OogYo4IC8oOPd7lQTyxzdMsRtx12W6ofCEdJtOWqOb+yztbcDDHuc93EgLjjyWtw0x
	GU5z/pizdqFmHY8Uw/R1PSs=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jyc7849Yqzcb0W;
	Mon, 28 Dec 2026 21:07:00 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 515BC40561;
	Mon, 28 Dec 2026 21:09:07 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 28 Dec
 2026 21:09:06 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<linusw@kernel.org>, <ada.coupriediaz@arm.com>, <kevin.brodsky@arm.com>,
	<jonathan.cameron@oss.qualcomm.com>, <ardb@kernel.org>, <hppiscas@163.com>,
	<aneesh.kumar@kernel.org>, <kmehltretter@gmail.com>, <james.morse@arm.com>,
	<maz@kernel.org>, <yeoreum.yun@arm.com>, <ryan.roberts@arm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH 3/3] arm64: bti: Make syscall entry points invalid indirect branch targets
Date: Mon, 28 Dec 2026 21:09:31 +0800
Message-ID: <20261228130931.3205272-4-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228130931.3205272-1-ruanjinjie@huawei.com>
References: <20261228130931.3205272-1-ruanjinjie@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Now that syscalls are dispatched by direct calls, the entry points never
need to be callable indirectly.  Mark them __nobti so the compiler omits
their BTI landing pad, making the sys_call_table[] entries unusable for
an indirect call on systems with kernel BTI enabled.

PACIASP is itself a BTI-compatible call landing pad, so __nobti also has
to disable PAC-ret.  That is the cost of removing the landing pad from
the syscall entry points on arm64.  The exposure is limited to the
wrapper's own return into the dispatcher: the wrappers only reload
arguments from pt_regs, and the syscall bodies behind them keep full
PAC-ret.

The attribute covers everything inlined into the entry point, so the
syscall implementation must not be inlined there: a switch inside a
__nobti() function is dispatched through a jump table whose case labels
lack 'bti j' and fault under BTI.  Keep the entry points thin by making
__se_sys() noinline.

Boot tested with a QEMU arm64 kernel with kernel BTI enabled: normal
syscalls work, and an indirect call to an entry point raises
"Oops - BTI".

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/include/asm/bti.h             | 26 ++++++++++++++
 arch/arm64/include/asm/syscall_wrapper.h | 45 +++++++++++++++---------
 arch/arm64/kernel/sys.c                  |  9 ++++-
 arch/arm64/kernel/syscall.c              |  3 +-
 4 files changed, 64 insertions(+), 19 deletions(-)
 create mode 100644 arch/arm64/include/asm/bti.h

diff --git a/arch/arm64/include/asm/bti.h b/arch/arm64/include/asm/bti.h
new file mode 100644
index 000000000000..f614e2f62f01
--- /dev/null
+++ b/arch/arm64/include/asm/bti.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __ASM_BTI_H
+#define __ASM_BTI_H
+
+/*
+ * When kernel BTI is enabled the compiler emits a 'bti c' landing pad at the
+ * entry of every function whose address is taken, making it a valid target
+ * for an indirect branch.  __nobti() removes that landing pad, so the
+ * annotated function can only be reached by direct branches/calls.
+ *
+ * Note that PACIASP/PACIBSP are themselves BTI-compatible call landing pads,
+ * so return address signing must be disabled as well: there is no way to
+ * keep PAC-ret and still reject indirect calls on arm64.
+ *
+ * The attribute applies to the whole function, including everything the
+ * compiler inlines into it, so a __nobti() function must stay a thin
+ * trampoline: inlined switch statements jump to case labels without a
+ * landing pad and fault under BTI.
+ */
+#ifdef CONFIG_ARM64_BTI_KERNEL
+#define __nobti		__attribute__((target("branch-protection=none")))
+#else
+#define __nobti
+#endif
+
+#endif /* __ASM_BTI_H */
diff --git a/arch/arm64/include/asm/syscall_wrapper.h b/arch/arm64/include/asm/syscall_wrapper.h
index 395152ef5372..6909adac7208 100644
--- a/arch/arm64/include/asm/syscall_wrapper.h
+++ b/arch/arm64/include/asm/syscall_wrapper.h
@@ -8,6 +8,7 @@
 #ifndef __ASM_SYSCALL_WRAPPER_H
 #define __ASM_SYSCALL_WRAPPER_H
 
+#include <asm/bti.h>
 #include <asm/ptrace.h>
 
 #ifdef CONFIG_COMPAT
@@ -18,28 +19,33 @@
 	      ,,regs->regs[3],,regs->regs[4],,regs->regs[5])
 
 #define COMPAT_SYSCALL_DEFINEx(x, name, ...)						\
-	asmlinkage long __arm64_compat_sys##name(const struct pt_regs *regs);		\
+	asmlinkage long __nobti __arm64_compat_sys##name(const struct pt_regs *regs);	\
 	ALLOW_ERROR_INJECTION(__arm64_compat_sys##name, ERRNO);				\
-	static long __se_compat_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__));		\
+	static noinline long __se_compat_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__));	\
 	static inline long __do_compat_sys##name(__MAP(x,__SC_DECL,__VA_ARGS__));	\
-	asmlinkage long __arm64_compat_sys##name(const struct pt_regs *regs)		\
+	asmlinkage long __nobti __arm64_compat_sys##name(const struct pt_regs *regs)	\
 	{										\
 		return __se_compat_sys##name(COMPAT_SC_ARM64_REGS_TO_ARGS(x,__VA_ARGS__));	\
 	}										\
-	static long __se_compat_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__))		\
+	static noinline long __se_compat_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__))	\
 	{										\
 		return __do_compat_sys##name(__MAP(x,__SC_DELOUSE,__VA_ARGS__));	\
 	}										\
 	static inline long __do_compat_sys##name(__MAP(x,__SC_DECL,__VA_ARGS__))
 
 #define COMPAT_SYSCALL_DEFINE0(sname)							\
-	asmlinkage long __arm64_compat_sys_##sname(const struct pt_regs *__unused);	\
+	asmlinkage long __nobti __arm64_compat_sys_##sname(const struct pt_regs *__unused);	\
 	ALLOW_ERROR_INJECTION(__arm64_compat_sys_##sname, ERRNO);			\
-	asmlinkage long __arm64_compat_sys_##sname(const struct pt_regs *__unused)
+	static noinline long __se_compat_sys_##sname(void);				\
+	asmlinkage long __nobti __arm64_compat_sys_##sname(const struct pt_regs *__unused)	\
+	{										\
+		return __se_compat_sys_##sname();					\
+	}										\
+	static noinline long __se_compat_sys_##sname(void)
 
 #define COND_SYSCALL_COMPAT(name) 							\
-	asmlinkage long __arm64_compat_sys_##name(const struct pt_regs *regs);		\
-	asmlinkage long __weak __arm64_compat_sys_##name(const struct pt_regs *regs)	\
+	asmlinkage long __nobti __arm64_compat_sys_##name(const struct pt_regs *regs);	\
+	asmlinkage long __weak __nobti __arm64_compat_sys_##name(const struct pt_regs *regs)	\
 	{										\
 		return sys_ni_syscall();						\
 	}
@@ -52,15 +58,15 @@
 	      ,,regs->regs[3],,regs->regs[4],,regs->regs[5])
 
 #define __SYSCALL_DEFINEx(x, name, ...)						\
-	asmlinkage long __arm64_sys##name(const struct pt_regs *regs);		\
+	asmlinkage long __nobti __arm64_sys##name(const struct pt_regs *regs);	\
 	ALLOW_ERROR_INJECTION(__arm64_sys##name, ERRNO);			\
-	static long __se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__));		\
+	static noinline long __se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__));	\
 	static inline long __do_sys##name(__MAP(x,__SC_DECL,__VA_ARGS__));	\
-	asmlinkage long __arm64_sys##name(const struct pt_regs *regs)		\
+	asmlinkage long __nobti __arm64_sys##name(const struct pt_regs *regs)	\
 	{									\
 		return __se_sys##name(SC_ARM64_REGS_TO_ARGS(x,__VA_ARGS__));	\
 	}									\
-	static long __se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__))		\
+	static noinline long __se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__))	\
 	{									\
 		long ret = __do_sys##name(__MAP(x,__SC_CAST,__VA_ARGS__));	\
 		__MAP(x,__SC_TEST,__VA_ARGS__);					\
@@ -71,17 +77,22 @@
 
 #define SYSCALL_DEFINE0(sname)							\
 	SYSCALL_METADATA(_##sname, 0);						\
-	asmlinkage long __arm64_sys_##sname(const struct pt_regs *__unused);	\
+	asmlinkage long __nobti __arm64_sys_##sname(const struct pt_regs *__unused);	\
 	ALLOW_ERROR_INJECTION(__arm64_sys_##sname, ERRNO);			\
-	asmlinkage long __arm64_sys_##sname(const struct pt_regs *__unused)
+	static noinline long __se_sys_##sname(void);				\
+	asmlinkage long __nobti __arm64_sys_##sname(const struct pt_regs *__unused)	\
+	{									\
+		return __se_sys_##sname();					\
+	}									\
+	static noinline long __se_sys_##sname(void)
 
 #define COND_SYSCALL(name)							\
-	asmlinkage long __arm64_sys_##name(const struct pt_regs *regs);		\
-	asmlinkage long __weak __arm64_sys_##name(const struct pt_regs *regs)	\
+	asmlinkage long __nobti __arm64_sys_##name(const struct pt_regs *regs);	\
+	asmlinkage long __weak __nobti __arm64_sys_##name(const struct pt_regs *regs)	\
 	{									\
 		return sys_ni_syscall();					\
 	}
 
-asmlinkage long __arm64_sys_ni_syscall(const struct pt_regs *__unused);
+asmlinkage long __nobti __arm64_sys_ni_syscall(const struct pt_regs *__unused);
 
 #endif /* __ASM_SYSCALL_WRAPPER_H */
diff --git a/arch/arm64/kernel/sys.c b/arch/arm64/kernel/sys.c
index f08408b6e826..874cd0b1b195 100644
--- a/arch/arm64/kernel/sys.c
+++ b/arch/arm64/kernel/sys.c
@@ -15,6 +15,7 @@
 #include <linux/slab.h>
 #include <linux/syscalls.h>
 
+#include <asm/bti.h>
 #include <asm/cpufeature.h>
 #include <asm/syscall.h>
 
@@ -38,7 +39,7 @@ SYSCALL_DEFINE1(arm64_personality, unsigned int, personality)
 
 asmlinkage long sys_ni_syscall(void);
 
-asmlinkage long __arm64_sys_ni_syscall(const struct pt_regs *__unused)
+asmlinkage long __nobti __arm64_sys_ni_syscall(const struct pt_regs *__unused)
 {
 	return sys_ni_syscall();
 }
@@ -54,6 +55,12 @@ asmlinkage long __arm64_sys_ni_syscall(const struct pt_regs *__unused)
 #define __SYSCALL(nr, sym)	asmlinkage long __arm64_##sym(const struct pt_regs *);
 #include <asm/syscall_table_64.h>
 
+/*
+ * The sys_call_table[] is no longer used for system calls, but
+ * kernel/trace/trace_syscalls.c still wants to know the system
+ * call address.  All syscall entry points are __nobti, so anything
+ * trying to dispatch through this table will fault with kernel BTI.
+ */
 #undef __SYSCALL
 #define __SYSCALL(nr, sym)	[nr] = __arm64_##sym,
 
diff --git a/arch/arm64/kernel/syscall.c b/arch/arm64/kernel/syscall.c
index 325625dd5f17..d600db61062b 100644
--- a/arch/arm64/kernel/syscall.c
+++ b/arch/arm64/kernel/syscall.c
@@ -29,7 +29,8 @@ long sys_ni_syscall(void);
  *
  * This file is built with -fno-jump-tables, so the compiler cannot turn the
  * switches below into jump tables; @nr is therefore never used as an array
- * index.
+ * index.  The syscall entry points carry no BTI landing pad (__nobti) and
+ * must only ever be reached by these direct calls.
  */
 #undef __SYSCALL
 #define __SYSCALL(nr, sym)	case nr: return __arm64_##sym(regs);
-- 
2.34.1

