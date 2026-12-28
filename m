Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463352;
	b=bBqg6DgL6Pc0nR52TbXK3n7i64UpaUEjRWpSDwCrRlvd4rLS0Y+9I81OpjBt6lIT6jgl
	 xOBA75c0FDW4zyE4OdD5gouO/RaZsD4j5VEsgKaFi/uYYs+mLlhDFfenu5ns5+XXVML2Q
	 +X9SHNsuS7SD/5MS2ceQ1y6K7PoEFry9we8R2f6YxUZRoHxVW1Q4INRX8TUKmbx4rnHlG
	 n6rgfpap02SeD04+ywPL3IEzvzv7KaA7Gc7WuCrHcGLX6TbFObEyQ7f3fjilbGy2guwBY
	 0tV7PAu0yphInroJ+B4WcYDzlRKSMfD08usTlOzaqnhOiI9tFFZ+C9jzy1RSMrM2aMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463352;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=UnR1eiM9+OwKWtZ8zTCD1a3xE3GVL5HmfT04Toipq5A=;
	b=LSY8kyq4YuVfC2KaNYkc/iJFdQ2VJvWs7Z/uGOVsIc8nSfn3fY6DsNXV/T0C0Kgiy+Ru
	 AIBzfTG6ktUwVP/HnZm9b8BrR81GH/lDAMqK3rEy7EEje3s8Yh2hPvhB+qCno/ELm3Zgf
	 9nqH1xvakNQEzTofLk64EszFCZWl4r8Fx88ObR1RfMSoWtG5Z879b4b6c9L6g1Q5qwoYy
	 t+TXRBF4hBCo97w+bB/iECyGkCVWQqop/VVXuzBeuqY5dvxqNIDQ+1i4FSN85k3JXN/fZ
	 Exb1Jy0Ka64yqa8Nx5fwUi4u31Fn8xfj1VwJHEFrRXpgafnd9Gwm3v74zKRTjsralPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YWE1A7ln;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE68606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YWE1A7ln
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=UnR1eiM9+OwKWtZ8zTCD1a3xE3GVL5HmfT04Toipq5A=;
	b=YWE1A7lnpmlNPxK/vB6CxVCwDoghx/XSfFIYfahrv6RmoSG8VflhwUqLp+9mXIQk+rycynb/K
	xgz9zcGT62xob611C9diAASUWy1H5ksHaeEUkiCNvvIAKg4NDKqzY5sxo7gvWU5AxgYtl/+xSOY
	D8nZUhtDB4NyMJLvhOlYz8o=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jyc7D58qmzpT1H;
	Mon, 28 Dec 2026 21:07:04 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 2244E40561;
	Mon, 28 Dec 2026 21:09:06 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 28 Dec
 2026 21:09:05 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<linusw@kernel.org>, <ada.coupriediaz@arm.com>, <kevin.brodsky@arm.com>,
	<jonathan.cameron@oss.qualcomm.com>, <ardb@kernel.org>, <hppiscas@163.com>,
	<aneesh.kumar@kernel.org>, <kmehltretter@gmail.com>, <james.morse@arm.com>,
	<maz@kernel.org>, <yeoreum.yun@arm.com>, <ryan.roberts@arm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH 1/3] arm64: syscall: Dispatch system calls with direct calls
Date: Mon, 28 Dec 2026 21:09:29 +0800
Message-ID: <20261228130931.3205272-2-ruanjinjie@huawei.com>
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

Dispatching through sys_call_table[] makes every syscall entry point a
legitimate indirect branch target: the dispatch itself is a
data-dependent indirect branch, and the branch target can also be
influenced by speculative execution.

Dispatch through a binary decision tree of direct calls instead: the
branch targets are immediate operands of direct branches in read-only
kernel text.  Build syscall.o with -fno-jump-tables to keep the switch
a decision tree rather than a jump table, and with
-foptimize-sibling-calls so the syscall entry points are tail called,
as kernel builds otherwise disable sibling calls when frame pointers
are enabled.

sys_call_table[] is kept, as init_ftrace_syscalls() still resolves
syscall addresses through it, but nothing dispatches through it
anymore.  compat_sys_call_table[] has no users at all and is removed,
along with its declaration.

Build tested.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/include/asm/syscall.h |  6 ++-
 arch/arm64/kernel/Makefile       |  8 ++++
 arch/arm64/kernel/sys32.c        | 14 -------
 arch/arm64/kernel/syscall.c      | 63 +++++++++++++++++++++++++-------
 4 files changed, 62 insertions(+), 29 deletions(-)

diff --git a/arch/arm64/include/asm/syscall.h b/arch/arm64/include/asm/syscall.h
index e3e716575846..6b233598dc19 100644
--- a/arch/arm64/include/asm/syscall.h
+++ b/arch/arm64/include/asm/syscall.h
@@ -11,11 +11,15 @@
 #include <linux/rseq.h>
 
 typedef long (*syscall_fn_t)(const struct pt_regs *regs);
+typedef long (*syscall_call_t)(const struct pt_regs *regs, unsigned int nr);
 
+noinstr long arm64_sys_call(const struct pt_regs *regs, unsigned int nr);
+
+/* Not used for dispatch; init_ftrace_syscalls() resolves addresses from it. */
 extern const syscall_fn_t sys_call_table[];
 
 #ifdef CONFIG_COMPAT
-extern const syscall_fn_t compat_sys_call_table[];
+noinstr long arm64_compat_sys_call(const struct pt_regs *regs, unsigned int nr);
 #endif
 
 static inline int syscall_get_nr(struct task_struct *task,
diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
index 442f628bf9ce..57bf2459c527 100644
--- a/arch/arm64/kernel/Makefile
+++ b/arch/arm64/kernel/Makefile
@@ -13,6 +13,14 @@ CFLAGS_REMOVE_return_address.o = $(CC_FLAGS_FTRACE)
 CFLAGS_REMOVE_syscall.o	 = -fstack-protector -fstack-protector-strong
 CFLAGS_syscall.o	+= -fno-stack-protector
 
+# The syscall dispatchers must compile into binary decision trees of direct
+# (tail) calls rather than jump tables: the syscall entry points are __nobti
+# and cannot be the target of an indirect branch.  Kernel builds normally
+# disable sibling calls when frame pointers are enabled; the dispatchers
+# explicitly want them so that the syscall entry points return straight to
+# the syscall entry path.
+CFLAGS_syscall.o	+= -fno-jump-tables -foptimize-sibling-calls
+
 # When KASAN is enabled, a stack trace is recorded for every alloc/free, which
 # can significantly impact performance. Avoid instrumenting the stack trace
 # collection code to minimize this impact.
diff --git a/arch/arm64/kernel/sys32.c b/arch/arm64/kernel/sys32.c
index 8ac07aeb018d..5f015263f05d 100644
--- a/arch/arm64/kernel/sys32.c
+++ b/arch/arm64/kernel/sys32.c
@@ -111,17 +111,3 @@ COMPAT_SYSCALL_DEFINE6(aarch32_fallocate, int, fd, int, mode,
 {
 	return ksys_fallocate(fd, mode, arg_u64(offset), arg_u64(len));
 }
-
-#define __SYSCALL_WITH_COMPAT(nr, sym, compat) __SYSCALL(nr, compat)
-
-#undef __SYSCALL
-#define __SYSCALL(nr, sym)	asmlinkage long __arm64_##sym(const struct pt_regs *);
-#include <asm/syscall_table_32.h>
-
-#undef __SYSCALL
-#define __SYSCALL(nr, sym)	[nr] = __arm64_##sym,
-
-const syscall_fn_t compat_sys_call_table[__NR_compat32_syscalls] = {
-	[0 ... __NR_compat32_syscalls - 1] = __arm64_sys_ni_syscall,
-#include <asm/syscall_table_32.h>
-};
diff --git a/arch/arm64/kernel/syscall.c b/arch/arm64/kernel/syscall.c
index 2535cae9413d..0806445b6df5 100644
--- a/arch/arm64/kernel/syscall.c
+++ b/arch/arm64/kernel/syscall.c
@@ -20,6 +20,48 @@
 long compat_arm_syscall(struct pt_regs *regs, int scno);
 long sys_ni_syscall(void);
 
+#define __SYSCALL(nr, sym)		asmlinkage long __arm64_##sym(const struct pt_regs *);
+#define __SYSCALL_NORETURN(nr, sym)	__SYSCALL(nr, sym)
+#define __SYSCALL_WITH_COMPAT(nr, native, compat)	__SYSCALL(nr, native)
+#include <asm/syscall_table_64.h>
+
+/*
+ * Dispatch system calls with a binary decision tree of direct (tail) calls.
+ *
+ * This file is built with -fno-jump-tables, so the compiler cannot turn the
+ * switches below into jump tables; @nr is therefore never used as an array
+ * index.
+ */
+#undef __SYSCALL
+#define __SYSCALL(nr, sym)	case nr: return __arm64_##sym(regs);
+
+noinstr long arm64_sys_call(const struct pt_regs *regs, unsigned int nr)
+{
+	switch (nr) {
+#include <asm/syscall_table_64.h>
+	default: return __arm64_sys_ni_syscall(regs);
+	}
+}
+
+#ifdef CONFIG_COMPAT
+#undef __SYSCALL
+#define __SYSCALL(nr, sym)		asmlinkage long __arm64_##sym(const struct pt_regs *);
+#undef __SYSCALL_WITH_COMPAT
+#define __SYSCALL_WITH_COMPAT(nr, native, compat)	__SYSCALL(nr, compat)
+#include <asm/syscall_table_32.h>
+
+#undef __SYSCALL
+#define __SYSCALL(nr, sym)	case nr: return __arm64_##sym(regs);
+
+noinstr long arm64_compat_sys_call(const struct pt_regs *regs, unsigned int nr)
+{
+	switch (nr) {
+#include <asm/syscall_table_32.h>
+	default: return __arm64_sys_ni_syscall(regs);
+	}
+}
+#endif
+
 static long do_ni_syscall(struct pt_regs *regs, int scno)
 {
 	if (is_compat_task()) {
@@ -31,23 +73,16 @@ static long do_ni_syscall(struct pt_regs *regs, int scno)
 	return sys_ni_syscall();
 }
 
-static long __invoke_syscall(struct pt_regs *regs, syscall_fn_t syscall_fn)
-{
-	return syscall_fn(regs);
-}
-
 static void invoke_syscall(struct pt_regs *regs, unsigned int scno,
-			   unsigned int sc_nr,
-			   const syscall_fn_t syscall_table[])
+			   unsigned int sc_nr, syscall_call_t syscall_call)
 {
 	long ret;
 
 	add_random_kstack_offset();
 
 	if (likely(scno < sc_nr)) {
-		syscall_fn_t syscall_fn;
-		syscall_fn = syscall_table[array_index_nospec(scno, sc_nr)];
-		ret = __invoke_syscall(regs, syscall_fn);
+		scno = array_index_nospec(scno, sc_nr);
+		ret = syscall_call(regs, scno);
 	} else {
 		ret = do_ni_syscall(regs, scno);
 	}
@@ -56,7 +91,7 @@ static void invoke_syscall(struct pt_regs *regs, unsigned int scno,
 }
 
 static __always_inline void el0_svc_common(struct pt_regs *regs, int scno, int sc_nr,
-					   const syscall_fn_t syscall_table[])
+					   syscall_call_t syscall_call)
 {
 	unsigned long flags = read_thread_flags();
 	unsigned long work;
@@ -120,20 +155,20 @@ static __always_inline void el0_svc_common(struct pt_regs *regs, int scno, int s
 			goto trace_exit;
 	}
 
-	invoke_syscall(regs, scno, sc_nr, syscall_table);
+	invoke_syscall(regs, scno, sc_nr, syscall_call);
 trace_exit:
 	syscall_exit_to_user_mode_work(regs);
 }
 
 void do_el0_svc(struct pt_regs *regs)
 {
-	el0_svc_common(regs, regs->regs[8], __NR_syscalls, sys_call_table);
+	el0_svc_common(regs, regs->regs[8], __NR_syscalls, arm64_sys_call);
 }
 
 #ifdef CONFIG_COMPAT
 void do_el0_svc_compat(struct pt_regs *regs)
 {
 	el0_svc_common(regs, regs->regs[7], __NR_compat32_syscalls,
-		       compat_sys_call_table);
+		       arm64_compat_sys_call);
 }
 #endif
-- 
2.34.1

