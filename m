Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201489;
	b=N50hIZT00uimTMGPlkXh8VkN8FmyG8AYU0A7XBv3LQX5R6cH0amBzcACt1GVjK2e6gT7
	 gS2XwwwpCcDvpzaKr1o/zRKRoB29L1z1RwBnJYf4ZHU8x1C5YjZkti3oj3uA+vOEnR2n5
	 8NXgjnaa0nC44d7J9/hNoSsZOtoW9HrNlGWeV7lG4BlaF3VmAe75xxjQwW/kAhvD9YZRu
	 A6fIiV7bmOaqON5vZijaJ3VCusBttocM6u9wuz3flXdqVVkiueNGE310Wya7FMqNQqaCp
	 HnKawZEne06u+sWCx2MCJgsJdOowlr14MpzYmQMqE7p7rctN8YVGWCcwAJiqNwLYjJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201489;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=oaynflRqKfwhOdpo5/zN6ZbedtiYeEFJ81+aMjXRp+0=;
	b=pR2QP29YtqmNeuaLW5NcjDTecq0XeCq9VJbfjVoPSXLNims9Ql9JlHkXSS71gSCkOA+t
	 jqXCrqXfJXsPtFACRdyiSr46NWs86IXMM7/WgAv4oMYYRrZLwqlfbOrPUDQbpHTy0kTxZ
	 IKlK9AkzaZQO0s0UrKziNZQTmul/Bq86WdnR3nvYzFuyOqh3wzeH6A8Rfmn7wlqnAkuF9
	 4N2TqaUeFG7iWHt6AnZBJxxJJ8IlIPOg+b7KDmqLTPSVORJfThGEBq7JhCzpY613hWx2X
	 jXGrPs2dSHkmf3vM2gCXXIegCRC2uudhU/knufUOdO1hAoHIR0EWWAbMAXMTUnsLReg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SZn8V00G;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1EB606A695
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1EB606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SZn8V00G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=oa
	ynflRqKfwhOdpo5/zN6ZbedtiYeEFJ81+aMjXRp+0=; b=SZn8V00GBG3IFRjJJp
	zrIfP4R1JMrPb7oA+/Qak33qGaAB9R4LuO+/MT72+2WKDMEiNb25SCHyj9WGqTab
	Wap1EuWq1EOgciQ26YfgrB9sQ7YmnXVv027Im47yu9nlmnRFL8MGaBvDCefWiYh7
	r3uRH2k+Mq1kwg9DK3WAH5Sc8=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD318rS2w9rOLh7Lw--.39478S2;
	Wed, 02 Dec 2026 16:50:27 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tglx@kernel.org,
	peterz@infradead.org,
	mathieu.desnoyers@efficios.com
Cc: Andy Lutomirski <luto@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Dmitry Vyukov <dvyukov@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rseq: Clear yield state when syscall entry aborts
Date: Wed,  2 Dec 2026 08:50:26 +0000
Message-Id: <20261202085026.1020727-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD318rS2w9rOLh7Lw--.39478S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtF4UJw15Cr4fAFyfWw18uFg_yoW7urWxpF
	s0y3yrKr4kKwn8A393ur1UW3yY93sxG3yDGF1jgr4rAa13JF1Yqr4v9as0yF17Zr97KFWa
	vF409a4DCa15ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcTmfUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hPJ12sP29Pt+wAA3F

rseq_syscall_enter_work() can set the yield result before ptrace and seccomp
policy checks run. If either check prevents the syscall from being dispatched,
the syscall body does not consume that result. A later rseq_slice_yield() can
then return a stale success.

Clear the one-shot result when syscall entry rejects the call, and when ptrace
changes the syscall number so the yield body cannot consume the original
result. The normal rseq_slice_yield() path continues to consume its result in
the syscall body.

The time-slice extension is opt-in. This is a correctness issue in the return
value; the reproducer does not demonstrate memory corruption or a privilege
boundary bypass.

Fixes: dd0a04606937 ("rseq: Implement syscall entry work for time slice extensions")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Testing:
- x86-64 bzImage build with CONFIG_RSEQ_SLICE_EXTENSION=y passed.
- The x86-64 syscall-entry object compiled with CONFIG_RSEQ_SLICE_EXTENSION
  disabled.
- On the unpatched kernel, three fresh QEMU TCG boots returned 1 from the
  allowed yield after the preceding seccomp-denied yield, with slice_ctrl=0.
- With the patch, two fresh boots returned 0 for that sequence.
- The patched no-grant control passed 10,000 denied/allowed pairs and returned
  0; the live-grant control retained the expected return value of 1.
- git apply --check and checkpatch.pl --strict passed; checkpatch reported
  0 errors and 0 warnings.

Reproducer and results:
https://gist.github.com/shaos26/525e502547c0fd673e93067aed7f6d88
console output: https://gist.githubusercontent.com/shaos26/525e502547c0fd673e93067aed7f6d88/raw/d7eb70ad659d30fc8a4ae012515270b9a8148ff3/console-output.txt
kernel config: https://gist.githubusercontent.com/shaos26/525e502547c0fd673e93067aed7f6d88/raw/2ef579c9651051d222d532a9d339d3fccb7a985a/kernel-config.txt
PoC: https://gist.githubusercontent.com/shaos26/525e502547c0fd673e93067aed7f6d88/raw/a2a99144687e987376c8b045b3f29eeb5098c88d/poc.c
initramfs init: https://gist.githubusercontent.com/shaos26/525e502547c0fd673e93067aed7f6d88/raw/97e031180a22a2c59c037d6b01f872a50dbd7895/init
initramfs builder: https://gist.githubusercontent.com/shaos26/525e502547c0fd673e93067aed7f6d88/raw/32d33092bc0c0920a6389bf98e0ddab8b5c6eeec/build-initramfs.sh
QEMU runner: https://gist.githubusercontent.com/shaos26/525e502547c0fd673e93067aed7f6d88/raw/5d44df3440bbfb04518763279006a9ad8144731b/run-qemu.sh
reproduction steps: https://gist.githubusercontent.com/shaos26/525e502547c0fd673e93067aed7f6d88/raw/d123a444579160125457b3c7e39a7e2cec5b8c01/reproduction.md
reproduction wrapper: https://gist.githubusercontent.com/shaos26/525e502547c0fd673e93067aed7f6d88/raw/40a5c2d5fe81024f4020b146240d010f575463dc/reproduce.sh
patch file: https://gist.githubusercontent.com/shaos26/525e502547c0fd673e93067aed7f6d88/raw/8a1710df3bfb7155cc0f13e25bb872c0134558df/fix.patch

 include/linux/entry-common.h | 14 +++++++++++++-
 include/linux/rseq.h         |  2 ++
 kernel/rseq.c                |  5 +++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/include/linux/entry-common.h b/include/linux/entry-common.h
index 15278416f8860..557d55cb8cd34 100644
--- a/include/linux/entry-common.h
+++ b/include/linux/entry-common.h
@@ -140,15 +140,27 @@ static __always_inline bool syscall_trace_enter(struct pt_regs *regs, unsigned l
 static __always_inline bool syscall_enter_from_user_mode_work(struct pt_regs *regs, long *syscall)
 {
 	unsigned long work = READ_ONCE(current_thread_info()->syscall_work);
+	long syscall_nr;
 
 	if (!(work & SYSCALL_WORK_ENTER))
 		return true;
 
-	if (unlikely(!syscall_trace_enter(regs, work, *syscall)))
+	syscall_nr = *syscall;
+
+	/*
+	 * rseq entry work can prepare a yield result before ptrace or seccomp
+	 * decides whether to invoke the syscall.
+	 */
+	if (unlikely(!syscall_trace_enter(regs, work, *syscall))) {
+		rseq_syscall_enter_clear_yielded();
 		return false;
+	}
 
 	/* Reread the syscall number as it might have been modified */
 	*syscall = syscall_get_nr(current, regs);
+	/* A changed syscall number cannot consume the original yield result. */
+	if (unlikely(*syscall != syscall_nr))
+		rseq_syscall_enter_clear_yielded();
 
 	return true;
 }
diff --git a/include/linux/rseq.h b/include/linux/rseq.h
index 7ef79b25e714b..0971ace23ee73 100644
--- a/include/linux/rseq.h
+++ b/include/linux/rseq.h
@@ -192,9 +192,11 @@ static inline void rseq_syscall(struct pt_regs *regs) { }
 
 #ifdef CONFIG_RSEQ_SLICE_EXTENSION
 void rseq_syscall_enter_work(long syscall);
+void rseq_syscall_enter_clear_yielded(void);
 int rseq_slice_extension_prctl(unsigned long arg2, unsigned long arg3);
 #else /* CONFIG_RSEQ_SLICE_EXTENSION */
 static inline void rseq_syscall_enter_work(long syscall) { }
+static inline void rseq_syscall_enter_clear_yielded(void) { }
 static inline int rseq_slice_extension_prctl(unsigned long arg2, unsigned long arg3)
 {
 	return -ENOTSUPP;
diff --git a/kernel/rseq.c b/kernel/rseq.c
index e75e3a5e312c8..90e9eddeeb140 100644
--- a/kernel/rseq.c
+++ b/kernel/rseq.c
@@ -743,6 +743,11 @@ void rseq_syscall_enter_work(long syscall)
 		force_sig(SIGSEGV);
 }
 
+void rseq_syscall_enter_clear_yielded(void)
+{
+	current->rseq.slice.yielded = 0;
+}
+
 int rseq_slice_extension_prctl(unsigned long arg2, unsigned long arg3)
 {
 	switch (arg2) {

