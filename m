Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067023;
	b=Hs/hlhSH/i6e5XrNsAcxQ7DYd1AmVZuQibZSA8oNMBq2wu72XCAHcq7uqjYdL+A5pG7j
	 dyHMerXZpqSVO4u0rIcCJTSN1A5D/sdjJbOPADBj7Z1C0uvI16F/KxyyiComm03kc192m
	 sA40J77uZumiEybcL5Pn4BK9YvqbrRJai2nS87VvchbVq7hqhM3ZQAmqnXhDmyyqQ0KVR
	 ZuFMNILnPQCWLoM5Uh3PE1HW/DwgDcdF65dyy6QIfvKaozwAkz2fjPVCh8K1DAp233+fO
	 4+11J3Dj9vxf93x3IdsM3fvrPa5VRQpKW0GTzU1aXrjve561bv32jval005a3XD42sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067023;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=6nhYIVEhyOdMCV6DSAAgLaiPw9R5NGpIg8yXrxq49L0=;
	b=2p5ZkRXyMpFvxIR4gKYnkbGi0OuCbwUY0WyK9Q2ioa2X3umdNlQyz1edrcUBrlxVd+r/
	 p/aaSYA5wtN5/ypH2GFD8WyIfJPSRWFstlEDY7fri3mRbTrgUv2IC+pOnK4sipSHKwn7+
	 GDko70gZsR5QQ3P4TjNeOu5jBNSM2Ee4cplDaSYGt31UIY+Im2qSkxXevC+mBynZaE/+a
	 JXwqESY4vM/LMx97/4W/455TlVn5slbsIJa70ECSuhTxhmpCssXI2LDRlfRD+H9FTyHfg
	 Zc56mx7mM7G/CrlszUDK9w4c0yq+FLQy9tgWXzknL3+2twVfGxSgPJn0O3/Y6qA/2ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437F7606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 437F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86621a65739so2254269a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:03:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067022; x=1798671822;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6nhYIVEhyOdMCV6DSAAgLaiPw9R5NGpIg8yXrxq49L0=;
        b=j8jHwbnXZDvfOdjVN1SYkD+f2Dn5+K7hE1TGB6O+bddh1yfyyR09Wj6WnAaqUlrcVI
         NejsOL+slsqenEQJVniT27uKx4EuIrT59pk/vCnd83tPThhIGiIetFzto9HODmHNq6BY
         Mk72f4SU3d6Kyw47z17/uVEEVUwCXoXmmU++a0uOirI24zqvB1yft3mfKLd9IaXdwlQ/
         nbcRrqDwYB/N4V0vWNaPbYuRPrzbrUMOpfEmWiiZqHWs9g2++13+9w+B++eTBy6hicKs
         njW6LYQipziQw1wLOXLMcjkDR32DAJpLUsjy6Av1Pq26Li3/4xSgrZ9/SuBLcC2K8K9p
         cgzg==
X-Forwarded-Encrypted: i=1; AL+hErEcOpU5HGz9tXw5UjrU7OEthFEm6+r9fqGJ4Htnnyd1vZsgQjv9HjdJ1pclRpPpSPRBifSnlk0/7lN0cUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkTXPvMGNwZoWPefyM/WfxEy1pNqPN2AR6j1EnImcxAHZQXVwp
	fZj1fsMcDaKrkkjklpw4cgws+G0ZABpjeeOHbiYTWlkeNVmuwCTYbdrkiUMx9i/o72jbPQdJEEE
	fJMBrX/dvxbDMqJ+13zg7+OdeM4+6vG5U+B35YAtYmiSdaeWrVT5Eu43V3vo=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4feb:b0:581:d85:61fb with SMTP id
 5614622812f47-5899cdb9ce8mr6487501b6e.29.1798067022200; Wed, 23 Dec 2026
 15:03:42 -0800 (PST)
Date: Wed, 23 Dec 2026 15:03:42 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2c534e.ae0c2b3a.1ce7c2.0011.GAE@google.com>
Subject: [syzbot] [jfs?] BUG: corrupted list in dbUpdatePMap (3)
From: syzbot <syzbot+7773ed6e5dfbfb0c202a@syzkaller.appspotmail.com>
To: dave.kleikamp@oracle.com, jfs-discussion@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org, shaggy@kernel.org, 
	syzkaller-bugs@googlegroups.com, yun.zhou@windriver.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    204d9a62039b Merge tag 'liveupdate-v7.5-rc1' of git://git...
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=110a47bb580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=47126b6a01ed255b
dashboard link: https://syzkaller.appspot.com/bug?extid=7773ed6e5dfbfb0c202a
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=127ee365580000

The issue was bisected by AI to:

commit 3c778ec882084626ac915d6c6ec88aff87b82221
Author: Yun Zhou <yun.zhou@windriver.com>
Date:   Sun Nov 9 07:58:18 2025 +0000

    jfs: fix corrupted list in dbUpdatePMap

reasoning:      https://syzkaller.appspot.com/ai_job?id=e0ca8459-b12e-4c97-a746-72e1e5da13d1

AI-generated root cause summary:
JFS uses lsn == 0 as the sentinel indicating that a metapage or tblock is not on
log->synclist, but when mounted with -o nointegrity, lmLogInit() skips writing
the initial LOG_SYNCPT record and leaves log->lsn = 0. On the first transaction,
lmLog() sets tblk->lsn and mp->lsn to 0 (reading log->lsn before lmWriteRecord()
advances it) while still inserting them onto log->synclist. Later, in
txLazyCommit() -> txUpdateMap(), dbUpdatePMap() adds a dmap metapage to
tblk->synclist with mp->lsn = tblk->lsn = 0, and a subsequent dbUpdatePMap()
call on the same dmap page during COMMIT_CREATE (after diUpdatePMap() returns
-EIO whose return value is ignored, or does not reorder synclist) sees mp->lsn
== 0 and calls list_add(&mp->synclist, &tblk->synclist) again, causing a double
add.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=7773ed6e5dfbfb0c202a

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+7773ed6e5dfbfb0c202a@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 3c778ec88208 ("jfs: fix corrupted list in dbUpdatePMap")

list_add double add: new=ffff88805567d148, prev=ffffc900038b9330, next=ffff88805567d148.
------------[ cut here ]------------
kernel BUG at lib/list_debug.c:37!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 1 UID: 0 PID: 138 Comm: jfsCommit Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:__list_add_valid_or_report+0xa5/0x130 lib/list_debug.c:35
Code: 74 12 b0 01 5b 41 5c 41 5d 41 5e 41 5f 5d e9 92 a0 9d 06 cc 48 c7 c7 a0 cf 2e 8c 4c 89 fe 4c 89 f2 48 89 d9 e8 9c 4f 21 fc 90 <0f> 0b 48 c7 c7 80 cd 2e 8c e8 8d 4f 21 fc 90 0f 0b 48 c7 c7 40 ce
RSP: 0018:ffffc90004067ab8 EFLAGS: 00010246
RAX: 0000000000000058 RBX: ffff88805567d148 RCX: c93addd4dc6a0d00
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: 1ffff1100aacfa2a R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffff5200080cf09 R12: 1ffff92000717266
R13: dffffc0000000000 R14: ffffc900038b9330 R15: ffff88805567d148
FS:  0000000000000000(0000) GS:ffff888124346000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ffeb0c9dfb8 CR3: 000000000f5b0000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 __list_add_valid include/linux/list.h:104 [inline]
 __list_add include/linux/list.h:169 [inline]
 list_add include/linux/list.h:192 [inline]
 dbUpdatePMap+0x814/0xed0 fs/jfs/jfs_dmap.c:664
 txAllocPMap+0x57d/0x6b0 fs/jfs/jfs_txnmgr.c:2427
 txUpdateMap+0x84c/0x9f0 fs/jfs/jfs_txnmgr.c:2365
 txLazyCommit fs/jfs/jfs_txnmgr.c:2734 [inline]
 jfs_lazycommit+0x3f3/0xa20 fs/jfs/jfs_txnmgr.c:2803
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:__list_add_valid_or_report+0xa5/0x130 lib/list_debug.c:35
Code: 74 12 b0 01 5b 41 5c 41 5d 41 5e 41 5f 5d e9 92 a0 9d 06 cc 48 c7 c7 a0 cf 2e 8c 4c 89 fe 4c 89 f2 48 89 d9 e8 9c 4f 21 fc 90 <0f> 0b 48 c7 c7 80 cd 2e 8c e8 8d 4f 21 fc 90 0f 0b 48 c7 c7 40 ce
RSP: 0018:ffffc90004067ab8 EFLAGS: 00010246
RAX: 0000000000000058 RBX: ffff88805567d148 RCX: c93addd4dc6a0d00
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: 1ffff1100aacfa2a R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffff5200080cf09 R12: 1ffff92000717266
R13: dffffc0000000000 R14: ffffc900038b9330 R15: ffff88805567d148
FS:  0000000000000000(0000) GS:ffff888124346000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ffeb0c9dfb8 CR3: 000000000f5b0000 CR4: 00000000003526f0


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
