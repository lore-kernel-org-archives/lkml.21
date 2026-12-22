Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963521;
	b=dsSiGWgixewYHGZAzhNfGBO3esAgUm85nUGoeqZrjKetwujvjuBwHgkLl8ta6uzUuP2D
	 Lq+hAv0pj0sG4AroSbU5iuOHIPZxY9UrCdXhazQQK6vEHlY6HA/xK0RGLCz4kpavwHq/8
	 tQYXJ2MOUiM4KtkvcBFZu7+ejIu3O5tKXMixsCXfJjMggkRhKSVWRbJdqxHmVOH2zHaEu
	 aEycdm5hNtXF38rJLo6fKramCwG4iPJ/B6bRJM67gztiH5XP+58h5pZeKjH+a88lg0kHp
	 EReO06JqF5s47SfDFnhYAN38sA+JJ9i1kR62vv9lkhm8e2d6+NSfMQI9PeFy5Uvrtng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963521;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=qzFOWbViy89yeuNd7jYlQ+EId5dVvNpfZ5Sj2S7jl1o=;
	b=o0URx31g75fIEOQCPvUWDMQjPfp5KysBzNFCsoIo0spT8uakQqp7zogNFtsArET+0jgK
	 l4iGAsCFSaMkksB1ZaLOgPi9VLWRuLwzLrVf8t9qeN/GXSM+yYLOGgk43Ik5PrBn9GYFm
	 +FiDu8VdoM19kjOxznguwgLSoh37BVQonOIEuB8SoZj+sBabeKDYno2e6YqwRCxnjVpSw
	 oBKsnyz7bOEVY2zNvLjrYhx5iu/cWQL9fKsFH5gFktWiewSo6hds82qZ3MdCa+iOJJzox
	 1CJkMDj9lF1Lgdx9h4uxAzJPs+pf8E5rJGHYCW6h4+xXIfLUDC1G7KV2q4F9E6JvGcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAA9606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAA9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-866571134fdso1087727a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:18:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963520; x=1798568320;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qzFOWbViy89yeuNd7jYlQ+EId5dVvNpfZ5Sj2S7jl1o=;
        b=Yxuh6ecZs+jCI4NzwP7NkhCqgkLPPJgwdxY62ZGwjFXqu7jalYgKlWO1NuyFPkSkFN
         zOcuyE+9kRl6YUH/BHI3kTyUYzRHIXak0AnTyjwCXHCUFw7Cn8XLGUlsJJDfWc+cjrod
         tYdhyITzAv1LaJY8Rzd4BXvIntm7dT7fmBbRnfV9PbfkUDwpIzKz8T0wfV53+QPLZWbz
         a+oVMQzVYficIksrB1wRVx4uM5cKz4LZvGryMgBcRBKWzPWLad0LXHLFhl/WebD+KgFo
         K5IpWS59p8qeYlDemaiRiE1+vcW5ZcRKXZ8nLIAiBhRHlZiybm4/K+VwIdta4Aug4ir5
         lPmw==
X-Forwarded-Encrypted: i=1; AL+hErFDJ7/dKH9d1kRJnAhyatYOKn3L3o/EigzALGf7iSDUSBkXVia/329HeQo1D9nmLwDr+CbQH8AS0IVMwOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdVZUXDg298GS7+dr3pXGXLkHnliLTMo/wYiPVuH1VoyMz+MQG
	DC7mg4KeGb4X+LaRksKd/NYcdUswSuacKbggg58tYC8aGXRE7dZiPeX5a+9DRdkiE/fsrT8M44J
	cZCDREJ4rl4xbE5EReIyADDM9HFkQlLSbBzW6Vr1fAv9y7DIAknNRY89vvD4=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fd4:b0:583:79d7:8386 with SMTP id
 5614622812f47-589a3ea34afmr2245606b6e.11.1797963520576; Tue, 22 Dec 2026
 10:18:40 -0800 (PST)
Date: Tue, 22 Dec 2026 10:18:40 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2abf00.2b5b5d80.356c7.0a1a.GAE@google.com>
Subject: [syzbot] [ext4?] WARNING in __jbd2_log_wait_for_space (2)
From: syzbot <syzbot+75bcfdd857ead34e1dea@syzkaller.appspotmail.com>
To: akpm@osdl.org, jack@suse.cz, linux-ext4@vger.kernel.org, 
	linux-kernel@vger.kernel.org, shaggy@austin.ibm.com, 
	syzkaller-bugs@googlegroups.com, torvalds@osdl.org, tytso@mit.edu
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9e74372f2d5d Merge tag 'fsverity-fix-for-linus' of git://g..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=10b6b36d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d4caaca205c5490b
dashboard link: https://syzkaller.appspot.com/bug?extid=75bcfdd857ead34e1dea
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1205837d580000

The issue was bisected by AI to:

commit 470decc613ab2048b619a01028072d932d9086ee
Author: Dave Kleikamp <shaggy@austin.ibm.com>
Date:   Wed Oct 11 08:20:57 2006 +0000

    [PATCH] jbd2: initial copy of files from jbd

reasoning:      https://syzkaller.appspot.com/ai_job?id=ab736513-d8bf-42d6-8666-15e76223322e

AI-generated root cause summary:
JBD2 computes journal->j_max_transaction_buffers in
jbd2_journal_get_max_txn_bufs() from journal->j_total_len (capped by
sb->s_maxlen) without accounting for sb->s_first, and neither
journal_check_superblock() nor journal_reset() verifies that the usable log
space (j_last - j_first - 32) is at least j_max_transaction_buffers. On a
crafted or corrupted journal superblock with a large sb->s_first (e.g., s_maxlen
~ 8193 giving j_max_transaction_buffers = 2731, and s_first = s_maxlen - 1793
leaving j_free = 1793), journal_reset() succeeds as long as j_last - j_first >=
1023. Because jbd2_log_space_left() returns 1761 (< 2731) even when the journal
is completely empty, the very first transaction in add_transaction_credits()
calls __jbd2_log_wait_for_space(), finds no transactions to checkpoint or
reclaim, triggers WARN_ON(1) at fs/jbd2/checkpoint.c:115, and aborts the journal
with -ENOSPC.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=75bcfdd857ead34e1dea

AI patch candidate, your feedback is welcome:
jbd2: account for s_first in transaction limits and size checks
https://lore.kernel.org/all/d71a5e01-fb80-4961-85d7-23b55eba9c5a@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+75bcfdd857ead34e1dea@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 470decc613ab ("[PATCH] jbd2: initial copy of files from jbd")

__jbd2_log_wait_for_space: needed 2731 blocks and only had 1761 space available
__jbd2_log_wait_for_space: no way to get more journal space in loop0-8
------------[ cut here ]------------
1
WARNING: fs/jbd2/checkpoint.c:115 at __jbd2_log_wait_for_space+0x404/0x4d0 fs/jbd2/checkpoint.c:115, CPU#0: syz-executor171/5667
Modules linked in:
CPU: 0 UID: 0 PID: 5667 Comm: syz-executor171 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:__jbd2_log_wait_for_space+0x404/0x4d0 fs/jbd2/checkpoint.c:115
Code: 48 c7 c6 a6 30 72 8e 44 89 fa 89 e9 e8 e5 39 72 fe 48 c7 c7 00 a0 48 8c 48 c7 c6 a6 30 72 8e 48 8b 54 24 38 e8 cd 39 72 fe 90 <0f> 0b 90 4c 8b 34 24 4c 89 f7 be e4 ff ff ff e8 38 4d 01 00 e9 38
RSP: 0000:ffffc90003b1f410 EFLAGS: 00010246
RAX: 0000000000000046 RBX: 0000000000000000 RCX: 8d91bf12dc320c00
RDX: 0000000000000000 RSI: 0000000000000000 RDI: ffffffff90033ec0
RBP: 00000000000006e1 R08: ffffffff90ab16e3 R09: 1ffffffff21562dc
R10: dffffc0000000000 R11: fffffbfff21562dd R12: 0000000000000000
R13: ffff8880436ee198 R14: 0000000000000001 R15: 0000000000000aab
FS:  000055556b7b2400(0000) GS:ffff88808a9d9000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fded5b13150 CR3: 000000003fc58000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 add_transaction_credits fs/jbd2/transaction.c:279 [inline]
 start_this_handle+0x1231/0x21f0 fs/jbd2/transaction.c:403
 jbd2__journal_start+0x2c0/0x5d0 fs/jbd2/transaction.c:502
 __ext4_journal_start_sb+0x205/0x780 fs/ext4/ext4_jbd2.c:129
 ext4_update_superblocks_fn+0x1a6/0xe30 fs/ext4/ioctl.c:223
 ext4_fill_super+0x2c4e/0x66a0 fs/ext4/super.c:5978
 get_tree_bdev_flags+0x436/0x500 fs/super.c:1821
 vfs_get_tree+0x92/0x2a0 fs/super.c:1881
 fc_mount fs/namespace.c:1282 [inline]
 do_new_mount_fc fs/namespace.c:3941 [inline]
 do_new_mount+0x325/0xb00 fs/namespace.c:4017
 do_mount fs/namespace.c:4381 [inline]
 __do_sys_mount fs/namespace.c:4608 [inline]
 __se_sys_mount+0x31d/0x420 fs/namespace.c:4585
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f35c1ab961a
Code: 48 c7 c2 d8 ff ff ff f7 d8 64 89 02 b8 ff ff ff ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 49 89 ca b8 a5 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffe72315f18 EFLAGS: 00000246 ORIG_RAX: 00000000000000a5
RAX: ffffffffffffffda RBX: 00007f35c1b15e50 RCX: 00007f35c1ab961a
RDX: 00007f35c1b15e59 RSI: 00007f35c1b15e50 RDI: 00007ffe72315f20
RBP: 0000000000000004 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffe72315f20
R13: 00007f35c1b15dd6 R14: 0000000000000076 R15: 0000000000000002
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
