Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937611;
	b=C/GFMkiYKeCfOZEZM8QtVPWMFEPwEjYfyCy9a6gzsw7TIkjCHTKGOQhf/XE3XCz7PPz3
	 oocvqW8Ysp4dR0/eBBoXsi8e8Lqqv8QZFSEb1Wcc99y/mzgJ/XY/gWrz3QOT7rfgBF0l/
	 339xLkIP2wUWUxs+9ZnbOHKRTa/tfvIHi5K3zYDK9YwcdTFSYxbeQK/8AQQRJT3RO9YdC
	 UPx5FVgWaxeGvcJ9PsrmO5wPiS0s0PMV3Hbbby8v5AKA9m0/ebgZ7Nma7RIShJVMoTh2A
	 0qiP7rXvWIpuWQUv2FNliEdHAtaG5hjMFU5Mkthq0K8enzCI4rEtj/tO36Zp0TnYnXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937611;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=8wscOAXAcguxlF5bu1uIAklO/RL7Pn4Dj0JS33IkllE=;
	b=pXSOqvkyMFxOJnzk0Eopp/BRPz1JNTloIBsjMo92vNfEs5apy3XEjaxKuCwtlRpRlHJV
	 Raucy/UL2FEDnPo7xLaK18mpueTtuw4bveQRgUdsKldtkKSECuuss1AhMyCxKI4YkeOyW
	 J+H7RnNF4O79xfyG50mYUhStkZoh4B2UbakV6ihRA0huhVUg9dVzX/MndyIHJb5xKu0Tl
	 Lck+nkqczQC3Ycq0dEhpTs8aoDiT72jxqf+GR9Y9lvX8Vx8b5T9rdzLiU/no3laj3nfTf
	 O219oZxY5ICKo8RXdQMUP+1RY1ZknoaZydVcd4HyoZjVYmUW4g7vJMoEu1Li7wptiKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.208
Received: from mail-oi1-f208.google.com (mail-oi1-f208.google.com [209.85.167.208])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6293606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6293606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f208.google.com with SMTP id 5614622812f47-4eb0b989f0eso781754b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937609; x=1798542409;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8wscOAXAcguxlF5bu1uIAklO/RL7Pn4Dj0JS33IkllE=;
        b=R15cHZYTlugSwu7P2JrhqOulVjVnvlhZU0XnpjmeGua9sZEyX6qKmXLeaJ4xyC2351
         ANa1uRQiq/9tdTCdaK6WjMUt8bFz11yTDfQpunnRzWIwlANUUe2/G+nQ6bbw8QiVTLxj
         DY0JPXZ9v3iAQUNFSh8omUooFYnTkC1kPlBsCNOq0mCUlvoZ4AytT+zoeLSB17lx50O1
         6KOBkbeiG/hWC7+2mcUpIWSa/nVwiNQaxDjLixFumc83NLsEJWDAKF0xEBSpkHwA0EMC
         uR3HMyQYTEPwT31fdIBrjroPijsAE22sNMLuDrAL2uqrjrDGkssbOsMJB894dZ/LX11I
         LkQA==
X-Forwarded-Encrypted: i=1; AL+hErEt68Wowxe5TWOQKkUVhTtK6BspCBs8iALn9Gf542ypxC87fJAqHNj7qq/eJnGpbnlq2hmHhOnjcKT4Ivo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUCPwSIyGoCFguVKeEqxnNEn7kPD/60NiNd9UWC+hp0uxbU9m1
	1MdRDejng+7eL+TvA7C/JMBrLWedi93EDEyhjbOIB9bZwWDU1ab8DRnYC2FMS6EEU2KayB7QPkN
	C6Z47UKp86yG0bIxBFas+/i7Zp2MVwLA7tNNKhMQjgD/nmSir6+OXya0pxqs=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5086:b0:568:195a:3bb0 with SMTP id
 5614622812f47-5892d1906afmr1798088b6e.23.1797937609709; Tue, 22 Dec 2026
 03:06:49 -0800 (PST)
Date: Tue, 22 Dec 2026 03:06:49 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2a59c9.2b5b5d80.356c7.0a17.GAE@google.com>
Subject: [syzbot] [exfat?] KCSAN: data-race in copy_folio_from_iter_atomic / fat_time_unix2fat
From: syzbot <syzbot+76cd21d4c2f8abc1ab77@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, baolin.wang@linux.alibaba.com, david@kernel.org, 
	exfat@lists.linux.dev, hughd@google.com, linkinjeon@kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, sj1557.seo@samsung.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    015013480955 Merge tag 'riscv-for-linus-7.4-rc8' of git://.=
.
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=3D137308ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D56904b035e217f5=
a
dashboard link: https://syzkaller.appspot.com/bug?extid=3D76cd21d4c2f8abc1a=
b77
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/9fc7ea5478db/disk-=
01501348.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/6176813a0b9b/vmlinux-=
01501348.xz
kernel image: https://storage.googleapis.com/syzbot-assets/4c1ae3d93c81/bzI=
mage-01501348.xz

AI-generated root cause summary:
`__fat_write_inode()` in `fs/fat/inode.c` reads the directory block via
`sb_bread()` and modifies the `struct msdos_dir_entry` fields (including
timestamps via `fat_time_unix2fat()`) in `bh->b_data` without acquiring
`lock_buffer(bh)` or waiting for in-flight writeback. When the underlying b=
lock
device's writeback path (`blkdev_writepages()` -> `__block_write_full_folio=
()`)
has already locked `bh` (`BH_Lock`) and submitted it for asynchronous
writeback=E2=80=94which is read in software by the `loop` driver via
`copy_folio_from_iter_atomic()`=E2=80=94CPU 0 reads `bh->b_data` concurrent=
ly with CPU
1's updates in `__fat_write_inode()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D76cd21d4c=
2f8abc1ab77

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+76cd21d4c2f8abc1ab77@syzkaller.appspotmail.com

loop8: detected capacity change from 0 to 512
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
BUG: KCSAN: data-race in copy_folio_from_iter_atomic / fat_time_unix2fat

read to 0xffff888123c4e600 of 512 bytes by task 4653 on cpu 0:
 memcpy_from_iter lib/iov_iter.c:85 [inline]
 iterate_bvec include/linux/iov_iter.h:123 [inline]
 iterate_and_advance2 include/linux/iov_iter.h:306 [inline]
 iterate_and_advance include/linux/iov_iter.h:332 [inline]
 __copy_from_iter lib/iov_iter.c:261 [inline]
 copy_folio_from_iter_atomic+0x73a/0x1050 lib/iov_iter.c:491
 generic_perform_write+0x36a/0x580 mm/filemap.c:4435
 shmem_file_write_iter+0xc5/0xf0 mm/shmem.c:3726
 lo_rw_aio+0x6e9/0x7a0 drivers/block/loop.c:-1
 do_req_filebacked drivers/block/loop.c:-1 [inline]
 loop_handle_cmd drivers/block/loop.c:1847 [inline]
 loop_process_work+0x569/0xb00 drivers/block/loop.c:1882
 loop_workfn+0x31/0x40 drivers/block/loop.c:1906
 process_one_work kernel/workqueue.c:3512 [inline]
 process_scheduled_works+0x583/0xa90 kernel/workqueue.c:3595
 worker_thread+0x56c/0x770 kernel/workqueue.c:3676
 kthread+0x248/0x2a0 kernel/kthread.c:436
 ret_from_fork+0x146/0x330 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

write to 0xffff888123c4e6b6 of 2 bytes by task 11761 on cpu 1:
 fat_time_unix2fat+0x1c5/0x2a0 fs/fat/misc.c:276
 __fat_write_inode fs/fat/inode.c:937 [inline]
 fat_write_inode+0x40e/0x580 fs/fat/inode.c:965
 write_inode fs/fs-writeback.c:1634 [inline]
 __writeback_single_inode+0x33a/0x7f0 fs/fs-writeback.c:1877
 writeback_single_inode+0x182/0x430 fs/fs-writeback.c:1952
 sync_inode_metadata+0x6e/0xa0 fs/fs-writeback.c:3127
 writeback_inode fs/fat/inode.c:1928 [inline]
 fat_flush_inodes+0x77/0x150 fs/fat/inode.c:1948
 fat_truncate_blocks+0x53f/0x5b0 fs/fat/file.c:429
 fat_write_failed fs/fat/inode.c:221 [inline]
 fat_write_end+0xc7/0x170 fs/fat/inode.c:250
 generic_perform_write+0x3bc/0x580 mm/filemap.c:4438
 __generic_file_write_iter+0x9e/0x120 mm/filemap.c:4534
 generic_file_write_iter+0x77/0x1f0 mm/filemap.c:4560
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x57a/0x9b0 fs/read_write.c:667
 ksys_write+0xdc/0x1a0 fs/read_write.c:719
 __do_sys_write fs/read_write.c:730 [inline]
 __se_sys_write fs/read_write.c:727 [inline]
 __x64_sys_write+0x40/0x50 fs/read_write.c:727
 x64_sys_call+0x154e/0x2550 arch/x86/include/generated/asm/syscalls_64.h:2
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 11761 Comm: syz.8.2191 Not tainted syzkaller #0 PREEMPT(=
lazy)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D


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
