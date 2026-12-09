Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848534;
	b=z8ETRpy20O0uuUi9PWj3pRgshhcJqOy+/IHQPT+DPxSePylNnOsXS+LtQFdDP9JMgZTN
	 CWnX5txBUQly+wwEZPlle0nbIdi5HV+brLxvXhxQTD+nDySFcK5EmD26XBY8SBFtbadhM
	 yGfht8BagZdUbR2cg9YspI8WI3l7JvsepD5FKfMas9mRbBcXJEQG4tHSjppwtbxMVkw73
	 ozog1B+PPFufdq4B3zbBztO6ZOkt8LhP545qdTnuktKtysWnx0UFqfAXdnhXVu7Klwfu9
	 taNONXHcZSSHe1dmV6Z8sokhI1BBs7rI4Fw5dDmHp4Qu7pAnsrAWB3skuTEQXFbiJww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848534;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=9wnEtvwMTbg0t1W7K1lsOKSoUiGJUK2lmmNmz47mYfo=;
	b=lBts7SiokvAZw4w5fwzXYtIT+HwkqSsQex5aMuqMIVq0ytYQfZrneRDM9anZiqAmVtf+
	 rmw2Ogs0bxRPsVRuiE7g/Yg2hnVUwC+hHoc2nXeFC9ku1OjGI8DJWVQQAEkxfUvsAB0bp
	 gFftVWn/1AZzONkRVacpvurOgMRPbddVICXGs/SoulSwQQtzgD+bvEpMi2pQIphXqHISq
	 QI41AK0fq3GuwKKWezg7rEQTSaxxJwPm5QACFiTwIUUvHXu9q3CAuPasnzxTThibZSUdL
	 add0fy4fJCK2qX4570OmN+fKYFmjc+oYIyIDhiLSUuekPokhsqEm7u76p7xswWM0fJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0323B606A331
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0323B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-4f61e12e8e0so160378b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:35:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848533; x=1797453333;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9wnEtvwMTbg0t1W7K1lsOKSoUiGJUK2lmmNmz47mYfo=;
        b=OpinIS7+CGPwopYRWrrtGRrq9gMQ8BdnXIkyuP3Dm1YUVUYHfNW/ZUjiwXjs0UVRXd
         WlT6UcOqq1BeRdoaY3q8I98Mn4tHdMtPaAgxvIGPrT5AOGI5OLHwWDxbed0uG0HmhM1N
         oCO+Pw3EDuFbgiaJdAahaIfhf0rJNWARyc65col0tbMz9hyDdf4Y0SEXNF9J3WcqFNaq
         j0nt0TKLAyFhZ17UGkKuOsoQDQ/fnDCEN/d7xNM4DktcTZUd7VrAOl5+uzThNI2IJMNE
         H6u11Qet2zAG7qME9FnFoDlG2aNITGS92UuPc1s2GBHffr60Ahn1p9S7cOLKiJ/1F/ok
         JS5g==
X-Forwarded-Encrypted: i=1; AL+hErFsnwEj38cuaHgg9pknC+92fbzgrCtITlELvzcbV+okaNQZQJPxiTOjS3cM/Ct0v874RHdP5jM3myYZQhM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dSmZCS99w5xeRTu2A/nc4NokYFZGmUoT/2Wr1HHCk3iWO3T1G
	iEW1toFGwHvp5MwsCfgF6HyYgwL16azv73KyPwN2Ynu0pBGrOmCo5EiNmZfRTTs4b62J1ZViSh/
	p6UH0Jr8nxlJIyWbGxlgv8GvJ216nN4CJGzVK95MdxNaDoXtcDaM3fYcEuCk=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fc7:b0:571:b166:3d76 with SMTP id
 5614622812f47-57f93edd75emr3363217b6e.29.1796848532985; Wed, 09 Dec 2026
 12:35:32 -0800 (PST)
Date: Wed, 09 Dec 2026 12:35:32 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b19bb94.632e6a64.1258a2.0004.GAE@google.com>
Subject: [syzbot] [net?] possible deadlock in ptp_clock_adjtime (2)
From: syzbot <syzbot+248e349c4863d228c998@syzkaller.appspotmail.com>
To: 25031212117@stu.xidian.edu.cn, 26031212468@stu.xidian.edu.cn, 
	anna-maria@linutronix.de, byu@xidian.edu.cn, frederic@kernel.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9506959bd8b3 Add linux-next specific files for 20261208
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
console output: https://syzkaller.appspot.com/x/log.txt?x=113ba87d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=24a25f9b22c289ac
dashboard link: https://syzkaller.appspot.com/bug?extid=248e349c4863d228c998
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

reasoning:      https://syzkaller.appspot.com/ai_job?id=d7edaad8-bdef-4c29-abaf-0aa39b892483

AI-generated root cause summary:
ptp_vclock_register() sets the lockdep subclass of the virtual clock's
posix_clock rwsem to PTP_LOCK_VIRTUAL (ptp_vclock_set_subclass()) only after
ptp_clock_register() returns. When posix_clock_register() fails in
cdev_device_add() while n_vclocks_store() holds the physical clock's
n_vclocks_mux, its error path acquires down_write(&clk->rwsem) on the virtual
clock's rwsem while it still has default subclass 0 (PTP_LOCK_PHYSICAL). Lockdep
then conflates the virtual clock's rwsem with the physical clock's rwsem, which
is legitimately acquired before n_vclocks_mux during pc_clock_adjtime() ->
ptp_clock_adjtime() -> ptp_vclock_in_use(), producing a false-positive circular
locking dependency warning.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=248e349c4863d228c998

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+248e349c4863d228c998@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 8db547d3ecd3 ("posix-clock: Initialize cdev state before publishing")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L      
------------------------------------------------------
syz.3.2197/16708 is trying to acquire lock:
ffff88802d19c8b0 (&ptp->n_vclocks_mux){+.+.}-{4:4}, at: ptp_vclock_in_use drivers/ptp/ptp_private.h:123 [inline]
ffff88802d19c8b0 (&ptp->n_vclocks_mux){+.+.}-{4:4}, at: ptp_clock_freerun drivers/ptp/ptp_private.h:140 [inline]
ffff88802d19c8b0 (&ptp->n_vclocks_mux){+.+.}-{4:4}, at: ptp_clock_adjtime+0x12b/0x9d0 drivers/ptp/ptp_clock.c:130

but task is already holding lock:
ffff88802d19c128 (&clk->rwsem){++++}-{4:4}, at: get_posix_clock kernel/time/posix-clock.c:25 [inline]
ffff88802d19c128 (&clk->rwsem){++++}-{4:4}, at: get_clock_desc kernel/time/posix-clock.c:213 [inline]
ffff88802d19c128 (&clk->rwsem){++++}-{4:4}, at: pc_clock_adjtime+0xdf/0x270 kernel/time/posix-clock.c:233

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #1 (&clk->rwsem){++++}-{4:4}:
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

-> #0 (&ptp->n_vclocks_mux){+.+.}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5284
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5941
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       ptp_vclock_in_use drivers/ptp/ptp_private.h:123 [inline]
       ptp_clock_freerun drivers/ptp/ptp_private.h:140 [inline]
       ptp_clock_adjtime+0x12b/0x9d0 drivers/ptp/ptp_clock.c:130
       pc_clock_adjtime+0x1db/0x270 kernel/time/posix-clock.c:243
       do_clock_adjtime kernel/time/posix-timers.c:1182 [inline]
       __do_sys_clock_adjtime kernel/time/posix-timers.c:1194 [inline]
       __se_sys_clock_adjtime kernel/time/posix-timers.c:1185 [inline]
       __x64_sys_clock_adjtime+0x252/0x340 kernel/time/posix-timers.c:1185
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(&clk->rwsem);
                               lock(&ptp->n_vclocks_mux);
                               lock(&clk->rwsem);
  lock(&ptp->n_vclocks_mux);

 *** DEADLOCK ***

locks held by syz.3.2197/16708: 1, on CPU#1:
 #0: ffff88802d19c128 (&clk->rwsem){++++}-{4:4}, at: get_posix_clock kernel/time/posix-clock.c:25 [inline]
 #0: ffff88802d19c128 (&clk->rwsem){++++}-{4:4}, at: get_clock_desc kernel/time/posix-clock.c:213 [inline]
 #0: ffff88802d19c128 (&clk->rwsem){++++}-{4:4}, at: pc_clock_adjtime+0xdf/0x270 kernel/time/posix-clock.c:233

stack backtrace:
CPU: 1 UID: 0 PID: 16708 Comm: syz.3.2197 Tainted: G             L       syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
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
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
 ptp_vclock_in_use drivers/ptp/ptp_private.h:123 [inline]
 ptp_clock_freerun drivers/ptp/ptp_private.h:140 [inline]
 ptp_clock_adjtime+0x12b/0x9d0 drivers/ptp/ptp_clock.c:130
 pc_clock_adjtime+0x1db/0x270 kernel/time/posix-clock.c:243
 do_clock_adjtime kernel/time/posix-timers.c:1182 [inline]
 __do_sys_clock_adjtime kernel/time/posix-timers.c:1194 [inline]
 __se_sys_clock_adjtime kernel/time/posix-timers.c:1185 [inline]
 __x64_sys_clock_adjtime+0x252/0x340 kernel/time/posix-timers.c:1185
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f46579a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f4658839028 EFLAGS: 00000246 ORIG_RAX: 0000000000000131
RAX: ffffffffffffffda RBX: 00007f4657c35fa0 RCX: 00007f46579a9c99
RDX: 0000000000000000 RSI: 0000200000000340 RDI: 00000000ffffffd3
RBP: 00007f4657a3b18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f4657c36038 R14: 00007f4657c35fa0 R15: 00007fffe5728ab8
 </TASK>
ptp: physical clock is free running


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
