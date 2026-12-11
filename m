Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004795;
	b=evDEDlo8JvqYaEriviwWkEsjEK2sh/kyHbQTpg+dINxehrtRA7Oy3Ie8Q68fGC8Z9sTt
	 QXJc733lgJ/K1PtfMUf/0gWPp3ktQEofIKukhqCUweljQj1Z34CmtW2gMxdxJ/4rgQ1/S
	 1dBQFSf17DN6sM5UvFVZoLiZiGIKJvn/pMJoQVqPVxQ8DNRicdQsyNR8ckA4XtkfKrx/6
	 rJ3RcgFLGZlwhiWdLAaGfff+hgSe96C9wM8JBH8A3Kx6FrfFt8ca7vcJaTFA6drd+ZkmW
	 NaPTDvX0ejW0Zyp/LneM8zgLWkwCwmCoT1mzO0U4spYP+B7v+WU3QrXzuKOYFFrpLhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=19dk/hI2bii7CGjje5wflHxHFUvlsZyOkDz1EZWWr4k=;
	b=UedAxFGFTtU5178nTKw3WYj0+Nhj4zdeXX+pvUAwmHCBveZa4kRUytAbnc4En9QW3SfR
	 2Q0xHk9Op4UsySxfYZhXbxC+bCIqU6eUUAwyTlBx950OmJK2ZpndxRONQXBxLDivwfeX2
	 zILmy0GQ/Nk+O3UT1SHEwUm9bJhrk84yaiNtwPg2dVcFK7gT5dcMPm7gmgamZ/Z3FUVST
	 ndqEfB1niZWN8NbiB+oEUac1JklyIcMSjkm7Gh9+xCYvBk8Tm83qYQNUO9Nz1/voVjvDg
	 mzkqs3pOhLvOOEaxk2Mu7PjZ8UljG6pnnhB2Sd/XwTKh2FR25ercnpzvQP5Rt+0Dbww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WDRx2g/H";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35DA606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35DA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDRx2g/H
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so615288a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004794; x=1797609594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=19dk/hI2bii7CGjje5wflHxHFUvlsZyOkDz1EZWWr4k=;
        b=WDRx2g/HBr2f0k68z25EQiNZDGjWJ58NPm4QFccC7D+OoV6VajIZBhhk0wOa+rycfh
         cY14vKVOFrir9OlhIZOYsXilrcws9yJhEgonRBCZP/m46RGKMkePNa6zS154iw/qwZc8
         KPuNsNubOJMKmoBg2x+DYun39opCzW2/P2oUy52Oe9sm/ehmViG+ol14D3BQZWLDhKWn
         z2D5A1o/Q5gV4QPoqkSgpB5As0gpj3WyYjokRIPTTP40lYaOAuawJclGWr40RVy2/K3B
         qxUKBHKH3IU0UcU8UVMT8xEesNEcfPwfZ6Rx3ukSsBOPBYyMJ/FzuVMVv1n+2vTSJAg/
         A3MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004794; x=1797609594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=19dk/hI2bii7CGjje5wflHxHFUvlsZyOkDz1EZWWr4k=;
        b=sgZ1VLSQ1wsP04mKCNW1r5qOI3CljqfucRqhL9B46hY2btl0wQO61s5PYelWOIoqCe
         XBvsJSTjleZL//An6hFHbfVJehWXpVHSIq/o2GIv5H8MTVXPCHQ3Wn/loKBk+EvTZ7n9
         RoxP5DT+TH36d/SB12ln1BNJymgGyln7ErUVEnGO/pzvtqlgaLgtiq8TlOLlL6Q8kKMp
         XefDI1ILqI1qISB7sYL6rpEnaC4eKAnowaweNOtq17yJr6bSOoD0cXDtP18TOLWwcU0z
         dQ+F01fla746HsVbMlLf1d1vsCUOL2Yt/jnfhnIiZrxfQvZgW71/XI9AQ7p9r7mXZENr
         t8Yw==
X-Forwarded-Encrypted: i=1; AL+hErGvtAAanvJttJ2+nSaFNV+y/2+f1pUqJTosB/HCmmCkxQyJRgueLy/OZzwM0N44u1z32MM9Myi7KEN6QE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj6EpzSloDH1uer5jwjLH4aGK0xpsZ1zEA9XmsjmLua5ZJ1gU9
	dutUfeqgL9ykEd6dybOT86/JhFZV4/SwHRVNfBLhYzal0flCTn9bme5q
X-Gm-Gg: AZFdTZfq1FhOhtKwna4duq3O4GNEvbjlWotmz8kadgDN1PFctNUrpnbSepTbftb5rOA
	zYfNclqcJAK3w4ID9Qgyc9iIX1gIeRbBSUlwtAnUb4TXkSbnGaTtJoHJOZoNTz2BFuqia0dPY7P
	GybdiDRmpNGMoFKCik0HJ29oo2iYDdvGuINoFkCGUXlejN+dAns0s1NTErN7HJpwQDgwjVrtZfU
	5xePeKwtltKINz3mY/GZmxuI6BAYCSPDG+jeMvTYEgTJMQhlceypE8612sj3iXjo6WHcAADiZvC
	hT4GenYPqNNgUhWlJf2rRtj2CIkiTY0lWprDwSPDOBY4YC7ykZGlmGTl7jGx7utwC8I5DA6PBjO
	2Z1EQU5p7WOnd3aw0bto3isRbeuDuScqfw0ddn4aD8DBysHhsqIelMUfHoKWm/RD040ppR3Um7I
	J5H7V29+UkleaS0R76hYAgEUOB/USAnLRY4vyBF6vMXKfoyGqP7BvTn0ntNyigzIWzw69NVXjau
	sfbmnyNm/rs9j21fRyMu7xOx5yt7dXY0pL3J9qbU+4kVHHLBw+UpZvHT1QBt/jlQE2K1urty+G5
	6aAtx3vmxsb6Bz07/bf1Lotdtmi+qKpGMwp1/Xjx71/vmRWWRhnSQPONOaQlIWii/ZFr4/o2HB2
	W96r9l48TRh65NRqG3Y2uZb9c5r1SJ+s=
X-Received: by 2002:a17:90b:4fc5:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b8ba87cdc0mr2714687a91.45.1797004793936;
        Fri, 11 Dec 2026 07:59:53 -0800 (PST)
Received: from yafangs-Air ([240e:46c:2210:543:740a:5877:815a:700a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm2166014a91.2.2026.12.11.07.59.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 07:59:53 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>,
	sashiko-bot <sashiko-bot@kernel.org>
Subject: [PATCH v4 1/2] livepatch: Disable preemption when checking current's stack
Date: Fri, 11 Dec 2026 23:59:22 +0800
Message-ID: <20261211155923.77140-2-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211155923.77140-1-laoar.shao@gmail.com>
References: <20261211155923.77140-1-laoar.shao@gmail.com>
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

klp_check_stack() must be called with the preemption disabled
because it stores the unwound stack into a percpu buffer.

On PREEMPT_RT, If the current task gets preempted in the middle of the
check, __schedule() might try to switch it also via klp_sched_try_switch().
The nested klp_check_stack() would then use the same percpu buffer:

CPU0:

klp_try_complete_transition()
  klp_try_switch_task()
    klp_check_and_switch_task()
       klp_check_stack()
	 *entries = this_cpu_ptr(klp_stack_entries);
	 stack_trace_save_tsk_reliable(entries)

   Interrupt

	__schedule()
	  do_sched()
            klp_sched_try_switch()
              __klp_sched_try_switch()
                klp_check_and_switch_task()
                 klp_check_stack()
	           *entries = this_cpu_ptr(klp_stack_entries);
	           stack_trace_save_tsk_reliable(entries)

The nested stack_trace_save_tsk_reliable() would store another stack
into the same klp_stack_entries[] array. It would break the result
of the outer call.

The problem is fixed by disabling the preemption around the check
of the current task in klp_try_switch_task(). preempt_disable_nested()
is used because it is a NOP with a lockdep assertion on !PREEMPT_RT
and it really disables the preemption on PREEMPT_RT. The lockdep
assert in klp_check_stack() is kept so that it still guards the
contract that all callers must have the preemption disabled.

The direct check of the current task was added by the commit
383439d3d400 ("livepatch: Skip task_call_func() for current task").
It was safe with the original static buffer. The percpu
requirement was introduced later by the commit e92606fa172f
("livepatch: Convert stack entries array to percpu"). Hence the
Fixes tag below targets the latter commit.

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/live-patching/sashiko-outbox-228569@kernel.org/
Fixes: e92606fa172f ("livepatch: Convert stack entries array to percpu")
Co-developed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
---
 kernel/livepatch/transition.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2351a19ac2a9..d97b398427bf 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -323,10 +323,21 @@ static bool klp_try_switch_task(struct task_struct *task)
 	 * functions.  If all goes well, switch the task to the target patch
 	 * state.
 	 */
-	if (task == current)
+	if (task == current) {
+		/*
+		 * Make sure that the preemption is disabled even with
+		 * PREEMPT_RT where read_lock(&tasklist_lock) is a sleeping
+		 * lock. Otherwise, __schedule() might try to switch
+		 * the current task also in klp_sched_try_switch().
+		 * The nested klp_check_stack() would corrupt
+		 * the klp_stack_entries[] array for this outer call.
+		 */
+		preempt_disable_nested();
 		ret = klp_check_and_switch_task(current, &old_name);
-	else
+		preempt_enable_nested();
+	} else {
 		ret = task_call_func(task, klp_check_and_switch_task, &old_name);
+	}
 
 	switch (ret) {
 	case 0:		/* success */
-- 
2.52.0

