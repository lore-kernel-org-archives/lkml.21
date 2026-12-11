Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981443;
	b=a/aT5ORwBtO0F/kejzDXEuJnfouqjY5UDu2Xm1+hAWt1tDbZcQ3i1rK/ISYAuN7F+oIf
	 8fc28g/f6ndidGvPHDRp+uXr/hEmnsFh8H7w7vXMH9Tmg17NcmjQrGNI/y0b/IKJ1pPwP
	 fqJ5FoCPH7JiPL3mv2FOJsjxvt21IkeYDV7GgHqyGvwzS51i2lSQK0tkwW4BYuFLGQgOk
	 0xMwD3v+sf1eYZfMqzGcU83bomNwEwgCU5rp1r/oqPGzdApJBE6/lGdvi0pDOpAk8+2Xq
	 qPi31juus0I+pFVRae4lpvq2lmZyH8BEiCU36snSi9zhRWYO4Jk5HXcWlDkUY2cM8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981443;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=zMzzz3ja2dg5PJeAKI3GE+J1PIhTzxgNJPC9nbWu7dM=;
	b=bQXssE5Z9MBhLh0kuMjMLEf8n0bqRbuaqmEDnbrNgVdvGUsyUD90umNlSY6PKm1xB4ik
	 WFZpE02D3fnTkd10Q1swYsk01gybNGarwXlYg0z0ForehHP/cEgh29AgUnHQYbcVrzlbo
	 3xRGRzPNQVQW828dAhNye2IdxHoCHXDy0bM8hHj41Iov+GPSI0BmznvXuR+ju8eapu1NB
	 beB8jWfFZAOiKzT1m8HGh+NmHyKc2f4Lvh039gE+Sv29nrol0L4IsDQq3bagSa9oqJsro
	 2o/Bwjzh3Hx0V5Ta25EVJyYX9ormTT8S4rm7u1t6PcTfpZHTD7YkT/ZzosXol3FvMrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA0F606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA0F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-55bf11583d9so624826b6e.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:30:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981441; x=1797586241;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zMzzz3ja2dg5PJeAKI3GE+J1PIhTzxgNJPC9nbWu7dM=;
        b=pssQkyp8J6F4gofyShB3VqrgCzx12Z/yH80Zu/Pi/I7L0Wo6ZrDKe6rNBwGnI/Pun4
         ftmyWnaCVM3netBTsm/k9ddEEQ3+v+rw51SMRGwTVL3nY0RcdXUROwbD156XkWmZFe4R
         ABW0pwdZQrr05gZYvhCpVM9wrqpVWMFTtldq0zddvMGFWx2cLCG5sGfTAYiJvNi0g2aR
         haR545a65o4YKX/i1b6q4+HRpwapSskH5a1kCbgJT2jEhf//uoPdsGzFwjrhp6rRo40o
         hWx6gB1ApoKcXz3CAk1MIiGdoYBOX2GQGMLZU0yanTV/2Hk0VVmdvQXZfhvSMdqQv0aK
         i/RQ==
X-Forwarded-Encrypted: i=1; AL+hErE3anWSZa7+aP/xers4HhcIyqNWJcc5ecjFgMX3YULmNprVVCxEjXmxsi6xWYNeJbyYow+AZt5QD8xty4A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XZzQStkVCqDmOrDAZ1+IY5+Pyl+aGT6fMmB64dzvVN0+EtbI1
	AREydwgMKXWpz0JMce/CQBaZEFA8LiMjZxR/fPlkAzp16zVp/0DIHT2EPfh1zW6adp8LvBhmQn9
	hCAXYbRmjNrvKuTjoYlZwpp1xVMDEaThf0xNVvyZI/HYTYsy775FIvcbhlRY=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f12:b0:4f1:5068:b93b with SMTP id
 5614622812f47-57fcf3ff5c0mr747007b6e.14.1796981441375; Fri, 11 Dec 2026
 01:30:41 -0800 (PST)
Date: Fri, 11 Dec 2026 01:30:41 -0800
In-Reply-To: <6b19b727.632e6a64.1258a2.0002.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1bc2c1.52e61036.2cb50a.0004.GAE@google.com>
Subject: Re: [syzbot] [net?] possible deadlock in posix_clock_register
From: syzbot <syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com>
To: 25031212117@stu.xidian.edu.cn, 26031212468@stu.xidian.edu.cn, 
	andrew+netdev@lunn.ch, andrew@lunn.ch, byu@xidian.edu.cn, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com, richardcochran@gmail.com, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    0caf783ff13f Add linux-next specific files for 20261210
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
console output: https://syzkaller.appspot.com/x/log.txt?x=137f94e3580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=46b36ae21ce3d29e
dashboard link: https://syzkaller.appspot.com/bug?extid=8814eb62f4237492f201
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=12822bd9580000

The issue was bisected by AI to:

commit 8db547d3ecd3a1ca528839c43a37371330835eea
Author: Haoli Zhang <26031212468@stu.xidian.edu.cn>
Date:   Mon Nov 16 03:28:53 2026 +0000

    posix-clock: Initialize cdev state before publishing

reasoning:      https://syzkaller.appspot.com/ai_job?id=cb160e8d-aae4-4d61-9f1b-afb723b0c797

AI-generated root cause summary:
In drivers/ptp/ptp_vclock.c, ptp_vclock_register() calls
ptp_vclock_set_subclass() to assign the PTP_LOCK_VIRTUAL lockdep subclass to the
virtual clock's posix_clock.rwsem only after ptp_clock_register() returns.
Inside ptp_clock_register(), posix_clock_register() initializes clk->rwsem with
the default subclass (PTP_LOCK_PHYSICAL) and, if cdev_device_add() fails,
immediately acquires down_write(&clk->rwsem) to mark clk->zombie = true while
the caller n_vclocks_store() still holds the parent physical clock's
ptp->n_vclocks_mux. Because the virtual clock's rwsem still shares the physical
clock's lockdep class at that point, lockdep flags a circular dependency against
the physical clock's clock_settime() path (&clk->rwsem -> &ptp->n_vclocks_mux).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=8814eb62f4237492f201

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 8db547d3ecd3 ("posix-clock: Initialize cdev state before publishing")

RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 000000000000000b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
(null) unable to add device 244:1
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor488/6072 is trying to acquire lock:
ffff88807e860128 (&clk->rwsem){++++}-{4:4}, at: posix_clock_register+0x167/0x1c0 kernel/time/posix-clock.c:174

but task is already holding lock:
ffff88802d7428b0 (&ptp->n_vclocks_mux){+.+.}-{4:4}, at: n_vclocks_store+0x103/0x940 drivers/ptp/ptp_sysfs.c:219

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #1 (&ptp->n_vclocks_mux){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       ptp_vclock_in_use drivers/ptp/ptp_private.h:123 [inline]
       ptp_clock_freerun drivers/ptp/ptp_private.h:140 [inline]
       ptp_clock_settime+0x17c/0x290 drivers/ptp/ptp_clock.c:100
       pc_clock_settime+0x243/0x2b0 kernel/time/posix-clock.c:308
       __do_sys_clock_settime kernel/time/posix-timers.c:1152 [inline]
       __se_sys_clock_settime kernel/time/posix-timers.c:1136 [inline]
       __x64_sys_clock_settime+0x253/0x2a0 kernel/time/posix-timers.c:1136
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (&clk->rwsem){++++}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
       down_write+0x91/0x200 kernel/locking/rwsem.c:1641
       posix_clock_register+0x167/0x1c0 kernel/time/posix-clock.c:174
       ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
       ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
       n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
       kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
       new_sync_write fs/read_write.c:580 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:672
       ksys_write+0x150/0x270 fs/read_write.c:724
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(&ptp->n_vclocks_mux);
                               lock(&clk->rwsem);
                               lock(&ptp->n_vclocks_mux);
  lock(&clk->rwsem);

 *** DEADLOCK ***

locks held by syz-executor488/6072: 4, on CPU#1:
 #0: ffff888032708478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write include/linux/fs.h:2785 [inline]
 #0: ffff888032708478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0 fs/read_write.c:668
 #1: ffff88807ac1cc80 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0x1e0/0x610 fs/kernfs/file.c:342
 #2: ffff88802d724008 (kn->active#59){.+.+}-{0:0}, at: kernfs_get_active_of fs/kernfs/file.c:73 [inline]
 #2: ffff88802d724008 (kn->active#59){.+.+}-{0:0}, at: kernfs_fop_write_iter+0x22f/0x610 fs/kernfs/file.c:343
 #3: ffff88802d7428b0 (&ptp->n_vclocks_mux){+.+.}-{4:4}, at: n_vclocks_store+0x103/0x940 drivers/ptp/ptp_sysfs.c:219

stack backtrace:
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
 down_write+0x91/0x200 kernel/locking/rwsem.c:1641
 posix_clock_register+0x167/0x1c0 kernel/time/posix-clock.c:174
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 000000000000000b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 __do_kmalloc_node mm/slub.c:5593 [inline]
 __kmalloc_noprof+0xf9/0x720 mm/slub.c:5619
 _kmalloc_noprof include/linux/slab.h:988 [inline]
 kobj_map+0x76/0x5b0 drivers/base/map.c:44
 cdev_add fs/char_dev.c:490 [inline]
 cdev_device_add+0x130/0x380 fs/char_dev.c:550
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 000000000000000c R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 __do_kmalloc_node mm/slub.c:5593 [inline]
 __kmalloc_node_track_caller_noprof+0xf6/0x720 mm/slub.c:5725
 kvasprintf+0xeb/0x1a0 lib/kasprintf.c:25
 kobject_set_name_vargs+0x61/0x110 lib/kobject.c:274
 dev_set_name+0xe2/0x140 drivers/base/core.c:3570
 ptp_clock_register+0x117c/0x1650 drivers/ptp/ptp_clock.c:449
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 000000000000000d R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
(null) unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 __do_kmalloc_node mm/slub.c:5593 [inline]
 __kmalloc_node_track_caller_noprof+0xf6/0x720 mm/slub.c:5725
 __kmemdup_nul mm/util.c:64 [inline]
 kstrdup+0x42/0x100 mm/util.c:84
 __kernfs_new_node+0xa9/0x980 fs/kernfs/dir.c:663
 kernfs_new_node fs/kernfs/dir.c:759 [inline]
 kernfs_create_dir_ns+0xfe/0x230 fs/kernfs/dir.c:1123
 sysfs_create_dir_ns+0x12f/0x2a0 fs/sysfs/dir.c:59
 create_dir lib/kobject.c:73 [inline]
 kobject_add_internal+0x622/0xcd0 lib/kobject.c:240
 kobject_add_varg lib/kobject.c:374 [inline]
 kobject_add+0x163/0x240 lib/kobject.c:426
 device_add+0x3fa/0xb80 drivers/base/core.c:3705
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 000000000000000e R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
kobject: kobject_add_internal failed for ptp1 (error: -12 parent: ptp0)
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node fs/kernfs/dir.c:759 [inline]
 kernfs_create_dir_ns+0xfe/0x230 fs/kernfs/dir.c:1123
 sysfs_create_dir_ns+0x12f/0x2a0 fs/sysfs/dir.c:59
 create_dir lib/kobject.c:73 [inline]
 kobject_add_internal+0x622/0xcd0 lib/kobject.c:240
 kobject_add_varg lib/kobject.c:374 [inline]
 kobject_add+0x163/0x240 lib/kobject.c:426
 device_add+0x3fa/0xb80 drivers/base/core.c:3705
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 000000000000000f R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
kobject: kobject_add_internal failed for ptp1 (error: -12 parent: ptp0)
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 sysfs_create_file_ns+0x12b/0x1b0 fs/sysfs/file.c:400
 device_add+0x432/0xb80 drivers/base/core.c:3714
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 0000000000000010 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node fs/kernfs/dir.c:759 [inline]
 kernfs_create_dir_ns+0xfe/0x230 fs/kernfs/dir.c:1123
 sysfs_create_dir_ns+0x12f/0x2a0 fs/sysfs/dir.c:59
 create_dir lib/kobject.c:73 [inline]
 kobject_add_internal+0x622/0xcd0 lib/kobject.c:240
 kobject_add_varg lib/kobject.c:374 [inline]
 kobject_add+0x163/0x240 lib/kobject.c:426
 device_add+0x3fa/0xb80 drivers/base/core.c:3705
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 0000000000000011 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
kobject: kobject_add_internal failed for ptp1 (error: -12 parent: ptp0)
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 kernfs_create_link+0xe3/0x240 fs/kernfs/symlink.c:50
 sysfs_do_create_link_sd+0x83/0x110 fs/sysfs/symlink.c:44
 device_add_class_symlinks+0x133/0x240 drivers/base/core.c:3519
 device_add+0x467/0xb80 drivers/base/core.c:3718
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 0000000000000012 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 __do_kmalloc_node mm/slub.c:5593 [inline]
 __kmalloc_node_track_caller_noprof+0xf6/0x720 mm/slub.c:5725
 __kmemdup_nul mm/util.c:64 [inline]
 kstrdup+0x42/0x100 mm/util.c:84
 __kernfs_new_node+0xa9/0x980 fs/kernfs/dir.c:663
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 kernfs_create_link+0xe3/0x240 fs/kernfs/symlink.c:50
 sysfs_do_create_link_sd+0x83/0x110 fs/sysfs/symlink.c:44
 device_add_class_symlinks+0x1cf/0x240 drivers/base/core.c:3526
 device_add+0x467/0xb80 drivers/base/core.c:3718
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 0000000000000013 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 kernfs_create_link+0xe3/0x240 fs/kernfs/symlink.c:50
 sysfs_do_create_link_sd+0x83/0x110 fs/sysfs/symlink.c:44
 device_add_class_symlinks+0x1cf/0x240 drivers/base/core.c:3526
 device_add+0x467/0xb80 drivers/base/core.c:3718
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 0000000000000014 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 __do_kmalloc_node mm/slub.c:5593 [inline]
 __kmalloc_node_track_caller_noprof+0xf6/0x720 mm/slub.c:5725
 __kmemdup_nul mm/util.c:64 [inline]
 kstrdup+0x42/0x100 mm/util.c:84
 __kernfs_new_node+0xa9/0x980 fs/kernfs/dir.c:663
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 kernfs_create_link+0xe3/0x240 fs/kernfs/symlink.c:50
 sysfs_do_create_link_sd+0x83/0x110 fs/sysfs/symlink.c:44
 device_add_class_symlinks+0x1cf/0x240 drivers/base/core.c:3526
 device_add+0x467/0xb80 drivers/base/core.c:3718
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 0000000000000015 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 create_files fs/sysfs/group.c:82 [inline]
 internal_create_group+0x679/0x1180 fs/sysfs/group.c:189
 internal_create_groups fs/sysfs/group.c:229 [inline]
 sysfs_create_groups+0x59/0x120 fs/sysfs/group.c:255
 device_add_groups drivers/base/core.c:2916 [inline]
 device_add_attrs+0xde/0x600 drivers/base/core.c:2980
 device_add+0x488/0xb80 drivers/base/core.c:3721
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 0000000000000016 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 create_files fs/sysfs/group.c:82 [inline]
 internal_create_group+0x679/0x1180 fs/sysfs/group.c:189
 internal_create_groups fs/sysfs/group.c:229 [inline]
 sysfs_create_groups+0x59/0x120 fs/sysfs/group.c:255
 device_add_groups drivers/base/core.c:2916 [inline]
 device_add_attrs+0xde/0x600 drivers/base/core.c:2980
 device_add+0x488/0xb80 drivers/base/core.c:3721
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 0000000000000017 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 create_files fs/sysfs/group.c:82 [inline]
 internal_create_group+0x679/0x1180 fs/sysfs/group.c:189
 internal_create_groups fs/sysfs/group.c:229 [inline]
 sysfs_create_groups+0x59/0x120 fs/sysfs/group.c:255
 device_add_groups drivers/base/core.c:2916 [inline]
 device_add_attrs+0xde/0x600 drivers/base/core.c:2980
 device_add+0x488/0xb80 drivers/base/core.c:3721
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 0000000000000018 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 create_files fs/sysfs/group.c:82 [inline]
 internal_create_group+0x679/0x1180 fs/sysfs/group.c:189
 internal_create_groups fs/sysfs/group.c:229 [inline]
 sysfs_create_groups+0x59/0x120 fs/sysfs/group.c:255
 device_add_groups drivers/base/core.c:2916 [inline]
 device_add_attrs+0xde/0x600 drivers/base/core.c:2980
 device_add+0x488/0xb80 drivers/base/core.c:3721
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 0000000000000019 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 create_files fs/sysfs/group.c:82 [inline]
 internal_create_group+0x679/0x1180 fs/sysfs/group.c:189
 internal_create_groups fs/sysfs/group.c:229 [inline]
 sysfs_create_groups+0x59/0x120 fs/sysfs/group.c:255
 device_add_groups drivers/base/core.c:2916 [inline]
 device_add_attrs+0xde/0x600 drivers/base/core.c:2980
 device_add+0x488/0xb80 drivers/base/core.c:3721
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 000000000000001a R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 create_files fs/sysfs/group.c:82 [inline]
 internal_create_group+0x679/0x1180 fs/sysfs/group.c:189
 internal_create_groups fs/sysfs/group.c:229 [inline]
 sysfs_create_groups+0x59/0x120 fs/sysfs/group.c:255
 device_add_groups drivers/base/core.c:2916 [inline]
 device_add_attrs+0xde/0x600 drivers/base/core.c:2980
 device_add+0x488/0xb80 drivers/base/core.c:3721
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 000000000000001b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 create_files fs/sysfs/group.c:82 [inline]
 internal_create_group+0x679/0x1180 fs/sysfs/group.c:189
 internal_create_groups fs/sysfs/group.c:229 [inline]
 sysfs_create_groups+0x59/0x120 fs/sysfs/group.c:255
 device_add_groups drivers/base/core.c:2916 [inline]
 device_add_attrs+0xde/0x600 drivers/base/core.c:2980
 device_add+0x488/0xb80 drivers/base/core.c:3721
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 000000000000001c R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 create_files fs/sysfs/group.c:82 [inline]
 internal_create_group+0x679/0x1180 fs/sysfs/group.c:189
 internal_create_groups fs/sysfs/group.c:229 [inline]
 sysfs_create_groups+0x59/0x120 fs/sysfs/group.c:255
 device_add_groups drivers/base/core.c:2916 [inline]
 device_add_attrs+0xde/0x600 drivers/base/core.c:2980
 device_add+0x488/0xb80 drivers/base/core.c:3721
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 000000000000001d R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 sysfs_merge_group+0x183/0x320 fs/sysfs/group.c:382
 dpm_sysfs_add+0xd2/0x270 drivers/base/power/sysfs.c:704
 device_add+0x4ca/0xb80 drivers/base/core.c:3727
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcfc4fdd40 EFLAGS: 00000202 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557a25c400 RCX: 00007f7481af5677
RDX: 0000000000000002 RSI: 00007f7481b310b8 RDI: 0000000000000005
RBP: 000000000000001e R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000003
R13: ffffffffffffffff R14: 00007f7481b31165 R15: 00007f7481b310b8
 </TASK>
ptp1 unable to add device 244:1
failed to create posix clock
ptp ptp0: only physical clock in use now
ptp ptp0: only physical clock in use now
FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor488 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 sysfs_merge_group+0x183/0x320 fs/sysfs/group.c:382
 dpm_sysfs_add+0xd2/0x270 drivers/base/power/sysfs.c:704
 device_add+0x4ca/0xb80 drivers/base/core.c:3727
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 posix_clock_register+0xb6/0x1c0 kernel/time/posix-clock.c:170
 ptp_clock_register+0x1187/0x1650 drivers/ptp/ptp_clock.c:452
 ptp_vclock_register+0x3e2/0x7a0 drivers/ptp/ptp_vclock.c:256
 n_vclocks_store+0x2df/0x940 drivers/ptp/ptp_sysfs.c:230
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f7481af5677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 cdev_device_add+0x1c6/0x380 fs/char_dev.c:555
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
 kernfs_new_node+0xea/0x140 fs/kernfs/dir.c:759
 __kernfs_create_file+0x4b/0x2e0 fs/kernfs/file.c:1132
 sysfs_add_file_mode_ns+0x29c/0x360 fs/sysfs/file.c:339
 sysfs_merge_group+0x183/0x320 fs/sysfs/group.c:382
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 fail_dump lib/fault-inject.c:87 [inline]
 should_fail_ex+0x3eb/0x540 lib/fault-inject.c:188
 should_failslab+0xa8/0x100 mm/failslab.c:46
 slab_pre_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5064 [inline]
 kmem_cache_alloc_noprof+0x9c/0x600 mm/slub.c:5100
 __kernfs_new_node+0xe6/0x980 fs/kernfs/dir.c:667
