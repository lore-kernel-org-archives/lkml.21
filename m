Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718236;
	b=jBCgReUflOAqhESLKyZOvNHnQy3NYiUMhXSM7xPDn9ra7A2/LPuQrpK0NhGJqIkX7Bj0
	 sRjKcsMvG9/9VKPeo6Zj4FqRXKz5OLsl+M8wCcSCzH2auSfeBObIPx81j4fiX/Oh4j2NU
	 vX+kcCcSeRvBgs4rMw5cEPk4IOGwW2ZpOc3qw+8Jj1w5MZz5qHZsuZH5w6pNTeltpvdWT
	 RhH5ENTieNp23XR/uuje3ktQGkkSBFA3TrwSD0ahwd60lIA134JtGjzUCeTmocDh7d+iD
	 SnFtFCathC781Tv+QaBCgxHZfiFUgm+jGwPgQWbpelFuPc7GqScG/bBqcUwvzm1LrZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718236;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=h77mDfD5y7le4ZpnCLYm2Y02nayD3z6M86/e/7s9GPg=;
	b=gWWIvK15dpuKmJVqBQNvc1CXqEIhAm4Zdy67lKYkEKdIIA7+SP6xR6FF+vdyvLKnOdh6
	 9hVM+jAcNjRKziwzRECn8uZX3CeN9WxjFIy9quOQQgGBOCIUzmWOXXpcuuHThtFsFEdWT
	 TX3c/f1Mu6kBY0gs6F8WLdIBCzselV2f2qgcSNywM4WcD1PFY6TsGAFO6ExjYd/baJcOa
	 18iQ7F18MjgmecJPBhkZArLnNbE8NsBFoHDWKT6+Aj1UeXT/WNBk2y9GO0C/f9L335bMk
	 eA56193VqNjbYU6UrWBb8QW790Yi7LzS9OFd/isvmb/Gx7GGqzXOdR2dlMYZgCN9hng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gMbch6zm;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48001606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48001606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gMbch6zm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=h7
	7mDfD5y7le4ZpnCLYm2Y02nayD3z6M86/e/7s9GPg=; b=gMbch6zmfoy/r6sxBe
	vRRfgs39fdI5viqSozT8fefq0gIg29hGYnufrO2Ubn0dbMGnaEkX96TRq2eTxGYa
	xjhNWC100F170O9zGiozZQIpVBuEJFzYtguWybRHqYDkjEQTXwYbenHKend4n73T
	EdVKxL+VFIpdK/gva+fypVVEA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3Vxpovhdrawi+NQ--.17481S2;
	Tue, 08 Dec 2026 16:23:05 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tglx@kernel.org,
	peterz@infradead.org,
	luto@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	paulmck@kernel.org,
	boqun@kernel.org,
	dvyukov@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] rseq: run slice cleanup before syscall user dispatch returns
Date: Tue,  8 Dec 2026 08:23:04 +0000
Message-Id: <20261208082304.495996-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <87tskpjduq.ffs@fw13>
References: <20261207144359.4092975-1-shawnq1@163.com> <87tskpjduq.ffs@fw13>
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
X-CM-TRANSID:_____wD3Vxpovhdrawi+NQ--.17481S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw43CFWxtr15Jr1UtrW7CFg_yoWrXw4UpF
	Z0y343Ca18Ka1jy397uF42q3yF9395JrWDJFyqgr4Yy3Z8Grnaqr4jvayjyFW7ur9xWFW7
	Zr40934fZr15XaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2ZXOUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0AlqeGsXvmmx1gAA3H

Syscall user dispatch can return from syscall_trace_enter() before
rseq_syscall_enter_work() runs. A SIGSYS handler can therefore execute
while the task still has a granted slice, and a pending reschedule is
not handled at syscall entry.

Run the rseq slice work before syscall user dispatch. An intercepted
syscall then ends the grant and processes any pending reschedule before
control returns to userspace.

Fixes: dd0a04606937 ("rseq: Implement syscall entry work for time slice extensions")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Changes in v2:
- Move rseq slice work before syscall user dispatch, as suggested.
- Remove the syscall_skipped argument and keep rseq_slice_yield() handling
  in the existing syscall-entry path.

Testing on x86-64 QEMU TCG, Linux 7.4.0-rc6-next-20261207:
- Five intercepted getpid() iterations: the SIGSYS handler observed the
  grant in 3/5 baseline iterations and 0/5 patched iterations. The
  baseline timer can revoke the grant before signal delivery.
- The normal-syscall control cleared the grant on both kernels.
- Patched kernel built and completed both QEMU tests without warnings
  or panic.

Thomas, I moved the rseq entry work ahead of SUD as suggested and removed
the extra syscall_skipped argument. The concrete case is an intercepted
syscall returning to the SIGSYS handler while the slice grant is still
visible; the early return also skips entry-time reschedule handling. The
existing rseq entry path runs before SUD, so syscall-specific handling,
including yield-state updates, stays in its established path. This is a
scheduling-state correctness issue.

Gist: https://gist.github.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc
Patch: https://gist.githubusercontent.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc/raw/a8997b86f531aec1ea49ffaa1c2147a86643fb02/fix-v2.patch
PoC: https://gist.githubusercontent.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc/raw/d42cdba83aee74241da12b7448703b75d7fb8b38/poc.c
Console output: https://gist.githubusercontent.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc/raw/391a376d0257c130f95534770bbab64f5726c5cc/console-output-v2.txt
Kernel config: https://gist.githubusercontent.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc/raw/5d2cad7a836eec80a7d87403dd68da655266b742/kernel-config-v2.txt

Thanks for the review.
---
 include/linux/entry-common.h | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/include/linux/entry-common.h b/include/linux/entry-common.h
index 15278416f..fc482cd0c 100644
--- a/include/linux/entry-common.h
+++ b/include/linux/entry-common.h
@@ -65,24 +65,20 @@ void syscall_enter_audit(struct pt_regs *regs);
 static __always_inline bool syscall_trace_enter(struct pt_regs *regs, unsigned long work,
 						long syscall)
 {
+	/* A syscall ends a granted slice, including when SUD intercepts it. */
+	if (work & SYSCALL_WORK_SYSCALL_RSEQ_SLICE)
+		rseq_syscall_enter_work(syscall);
+
 	/*
-	 * Handle Syscall User Dispatch.  This must comes first, since
-	 * the ABI here can be something that doesn't make sense for
-	 * other syscall_work features.
+	 * Handle Syscall User Dispatch before the remaining syscall_work
+	 * features, since its ABI can be something that doesn't make sense
+	 * for them.
 	 */
 	if (work & SYSCALL_WORK_SYSCALL_USER_DISPATCH) {
 		if (syscall_user_dispatch(regs))
 			return false;
 	}
 
-	/*
-	 * User space got a time slice extension granted and relinquishes
-	 * the CPU. The work stops the slice timer to avoid an extra round
-	 * through hrtimer_interrupt().
-	 */
-	if (work & SYSCALL_WORK_SYSCALL_RSEQ_SLICE)
-		rseq_syscall_enter_work(syscall);
-
 	/* Handle ptrace */
 	if (work & (SYSCALL_WORK_SYSCALL_TRACE | SYSCALL_WORK_SYSCALL_EMU)) {
 		if (!arch_ptrace_report_syscall_permit_entry(regs) ||
-- 
2.34.1

