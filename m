Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345486;
	b=T6atREZFtxZkeHr0v14m22QcXW0YIqw2+ablQ7b3Z6xi6QtlXlxKPF/+WqYMp1zqxJns
	 5qhyrgB82ff7d83vsss7BOn8zjW6hK+sZclvcX1TaeBd2GQJ6pymO24tpkU3cMU2XI5ET
	 qlFK2bfY5Dp1UhbQsy3D6y+WwN23NIm0GiiawtAWcnIkuom2Rft2f4cVfUk1R+myKu2ie
	 G/VGexfPswzxmxjx7f24ZELkHSzuyUUvIr5zFmxUU/2gGBIQt7G8PXqaxGbw5nfmOD6tj
	 lQadjvSaEMku1/fpxL7fpVJ82RJlDNwxGJI474o52ju09z/MBNq9uK4Rk8mIOw2Iolw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345486;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=Ife/hGfiJ3t5+jw7M+qrtaKem34yrVzF06gBXWLZVts=;
	b=HRFu+ltKGlsKVukPM/aRNxh/2eEoYPEMnCAhwvEbRQpePm53czK4526fVrrpuVEXOLmw
	 E+IXuloFAO+nN5NbErOkzKArbofENHsXH93CUcKRo2/pyhbuGoiytiSLOUrVl4YU+9Ivy
	 QTe4LRzqVt67USJyc6RnKwaFk1vWRupbWuE5EvT4kAmnhRtVDcAad6vz1lFyoERnya6Ck
	 XyLc9Chm3XAdtvPWDQC36aqkPRm+x49etIaTitYsrzjP0GAHkAQ43uOvgMAXOe+2fJj5N
	 jrmMFCD9PYtZsvQC+qf/X8xbEOzwCHmAF7gADm96U/HkWk2OLMEFqhgzhZ3mLIjdigA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.65
Received: from mail-oa2-f1.google.com (mail-oa2-f1.google.com [74.125.231.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CC0606A321
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CC0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f1.google.com with SMTP id 586e51a60fabf-51c286c19c3so2240473fac.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:24:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798345485; x=1798950285;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ife/hGfiJ3t5+jw7M+qrtaKem34yrVzF06gBXWLZVts=;
        b=V/CptUqqdjy/iOED4p2X0NlI8/ddL2lM9ivoGEboKHil5tz6uvy9SfAIhw4h7hL1S3
         MMDsdBQfF73NBRuvuZDvZRpHdUKG33B2WuiRn3JSKh60GKTGAG2E/jkOqVXYNHgdEv2p
         e1gxSfN8UsRRnPVprPcSnXeGHdM/OvJVivSF9c3wXJmlRVliFQcFSeXS9ctyiECAAI45
         8necEikKAIoLPSIVkMm27NMAjxI+ruFXlt9NY1nvizRUOeBuyBqSbMH1c5qok2oGR5D7
         0U7mkdF8qZ4x+kppcT7DekfMcDmvJxWEpPBrIsE6O6F4Wp3/0we68R25h0XPC+XAdf2r
         2X2w==
X-Forwarded-Encrypted: i=1; AL+hErGgdeLQOi9bStb2ywlV9WgDX49g0DEhdmz9+HLWFXJ6lafGdbsjWVbHIvCxq7kq3QeHtS1fEU0m5mLo+Kc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnN/H4MfRLEcYmFyC9jw2nFns89bHkwRC3ISEE6Drzx93OM6Un
	bhTpUKF/B0TtKWwz4q6e8GukH/oQ1d7ssgdScmNUpWxXSItc0mqJvT4ZUj1mjEoI0KhjkRD7Fni
	97ihlFmmR1MSbAfwRRW0aEQ/gb4Y5FW52r0uOH8Kl8e4QZeX8OfuDbRPYVuk=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:2394:10b0:58c:f9b1:9907 with SMTP id
 5614622812f47-58cf9b19bcbmr4417414b6e.12.1798345485359; Sat, 26 Dec 2026
 20:24:45 -0800 (PST)
Date: Sat, 26 Dec 2026 20:24:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b30930d.4c78ddbf.218105.0005.GAE@google.com>
Subject: [syzbot] [nbd?] [net?] WARNING in tcp_sendmsg
From: syzbot <syzbot+d89dddba22e48805d194@syzkaller.appspotmail.com>
To: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org, 
	josef@toxicpanda.com, kuba@kernel.org, kuniyu@google.com, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nbd@other.debian.org, ncardwell@google.com, netdev@vger.kernel.org, 
	pabeni@redhat.com, syzkaller-bugs@googlegroups.com, willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=11287d65580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=39b9a3d735fff91e
dashboard link: https://syzkaller.appspot.com/bug?extid=d89dddba22e48805d194
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/89dbbe127aa3/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/6146c68b2d1a/bzImage-a79543c1.xz

AI-generated root cause summary:
When `tcp_sendmsg()` calls `release_sock(sk)` -> `sock_release_ownership(sk)`
(`include/net/sock.h:1853`), `sk->sk_lock.owned` is unexpectedly `0`, triggering
`DEBUG_NET_WARN_ON_ONCE(!sock_owned_by_user_nocheck(sk))` with the kernel still
untainted. Across the entire kernel, the only path besides
`sock_release_ownership()` that clears `sk->sk_lock.owned` to `0` is
`sock_lock_init_class_and_name()` (`include/net/sock.h:1723`). In
`drivers/block/nbd.c`, `nbd_reclassify_socket()` is reachable with a userspace
TCPv6 socket fd via `nbd_get_socket()` (`sockfd_lookup()`) from
`nbd_add_socket()` (`NBD_SET_SOCK` ioctl / `NBD_CMD_CONNECT`) and
`nbd_genl_reconnect_sock_cb()` (`NBD_CMD_RECONFIGURE`), without taking
`lock_sock(sk)` or ensuring exclusive fd ownership. It relies on an unlocked
TOCTOU check in `sock_allow_reclassification(sk)`
(`!sock_owned_by_user_nocheck(sk) && !spin_is_locked(&sk->sk_lock.slock)`),
allowing a concurrent thread to invoke `sock_lock_init_class_and_name()` while
another thread holds `lock_sock(sk)` inside `tcp_sendmsg_locked()`; because
`debug_check_no_locks_freed()` only inspects `current->held_locks`, no prior
lockdep splat occurs and `sk->sk_lock.owned` is silently reset to `0`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=d89dddba22e48805d194

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+d89dddba22e48805d194@syzkaller.appspotmail.com

------------[ cut here ]------------
!sock_owned_by_user_nocheck(sk)
WARNING: ./include/net/sock.h:1853 at sock_release_ownership include/net/sock.h:1853 [inline], CPU#2: syz.1.30/6032
WARNING: ./include/net/sock.h:1853 at release_sock+0x1f0/0x280 net/core/sock.c:3965, CPU#2: syz.1.30/6032
Modules linked in:
CPU: 2 UID: 0 PID: 6032 Comm: syz.1.30 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:sock_release_ownership include/net/sock.h:1853 [inline]
RIP: 0010:release_sock+0x1f0/0x280 net/core/sock.c:3965
Code: e8 c5 33 40 f8 48 89 df e8 d1 59 31 16 e9 25 ff ff ff e8 b3 33 40 f8 48 89 df e8 fb f8 ff ff e9 67 fe ff ff e8 a1 33 40 f8 90 <0f> 0b 90 e9 4c ff ff ff e8 93 33 40 f8 48 8d bb 10 02 00 00 31 c9
RSP: 0018:ffffc900038d7a98 EFLAGS: 00010293
RAX: 0000000000000000 RBX: ffff888024ccc4c0 RCX: 0000000000000201
RDX: ffff88802d2ccb80 RSI: ffffffff89d0468b RDI: 0000000000000005
RBP: ffff888024ccc688 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000003 R11: 0000000000000001 R12: ffff888024ccc690
R13: 0000000000000000 R14: 1ffff9200071af67 R15: ffffc900038d7e60
FS:  00007fa06e2e06c0(0000) GS:ffff8880d438d000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fa06e29ed58 CR3: 0000000059a44000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 tcp_sendmsg+0x38/0x50 net/ipv4/tcp.c:1476
 inet6_sendmsg+0xb9/0x140 net/ipv6/af_inet6.c:638
 sock_sendmsg_nosec net/socket.c:798 [inline]
 __sock_sendmsg net/socket.c:816 [inline]
 ____sys_sendmsg+0x65c/0xb90 net/socket.c:2711
 ___sys_sendmsg+0x208/0x270 net/socket.c:2768
 __sys_sendmsg+0x168/0x220 net/socket.c:2800
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fa06d3a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fa06e2e0028 EFLAGS: 00000246 ORIG_RAX: 000000000000002e
RAX: ffffffffffffffda RBX: 00007fa06d636098 RCX: 00007fa06d3a9c99
RDX: 0000000000004084 RSI: 0000200000000580 RDI: 000000000000000a
RBP: 00007fa06d43e253 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fa06d636130 R14: 00007fa06d636098 R15: 00007fff08e48b78
 </TASK>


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
