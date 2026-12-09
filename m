Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847400;
	b=5tYetzuRiLbWs+efbZ2Q4wuaNh6mzpQzptdV58ZGJnFUbFSfl0QDt40gJkQxd+K3LfJM
	 tVhVTdnUyXVdnp42JU2+LmqytrRdtiQCt0zw+Xvkz+XUzWWPZGa/5ZD2TOYQ0O3KarfYV
	 q7ppU37fN1SyyZ03MAIRu0qziAY30GjKLLOHNPzeqxgZwUQ6tuq5aTrceUdmi2yhWCgW3
	 BYJ4sfrGJ3dQP8ZuZk8m0swyPnB8iAhPoeUtGGSZj7YIcemS/5GJLPTrOuQ8DRMSJSIgj
	 VY1G+Yr04uIsBf2x45RlPLnJ6hqeBHaflLA/4oCiXICKv0JShWitKQmEJi5UQr/dM9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847400;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=21bPoqJHsw5bOAhYn8O37zifCkNj1SF9uEzWbkJ7sz0=;
	b=ZU3gc7IUVFYHPELGiCAZM8Vgt4WwajjpmTt7APkTvpuOwMHIy3BKNtaIgyl55HeZ2qxx
	 IkhCXUBqUPR1nBCJhE+Rc1V7vxlJyod4ihRYzFehpwmTyURI8dLb2vwdMjQPzCnVLeQhc
	 5eLF9nlRJPPplE5X1RQNJuvVfVWq/UNT+/HvCiJdnULlxtMXbPG45hnIe2U0Im8EyGXjE
	 6t6NANpwpOtKdkAaQB9+vjX0QgvTxVe60TH+kxEOfi9h6g8hLG1/2uL2PSTA7WtE5n8J2
	 uhcghz0SK7PKqMED1RQD1rQkGhfGACobCQ3pLqjLM2ZdwzwL6b8zYfU2XTzX7Rp1zpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.206
Received: from mail-oi1-f206.google.com (mail-oi1-f206.google.com [209.85.167.206])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A60606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A60606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f206.google.com with SMTP id 5614622812f47-4eb0b989f0eso388138b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:16:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847399; x=1797452199;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21bPoqJHsw5bOAhYn8O37zifCkNj1SF9uEzWbkJ7sz0=;
        b=LH43tO4IUuymLmXZd2g44/eUubOjfOp8VhOLLLu5N2F3FmRbdjSwsVcqxt0arooBmE
         MFrRvpT+vRZZyMf2VRtRK3eoU1W3todXenTiUEFTrBDkOYPHrijmYNkHxc4KzOmw356Q
         Ot0dv8/MXFdBtO19aLzp4us8pM18mqyyx1ASxW5JJW0pBgHyHr9jw49efEvy6V4hJ1Ay
         HfYX6ePgtYQJYGJ6yddyoxxgKZuKI8/od0lb+hgiGyxoX8fi84N460lT0VMlV7kIBi2i
         UWq8+VsOSBlGLciCV4U0U7J6NPS6TA46xY1ht5w8GD/dS3brW1TmJSwlFfiYStHgXzER
         FJPg==
X-Forwarded-Encrypted: i=1; AL+hErHlRMK/Ar7UhbUfdqoIxk6k91dmCwXd4veEnGDYxpehIahEQEfrOimDveYr5Vf3ZB2+RXxcZEV+4Z/IDxo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d7s7zP/aht4DfL/Yrraa/oCHptnPB6Ul7g2fD6dapFGXncbAY
	yU1NwPvVfe+ACorKfE6TM4GA1fLZRisLPQc/KZNbl7GBPxe3BBvvajl7I5cTaSMgfJfNN4kWQZN
	Mbe3e5d+NUHhTUcrk8AAx5gCXv6meq8vBslb4GodcuvDUad3nroiB9f3l/u4=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1a1f:b0:4dd:f8bb:e1bd with SMTP id
 5614622812f47-57faaf1206dmr573055b6e.13.1796847399552; Wed, 09 Dec 2026
 12:16:39 -0800 (PST)
Date: Wed, 09 Dec 2026 12:16:39 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b19b727.632e6a64.1258a2.0002.GAE@google.com>
Subject: [syzbot] [net?] possible deadlock in posix_clock_register
From: syzbot <syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com>
To: 25031212117@stu.xidian.edu.cn, 26031212468@stu.xidian.edu.cn, 
	andrew+netdev@lunn.ch, byu@xidian.edu.cn, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com, richardcochran@gmail.com, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9506959bd8b3 Add linux-next specific files for 20261208
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
console output: https://syzkaller.appspot.com/x/log.txt?x=12c0e96d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=24a25f9b22c289ac
dashboard link: https://syzkaller.appspot.com/bug?extid=8814eb62f4237492f201
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/513b1b69b6c5/disk-9506959b.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/d880f3e7f370/vmlinux-9506959b.xz
kernel image: https://storage.googleapis.com/syzbot-assets/b72999269b4b/bzImage-9506959b.xz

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

ptp3 unable to add device 244:3
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L      
------------------------------------------------------
syz.2.1824/15616 is trying to acquire lock:
ffff8880269b6128 (&clk->rwsem){++++}-{4:4}, at: posix_clock_register+0x167/0x1c0 kernel/time/posix-clock.c:174

but task is already holding lock:
ffff88802ddd48b0 (&ptp->n_vclocks_mux){+.+.}-{4:4}, at: n_vclocks_store+0x103/0x940 drivers/ptp/ptp_sysfs.c:219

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
       down_write+0x91/0x200 kernel/locking/rwsem.c:1631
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

locks held by syz.2.1824/15616: 5, on CPU#0:
 #0: ffff88807ecd8d30 (&f->f_pos_lock){+.+.}-{4:4}, at: fdget_pos+0x118/0x160 fs/file.c:1435
 #1: ffff88802c7ec478 (sb_writers#7){.+.+}-{0:0}, at: file_start_write include/linux/fs.h:2785 [inline]
 #1: ffff88802c7ec478 (sb_writers#7){.+.+}-{0:0}, at: vfs_write+0x22b/0xba0 fs/read_write.c:668
 #2: ffff88807dc97c80 (&of->mutex){+.+.}-{4:4}, at: kernfs_fop_write_iter+0x1e0/0x610 fs/kernfs/file.c:342
 #3: ffff88802dbce1e8 (kn->active#59){.+.+}-{0:0}, at: kernfs_get_active_of fs/kernfs/file.c:73 [inline]
 #3: ffff88802dbce1e8 (kn->active#59){.+.+}-{0:0}, at: kernfs_fop_write_iter+0x22f/0x610 fs/kernfs/file.c:343
 #4: ffff88802ddd48b0 (&ptp->n_vclocks_mux){+.+.}-{4:4}, at: n_vclocks_store+0x103/0x940 drivers/ptp/ptp_sysfs.c:219

stack backtrace:
CPU: 0 UID: 0 PID: 15616 Comm: syz.2.1824 Tainted: G             L       syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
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
 down_write+0x91/0x200 kernel/locking/rwsem.c:1631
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
RIP: 0033:0x00007f915c1a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f915d008028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007f915c436098 RCX: 00007f915c1a9c99
RDX: 0000000000000034 RSI: 00002000000008c0 RDI: 0000000000000005
RBP: 00007f915c23b18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f915c436130 R14: 00007f915c436098 R15: 00007fffdb7850b8
 </TASK>
failed to create posix clock
ptp ptp0: delete virtual clock ptp2


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
