Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124508;
	b=JmVvUNQfBl4yhZb8NwHPDF9VWxDQtMoSJlKHISAy3rwQ2j4Z9aSNYMJDwv6Y8QjIgbX3
	 tGqrQk+L+0szVMYHyI3S6M+wdeX1ustFVWQbA13UP72D1QMqefw0Ta9OIIAf6hy0I8oiW
	 FUeVAwlXXUhkf/64BCUP1xWkn3FcrAvmJoV9bYw3+zVEK6mLv2l5vf+K57RJoOYqLSmHQ
	 5z+XWIduBqS+6A/CIoA1MRGGjrL/A/7zW0AEhjMML7zKBXzP/c+umXyA0+6TcPUHdxXrS
	 K0/hWk2BZLwich2+W9Lnfmt9FIeunjufb22qDOObllMz+mqjJZj5JP3IyDKxDodoq4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124508;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=I9V0G9iTtaxhg1DGG6Ap/OmoWQYIB5D/qc+u+mWECDs=;
	b=LH6geUrav57+igr3XKo/TxBsHKd0xHhL9nE0WbYCESN+Xtyp4Lmt4aoISQcQD1eyX4CE
	 z18JGlj+HkvKVoaLze0WB91fLh78mzgCteZ1ScCl04XTvY3kvTaHgzRvlXsub9a4KJbiO
	 hKS2GJ4X5Kr9qIpis37lIAp14/XkrdCIEdL/uOWg3+UbpLK1dwww134MdLMNwqaUBOcax
	 uKz9jv/qhEzE+t/yiraf8W2/Shn612ZmWvKCj5aFHdzbCeoRqDWb4QDCxzyQ/gjWc9un/
	 YmmyZqI9ntp9hB/4360ZZSs4gKLJ3pLMOhd1zsMkybcIGs9k1VqmrLXGF27uqZial2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF62606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-51cddc2451aso888803b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:01:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124507; x=1798729307;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I9V0G9iTtaxhg1DGG6Ap/OmoWQYIB5D/qc+u+mWECDs=;
        b=xHosprSYwMp9NgApheZKS5oXx/Q7B8Rkn1S3NrBVQjQockDVSDn1fO1bSlbQKyp5rK
         OD9tfz9Rq5TwYGYcuXk8DHKiPskMKFlAWjrew/27I4t+IXC+NFZ25FOGYuaFgUWJ6ai8
         UCIMTHNqFyiSVv/Hof76ZooFBm7x/RR59TlMApQd2tahaxqueyPMOkR1imLSCfvguYga
         CCK8royS+CV7WHbY4O7DSLDDwFsMHHKnbboC3gd0SzrTHJ+LHO4HfauWVB3P1zbnuj/s
         TggRCrgTntDHhYXGTkUh0sxs82fIu1LjG5f45VIAbi/yT2l5lxPk8fpdsj5hA8Zrn9sk
         qKBw==
X-Forwarded-Encrypted: i=1; AL+hErGcZfOsscxqJMI9wcRdcWEVaQkG0TqxDsTW57JVOSKnoD4E02pmPzmAoZToDqh3BNq704BdjeppOg7ISIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG02l8DETjiF6ReXJwWcPDaCAAJsvG6mljQR2y6w5jVrphbqUQf
	0Hy70BJqzcAIA7CM47zTBHXg/iA8WuGm2lQuYpxJ2QJsO3IDjWTlcf4NJNMbrSCXcz1KOVtWCnG
	gXMSYcvi5tyfATchtx1YtAEGQ/hi88FH7nUKrrdyYzEEXlrY+pFYBUurj5VI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:68c:20b0:58d:bb1:e725 with SMTP id
 5614622812f47-58d0bb1eed1mr711418b6e.32.1798124507436; Thu, 24 Dec 2026
 07:01:47 -0800 (PST)
Date: Thu, 24 Dec 2026 07:01:47 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d33db.c821cf8b.1dec71.0004.GAE@google.com>
Subject: [syzbot] [udf?] WARNING in udf_truncate_extents (2)
From: syzbot <syzbot+0969bfaa0d6994c4c43a@syzkaller.appspotmail.com>
To: jack@suse.com, jack@suse.cz, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c912c0c963de Merge tag 'for-linus' of git://git.kernel.org..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=107f314b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=7f5d17eb5b43388b
dashboard link: https://syzkaller.appspot.com/bug?extid=0969bfaa0d6994c4c43a
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=1453bf6d580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-c912c0c9.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/18fd7afda546/vmlinux-c912c0c9.xz
kernel image: https://storage.googleapis.com/syzbot-assets/2ea0907a96f3/bzImage-c912c0c9.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/07864527f0d4/mount_1.gz

The issue was bisected by AI to:

commit 7e49b6f2480cb9a9e7322a91592e56a5c85361f5
Author: Jan Kara <jack@suse.cz>
Date:   Thu Oct 21 22:30:26 2010 +0000

    udf: Convert UDF to new truncate calling sequence

reasoning:      https://syzkaller.appspot.com/ai_job?id=e15d1fb4-a26d-48e7-8720-c608120a08d8

AI-generated root cause summary:
`udf_read_inode()` in `fs/udf/inode.c` loads `inode->i_size` from
`fe->informationLength` and initializes `iinfo->i_lenExtents = inode->i_size`
without validating that the inode's allocation descriptors cover that size. When
`truncate()` shrinks such an inode to a `newsize` that is still larger than the
actual total extent length (`lbcount`) but smaller than the prior
`inode->i_size`, `udf_setsize()` updates `inode->i_size` via
`truncate_setsize()` and calls `udf_truncate_extents()`. `inode_bmap()` reaches
EOF (`ret == 0`) with a non-zero `offset` (`lbcount = 0x03ffffe200 <
0x20fffbfe00`), causing `udf_truncate_extents()` to compute a non-zero
`byte_offset` (`0x1cfffc1dfc`) and trigger `WARN_ON(byte_offset)` at
`fs/udf/truncate.c:225`. Furthermore, the early returns at
`fs/udf/truncate.c:220` and `fs/udf/truncate.c:226` omit `brelse(epos.bh)`,
leaking a `struct buffer_head` reference if `inode_bmap()` traversed an indirect
allocation extent block (`EXT_NEXT_EXTENT_ALLOCDESCS`).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=0969bfaa0d6994c4c43a

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+0969bfaa0d6994c4c43a@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 7e49b6f2480c ("udf: Convert UDF to new truncate calling sequence")

loop0: detected capacity change from 0 to 2048
UDF-fs: INFO Mounting volume 'LinuxUDF', timestamp 2022/11/22 14:59 (1000)
------------[ cut here ]------------
byte_offset
WARNING: fs/udf/truncate.c:225 at udf_truncate_extents+0xd79/0xef0 fs/udf/truncate.c:225, CPU#0: syz.0.433/7275
Modules linked in:
CPU: 0 UID: 0 PID: 7275 Comm: syz.0.433 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:udf_truncate_extents+0xd79/0xef0 fs/udf/truncate.c:225
Code: ac 66 11 48 3b 84 24 80 01 00 00 75 7a 44 89 f0 48 8d 65 d8 5b 41 5c 41 5d 41 5e 41 5f 5d e9 fe 04 99 08 cc e8 68 2e 4a fe 90 <0f> 0b 90 e9 67 ff ff ff 44 89 f9 80 e1 07 38 c1 0f 8c f3 f3 ff ff
RSP: 0018:ffffc90002c77840 EFLAGS: 00010293
RAX: ffffffff838043a8 RBX: 00000020fffbfffc RCX: ffff888037c9cb00
RDX: 0000000000000000 RSI: 0000001cbffc21fc RDI: 0000000000000000
RBP: ffffc90002c77a10 R08: ffff888037c9cb00 R09: 0000000000000002
R10: 0000000000000001 R11: 0000000000000000 R12: 0000001cbffc21fc
R13: 1ffff11008c16008 R14: 0000000000000000 R15: 0000001cbffc2000
FS:  00007ff43575e6c0(0000) GS:ffff88808a9b1000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f9e8e293ce0 CR3: 00000000510b1000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 udf_setsize+0x988/0xf50 fs/udf/inode.c:1326
 udf_setattr+0x412/0x6f0 fs/udf/file.c:238
 notify_change+0xd76/0x10a0 fs/attr.c:560
 do_truncate+0x1c2/0x250 fs/open.c:68
 vfs_truncate+0x4b7/0x540 fs/open.c:118
 ksys_truncate+0xf3/0x1c0 fs/open.c:142
 __do_sys_truncate fs/open.c:154 [inline]
 __se_sys_truncate fs/open.c:152 [inline]
 __x64_sys_truncate+0x5b/0x70 fs/open.c:152
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7ff4347a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ff43575e028 EFLAGS: 00000246 ORIG_RAX: 000000000000004c
RAX: ffffffffffffffda RBX: 00007ff434a35fa0 RCX: 00007ff4347a9c99
RDX: 0000000000000000 RSI: 00000020fffbfffc RDI: 0000200000000f00
RBP: 00007ff43483d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007ff434a36038 R14: 00007ff434a35fa0 R15: 00007fff3ec4c258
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
