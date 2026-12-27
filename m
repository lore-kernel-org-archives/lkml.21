Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366190;
	b=VLgUP3N0odp+fiO8+uaMlewWBl8y4lGft5zMoo0BbSVjoravtzO1GnFaejX7v+e8OAF9
	 td/tJ/SGEsXbsMxOAhZC0V9QBPuzghzMRcdyNUVkRjq91NXaC1lCZO5+Phsff7keVgI7a
	 pEW5fhkcWbO3AEb+P6pUXF8M5Ga2LhOp//bdVlP+qecYWTcBIsgkaOX+th6iqJ8v41IKg
	 1Mvw9mVNBRYVMzdjfdU+u87al0wG8UZmoJJloz44IY1/U8YnImuXuDQ+IGKrl8vTbEIJV
	 mL3U4CoV5zYxHrVtwXLxVgVlGGX6KIOX/3t5yH+m8QbJatcF637xqK4fH4dsmj8jytA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wi1q1ZcA+mleDHk1EYYEibZqCbgrFSSBntRLcidv3ts=;
	b=2XgtKg1ItxVSNMEyMXXKobC80Rs/Ckm1PSVwJ5b7dYeRHHCd3FNLfKgOV01ZrUU70uhX
	 LphXlxQv1qYHqQqyoE2+TjRtAT4Jqr2cfl14Qbddm0zE2k4Ma5LoDP7/454IOfkh5LV8M
	 RF0o1bu4AnratNQ3m+IEPf2SzEt6F7SfxLNbb0m2/hgDxAa78X4WzETIBTwyTQumCKC46
	 SAIjswJgS9bC/yk1aiw952m1oh0b3VaLLNKtM26rpp2sRhAOTho32UTx8qb/tn2rAVY+r
	 H0jYdPqmdsoYyn7SQQWkOimAeqgoEdnDFOFmzzDMMjOkVG287P2PzVb1cAKqEqfVuZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VEY4+0rW;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F81E606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F81E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VEY4+0rW
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f15e363f36so1055604f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798366189; x=1798970989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wi1q1ZcA+mleDHk1EYYEibZqCbgrFSSBntRLcidv3ts=;
        b=VEY4+0rWrynQ465r/ncBE9tfndQITFE88C7iQb0qu5ZApkR1Om6qvj2ryPIM74y3h8
         ns5PrM7QbHoKZwuXeMHUnLW3OYLFX2QbXaAKyo8lGbUCJgtTTeHUtiLgYkEi4MT30rWX
         ZYxah8Lx9XHGjl+JC1eOZAzgysbA+FXAkPFucy5tmgPUXv6RATr7ZDEEvtB1SXncjeUy
         GPKb3o9OScOWbE6Aq5RkUAVZGbbmOBsMPUXymFOr0FxLffq7MoNCXvRG2mGXlaO7QnZD
         7vxn2VjHxx9IFH//2O+EKLLjVEMjRL96Rtkl8MUe7Pbc2i9aZjdzqI8s4HMzXxCfWy6R
         sqRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798366189; x=1798970989;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wi1q1ZcA+mleDHk1EYYEibZqCbgrFSSBntRLcidv3ts=;
        b=ew+djSOy1t5ItkVhDuEX4+28jgcBHLf1+I1I0FEf3Ixnw9Y6sDMXhQZ8+zhyH1SgSg
         xQAIXZMOjBuFCUizClaEyYjJSTZsq0BK6GSSDpGEQXYd1j4GavIFtCrT+uzeU2s8I0Gq
         Xt0uX4fmeQDH4iOwquTbdZSgzGM9Ni1mWgjBAMiA/dWdr7vp5j5JUYA8MmliRDSX8frO
         F9kKGVwKLrKqKPD2TvxzCYaJppumHGbaIXWp9rKyoIVrCKKZpw8SqLIcumFaC5ulmcN+
         6iESq1CzF7xisB3QOgcWI5CB+wom+vmPZzm4D3+88dX73zrdKRUrdfuGW7yZR5YhXCMv
         QGUA==
X-Forwarded-Encrypted: i=1; AL+hErGrNEW0tEmNKmmAUV6+Kw9TMw60f+uMlSPmr9/8RWe4ifAZUseMRCyCJtlFErDjOCLijBbV67tBJ7j5HfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4HS/oQoRFvc0Ybm/fqGS2RTEShT5poGJl1Lrp4Ol4IdczhViy
	Yb5AkZvbxSX5PobZ6/unop2+P3FqCBi7rBbGjVM4w1vS5OLLAWW/lkKk
X-Gm-Gg: AZFdTZfyPO86mO0MtMFKAnhQyUchZlJxBWauY5oYh2QY98lvMBLJVaY2f3EOr9OEXwB
	Vzd0I9rOzoTXlsF1XoP1guHlndY/0sorGFXo0xZxQl0K3XsxUZzi3NHOBGrgZknk2DGevO9JCYa
	kmLaIcXV6evYVWyg/SkNtcwES3BXF3NmnykjddAK1QFfZ+j1ZauNjRYVS3IulEW5Yj6/4xiU912
	79dbnL/u/zPvp7+sx00RXAIfn0GhXpPoNrXbm5V34efPS/dzyD9/ca/Lce7/XMb+zpyYBUKyF4H
	Ik3Y5vYZt+pK7c9fSwAH6gvjOm0ahsP7R+kPcU+sotvbZ0MKb0us0yCTR4FXYkFTaPvv74Zx6jm
	fsDl+5STONpEtDUh3hwJNtHxNsTP1Ay2VTqBtRlnziISdYrjoiIdQx/oFpHC/pUEFhsiKM7aN8S
	SymE8DRcHgBNxs/iZNl6EBakl17q91mfZWXbgH5JgcymgEp5OqpOhTH6TvKTbCnMjcschPScwqM
	BxBb+1/qhRorC5r6Zazoi7VbHKZ6KIZwEdyzg3lroI66xob6taFhT2OQ17wsys0sF+wpyxzg8lK
	61IzSY8Z5f+PM5dagJKjO3QyECbEzB4xBcPtWjbWWq7nVWrm1jtjY33WiK1dzxZr6WWYm3EXo65
	b6o8r+iuRpO9ldbdXYYb8MRYf6Yk6A4R/
X-Received: by 2002:adf:fe41:0:b0:4ef:f31c:9a0a with SMTP id ffacd0b85a97d-4f00e1d5176mr20237210f8f.44.1798366188960;
        Sun, 27 Dec 2026 02:09:48 -0800 (PST)
Received: from localhost.localdomain ([217.131.80.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm26670542f8f.29.2026.12.27.02.09.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 02:09:48 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>
Cc: "Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-man@vger.kernel.org
Subject: [PATCH] signal: make sigtimedwait() sleep again after a spurious wakeup
Date: Sun, 27 Dec 2026 13:09:42 +0300
Message-ID: <20261227100942.65860-1-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If two threads wait in sigtimedwait() for the same signal and it is sent
to the process, one of them gets it and the other fails with EINTR at
the same moment, although no handler ran. It should keep waiting until
its timeout.

The thread that gets the signal restores its blocked mask before it
dequeues the signal. __set_task_blocked() then finds the signal still
pending and newly blocked, and retarget_shared_pending() wakes the other
waiter for it. That one finds nothing to dequeue and returns EINTR.

Restoring the mask after the dequeue is not enough. With several signals
pending, a waiter is still woken for a signal that another one takes. In
a test with 8 waiters, 5 ms timeouts and two signals about every
millisecond that order gave as many wrong EINTRs as before.

Go back to sleep instead, unless the timeout has expired or
signal_pending() is still true after the mask is restored. Use an
absolute timeout, so that sleeping again does not extend it.

With a shortened version of the reporter's program the second thread
failed with EINTR in 10 of 10 runs, and now times out in 10 of 10. The
test with 8 waiters had 7129 wrong EINTRs for 10680 signals before and
has none now. No signal was lost in 3 runs with 1000000 signals each. A
handler, SIGSTOP and SIGCONT, and a ptrace interrupt still end the wait
with EINTR.

Tested in an arm64 VM on mainline at a79543c10b20. The sas,
mangle_uc_sigmask and posix_timers selftests pass.

AI assistance: Claude Code (Claude Opus 5.6) found the cause and wrote
the patch, the tests and this text. I reviewed it.

Fixes: b182801ab35f ("signal: do_sigtimedwait() needs retarget_shared_pending()")
Reported-by: Raphael Bauer <raphael.bauer@atsec.com>
Closes: https://lore.kernel.org/lkml/e5bf3143-20f3-4eff-80de-bff8d40ffd93@atsec.com/
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 kernel/signal.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/kernel/signal.c b/kernel/signal.c
index 83dd7c162..c0f283c41 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -3820,6 +3820,8 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
 		if (!timespec64_valid(ts))
 			return -EINVAL;
 		timeout = timespec64_to_ktime(*ts);
+		if (timeout)
+			timeout = ktime_add_safe(ktime_get(), timeout);
 		to = &timeout;
 	}
 
@@ -3831,7 +3833,7 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
 
 	spin_lock_irq(&tsk->sighand->siglock);
 	sig = dequeue_signal(&mask, info, &type);
-	if (!sig && timeout) {
+	while (!sig && timeout) {
 		/*
 		 * None ready, temporarily unblock those we're interested
 		 * while we are sleeping in so that we'll be awakened when
@@ -3845,11 +3847,17 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
 
 		__set_current_state(TASK_INTERRUPTIBLE|TASK_FREEZABLE);
 		ret = schedule_hrtimeout_range(to, tsk->timer_slack_ns,
-					       HRTIMER_MODE_REL);
+					       HRTIMER_MODE_ABS);
 		spin_lock_irq(&tsk->sighand->siglock);
 		__set_task_blocked(tsk, &tsk->real_blocked);
 		sigemptyset(&tsk->real_blocked);
 		sig = dequeue_signal(&mask, info, &type);
+		/*
+		 * Stop on timeout or a pending signal. Otherwise another
+		 * waiter took the signal, so sleep again.
+		 */
+		if (!ret || signal_pending(tsk))
+			break;
 	}
 	spin_unlock_irq(&tsk->sighand->siglock);
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.0
