Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579134;
	b=nVAvBA+VylH+lZT5uS5qm81Xsk0+mZeAJBaFUJEMxN9525xKTyAoXrzDDps3fqxcJiN+
	 AB7/NEdwqXhRlYHVGtRFsy9Npzt5/NAl+JS25YaOjLmRCG+1OHiFmzpRlHEzKwXghSed3
	 ydutyMPrmQFSDbkFRmk8qPcawktiC2zZdjFBmoUXe52b7zxEsqIAUgR+0AHNZOOaEgt8I
	 lAPJJ6dSKUgDY4RVaBVRAY3UnsNBeEnH5nKbjQfqH0JosAIrxCgetDTXZXAzBRLwcv3+T
	 aKnoD97usknQlar2jf479NFg5k1eGyPtxBhbrG5sOUiBd4ZiBYfw2nVFezlzleNEozw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579134;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=bp1kQG9jatEQNG6/hOQEbeIFlbti8B0/6YA8AZz7+HY=;
	b=SCbCHaBMLplZYIIeUgm9c7Q6ldx2rLUROwjtuPuF/mTmNBrvwshxeL2IG5kX4n2x7Bje
	 Pqn7A3DxW5hZ1P3ILOZ5LGWRUwarF+g5FzcwfA2kegaN4mWj3XCsw3MHaDencHK6UT6PT
	 CHvcAmpp00fpBQRaO/i6BEK4Ls9CJw7xFFaxSPwDdqxzeM8HMACQoHVCDNmMEaB/TwLKZ
	 8KUrtiqlpQbTZag1bJaKkM/9ZKf+xA/XRzIKVX8UVib0pNfV2aEMaYv0Bf+tzPpNKkvhG
	 JaxhjyQaHphgT5mTWVcl7cgiEx5smHaJ7qJDwSUtySyBbAwp5CrF8z9/TF4yN6Haqqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC97C606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC97C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-4f61e12e8e0so455493b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:18:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798579133; x=1799183933;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bp1kQG9jatEQNG6/hOQEbeIFlbti8B0/6YA8AZz7+HY=;
        b=X7vgC1f0PaohKmQmJjjHBZ0Tg+vbp2+P+z9tiWCXi32OuWaWihxZ+IAZEnUhACp+yf
         Pib8K3920AH3ZijWM235Yju5+D3GpMOBOuZGvsof543TidpS2UlJ0R7vJfLtJdhcgtaP
         NOkeVgh6ZiUriYwf0ZBAH36Hu4u0PrzvHTqo/S/1zxK+8yzUyDeelORq5en8l6sOjLcb
         8veBV+WoaDP9YWxOR84vtCdPqgYzhRCvWxzXkcKiYBb+Nf7a40IHnjogs/SbzkpwCF4c
         AKCmO2slSnpj5k517heIb+F7VWS3vVFqC5n1eQC4la/7US8gjGgI0eUOefgET5D6NCZp
         aV0g==
X-Forwarded-Encrypted: i=1; AL+hErHUU/yp3lKhSUChNTzZYWakm2F8ZPJ5Fke1kc+0GeRsCgdnnpGKV5i+AHe0P4B6KoervaBbLX0Mav+s7no=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz0CRf7/BY4z5d0ptUTd1cLRYhOM/t3LA86u8RkuRDoy5mLFoN
	QrLgmWQeqYMlO6zcNmF2IyVqOeHzTPCA+byhlT2IGP3wvQsEKslZZiOd8DjdPOz6rrCmiNHnIxL
	tf5gj5j4XDbdvSzH+3IXqSjOyk9SwNxxqoKAei797F4A4A/nuIZlynsMeHhc=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2203:b0:580:506f:9701 with SMTP id
 5614622812f47-5899e1b400fmr22540924b6e.45.1798579132825; Tue, 29 Dec 2026
 13:18:52 -0800 (PST)
Date: Tue, 29 Dec 2026 13:18:52 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3423bc.00b9346b.be1cf.076b.GAE@google.com>
Subject: [syzbot] [io-uring?] general protection fault in sock_from_file (2)
From: syzbot <syzbot+55a5a97d1dfcca64c9d9@syzkaller.appspotmail.com>
To: axboe@kernel.dk, davem@davemloft.net, edumazet@kernel.org, 
	horms@kernel.org, io-uring@vger.kernel.org, kuba@kernel.org, 
	kuniyu@google.com, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com, syzkaller-bugs@googlegroups.com, willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    7fb701e686ca Add linux-next specific files for 20261229
git tree:       linux-next
console+strace: https://syzkaller.appspot.com/x/log.txt?x=15c298f3580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=63a20815b6d17cb3
dashboard link: https://syzkaller.appspot.com/bug?extid=55a5a97d1dfcca64c9d9
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=16fb2f83580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1319585b580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/d43eb1c3332b/disk-7fb701e6.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/7316fc74252e/vmlinux-7fb701e6.xz
kernel image: https://storage.googleapis.com/syzbot-assets/cad9938f4918/bzImage-7fb701e6.xz

The issue was bisected by AI to:

commit e53149d853859d3c3ca9d0b1a12e1c7a6aa923ab
Author: Jens Axboe <axboe@kernel.dk>
Date:   Tue Dec 22 20:06:10 2026 +0000

    io_uring/net: pass on the wakeup when a polled accept fails

reasoning:      https://syzkaller.appspot.com/ai_job?id=38e90451-01c7-4477-9b91-28c324683fb4

AI-generated root cause summary:
In io_wq_submit_work(), both failure paths call io_req_put_file() before
io_req_task_queue_fail(), which clears req->file to NULL and releases the file
reference before task_work runs io_req_task_cancel() -> io_req_defer_failed().
For a non-fixed IORING_OP_ACCEPT request that has REQ_F_POLLED set (either from
an earlier io_queue_async() poll attempt or from io_arm_poll_handler() inside
io_wq_submit_work(), since io_arm_apoll() sets REQ_F_POLLED even when poll
arming aborts or returns ready), io_req_defer_failed() calls io_accept_fail().
io_accept_fail() only checks REQ_F_POLLED and unconditionally passes req->file
(now NULL) to sock_from_file(), which dereferences file->private_data at offset
0x58 (and file->f_op at 0x48), causing a NULL-pointer dereference.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=55a5a97d1dfcca64c9d9

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+55a5a97d1dfcca64c9d9@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: e53149d85385 ("io_uring/net: pass on the wakeup when a polled accept fails")

Oops: general protection fault, probably for non-canonical address 0xdffffc000000000b: 0000 [#1] SMP KASAN PTI
KASAN: null-ptr-deref in range [0x0000000000000058-0x000000000000005f]
CPU: 1 UID: 0 PID: 5660 Comm: syz-executor288 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:sock_from_file+0x26/0x70 net/socket.c:607
Code: 90 90 90 90 f3 0f 1e fa 41 57 41 56 53 48 89 fb 49 bf 00 00 00 00 00 fc ff df e8 a5 95 c4 f7 48 8d 7b 58 48 89 f8 48 c1 e8 03 <42> 80 3c 38 00 74 05 e8 4e c6 4f f8 4c 8b 73 58 48 83 c3 48 48 89
RSP: 0018:ffffc900036c77a0 EFLAGS: 00010202
RAX: 000000000000000b RBX: 0000000000000000 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000004000 RDI: 0000000000000058
RBP: ffffc900036c7848 R08: 0000000000000000 R09: 0000000000000001
R10: 0000000000000000 R11: 0000000000000001 R12: 1ffff1100f7d9e00
R13: 1ffff920006d8ef8 R14: ffff88807becf000 R15: dffffc0000000000
FS:  000055556de15400(0000) GS:ffff888122d5e000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000558e9f67f000 CR3: 0000000074e2c000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 io_accept_fail+0xf2/0x210 io_uring/net.c:1782
 io_req_defer_failed+0x1fd/0x410 io_uring/io_uring.c:1063
 tctx_task_work_run+0x853/0xd10 io_uring/tw.c:96
 tctx_task_work+0x3f/0x60 io_uring/tw.c:133
 task_work_run+0x1d9/0x260 kernel/task_work.c:233
 __io_run_task_work+0x368/0x4d0 io_uring/tw.c:213
 io_run_task_work io_uring/tw.h:65 [inline]
 __io_cqring_wait+0xec2/0x1820 io_uring/wait.c:293
 __do_sys_io_uring_enter io_uring/io_uring.c:2989 [inline]
 __se_sys_io_uring_enter+0x5a1/0x12c0 io_uring/io_uring.c:2904
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f4673391889
Code: c0 79 93 eb d5 48 8d 7c 1d 00 eb 99 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffe8e73c2f8 EFLAGS: 00000246 ORIG_RAX: 00000000000001aa
RAX: ffffffffffffffda RBX: 0000000000000000 RCX: 00007f4673391889
RDX: 0000000000000001 RSI: 0000000000000001 RDI: 0000000000000004
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000008
R10: 0000000000000001 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000000 R14: 00007f4673424c40 R15: 0000000000000002
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:sock_from_file+0x26/0x70 net/socket.c:607
Code: 90 90 90 90 f3 0f 1e fa 41 57 41 56 53 48 89 fb 49 bf 00 00 00 00 00 fc ff df e8 a5 95 c4 f7 48 8d 7b 58 48 89 f8 48 c1 e8 03 <42> 80 3c 38 00 74 05 e8 4e c6 4f f8 4c 8b 73 58 48 83 c3 48 48 89
RSP: 0018:ffffc900036c77a0 EFLAGS: 00010202
RAX: 000000000000000b RBX: 0000000000000000 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000004000 RDI: 0000000000000058
RBP: ffffc900036c7848 R08: 0000000000000000 R09: 0000000000000001
R10: 0000000000000000 R11: 0000000000000001 R12: 1ffff1100f7d9e00
R13: 1ffff920006d8ef8 R14: ffff88807becf000 R15: dffffc0000000000
FS:  000055556de15400(0000) GS:ffff888122d5e000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000558e9f67f000 CR3: 0000000074e2c000 CR4: 00000000003526f0
----------------
Code disassembly (best guess):
   0:	90                   	nop
   1:	90                   	nop
   2:	90                   	nop
   3:	90                   	nop
   4:	f3 0f 1e fa          	endbr64
   8:	41 57                	push   %r15
   a:	41 56                	push   %r14
   c:	53                   	push   %rbx
   d:	48 89 fb             	mov    %rdi,%rbx
  10:	49 bf 00 00 00 00 00 	movabs $0xdffffc0000000000,%r15
  17:	fc ff df
  1a:	e8 a5 95 c4 f7       	call   0xf7c495c4
  1f:	48 8d 7b 58          	lea    0x58(%rbx),%rdi
  23:	48 89 f8             	mov    %rdi,%rax
  26:	48 c1 e8 03          	shr    $0x3,%rax
* 2a:	42 80 3c 38 00       	cmpb   $0x0,(%rax,%r15,1) <-- trapping instruction
  2f:	74 05                	je     0x36
  31:	e8 4e c6 4f f8       	call   0xf84fc684
  36:	4c 8b 73 58          	mov    0x58(%rbx),%r14
  3a:	48 83 c3 48          	add    $0x48,%rbx
  3e:	48                   	rex.W
  3f:	89                   	.byte 0x89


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
