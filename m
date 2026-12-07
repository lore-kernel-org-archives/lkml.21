Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654682;
	b=xbhcskS9UkOKDmcXPEwTfMAUuYtUssQHOO6BrbVnI2dpHam/H0aFWrQaCoTrzu8wQLVy
	 cn0DsPhtlWZS0urIUlUPL4M9DcG8RyTpJ2Lvv2XiWYcklZlrwqvGTJgLTnKpYoVRkugom
	 0sW5MykAKQQcPe6gJK8Hc6xgKvexo9XSdEObw/fPybFR5pE2UjLwqeLTzQ3eWVMtjZtuW
	 b80TnsGEhZe3zlHiieCPKoacawzh4k+0TR4LqMjQzaUFEdU2HuNzjjuysA+k9OEeiYsCe
	 63/OULEnWeZs/Pd/IFO7YibajAmwrqvbI+85IEA4lrmWTU3NLR9piPyvPMG02pPWfOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654682;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=oPG6qqXD2yaVD5czqFn5uFMMiMX5inRgcE3Aa0xqCOk=;
	b=hdtpZZVljRGajOKRN+/QwBznZ9NO3uM25cLoVYpOdD22AC74i4nnXJstZpiDIdeJ5gyL
	 jswHpaQU3LfCcRivyTD88/9+hczKFoSEY7X2VtwdF+TH2bAA9E65+EIPr3ZUxRYW7DtIT
	 0Hy73tTeS6kmBYqrMyVQnUINNvsj9YadFEOjycNMl+tMSHlDO1tkyscVpCxr9HP74uPMS
	 HsG3w1oDs8lSVPM3EznjyWoCw9kOOqO8ZWFUSXJvc+gx8X02VX+9imBzyuVrZTy8jbKcL
	 9IL2UHDsM0brmuE+Iyx/P253cmI1eFGBRf8q66s+Hd71tAJnmoyitJYIPj1FB7X/ZKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ePGZ3xgf;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0525B606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0525B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ePGZ3xgf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=oP
	G6qqXD2yaVD5czqFn5uFMMiMX5inRgcE3Aa0xqCOk=; b=ePGZ3xgfNUT/sLvU/z
	OlCMESg3ubZw5XnYynmOCVRE3VbgLu43DZTpRBEFsa3iKnvfxLLrJT4UahT6+/YG
	Cq9GUKEJo0IC8Uf3hGIT/JR3GfznTCvBNisSCSI0hcJZWAjK6wlw/aZdms6hE1SK
	FR5pzWx825F5cc0TCZ3XccTXM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3P8AvxhZrnlwtMg--.63839S2;
	Mon, 07 Dec 2026 22:44:00 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tglx@kernel.org,
	peterz@infradead.org,
	luto@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	paulmck@kernel.org,
	boqun@kernel.org,
	dvyukov@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rseq: run slice cleanup before syscall user dispatch returns
Date: Mon,  7 Dec 2026 14:43:59 +0000
Message-Id: <20261207144359.4092975-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3P8AvxhZrnlwtMg--.63839S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3ArWDAw13GrWkKrykKF1DGFg_yoW7GFy7pr
	s8Ca4UGF48Gw10yFZ7uw4DZay8u3W3GryDJFyv9r4rA3W3tr1Sqr1qva4jyF17Ar9IgFWj
	vrWS9ry8uryjvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jzc_-UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0BAeLGsWxjCMDQAA34

Hello,

syscall_trace_enter() handles syscall user dispatch before running
rseq_syscall_enter_work(). When syscall user dispatch intercepts a syscall,
the early return skips the rseq slice cleanup. A SIGSYS handler can therefore
observe a slice grant that should have been revoked on syscall entry.

Run the rseq entry work on the intercepted path before returning. Pass an
explicit flag so an intercepted rseq_slice_yield syscall does not set the
yielded result even though its syscall body did not run.

With the default slice window under QEMU TCG, two baseline diagnostic runs
retained the granted bit in all five SIGSYS handler entries. Two patched runs
retained it in none. A normal-syscall control still clears the grant. A
separate intercepted-yield control confirms that the blocked yield does not
leave a false successful-yield result.

The Gist contains the reproducer, intercepted-yield control, initramfs
builder, kernel configuration, and baseline/patched console output.

HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
git tree:       e278a1c710c228a94d5da930ac0404597987c57e
source version: Linux 7.4.0-rc5
architecture:   x86-64
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           QEMU emulator version 6.2.0

Gist: https://gist.github.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc
PoC: https://gist.githubusercontent.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc/raw/d42cdba83aee74241da12b7448703b75d7fb8b38/poc.c
Console output: https://gist.githubusercontent.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc/raw/9f7b93d21d487aeaf7a3ecae11c40ea514bc17b8/console-output.txt
Kernel config: https://gist.githubusercontent.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-config.txt

Thanks,
Shawn Shao

Fixes: dd0a04606937 ("rseq: Implement syscall entry work for time slice extensions")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
include/linux/entry-common.h |    8 ++++++--
 include/linux/rseq.h         |    4 ++--
 kernel/rseq.c                |    4 ++--
 3 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/include/linux/entry-common.h b/include/linux/entry-common.h
index 15278416f8860..f3d53373bc8fb 100644
--- a/include/linux/entry-common.h
+++ b/include/linux/entry-common.h
@@ -71,8 +71,12 @@ static __always_inline bool syscall_trace_enter(struct pt_regs *regs, unsigned l
 	 * other syscall_work features.
 	 */
 	if (work & SYSCALL_WORK_SYSCALL_USER_DISPATCH) {
-		if (syscall_user_dispatch(regs))
+		if (syscall_user_dispatch(regs)) {
+			/* The intercepted syscall still terminates a granted slice. */
+			if (work & SYSCALL_WORK_SYSCALL_RSEQ_SLICE)
+				rseq_syscall_enter_work(syscall, true);
 			return false;
+		}
 	}
 
 	/*
@@ -81,7 +85,7 @@ static __always_inline bool syscall_trace_enter(struct pt_regs *regs, unsigned l
 	 * through hrtimer_interrupt().
 	 */
 	if (work & SYSCALL_WORK_SYSCALL_RSEQ_SLICE)
-		rseq_syscall_enter_work(syscall);
+		rseq_syscall_enter_work(syscall, false);
 
 	/* Handle ptrace */
 	if (work & (SYSCALL_WORK_SYSCALL_TRACE | SYSCALL_WORK_SYSCALL_EMU)) {
diff --git a/include/linux/rseq.h b/include/linux/rseq.h
index 7ef79b25e714b..7bb08d9563708 100644
--- a/include/linux/rseq.h
+++ b/include/linux/rseq.h
@@ -191,10 +191,10 @@ static inline void rseq_syscall(struct pt_regs *regs) { }
 #endif /* !CONFIG_DEBUG_RSEQ */
 
 #ifdef CONFIG_RSEQ_SLICE_EXTENSION
-void rseq_syscall_enter_work(long syscall);
+void rseq_syscall_enter_work(long syscall, bool syscall_skipped);
 int rseq_slice_extension_prctl(unsigned long arg2, unsigned long arg3);
 #else /* CONFIG_RSEQ_SLICE_EXTENSION */
-static inline void rseq_syscall_enter_work(long syscall) { }
+static inline void rseq_syscall_enter_work(long syscall, bool syscall_skipped) { }
 static inline int rseq_slice_extension_prctl(unsigned long arg2, unsigned long arg3)
 {
 	return -ENOTSUPP;
diff --git a/kernel/rseq.c b/kernel/rseq.c
index e75e3a5e312c8..4e98ce1aad897 100644
--- a/kernel/rseq.c
+++ b/kernel/rseq.c
@@ -692,7 +692,7 @@ static void rseq_slice_validate_ctrl(u32 expected)
  * applications, where the code requesting the grant cannot control the
  * code within the critical section.
  */
-void rseq_syscall_enter_work(long syscall)
+void rseq_syscall_enter_work(long syscall, bool syscall_skipped)
 {
 	struct task_struct *curr = current;
 	struct rseq_slice_ctrl ctrl = { .granted = curr->rseq.slice.state.granted };
@@ -725,7 +725,7 @@ void rseq_syscall_enter_work(long syscall)
 		if (!curr->rseq.event.sched_switch) {
 			rseq_slice_set_need_resched(curr);
 
-			if (syscall == __NR_rseq_slice_yield) {
+			if (!syscall_skipped && syscall == __NR_rseq_slice_yield) {
 				rseq_stat_inc(rseq_stats.s_yielded);
 				/* Update the yielded state for syscall return */
 				curr->rseq.slice.yielded = 1;
-- 
2.34.1

