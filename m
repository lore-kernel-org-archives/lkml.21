Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693855;
	b=j7zKNj59j0wQJ8HTld6l68sXJkZzMVyv3lkhADSJw4eMYAFvbftjHcR1lRC+iwre6z06
	 Eh8uzTSTsAtRUriEuRt/Le5trMLEJQPFZkbcgeSjUWyesLu1k6HWl8q0TMAfgOg8sMb+o
	 v7j/x+Z915/OpPf3FJOK9ACZj0V276brQLgG2jCWrCKCEwKm5Ck2I4vAa6MXRSM6KTgSL
	 +FGbD3bmUmhsUUCuJAnDJhOGhXvwIv3T48AXhbHAm4tGTnjc1LDI21XfZkba8nif3iNT5
	 hgB+qV+4aGmZDz8jUv8hLdK2ZNXKrJnsgsW3TwomDc3de4xOAbtrDGLUCkiyIlGvSSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QQSODOegDMsvY9b830A1pABl/kR9iwZ4aYeHUeG/Ouw=;
	b=fgcCvWHWCv0fUsdariP5lnSHpwC2IT8OhUX8hmRiCbkKaT5MBB6X2+Ihcs6gvBedydBo
	 Nrav+aOwKtDFBUSmlYaNXS+Y27PZV/xZNrXVKOOv+jKiVf8vLYF/zDqtDeowIou8VQ4om
	 C08I8VvLBDH4F2Be8Arh7HTq58D52K1a0XiskJTuFItvkxmcxEwmnau1pSiAUT/Rx0Qay
	 hWs2BgULJbs5yhWxIS1en4fkD5URepk9e/pZz+Y54074FLP81z3likp9V8PaooBW8Cp5f
	 CpjkA35FF8ad1IGjd7vVhLqZMFmiMJvV9ZPpl5/RLbJlbb5ioi9DljN07nKc4wnZkEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEt7ycYW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B76606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEt7ycYW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2EB11F00A12;
	Tue,  8 Dec 2026 01:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693854;
	bh=QQSODOegDMsvY9b830A1pABl/kR9iwZ4aYeHUeG/Ouw=;
	h=From:To:Cc:Subject:Date;
	b=nEt7ycYWrSsLMbXYtgsT6lr2590WgYAJeHKRYyUuUb9N0kjdKffa7/ObKpJR3iOqb
	 pks+ZTyLKopP9uTdqg8YnCOi9EmJPhvCjtSh2RGK+l/QmF/vI4bgT649zSm8BQyu1K
	 pDKh3+osoGBj57HGU/jQI/lz0FQL/jZ70vKrtQ7mFscIptACQD2BB5oRnwJG9TN7eP
	 Rd6xPyewZkN25jlXOVuD0CExHEFI25uGolGlTfrdxRgMWLqXW1kI/0OWM4gxz2VZEn
	 OM5YJFxApodtSbBxl/HIDA9fScsXmEdjwcMOH4D72Nug4fV6+Mom5v1n1g0tooLZUn
	 Ffklpgs9HMA7A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Avi Weiss <thnkslprpt@gmail.com>, Jinke Han <jinkehan@didiglobal.com>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] probes: Fixes for v7.4-rc6
Date: Tue, 08 Dec 2026 10:37:31 +0900
Message-ID: <undine-1796693851918790783-7de6d6d7053f5435@undined.local>
X-Mailer: UndineD 0.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Linus,


Probes fixes for v7.4-rc6:

- x86/kprobes: Fix boundary check in insn_jump_into_range()
  Treat the overwritten region [start, start + len) as a half-open range
  instead of inclusive at the upper bound, so a jump targeting the next
  instruction boundary at probe + JMP32_INSN_SIZE does not unnecessarily
  prevent kprobe jump optimization.

- uprobes: Avoid postponing return-probe SRCU lease expiration
  Arm the per-task return-instance timer in prepare_uretprobe() only when
  it is not already pending, with full memory barriers between instance
  publication and timer detachment. This prevents frequent nested return
  probes from indefinitely delaying SRCU grace periods on unregister.

Please pull the latest probes-fixes-v7.4-rc6 tree, which can be found at:

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
probes-fixes-v7.4-rc6

Tag SHA1: f6cf505e2c2fa6fb442114c44941bda2223cd614
Head SHA1: be4c8222d931dc63b69d242b843b44b46fa0b193


Avi Weiss (1):
      uprobes: avoid postponing return-probe SRCU lease expiration

Jinke Han (1):
      x86/kprobes: Fix boundary check in insn_jump_into_range()

----
 arch/x86/kernel/kprobes/opt.c |  2 +-
 kernel/events/uprobes.c       | 18 +++++++++++++++++-
 2 files changed, 18 insertions(+), 2 deletions(-)
---------------------------
diff --git a/arch/x86/kernel/kprobes/opt.c b/arch/x86/kernel/kprobes/opt.c
index 3f8fea52619f..a920ecb99381 100644
--- a/arch/x86/kernel/kprobes/opt.c
+++ b/arch/x86/kernel/kprobes/opt.c
@@ -252,7 +252,7 @@ static int insn_jump_into_range(struct insn *insn, unsigned long start, int len)
 	}
 	target = (unsigned long)insn->next_byte + insn->immediate.value;
 
-	return (start <= target && target <= start + len);
+	return (start <= target && target < start + len);
 }
 
 /* Decode whole function to ensure any instructions don't jump into target */
diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index c47b1ee266d5..67487be8c26d 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -2052,6 +2052,13 @@ static void ri_timer(struct timer_list *timer)
 	 */
 	raw_write_seqcount_begin(&utask->ri_seqcount);
 
+	/*
+	 * expire_timers() calls detach_timer() before invoking us.
+	 * Order its pending-state store before loading return_instances.
+	 * A publisher that saw the timer pending must be visible here.
+	 */
+	smp_mb();
+
 	for_each_ret_instance_rcu(ri, utask->return_instances)
 		hprobe_expire(&ri->hprobe, false);
 
@@ -2304,7 +2311,16 @@ static void prepare_uretprobe(struct uprobe *uprobe, struct pt_regs *regs,
 	ri->next = utask->return_instances;
 	rcu_assign_pointer(utask->return_instances, ri);
 
-	mod_timer(&utask->ri_timer, jiffies + RI_TIMER_PERIOD);
+	/*
+	 * Order the return-instance store before timer_pending() loads
+	 * the pending state. Either the callback sees this instance or
+	 * we rearm the timer.
+	 */
+	smp_mb();
+	if (!timer_pending(&utask->ri_timer)) {
+		utask->ri_timer.expires = jiffies + RI_TIMER_PERIOD;
+		add_timer(&utask->ri_timer);
+	}
 
 	return;
 free:

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

