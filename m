Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863606;
	b=E3QTk87ktABOJpy8GWHh/HckuAxB+f4yPt4Bf92nZz590WfnyQwhdYutfkQsq1ZuZ2iA
	 sJL8hzTQHiOj0/DUJd604jTGhrItO4DljsTcrXU+nFWy5JuSUErZ/JXzOX1XbFmtlmIq+
	 z0hpWVDGz64FGDC3FMJX+2IxGGEYeKwUczD8h7DtzCF/sHFvmmFd2BncppfG2Td4URFw8
	 psj4XaU3jtNuB91dHIEBsNHMe6IPzds2y8IvOZWTBfIKY7q4fh3LRbWz46JQ950Dl1AxI
	 DHOC//B2qXo9nBq/qp4jCqdsX4WRJaMQBxWiaNhzWi7BTK1sb7q8a9z4eRMELTVWG0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863606;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=4ERGI5WRxOEkV1SwWhLefNKNr67faZ5tfyuvQMg/dUg=;
	b=dxJFwoXEXS2SDsQi+G16J9P9csblh63aHrwowrKeqO8FFqFSDtnfRduGMRJd06VQkZTM
	 QsOE7TN0I/mRiC/UPzam+9V5JVZ4w8Q0oKBmL3zWgc8Q9UMijjGJ6fb+OLDSrdozSX8VK
	 xdK79VopO34mTJQ6f7bhHWNmhKmQPUm/UJKOGdmodiQbcvulsa0CKBWpILxtGGRbckTwE
	 yxfBoIjA6ODnEXy39DB2J3NblXpfNgcm38MKDFzSusX3o5cU6C4Q5Neb5pMvluWrT8j7F
	 B5spb+gs06cSqOEt3x201HAOroC1kFHOPFK+huZBg/6J3atrrXhFlq0A9it0UQKrFLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6727606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6727606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c734afb8deso160529b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:46:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863605; x=1797468405;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ERGI5WRxOEkV1SwWhLefNKNr67faZ5tfyuvQMg/dUg=;
        b=r/T7jvvWXJszLcDrdUNEPveL5AAfLxsnlN7YF7JkdbfLO4qjxXnWSMZkamrLLr7UW+
         2nJDwUvp+9/g4XnKIuv4d19Ry6llfwx7Co7LDKsCflnvMGG25Q0DZcjfWqaTQlFeyr4X
         sH3w4lo9rQ7mtUcrxde01oaYx5pXFrhQ/LUj1tRbRVvSrW27lD0dcvhawxa6tE5HiFC7
         Meuwz2x1K/ml1C/4iTNlstVEC9x85lWXg0KZ33oZyamr/HCNuCuRVrFj7IW1sq6a+kA7
         +37VXeqM2Z8Cp8Tlj/zjMN/mMUVwDxu6olOi+EP7dS7aQ9BGjY5tybeDQZkyI7jdWRno
         /kIg==
X-Forwarded-Encrypted: i=1; AL+hErE+28YVMWrNwFLHFFu/GqTmg3koDrRcjvdEKGHGzeLPf21wSEvtnO9YT1ivlpMUjh7JItu4wz0e7VhEWRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV/4aIJQfh41BN3UYyK7ZKw67eNflb0+R+L0EWg+p222yD3iac
	s9a+Zzn2wqPSG8pTdDBGy+KsJrIzK8zlMcxsGKc5MeXw/02ouqrZeI37QLkRLfV7KyHdjZmJWK3
	1jXMKPKyZ8IPWivLrCe8lkeIHr0zkwPJBypRpXW47WSiTHwqy8xacySLGNT8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fec:b0:4c3:7695:1177 with SMTP id
 5614622812f47-57f93b42231mr4613338b6e.6.1796863604885; Wed, 09 Dec 2026
 16:46:44 -0800 (PST)
Date: Wed, 09 Dec 2026 16:46:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b19f674.032c4f57.1554a0.0007.GAE@google.com>
Subject: [syzbot] [net?] general protection fault in napi_disable
From: syzbot <syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com>
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com, syzkaller-bugs@googlegroups.com, tianyi@cloudflare.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    e5aad2bdbbee Add linux-next specific files for 20261127
git tree:       git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
console output: https://syzkaller.appspot.com/x/log.txt?x=160148e9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=dd78c4df5859e446
dashboard link: https://syzkaller.appspot.com/bug?extid=7e247f00fa813c05826b
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=16a91b4d580000

The issue was bisected by AI to candidate commits (most relevant first):

commit 774a5a756d204000fb574f6b3c6064cad8ad787c
Author: Tianyi Gao <tianyi@cloudflare.com>
Date:   Sun Nov 15 19:35:27 2026 +0000

    veth: refactor NAPI enable paths

commit d3256efd8e8b234a6251e4d4580bd2c3c31fdc4c
Author: Paolo Abeni <pabeni@redhat.com>
Date:   Fri Apr 9 11:04:38 2021 +0000

    veth: allow enabling NAPI even without XDP

reasoning:      https://syzkaller.appspot.com/ai_job?id=d6a1ca8d-5a2b-461a-8f4e-41cddcdfe682

AI-generated root cause summary:
In drivers/net/veth.c, veth_gro_requested() checks dev->wanted_features &
NETIF_F_GRO instead of dev->features & NETIF_F_GRO (or an explicit NAPI state).
Ethtool feature-setting paths update dev->wanted_features before calling
__netdev_update_features() and leave dev->wanted_features set even if
ndo_set_features (veth_set_features()) fails. If enabling NETIF_F_GRO on an up
veth device fails inside veth_set_features() -> veth_napi_enable() ->
veth_napi_enable_range() (e.g., ENOMEM in veth_create_page_pool() or
ptr_ring_init()) before netif_napi_add_config() sets rq->xdp_napi.dev,
dev->features remains without NETIF_F_GRO while veth_gro_requested() returns
true. When the device is later closed (such as during cleanup_net), veth_close()
sees veth_gro_requested(dev) == true and calls veth_napi_del(), causing
napi_disable(&rq->xdp_napi) -> netdev_lock(n->dev) to dereference NULL.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=7e247f00fa813c05826b

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com

RBP: 0000000000000004 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000005
R13: 0000000000000003 R14: 00007ffdc140c6b0 R15: 00007f85ea6952e0
 </TASK>
veth0: set_features() failed (-12); wanted 0x0000612e4fdd49e9, left 0x0000612e4fdd09e9
Oops: general protection fault, probably for non-canonical address 0xdffffc00000001ce: 0000 [#1] SMP KASAN PTI
KASAN: null-ptr-deref in range [0x0000000000000e70-0x0000000000000e77]
CPU: 0 UID: 0 PID: 6056 Comm: syz-executor194 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
RIP: 0010:__mutex_lock_common kernel/locking/mutex.c:625 [inline]
RIP: 0010:__mutex_lock+0x143/0x15a0 kernel/locking/mutex.c:821
Code: c0 80 7a 3c 9c 48 c1 e8 03 0f b6 04 18 84 c0 0f 85 8d 12 00 00 83 3d eb f3 04 10 00 75 22 49 8d 7c 24 58 48 89 f8 48 c1 e8 03 <80> 3c 18 00 74 05 e8 e2 ab 15 f6 4d 39 64 24 58 0f 85 a0 11 00 00
RSP: 0018:ffffc90003417560 EFLAGS: 00010202
RAX: 00000000000001ce RBX: dffffc0000000000 RCX: ffffffff9c3c7a03
RDX: 0000000000000000 RSI: ffffffff8eccbc42 RDI: 0000000000000e70
RBP: ffffc900034176e8 R08: ffffc90003417667 R09: 0000000000000000
R10: ffffc90003417640 R11: fffff52000682ecd R12: 0000000000000e18
R13: 0000000000000000 R14: 1ffff92000682ec0 R15: 0000000000000000
FS:  000055557ce4e400(0000) GS:ffff888122eed000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ffdc140afd8 CR3: 000000007647e000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 netdev_lock include/linux/netdevice.h:2900 [inline]
 napi_disable+0x4e/0x80 net/core/dev.c:8023
 veth_napi_del_range+0xd7/0x4f0 drivers/net/veth.c:1103
 veth_napi_del drivers/net/veth.c:1130 [inline]
 veth_close+0x17a/0x1a0 drivers/net/veth.c:1409
 __dev_close_many+0x361/0x6e0 net/core/dev.c:1839
 __dev_close net/core/dev.c:1852 [inline]
 __dev_change_flags+0x3f5/0x820 net/core/dev.c:10136
 netif_change_flags+0x7c/0x1b0 net/core/dev.c:10203
 dev_change_flags+0x128/0x260 net/core/dev_api.c:68
 devinet_ioctl+0x966/0x1c50 net/ipv4/devinet.c:1189
 inet_ioctl+0x42a/0x560 net/ipv4/af_inet.c:1009
 sock_do_ioctl+0x101/0x320 net/socket.c:1328
 sock_ioctl+0x57a/0x7e0 net/socket.c:1449
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f85ea63626b
Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
RSP: 002b:00007ffdc140c5c0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007f85ea6952e0 RCX: 00007f85ea63626b
RDX: 00007ffdc140c620 RSI: 0000000000008914 RDI: 0000000000000004
RBP: 0000000000000004 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 0000000000000003 R14: 0000000000000000 R15: 00007f85ea6952e0
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:__mutex_lock_common kernel/locking/mutex.c:625 [inline]
RIP: 0010:__mutex_lock+0x143/0x15a0 kernel/locking/mutex.c:821
Code: c0 80 7a 3c 9c 48 c1 e8 03 0f b6 04 18 84 c0 0f 85 8d 12 00 00 83 3d eb f3 04 10 00 75 22 49 8d 7c 24 58 48 89 f8 48 c1 e8 03 <80> 3c 18 00 74 05 e8 e2 ab 15 f6 4d 39 64 24 58 0f 85 a0 11 00 00
RSP: 0018:ffffc90003417560 EFLAGS: 00010202
RAX: 00000000000001ce RBX: dffffc0000000000 RCX: ffffffff9c3c7a03
RDX: 0000000000000000 RSI: ffffffff8eccbc42 RDI: 0000000000000e70
RBP: ffffc900034176e8 R08: ffffc90003417667 R09: 0000000000000000
R10: ffffc90003417640 R11: fffff52000682ecd R12: 0000000000000e18
R13: 0000000000000000 R14: 1ffff92000682ec0 R15: 0000000000000000
FS:  000055557ce4e400(0000) GS:ffff888122eed000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ffdc140afd8 CR3: 000000007647e000 CR4: 00000000003526f0
----------------
Code disassembly (best guess):
   0:	c0 80 7a 3c 9c 48 c1 	rolb   $0xc1,0x489c3c7a(%rax)
   7:	e8 03 0f b6 04       	call   0x4b60f0f
   c:	18 84 c0 0f 85 8d 12 	sbb    %al,0x128d850f(%rax,%rax,8)
  13:	00 00                	add    %al,(%rax)
  15:	83 3d eb f3 04 10 00 	cmpl   $0x0,0x1004f3eb(%rip)        # 0x1004f407
  1c:	75 22                	jne    0x40
  1e:	49 8d 7c 24 58       	lea    0x58(%r12),%rdi
  23:	48 89 f8             	mov    %rdi,%rax
  26:	48 c1 e8 03          	shr    $0x3,%rax
* 2a:	80 3c 18 00          	cmpb   $0x0,(%rax,%rbx,1) <-- trapping instruction
  2e:	74 05                	je     0x35
  30:	e8 e2 ab 15 f6       	call   0xf615ac17
  35:	4d 39 64 24 58       	cmp    %r12,0x58(%r12)
  3a:	0f 85 a0 11 00 00    	jne    0x11e0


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
