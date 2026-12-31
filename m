Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709309;
	b=0BuDX30sBJis8VArKncjbE2p0bZCHaRKSMKg4lqnYDVtWDPv0C5D6YUJ6JGD/e1fNLpe
	 3ICWgk+wL2oYwDlucsWAsHKKxhhSDxyqOLBmaN8PvkHSnGubZt7WkI4Qz3YZzPQSfM61L
	 BCNEwbZWi2ajbK/cZZpK2yRqvjuJeJlfSrVKCWYVBDp9OdVy+et797ZsVcRxMcED3lyCh
	 usjCx3fbXVYYp1Oxe0g9BOrxRg7cWGoA4O1hgMiUJABfD1Y0O/aI4eQ9RTsRlu188DSfJ
	 x9YJznH53otVq95cVvIkEWm8nrKGEk/UsHkH2p4B63aijUtAIC6zEeMv3L+3RoeBmpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709309;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Subject:Date:X-OQ-MSGID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QOCOoE24fw+61Y+FWUmsajvbD6Arcrp3oP4Qs6QndeY=;
	b=I9fEMU0tkQlV7dpKeJlOj7F0JIYqYyw+vcw/7J0Ptqp846aTG4SavDNSgy7E1lEtPyuW
	 qBehfn+qjNIXG6nn9dF/8bPlmmuKq7VwY618aj+QgtXWLi/kbvW5Vt6PZUKc65zG1eZSy
	 g4JSxRe64Vu/dKEuL159CK7bjkM1X1d78EUGGpk452Jkz1b94xKCbLhmVzuOSfKOmung9
	 XPtIVGTUpINjOhQ4Piv7F7SXXgLABYnwIQKVUceAH6piHxECrzl/e3tMIlJ+7yozTWeyb
	 yHmp6FBlEhuns12sA4jA+1BFkTm6UCVUW9MPpZY5Z035gLbwTr85TFM0zy16gcdH19A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JjAzqma7;
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF08606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JjAzqma7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798709306; bh=QOCOoE24fw+61Y+FWUmsajvbD6Arcrp3oP4Qs6QndeY=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=JjAzqma7PLqpD9TGC9Z9YsDUVSdainMpIJLKAhSHD+hZmPjWW3U2yP1cYQhEK11Bb
	 gnRhOommd27HqbLmQazfhdX+qZcfDvC4o+vLLKOiQF6xsTsSHB0bdY/fzn5uoNSZCQ
	 xXlo1nliwCwIdBPJfFlFGcEFkV9r7zMhNMUsjD5g=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 7188689F; Thu, 31 Dec 2026 17:28:24 +0800
X-QQ-mid: xmsmtpt1798709304tlaffo46n
Message-ID: <tencent_3F319ABE7037C4E626BEDCA9A5A3585EE409@qq.com>
X-QQ-XMAILINFO: MhK4DKsBP06itsQt+U3WIhm6gUORNQnZIvSV2wmZ3Uq7dM5u4i8HEhmDAvw4QI
	 vkTqsM56694dcSXcfnuvwSIfgGCCDWYQ77JvHb3hxfWRRfYdTlDsjkFCnespFWWFpymz/7A4Efco
	 pmM+LYQbuLhJ1BkwD8WCS5D39yky75TTLzkiRCI2zIgGN3dfrIWQTgea0S2RIdc7qAvbKdlRH6La
	 HBSMXj9LxjDgzuOuUEDdZMsICoVFFbTNq8PusfrNFCRVek/zYFxwO321A0Iw+WPnOmWB2oLr2XoJ
	 ornI6BHted8VKp34UjEC2LWcxTHxiQHbq9l3gdf5WKDOwJ8afgOiTdXql+1KOiDStZGt3NLZ7GmR
	 Y/nOFmA9cggX/6Zk0Cn2orh9SMe7425ikzcmKjvdG6EnW9mc/jh3dP0rejCcnahM7T6/TQqH0U6C
	 iDFsPvYq4ew/hGXa0VfKCElWX0mnazgGiI2FRdXWMQNic5ZemHTpao72PCiBQC+W/Oo61qmS3rXY
	 mWOI97jCYcO2MzdYgBIO2cCJcVY++W8l0NcHx545EUdqAJtEs0jtI9QC47ZObTXS+mUKXhQyOwJG
	 p5Uh6jJgTgwhpIZvowZgGEYsEddiylupdAM0GzoaFZtgHycZ/a7QxiT9v45oQQYxfyEuMeHFZv5x
	 LOk7p6RezdhSqhX2l7iUOda/uvh4MIUPp/N3O962X4TnKfuQrvKT97FeWVUBhcahKZ2Mjb8f8lK4
	 nnH7LJwHHR9IZmWYBFPy56B+aQo8izrcoIjqW8Q/11cy2/BHcdETZ66WUvcv898/yrhSYVpTqyZE
	 08p3TPW9UbaHIRU1KiUhS3XVCCNBmUHX+rUwuphdAkSx/SZ9VYXdNsRn/FGENPyZBrkT+X6wfmaM
	 2QurAW8LLcnimgvDhTgGTgNbF/eA8D14LxL8//yJhxa6RvzZ6lcRv3VhNVEiUYMwxTtypkpRacZ/
	 cVlxK04U27hqttdSGP8De7If1VbY7+ny/R175icMXAJdIPumbDp5HfODO4jO2+ihoBMTKOR8vR7Y
	 S87UEm75QZrzhsYKPPsCejN1bCyai/9Fo+JLn962vbv6gQEJv6gk7YIsuAul+m2ZE4Nx9phg==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Shuai Liu <847807867@qq.com>
To: linux-kernel@vger.kernel.org
Subject: Re: [syzbot] [fs?] KMSAN: kernel-infoleak in read_kcore_iter
Date: Thu, 31 Dec 2026 17:28:24 +0800
X-OQ-MSGID: <20261231092824.1773806-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b35f6c7.2bb10d91.2b21c9.0288.GAE@google.com>
References: <6b35f6c7.2bb10d91.2b21c9.0288.GAE@google.com>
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

Hi,

My earlier post in this thread ([PATCH] sched/core: Fix KMSAN infoleak
in set_load_weight()) accidentally went out without the maintainers in
Cc (a --suppress-cc=all + --cc-cmd interaction swallowed them), so I'm
resending the identical patch here with the proper recipients.

Root cause: commit d32960528702 ("sched/fair: set_load_weight() must
also call reweight_task() for SCHED_IDLE tasks") introduced a
stack-allocated struct load_weight lw in set_load_weight() and assigns
it to p->se.load as a whole. On 64-bit the struct has 4 bytes of
trailing padding after inv_weight which lw never initializes. When the
else branch runs (RT tasks updating priority via
__sched_setscheduler(), or sched_fork()), those uninitialized bytes
get stored into task_struct. /proc/kcore's read_kcore_iter() then
memcpy()s the whole of current into the NT_TASKSTRUCT ELF note
(append_kcore_note()) and copies it to userspace, leaking the bytes.

Fix is a one-liner: zero-initialize lw.

Verified with the syzbot C reproducer on a KMSAN kernel (QEMU,
clang 18.1.3): unpatched triggers the infoleak 2/2 runs with the exact
same signature as the syzbot report; patched completes cleanly with 0
KMSAN reports.

Best regards,
Shuai Liu

From bcff4fa8a5a592fa3516293b65de438efc44e02d Mon Sep 17 00:00:00 2001
From: Shuai Liu <847807867@qq.com>
Date: Thu, 31 Dec 2026 17:23:00 +0800
Subject: [PATCH] sched/core: Fix KMSAN infoleak in set_load_weight()

Commit d32960528702 ("sched/fair: set_load_weight() must also call
reweight_task() for SCHED_IDLE tasks") rewrote set_load_weight() to
build the weight in a stack-allocated struct load_weight lw and then
assign it to p->se.load as a whole. On 64-bit, struct load_weight has
4 bytes of trailing padding after inv_weight, and lw leaves those
padding bytes uninitialized.

When the else branch runs (update_load is false, e.g. from
sched_fork(), or p->sched_class->reweight_task is NULL, e.g. an RT
task updating its priority via __sched_setscheduler()), the
whole-struct assignment stores the uninitialized padding bytes into
task_struct.

/proc/kcore exposes the raw bytes of current via the NT_TASKSTRUCT
ELF note: read_kcore_iter() memcpy()s the whole task_struct with
append_kcore_note() and copies it to userspace, so reading /proc/kcore
leaks the uninitialized bytes. KMSAN reports:

BUG: KMSAN: kernel-infoleak in _copy_to_iter+0x377/0x3550
 _copy_to_iter+0x377/0x3550
 read_kcore_iter+0x1711/0x3510
 vfs_read+0x903/0xf70
 ksys_read+0x23c/0x490
Uninit was stored to memory at:
 append_kcore_note+0x1de/0x340
 read_kcore_iter+0x1508/0x3510
Uninit was stored to memory at:
 set_load_weight+0x237/0x2b0
 __sched_setscheduler+0x211e/0x2d30
Local variable lw created at:
 set_load_weight+0x48/0x2b0
 __sched_setscheduler+0x211e/0x2d30
Bytes 672-675 of 11988 are uninitialized

Zero-initialize lw so that both the whole-struct assignment and the
reweight_task() call never carry uninitialized padding bytes.

Verified with the syzbot C reproducer on a KMSAN kernel (QEMU,
clang 18.1.3, base f69035c81d74): the reproducer triggers the infoleak
on the unpatched kernel (2/2 runs, identical signature) and completes
cleanly with the fix (0 KMSAN reports, no other BUG/WARNING).

Reported-by: syzbot+a00750b3a4f09c3b8092@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a00750b3a4f09c3b8092
Fixes: d32960528702 ("sched/fair: set_load_weight() must also call reweight_task() for SCHED_IDLE tasks")
Cc: stable@vger.kernel.org
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 kernel/sched/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 0547007085be..d190350b2029 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -1565,7 +1565,7 @@ int tg_nop(struct task_group *tg, void *data)
 void set_load_weight(struct task_struct *p, bool update_load)
 {
 	int prio = p->static_prio - MAX_RT_PRIO;
-	struct load_weight lw;
+	struct load_weight lw = {};
 
 	if (task_has_idle_policy(p)) {
 		lw.weight = scale_load(WEIGHT_IDLEPRIO);
-- 
2.43.0

