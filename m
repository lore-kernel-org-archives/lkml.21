Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137517;
	b=Tqf7vJxB+/mxHIs16yO1ComSdnjO+Hj6Xa6sm/Sz5iRiwZFszxpvDkymOLg9Wwwuy2T3
	 W/bUjy4IISOcnlxeA49s5bi5GxBUSyDc1MNxF3UDI5LbaUo991CfqrDw2lFymynXji6RB
	 PLic+TIXIaPG3XpQfbQDeo7CNA725v5+/9wJg1uzO+oemg7eBSS8QwUKAVQD/B1HmGTXI
	 Zay+V1r3lt9SRU9kkYonJ+vedPnFUUq6gWecBlsyDtf5m+sxOO9gXlrlqMpz7qS7r8zGL
	 T5mW/91LGxoImVQOWqfbOP3ghWNtutzq5LsjOyBo+fAewvT/2ZJg4s1wE5TIq+F5iLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137517;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=3KawXASwJ+ulFk46E/xfBO0RZNPUqcRu0+jJOlbmiBI=;
	b=p+QNVnM3mN2RWsVwRecIbal1i5DHAeXkzPLUhKkPZzmmBsm+/6oMCzC4+qXIfOkpWspK
	 +wvM7JpoURC2Q5N34X+SqeBNK5gEVQBBcqa5r4tCGTvrKPpU1y2hn6Do+OJVIklynR3h/
	 /NjgQ65w1PscQeLFINrwbrdML4DXPF+VsiNJjnG5UMRkHD3AkGUPOhMV/vlKF6NRXMRgs
	 NkAGA/bdBsEwymBSZGBPpOLGX4ItmQgavqTlqPwCkFDJM15w9XuBur+w7gp6TX/oTPnQx
	 6NA0VmuDVvIqmn7WvC1LuGjCqByZtaxnpI9R0aKFjLe/6lvrHyZAz/ayYWfi04QfkTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88351606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88351606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86661faedc9so2937499a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:38:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137516; x=1798742316;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3KawXASwJ+ulFk46E/xfBO0RZNPUqcRu0+jJOlbmiBI=;
        b=BRzG9xTIicGj9LO1rn0s2AEKn4d0oW3RcpuVIqYp5VgtK+AyRdyhrrhHnZ+KNLCVKk
         6tZmI/fbV6uMHJKqy01qcXTANpEifGa5iT2uSSkyvqomxAcpHBRETu4j8MwZzB5rn3lw
         S9w8T6o2Eg0Bc9FtSM2+JA+URM/imOtZ7fB+2h6tWThqS8mvQcyHjCRjPR2m6VYrqe3i
         6s8Xt5G9YYKbgpEJZlyrWSRANDGZ35dl5cYmzZ0GEar2sYXVKwUUHII8R0YIYGtMmSTn
         g3q+9EJCQClHy/m5UHwOIM7s8Oa4ZLlX/8illtWBoDtYmRi3s66FWk4Fly+qaaXVlR0u
         IZKA==
X-Forwarded-Encrypted: i=1; AL+hErGtSm/6zKS83g/+M/kH/K/m79//joBIzPBWWjTmbtxd2mXdbZXFL12Pgjm5f4ob0n117njDKBq0h+/Ty6g=@vger.kernel.org
X-Gm-Message-State: AB4q+uECGRR1lxwZw/jd7ts5ectKqP6iHNsLOgxNyPqD2PCf9AA8+req
	NdH0MnOdGoeGDPlmwOWodPXzFLacAQpz92jyNhiGGAW16YJZoGcY31v79mSBMBOYVW+hdhaU979
	sYVQYqcxJSfVM9RE+BACtmLd8QsA0OVYHLxUqIFFInbVPYU7E9Km4IQg/1as=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f54:b0:53a:65aa:152e with SMTP id
 5614622812f47-589a31499d7mr8556362b6e.35.1798137516558; Thu, 24 Dec 2026
 10:38:36 -0800 (PST)
Date: Thu, 24 Dec 2026 10:38:36 -0800
In-Reply-To: <6b2d33db.c821cf8b.1dec71.0004.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d66ac.c835f8c0.2fdb71.0015.GAE@google.com>
Subject: Re: [syzbot] [udf?] WARNING in udf_truncate_extents (2)
From: syzbot <syzbot+0969bfaa0d6994c4c43a@syzkaller.appspotmail.com>
To: jack@suse.com, jack@suse.cz, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    19ccdec18fd3 Merge tag 'for-v7.5' of git://git.kernel.org/..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=17097f6d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e5f22949337dd194
dashboard link: https://syzkaller.appspot.com/bug?extid=0969bfaa0d6994c4c43a
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=13d5a7b5580000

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
WARNING: fs/udf/truncate.c:225 at udf_truncate_extents+0xd79/0xef0 fs/udf/truncate.c:225, CPU#0: syz.0.76/6396
Modules linked in:
CPU: 0 UID: 0 PID: 6396 Comm: syz.0.76 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:udf_truncate_extents+0xd79/0xef0 fs/udf/truncate.c:225
Code: 6a 78 11 48 3b 84 24 80 01 00 00 75 7a 44 89 f0 48 8d 65 d8 5b 41 5c 41 5d 41 5e 41 5f 5d c3 cc cc cc cc cc e8 e8 4e 33 fe 90 <0f> 0b 90 e9 67 ff ff ff 44 89 f9 80 e1 07 38 c1 0f 8c f3 f3 ff ff
RSP: 0018:ffffc9000ec77820 EFLAGS: 00010293
RAX: ffff888034190000 RBX: 00000020fffbfffc RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000001cbffc21fc RDI: 0000000000000000
RBP: ffffc9000ec779f0 R08: ffff888034190000 R09: 0000000000000002
R10: 0000000000000001 R11: 0000000000000000 R12: 0000001cbffc21fc
R13: 1ffff11008c11008 R14: 0000000000000000 R15: 0000001cbffc2000
FS:  00007f39b7dcd6c0(0000) GS:ffff88808a724000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000000000000000 CR3: 0000000050266000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 udf_setsize+0xa6d/0x1090 fs/udf/inode.c:1331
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
RIP: 0033:0x7f39b6fa9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f39b7dcd028 EFLAGS: 00000246 ORIG_RAX: 000000000000004c
RAX: ffffffffffffffda RBX: 00007f39b7235fa0 RCX: 00007f39b6fa9c99
RDX: 0000000000000000 RSI: 00000020fffbfffc RDI: 0000200000000f00
RBP: 00007f39b703d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f39b7236038 R14: 00007f39b7235fa0 R15: 00007ffd1d9ca458
 </TASK>
