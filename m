Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060965;
	b=uFkKL52L/lbfus56BaK5s2hw32FRM8/5iBfjRgP/kSbXsXCnyA+jsczKQ+IawMrhm95N
	 pn17y7V6HTXSIZS74SGYhB48/Daxi1lpqgmunEslfVHUf/jJcT0J+zKA8NcxHlBGDNNdU
	 2eLrYWZpUYQyqOHu4yooDqLrdDqFROO4zGHMlZhyMNXJGCky93doXCHZ/1zXzSoHGM3Go
	 2okBq3TeuvSeM9XeAarkSTt5DCZ5jYXXPrPTkNq10jBBdSKlryvtTMsyfmMTJtz3Q+Iru
	 WPtJXPfYbAe+DiOaq8vrZErdPy8VM26Oyn+rENshV8dKL9xxowu1gMkSI8dr/RQkH+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060965;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=Xd5EUKrEhiTY/u8b640WarSynYXGI0ncsc324PUScz8=;
	b=29/1PdYzfzSM/g//4OIN815Xsw/mUOdtMIo5aUqJ0TOFaRywu4x+EE97AqhhNpa+2wOH
	 aqlEjPtnN2CdPYWIz3zKK6up5HRcyaC5JtxN4Fm6Fgbcd+CnWwTMXuKpBKAxVQHZIgYu+
	 6984oiqVFyiNCctBEO2XY7GzmgvdeaXbGqViq+rrkBgrtk+anfIqpzxjzAHI3c0mob5lZ
	 kwYMSlgkK9bpqn5aSkO3ZCh7is6sf73FBqPyasVco4QKh8W5pHNhsKA9wtlTuIovuLWXa
	 tIzQG1c47gO/HTYMsKGbN1MhMm785ja9N4YVRe4Ey8u7rM299FgVE1naC/wJfK6uH9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.199
Received: from mail-oi2-f7.google.com (mail-oi2-f7.google.com [74.125.231.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602AF606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 602AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-4b39374fab5so976590b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:22:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060964; x=1798665764;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xd5EUKrEhiTY/u8b640WarSynYXGI0ncsc324PUScz8=;
        b=SxND4X5kVOfjbfbhti8YW69u2rZSK5m6M6oQ0A/WHtPV2dc3BBKn8DnXtErt8oj9wl
         cNaGDr4NWB5apVGT09T9Us0/Rk91xcOa4YK+4sYdloaHlHxAkwQ8k54nelta3C79D0S8
         mBoG1uKhalQfUcVPRLYWtLihv7xOWJ9T0s44apeGhE04sBPmkjmi0ByMyrFbS7XJpG+I
         uFojy/fT5FoFrBagxga95sJA+HYui5BwimkAUCBBmV+OLMfTRlW7NU1mBsRQlkzxp7E1
         xP/6uPLm9hg89lVoODzF0XPhacEuoV+2EFQ0omBnki6y3i+3rzbVNdbwxfGGX1mRcFIy
         m0Rg==
X-Forwarded-Encrypted: i=1; AL+hErElWzW/8lOgGpapS14NJfV6i0jZ+TMKLZ8kBcxcjRxVTm2s4biXSRL1E2WUyJgOFH/tqRdYRGSqaBnGCks=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdaT/2uhpAUXXTOuOcBlRrbG710DGvVdiz+F3AZWkDv7yW2o5Q
	2HO1AzmndvHck4rg3ri1ts30EGCxWnXBhHLThcxVNXO9GHV3uonxphQ78SU58KB8F4a7qmpm86t
	3QtC1HLyz6HN8+Sp2AZhhohRJ7llNKHAYihkSIkxxf49wIaoBBsBV1o4llcc=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50a7:b0:573:8745:a983 with SMTP id
 5614622812f47-589a451eedemr6099921b6e.27.1798060964425; Wed, 23 Dec 2026
 13:22:44 -0800 (PST)
Date: Wed, 23 Dec 2026 13:22:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2c3ba4.eb87b31e.378437.0014.GAE@google.com>
Subject: [syzbot] [udf?] WARNING in __udf_add_aext (4)
From: syzbot <syzbot+ef4f93af2ebe8e099af3@syzkaller.appspotmail.com>
To: jack@suse.com, jack@suse.cz, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c912c0c963de Merge tag 'for-linus' of git://git.kernel.org..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=11e4efea580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=7f5d17eb5b43388b
dashboard link: https://syzkaller.appspot.com/bug?extid=ef4f93af2ebe8e099af3
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-c912c0c9.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/18fd7afda546/vmlinux-c912c0c9.xz
kernel image: https://storage.googleapis.com/syzbot-assets/2ea0907a96f3/bzImage-c912c0c9.xz

AI-generated root cause summary:
When following an EXT_NEXT_EXTENT_ALLOCDESCS pointer to an indirect allocation
extent descriptor (struct allocExtDesc), udf_next_aext() reads the block with
raw sb_bread() without validating the descriptor tag, confirming
lengthAllocDescs is a multiple of the descriptor size (adsize), or rejecting
early zero-length terminator entries. udf_current_aext() only checks that
sizeof(struct allocExtDesc) + lengthAllocDescs does not overflow or exceed
epos->bh->b_size, then returns 0 (EOF) without advancing epos->offset if either
trailing bytes smaller than adsize exist or an entry has extLength == 0. On a
crafted UDF image, udf_insert_aext() exits its loop on EOF and calls
udf_add_aext() -> __udf_add_aext(), violating the invariant
le32_to_cpu(aed->lengthAllocDescs) == epos->offset - sizeof(struct allocExtDesc)
and triggering the WARN_ON at fs/udf/inode.c:2143-2144. Furthermore,
__udf_add_aext() does not return an error after the warning and unconditionally
increments aed->lengthAllocDescs by adsize, allowing it to grow past the buffer
size and corrupt metadata.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=ef4f93af2ebe8e099af3

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+ef4f93af2ebe8e099af3@syzkaller.appspotmail.com

loop0: detected capacity change from 0 to 2048
UDF-fs: INFO Mounting volume 'LinuxUDF', timestamp 2022/11/22 14:59 (1000)
------------[ cut here ]------------
le32_to_cpu(aed->lengthAllocDescs) != epos->offset - sizeof(struct allocExtDesc)
WARNING: fs/udf/inode.c:2144 at __udf_add_aext+0x52b/0x6e0 fs/udf/inode.c:2143, CPU#0: syz.0.0/5345
Modules linked in:
CPU: 0 UID: 0 PID: 5345 Comm: syz.0.0 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:__udf_add_aext+0x52b/0x6e0 fs/udf/inode.c:2143
Code: 81 c4 48 ff ff ff 4c 89 e6 e8 a1 41 f0 fe 31 c0 48 83 c4 28 5b 41 5c 41 5d 41 5e 41 5f 5d c3 cc cc cc cc cc e8 d6 2e 4c fe 90 <0f> 0b 90 e9 0d fc ff ff e8 c8 2e 4c fe 90 0f 0b 90 e9 5f fd ff ff
RSP: 0018:ffffc9000e247240 EFLAGS: 00010283
RAX: ffffffff837e433a RBX: dffffc0000000000 RCX: 0000000000100000
RDX: ffffc9000eaba000 RSI: 0000000000008e00 RDI: 0000000000008e01
RBP: 1ffff92001c48e7f R08: ffff888034b32580 R09: 0000000000000002
R10: 0000000000000001 R11: 0000000000000002 R12: 0000000000000000
R13: 0000000000000004 R14: ffffc9000e2473f0 R15: ffffc9000e2473f8
FS:  00007fa9c51966c0(0000) GS:ffff88808a9b1000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000055804bc61660 CR3: 0000000023eb7000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 udf_add_aext fs/udf/inode.c:2201 [inline]
 udf_insert_aext fs/udf/inode.c:2390 [inline]
 udf_update_extents fs/udf/inode.c:1214 [inline]
 inode_getblk fs/udf/inode.c:931 [inline]
 udf_map_block+0x33f1/0x4240 fs/udf/inode.c:390
 __udf_get_block+0x52/0x250 fs/udf/inode.c:474
 __block_write_begin_int+0x6c1/0x1930 fs/buffer.c:2043
 block_write_begin+0x8d/0x120 fs/buffer.c:2157
 udf_write_begin+0x118/0x270 fs/udf/inode.c:257
 generic_perform_write+0x359/0x9e0 mm/filemap.c:4419
 udf_file_write_iter+0x2e8/0x6c0 fs/udf/file.c:112
 aio_write+0x5cc/0x870 fs/aio.c:1702
 __io_submit_one fs/aio.c:-1 [inline]
 io_submit_one+0x798/0x13d0 fs/aio.c:2126
 __do_sys_io_submit fs/aio.c:2185 [inline]
 __se_sys_io_submit+0x195/0x340 fs/aio.c:2155
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fa9c43a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fa9c5195fe8 EFLAGS: 00000246 ORIG_RAX: 00000000000000d1
RAX: ffffffffffffffda RBX: 00007fa9c4635fa0 RCX: 00007fa9c43a9c99
RDX: 0000200000000540 RSI: 000000000000003b RDI: 00007fa9c4607000
RBP: 00007fa9c443d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fa9c4636038 R14: 00007fa9c4635fa0 R15: 00007ffe83452408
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
