Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277611;
	b=Eu9yLTukE0qCMvMukdcT2MJoF0i83/JjOSdfDAHBJDHjw5y65PkMOzDnB9gzOv7fjer/
	 E5f6C950YAUmv7LUYrOHi/m+GeV9qY6nG+zIPCDbmc41FWFLba4L7jY/ECscdzghihotG
	 hW3bejzo/NXZXGMZGdO//SkLu+il5/uIFkzb5tTWQU383AE3DoYi2LRPp0bNVYzU6UNuW
	 IR6WNE+Zk8OkGNkESwQLL5bSxDkJBvwVAQcTApXCHQ70/ICIEnxE4ODQ7D9YtJP9tS5dR
	 radLAMIZqRmK/YvmPPCP9JICA9hJBaGq42OFrGZ5GtZ8lSGkA3O8HSgIoyDokW19UXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277611;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=5CWGNhYqNuQnv3h/h8tv4Bcm7zdH5QWr5zJudSs4xuY=;
	b=XPH4qwZUB6MTTSGJ9xuaFxiUfdwVaOpet0AVCf9RlluGDFziy0yEFfZLGq7h0aUuWIxj
	 JtBxtjzDIlfF03zsygIyB08nombHOzRMkXw7rjuG/2qwpn/3xj3gcDbzYOLvw6D6bGm5G
	 sqCECaAiJuFZWs/H8IMPI+Z7/0NYQxbF8JAjLGCj4AD8FuHDz1JUU6fE6uBexM5Tv8pUM
	 S+3g8ABEqiQ/WW1WWHMu/eAZ/BhxZspuWftWbatiMK9B6PrKdcabMirAcAyVEk5ceU1eT
	 uLAaJ2zOOE1x1MBJIxm7URzyqLKJXptRHSlzwQnLiZS6onCdXRdpvxtge5RKpdKHrsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D662606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D662606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f7.google.com with SMTP id 46e09a7af769-8666a01f6dfso594129a34.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:33:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277609; x=1798882409;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CWGNhYqNuQnv3h/h8tv4Bcm7zdH5QWr5zJudSs4xuY=;
        b=sC0pT/6/wJmZRzFpm2C2M1DboDzIqJcAyVq8Smf45qUW2ckdbgQmZqXFEdKVJ2+UPP
         DWLB4nnG6M9SF5tY7knB5l+gAS5eW7A+Gf//xBU6/bh/rvVm8xz47aRU5mVKVDLXJXsK
         8mCKNfcl7oRZPkQTlOgkfnkqzpc2A6sUzz6QQJZHlim5h8SEk56uFjCkx9FArIzvhW4y
         SzLkvD3QylaErJDKELdbK1yktNim57fjdwGq4tm9cc7szg3WgKw86C9F+hwcHR/b3v5f
         I4VBX+Oks6DmOtj8tqpnsqnihQSngK221olEXbiFQIagyPVkGEohnsJZtbQ2xDR0BnX9
         0zMg==
X-Forwarded-Encrypted: i=1; AL+hErEU849UnyWFvctgF1W1FpPh2qldqCefw9bc/VBKnmmvq6VIfoEADgy4Z39XfKQXbTMi7wsRa6XbAg5z70Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4ImPJJBnm5WD5PDVIVerOoSmaudnZs4KOVPnjz65HYdWVuvsl
	6BPBdKC89o2psSstFC/bpMTeeZFd7wGvwgswmcOw3N5Ik6iJVFTzKX39cCmqMNcNxVv4UWwY+gx
	66ta3LrA+3wCySuisK0UcYAoJ5vUw/GsYuN0In36ErzxImkDAJuzA1aP3n5k=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3089:b0:587:322c:e3e0 with SMTP id
 5614622812f47-5899d9ce2e5mr12444585b6e.29.1798277609668; Sat, 26 Dec 2026
 01:33:29 -0800 (PST)
Date: Sat, 26 Dec 2026 01:33:29 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2f89e9.4e65ba38.df62d.0220.GAE@google.com>
Subject: [syzbot] [nbd?] WARNING: locking bug in tcp_sendmsg
From: syzbot <syzbot+9b95ff76ab8e05e53422@syzkaller.appspotmail.com>
To: axboe@kernel.dk, davem@davemloft.net, edumazet@google.com, 
	edumazet@kernel.org, horms@kernel.org, josef@toxicpanda.com, kuba@kernel.org, 
	kuniyu@google.com, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nbd@other.debian.org, ncardwell@google.com, netdev@vger.kernel.org, 
	pabeni@redhat.com, syzkaller-bugs@googlegroups.com, willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=17176a87580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=39b9a3d735fff91e
dashboard link: https://syzkaller.appspot.com/bug?extid=9b95ff76ab8e05e53422
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=159d7f6d580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=172cb753580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/89dbbe127aa3/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/6146c68b2d1a/bzImage-a79543c1.xz

The issue was bisected by AI to:

commit d532cddb6c6049ced414d64d83c6ce7149a6421a
Author: Eric Dumazet <edumazet@google.com>
Date:   Sat Jun 13 04:26:19 2026 +0000

    nbd: Reclassify sockets to avoid lockdep circular dependency

reasoning:      https://syzkaller.appspot.com/ai_job?id=1c4398b7-dfb4-448d-b87d-22d550910d2b

AI-generated root cause summary:
In `drivers/block/nbd.c`, `nbd_add_socket()` (via `NBD_SET_SOCK`) and
`nbd_genl_reconnect_sock_cb()` call `nbd_reclassify_socket()` on a user-space
socket fd obtained from `sockfd_lookup()` while userspace still holds the open
fd and can operate on it concurrently. `nbd_reclassify_socket()` guards
`sock_lock_init_class_and_name()` only with the unsynchronized check
`sock_allow_reclassification(sk)`, which returns `true` even while another CPU
is already inside `lock_sock_nested()` -> `spin_lock_bh()` ->
`look_up_lock_class()` (before `slock` or `sk_lock.owned` is actually set).
Consequently, `nbd_reclassify_socket()` invokes `lockdep_init_map_type()` and
overwrites `sk->sk_lock.slock.dep_map.name` and `.key` from `("slock-AF_INET6",
&af_family_slock_keys[AF_INET6])` to `("slock-AF_INET6-NBD", &nbd_slock_key[1])`
concurrently with `look_up_lock_class()`. When `look_up_lock_class()` resolves
the old key to the `"slock-AF_INET6"` class and then re-reads the updated
`lock->name` and `lock->key`, it detects the mismatch and triggers the
`WARN_ONCE`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=9b95ff76ab8e05e53422

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+9b95ff76ab8e05e53422@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: d532cddb6c60 ("nbd: Reclassify sockets to avoid lockdep circular dependency")

------------[ cut here ]------------
Looking for class "slock-AF_INET6-NBD" with key nbd_slock_key, but found a different class "slock-AF_INET6" with the same key
WARNING: kernel/locking/lockdep.c:955 at look_up_lock_class+0x94/0x120 kernel/locking/lockdep.c:955, CPU#2: syz.0.229/6701
Modules linked in:
CPU: 2 UID: 0 PID: 6701 Comm: syz.0.229 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:look_up_lock_class+0x94/0x120 kernel/locking/lockdep.c:955
Code: 39 6b 40 75 ed 48 8b 8b b8 00 00 00 49 8b 74 24 18 48 39 f1 74 19 49 8b 14 24 48 81 fa 90 0c ee 95 74 0c 48 8d 3d fc 2a 77 06 <67> 48 0f b9 3a 48 83 c4 08 48 89 d8 5b 5d 41 5c e9 c7 5b 03 00 90
RSP: 0018:ffffc90004ccf890 EFLAGS: 00010006
RAX: 0000000000000001 RBX: ffffffff97f43588 RCX: ffffffff8d7ed5e0
RDX: ffffffff9d258990 RSI: ffffffff8cd83300 RDI: ffffffff9290eac0
RBP: ffffffff9d3c60e0 R08: 0000000000000001 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000001 R12: ffff888036248fa8
R13: 0000000000000000 R14: 0000000000000000 R15: ffff888036248fa8
FS:  00007f1aaefdd6c0(0000) GS:ffff8880d438d000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f1aaefdcff8 CR3: 0000000050b01000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 register_lock_class+0x3f/0x7b0 kernel/locking/lockdep.c:1338
 __lock_acquire+0x25d/0x1f30 kernel/locking/lockdep.c:5158
 lock_acquire kernel/locking/lockdep.c:5941 [inline]
 lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5898
 __raw_spin_lock_bh include/linux/spinlock_api_smp.h:182 [inline]
 _raw_spin_lock_bh+0x33/0x40 kernel/locking/spinlock.c:205
 spin_lock_bh include/linux/spinlock.h:353 [inline]
 lock_sock_nested+0x5a/0xf0 net/core/sock.c:3946
 lock_sock include/net/sock.h:1743 [inline]
 tcp_sendmsg+0x20/0x50 net/ipv4/tcp.c:1474
 inet6_sendmsg+0xb9/0x140 net/ipv6/af_inet6.c:638
 sock_sendmsg_nosec net/socket.c:798 [inline]
 __sock_sendmsg net/socket.c:816 [inline]
 ____sys_sendmsg+0x65c/0xb90 net/socket.c:2711
 ___sys_sendmsg+0x208/0x270 net/socket.c:2768
 __sys_sendmsg+0x168/0x220 net/socket.c:2800
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f1aaf9a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f1aaefdd028 EFLAGS: 00000246 ORIG_RAX: 000000000000002e
RAX: ffffffffffffffda RBX: 00007f1aafc36098 RCX: 00007f1aaf9a9c99
RDX: 0000000000004084 RSI: 0000200000000580 RDI: 0000000000000004
RBP: 00007f1aafa3e253 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f1aafc36130 R14: 00007f1aafc36098 R15: 00007ffc938a8ad8
 </TASK>
----------------
Code disassembly (best guess):
   0:	39 6b 40             	cmp    %ebp,0x40(%rbx)
   3:	75 ed                	jne    0xfffffff2
   5:	48 8b 8b b8 00 00 00 	mov    0xb8(%rbx),%rcx
   c:	49 8b 74 24 18       	mov    0x18(%r12),%rsi
  11:	48 39 f1             	cmp    %rsi,%rcx
  14:	74 19                	je     0x2f
  16:	49 8b 14 24          	mov    (%r12),%rdx
  1a:	48 81 fa 90 0c ee 95 	cmp    $0xffffffff95ee0c90,%rdx
  21:	74 0c                	je     0x2f
  23:	48 8d 3d fc 2a 77 06 	lea    0x6772afc(%rip),%rdi        # 0x6772b26
* 2a:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
  2f:	48 83 c4 08          	add    $0x8,%rsp
  33:	48 89 d8             	mov    %rbx,%rax
  36:	5b                   	pop    %rbx
  37:	5d                   	pop    %rbp
  38:	41 5c                	pop    %r12
  3a:	e9 c7 5b 03 00       	jmp    0x35c06
  3f:	90                   	nop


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
