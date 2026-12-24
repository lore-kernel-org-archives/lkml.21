Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110054;
	b=RMzIQI/kQmzTJ7aQQN/BD1bwrflmliZ6gcrtpR7iimhZ/O7XHwSAGFDhrvCQaZM3BnAf
	 YfOSzTAT8cHSKd6pq/HzUNuXqg+krM1frvz6+t+ja0Vrj7VV4vYRaud27QbjTSzabfNWH
	 kNqWChKJi967P8C17mwTMj6wH8ATfmkWCqI8qTapMCAqSW2K1U+bYONEei9c1NOlD6et0
	 pdvzMXSZkDWuO5IS5hMVHOVXii9D+2807RBDRRZTpimOewPakpp5of2z8aHFHgRFCxUO0
	 Y57mOUGLwZTpX4Q6s5VSJx6BgkvgaRMd/38DHxq5vfw4P5ShQEk3nC0WDetJlqZ2HkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110054;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=elIEB4YPJbePKakepEMEgEdsY7pcjEYa8Sda70HR0bQ=;
	b=nf4ig8Vbc2ysuYumrDlHJQprWPcHErM74f4+P9uQq/FmiK91Tret28Tz4Df8cbssAbX8
	 2lVjG7uUy9LCOLJdZvirk8NLMk3xws86LKlSedbcJ7DPfUwvXk7ATx2jxnfc3HPcHKT3C
	 j/AMkzCXGPd5yk1TUf6vqUAaLUwCORg6+aXaR3NC13wh2TIebV53nqlpu7j7ZHYLSKTXP
	 SmoofYGQ8YsBpS+YUDhseqYTfquYoZjRz+hxn0730uccbv4KREnxFu6NQrMS7fHTpBRiy
	 RSAcfogjdJBsG33taH4QZy6DSDIdNGF/cu+KxbVKeQNdvvnm5K/ftCOQJnzkUa9rTGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1D7606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-588370d9f6aso833357b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:00:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110052; x=1798714852;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elIEB4YPJbePKakepEMEgEdsY7pcjEYa8Sda70HR0bQ=;
        b=SRNBeXW+23inbbL/pJsxT816hEIMu5I2LC2Di9sfZTYt7sdYQPXpbAeDmkbvEDtAYq
         6D3k9/KgZREc3CUm4QxuF++c1VYc7MWFknxlZWk/+rnIwo15bCpsAf6G80sjsgOVmacu
         4zd2tbNt5ArdoESHrW/q2QVie1qzlokz3vdN0kVUd76/mklAXYgR99WUtWWZGvBUaj83
         m8Jm9lpDe+iG0do921DRmsVq9QxbcDxvkGmoTOm3wbeIa/KZJhzYxzC5sCevBNoo51eL
         OLXVGV7E6XEEW7IuP1G3qOokdjl4XZCvrIrw09XS2LHhgM89jtgLFGLrtQcIN9aTZiZ2
         L/ZA==
X-Gm-Message-State: AB4q+uHucizfw6Im9pbEHkJmrmHLg1xtbYcd9+WiEUreEXNbQFRo7Cgw
	TBiYtjj8HVg60SCHtYyJAvZPYZR5B4rrE3fvgWBqyOtk7aq4JLka0teIY/CAKGCPnqS5iKjgM5C
	WY7chAB+x1+PLuErtxBrGe6szP8nauztPgO+b3XWUf3uRrZubJDXJUn9UG73BYQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f5f:b0:583:61d6:cf30 with SMTP id
 5614622812f47-589a2d3c4c1mr6384337b6e.33.1798110052504; Thu, 24 Dec 2026
 03:00:52 -0800 (PST)
Date: Thu, 24 Dec 2026 03:00:52 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2cfb64.2b5b5d80.356c7.0a26.GAE@google.com>
Subject: [syzbot] [trace?] WARNING in ring_buffer_map_get_reader (4)
From: syzbot <syzbot+96134c41d697333989c7@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	mathieu.desnoyers@efficios.com, mhiramat@kernel.org, rostedt@goodmis.org, 
	syzkaller-bugs@googlegroups.com, vdonnefort@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c912c0c963de Merge tag 'for-linus' of git://git.kernel.org..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=114248ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=bea75b31ac37a3ca
dashboard link: https://syzkaller.appspot.com/bug?extid=96134c41d697333989c7
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/32a45a7c1e2b/disk-c912c0c9.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/88b87fd5e6d2/vmlinux-c912c0c9.xz
kernel image: https://storage.googleapis.com/syzbot-assets/9a03b6d8b8db/bzImage-c912c0c9.xz

The issue was bisected by AI to:

commit fe832be05a8eee5f1488cbcc2c562dd82d079fd6
Author: Steven Rostedt (Google) <rostedt@goodmis.org>
Date:   Tue Mar 12 21:54:05 2024 +0000

    ring-buffer: Have mmapped ring buffer keep track of missed events

reasoning:      https://syzkaller.appspot.com/ai_job?id=7d364992-ddb3-4042-b7c4-891a6b8cb435

AI-generated root cause summary:
In kernel/trace/ring_buffer.c, ring_buffer_map_get_reader() warns via WARN_ONCE
when cpu_buffer->lost_events is non-zero and cpu_buffer->reader_page equals both
cpu_buffer->commit_page and cpu_buffer->tail_page, assuming a writer cannot drop
events while tail_page is on the reader page. In a minimum-size 2-page overwrite
ring buffer (RING_BUFFER_MIN_NR_PAGES == 2) with pages P0 (tail_page ==
commit_page) and P1 (head_page), when the writer calls rb_move_tail() ->
rb_handle_head_page(cpu_buffer, P0, P1), it increments cpu_buffer->overrun for
the dropped events on P1 and advances RB_PAGE_HEAD to P1->next, which is P0,
releasing readers via rb_head_page_set_head() before rb_tail_page_update()
advances cpu_buffer->tail_page to P1. A concurrent reader on another CPU calling
ring_buffer_map_get_reader() -> __rb_get_reader_page() can then find P0 as
head_page, observe the incremented overrun count, swap P0 out as reader_page
with cpu_buffer->lost_events set to the overrun delta, and return P0 while
commit_page and tail_page are still P0, tripping the WARN_ONCE. (A secondary
path can also preserve a non-zero cpu_buffer->lost_events across iterations of
__rb_get_reader_page()'s `again:` loop if an earlier swap lands on an empty page
with rb_page_size() == 0 before swapping in commit_page == tail_page.)

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=96134c41d697333989c7

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+96134c41d697333989c7@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: fe832be05a8e ("ring-buffer: Have mmapped ring buffer keep track of missed events")

------------[ cut here ]------------
Reader on commit with 6290 missed events
WARNING: kernel/trace/ring_buffer.c:8094 at ring_buffer_map_get_reader+0x722/0x990 kernel/trace/ring_buffer.c:8092, CPU#1: syz.3.7545/27987
Modules linked in:
CPU: 1 UID: 0 PID: 27987 Comm: syz.3.7545 Tainted: G             L      syzkaller #0 PREEMPT_{RT,(full)} 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:ring_buffer_map_get_reader+0x72a/0x990 kernel/trace/ring_buffer.c:8092
Code: ff 4c 8b 74 24 58 48 8b 5c 24 28 4d 89 e5 4d 89 fc e9 eb fb ff ff e8 d5 26 fc ff 48 8d 3d 4e 14 2d 0f 48 8b b4 24 e0 00 00 00 <67> 48 0f b9 3a e9 1e ff ff ff 89 d9 80 e1 07 80 c1 03 38 c1 0f 8c
RSP: 0018:ffffc90006637d20 EFLAGS: 00010087
RAX: ffffffff81cd0fdb RBX: 0000000000001892 RCX: 0000000000080000
RDX: ffffc9001882b000 RSI: 0000000000001892 RDI: ffffffff90fa2430
RBP: ffffc90006637e70 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed100bdb3043 R12: ffff88805ed98200
R13: dffffc0000000000 R14: ffff88813fe920e8 R15: ffff88805ed98200
FS:  00007fe243f266c0(0000) GS:ffff8881245c9000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000200000001000 CR3: 000000006b2dc000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 tracing_buffers_ioctl+0x330/0x510 kernel/trace/trace.c:7444
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xff/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fe245cd9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fe243f26028 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007fe245f65fa0 RCX: 00007fe245cd9c99
RDX: 0000000000000000 RSI: 0000000000005220 RDI: 0000000000000004
RBP: 00007fe245d6d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fe245f66038 R14: 00007fe245f65fa0 R15: 00007ffc0b86fbd8
 </TASK>
----------------
Code disassembly (best guess):
   0:	ff 4c 8b 74          	decl   0x74(%rbx,%rcx,4)
   4:	24 58                	and    $0x58,%al
   6:	48 8b 5c 24 28       	mov    0x28(%rsp),%rbx
   b:	4d 89 e5             	mov    %r12,%r13
   e:	4d 89 fc             	mov    %r15,%r12
  11:	e9 eb fb ff ff       	jmp    0xfffffc01
  16:	e8 d5 26 fc ff       	call   0xfffc26f0
  1b:	48 8d 3d 4e 14 2d 0f 	lea    0xf2d144e(%rip),%rdi        # 0xf2d1470
  22:	48 8b b4 24 e0 00 00 	mov    0xe0(%rsp),%rsi
  29:	00
* 2a:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
  2f:	e9 1e ff ff ff       	jmp    0xffffff52
  34:	89 d9                	mov    %ebx,%ecx
  36:	80 e1 07             	and    $0x7,%cl
  39:	80 c1 03             	add    $0x3,%cl
  3c:	38 c1                	cmp    %al,%cl
  3e:	0f                   	.byte 0xf
  3f:	8c                   	.byte 0x8c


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
