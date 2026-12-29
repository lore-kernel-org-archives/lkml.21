Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533483;
	b=pXrYR+9pn4W+0WCs4a6w61Tjlkc3Lu5lrTPYllwk669F3ZPqGQGVxvcYxDAEnS4w875K
	 0GFP3BMtTe0fd4mOTaGJwf9MST6Ytt96f3/sArlhRlWDGatrpO93EZfoER7Lm4U3/6H+y
	 i6ElpHoJ0tD+FsskAsmF9OeHWVjqHA1PsQPh4uz1eJcUkkBORYtDuk3VEgKi2mO5CaFXX
	 tfprvFsgxj8+mxpV3d+krwWKVfII8Ld+Xaxlnq6piVabJsIpmIF8njqn+pYaD9dFwAga7
	 bEf7pG97vHHaUTbTJGM2vRVeyfTbYmca2SIdxeW8qKC0k826x55FeHj0TcU3oPcJCzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533483;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=OylTRCBkev306k9AjW92bsw+406YP7QuV1ceBiMlosk=;
	b=kZux2q1MxRPnOSbu66bpHvXJ8TILRZU9StUzXyAHS7Zwdap5yb7Ypeur6bUwcpM/3eC2
	 1Z1AGa2+jZZfVmSYYuF2pAGbZB0a58ea7xUx9jkXAnp/hC4Iuutm2omMTgEk1k3H/iSmq
	 Hiph9SXLlp2fcmG5RtevudCjt9H1jfkFy273OSBkoilR76lnOsx6AIsq9mh6C5yzVz7Sw
	 TRfbRanjgkpuuAvIzRh+Klc8WXcxK3hUmORy1N7X70Be7jhDbwyvZCP0YILxJKN6xLhwy
	 JxbiqFOIN79ypIbk+SiaQIiBdV4kPyy3KqM5Gtn1r5NW0yZOaIIjxxI4Aa1ie3GmmZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.199
Received: from mail-oi2-f7.google.com (mail-oi2-f7.google.com [74.125.231.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028AF606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028AF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-4b39374fab5so2531399b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:38:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533482; x=1799138282;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OylTRCBkev306k9AjW92bsw+406YP7QuV1ceBiMlosk=;
        b=rMK/eJ4Q4j5hrtMckloHzvjI5LUfAYVEUZ+LlTia202uOquzILrGZtzWNhyRd0VgTH
         S1gOrN0tZbFMz5jgcP70ONAOeiWCnGRPpr0mWOrbJltGN19tbrnCERy8pC9/cdepDbnG
         LTdWWL00NmE/To2/xgsKTLULY+1OXlryHMh7reY+caClZYt/sQS6R8A7WwfsIrtzf5dV
         0XHqHT8cYWHN9hCF/NZfh3MF5c2+u+PV5V2UXHLfHYgnIJ3NeAW3CNKA4/zeijKIkdAc
         JQ4Kgkqb70uXI/4QvVbO2Pmr9nX5+OMfR60VQL1yD0HP/ECAvdJnrfVTdVMe/m7eVriv
         y7aQ==
X-Forwarded-Encrypted: i=1; AL+hErEtLzoJpRrGDEXqj4kIoAuRhbz1+KWNRP7T/VRKDw5jdYLKVPUSWUjxUBES2cAWuD4+VveAm4FpFjGi764=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/dA7WMoCDxydMPm4XGEx6v0tqj6pE9tUAsVewPPlOw8/c1x7a
	Yi2N5fBrrUuQG+jRG+bqQXiFG4OrYs+I0Zh1iFSUDNgwAs7KRRrhfZwv8SQhJCSWWDcUa2+xMR5
	IIwhSst2nirTYCIfkqkOWfEHRBd4mR4kmVnqO0Iz8LytkvF8Y8GcwnkJlVW8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:670f:b0:573:399d:d487 with SMTP id
 5614622812f47-589a54b44b2mr19007674b6e.65.1798533481957; Tue, 29 Dec 2026
 00:38:01 -0800 (PST)
Date: Tue, 29 Dec 2026 00:38:01 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b337169.4c78ddbf.218105.001c.GAE@google.com>
Subject: [syzbot] [net?] INFO: task hung in inet_rtm_newaddr (2)
From: syzbot <syzbot+70d22ac5aff33c0c7b35@syzkaller.appspotmail.com>
To: davem@davemloft.net, dsahern@kernel.org, edumazet@kernel.org, 
	horms@kernel.org, idosch@nvidia.com, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	syzkaller-bugs@googlegroups.com, willemb@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel..=
.
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=3D10ceffbb580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D1f067a19bb10896=
4
dashboard link: https://syzkaller.appspot.com/bug?extid=3D70d22ac5aff33c0c7=
b35
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=3D17241fea58000=
0

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/ee0b4ff50a3d/disk-=
a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/4cebe81b58f5/vmlinux-=
a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/86c399bfedeb/bzI=
mage-a79543c1.xz

AI-generated root cause summary:
The root cause of this hung task report is inconclusive because the report =
is
truncated before showing the holder of `rtnl_mutex` or the call trace of
`kworker/u8:24:26551`. The only recorded stack trace shows `dhcpcd:5301` bl=
ocked
in `mutex_lock(&rtnl_mutex)` via `inet_rtm_newaddr()` -> `rtnl_net_lock()` =
->
`rtnl_lock()`, which is compiled as the global `rtnl_lock()` because
`CONFIG_DEBUG_NET_SMALL_RTNL` is not set. Inspection of `rtnetlink_rcv_msg(=
)`
and `net/ipv4/devinet.c` confirms that `RTM_NEWADDR` is dispatched unlocked
(`RTNL_FLAG_DOIT_PERNET`) and all `rtnl_net_lock()`/`rtnl_net_unlock()` pai=
rs in
`net/ipv4/devinet.c` are balanced, so `dhcpcd` is merely a waiter blocked b=
ehind
an unidentified task holding `rtnl_mutex` for more than 144 seconds.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D70d22ac5a=
ff33c0c7b35

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+70d22ac5aff33c0c7b35@syzkaller.appspotmail.com

INFO: task syz-executor:5816 blocked for more than 143 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz-executor    state:D stack:21896 pid:5816  tgid:5816  ppid:1      t=
ask_flags:0x400140 flags:0x00080002
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1825/0x5c80 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7653
 __mutex_lock_common kernel/locking/mutex.c:726 [inline]
 __mutex_lock+0x7c4/0x15a0 kernel/locking/mutex.c:821
 rtnl_net_lock include/linux/rtnetlink.h:134 [inline]
 inet_rtm_newaddr+0x470/0x19f0 net/ipv4/devinet.c:968
 rtnetlink_rcv_msg+0x802/0xc00 net/core/rtnetlink.c:7208
 netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2591
 netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
 netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
 netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
 __sock_sendmsg net/socket.c:816 [inline]
 __sys_sendto+0x435/0x5c0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0xde/0x100 net/socket.c:2284
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7ff24336a4ce
RSP: 002b:00007ff24375f648 EFLAGS: 00000246 ORIG_RAX: 000000000000002c
RAX: ffffffffffffffda RBX: 00005555890c1500 RCX: 00007ff24336a4ce
RDX: 0000000000000028 RSI: 00007ff244164670 RDI: 0000000000000003
RBP: 0000000000000001 R08: 00007ff24375f6c4 R09: 000000000000000c
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000003
R13: 0000000000000000 R14: 00007ff244164670 R15: 0000000000000000
 </TASK>

Showing all locks held in the system:
locks held by kthreadd/2: 1, on CPU#1:
 #0: ffffffff904b8f30 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_lock_acquir=
e include/linux/srcu.h:249 [inline]
 #0: ffffffff904b8f30 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_read_lock+0=
x27/0x60 include/linux/srcu.h:365
locks held by pool_workqueue_/3: 1, last CPU#0:
 #0: ffffffff903604a8 (rcu_state.exp_mutex){+.+.}-{4:4}, at: exp_funnel_loc=
k kernel/rcu/tree_exp.h:343 [inline]
 #0: ffffffff903604a8 (rcu_state.exp_mutex){+.+.}-{4:4}, at: synchronize_rc=
u_expedited+0x388/0x760 kernel/rcu/tree_exp.h:966
locks held by kworker/0:0/10: 4, last CPU#0:
 #0: ffff8880798aa148 ((wq_completion)wg-kex-wg1#6){+.+.}-{0:0}, at: rcu_lo=
ck_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff8880798aa148 ((wq_completion)wg-kex-wg1#6){+.+.}-{0:0}, at: rcu_re=
ad_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff8880798aa148 ((wq_completion)wg-kex-wg1#6){+.+.}-{0:0}, at: proces=
s_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff8880798aa148 ((wq_completion)wg-kex-wg1#6){+.+.}-{0:0}, at: proces=
s_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc900000f7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 =
[inline]
 #1: ffffc900000f7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [in=
line]
 #1: ffffc900000f7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inli=
ne]
 #1: ffffc900000f7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/wo=
rkqueue.c:3606
 #2: ffff88807f92d440 (&wg->static_identity.lock){++++}-{4:4}, at: wg_noise=
_handshake_consume_initiation+0x1a2/0x9b0 drivers/net/wireguard/noise.c:598
 #3: ffff88805a79a0e8 (&handshake->lock){++++}-{4:4}, at: wg_noise_handshak=
e_consume_initiation+0x59c/0x9b0 drivers/net/wireguard/noise.c:632
locks held by kworker/0:1/11: 4, on CPU#0:
 #0: ffff88805b7d8d48 ((wq_completion)wg-kex-wg1#2){+.+.}-{0:0}, at: rcu_lo=
ck_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88805b7d8d48 ((wq_completion)wg-kex-wg1#2){+.+.}-{0:0}, at: rcu_re=
ad_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88805b7d8d48 ((wq_completion)wg-kex-wg1#2){+.+.}-{0:0}, at: proces=
s_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88805b7d8d48 ((wq_completion)wg-kex-wg1#2){+.+.}-{0:0}, at: proces=
s_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90000107c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 =
[inline]
 #1: ffffc90000107c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [in=
line]
 #1: ffffc90000107c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inli=
ne]
 #1: ffffc90000107c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/wo=
rkqueue.c:3606
 #2: ffff88802c0d5440 (&wg->static_identity.lock){++++}-{4:4}, at: wg_noise=
_handshake_create_response+0x14e/0x9f0 drivers/net/wireguard/noise.c:678
 #3: ffff888030411700 (&handshake->lock){++++}-{4:4}, at: wg_noise_handshak=
e_create_response+0x15f/0x9f0 drivers/net/wireguard/noise.c:679
locks held by kworker/u8:0/13: 4, on CPU#0:
 #0: ffff888028d71148 ((wq_completion)wg-kex-wg2#3){+.+.}-{0:0}, at: rcu_lo=
ck_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888028d71148 ((wq_completion)wg-kex-wg2#3){+.+.}-{0:0}, at: rcu_re=
ad_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888028d71148 ((wq_completion)wg-kex-wg2#3){+.+.}-{0:0}, at: proces=
s_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff888028d71148 ((wq_completion)wg-kex-wg2#3){+.+.}-{0:0}, at: proces=
s_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90000127c40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90000127c40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90000127c40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90000127c40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:360=
6
 #2: ffff88807fad9440 (&wg->static_identity.lock){++++}-{4:4}, at: wg_noise=
_handshake_create_initiation+0x12e/0x810 drivers/net/wireguard/noise.c:529
 #3: ffff88805a79d270 (&handshake->lock){++++}-{4:4}, at: wg_noise_handshak=
e_create_initiation+0x13f/0x810 drivers/net/wireguard/noise.c:530
locks held by kworker/u8:1/14: 3, on CPU#1:
 #0: ffff88801c8ac148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801c8ac148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801c8ac148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801c8ac148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90000137c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90000137c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90000137c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90000137c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff888069740820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_const=
ructor include/net/cfg80211.h:7065 [inline]
 #2: ffff888069740820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_wo=
rk+0xb4/0x430 net/wireless/core.c:595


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
