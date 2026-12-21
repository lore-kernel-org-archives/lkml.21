Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891533;
	b=SW9y2MQkRIPx0qt4onw97I2W35u76dHRElfyPJI0tVY7MXOLor11fYF7P30ZT3gUd9JJ
	 VDNOjqTqXzEWig07kbRFPFZN3wDUGtprziY5JSESdWhh9T4mvDGRo3oU+09E1y89ksdeH
	 Lm9iD28VLbjawNVj0xB02VwgVHd47J1Qmutw0pz9bTIN6vYQYLiJoc2T24KUCaibIzPLd
	 ZWKZ28zUSvaejudMTxl9TQNNpL9ANNBKrLtBiTxmbyy+ikRl9inXLvwMYDPMatxwH5LON
	 VuFgZJvilUj6Tq5ybYblflB+zIVpzHHTKnHVqcA35tx94WY12F7DZqxATofDCFMgsfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891533;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=Sw429RBA+P+Rx4VmpvBylCHJEgLfC32D7JyuA4Vgb4I=;
	b=IcANlPPiRXueYkS501O1dIdChkNBTZt2Zf/xLS4ZR9CpX2O9eMcLRcXWhEa0d1ju0OMc
	 8j94DZ3Dn+pVhYRs+fFtn6+AAbjbPPh9MEac5SxWgDTDJLCXzD4KcSGynoqJXIsvVKiug
	 C9LnJyNoOxkb8T5zLZOAZJMSODeHOOUzcuJO9cDe08gJ8zdIij3FFib6tVAD2pXLz3oJ/
	 OEmXpfmBn5tjXsI4jl9uzeO3R2bizbz8cgk70vV5g6V10LgS4nt2Bu/1IjCl841uAdZx+
	 aG8ULRU2UkfnaR5LgWVMwHjAey3YhP05WlypkBsRJhZ2/aiktYeXL5OzbKs6LEW8fqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AC6606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6AC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5848dfa446eso104515b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:18:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891532; x=1798496332;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sw429RBA+P+Rx4VmpvBylCHJEgLfC32D7JyuA4Vgb4I=;
        b=myMoh8oGS84aaIHeyp1HOOSC+OUzEVVpElCOT/P9KFrVJCdbK6GR4unzJW5xY8htQB
         /42GLBa6dHMIMOF4rcKpm8emjCQWXhD/LuI0FxKK6F4M6xSFYrKSjzjaPcKFfX3djiLw
         mmMHfdMfrPNF0U7vAUXhb0qHIcMDHoPbTCSJLtcgsUK25hnnV+5PY8GYtf+AKoPNiNv0
         3IDOX9hjbuyUhM6gwAVUQasB0/FDrcyWu9TuwMI9KY8/CwCYfDU0cwc7V5lIU1abnAMo
         ZCNguoWbssrzCi1bXRMfb1pdRFYN1BUrpmr4817IGrxPdB44C5BpriBNqZ4F62A8LJ2z
         QS8w==
X-Forwarded-Encrypted: i=1; AL+hErEmd7LO0k5bPYCnJk++daw652vhMJoqb+qfKJAghnzdHRbQArMkab7R5Xwe1QqvLCTnKOhsK0DwfCYl9II=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJT8pYk6WhyXnT2aV5B/QOk3fl6vzyZEHCjSuqJ9lqAZbt7JJ7
	JFpH7/6Lx/6c1bbEYV+8oUEklg38N62+P+HDcYt+hy0O0e9+2j0XYOpQb/iK9jhLIsTKwT3iekm
	Yl7gP/rb1nIRnWjhCAOIdWZFAl7EbZn2v79FewmIX20rrUaKiSoiT7bpG4DQ=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c1fb:b0:57f:870e:faf4 with SMTP id
 5614622812f47-5899e8b1f2amr174882b6e.64.1797891531884; Mon, 21 Dec 2026
 14:18:51 -0800 (PST)
Date: Mon, 21 Dec 2026 14:18:51 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b29a5cb.17e21be8.380889.02ca.GAE@google.com>
Subject: [syzbot] [jffs2?] kernel BUG in jffs2_garbage_collect_live
From: syzbot <syzbot+6751ba7484ee88502b59@syzkaller.appspotmail.com>
To: dwmw2@infradead.org, linux-kernel@vger.kernel.org, 
	linux-mtd@lists.infradead.org, richard@nod.at, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    742bc5bf1c12 Add linux-next specific files for 20261221
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
console output: https://syzkaller.appspot.com/x/log.txt?x=12829f9b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=6f08896d5db00402
dashboard link: https://syzkaller.appspot.com/bug?extid=6751ba7484ee88502b59
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=169b88ed580000

AI-generated root cause summary:
JFFS2 hits `BUG()` at `fs/jffs2/gc.c:582` in `jffs2_garbage_collect_live()` when
a non-obsolete raw node on `f->inocache->nodes` (`0x0001f31c` for ino #2) is
absent from `f->metadata`, `f->fragtree`, and `f->dents`. Three callers of
`jffs2_add_full_dnode_to_inode()` fail to mark `raw` obsolete and free the newly
written `jffs2_full_dnode` when insertion into `f->fragtree` fails (e.g.,
`-ENOMEM` in `new_fragment()`, reachable under memory pressure or
`CONFIG_FAILSLAB=y`): `jffs2_garbage_collect_dnode()` (`fs/jffs2/gc.c:1394`),
`jffs2_garbage_collect_hole()` (`fs/jffs2/gc.c:1115`), and `jffs2_do_setattr()`
(`fs/jffs2/fs.c:164`). Once `jffs2_write_dnode()` links `new_fn->raw` onto
`f->inocache->nodes`, an unchecked failure leaves that raw node live on flash
and in `f->inocache->nodes` without adding it to `f->fragtree`, so a later GC
pass over its eraseblock triggers `BUG()`. The exact pre-crash allocation
failure is not preserved in the truncated report header (and the attached C
reproducer targets a separate `INO_STATE_CLEARING` race at `fs/jffs2/gc.c:226`),
so these unchecked error paths are the verified mechanism capable of producing
this invariant violation on the write/GC path.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=6751ba7484ee88502b59

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+6751ba7484ee88502b59@syzkaller.appspotmail.com

RAX: ffffffffffffffda RBX: 00007ff385a35fa0 RCX: 00007ff3857a9c99
RDX: 00000000fffffdab RSI: 0000200000004a00 RDI: 0000000000000004
RBP: 00007ff38583c203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007ff385a36038 R14: 00007ff385a35fa0 R15: 00007ffc1ccd7b18
 </TASK>
jffs2: Raw node at 0x0001f31c wasn't in node lists for ino #2
------------[ cut here ]------------
kernel BUG at fs/jffs2/gc.c:582!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 1 UID: 0 PID: 7152 Comm: syz.1.227 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:jffs2_garbage_collect_live+0x3496/0x34d0 fs/jffs2/gc.c:582
Code: 00 9a aa 8c e8 5b 47 ba fd 90 0f 0b e8 23 01 5d fe 90 0f 0b e8 1b 01 5d fe 90 0f 0b e8 13 01 5d fe 90 0f 0b e8 0b 01 5d fe 90 <0f> 0b e8 03 01 5d fe 48 c7 c7 60 98 aa 8c 48 c7 c6 15 16 e2 8e e8
RSP: 0018:ffffc9000bb87120 EFLAGS: 00010293
RAX: ffff888025870000 RBX: 0000000000000002 RCX: 0000000000000000
RDX: ffff888025870000 RSI: 0000000000000002 RDI: 0000000000000001
RBP: ffffc9000bb87470 R08: ffffc9000bb86ea7 R09: 1ffff92001770dd4
R10: dffffc0000000000 R11: fffff52001770dd5 R12: fffff52001770e40
R13: 0000000000000000 R14: ffff88805a217900 R15: dffffc0000000000
FS:  00007ff3866f66c0(0000) GS:ffff888122d70000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00002000000c6000 CR3: 000000007d1d4000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 jffs2_garbage_collect_pass+0x1ab0/0x2170 fs/jffs2/gc.c:464
 jffs2_reserve_space+0x4d8/0xd10 fs/jffs2/nodemgmt.c:171
 jffs2_write_inode_range+0x201/0xe50 fs/jffs2/write.c:362
 jffs2_write_end+0x667/0xf60 fs/jffs2/file.c:299
 generic_perform_write+0x69d/0x9e0 mm/filemap.c:4447
 generic_file_write_iter+0xae/0x330 mm/filemap.c:4569
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007ff3857a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ff3866f6028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007ff385a35fa0 RCX: 00007ff3857a9c99
RDX: 00000000fffffdab RSI: 0000200000004a00 RDI: 0000000000000004
RBP: 00007ff38583c203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007ff385a36038 R14: 00007ff385a35fa0 R15: 00007ffc1ccd7b18
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:jffs2_garbage_collect_live+0x3496/0x34d0 fs/jffs2/gc.c:582
Code: 00 9a aa 8c e8 5b 47 ba fd 90 0f 0b e8 23 01 5d fe 90 0f 0b e8 1b 01 5d fe 90 0f 0b e8 13 01 5d fe 90 0f 0b e8 0b 01 5d fe 90 <0f> 0b e8 03 01 5d fe 48 c7 c7 60 98 aa 8c 48 c7 c6 15 16 e2 8e e8
RSP: 0018:ffffc9000bb87120 EFLAGS: 00010293
RAX: ffff888025870000 RBX: 0000000000000002 RCX: 0000000000000000
RDX: ffff888025870000 RSI: 0000000000000002 RDI: 0000000000000001
RBP: ffffc9000bb87470 R08: ffffc9000bb86ea7 R09: 1ffff92001770dd4
R10: dffffc0000000000 R11: fffff52001770dd5 R12: fffff52001770e40
R13: 0000000000000000 R14: ffff88805a217900 R15: dffffc0000000000
FS:  00007ff3866f66c0(0000) GS:ffff888122c70000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fd74f759ff8 CR3: 000000007d1d4000 CR4: 00000000003526f0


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
