Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877111;
	b=ngUwxCRVw8A2SM9Jk6cOvsThgKAxA6YdlRav8WRtPana4ZW405cWv5wmEFWjN//HCeFF
	 zEH5FWUWcvjuybUk6cGReBksbobVeLYcM54qCmt9TNpNzqYWvaYAmQJs92L3wReHC+juY
	 4+liv84ciJvDlB0jmXwqW2zJgvPi7pQoFoHkBteIIAopdesvgBTY4ZhdAvc4wQjKC8vno
	 KLJ9CrYr8tS0kcGYI0UgLfDcq7KUQ6uxU3SJZ33V0pmAjq86CvdKeNOvpEW72Q3+2AFAI
	 kbycRUgin3ICWMgfEsoUFDFMrJNlwOLhgzpu5lWsGe89A7oLm7YGv2WyKI76D8Kvq/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877111;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=hEjXbpKdiTGubuF4KladKZ+iKFwaYJgrurVNbW5RjcI=;
	b=U8FAQ9vVUWAL48/xmwxM4EhQQ3121SpHrgjzFwGn+UlxFPl3HEBSqCue7rBGwjZ1LeIa
	 HIfnlJtoEgMwjCbHiclmfNolfrFD8lgJ/ArN+kAtcZZ2idgRn2PzCd5BZg8xRASph0818
	 9eBCOsHCh6I/ZTXaNN1hemIO2dX2UAduySWGSw8W0B0ueqE9gaoVPJWhDZfsltxi+XylF
	 4sJtmOLvqMdshV9pjow33hFabodMWmS16BN3nudQmmea7wUwYW1Y1nCW0IqGvuGrdgFV+
	 D7xyXem2o/dJlX0V2pAFBNULxSfUa6FOVMtnFvnLMZXZA1vdiWYQeDJ3YcoJ2Mfzscg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE82B606F165
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE82B606F165
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e4dso7181938b6e.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:18:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877110; x=1798481910;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hEjXbpKdiTGubuF4KladKZ+iKFwaYJgrurVNbW5RjcI=;
        b=OvGBGRlcG5Uv+F3hLCGejcRVCOStnTZY2RLrXi808LQcnDcpnUzJMuEJrMiy7s1AbK
         rYAlinm6IW88XthZJDcflz0VMuo/qcozOKuPth6L4SrnJwM4KRaa8f0kHGhl+Kc7cgi3
         vAirMkrchlsMXJK9zGqzlNlKrbxm9bzdXEy6ACpRtke7ClsZq3JjeR9jdwI3+jThrd2m
         ZoAOBZ5jW7NehH0UWp9EcE8CK/j3KQlIDMNu83/B8rhQjRGQ8+TcwhIOOHLvrPjYyVVc
         XEeNMHN8vpLiU98sD8Hw73P7VhQLftEzM3VF8VOnODVOcVqi962GW+aurg7yvUt7CET3
         iB1w==
X-Forwarded-Encrypted: i=1; AL+hErF/Jaywlcx65TAIox7EPeYQGMmSRUaCk1la0Rqi60qMvjiArcwhHbinhRaRoKXZscv3I75QEmI0UwyBc4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmx1wBkgpbAgIrwB2N8ptXDsC02PmhWrj5rG+23yW5ZGylBHlP
	SFeulxK5ViXJH1qGac1ExhhSB7q1Rbl8+Pdti3F/5kVqGto7kYO6WDcmpz1XEd5A6294LH5X2Uu
	dyYK6gWHwLnrQrU+O1iNr0Pmuaga7KH/NZLoxKzrlZgF7eKfc43sSMtB78dk=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:8:10b0:586:85aa:f252 with SMTP id
 5614622812f47-58685aafa62mr3150035b6e.27.1797877109687; Mon, 21 Dec 2026
 10:18:29 -0800 (PST)
Date: Mon, 21 Dec 2026 10:18:29 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b296d75.730ae3bf.1c51ce.001e.GAE@google.com>
Subject: [syzbot] [mm?] [kasan?] BUG: workqueue lockup in vhci_open_timeout
From: syzbot <syzbot+85c88e0fc446e93ef45a@syzkaller.appspotmail.com>
To: kasan-dev@googlegroups.com, kees@kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, luto@kernel.org, peterz@infradead.org, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux=
.git
console output: https://syzkaller.appspot.com/x/log.txt?x=3D10d1c14b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D17a56a55036ef4a=
c
dashboard link: https://syzkaller.appspot.com/bug?extid=3D85c88e0fc446e93ef=
45a
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D13509687580000

AI-generated root cause summary:
wq_watchdog_timer_fn() reported a 37-second workqueue lockup on CPU 0's per=
-CPU
pool (pool 2) while kworker/0:7 (pid 5509) was in-flight in vhci_open_timeo=
ut()
in TASK_RUNNING state without updating pool->last_progress_ts. The worker's
stack shows it was preempted at preempt_schedule() upon pcp_spin_unlock() i=
n
free_frozen_page_commit() while freeing quarantined slab objects inside
kasan_quarantine_reduce(), rather than being deadlocked in vhci/Bluetooth c=
ode.
Because the worker remained TASK_RUNNING, wq_worker_sleeping() was not call=
ed to
decrement pool->nr_running, and other pools across both CPUs simultaneously
showed 20-42s in-flight delays across 26+ unrelated workers. The exact caus=
e of
the CPU starvation/stall (whether extreme CPU contention with KASAN/page_ow=
ner
overhead or a host/VM pause on arm64 where kvm_check_and_clear_guest_paused=
() is
a stub) is inconclusive from the report because show_cpu_pool_busy_workers(=
)
skips trigger_single_cpu_backtrace() when a busy worker is TASK_RUNNING.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D85c88e0fc=
446e93ef45a

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+85c88e0fc446e93ef45a@syzkaller.appspotmail.com

BUG: workqueue lockup - pool cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 stuck f=
or 50s!
BUG: workqueue lockup - pool cpus=3D0 node=3D0 flags=3D0x0 nice=3D-20 stuck=
 for 48s!
Showing busy workqueues and worker pools:
workqueue events: flags=3D0x100
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D409 refcnt=3D410
    in-flight: 4863:vhci_open_timeout for 50s ,10:request_firmware_work_fun=
c for 87s
    pending: 14*vhci_open_timeout, rfkill_sync_work, rfkill_global_led_trig=
ger_worker, rht_deferred_worker, 8*rfkill_sync_work, drm_fb_helper_damage_w=
ork, 36*rfkill_sync_work, 340*vhci_open_timeout, 2*nsim_dev_hwstats_traffic=
_work, vmstat_shepherd, free_obj_work, psi_avgs_work
workqueue mm_percpu_wq: flags=3D0x108
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: vmstat_update
workqueue kblockd: flags=3D0x118
  pwq 3: cpus=3D0 node=3D0 flags=3D0x0 nice=3D-20 active=3D1 refcnt=3D2
    pending: blk_mq_timeout_work
pool 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 hung=3D50s workers=3D7 idle:=
 880 4901 11 5118 4327
Showing backtraces of busy workers in stalled worker pools:
pool 2:
task:kworker/0:4     state:R  running task     stack:0     pid:4863  tgid:4=
863  ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: events vhci_open_timeout
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 preempt_schedule_irq+0x74/0x174 kernel/sched/core.c:7717
 irqentry_exit_cond_resched+0x30/0x40 kernel/entry/common.c:145
 irqentry_exit_to_kernel_mode_preempt+0x44/0x54 include/linux/irq-entry-com=
mon.h:453
 arm64_exit_to_kernel_mode_preempt+0x1c/0x38 arch/arm64/kernel/entry-common=
.c:108
 __el1_irq arch/arm64/kernel/entry-common.c:572 [inline]
 el1_interrupt+0x4c/0x60 arch/arm64/kernel/entry-common.c:582
 el1h_64_irq_handler+0x18/0x24 arch/arm64/kernel/entry-common.c:587
 el1h_64_irq+0x78/0x7c arch/arm64/kernel/entry.S:602
 __daif_local_irq_restore arch/arm64/include/asm/irqflags.h:175 [inline] (P=
)
 arch_local_irq_restore arch/arm64/include/asm/irqflags.h:195 [inline] (P)
 kasan_quarantine_put+0xc0/0x1c4 mm/kasan/quarantine.c:234 (P)
 __kasan_slab_free+0xa8/0xc0 mm/kasan/common.c:309
 kasan_slab_free include/linux/kasan.h:239 [inline]
 slab_free_hook mm/slub.c:2780 [inline]
 slab_free mm/slub.c:6637 [inline]
 kfree+0x18c/0x65c mm/slub.c:6930
 free_cpumask_var+0x20/0x30 lib/cpumask.c:65
 free_workqueue_attrs+0x48/0x88 kernel/workqueue.c:5010
 alloc_and_link_pwqs kernel/workqueue.c:5985 [inline]
 __alloc_workqueue+0xbc8/0x121c kernel/workqueue.c:6232
 alloc_workqueue_va+0x5c/0x138 kernel/workqueue.c:6282
 alloc_workqueue_noprof+0xe0/0x130 kernel/workqueue.c:6298
 hci_register_dev+0x20c/0x8ac net/bluetooth/hci_core.c:2662
 __vhci_create_device drivers/bluetooth/hci_vhci.c:465 [inline]
 vhci_create_device+0x328/0x624 drivers/bluetooth/hci_vhci.c:493
 vhci_open_timeout+0x24/0x34 drivers/bluetooth/hci_vhci.c:653
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
pool 2:
task:kworker/0:0     state:R  running task     stack:0     pid:10    tgid:1=
0    ppid:2      task_flags:0x4208060 flags:0x00000010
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
 wait_for_completion_killable_timeout+0x1f8/0x398 kernel/sched/completion.c=
:293
 __fw_state_wait_common drivers/base/firmware_loader/firmware.h:104 [inline=
]
 fw_sysfs_wait_timeout drivers/base/firmware_loader/fallback.c:44 [inline]
 fw_load_sysfs_fallback drivers/base/firmware_loader/fallback.c:120 [inline=
]
 fw_load_from_user_helper drivers/base/firmware_loader/fallback.c:172 [inli=
ne]
 firmware_fallback_sysfs+0x4ec/0x930 drivers/base/firmware_loader/fallback.=
c:248
 _request_firmware+0xb30/0xf58 drivers/base/firmware_loader/main.c:898
 request_firmware_work_func+0xa4/0x24c drivers/base/firmware_loader/main.c:=
1162
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
pool 3: no worker in running state, cpu=3D0 is busy (nr_workers=3D2 nr_idle=
=3D2)
The pool might have trouble waking an idle worker.
Backtrace of last woken worker:
task:kworker/0:1H    state:R  running task     stack:0     pid:4389  tgid:4=
389  ppid:2      task_flags:0x4208060 flags:0x00000010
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
NMI backtrace for cpu 0
CPU: 0 UID: 0 PID: 5082 Comm: syz-executor249 Not tainted syzkaller #0 PREE=
MPT=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
Call trace:
 show_stack+0x2c/0x3c arch/arm64/kernel/stacktrace.c:499 (C)
 __dump_stack+0x30/0x40 lib/dump_stack.c:94
 dump_stack_lvl+0xd8/0x12c lib/dump_stack.c:120
 dump_stack+0x1c/0x28 lib/dump_stack.c:129
 nmi_cpu_backtrace+0x270/0x2b8 lib/nmi_backtrace.c:123
 nmi_trigger_cpumask_backtrace+0x1c0/0x430 lib/nmi_backtrace.c:66
 arch_trigger_cpumask_backtrace+0x30/0x40 arch/arm64/kernel/smp.c:972
 cpumask_backtrace+0x28/0x38 lib/nmi_backtrace.c:136
 trigger_single_cpu_backtrace include/linux/nmi.h:182 [inline]
 show_cpu_pool_busy_workers kernel/workqueue.c:8140 [inline]
 show_cpu_pools_busy_workers+0x640/0x830 kernel/workqueue.c:8154
 wq_watchdog_timer_fn+0x648/0x7e0 kernel/workqueue.c:8270
 call_timer_fn+0x198/0x7f4 kernel/time/timer.c:1749
 expire_timers kernel/time/timer.c:1800 [inline]
 __run_timers kernel/time/timer.c:2375 [inline]
 __run_timer_base+0x530/0x744 kernel/time/timer.c:2387
 run_timer_base+0x84/0x1b8 kernel/time/timer.c:2396
 run_timer_softirq+0x28/0x48 kernel/time/timer.c:2407
 handle_softirqs+0x36c/0xce0 kernel/softirq.c:669
 __do_softirq+0x14/0x20 kernel/softirq.c:703
 ____do_softirq+0x10/0x1c arch/arm64/kernel/irq.c:78
 call_on_irq_stack+0x30/0x48 arch/arm64/kernel/entry.S:901
 do_softirq_own_stack+0x1c/0x28 arch/arm64/kernel/irq.c:83
 invoke_softirq kernel/softirq.c:549 [inline]
 __irq_exit_rcu+0x10c/0x324 kernel/softirq.c:786
 irq_exit_rcu+0x14/0x84 kernel/softirq.c:809
 el0_interrupt+0x80/0x240 arch/arm64/kernel/entry-common.c:890
 __el0_irq_handler_common+0x18/0x24 arch/arm64/kernel/entry-common.c:897
 el0t_64_irq_handler+0x10/0x1c arch/arm64/kernel/entry-common.c:902
 el0t_64_irq+0x198/0x19c arch/arm64/kernel/entry.S:607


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
