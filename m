Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623034;
	b=YAUeX/+HMemHq5Zmrl1PDHD3AZz/voUoE/Iq6+XT0NcqV2j53YWJwHdk0ZDpxZgSwGwp
	 clHt+XMLID3S6dtCpRgiOyP7X9mZifuJCdpFRsHHv04ZZZ94blJkHMdpcCRjmo8OzhQ4K
	 YvnCo2AajRutNIGMZXTO7YbLVd7QAzYFdQz9Otzgmk2tppMYd8PoEKlaEIT4RWm1wehNU
	 wrMsP5TdB72oND9BN3xIV9+Y8cLCp93JtUaIATysGnD20rH70O0/5XxjxKUNktIW+WW+7
	 +U9I6gn/a1jpSSKU/k7LnC2JfByADlP+C2I/h/b9rDi0qbb3kxeRAB23ssb1NFqmM6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623034;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=vfPbXECChi+YxsxFGzpJYJIQzbj1X1VZzejxurQP2Tk=;
	b=V+ED4rq5m/pz1uGxGupUT2zBb42sEb2yx3GrHTR0F9+eA7dZ3PfdDRgyveBA3yvZn0Op
	 fzc+O5H5cL7qIHlJJ+LOGrTUZQjQgGRWR/DYGWLwO5jqdB1Rr7aCq6ZOzvUvJWKgI6+Lj
	 yT1TEWWSwtlkoytyEvzSg6slb1Vm/OscsY5mf5OfBTjZzjBd8s5oRlV5G+vh0uwNGX0/1
	 SljyA72139YrWgNbCQladoMc/81gRLGHJ4Z+GY0Ybo3on369UbdBjBDmo2lRcbJfxmjmU
	 TEntTDzME9tTO7nOEV+B6gaLYErjmfzJuOtU0MfdGpOPgQ2GFydKHzptU/0NqHH61fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE132606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE132606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4e778acdbc6so7227612b6e.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:30:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798623033; x=1799227833;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfPbXECChi+YxsxFGzpJYJIQzbj1X1VZzejxurQP2Tk=;
        b=s3BoBMY3PqaBr9R5iY+jQUrGnhxQQnJ5A/QFpj71DUShy4eL2yemu6lo2PC+okIDUG
         Mrk/L/ASpQ870iIoF2vKB7O1XUXrnRxvYsZW0JmsigIkwwKQzgKH399QnG8S7TiDk7XG
         yCa6a7h2/a0gEle8GVWmgiiHOqdbvzEWAYVQEkxiG32Rye6BnlDUKClCs2upjcBGnDIv
         3If0cuvbm3yWnIRiUo8mpjf2jF1dpNVh0vspFuoH2/ZYCqPYkWLyE7zfEe2DV4kN/HL0
         cUvf0iF5cVXsS5AFUl0zHzFjyazucsZRBGBnzo7yaFYWg9wBSArdCD0oaEnQlEjdloGY
         FgZg==
X-Forwarded-Encrypted: i=1; AL+hErEKooUGets15ABpRkwiYOoN6McndHaYgdOdqVdLI1AossHjrvVFXJvLGnE07I8h4nxeJ3pqEN/hsH9VseQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3Dz5FYhkyAQ8kId3rwnbU6LVpOqyJItKViHHtcfFYkqLurG6W
	8qhtGkaJ+qyc5m3yRLvu8pgCOA3548KvQUZ1mjtKb4JtCLPtQVGC1QDw0eM/NVGXYy350Vu2ST9
	oeo1My3+ReYnYDQoLuHv2wtNo3AXVKFphjgCriDIngKjaUfRm89V27qm9qbI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f24:b0:580:3a97:636a with SMTP id
 5614622812f47-589a4a67a0amr22883934b6e.38.1798623032739; Wed, 30 Dec 2026
 01:30:32 -0800 (PST)
Date: Wed, 30 Dec 2026 01:30:32 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b34cf38.27c3a449.1a2834.0002.GAE@google.com>
Subject: [syzbot] [f2fs?] kernel BUG in folio_end_writeback (3)
From: syzbot <syzbot+25f7f0fada75362d27d6@syzkaller.appspotmail.com>
To: chao@kernel.org, jaegeuk@kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com, yuchao0@huawei.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1100e05b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e5f22949337dd194
dashboard link: https://syzkaller.appspot.com/bug?extid=25f7f0fada75362d27d6
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=155d00f3580000

The issue was bisected by AI to:

commit 9557727876674893d35940fddbd03d3b505e7ed8
Author: Chao Yu <yuchao0@huawei.com>
Date:   Thu Apr 22 10:19:25 2021 +0000

    f2fs: drop inplace IO if fs status is abnormal

reasoning:      https://syzkaller.appspot.com/ai_job?id=543758a2-2a90-42de-acdd-e2fbc48d3ea4

AI-generated root cause summary:
In `f2fs_inplace_write_data()` (`fs/f2fs/segment.c`), the `drop_bio:` error path
(lines 4303-4310) directly sets `bio->bi_status = BLK_STS_IOERR` and calls
`bio_endio(bio)` on the cached `*(fio->bio)` pointer without checking whether
the `bio` is still present in `sbi->write_io[DATA][temp].bio_list` or removing
its `struct bio_entry` via `del_bio_entry()`. Because
`f2fs_submit_all_merged_ipu_writes()` (from `f2fs_balance_fs()`) and
`f2fs_submit_merged_ipu_write(sbi, NULL, folio)` (from
`f2fs_folio_wait_writeback()`) can detach and submit the `bio` without clearing
the caller's local `bio` pointer in `f2fs_write_cache_pages()`, `drop_bio:` can
call `bio_endio()` a second time on an already-submitted and completed `bio`. In
the reported crash, this invokes `f2fs_write_end_bio()` ->
`folio_end_writeback()` on a folio whose `PG_writeback` bit was already cleared,
triggering `VM_BUG_ON_FOLIO(!folio_test_writeback(folio))` at
`mm/filemap.c:1722`. Conversely, if the `bio` has not yet been submitted,
`drop_bio:` ends writeback prematurely while leaving a dangling `bio_entry` in
`io->bio_list` that will later be submitted to disk and completed a second time.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=25f7f0fada75362d27d6

AI patch candidate, your feedback is welcome:
f2fs: don't call bio_endio() directly in f2fs_inplace_write_data()
https://lore.kernel.org/all/78c7c1e9-5c7d-4ddf-8074-78d73a526954@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+25f7f0fada75362d27d6@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 955772787667 ("f2fs: drop inplace IO if fs status is abnormal")

 __vm_munmap+0x240/0x420 mm/vma.c:3629
 __do_sys_munmap mm/mmap.c:1094 [inline]
 __se_sys_munmap mm/mmap.c:1091 [inline]
 __x64_sys_munmap+0x60/0x70 mm/mmap.c:1091
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
------------[ cut here ]------------
kernel BUG at mm/filemap.c:1722!
Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
CPU: 0 UID: 0 PID: 5691 Comm: syz-executor252 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:folio_end_writeback+0x3d9/0x440 mm/filemap.c:1722
Code: d0 a4 ff 48 89 df 48 c7 c6 e0 03 5a 8c e8 7f 55 02 ff 90 0f 0b e8 b7 d0 a4 ff 48 89 df 48 c7 c6 20 fb 59 8c e8 68 55 02 ff 90 <0f> 0b e8 a0 d0 a4 ff 48 89 df 48 c7 c6 e0 03 5a 8c e8 51 55 02 ff
RSP: 0018:ffffc90002f4ef30 EFLAGS: 00010246
RAX: 344f26d9795df000 RBX: ffffea00012510c0 RCX: ffffffff9c191a01
RDX: 0000000000000001 RSI: ffffffff8e8cb626 RDI: 00000000ffffffff
RBP: ffffea00012510c0 R08: ffffffff91e095bf R09: 1ffffffff23c12b7
R10: dffffc0000000000 R11: fffffbfff23c12b8 R12: 1ffffd400024a218
R13: dffffc0000000000 R14: 0000000000000000 R15: 1ffffd400024a219
FS:  0000555561bd1400(0000) GS:ffff88808a724000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007faa25c5f000 CR3: 000000001430f000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 f2fs_write_end_bio+0xc6c/0x15d0 fs/f2fs/data.c:380
 f2fs_inplace_write_data+0x4a2/0x8e0 fs/f2fs/segment.c:4308
 f2fs_do_write_data_page+0xcec/0x12b0 fs/f2fs/data.c:3257
 f2fs_write_single_data_page+0x9c4/0x1750 fs/f2fs/data.c:3403
 f2fs_write_cache_pages fs/f2fs/data.c:3665 [inline]
 __f2fs_write_data_pages fs/f2fs/data.c:3841 [inline]
 f2fs_write_data_pages+0x1d4d/0x36f0 fs/f2fs/data.c:3879
 do_writepages+0x39a/0x640 mm/page-writeback.c:2569
 filemap_writeback mm/filemap.c:391 [inline]
 filemap_fdatawrite_range mm/filemap.c:416 [inline]
 file_write_and_wait_range+0x36e/0x440 mm/filemap.c:790
 f2fs_do_sync_file+0x5c0/0x1880 fs/f2fs/file.c:367
 vfs_fsync_range fs/sync.c:199 [inline]
 vfs_fsync fs/sync.c:213 [inline]
 do_fsync fs/sync.c:224 [inline]
 __do_sys_fsync fs/sync.c:229 [inline]
 __se_sys_fsync+0x22e/0x2a0 fs/sync.c:227
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f729f8c8137
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffc569c2a80 EFLAGS: 00000202 ORIG_RAX: 000000000000004a
RAX: ffffffffffffffda RBX: 0000555561bd1400 RCX: 00007f729f8c8137
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000003
RBP: 00007f729f904e0e R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 00007ffc569c2af0
R13: 0000000000000003 R14: 00007f729f904e5a R15: 00007ffc569c2b30
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:folio_end_writeback+0x3d9/0x440 mm/filemap.c:1722
Code: d0 a4 ff 48 89 df 48 c7 c6 e0 03 5a 8c e8 7f 55 02 ff 90 0f 0b e8 b7 d0 a4 ff 48 89 df 48 c7 c6 20 fb 59 8c e8 68 55 02 ff 90 <0f> 0b e8 a0 d0 a4 ff 48 89 df 48 c7 c6 e0 03 5a 8c e8 51 55 02 ff
RSP: 0018:ffffc90002f4ef30 EFLAGS: 00010246
RAX: 344f26d9795df000 RBX: ffffea00012510c0 RCX: ffffffff9c191a01
RDX: 0000000000000001 RSI: ffffffff8e8cb626 RDI: 00000000ffffffff
RBP: ffffea00012510c0 R08: ffffffff91e095bf R09: 1ffffffff23c12b7
R10: dffffc0000000000 R11: fffffbfff23c12b8 R12: 1ffffd400024a218
R13: dffffc0000000000 R14: 0000000000000000 R15: 1ffffd400024a219
FS:  0000555561bd1400(0000) GS:ffff88808a724000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f7ca0b5dad0 CR3: 000000001430f000 CR4: 0000000000352ef0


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
