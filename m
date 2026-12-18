Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617613;
	b=o7yjMiCjR1JigTi3qaAc/8Bnn3B0+TDN+9/Y0Wy3JV6yaOVZknAO1960k2VAOATLdY/o
	 /KOaVulGOJF9T7LaGZ+qBBXAjqad6OpPt5/pvmPKdsif5Ef1MY8LopwyzfoT1jlpEd0Qx
	 0LP/xfPZgcFbS98NrjagyA1QxI9E6Hpb7l/Us/7LxjbKlMoqKTwJAdgZmT7B4Q32jUuNT
	 FTjS8So48CXweO8SqrqsJXty9ui0ipIGSzki7G6fQuNPm3GclPbvQWvs02ADzQur0qS1U
	 MB924T21+vBekJQLZsimykJrULNFCYDFde+QGv9gIf1hOew1L4D7gQqgVHrih3x1ing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617613;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=Iue9zA8yzzHdNhVUA2cbZXzItpYpObVK/Yajy3WuhqA=;
	b=legc+7PPqUDGfzySsQm05OgkF38x9rxsWKGxhgEQY1gAZU+aOS+prcVa1p65exdajGVc
	 nfiKYf33qybVa3ALAFVaKBEt5UlSrXLCp0WlLu6uKlEz7OjM5hJhAl1QvMFMH4yIQ/ouP
	 NSYDogzsWDsYgr2CENC6UuSa+RO2923ooP88+5cC6by5pxm1oxVd+ursmh8ei2eY71GQv
	 +3jzy0V+UYuUtdAwnBCn12PhBVCoDaZoHhDdqEBZql9hT1i+8i0vyzrDIVsBXtiNP49Ec
	 fgoWOprDnhpJw2T+p/SHxJ09NX7zi0q5lJRHT2wfFN1narL9qtg+I0IiwxeKoYRldxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA85606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA85606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-51cddc2451aso775667b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:13:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617612; x=1798222412;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iue9zA8yzzHdNhVUA2cbZXzItpYpObVK/Yajy3WuhqA=;
        b=agPnnIiHfm/dms+9mZVipddm812iByHxRhSODFs5ZLh3UNygYVCvI7JObjY/e4+QJm
         MfDnVmfAYO1y6q2KIw6K7yXykVlZKE4XDB7hZxYCfpR3MQL2mF7eIAkhVdadXQxAiE+0
         k5SGdR2WsgifNH9zl90hC2WZgKcASfyceaQZ2F9bUVtncoirPqWIAyCc5oc6qyyjnu1N
         er26OCwqEAEbxMyyr0pVlixJKAb5Abs2cdayNJIe5QpjMb7HtnxDJvEwT7RU4S+70Hrz
         OH9rCUnZ++xjLFiNGhO+CQp7sKBOojOhHh0hJZ+ZxvLllz6NQ1cKLAWOro8gTjUqhxxd
         P5lQ==
X-Forwarded-Encrypted: i=1; AL+hErG48qcXFR66Xs/lc3GHrTiGoPUC8AEFtDm0VIuF76eHB/zRdvfY4/p5DRAvA4fJ3DqjeBeknIed/QDq7mE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkwjwkDnAVBa2vh86k0JvlQWNxr+LJenMnTZL5WnOWjK35giI5
	nBY7UJ4HtFXoYqUUVIxWmQJVXPK7Z5pi9lO7DYtmDsNxfNO3nGfI8Nwm6YP/Os2i6fTGCf9Lc9t
	X7MA4E3H5YD46liP4deI/vzCUzhjVg2648bYUFqJ0p1qio3OJyLnYWuoIyhI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:cc:20b0:572:c276:47c1 with SMTP id
 5614622812f47-58362d42e5fmr2396058b6e.62.1797617612137; Fri, 18 Dec 2026
 10:13:32 -0800 (PST)
Date: Fri, 18 Dec 2026 10:13:32 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2577cc.23d8e575.22940f.00cf.GAE@google.com>
Subject: [syzbot] [btrfs?] WARNING in btrfs_orphan_add
From: syzbot <syzbot+02a87571e523788e90fc@syzkaller.appspotmail.com>
To: dsterba@suse.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mason@kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    0c2bc7e77f8a Linux 7.4-rc7
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=16859573580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=241ed059340ca5cc
dashboard link: https://syzkaller.appspot.com/bug?extid=02a87571e523788e90fc
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=13264c83580000

AI-generated root cause summary:
During sys_unlink(), btrfs_unlink() starts a transaction via
__unlink_start_trans() using btrfs_start_transaction_fallback_global_rsv()
(BTRFS_RESERVE_FLUSH_ALL_STEAL), which can succeed through metadata overcommit
or stealing from global_block_rsv even when physical metadata extent/chunk
allocation cannot be satisfied. After btrfs_unlink_inode() has already modified
the btree and dropped i_nlink to 0, btrfs_orphan_add() attempts to insert an
orphan item via btrfs_insert_orphan_item() and fails with -ENOSPC (-28) in
btrfs_alloc_tree_block(). Because the tree has already been mutated in the
transaction, btrfs_orphan_add() must abort the transaction via
btrfs_abort_transaction(trans, -ENOSPC), triggering the
WARN_ON(btrfs_abort_should_print_stack(__error)) warning at
fs/btrfs/inode.c:3628.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=02a87571e523788e90fc

AI patch candidate, your feedback is welcome:
btrfs: validate block group accounting and global reserve stealing
https://lore.kernel.org/all/3962c050-68a2-4d46-b638-c72d867dc639@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+02a87571e523788e90fc@syzkaller.appspotmail.com

BTRFS info (device loop0): enabling ssd optimizations
BTRFS info (device loop0): turning on async discard
------------[ cut here ]------------
btrfs_abort_should_print_stack(__error)
WARNING: fs/btrfs/inode.c:3628 at btrfs_orphan_add+0x147/0x150 fs/btrfs/inode.c:3628, CPU#1: syz-executor260/6105
Modules linked in:
CPU: 1 UID: 0 PID: 6105 Comm: syz-executor260 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
RIP: 0010:btrfs_orphan_add+0x147/0x150 fs/btrfs/inode.c:3628
Code: 83 fd e2 74 18 83 fd fb 74 0c 83 fd f4 75 15 e8 5f 95 9d fd eb 17 e8 58 95 9d fd eb 10 e8 51 95 9d fd eb 09 e8 4a 95 9d fd 90 <0f> 0b 90 89 e9 f7 d9 eb a6 90 90 90 90 90 90 90 90 90 90 90 90 90
RSP: 0018:ffffc900031ffc10 EFLAGS: 00010293
RAX: ffffffff842bc086 RBX: ffff888077bba8d0 RCX: ffff88807f628000
RDX: 0000000000000000 RSI: ffffffff907f1670 RDI: 00000000ffffffe4
RBP: 00000000ffffffe4 R08: ffff88807f628000 R09: 0000000000000003
R10: 00000000fffffffb R11: 0000000000000000 R12: dffffc0000000000
R13: ffff888077bba8d0 R14: 00000000ffffffe4 R15: ffff88805bd5c001
FS:  0000555568f72400(0000) GS:ffff8881234eb000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fff5124c0bc CR3: 000000002330b000 CR4: 0000000000350ef0
Call Trace:
 <TASK>
 btrfs_unlink+0x294/0x370 fs/btrfs/inode.c:4502
 vfs_unlink+0x279/0x710 fs/namei.c:5667
 filename_unlinkat+0x297/0x5c0 fs/namei.c:5737
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2e/0x140 fs/namei.c:5769
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f013ae01b57
Code: 00 00 90 48 83 ec 10 48 63 ff 45 31 c9 45 31 c0 6a 00 31 c9 e8 4a 04 02 00 48 83 c4 18 c3 0f 1f 44 00 00 b8 57 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 c7 c2 d8 ff ff ff f7 d8 64 89 02 b8
RSP: 002b:00007ffd5a114bd8 EFLAGS: 00000206 ORIG_RAX: 0000000000000057
RAX: ffffffffffffffda RBX: 00007f013ae5ef44 RCX: 00007f013ae01b57
RDX: 0000000000000000 RSI: 00007ffd5a114a30 RDI: 00007ffd5a114ed0
RBP: 00007ffd5a114ed0 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000206 R12: 0000000000000000
R13: fffffffffffffff8 R14: 00007f013ae8cae0 R15: fffffffffffffff8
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
