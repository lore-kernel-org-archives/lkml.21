Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560423;
	b=lSbDYtu8hetdXC8Xgt4XfPJ4tPUldTGFadvV93WRiQFw9mZ57GUqGgNnGx52vCdxpION
	 NGHG/O4mEikg8S4AxBvw2zYr+A1duaYPJOS2iyZ7Pr1w61NJ86jQWshjp99Dn/YX0SpsC
	 ZmhDiJDDPjxbo08UBVb262AIuu8p9a/mn0RNuzjpWaS3M9I5+CExZXzeDjGSNpNNyP5DT
	 0SurdWAQ+Tmyq22kzOn4ziNcsPuYkfn4yjFP3fSenpbX0UTT5KtrpHlEL159pI0SJcfWg
	 bOtyjEE+9aZsAzCa9iTvsuFj7QWKjCFaevY0+e7zn2DXiyj9baYUESnrFOOFw3l4FfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560423;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=vOZ8x4m0VRLUTn3M3BBi2W9sJvWGUVcH/JkLwHiD15o=;
	b=ANNvRfcoaRByPk6ji92oC/En5CEtl06/QPhxp9aJjuk2A/+1gHYKZ3la1lU6LENe0LFb
	 rZAr1UIOF2RL3qlgbExKuiPqj9fm3vi2rVhkz0UCqPVazZqbWXUe9+NiHNKHmmV6KMpmU
	 Cz5D0Wze8tmT082M5Btl9B+O5oYxrpRQSNWtX23rXIJ6sGAlcZqnBZPfGEJatG8fLdx6c
	 tJSHxAwjtuINYmtHwN3oOW8d6fT3+K7l217XTrbHh830PglqFgfHAF2mRjVA/BrKR3clI
	 vCuFlLI5wp2Rt81vnMqjUNxFbaobJWdaHJEWKUV5L60oOm4ps96wrv4I9LE5BTzA/FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4464E606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4464E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-8651b609064so2464140a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:07:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798560422; x=1799165222;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vOZ8x4m0VRLUTn3M3BBi2W9sJvWGUVcH/JkLwHiD15o=;
        b=rs3/Pi3xmT9F06EvHkuMCyf01Ah4eygu+xw7NB+EqNbwqnh96rn/N/df17WlWYMfiX
         dPLoVo4a9SBD9D31TMHl5MF0tu0+z1cjoNN/j0p+4e3j17/tWsyNxENTHfmgjuqp8fSV
         RjNR72nBb5iKEbhE//LrIBqoP66Uh5q3h0ag7ytOg2AHNkr1kwgFxBr7pqbVzbTjvXam
         J/D1O8nzYpDW0WXdWwFr1hv+DyeQbt99hdfA97P1NAKNcRib2a4CPAZkpfBr8yZEolHd
         z7JIAuM2j/u3GEycEuykbrN4oVSf4U+pp+CN+jDqVhFw6yhPnj91GSFfHenTk9Jk/PQ6
         TeCA==
X-Forwarded-Encrypted: i=1; AL+hErG414EJsWpEDSxGJMFF2j0lFLqoi9ThP7NfCbMq6rC1xPI1AxMMYKMULbX+34IM0yDiFBgS02kgCI1boFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uER4e7uwIR6cMlL8luCdQf52JLsIpgv3qiATG59SIFFnAxQuBeG
	LBECGY+kvZcK0laMDdF7bZcCWrz58kXtP7ARfsIef5Mohl5J2ewkmM6F3NhBSDyRWuAS4t+tYu3
	yQ1ng65lv4/iMi8beWVZhPkGQYa8NYg/ZJy5Xi8kDONH/3dsIX0EaWfllsZo=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3c47:b0:568:1649:9c3a with SMTP id
 5614622812f47-589a376b31bmr19117220b6e.43.1798560422372; Tue, 29 Dec 2026
 08:07:02 -0800 (PST)
Date: Tue, 29 Dec 2026 08:07:02 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b33daa6.4c78ddbf.218105.0021.GAE@google.com>
Subject: [syzbot] [block?] KCSAN: data-race in set_task_ioprio / submit_bio
From: syzbot <syzbot+f431ff03e9be2cc53f70@syzkaller.appspotmail.com>
To: axboe@kernel.dk, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    19ccdec18fd3 Merge tag 'for-v7.5' of git://git.kernel.org/..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=113fb753580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=fdaa7c0cbfc9a101
dashboard link: https://syzkaller.appspot.com/bug?extid=f431ff03e9be2cc53f70
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/265397cc7e40/disk-19ccdec1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/c11595f34ad0/vmlinux-19ccdec1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/7575bfd4d823/bzImage-19ccdec1.xz

AI-generated root cause summary:
KCSAN reports an 8-byte data race on task_struct->io_context between an unlocked
plain read in __get_task_ioprio(current) (include/linux/ioprio.h:59, invoked via
submit_bio -> bio_set_ioprio -> get_current_ioprio) and a plain write in
set_task_ioprio() (block/blk-ioc.c:279, invoked via ioprio_set) under
task_lock(task). Because __get_task_ioprio() does not take task_lock() for
current and neither side uses READ_ONCE()/smp_store_release() (nor does
task_lock() provide release semantics for alloc_io_context() initialization),
the accesses race under the Linux Kernel Memory Model. A second plain-access
race immediately follows on the 2-byte ioc->ioprio field between
include/linux/ioprio.h:69 and block/blk-ioc.c:281.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=f431ff03e9be2cc53f70

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+f431ff03e9be2cc53f70@syzkaller.appspotmail.com

==================================================================
BUG: KCSAN: data-race in set_task_ioprio / submit_bio

read to 0xffff8881028a60d0 of 8 bytes by task 3936 on cpu 1:
 __get_task_ioprio include/linux/ioprio.h:59 [inline]
 get_current_ioprio include/linux/ioprio.h:84 [inline]
 bio_set_ioprio block/blk-core.c:942 [inline]
 submit_bio+0xee/0x2c0 block/blk-core.c:968
 bio_await block/bio.c:1560 [inline]
 submit_bio_wait+0x90/0xd0 block/bio.c:1578
 blkdev_issue_flush+0x52/0x80 block/blk-flush.c:481
 fat_file_fsync+0xde/0x100 fs/fat/file.c:205
 vfs_fsync_range+0x194/0x1c0 fs/sync.c:199
 generic_write_sync include/linux/fs.h:2733 [inline]
 generic_file_write_iter+0x1a3/0x1f0 mm/filemap.c:4573
 iter_file_splice_write+0x6a6/0xa80 fs/splice.c:660
 do_splice_from fs/splice.c:864 [inline]
 direct_splice_actor+0x153/0x270 fs/splice.c:1115
 splice_direct_to_actor+0x2f5/0x680 fs/splice.c:1024
 do_splice_direct_actor fs/splice.c:1158 [inline]
 do_splice_direct+0x119/0x1a0 fs/splice.c:1184
 do_sendfile+0x3a3/0x6e0 fs/read_write.c:1409
 __do_sys_sendfile64 fs/read_write.c:1472 [inline]
 __se_sys_sendfile64 fs/read_write.c:1458 [inline]
 __x64_sys_sendfile64+0x105/0x150 fs/read_write.c:1458
 x64_sys_call+0x1015/0x2550 arch/x86/include/generated/asm/syscalls_64.h:41
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

write to 0xffff8881028a60d0 of 8 bytes by task 3953 on cpu 0:
 set_task_ioprio+0x1c3/0x1d0 block/blk-ioc.c:279
 __do_sys_ioprio_set block/ioprio.c:96 [inline]
 __se_sys_ioprio_set+0x411/0x5c0 block/ioprio.c:65
 __x64_sys_ioprio_set+0x43/0x50 block/ioprio.c:65
 x64_sys_call+0x1d57/0x2550 arch/x86/include/generated/asm/syscalls_64.h:252
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 3953 Comm: syz.0.76 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
==================================================================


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
