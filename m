Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820678;
	b=ClXeCYn9eYaK0Ckt4O1GVx2Y+qyIXCZK8pL3y3iJL7fGg3NF4HDGVs2Gb0NCNrnm0IKq
	 xbRhPfwGcWoQqfU2Ionqn2XZB+yyJ91sAMDavJ+Ifp/QwuYxG1r6Q7ivkw6g7BQ5EnYVI
	 2bJy3a2LSvC+2abrg9MPwSakfLj4AVilJlTxr/1/PgS9akeSYF4Q7PsanibTJqLQbt7qc
	 tg0WONd6YfOwLY2Sdu98oReoJS+O4HlUIkfTLO1fIGtSyyoYTVVZr31ixTsIo8xPZR+7o
	 u2fHvrkTMPK8Uh6u9nZwSgc9Uckyoz4VeCQyqTEZxwz+dxJWZfdaaqynxo8fmJHK7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820678;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=2wfBdEC+vOrITXXMfX9ofzQqugdP+il4R/XgQyMduqM=;
	b=RFGZKrxz7WeWPNHfztkneN0FnIbeW/adN/QGkWagF1bapAvyANA+U+n62/q8M0oUn+NO
	 +E/GpX550ilqFOoBJqzsW8aSvUPo/oN0GpJAmDFD6mShwbV86Ex6HgiwQl7zy2HrJ09un
	 YFmrj+cZN29tuHealhvUCveR2BMwQT4pTG9Gpz/HpNIlcmPuFTzJahgC/cqiEjRTpjlMI
	 fFSYd0ioLt5i4tlmP9J60MerwO0nXDj6I5BU4kpytWlgmS+5fKjk53NVaFFHfppFYVc1v
	 56+UPtZoHHDbPE23pMsR5B+4qoBas3NR5O12N/2gA6Kh6p68yxhJI23B4uGOzkQN/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B957D606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B957D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dc57e2a3f2so6069506b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:37:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820676; x=1798425476;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2wfBdEC+vOrITXXMfX9ofzQqugdP+il4R/XgQyMduqM=;
        b=P7Ldv7e5SIoCkVNEAjIc6V7/1Rk7QZVb0KPG9Bu19PlzgBIn2XMLz4+1dyQRTsjqow
         Rq096rgHokw/G5wmfkQw3BNjJKAEcfxqIrqF/MWgQjbCLU7AQbDf1/LuBwA7/kd4A6B2
         G/sBVINynmnWb7K02QYEJXHurp3CPSqECIR1AXsmasf8+hYezoT1hOSb3r6XamXcfzQ2
         iUHLSThnuKmzzBJ+BCun+Y9F2vHwuvDLTaqSi/IVPTl1pgBSYbDEY5Ra47BPuIrHIIBl
         9Y1b3R+6IY70zvHdL20tVT6I70dGGud0mSqn6hPhkYWj5Txj+GGrII8GbLVKQFjtAE1o
         tV7g==
X-Forwarded-Encrypted: i=1; AL+hErH85t1fuk8eVduT2sOIH07N1kQobio+B5nU5GRWnMtrkDZjPdkyPrkYqzBKECL6ETa67XiAJHIVjdoHPgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8mdZvpu6y1ePdhx5esP2dhfKaDCBqxQ6J4EI3g2YlfLZY3kOc
	xGdelEY2O179HhgZP81Pna5f16QFyYUJTbxou/i7f8ael9pC2Bj1a/A4g80gp8ymdftXUbw7gZ+
	VlTT4Th5ta7pH22ckP04Ew2NAxSV8qjCXmxaO9dCsU5lzHehC7fcYSTkRZ/M=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c1d3:b0:4d6:92d4:c804 with SMTP id
 5614622812f47-58542d00b00mr4744637b6e.60.1797820676711; Sun, 20 Dec 2026
 18:37:56 -0800 (PST)
Date: Sun, 20 Dec 2026 18:37:56 -0800
In-Reply-To: <6ae88b9e.64e51036.15cf6a.0027.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b289104.17e21be8.380889.020b.GAE@google.com>
Subject: Re: [syzbot] [btrfs?] WARNING in btrfs_release_global_block_rsv (3)
From: syzbot <syzbot+7ec60f4482abeecb0fd8@syzkaller.appspotmail.com>
To: dsterba@suse.com, fdmanana@kernel.org, jbacik@fb.com, 
	linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org, mason@kernel.org, 
	shishunbo@cmss.chinamobile.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    1e61db4fe7c3 Merge tag 'i2c-fixes-7.4-rc8' of git://git.ke..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=11382687580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=2948e4914ba7b703
dashboard link: https://syzkaller.appspot.com/bug?extid=7ec60f4482abeecb0fd8
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=110e19e9580000

The issue was bisected by AI to:

commit ba2c4d4e3bda7d6de2bc616ae6715e0a0725b294
Author: Josef Bacik <jbacik@fb.com>
Date:   Mon Dec 3 15:20:33 2018 +0000

    btrfs: introduce delayed_refs_rsv

reasoning:      https://syzkaller.appspot.com/ai_job?id=14f1907a-5858-4ee5-a912-04b861fe10e0

AI-generated root cause summary:
In Btrfs, when an extent is freed and reallocated with a smaller size before its
delayed refs are processed, update_existing_head_ref() overwrites
existing->num_bytes with the new size before adjusting checksum deletion
accounting. When existing->total_ref_mod transitions from negative to
non-negative, btrfs_delayed_refs_rsv_release() calculates and releases fewer
csum leaves than were originally accounted in add_delayed_ref_head(). This
permanently leaks delayed_refs_rsv size and reserved space, leading to metadata
space exhaustion (premature -ENOSPC) during runtime and triggering a WARNING on
unmount in btrfs_release_global_block_rsv().

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=7ec60f4482abeecb0fd8

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+7ec60f4482abeecb0fd8@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: ba2c4d4e3bda ("btrfs: introduce delayed_refs_rsv")

BTRFS error (device loop0): pending csums is 4190208
BTRFS info (device loop0): last unmount of filesystem 5a5a5a5a-5a5a-5a5a-5a5a-5a5a5a5a5a5a
------------[ cut here ]------------
fs_info->delayed_refs_rsv.reserved > 0
WARNING: fs/btrfs/block-rsv.c:481 at btrfs_release_global_block_rsv+0x2e4/0x300 fs/btrfs/block-rsv.c:481, CPU#0: syz-executor253/6003
Modules linked in:
CPU: 0 UID: 0 PID: 6003 Comm: syz-executor253 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:btrfs_release_global_block_rsv+0x2e4/0x300 fs/btrfs/block-rsv.c:481
Code: 0f 0b 90 e9 c1 fe ff ff e8 09 5a 81 fd 90 0f 0b 90 e9 eb fe ff ff e8 fb 59 81 fd 90 0f 0b 90 e9 15 ff ff ff e8 ed 59 81 fd 90 <0f> 0b 90 e9 46 ff ff ff e8 df 59 81 fd 90 0f 0b 90 e9 69 ff ff ff
RSP: 0018:ffffc900043dfaf0 EFLAGS: 00010293
RAX: ffffffff8446c713 RBX: ffff888056210768 RCX: ffff888041c7be80
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffff8880562102b0 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffffbfff21ec038 R12: ffff888056210000
R13: 0000000000000000 R14: 0000000000008000 R15: dffffc0000000000
FS:  000055558e735400(0000) GS:ffff8881244ee000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00005632db07f5f8 CR3: 00000000376b0000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 btrfs_free_block_groups+0xdc2/0x1040 fs/btrfs/block-group.c:4447
 close_ctree+0x7ab/0x10c0 fs/btrfs/disk-io.c:4652
 generic_shutdown_super+0x140/0x2d0 fs/super.c:723
 kill_anon_super+0x3b/0x70 fs/super.c:1315
 btrfs_kill_super+0x41/0x50 fs/btrfs/super.c:2139
 deactivate_locked_super+0xbe/0x110 fs/super.c:558
 cleanup_mnt+0x204/0x2a0 fs/namespace.c:1396
 task_work_run+0x1d9/0x260 kernel/task_work.c:233
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
 exit_to_user_mode_loop+0x204/0x770 kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [inline]
 syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
 do_syscall_64+0x336/0x540 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f3af8b39617
Code: a2 c7 05 64 9a 08 00 00 00 00 00 eb 96 e8 71 08 00 00 90 31 f6 e9 09 00 00 00 66 0f 1f 84 00 00 00 00 00 b8 a6 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 c7 c2 d8 ff ff ff f7 d8 64 89 02 b8
RSP: 002b:00007ffcfbc93c68 EFLAGS: 00000246 ORIG_RAX: 00000000000000a6
RAX: 0000000000000000 RBX: 00007ffcfbc951a0 RCX: 00007f3af8b39617
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 00007f3af8b96081
RBP: 00007ffcfbc93f40 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007f3af8b96081
R13: 00007ffcfbc941a0 R14: 0000000000000003 R15: 0000000000000004
 </TASK>
