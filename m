Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855705;
	b=tpTm/37MmhzFXjNeKjCUWp+NTkQQNIC+AeAgGDLwfKLBLVvhmtSHTR0wcZq+aVmpmZwu
	 wfjcW94DGmTLWmTlR5RGcF2Wsd4BXHr3/9tY4OOCRoHhhBrtMV7IYbwWbuLQRUNSVRfVy
	 fMGgUaYOVEX8aey/4PCnX7iDujlMMmd4wk8v5IC3/Iw6q1WwVUADP2s2n0Mx4pNAra8vh
	 5ICMw/+JhdyrG0DRrBguWxKA7j9rSeq/BHbbB1ZMpl3Ms5b/dQmzzkdMCi/Ti6M0jnju7
	 /Huc7KZaKWgOFvaMH30uQuKVSUltAoKgoHFoci+8HN5HITH/m9G/IkJemyP93RhhHEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=paB51gnhozgkXx2w2fzRgWXYe+3sM4+T9nsBN0Icjl8=;
	b=QpHGyZ7y/JhEkoQJtzcrMs1DAUDpGUMxzaw8MKbJkaUUKll6vS65OuMaqttpjF0g66Ll
	 PzZjYZU33LnO9N321hocaUWKuwvwZ8yQ3Zp++dWchfO6iMQ9i//fV/2LurIVIqmXkyFkB
	 WGpRv5bs68mW5Gwo3jZTZ9i7YHkTGUQB8uCtNIesokco5jw1+D8rEBjZuJHfkUZaAN879
	 8vV8oxGHZPd7Bv9G4alCum12i2v4PBDkFClpbs6ToFK12vXxHg7Sl8mXNcFgvxUlzVGVP
	 zdKHUKjN7EVh7lHmtqtBa5Zl/4ZDMsa8jdOhufthNQN3kCbHd7rkJoYhHHvfixYoEIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LEb43OUH;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4303B606A327
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4303B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LEb43OUH
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f045e399acso15565015ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796855704; x=1797460504; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=paB51gnhozgkXx2w2fzRgWXYe+3sM4+T9nsBN0Icjl8=;
        b=LEb43OUH0IG/0Mx0qNE+tDja8onTpV1NdnQmgAcqq6ayAzor3i0teNU/J6NzhAg/f1
         j560ESq2nYolpfY0Qum/vPDe2MkOGqi63o6Vfex+Y32hBgTxtL5xzpwuzTxjA02Vl6oV
         JkyP7ClyScGykRT5V3NrmIAJlXaTG8TmstMeh40j1ocm4geB/0eSZ2EbFLR1KhB22/Cg
         3OsiZJGzE60whpKzwXKz6frwbJzVWd3IiXYd87jzYEj4bKkoRC6QfB4XMeJdWem79dr5
         sVcw8edPwfjQugzeHjsCB6o8zwPMy9YP0bBHJD9PoqEuEV1WSGp0IoMw4DN3byiRE4ks
         aqkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855704; x=1797460504;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=paB51gnhozgkXx2w2fzRgWXYe+3sM4+T9nsBN0Icjl8=;
        b=UM7Xt6qp3pcVriBLpg5iu4y9LjdsJDjY+wb1yKDqVSFFR/mQ1CLGC3qAykcO7//Asc
         fph08GhxkV+GR7nL4TY+8nrjzr3TpQmnR/9d7WkaZ7pxjnXJgXM6Y/YlTDIEPI9kX6/H
         oYFwhlwFE1Z05EbWLLy60rAJO2DdUtKybTn38WRoa+Ncbpr/V46mVuhzeNT6pG9vUegh
         e0O+pYJpMhZWhgrG2P0L+nWFpn45trr+scHASmq06S8tlJJGXBqmkm0A035IoXAKUm7f
         Bf11eF+yQHXEsgMbuEt0CcOSFX6tWP/z3iTykLNqHsM13Zll5s34f2HS8r+wojd9cL7D
         Kv5w==
X-Forwarded-Encrypted: i=1; AL+hErFsGCeF6gazIv1M5LOmmYXyfdCgykw5XrLjNvp9ebaiPUAfwDIh0JsHqOKWMUWPxUol0L06a4mxBtmbK5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYcFG8GgbSpqtY6ETp25AMHsTkYURw4q6sQQXZKyS63ryYW5zC
	GWCrxAUCk9b3jSaJRt05n8b4RMHY4ZjDCLu1u7VrYcOQSPsx4YSgc7lgiPJ3aRTkO830EUGqIkF
	dDZrQTQ==
X-Received: from plfp7.prod.google.com ([2002:a17:902:e747:b0:2ef:d803:380a])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1a67:b0:2f1:4cb0:78db
 with SMTP id d9443c01a7336-2f42c5559e9mr42560365ad.35.1796855704450; Wed, 09
 Dec 2026 14:35:04 -0800 (PST)
Date: Wed,  9 Dec 2026 22:34:59 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209223459.3959288-1-weihsu@google.com>
Subject: [PATCH] ARM: ptrace: return -ENOSYS for user-issued syscall(-1) when traced
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>, Oleg Nesterov <oleg@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	weihsu@google.com
Content-Type: text/plain; charset="UTF-8"

In arch/arm/kernel/entry-common.S, __sys_trace treats scno == -1 as a
sentinel indicating that ptrace or seccomp skipped the syscall and jumps
directly to __sys_trace_return_nosave with regs->ARM_r0 preserved.

When syscall tracing work is active (for example, CONFIG_AUDITSYSCALL=y
or seccomp) and userspace itself invokes syscall(-1), syscall_trace_enter()
returns -1 without updating regs->ARM_r0. As a result, __sys_trace returns
the untouched first argument register to userspace instead of -ENOSYS,
causing LTP's syscall02 test to report that syscall(-1) succeeded.

Pre-seed regs->ARM_r0 with -ENOSYS at entry to syscall_trace_enter() when
syscall_get_nr(current, regs) == -1, matching arm64's el0_svc_common() and
ARM's own syscall_set_nr() convention. Tracers and seccomp filters running
afterwards can still override ARM_r0 if they choose to skip or emulate the
syscall.

Note: without _TIF_SYSCALL_WORK set, ARM's fast path routes 0xffffffff
(>= __ARM_NR_BASE) to arm_syscall()/bad_syscall(), which raises SIGILL;
this patch specifically fixes the traced path where syscall(-1) silently
returned success.

Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/kernel/ptrace.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm/kernel/ptrace.c b/arch/arm/kernel/ptrace.c
index ed7a2a87a..1164394c9 100644
--- a/arch/arm/kernel/ptrace.c
+++ b/arch/arm/kernel/ptrace.c
@@ -850,6 +850,16 @@ asmlinkage int syscall_trace_enter(struct pt_regs *regs)
 {
 	int scno;
 
+	/*
+	 * __sys_trace treats scno == -1 as a request to skip the syscall
+	 * and return regs->ARM_r0 directly. If userspace itself issued
+	 * syscall(-1), pre-seed ARM_r0 with -ENOSYS (matching arm64 and
+	 * syscall_set_nr()) so we do not return an untouched argument
+	 * register as success when tracing does not override the return value.
+	 */
+	if (syscall_get_nr(current, regs) == -1)
+		syscall_set_return_value(current, regs, -ENOSYS, 0);
+
 	if (test_thread_flag(TIF_SYSCALL_TRACE))
 		report_syscall(regs, PTRACE_SYSCALL_ENTER);
 
-- 
2.47.0
