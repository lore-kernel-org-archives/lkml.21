Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936531;
	b=rrDa88/Thm92mUrsFyRWFHwFJNSqXudrL7Kwm+jtmiqbSyhY+PZWLaiHRz6SBTNaWcEa
	 Ev5dbqWt3hzf/rCfWsCRKu2qOu6GTYer7isTvACnVnd2MqxyYidaC7W/jYJ7rsF3pE4NW
	 2L1TFf53aWHN2g+yOdYe/orlxjEZHISddhtPP3FK+ekj0TzOBeCUus7jGWytBrGQQ+sem
	 SMpAV7FtSy1/BPRZ7wjS2N5TPBmjUzo/yn3NYK0D6t+pE6rzCTpAHtr4zoFqfDmFlAUDJ
	 ZXsACsiDIxSuC6WwpljZ9aeY7uJ3OOvdCT8DAUnhNn8vE9rrC6V8eg+odfYfbZ9H7hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936531;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=wlIqT9l9pQG9nuFQXvNlxaD9Bgri/N+Od2e5UBz4/fY=;
	b=pFhXYD3lx2yRuOP9vNfUQQ977IVB833ccrgS810LwktZ2z0//MXHMhXD/Z3X9We/9ayf
	 9SO4um6EVOnQA/o/R053qB8ISMQasUrZVxVN1FTTPiJTZ62aYxAQyHE1AoCLwIQEx0k98
	 cULFXfzKw3O/FIs4GzJd42n+zDK0yMM2L4Wwm0a4evLO510NP5PegKM+8gnBr2EDv6lxe
	 1/csf2CbFueynyc0J9rABCEEoxvwnUJhXOCdAL0s1bNXSeRemAsTpoVkOUfhmfQyCUsqo
	 PnNKJUBfZBgC9EyRfDdW29O5Izq7ZK6b2IRBHmqPfPiGnzjY2Es4piZQOb81Xtyf4aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E27B606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E27B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-5866c498471so48923b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:48:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936530; x=1798541330;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlIqT9l9pQG9nuFQXvNlxaD9Bgri/N+Od2e5UBz4/fY=;
        b=G1Rk7NxhbiQxCkFvyxH/OeG+Si8v3KcFoz7AcusZrl2Bjn8NdD53lO7HDuEbfeq8Co
         s+KtJ+a0Vp0a1K6+rB2EhBifuqSuQrLSzIGkY3/XF+0OdTFyztvwPS00IOAjncdvcsjS
         Z+QMrhtxsnYJb1uMe/R2P98O/aFVQxk8C2uO3thkt0kR+R0vo4nJmWXwmJ9kHmMw92m8
         qyMqsb0T3oqHLUWRWmasdTyvocKW4d/cPOeNcpkH07Jx1c9Nk3AtA/6YfOWZ01cKU34Z
         Du1GG/V9VHlCfK5O+VWCVR83jUZWgoU0f6tUnnRrB8v8FouS4yj1vOUpvdod5+E68/+8
         YhBw==
X-Forwarded-Encrypted: i=1; AL+hErHfiG+fOdyMo+fD3I8CxgLXw/PeA9y/JT7zcWqgJTk9z0hNR43aBC2OTrAF/FjestbWv1HjqtHjtwZoHvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHor2P6jkbtakJ4NCBGaOs3i/V0fgFcveZ8sGBS3hwuMkIXaRp1
	k3LPjg4LONzYs57ExD6eVzNvkr8Yop/PDo+XKx9qohCwfamh4Shl/D1tiwL4qh6BHfkM406UzAH
	Fl7M9DZ9F3C5oBEwikeTdH7dcfCyge1fC9W0scqes6k57IMdKzQ8vQ/zBUG8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:178f:b0:580:36ec:ef68 with SMTP id
 5614622812f47-5899d9c154emr1201665b6e.24.1797936530265; Tue, 22 Dec 2026
 02:48:50 -0800 (PST)
Date: Tue, 22 Dec 2026 02:48:50 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2a5592.2b5b5d80.356c7.0a15.GAE@google.com>
Subject: [syzbot] [nilfs?] WARNING in nilfs_rename (3)
From: syzbot <syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, konishi.ryusuke@gmail.com, 
	konishi.ryusuke@lab.ntt.co.jp, linux-kernel@vger.kernel.org, 
	linux-nilfs@vger.kernel.org, slava@dubeyko.com, 
	syzkaller-bugs@googlegroups.com, torvalds@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    f0457033b41d Merge tag 'wq-for-7.5' of git://git.kernel.or..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=117227b5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=2d601ddc426e88da
dashboard link: https://syzkaller.appspot.com/bug?extid=dab3cb93879bd14d4b65
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=107a5a87580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=147a5a87580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-f0457033.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/6b13c115c068/vmlinux-f0457033.xz
kernel image: https://storage.googleapis.com/syzbot-assets/29ba5c3deb6b/bzImage-f0457033.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/29573cbeb998/mount_0.gz

The issue was bisected by AI to:

commit d25006523d0b9e49fd097b2e974e7c8c05bd7f54
Author: Ryusuke Konishi <konishi.ryusuke@lab.ntt.co.jp>
Date:   Tue Apr 7 02:01:34 2009 +0000

    nilfs2: pathname operations

reasoning:      https://syzkaller.appspot.com/ai_job?id=0b5b95c1-9084-4af8-b6ae-b3c6d11a11b6

AI-generated root cause summary:
In NILFS2, nilfs_read_inode_common() only rejects on-disk inodes with
i_links_count == 0 and fails to validate that directory inodes have i_nlink >=
2. When nilfs_rename() replaces an existing directory entry (new_inode), it
checks nilfs_empty_dir(new_inode) but does not validate new_inode->i_nlink
before calling drop_nlink(new_inode) twice when old_is_dir is true (lines
422-424). On a corrupted NILFS2 image containing an empty directory with i_nlink
== 1, the first drop_nlink() drops i_nlink to 0 (and increments
sb->s_remove_count), and the second drop_nlink() triggers WARN_ON(inode->i_nlink
== 0) at fs/inode.c:408 and underflows i_nlink to UINT_MAX.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=dab3cb93879bd14d4b65

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: d25006523d0b ("nilfs2: pathname operations")

------------[ cut here ]------------
inode->i_nlink == 0
WARNING: fs/inode.c:408 at drop_nlink+0xc5/0x110 fs/inode.c:408, CPU#0: syz.0.18/5814
Modules linked in:
CPU: 0 UID: 0 PID: 5814 Comm: syz.0.18 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:drop_nlink+0xc5/0x110 fs/inode.c:408
Code: c0 07 00 00 be 08 00 00 00 e8 87 a5 e3 ff f0 48 ff 83 c0 07 00 00 5b 41 5c 41 5e 41 5f 5d c3 cc cc cc cc cc e8 3c e8 68 ff 90 <0f> 0b 90 eb 81 44 89 f1 80 e1 07 80 c1 03 38 c1 0f 8c 5b ff ff ff
RSP: 0018:ffffc9000650f9f0 EFLAGS: 00010293
RAX: ffffffff82617104 RBX: ffff888044d9cd70 RCX: ffff888034c7a580
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: 0000000000000000 R08: ffffffff91bec57f R09: 1ffffffff237d8af
R10: dffffc0000000000 R11: fffffbfff237d8b0 R12: 1ffff110089b39b7
R13: ffff888044d9d990 R14: ffff888044d9cdb8 R15: dffffc0000000000
FS:  00007fc400bda6c0(0000) GS:ffff88808a9bf000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fe38eb40286 CR3: 000000005718b000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 nilfs_rename+0x4b0/0x8a0 fs/nilfs2/namei.c:424
 vfs_rename+0xdcd/0x1130 fs/namei.c:6333
 filename_renameat2+0x54e/0x9f0 fs/namei.c:6451
 __do_sys_renameat2 fs/namei.c:6480 [inline]
 __se_sys_renameat2+0x5a/0x2c0 fs/namei.c:6475
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fc3ffda9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fc400bda028 EFLAGS: 00000246 ORIG_RAX: 000000000000013c
RAX: ffffffffffffffda RBX: 00007fc400036190 RCX: 00007fc3ffda9c99
RDX: 0000000000000004 RSI: 00002000000000c0 RDI: 0000000000000005
RBP: 00007fc3ffe3d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000200000000100 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fc400036228 R14: 00007fc400036190 R15: 00007fff4f162a38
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
