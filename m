Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548620;
	b=v1pN7tlW+WXzFZmP1vvsZNrQeweXQvNScc7cd0d0/3MF9sG2ggzNqql9IADLyU5EozD9
	 1YQ+cde0/NKoFkPn25eF9GzdYWKQzTuFA1RG0gpS+yDltfXaVoM7/YI7dod7h0zIN2a0E
	 gFxePtmHWB4jGTauxSDxnP4YdqTXtSdXyVYvVqu2zxTIvpFg+Jde4cJKxHmz2VSivhjWK
	 xtMxn2XSn61N+7j+kVy3WnR7q3AykSrI3TxT6HDx4errZtQB6Qx21KuPQf0LaDTe16YjH
	 6P9B/4rvBs3A4JC/gDlhv2rUH/pml8BRFdsMkSIR1tmLr4v0IhWi5B5AtYLpw09UjCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548620;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=ZE7OXTocRQSPrbEjNwcEd0HXp7UGB9aRoGXSH1BrerI=;
	b=An85MqqWUV/l76GscLBVEaTFvL52ACAm5k3zC7WrIBCDbiJ2hzAcIUDrZyT4O9iRgty4
	 P6nKajPFkEwles+PBZS6yqzEiq/NVru4tq9p3z9z5F/E16pXXH17bIxUYb9k8OhjTnUEq
	 5F4B98K6fKAdf7vyFDfRwZp8sUbB3pWL/xw8IYJIG88NbVdOKwE52u3yANNvE13h+59pR
	 XP43Zu0SY8jrFID/dqYQ5g2NCAcmHqbiBKO+RftWncyKakQHuLab12sW1aXmv/ySUgxhI
	 tgDGl3W2LlA1yYuUgSR8lRlXK6JBp64dmntB1dFVQrx0OmEwbcKe4lWMY7pMuUE43xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6A8606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC6A8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57e3f40cc16so971629b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:03:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548619; x=1798153419;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZE7OXTocRQSPrbEjNwcEd0HXp7UGB9aRoGXSH1BrerI=;
        b=mLmI3TzvPaAxN9eUmWpXL1pjMfOH4zim5HIPQVbhJVH5U35cHOd4Dxx61cWMS0nCRD
         poOJlyYFZj/1RYpjmjZBDgsFUQ8B4qTMypjQ1InarF5OYY1NXruoKyTZxRMeYaT1kSl+
         ANK34G+m0WAQg5Bt0DIW50BUt99aNsXIYVLV30jOL9W49+avxRJ7OERTamfHVORScNOc
         SZpCVxgJOXVNVBy/UXXTI1WtTGy+celG7o0dTv0XVUyanfoTaHNgzYyZGMRAp6NgAKjq
         ktJahiYfUA8+fqtvBpOsLyPm60AT/PhaI1wtCv35HNZZkcDRzZABersuHHFds1B57irI
         gK2g==
X-Gm-Message-State: AB4q+uHW05aNS2VSI6suhPH0fKpZT2KDE9SOS4SJ1HU152nrbXKbkUM1
	8E9TMmVJ8Ew4UXMxwAB3JPnS2c9qDo8PPqs42OGcqRMMiYDd6xp/azvgasOiIsHFJLKT9+nt9NB
	fOGAHX0yKIZ/nMd5YYKp/92hQ5PEeZ+HgRVdyVGR6vWxKoHgENZaKzW52hR0=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:6ecc:b0:4d6:90d4:6bb with SMTP id
 5614622812f47-582736dcc30mr3001205b6e.45.1797548618841; Thu, 17 Dec 2026
 15:03:38 -0800 (PST)
Date: Thu, 17 Dec 2026 15:03:38 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b246a4a.9b13f5d0.1928f2.0001.GAE@google.com>
Subject: [syzbot] [net?] BUG: workqueue lockup in devlink_release
From: syzbot <syzbot+44c7cef8c6690ed380d8@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, luto@kernel.org, netdev@vger.kernel.org, 
	peterz@infradead.org, syzkaller-bugs@googlegroups.com, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=16ac6373580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=17a56a55036ef4ac
dashboard link: https://syzkaller.appspot.com/bug?extid=44c7cef8c6690ed380d8
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=12848e83580000

AI-generated root cause summary:
The workqueue lockup on per-CPU pool 6 (cpus=1, nice=0) occurs because worker
kworker/1:0 (PID 25) dequeued devlink_release() 35s earlier and was preempted
off CPU 1 in TASK_RUNNING state right after raw_local_irq_restore() in
lockdep_unregister_key(), then starved of CPU time under heavy system load.
Under CONFIG_LOCKDEP_BITS=20 and CONFIG_KASAN_INLINE=y, lockdep_unregister_key()
scans large lockdep tables (1M entries and 64K chains) with IRQs disabled,
triggering an immediate preemption via preempt_schedule_irq() upon re-enabling
interrupts. Because kworker/1:0 remained TASK_RUNNING rather than sleeping via
wq_worker_sleeping() and did not accumulate enough execution runtime for
wq_worker_tick() to mark it WORKER_CPU_INTENSIVE, pool->nr_running stayed
non-zero and none of the 7 idle workers in pool 6 were woken to process pending
work. Additionally, show_cpu_pool_busy_workers() checks task_is_running()
(TASK_RUNNING) rather than task_curr(), so it treated the preempted worker as
actively running and skipped trigger_single_cpu_backtrace(1), obscuring the task
hogging CPU 1.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=44c7cef8c6690ed380d8

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+44c7cef8c6690ed380d8@syzkaller.appspotmail.com

BUG: workqueue lockup - pool cpus=1 node=0 flags=0x0 nice=0 stuck for 50s!
BUG: workqueue lockup - pool cpus=1 node=0 flags=0x0 nice=-20 stuck for 49s!
Showing busy workqueues and worker pools:
workqueue events: flags=0x100
  pwq 6: cpus=1 node=0 flags=0x0 nice=0 active=21 refcnt=24
    in-flight: 5158:devlink_release for 50s ,25:nsim_fib_event_work for 50s ,27:request_firmware_work_func for 87s
    pending: 3*nsim_dev_hwstats_traffic_work, free_obj_work, 7*nsim_dev_hwstats_traffic_work, refresh_vm_stats BAR(5149), nsim_dev_hwstats_traffic_work, sync_overcommit_as BAR(5150), 4*nsim_dev_hwstats_traffic_work
workqueue mm_percpu_wq: flags=0x108
  pwq 6: cpus=1 node=0 flags=0x0 nice=0 active=1 refcnt=2
    pending: vmstat_update
workqueue kblockd: flags=0x118
  pwq 7: cpus=1 node=0 flags=0x0 nice=-20 active=1 refcnt=2
    pending: blk_mq_timeout_work
pool 6: cpus=1 node=0 flags=0x0 nice=0 hung=50s workers=13 idle: 5165 5182 5168 5160 4886 875 4802 4404 5202 5164
Showing backtraces of busy workers in stalled worker pools:
pool 6:
task:kworker/1:6     state:R  running task     stack:0     pid:5158  tgid:5158  ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: events devlink_release
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 preempt_schedule_irq+0x74/0x174 kernel/sched/core.c:7717
 irqentry_exit_cond_resched+0x30/0x40 kernel/entry/common.c:145
 irqentry_exit_to_kernel_mode_preempt+0x44/0x54 include/linux/irq-entry-common.h:453
 arm64_exit_to_kernel_mode_preempt+0x1c/0x38 arch/arm64/kernel/entry-common.c:108
 __el1_irq arch/arm64/kernel/entry-common.c:572 [inline]
 el1_interrupt+0x4c/0x60 arch/arm64/kernel/entry-common.c:582
 el1h_64_irq_handler+0x18/0x24 arch/arm64/kernel/entry-common.c:587
 el1h_64_irq+0x78/0x7c arch/arm64/kernel/entry.S:602
 __daif_local_irq_restore arch/arm64/include/asm/irqflags.h:175 [inline] (P)
 arch_local_irq_restore arch/arm64/include/asm/irqflags.h:195 [inline] (P)
 lockdep_unregister_key+0x160/0x238 kernel/locking/lockdep.c:6710 (P)
 devlink_release+0x34/0xa4 net/devlink/core.c:353
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
pool 6:
task:kworker/1:0     state:R  running task     stack:0     pid:25    tgid:25    ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: events nsim_fib_event_work
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x13c/0x20c kernel/sched/core.c:7529
 schedule_timeout+0x13c/0x28c kernel/time/sleep_timeout.c:99
 schedule_timeout_uninterruptible+0x78/0xbc kernel/time/sleep_timeout.c:158
 msleep+0x3c/0x68 kernel/time/sleep_timeout.c:318
 nsim_fib6_rt_add drivers/net/netdevsim/fib.c:693 [inline]
 nsim_fib6_rt_insert drivers/net/netdevsim/fib.c:759 [inline]
 nsim_fib6_event drivers/net/netdevsim/fib.c:856 [inline]
 nsim_fib_event+0x57a0/0x60c4 drivers/net/netdevsim/fib.c:889
 nsim_fib_event_work+0x1d8/0x320 drivers/net/netdevsim/fib.c:1493
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
pool 6:
task:kworker/1:1     state:R  running task     stack:0     pid:27    tgid:27    ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: events request_firmware_work_func
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x13c/0x20c kernel/sched/core.c:7529
 schedule_timeout+0x13c/0x28c kernel/time/sleep_timeout.c:99
 do_wait_for_common kernel/sched/completion.c:100 [inline]
 __wait_for_common kernel/sched/completion.c:121 [inline]
 wait_for_common kernel/sched/completion.c:132 [inline]
 wait_for_completion_killable_timeout+0x1f8/0x398 kernel/sched/completion.c:293
 __fw_state_wait_common drivers/base/firmware_loader/firmware.h:104 [inline]
 fw_sysfs_wait_timeout drivers/base/firmware_loader/fallback.c:44 [inline]
 fw_load_sysfs_fallback drivers/base/firmware_loader/fallback.c:120 [inline]
 fw_load_from_user_helper drivers/base/firmware_loader/fallback.c:172 [inline]
 firmware_fallback_sysfs+0x4ec/0x930 drivers/base/firmware_loader/fallback.c:248
 _request_firmware+0xb30/0xf58 drivers/base/firmware_loader/main.c:898
 request_firmware_work_func+0xa4/0x24c drivers/base/firmware_loader/main.c:1162
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
pool 7: no worker in running state, cpu=1 is busy (nr_workers=2 nr_idle=2)
The pool might have trouble waking an idle worker.
Backtrace of last woken worker:
task:kworker/1:0H    state:R  running task     stack:0     pid:26    tgid:26    ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue:  0x0 (kblockd)
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x13c/0x20c kernel/sched/core.c:7529
 worker_thread+0x924/0xbd0 kernel/workqueue.c:3676
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
Sending NMI from CPU 0 to CPUs 1:
NMI backtrace for cpu 1
CPU: 1 UID: 0 PID: 5153 Comm: syz-executor118 Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
pstate: 00001000 (nzcv daif -PAN -UAO -TCO -DIT +SSBS BTYPE=--)
pc : 0000ffff885d9fd8
lr : 0000ffff885d9ff0
sp : 0000ffff8658dfd0
x29: 0000ffff8658dfd0 x28: 0000000000000005 x27: 0000ffff88691000
x26: 0000000000000009 x25: 000000000000049d x24: 0000ffff8658e450
x23: 0000ffff8658e250 x22: 0000ffff88644038 x21: 0000ffff8658e080
x20: 0000ffff88690000 x19: 00000022d1002284 x18: 0000000001503538
x17: 000000166f7b1419 x16: 0000000000000017 x15: 0000000000800000
x14: 000000166f8a65be x13: 000000000000456c x12: 000000007fffffff
x11: 000000003b9ac9ff x10: 000000000000005a x9 : 000000000000005a
x8 : 000000002a610f25 x7 : 0000ffff8658e57d x6 : 0000000000000000
x5 : 0000ffff88691b4c x4 : 00000000252f885b x3 : 0000000000000064
x2 : 000000000000005a x1 : 0000000000000028 x0 : 0000000000000032


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
