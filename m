Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076355;
	b=0H5ib0xAJWaWrkL2pZpvR3VMBqAehPa67vDttxFgYQ60jEYVhpMCzkb9YPee1RTIn7Md
	 W5QrjxOeDFcqMzPTaCIZDF7mzGc5Ir2CPNorGQgSAzXfihShhGF5UKeymI1bkojCeaEHs
	 DqZcHmoQMXx8iMMlxOdisMUoHIcb7jaPLlul46J5rVoQEQBjXOdoeGIaZuTJdVnf//Rum
	 eP4LwQ0sP8KXvmxaeuMN8w5Rs8KL4DlCqh3g9iOMTh14ggpOaa68Fwr8bUOA9eo/w1sQ2
	 qTlpD/Muh29//y4c8RJHViBECH62TjMbTCzff2JJNJnjRcxomgvkJ3ezUZO0xTmrxiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076355;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=pKbSITY15I2wEy5QTucs2IcSm7L6Utl9Hza7mlbT+I8=;
	b=Oi7n3wzrxuncZrDK3fa4U4T6P2YFzPpQ6GP41ziAIaatFasis4Uqrrjv81+3Hg9XtL9o
	 P1DpAELf04iq2/9qDDE/Hy5Apvxc0jtwvxr9+42TEtaCexVcyVKES9S7OMS6/Orq2Q6JL
	 e1sPNEBhX6U/YOZkEIzYaRR2/+l2CLQl3jx1m7bqthdWhRASs7IrY/FhajVvBzPCcu23T
	 HXND6xB2pGL3yrv/PdSko8+kzYuO1nHsyHcgfxtiltUnhp5oGZD3dVFBQKmSW5V3821ES
	 dPxRSp2yS12RhZF9jXgZ26afdna0735/DcDfGXVUuVzLZ1Mw1aImre/9W+JR2xMNccQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903BE606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-849c2965b9eso532695a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:52:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076354; x=1797681154;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pKbSITY15I2wEy5QTucs2IcSm7L6Utl9Hza7mlbT+I8=;
        b=QZgzcefdoNUkGxP0UVFCh5UF0zIxgM06yYMC1POgDEc2COM4bVjHIa7R6swQQVUSzI
         wopV+c0kaeNCIDnWttet/M+y774l21YVqIPXcFn3RR26cddBj3dN8EkwillmG2ud2tg5
         cvUXcpIuEb008lPFjikY0r4jpzP1BxE+tLczgYxyjrM2wvc++dcoyzl6YPv1ouyJvby4
         ZpXzD4i2n2Rs0wbDX/tBvPo9ceDk3qGW1iIWMeYrkeqagZQ0pajgo6F+ivSzFOS6QmGw
         WxF/+O62toybNelIrei7/9Vs2/LqKDe+CQJe4XYgpJgPOfmfdxo6NS25qCS4Ke8MPsAT
         wBhQ==
X-Forwarded-Encrypted: i=1; AL+hErGtUjQATr0VGGBQLEqzw0k1aI0Z5Xm7oIYva5RRiZe+LAzm5hXkPzk/W9RBWd5yLd5a6953Ch3GtOsPqcs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AqIKHkNfINQ4fWt43jzxD6mjxTVkRivRc5s3bXiNwwkPn9XdA
	jJzPjYxlunKX/PMx2m5RUPQ+amu6pXGS4Ur6NrcirJ/Jc9VWS3VCEhZ9Eb4W3uDKDQAxQMRw3VI
	K+rUnAHQkgTYiEkiWyb6LgBOTz5kzlxk3XEVxY4J54gny4HalXOi0uHOuf24=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:4d0b:b0:71c:5dc6:e36d with SMTP id
 006d021491bc7-71c6250176fmr641940eaf.86.1797076354553; Sat, 12 Dec 2026
 03:52:34 -0800 (PST)
Date: Sat, 12 Dec 2026 03:52:34 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1d3582.52e61036.2cb50a.0012.GAE@google.com>
Subject: [syzbot] [x25?] inconsistent lock state in __serial8250_console_fifo_write
From: syzbot <syzbot+6f96d78f2147721f0005@syzkaller.appspotmail.com>
To: davem@davemloft.net, duoming@zju.edu.cn, edumazet@kernel.org, 
	horms@kernel.org, kuba@kernel.org, linma@zju.edu.cn, 
	linux-kernel@vger.kernel.org, linux-x25@vger.kernel.org, ms@dev.tdt.de, 
	netdev@vger.kernel.org, pabeni@redhat.com, syzkaller-bugs@googlegroups.com, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    d61ae230f2f0 netdevsim: fix the inverted queue count check..
git tree:       net-next
console output: https://syzkaller.appspot.com/x/log.txt?x=162546cd580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e9d235254b80f741
dashboard link: https://syzkaller.appspot.com/bug?extid=6f96d78f2147721f0005
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/eb06c9814b3c/disk-d61ae230.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/40a1c126170e/vmlinux-d61ae230.xz
kernel image: https://storage.googleapis.com/syzbot-assets/b3da3dfa3724/bzImage-d61ae230.xz

The issue was bisected by AI to:

commit 7781607938c8371d4c2b243527430241c62e39c2
Author: Duoming Zhou <duoming@zju.edu.cn>
Date:   Sat Mar 26 10:43:46 2022 +0000

    net/x25: Fix null-ptr-deref caused by x25_disconnect

reasoning:      https://syzkaller.appspot.com/ai_job?id=c671e51e-8c23-4fcf-8db6-e2aeee82befd

AI-generated root cause summary:
x25_kill_by_neigh() in net/x25/af_x25.c acquires the sleeping socket lock via
lock_sock(s) and release_sock(s), even though it is invoked from softirq
(bottom-half) context during network packet reception. Specifically,
lapbeth_napi_poll() -> netif_receive_skb_core() -> x25_lapb_receive_frame()
calls x25_link_terminated() or x25_receive_data() -> x25_link_control() in
net/x25/x25_link.c, both of which call x25_kill_by_neigh(). Because lock_sock()
has mutex semantics (acquiring sk->sk_lock.dep_map with softirqs enabled in
process context such as x25_bind(), and calling __lock_sock() -> schedule() if
sk->sk_lock.owned is set), calling it in softirq context violates locking rules
and triggers lockdep's inconsistent lock state warning ({SOFTIRQ-ON-W} ->
{IN-SOFTIRQ-W}).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=6f96d78f2147721f0005

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+6f96d78f2147721f0005@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 7781607938c8 ("net/x25: Fix null-ptr-deref caused by x25_disconnect")

================================
WARNING: inconsistent lock state
syzkaller #0 Not tainted
--------------------------------
inconsistent {SOFTIRQ-ON-W} -> {IN-SOFTIRQ-W} usage.
ksoftirqd/0/16 [HC0[0]:SC1[1]:HE1:SE0] takes:
ffff88807b90a260 (sk_lock-AF_X25){+.?.}-{0:0}, at: lock_sock include/net/sock.h:1743 [inline]
ffff88807b90a260 (sk_lock-AF_X25){+.?.}-{0:0}, at: x25_kill_by_neigh+0x10d/0x250 net/x25/af_x25.c:1776
{SOFTIRQ-ON-W} state was registered at:
  lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
  lock_sock_nested+0x41/0x100 net/core/sock.c:3925
  lock_sock include/net/sock.h:1743 [inline]
  x25_bind+0x209/0x450 net/x25/af_x25.c:692
  __sys_bind_socket net/socket.c:1947 [inline]
  __sys_bind+0x2e3/0x410 net/socket.c:1978
  __do_sys_bind net/socket.c:1983 [inline]
  __se_sys_bind net/socket.c:1981 [inline]
  __x64_sys_bind+0x7a/0x90 net/socket.c:1981
  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
  do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
irq event stamp: 8907644
hardirqs last  enabled at (8907644): [<ffffffff818980d6>] __local_bh_enable_ip+0xd6/0x140 kernel/softirq.c:478
hardirqs last disabled at (8907643): [<ffffffff81898072>] __local_bh_enable_ip+0x72/0x140 kernel/softirq.c:455
softirqs last  enabled at (8907578): [<ffffffff8189ae16>] run_ksoftirqd+0x36/0x60 kernel/softirq.c:1133
softirqs last disabled at (8907583): [<ffffffff8189ae16>] run_ksoftirqd+0x36/0x60 kernel/softirq.c:1133

other info that might help us debug this:
 Possible unsafe locking scenario:

       CPU0
       ----
  lock(sk_lock-AF_X25);
  <Interrupt>
    lock(sk_lock-AF_X25);
NMI backtrace for cpu 0
CPU: 0 UID: 0 PID: 16 Comm: ksoftirqd/0 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
RIP: 0010:io_serial_out+0x7c/0xc0 drivers/tty/serial/8250/8250_port.c:432
Code: 4e 41 fc 44 89 f9 d3 e5 49 83 c6 40 4c 89 f0 48 c1 e8 03 42 80 3c 20 00 74 08 4c 89 f7 e8 fc 9a b9 fc 41 03 2e 89 d8 89 ea ee <5b> 41 5c 41 5e 41 5f 5d c3 cc cc cc cc cc 44 89 f9 80 e1 07 38 c1
RSP: 0018:ffffc90000156ee0 EFLAGS: 00000002
RAX: 0000000000000049 RBX: 0000000000000049 RCX: 0000000000000000
RDX: 00000000000003f8 RSI: 0000000000000100 RDI: 0000000000000020
RBP: 00000000000003f8 R08: 0000000000000100 R09: 0000000000000004
R10: dffffc0000000000 R11: ffffffff858801a0 R12: dffffc0000000000
R13: 0000000000000049 R14: ffffffff9c22bf40 R15: 0000000000000000
FS:  0000000000000000(0000) GS:ffff8881233e3000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fe2159656c8 CR3: 0000000044722000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 serial_port_out include/linux/serial_core.h:817 [inline]
 serial8250_console_putchar drivers/tty/serial/8250/8250_port.c:3311 [inline]
 __serial8250_console_fifo_write+0x1e6/0x3e0 drivers/tty/serial/8250/8250_port.c:3383
 serial8250_console_fifo_write drivers/tty/serial/8250/8250_port.c:3402 [inline]
 __serial8250_console_write drivers/tty/serial/8250/8250_port.c:3456 [inline]
 serial8250_console_write+0xa7e/0x1200 drivers/tty/serial/8250/8250_port.c:3520
 nbcon_emit_next_record+0xef5/0x1a90 kernel/printk/nbcon.c:-1
 __nbcon_atomic_flush_pending_con+0x1d2/0x370 kernel/printk/nbcon.c:1592
 nbcon_atomic_flush_pending_con kernel/printk/nbcon.c:1626 [inline]
 __nbcon_atomic_flush_pending+0x37f/0x440 kernel/printk/nbcon.c:1675
 vprintk_emit+0x1a6/0x5f0 kernel/printk/printk.c:2458
 _printk+0xdd/0x130 kernel/printk/printk.c:2504
 print_usage_bug_scenario kernel/locking/lockdep.c:4046 [inline]
 print_usage_bug+0x267/0x2e0 kernel/locking/lockdep.c:4081
 valid_state+0xbe/0xf0 kernel/locking/lockdep.c:4100
 mark_lock_irq+0x36/0x380 kernel/locking/lockdep.c:4311
 mark_lock+0x117/0x190 kernel/locking/lockdep.c:4797
 mark_usage kernel/locking/lockdep.c:-1 [inline]
 __lock_acquire+0x71e/0x2de0 kernel/locking/lockdep.c:5242
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
 lock_sock_nested+0x41/0x100 net/core/sock.c:3925
 lock_sock include/net/sock.h:1743 [inline]
 x25_kill_by_neigh+0x10d/0x250 net/x25/af_x25.c:1776
 x25_lapb_receive_frame+0x1a1/0xf80 net/x25/x25_dev.c:138
 __netif_receive_skb_one_core net/core/dev.c:6501 [inline]
 netif_receive_skb_core+0x2a6/0x2b0 net/core/dev.c:6526
 lapbeth_napi_poll+0x42/0x90 drivers/net/wan/lapbether.c:100
 __napi_poll+0xaa/0x330 net/core/dev.c:8066
 napi_poll net/core/dev.c:8129 [inline]
 net_rx_action+0x61d/0xf50 net/core/dev.c:8286
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 run_ksoftirqd+0x36/0x60 kernel/softirq.c:1133
 smpboot_thread_fn+0x5f8/0xb30 kernel/smpboot.c:162
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
----------------
Code disassembly (best guess):
   0:	4e                   	rex.WRX
   1:	41 fc                	rex.B cld
   3:	44 89 f9             	mov    %r15d,%ecx
   6:	d3 e5                	shl    %cl,%ebp
   8:	49 83 c6 40          	add    $0x40,%r14
   c:	4c 89 f0             	mov    %r14,%rax
   f:	48 c1 e8 03          	shr    $0x3,%rax
  13:	42 80 3c 20 00       	cmpb   $0x0,(%rax,%r12,1)
  18:	74 08                	je     0x22
  1a:	4c 89 f7             	mov    %r14,%rdi
  1d:	e8 fc 9a b9 fc       	call   0xfcb99b1e
  22:	41 03 2e             	add    (%r14),%ebp
  25:	89 d8                	mov    %ebx,%eax
  27:	89 ea                	mov    %ebp,%edx
  29:	ee                   	out    %al,(%dx)
* 2a:	5b                   	pop    %rbx <-- trapping instruction
  2b:	41 5c                	pop    %r12
  2d:	41 5e                	pop    %r14
  2f:	41 5f                	pop    %r15
  31:	5d                   	pop    %rbp
  32:	c3                   	ret
  33:	cc                   	int3
  34:	cc                   	int3
  35:	cc                   	int3
  36:	cc                   	int3
  37:	cc                   	int3
  38:	44 89 f9             	mov    %r15d,%ecx
  3b:	80 e1 07             	and    $0x7,%cl
  3e:	38 c1                	cmp    %al,%cl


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
