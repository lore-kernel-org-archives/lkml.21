Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228379;
	b=ekKc51MMd9YAnZQTWlXfA11EEKqEU5iOjkzbuSJI0mbbAYD21UgQAzC3ZfTQbYkcPzZb
	 AK4ZzDspJgczFwXOyR1yqpnbq25IO+NMZAWxAMbd+YDV6LVYQFa5yb7u4zQNLvCj2zH+6
	 CpYEEZEYJsg5CRw7KUkAbyTNc02LjcPJrjcNtefVcPbd4WnCfDgDgyuSdCl5QCbCEY/+V
	 Tue2/5D57z3sAJYSrnbMKyp9Tn5nhkWTC3CgZ7X3fDJwXIS38tLZdbE7JFcgjPGSmB58R
	 fO9eGpWvTSkgeIaLXuG22/XvqdH0br2dx6LJwG5u1YrLCXWE2sxhCzTUx5eO1c/j0dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228379;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=ry2xZ5m+/JsfllJ/I8CwUBhpcJc5885wmsYdaUVjELE=;
	b=rO+u2Z9pgMP6HRhqzY6DDb8rEzROahVJwa15oQu+/BUxOnptvmT8KtrmdttrOAj1XuBk
	 g3lLbRd24pA5tdwWR4PeNX4VItj6ZlzAHCR1C+XcJpoh+G9Af+M0jP1ob5nlQoocCsNM3
	 Ng4C8T1y0SX91s0yAhYySeJCtAByUKzVwdX4bplf3RzUnNPv5pjSy0rtOEgzLZsqXPffV
	 5zK8xUfO0iNR6X8NUfJ0ylavC7VqKnQSt6rzCZ3s7Ij7keiYd/5eQSu1ZVx3/cjlbbgce
	 y20itulRCKKh2mpqPn/JJnkkGEKzMQwYMmlGg5vJvvLQ4kMdCu7ARhU/Yj0GAzYtc2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4D7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-867728e4e62so99034a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:52:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228378; x=1798833178;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ry2xZ5m+/JsfllJ/I8CwUBhpcJc5885wmsYdaUVjELE=;
        b=W1FmXzkcZzJj5Ym061gPSi9NWwBt/OWDIftyURvdN/ztSxefdRCAq4Xp1hylCaSo8h
         ZCLgTXwsKiRLEnYqRftkp3TzmJ+JejuM/HZbsu7vRV6Bv+BxmztgCkTUalj4ecdWtYpM
         xgwcTPAmKSk182d1l4m8z/v0RLsqWVO+W5UygCsW4w6GzvgR8eFDs38hr6SGvTSx9i5r
         0ZO7J8j5ICkTIDzEyIeqrpa34axshXLGLDHJpLSm1+QdqX+pljWUNrXw/KD8XdM5bMBO
         RQEw+NCTe3UtjLevbqylKrHJi/1XJgCLsLqp9r7u5fhyO3Qe85g0L2JOn1zKQUw5OMJv
         3alQ==
X-Forwarded-Encrypted: i=1; AL+hErHBMaHKwnLsTzaFaM79TVbZTX1QTtMNzu9Lp07ySefZ9a/zUg4l7IDeowoMDPDGVW4sbIGiqvYx5Dd/oeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmiFJyIQ6GLR1dP0dHH8DlyMVwRjoj4RY37TeEkpP6Z9OrG+oZ
	MWQpDMy6NZwVa7ebQ0plTASs5f5s49T6U9T34ykcMEm10Djecm79zFBoBCNr9/lqf+K8vfzzOpS
	tgXGYjJXb5fsjbm1qau/KVINviQC2Tm1wYi/6NzTcR/tOhdhN9Y3xYIhKIMc=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2205:b0:55b:f88d:919f with SMTP id
 5614622812f47-5899ebccc15mr11360068b6e.53.1798228378487; Fri, 25 Dec 2026
 11:52:58 -0800 (PST)
Date: Fri, 25 Dec 2026 11:52:58 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2ec99a.c821cf8b.1dec71.000e.GAE@google.com>
Subject: [syzbot] [kernel?] WARNING: still has locks held in blk_mq_freeze_queue_nomemsave
From: syzbot <syzbot+9a6994606d76e1569397@syzkaller.appspotmail.com>
To: axboe@kernel.dk, linux-kernel@vger.kernel.org, luto@kernel.org, 
	ming.lei@redhat.com, peterz@infradead.org, syzkaller-bugs@googlegroups.com, 
	tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=117d5fbb580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=39b9a3d735fff91e
dashboard link: https://syzkaller.appspot.com/bug?extid=9a6994606d76e1569397
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/655f8fadb00f/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/9aaff829c3ce/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/4bdb03bee563/bzImage-a79543c1.xz

The issue was bisected by AI to:

commit f6661b1d0525f3764596a1b65eeed9e75aecafa7
Author: Ming Lei <ming.lei@redhat.com>
Date:   Wed Nov 27 13:51:30 2024 +0000

    block: track queue dying state automatically for modeling queue freeze lockdep

reasoning:      https://syzkaller.appspot.com/ai_job?id=a09b9e82-7fa2-444c-a5e5-e6f60f4d2f6e

AI-generated root cause summary:
In blk_mq_unfreeze_queue_nomemrestore(), __blk_mq_unfreeze_queue() drops
q->mq_freeze_depth to 0, clears q->mq_freeze_owner, and releases
q->mq_freeze_lock before blk_unfreeze_release_lock() is called. If a concurrent
operation (such as blk_mark_disk_dead() during DM_DEV_REMOVE) initiates a new
freeze via __blk_freeze_queue_start() in this window, blk_freeze_set_owner()
runs under q->mq_freeze_lock and overwrites q->mq_freeze_queue_dying to true.
When the unfreezing thread subsequently executes blk_unfreeze_release_lock(), it
checks q->mq_freeze_queue_dying outside the lock, finds it set to true, and
skips rwsem_release(&q->q_lockdep_map, _RET_IP_), leaving q->q_lockdep_map held
on the task and triggering a lockdep warning at process exit.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=9a6994606d76e1569397

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+9a6994606d76e1569397@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: f6661b1d0525 ("block: track queue dying state automatically for modeling queue freeze lockdep")

====================================
WARNING: syz.5.4015/20364 still has locks held!
syzkaller #0 Not tainted
------------------------------------
locks held by syz.5.4015/20364: 1, on CPU#1:
 #0: ffff888029b8ddb8 (&q->q_usage_counter(queue)#52){+.+.}-{0:0}, at: blk_mq_freeze_queue_nomemsave+0x15/0x20 block/blk-mq.c:206

stack backtrace:
CPU: 1 UID: 0 PID: 20364 Comm: syz.5.4015 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_held_locks_bug kernel/locking/lockdep.c:6847 [inline]
 debug_check_no_locks_held+0x90/0xa0 kernel/locking/lockdep.c:6855
 do_exit+0x16a4/0x2ae0 kernel/exit.c:1010
 do_group_exit+0xd5/0x2a0 kernel/exit.c:1131
 get_signal+0x20fa/0x2220 kernel/signal.c:3093
 arch_do_signal_or_restart+0x91/0x7e0 arch/x86/kernel/signal.c:337
 __exit_to_user_mode_loop kernel/entry/common.c:66 [inline]
 exit_to_user_mode_loop+0x139/0x710 kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [inline]
 syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
 do_syscall_64+0x661/0x7b0 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f41ab1a9c99
Code: Unable to access opcode bytes at 0x7f41ab1a9c6f.
RSP: 002b:00007f41abf96028 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: fffffffffffffffa RBX: 00007f41ab436190 RCX: 00007f41ab1a9c99
RDX: 0000200000001a80 RSI: 00000000c138fd09 RDI: 0000000000000007
RBP: 00007f41ab23e253 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f41ab436228 R14: 00007f41ab436190 R15: 00007ffc56a57278
 </TASK>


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
