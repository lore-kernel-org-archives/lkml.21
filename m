Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251771;
	b=dT9NC16fxA79I+/7eyYgfiiXF/6/dZ5QxTIvapO9wHY4v9NuN2riuWXrcM6swXeG0p2p
	 yocYMDGjvBCY6M8bkk6HeV7jkCeKAMUgeldg8SeACehcyKmloWJSKQyrVUz6err74ZYk9
	 TBOgLtCdkxLk3UQzT5BCoTde2x9oEN/HMmFVNUHpDeWlo8EWfROyj0jcr9O2MYnQkQiMY
	 egh14XXKwQtydqw0HefCQ7X69JuIh2kkfJSsMRCsbHzVHbtobexSXJHMpnNA4IxUyMZ+H
	 DGrCa5F8E1CR+42bjN+5MRc0nmS5QuJvX306L7pk1/zsaKQLjKQ8dpAelXEWEVqM2Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251771;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=JF9DyXlDwBxk+8Tb1CUKLnBIC5h1sqnZnH99aprLLEY=;
	b=L8h5xXn1HjzhBylGg+nQUZgj+dojZaReMey5DsAVT4qLFpndN4RnX55T+tUXCxdbNnHf
	 fyEzlmKhWS9MRxjXXE4SRcZuEPcTP4sTgau+gCw+M68EfMZJwnaw862s/ak/LARcah4vw
	 wuw+GoI2ZOvuyI6ZtfaeQGaKAddzJ287d+RMwjokEaupTefMecZqXhuMYmPhYSutMg8H/
	 beN5Xx66nk/jDmi3Mj8PkhChm6gHPtbozf6ZiXUqDC2sG+3xgvOdeQwM9zH/gFjO9UTnz
	 5MpnUC2mrCu7tU5UV3mflJn09U1EHY+aD7R79xbxburxE76v721dYrw8F8H1RDljzYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C39606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-53c4858eb76so1537700b6e.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:22:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251769; x=1798856569;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :in-reply-to:date:mime-version:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JF9DyXlDwBxk+8Tb1CUKLnBIC5h1sqnZnH99aprLLEY=;
        b=1owWAbQO+oUblgJrpJDIe0lmJoZSyfkmEk6X5drXynQPHidInskNZ9X+hZxKt4IXeQ
         61shuFdML9GqeG6bE+0Ee0K6OmvKdMKCPqWDUsR0m55YawFCLPY42DRx86hxTgvN6HBK
         d/6inEkjinYV6e7XxF+9K3pHDwGqvaUWWcSoJDySuLMZgYuwGew5P7KToP9NCQ4x/A64
         acR3bs6nS0KaeLBgZd73c7wC3TCVQuA+g2A5g10MrtE9PIaLLVHRI5ZcUQi0dzaNxIEH
         o6GT3tP1cWC1/ZNTltCqnfybXXfcKFi/JTppXHVVQyMAe6vZ4rtJaURp59ZKGFo8jEuy
         2jqA==
X-Forwarded-Encrypted: i=1; AL+hErGXkNWqeWnuigOgo19PgTRahkeW1E8011zoYT6qSRvHrgiDI17iBNX69HTAIUb/dAtNIhgiEIpys96Kln4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2mcaL+HpQjPSGfMD7ZAgS9OVe9+1Av7zbbM+6uAm+9sX2T1wj
	gNSRYp/NNjHRDi1ciu+vGGnsLEmtmPPCpcz7nFQC6Eea+xJWt8ZHgkLM3bIlcea0k2XeVOGYnAT
	G38yfT5q6fEyJUzXMcX96MdIMawyYFaQmZCvwlZKaki9GbPCxCdQ6Gfbddqo=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2203:b0:580:45c3:124 with SMTP id
 5614622812f47-5899b590af7mr12198491b6e.5.1798251769547; Fri, 25 Dec 2026
 18:22:49 -0800 (PST)
Date: Fri, 25 Dec 2026 18:22:49 -0800
In-Reply-To: <6acb3491.a150a118.27e199.0039.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2f24f9.c821cf8b.1dec71.0011.GAE@google.com>
Subject: Re: [syzbot] [net?] INFO: task hung in addrconf_verify_work (10)
From: syzbot <syzbot+95263979a9c3af871646@syzkaller.appspotmail.com>
To: davem@davemloft.net, dsahern@kernel.org, edumazet@kernel.org, 
	horms@kernel.org, idosch@nvidia.com, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	syzkaller-bugs@googlegroups.com, willemb@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

syzbot has found a reproducer for the following issue on:

HEAD commit:    4fce10a18a46 sctp: clear stale outbound stream state on sh.=
.
git tree:       net
console output: https://syzkaller.appspot.com/x/log.txt?x=3D13cece87580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D3f83448d85e3891=
7
dashboard link: https://syzkaller.appspot.com/bug?extid=3D95263979a9c3af871=
646
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=3D1392a51158000=
0
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D17695039580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/d5fe7a40206d/disk-=
4fce10a1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/ff35240a7cf7/vmlinux-=
4fce10a1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/6155bd710dcd/bzI=
mage-4fce10a1.xz

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+95263979a9c3af871646@syzkaller.appspotmail.com

INFO: task kworker/u8:2:33 blocked for more than 145 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:kworker/u8:2    state:D stack:23496 pid:33    tgid:33    ppid:2      t=
ask_flags:0x4208060 flags:0x00080000
Workqueue: ipv6_addrconf addrconf_verify_work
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
 addrconf_verify_work+0x19/0x30 net/ipv6/addrconf.c:4825
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
INFO: task kworker/u8:3:56 blocked for more than 145 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:kworker/u8:3    state:D stack:21408 pid:56    tgid:56    ppid:2      t=
ask_flags:0x4208160 flags:0x00080000
Workqueue: events_unbound linkwatch_event
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1825/0x5c80 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7653
 __mutex_lock_common kernel/locking/mutex.c:726 [inline]
 __mutex_lock+0x7c4/0x15a0 kernel/locking/mutex.c:821
 linkwatch_event+0xe/0x60 net/core/link_watch.c:313
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
INFO: task syz-executor:12490 blocked for more than 145 seconds.
      Not tainted syzkaller #0
"echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
task:syz-executor    state:D stack:22824 pid:12490 tgid:12490 ppid:12483  t=
ask_flags:0x400140 flags:0x00080000
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5643 [inline]
 __schedule+0x1825/0x5c80 kernel/sched/core.c:7504
 __schedule_loop kernel/sched/core.c:7581 [inline]
 schedule+0x164/0x2b0 kernel/sched/core.c:7596
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7653
 __mutex_lock_common kernel/locking/mutex.c:726 [inline]
 __mutex_lock+0x7c4/0x15a0 kernel/locking/mutex.c:821
 rtnl_lock net/core/rtnetlink.c:80 [inline]
 rtnl_nets_lock net/core/rtnetlink.c:366 [inline]
 rtnl_newlink+0xc1d/0x1c30 net/core/rtnetlink.c:4251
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
RIP: 0033:0x7f76dd36a4ce
RSP: 002b:00007ffd90274228 EFLAGS: 00000246 ORIG_RAX: 000000000000002c
RAX: ffffffffffffffda RBX: 000055558ab8e500 RCX: 00007f76dd36a4ce
RDX: 0000000000000054 RSI: 00007f76de164670 RDI: 0000000000000003
RBP: 0000000000000001 R08: 00007ffd902742a4 R09: 000000000000000c
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000003
R13: 0000000000000000 R14: 00007f76de164670 R15: 0000000000000000
 </TASK>

Showing all locks held in the system:
locks held by kthreadd/2: 1, on CPU#1:
 #0: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_lock_acquir=
e include/linux/srcu.h:249 [inline]
 #0: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_read_lock+0=
x27/0x60 include/linux/srcu.h:365
locks held by kworker/0:0/10: 3, on CPU#0:
 #0: ffff888078494148 ((wq_completion)wg-kex-wg0#10){+.+.}-{0:0}, at: rcu_l=
ock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888078494148 ((wq_completion)wg-kex-wg0#10){+.+.}-{0:0}, at: rcu_r=
ead_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888078494148 ((wq_completion)wg-kex-wg0#10){+.+.}-{0:0}, at: proce=
ss_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff888078494148 ((wq_completion)wg-kex-wg0#10){+.+.}-{0:0}, at: proce=
ss_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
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
 #2: ffff888058077028 (&handshake->lock){++++}-{4:4}, at: wg_noise_handshak=
e_begin_session+0x36/0xbf0 drivers/net/wireguard/noise.c:821
locks held by kworker/u8:0/13: 3, on CPU#1:
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90000127c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90000127c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90000127c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90000127c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff88805b000820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_const=
ructor include/net/cfg80211.h:7065 [inline]
 #2: ffff88805b000820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_wo=
rk+0xb4/0x430 net/wireless/core.c:595
locks held by kworker/u8:1/14: 3, on CPU#1:
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90000137c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90000137c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90000137c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90000137c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff888057d00820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_const=
ructor include/net/cfg80211.h:7065 [inline]
 #2: ffff888057d00820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_wo=
rk+0xb4/0x430 net/wireless/core.c:595
locks held by kworker/1:0/28: 4, last CPU#1:
 #0: ffff888056663948 ((wq_completion)wg-kex-wg2#6){+.+.}-{0:0}, at: rcu_lo=
ck_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888056663948 ((wq_completion)wg-kex-wg2#6){+.+.}-{0:0}, at: rcu_re=
ad_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888056663948 ((wq_completion)wg-kex-wg2#6){+.+.}-{0:0}, at: proces=
s_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff888056663948 ((wq_completion)wg-kex-wg2#6){+.+.}-{0:0}, at: proces=
s_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90000a2fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 =
[inline]
 #1: ffffc90000a2fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [in=
line]
 #1: ffffc90000a2fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inli=
ne]
 #1: ffffc90000a2fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/wo=
rkqueue.c:3606
 #2: ffff888077c91440 (&wg->static_identity.lock){++++}-{4:4}, at: wg_noise=
_handshake_consume_initiation+0x1a2/0x9b0 drivers/net/wireguard/noise.c:598
 #3: ffff88802c99e640 (&handshake->lock){++++}-{4:4}, at: wg_noise_handshak=
e_consume_initiation+0x59c/0x9b0 drivers/net/wireguard/noise.c:632
locks held by kworker/u8:2/33: 3, last CPU#1:
 #0: ffff88801f329948 ((wq_completion)ipv6_addrconf){+.+.}-{0:0}, at: rcu_l=
ock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801f329948 ((wq_completion)ipv6_addrconf){+.+.}-{0:0}, at: rcu_r=
ead_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88801f329948 ((wq_completion)ipv6_addrconf){+.+.}-{0:0}, at: proce=
ss_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88801f329948 ((wq_completion)ipv6_addrconf){+.+.}-{0:0}, at: proce=
ss_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90000a87c40 ((work_completion)(&(&net->ipv6.addr_chk_work)->work)=
){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90000a87c40 ((work_completion)(&(&net->ipv6.addr_chk_work)->work)=
){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90000a87c40 ((work_completion)(&(&net->ipv6.addr_chk_work)->work)=
){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90000a87c40 ((work_completion)(&(&net->ipv6.addr_chk_work)->work)=
){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:=
3606
 #2: ffffffff918a51a0 (rtnl_mutex){+.+.}-{4:4}, at: rtnl_net_lock include/l=
inux/rtnetlink.h:134 [inline]
 #2: ffffffff918a51a0 (rtnl_mutex){+.+.}-{4:4}, at: addrconf_verify_work+0x=
19/0x30 net/ipv6/addrconf.c:4825
locks held by kworker/1:2/35: 3, on CPU#1:
 #0: ffff888034adbd48 ((wq_completion)wg-kex-wg1#6){+.+.}-{0:0}, at: rcu_lo=
ck_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888034adbd48 ((wq_completion)wg-kex-wg1#6){+.+.}-{0:0}, at: rcu_re=
ad_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888034adbd48 ((wq_completion)wg-kex-wg1#6){+.+.}-{0:0}, at: proces=
s_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff888034adbd48 ((wq_completion)wg-kex-wg1#6){+.+.}-{0:0}, at: proces=
s_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90000ab7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 =
[inline]
 #1: ffffc90000ab7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [in=
line]
 #1: ffffc90000ab7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inli=
ne]
 #1: ffffc90000ab7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/wo=
rkqueue.c:3606
 #2: ffff88802d510330 (&handshake->lock){++++}-{4:4}, at: wg_noise_handshak=
e_begin_session+0x36/0xbf0 drivers/net/wireguard/noise.c:821
locks held by khungtaskd/38: 1, on CPU#1:
 #0: ffffffff9035b520 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire inc=
lude/linux/rcupdate.h:309 [inline]
 #0: ffffffff9035b520 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock includ=
e/linux/rcupdate.h:849 [inline]
 #0: ffffffff9035b520 (rcu_read_lock){....}-{1:3}, at: debug_show_all_locks=
+0x2e/0x180 kernel/locking/lockdep.c:6871
locks held by kworker/u8:3/56: 3, last CPU#1:
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000121fc40 ((linkwatch_work).work){+.+.}-{0:0}, at: rcu_lock_acq=
uire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000121fc40 ((linkwatch_work).work){+.+.}-{0:0}, at: rcu_read_loc=
k include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000121fc40 ((linkwatch_work).work){+.+.}-{0:0}, at: process_one_=
work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000121fc40 ((linkwatch_work).work){+.+.}-{0:0}, at: process_sche=
duled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffffffff918a51a0 (rtnl_mutex){+.+.}-{4:4}, at: linkwatch_event+0xe/0x6=
0 net/core/link_watch.c:313
locks held by kworker/u8:4/67: 5, on CPU#1:
 #0: ffff88801d6e6148 ((wq_completion)netns){+.+.}-{0:0}, at: rcu_lock_acqu=
ire include/linux/rcupdate.h:309 [inline]
 #0: ffff88801d6e6148 ((wq_completion)netns){+.+.}-{0:0}, at: rcu_read_lock=
 include/linux/rcupdate.h:849 [inline]
 #0: ffff88801d6e6148 ((wq_completion)netns){+.+.}-{0:0}, at: process_one_w=
ork kernel/workqueue.c:3487 [inline]
 #0: ffff88801d6e6148 ((wq_completion)netns){+.+.}-{0:0}, at: process_sched=
uled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000204fc40 (net_cleanup_work){+.+.}-{0:0}, at: rcu_lock_acquire =
include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000204fc40 (net_cleanup_work){+.+.}-{0:0}, at: rcu_read_lock inc=
lude/linux/rcupdate.h:849 [inline]
 #1: ffffc9000204fc40 (net_cleanup_work){+.+.}-{0:0}, at: process_one_work =
kernel/workqueue.c:3487 [inline]
 #1: ffffc9000204fc40 (net_cleanup_work){+.+.}-{0:0}, at: process_scheduled=
_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffffffff91896288 (pernet_ops_rwsem){++++}-{4:4}, at: cleanup_net+0xf5/=
0x810 net/core/net_namespace.c:684
 #3: ffffffff918a51a0 (rtnl_mutex){+.+.}-{4:4}, at: default_device_exit_bat=
ch+0xf3/0x920 net/core/dev.c:13668
 #4: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_lock_acquir=
e include/linux/srcu.h:249 [inline]
 #4: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_read_lock+0=
x27/0x60 include/linux/srcu.h:365
locks held by kworker/u8:5/98: 3, on CPU#1:
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000206fc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000206fc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000206fc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000206fc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff88807e6a0820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_const=
ructor include/net/cfg80211.h:7065 [inline]
 #2: ffff88807e6a0820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_wo=
rk+0xb4/0x430 net/wireless/core.c:595
locks held by kworker/u8:6/160: 3, on CPU#1:
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90002e47c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90002e47c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90002e47c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90002e47c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff888057e20820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_const=
ructor include/net/cfg80211.h:7065 [inline]
 #2: ffff888057e20820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_wo=
rk+0xb4/0x430 net/wireless/core.c:595
locks held by kworker/u8:7/167: 3, on CPU#1:
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90002e87c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90002e87c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90002e87c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90002e87c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff88805b170820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_const=
ructor include/net/cfg80211.h:7065 [inline]
 #2: ffff88805b170820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_wo=
rk+0xb4/0x430 net/wireless/core.c:595
locks held by kworker/0:2/974: 3, on CPU#0:
 #0: ffff8880589bc548 ((wq_completion)wg-kex-wg1#10){+.+.}-{0:0}, at: rcu_l=
ock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff8880589bc548 ((wq_completion)wg-kex-wg1#10){+.+.}-{0:0}, at: rcu_r=
ead_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff8880589bc548 ((wq_completion)wg-kex-wg1#10){+.+.}-{0:0}, at: proce=
ss_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff8880589bc548 ((wq_completion)wg-kex-wg1#10){+.+.}-{0:0}, at: proce=
ss_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90004bb7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 =
[inline]
 #1: ffffc90004bb7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [in=
line]
 #1: ffffc90004bb7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inli=
ne]
 #1: ffffc90004bb7c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/wo=
rkqueue.c:3606
 #2: ffff888033711440 (&wg->static_identity.lock){++++}-{4:4}, at: wg_noise=
_handshake_consume_initiation+0x1a2/0x9b0 drivers/net/wireguard/noise.c:598
locks held by kworker/u8:9/1027: 3, on CPU#1:
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90004dafc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90004dafc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90004dafc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90004dafc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff88805b330820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_const=
ructor include/net/cfg80211.h:7065 [inline]
 #2: ffff88805b330820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_wo=
rk+0xb4/0x430 net/wireless/core.c:595
locks held by kworker/u8:10/1855: 3, on CPU#1:
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000613fc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000613fc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000613fc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000613fc40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff8880374a0820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_const=
ructor include/net/cfg80211.h:7065 [inline]
 #2: ffff8880374a0820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_wo=
rk+0xb4/0x430 net/wireless/core.c:595
locks held by kworker/R-bat_e/3236: 3, on CPU#0:
 #0: ffff88803408e148 ((wq_completion)bat_events){+.+.}-{0:0}, at: rcu_lock=
_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88803408e148 ((wq_completion)bat_events){+.+.}-{0:0}, at: rcu_read=
_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88803408e148 ((wq_completion)bat_events){+.+.}-{0:0}, at: process_=
one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88803408e148 ((wq_completion)bat_events){+.+.}-{0:0}, at: process_=
scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000d8e7c40 ((work_completion)(&(&bat_priv->tt.work)->work)){+.+.=
}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000d8e7c40 ((work_completion)(&(&bat_priv->tt.work)->work)){+.+.=
}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000d8e7c40 ((work_completion)(&(&bat_priv->tt.work)->work)){+.+.=
}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000d8e7c40 ((work_completion)(&(&bat_priv->tt.work)->work)){+.+.=
}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffffffff9035b520 (rcu_read_lock){....}-{1:3}, at: local_lock_acquire i=
nclude/linux/local_lock_internal.h:46 [inline]
 #2: ffffffff9035b520 (rcu_read_lock){....}-{1:3}, at: process_backlog+0x3d=
e/0x18b0 net/core/dev.c:6964
locks held by klogd/4996: 1, on CPU#1:
 #0: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_lock_acquir=
e include/linux/srcu.h:249 [inline]
 #0: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_read_lock+0=
x27/0x60 include/linux/srcu.h:365
locks held by udevd/5007: 2, on CPU#1:
 #0: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_lock_acquir=
e include/linux/srcu.h:249 [inline]
 #0: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_read_lock+0=
x27/0x60 include/linux/srcu.h:365
 #1: ffffffff9035b520 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire inc=
lude/linux/rcupdate.h:309 [inline]
 #1: ffffffff9035b520 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock includ=
e/linux/rcupdate.h:849 [inline]
 #1: ffffffff9035b520 (rcu_read_lock){....}-{1:3}, at: class_rcu_constructo=
r include/linux/rcupdate.h:1224 [inline]
 #1: ffffffff9035b520 (rcu_read_lock){....}-{1:3}, at: unwind_next_frame+0x=
8f/0x2550 arch/x86/kernel/unwind_orc.c:495
locks held by getty/5404: 2, last CPU#0:
 #0: ffff88803748e0a0 (&tty->ldisc_sem){++++}-{0:0}, at: tty_ldisc_ref_wait=
+0x25/0x70 drivers/tty/tty_ldisc.c:243
 #1: ffffc9000320b2e8 (&ldata->atomic_read_lock){+.+.}-{4:4}, at: n_tty_rea=
d+0x45a/0x1360 drivers/tty/n_tty.c:2211
locks held by kworker/1:3/5769: 3, on CPU#1:
 #0: ffff8880589bc548 ((wq_completion)wg-kex-wg1#10){+.+.}-{0:0}, at: rcu_l=
ock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff8880589bc548 ((wq_completion)wg-kex-wg1#10){+.+.}-{0:0}, at: rcu_r=
ead_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff8880589bc548 ((wq_completion)wg-kex-wg1#10){+.+.}-{0:0}, at: proce=
ss_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff8880589bc548 ((wq_completion)wg-kex-wg1#10){+.+.}-{0:0}, at: proce=
ss_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90003677c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 =
[inline]
 #1: ffffc90003677c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [in=
line]
 #1: ffffc90003677c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inli=
ne]
 #1: ffffc90003677c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/wo=
rkqueue.c:3606
 #2: ffff888033711440 (&wg->static_identity.lock){++++}-{4:4}, at: wg_noise=
_handshake_consume_initiation+0x1a2/0x9b0 drivers/net/wireguard/noise.c:598
locks held by kworker/0:4/5816: 3, last CPU#0:
 #0: ffff88813fe62d48 ((wq_completion)events){+.+.}-{0:0}, at: rcu_lock_acq=
uire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fe62d48 ((wq_completion)events){+.+.}-{0:0}, at: rcu_read_loc=
k include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fe62d48 ((wq_completion)events){+.+.}-{0:0}, at: process_one_=
work kernel/workqueue.c:3487 [inline]
 #0: ffff88813fe62d48 ((wq_completion)events){+.+.}-{0:0}, at: process_sche=
duled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc900035c7c40 (deferred_process_work){+.+.}-{0:0}, at: rcu_lock_acq=
uire include/linux/rcupdate.h:309 [inline]
 #1: ffffc900035c7c40 (deferred_process_work){+.+.}-{0:0}, at: rcu_read_loc=
k include/linux/rcupdate.h:849 [inline]
 #1: ffffc900035c7c40 (deferred_process_work){+.+.}-{0:0}, at: process_one_=
work kernel/workqueue.c:3487 [inline]
 #1: ffffc900035c7c40 (deferred_process_work){+.+.}-{0:0}, at: process_sche=
duled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffffffff918a51a0 (rtnl_mutex){+.+.}-{4:4}, at: switchdev_deferred_proc=
ess_work+0xe/0x20 net/switchdev/switchdev.c:104
locks held by syz-executor/5835: 2, on CPU#1:
 #0: ffff888033908ce0 (&xt[i].mutex){+.+.}-{4:4}, at: xt_find_table_lock+0x=
55/0x400 net/netfilter/x_tables.c:1336
 #1: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_lock_acquir=
e include/linux/srcu.h:249 [inline]
 #1: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_read_lock+0=
x27/0x60 include/linux/srcu.h:365
locks held by syz-executor/5854: 1, last CPU#1:
 #0: ffff8880339082e0 (&xt[i].mutex){+.+.}-{4:4}, at: xt_find_target+0x88/0=
x260 net/netfilter/x_tables.c:257
locks held by kworker/0:6/5991: 4, on CPU#0:
 #0: ffff888056663948 ((wq_completion)wg-kex-wg2#6){+.+.}-{0:0}, at: rcu_lo=
ck_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888056663948 ((wq_completion)wg-kex-wg2#6){+.+.}-{0:0}, at: rcu_re=
ad_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888056663948 ((wq_completion)wg-kex-wg2#6){+.+.}-{0:0}, at: proces=
s_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff888056663948 ((wq_completion)wg-kex-wg2#6){+.+.}-{0:0}, at: proces=
s_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90003747c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 =
[inline]
 #1: ffffc90003747c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [in=
line]
 #1: ffffc90003747c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inli=
ne]
 #1: ffffc90003747c40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/wo=
rkqueue.c:3606
 #2: ffff888077c91440 (&wg->static_identity.lock){++++}-{4:4}, at: wg_noise=
_handshake_create_response+0x14e/0x9f0 drivers/net/wireguard/noise.c:678
 #3: ffff88802c99e640 (&handshake->lock){++++}-{4:4}, at: wg_noise_handshak=
e_create_response+0x15f/0x9f0 drivers/net/wireguard/noise.c:679
locks held by kworker/0:8/6126: 4, on CPU#0:
 #0: ffff88813fe62d48 ((wq_completion)events){+.+.}-{0:0}, at: rcu_lock_acq=
uire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fe62d48 ((wq_completion)events){+.+.}-{0:0}, at: rcu_read_loc=
k include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fe62d48 ((wq_completion)events){+.+.}-{0:0}, at: process_one_=
work kernel/workqueue.c:3487 [inline]
 #0: ffff88813fe62d48 ((wq_completion)events){+.+.}-{0:0}, at: process_sche=
duled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc900039c7c40 ((work_completion)(&ht->run_work)){+.+.}-{0:0}, at: r=
cu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc900039c7c40 ((work_completion)(&ht->run_work)){+.+.}-{0:0}, at: r=
cu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc900039c7c40 ((work_completion)(&ht->run_work)){+.+.}-{0:0}, at: p=
rocess_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc900039c7c40 ((work_completion)(&ht->run_work)){+.+.}-{0:0}, at: p=
rocess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff88807ed91830 (&ht->mutex#9){+.+.}-{4:4}, at: rht_deferred_worker+0=
x42/0x2040 lib/rhashtable.c:436
 #3: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_lock_acquir=
e include/linux/srcu.h:249 [inline]
 #3: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_read_lock+0=
x27/0x60 include/linux/srcu.h:365
locks held by syz-executor/11890: 2, on CPU#1:
 #0: ffff8880339082e0 (&xt[i].mutex){+.+.}-{4:4}, at: xt_find_table_lock+0x=
55/0x400 net/netfilter/x_tables.c:1336
 #1: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_lock_acquir=
e include/linux/srcu.h:249 [inline]
 #1: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_read_lock+0=
x27/0x60 include/linux/srcu.h:365
locks held by syz-executor/12490: 2, last CPU#1:
 #0: ffffffff91e06818 (&ops->srcu#2){.+.+}-{0:0}, at: rcu_lock_acquire incl=
ude/linux/rcupdate.h:309 [inline]
 #0: ffffffff91e06818 (&ops->srcu#2){.+.+}-{0:0}, at: rcu_read_lock include=
/linux/rcupdate.h:849 [inline]
 #0: ffffffff91e06818 (&ops->srcu#2){.+.+}-{0:0}, at: rtnl_link_ops_get+0x2=
3/0x250 net/core/rtnetlink.c:598
 #1: ffffffff918a51a0 (rtnl_mutex){+.+.}-{4:4}, at: rtnl_lock net/core/rtne=
tlink.c:80 [inline]
 #1: ffffffff918a51a0 (rtnl_mutex){+.+.}-{4:4}, at: rtnl_nets_lock net/core=
/rtnetlink.c:366 [inline]
 #1: ffffffff918a51a0 (rtnl_mutex){+.+.}-{4:4}, at: rtnl_newlink+0xc1d/0x1c=
30 net/core/rtnetlink.c:4251
locks held by syz.0.3203/12674: 1, last CPU#0:
 #0: ffffffff918a51a0 (rtnl_mutex){+.+.}-{4:4}, at: tun_detach drivers/net/=
tun.c:668 [inline]
 #0: ffffffff918a51a0 (rtnl_mutex){+.+.}-{4:4}, at: tun_chr_close+0x62/0x1e=
0 drivers/net/tun.c:3691
locks held by rm/12675: 1, on CPU#1:
 #0: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_lock_acquir=
e include/linux/srcu.h:249 [inline]
 #0: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_read_lock+0=
x27/0x60 include/linux/srcu.h:365
locks held by kworker/u8:8/12676: 3, on CPU#1:
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: rcu_=
read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88813fea4148 ((wq_completion)events_unbound){+.+.}-{0:0}, at: proc=
ess_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc90008247c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc90008247c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc90008247c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc90008247c40 ((work_completion)(&rdev->wiphy_work)){+.+.}-{0:0}, a=
t: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #2: ffff88805b160820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: class_wiphy_const=
ructor include/net/cfg80211.h:7065 [inline]
 #2: ffff88805b160820 (&rdev->wiphy.mtx){+.+.}-{4:4}, at: cfg80211_wiphy_wo=
rk+0xb4/0x430 net/wireless/core.c:595
locks held by kworker/u8:11/12677: 4, last CPU#1:
 #0: ffff888035b22948 ((wq_completion)wg-kex-wg2#5){+.+.}-{0:0}, at: rcu_lo=
ck_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888035b22948 ((wq_completion)wg-kex-wg2#5){+.+.}-{0:0}, at: rcu_re=
ad_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888035b22948 ((wq_completion)wg-kex-wg2#5){+.+.}-{0:0}, at: proces=
s_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff888035b22948 ((wq_completion)wg-kex-wg2#5){+.+.}-{0:0}, at: proces=
s_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000689fc40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000689fc40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000689fc40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000689fc40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:360=
6
 #2: ffff888077c91440 (&wg->static_identity.lock){++++}-{4:4}, at: wg_noise=
_handshake_create_initiation+0x12e/0x810 drivers/net/wireguard/noise.c:529
 #3: ffff88802c99e640 (&handshake->lock){++++}-{4:4}, at: wg_noise_handshak=
e_create_initiation+0x13f/0x810 drivers/net/wireguard/noise.c:530
locks held by kworker/u8:12/12679: 4, on CPU#1:
 #0: ffff888035ef2148 ((wq_completion)wg-kex-wg0#3){+.+.}-{0:0}, at: rcu_lo=
ck_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff888035ef2148 ((wq_completion)wg-kex-wg0#3){+.+.}-{0:0}, at: rcu_re=
ad_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff888035ef2148 ((wq_completion)wg-kex-wg0#3){+.+.}-{0:0}, at: proces=
s_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff888035ef2148 ((wq_completion)wg-kex-wg0#3){+.+.}-{0:0}, at: proces=
s_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000688fc40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc9000688fc40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc9000688fc40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inline]
 #1: ffffc9000688fc40 ((work_completion)(&peer->transmit_handshake_work)){+=
.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:360=
6
 #2: ffff8880338cd440 (&wg->static_identity.lock){++++}-{4:4}, at: wg_noise=
_handshake_create_initiation+0x12e/0x810 drivers/net/wireguard/noise.c:529
 #3: ffff88802c99d270 (&handshake->lock){++++}-{4:4}, at: wg_noise_handshak=
e_create_initiation+0x13f/0x810 drivers/net/wireguard/noise.c:530
locks held by syz-executor/12681: 2, on CPU#1:
 #0: ffff88807e905900 (&mm->mmap_lock){++++}-{4:4}, at: mmap_read_lock incl=
ude/linux/mmap_lock.h:616 [inline]
 #0: ffff88807e905900 (&mm->mmap_lock){++++}-{4:4}, at: mmap_read_lock_mayb=
e_expand+0xca/0x400 mm/mmap.c:1691
 #1: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_lock_acquir=
e include/linux/srcu.h:249 [inline]
 #1: ffffffff904b8a10 (remove_cache_srcu){.+.+}-{0:0}, at: srcu_read_lock+0=
x27/0x60 include/linux/srcu.h:365
locks held by kworker/1:6/12682: 3, on CPU#1:
 #0: ffff88805aa92d48 ((wq_completion)wg-kex-wg1#8){+.+.}-{0:0}, at: rcu_lo=
ck_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff88805aa92d48 ((wq_completion)wg-kex-wg1#8){+.+.}-{0:0}, at: rcu_re=
ad_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff88805aa92d48 ((wq_completion)wg-kex-wg1#8){+.+.}-{0:0}, at: proces=
s_one_work kernel/workqueue.c:3487 [inline]
 #0: ffff88805aa92d48 ((wq_completion)wg-kex-wg1#8){+.+.}-{0:0}, at: proces=
s_scheduled_works+0x99a/0x16c0 kernel/workqueue.c:3606
 #1: ffffc9000b25fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_lock_acquire include/linux/rcupdate.h:309 =
[inline]
 #1: ffffc9000b25fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: rcu_read_lock include/linux/rcupdate.h:849 [in=
line]
 #1: ffffc9000b25fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_one_work kernel/workqueue.c:3487 [inli=
ne]
 #1: ffffc9000b25fc40 ((work_completion)(&({ do { const void __attribute__(=
(btf_type_tag("percpu"))) *__vpp_verify =3D (typeof((worker) + 0))((void *)=
0); (void)__vpp_verify; } while (0); ((typeof((__typeof_unqual__(*((worker)=
)) *)(( unsigned long)((worker)))))((unsigned long)((__typeof_unqual__(*((w=
orker))) *)(( unsigned long)((worker)))) + (((__per_cpu_offset[(cpu)])))));=
 })->work)){+.+.}-{0:0}, at: process_scheduled_works+0x99a/0x16c0 kernel/wo=
rkqueue.c:3606
 #2: ffff88802c991440 (&wg->static_identity.lock){++++}-{4:4}, at: wg_noise=
_handshake_consume_initiation+0x1a2/0x9b0 drivers/net/wireguard/noise.c:598

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

NMI backtrace for cpu 1
CPU: 1 UID: 0 PID: 38 Comm: khungtaskd Not tainted syzkaller #0 PREEMPT(ful=
l)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 nmi_cpu_backtrace+0x274/0x2d0 lib/nmi_backtrace.c:123
 nmi_trigger_cpumask_backtrace+0x17d/0x390 lib/nmi_backtrace.c:66
 trigger_all_cpu_backtrace include/linux/nmi.h:164 [inline]
 __sys_info lib/sys_info.c:157 [inline]
 sys_info+0x135/0x170 lib/sys_info.c:165
 check_hung_uninterruptible_tasks kernel/hung_task.c:377 [inline]
 watchdog+0x1073/0x10f0 kernel/hung_task.c:598
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
Sending NMI from CPU 1 to CPUs 0:
NMI backtrace for cpu 0
CPU: 0 UID: 0 PID: 3236 Comm: kworker/R-bat_e Not tainted syzkaller #0 PREE=
MPT(full)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
Workqueue: bat_events batadv_tt_purge
RIP: 0010:match_held_lock+0x2/0x120 kernel/locking/lockdep.c:5356
Code: 0f b9 3a 90 31 db 48 89 d8 5b 41 5e 41 5f c3 cc cc cc cc cc 0f 1f 40 =
00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 41 57 <41> 56 53 bb 01 0=
0 00 00 48 39 77 10 0f 84 c6 00 00 00 0f b7 47 22
RSP: 0018:ffffc900000072a0 EFLAGS: 00000083
RAX: 0000000000000004 RBX: ffff8880335f6a58 RCX: 8000000000000101
RDX: 8000000000000100 RSI: ffffffff918a51a0 RDI: ffff8880335f6a58
RBP: 00000000ffffffff R08: 0000000000000100 R09: ffffc90000007630
R10: ffffc90000007480 R11: fffff52000000e92 R12: 0000000000000246
R13: ffff8880335f5e80 R14: ffffffff918a51a0 R15: 0000000000000001
FS:  0000000000000000(0000) GS:ffff888123174000(0000) knlGS:000000000000000=
0
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fdf1410a000 CR3: 0000000059246000 CR4: 00000000003526f0
Call Trace:
 <IRQ>
 __lock_is_held kernel/locking/lockdep.c:5654 [inline]
 lock_is_held_type+0x89/0x150 kernel/locking/lockdep.c:6016
 lock_is_held include/linux/lockdep.h:249 [inline]
 lockdep_rtnl_is_held+0x1b/0x40 net/core/rtnetlink.c:182
 __in6_dev_get include/net/addrconf.h:361 [inline]
 ip6_ignore_linkdown+0x4f/0x140 include/net/addrconf.h:470
 find_match+0x9c/0xb40 net/ipv6/route.c:821
 __find_rr_leaf+0x243/0x740 net/ipv6/route.c:910
 find_rr_leaf net/ipv6/route.c:931 [inline]
 rt6_select net/ipv6/route.c:975 [inline]
 fib6_table_lookup+0x3c6/0xae0 net/ipv6/route.c:2275
 ip6_pol_route+0x233/0x17e0 net/ipv6/route.c:2312
 pol_lookup_func include/net/ip6_fib.h:673 [inline]
 fib6_rule_lookup+0x4ee/0x6b0 net/ipv6/fib6_rules.c:123
 ip6_route_input_lookup net/ipv6/route.c:2385 [inline]
 ip6_route_input+0x78d/0xb20 net/ipv6/route.c:2688
 ip6_rcv_finish+0x141/0x280 net/ipv6/ip6_input.c:120
 NF_HOOK+0x336/0x3c0 include/linux/netfilter.h:325
 __netif_receive_skb_one_core net/core/dev.c:6504 [inline]
 __netif_receive_skb net/core/dev.c:6617 [inline]
 process_backlog+0x795/0x18b0 net/core/dev.c:6968
 __napi_poll+0xaa/0x330 net/core/dev.c:8069
 napi_poll net/core/dev.c:8132 [inline]
 net_rx_action+0x61d/0xf50 net/core/dev.c:8289
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 do_softirq+0x77/0xd0 kernel/softirq.c:569
 </IRQ>
 <TASK>
 __local_bh_enable_ip+0x100/0x140 kernel/softirq.c:473
 spin_unlock_bh include/linux/spinlock.h:407 [inline]
 batadv_tt_local_purge+0x2d3/0x360 net/batman-adv/translation-table.c:2092
 batadv_tt_purge+0x35/0xa40 net/batman-adv/translation-table.c:4610
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
 rescuer_thread+0x84a/0x12a0 kernel/workqueue.c:3831
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
net_ratelimit: 15219 callbacks suppressed
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:62:cf:a4:88:87:d1, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:8e:b2:a2:56:88:64, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:1b, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:1b, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:1b, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:1b, vlan:0)
net_ratelimit: 14903 callbacks suppressed
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:62:cf:a4:88:87:d1, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:62:cf:a4:88:87:d1, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:1b, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:7a:a7:3a:9d:55:da, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:1b, vlan:0)
