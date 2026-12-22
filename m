Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902079;
	b=rU+hIgFrHMyPK00QQ84KT3aLKkxsa0Lpr8IXK0xvD7knoVgPhev2vi1UhwDx6ofZGpXO
	 IBCZiZ7DFjzhj5FjhmOXuc70spIr/wKVYHP4+ltZxXLbqv+dj0xDQ9hrSrP7j6WtQN9VU
	 LTL8PqK1++K7Sw2pSDGNm6mjgxySPHG3jhMRMuza4S8ju0xnKKianXKHSfMRpGdJoaTIc
	 NYeiFRh3nz3lKgCAEUI0t5F1pHmDFgcJPHK/Mx9TZehkDHir9fImw4HTvXF3OOwGUeeiN
	 XCjTmalj3oDpDxZBY7H3WbQeBp9QuiUX+uEFydf/FlkD7m/btDqrdH4sksTGIPO2mCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902079;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=JBKKt5221H7A8aATlBNmu+Jxfz+yRrpYfT7k47mnZY0=;
	b=ETYjDzU+9Fq0XJzlApTgJEZtcKiPEV+1E/l9A0VTn9gharS0pDPmsEo4He1QoTgFTNUr
	 Yf/Xmk+2U0xMUbnDZQqE3AKOz52ji0ftcGDhuFK9Snb+c4JyfhEWINyIuVIAEGqswgz3+
	 xsuKf6VP7p51iLbYdb/yyMn9v4nEma4mNz2G4QtTTS+YXcISma2E2nUR5+vFw+Jh2tYHE
	 r8+muF1Wkv4JirWLqs3pP/UwkNcE0qA4leNKXE57Dp3oTLc7BP5KtmIJu6LIM19qb8ni6
	 V4DsgZA3k/kjmKJeSpDYcjx9kdniQCklGKQh157pIOSuj2/xBsW273Gs9hsFznvFRFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.199
Received: from mail-oi2-f7.google.com (mail-oi2-f7.google.com [74.125.231.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23613606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23613606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-4b39374fab5so99761b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:14:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902078; x=1798506878;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JBKKt5221H7A8aATlBNmu+Jxfz+yRrpYfT7k47mnZY0=;
        b=XgysZl3eWg4HL602AelQug++A6n7fgeynUgPGpoWEg8bOCjBqeK9vpbtzqqCxTSQaC
         ocMv00BwVvXDSu87sGNF3Uv3YmsRLdBOfbggK1Q0T6U+bpVRMNPVy7B4pVJylk0fOgQh
         AhoW9eOnf5BxfTgaAY/eJ3viMzgPIvkRNDRsCPpsUb9CtJw8a0B+VU+iplGW82jSB7uN
         xtwwEFwhWIBdUNNHQFdy3KGoiJXO0UTLixGtrycU1riI42BfV6GoSoSVkq7/kw6rGXwK
         y84j8BEeb8NAPtR1gS57gj+XeWJfrww4bXPA5PF428YCxGamJm22iDvuyb7USQw0LWKI
         kcmw==
X-Forwarded-Encrypted: i=1; AL+hErEW/iUDsXIFkUrGxYdIbqdEbXVtSZ0GOEPhCj8+/ZkB1AmXqhIaDEaoDlpuzQkeu6JP4hbpVunLxyShuuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtGnjmg4n7mqr3Fj6RtFRlu2pPt/NV6CTM2gkCPnIxqORo/6Bx
	SlL1vNtyS9bWGLKNcRAxOD1b1pZ7198EJNcoiOHbXeFGw5a3pESn1hqhk5BecMrSXNf3kYGQmcK
	y7d21XTjiGFLS39NnTEJ3cYRrxpyn07q9yuMhvOdL9GE7B1K4qNIk+u9UUPo=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c2cc:b0:588:de96:3b6b with SMTP id
 5614622812f47-589a4f9eb34mr451378b6e.61.1797902078158; Mon, 21 Dec 2026
 17:14:38 -0800 (PST)
Date: Mon, 21 Dec 2026 17:14:38 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b29cefe.649a30c8.2d8e6e.02d4.GAE@google.com>
Subject: [syzbot] [jffs2?] kernel BUG in jffs2_garbage_collect_pass (2)
From: syzbot <syzbot+064495543f10f50179e6@syzkaller.appspotmail.com>
To: dwmw2@infradead.org, linux-kernel@vger.kernel.org, 
	linux-mtd@lists.infradead.org, richard@nod.at, 
	syzkaller-bugs@googlegroups.com, tglx@linutronix.de
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    14f0bcf3021b Merge tag 'hardening-v7.4-rc8' of git://git.k..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=12033323580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=7bf37511ce654f4a
dashboard link: https://syzkaller.appspot.com/bug?extid=064495543f10f50179e6
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=16e0576d580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-14f0bcf3.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/c0c511bea9b7/vmlinux-14f0bcf3.xz
kernel image: https://storage.googleapis.com/syzbot-assets/0595767e9b54/bzImage-14f0bcf3.xz

The issue was bisected by AI to:

commit 67e345d17ff8c2085a54c293001ae548f7be7b21
Author: David Woodhouse <dwmw2@infradead.org>
Date:   Sun Feb 27 23:01:36 2005 +0000

    [JFFS2] Prevent ino cache removal for inodes in use

reasoning:      https://syzkaller.appspot.com/ai_job?id=9aa4fe4e-7036-4ca2-95b8-efbc21578388

AI-generated root cause summary:
During JFFS2's initial CRC-checking phase (`c->unchecked_size != 0`),
`jffs2_garbage_collect_pass()` walks `c->inocache_list` and switches on
`ic->state` (`fs/jffs2/gc.c:198-230`). Concurrently, VFS inode eviction
(`jffs2_evict_inode()` -> `jffs2_do_clear_inode()`) can transition an inode
cache entry's state to `INO_STATE_CLEARING` (6) without holding `c->alloc_sem`
or `c->inocache_lock` while freeing its fragtree/metadata/dirents. Because
`INO_STATE_CLEARING` is not handled in the `switch (ic->state)` statement in
`jffs2_garbage_collect_pass()` (unlike `INO_STATE_READING`, which sleeps on
`c->inocache_wq`), encountering an inode in `INO_STATE_CLEARING` with non-zero
`pino_nlink` hits `default: BUG()` at `fs/jffs2/gc.c:226`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=064495543f10f50179e6

AI patch candidate, your feedback is welcome:
jffs2: handle INO_STATE_CLEARING in GC and inode reading
https://lore.kernel.org/all/3e093b09-af19-465e-b517-1a459f09e30d@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+064495543f10f50179e6@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 67e345d17ff8 ("[JFFS2] Prevent ino cache removal for inodes in use")

------------[ cut here ]------------
kernel BUG at fs/jffs2/gc.c:226!
Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
CPU: 1 UID: 0 PID: 13875 Comm: jffs2_gcd_mtd0 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:jffs2_garbage_collect_pass+0x18a0/0x1b40 fs/jffs2/gc.c:226
Code: 8b 73 14 0f b7 d5 48 c7 c7 40 28 54 8c e8 28 75 84 fd 48 8b 7c 24 28 e8 fe 04 5b 08 90 0f 0b e8 e6 ea 57 08 e8 11 c4 70 fe 90 <0f> 0b 48 8b 7c 24 58 e8 74 b6 eb fe e9 70 e8 ff ff e8 fa c3 70 fe
RSP: 0018:ffffc900250e7c08 EFLAGS: 00010293
RAX: 0000000000000000 RBX: ffff888052045580 RCX: 0000000000000001
RDX: ffff88805b10cb00 RSI: ffffffff839dffaf RDI: 0000000000000003
RBP: 0000000000000006 R08: 0000000000000005 R09: 0000000000000006
R10: 0000000000000003 R11: 0000000000000000 R12: ffff888052045594
R13: 0000000000000000 R14: 0000000000000004 R15: dffffc0000000000
FS:  0000000000000000(0000) GS:ffff8880d454e000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fffa7ad3028 CR3: 000000003041c000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 jffs2_garbage_collect_thread+0x28d/0x6f0 fs/jffs2/background.c:155
 kthread+0x373/0x450 kernel/kthread.c:436
 ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:jffs2_garbage_collect_pass+0x18a0/0x1b40 fs/jffs2/gc.c:226
Code: 8b 73 14 0f b7 d5 48 c7 c7 40 28 54 8c e8 28 75 84 fd 48 8b 7c 24 28 e8 fe 04 5b 08 90 0f 0b e8 e6 ea 57 08 e8 11 c4 70 fe 90 <0f> 0b 48 8b 7c 24 58 e8 74 b6 eb fe e9 70 e8 ff ff e8 fa c3 70 fe
RSP: 0018:ffffc900250e7c08 EFLAGS: 00010293
RAX: 0000000000000000 RBX: ffff888052045580 RCX: 0000000000000001
RDX: ffff88805b10cb00 RSI: ffffffff839dffaf RDI: 0000000000000003
RBP: 0000000000000006 R08: 0000000000000005 R09: 0000000000000006
R10: 0000000000000003 R11: 0000000000000000 R12: ffff888052045594
R13: 0000000000000000 R14: 0000000000000004 R15: dffffc0000000000
FS:  0000000000000000(0000) GS:ffff8880d454e000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fffa7ad3028 CR3: 000000003041c000 CR4: 0000000000352ef0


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
