Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129235;
	b=c0dnZODQ5QbVy/WaEGCjNk4UQYrbXXKrpuE7OzeNxtkfYC123Qyp9hH1BK4xnD1fT6WH
	 HaPc/GlkRoyWBMz9yLgMQ2K1xAR4MPxdfVTmQKWuiakK/DXXHoFsIPo9g5Mt4XdQv4gMm
	 i8cWdlRu6Rt+kFpusJmuDrUq7mFza37gWXdhFsI2SH465J8ZJkYhXFi0/3OY2jHVbtDkv
	 YvFOw3wznfNDu+MtKSE1Rd5HuKAS4XbAVUJGj4Va8pL1F3yvO/haYOw1O1bGyj4HnEfuu
	 M8foDFSpoICGOQ9WO0cTyKA0ALWEwEYmwV+egO90ZnEDrZDDohNSSEy3TMXOEqwNDow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129235;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=j79qfI2jSDSRsmKHhE4fDaIyXA/Kd7BlTGpMPOgrBJg=;
	b=2ZTElPX4QUou/N7sm1ovMESvf5nJ3JmW3XhWdyU6Z2wO4dgA/rWNVXlT+YZoBveZfTU6
	 VyGC4r2rdIUiY/xopBBsVwOLc0FgiQpfdEeC3AasFxOGLoAvRGiZE6mwLHMBnmn+G9L2D
	 z6st0PoNT7RLVFOx3QFm5DDH2FAxS2cugEpjgLAf6vqk/ho21SaSQBtMvd2N8TCIg5i3B
	 usm4mQQcJS6YpYZf2qeB4S2Z8/dEhJONZid0bkG7YqUDwVBGDQnekVqlF3QcKugTobPR4
	 dq8y6cu6mLHrGgJxKSaY8klaelpJW2/9fckEK9BuXU3wj+dBYRL6M6oYruxpi87cWeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80371606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80371606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4cc89e86e4dso3424354b6e.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:20:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798129234; x=1798734034;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j79qfI2jSDSRsmKHhE4fDaIyXA/Kd7BlTGpMPOgrBJg=;
        b=GH5VzysWTFfMI4z0kL0QOSSlOrXBcGBc0kcpTznM4Uyy2I7UjU57+powMGFFUhoDbm
         LtlXgIQmTw0kHX7EgN+BYZ+iHUPcDFBTIWH2SmG+x2ENG9qLyHKa/PGIWzTR1yzv+Q+N
         kYaGXaTQM3xiybRvQfCDPWQrzoA0n1v46CiNJitachD3IkfdW2D7h76HfJs+pr9Cl7u2
         PdxFIiW/MI+N9XX9KGiN7Ema4au2NnziytiifX90bwhoBGLss2sxc7ZP71rgol3Y4CRZ
         4wHjlytXg0UnZ64bgvQf173N0pTWWoutyJoagv1XTIH24omY+ep0562cR+13wNKgYLXN
         M3BQ==
X-Forwarded-Encrypted: i=1; AL+hErEE9kTR9OV6KVz4AlICYPyZu/ssWw8/DSm0LUnbH73vON0gOOgcUS7AALrrG5LamLDiAaAKwq+Aknz18qw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOfuiaX2r56Rw1IzIxbpHszG4Em5Qg2QgtJ6LazPofsFMtnGsN
	fAa7buS8/TjpkXXkB77/dqlFI4Z+CTn01ZZ1Q5j3r2C0EWSm44lAVZXY+YoGBG2rQIiR6pTpkVH
	Nc3+MBpM0VfOpATqAqFsRAeFsohfaoMoAlH5UVb7onmrXZGP4YbALGVL6qBg=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:150c:b0:568:d66f:6327 with SMTP id
 5614622812f47-589a3b9449fmr7962437b6e.51.1798129234518; Thu, 24 Dec 2026
 08:20:34 -0800 (PST)
Date: Thu, 24 Dec 2026 08:20:34 -0800
In-Reply-To: <6b2c84c2.2b5b5d80.356c7.0a21.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d4652.c835f8c0.2fdb71.0014.GAE@google.com>
Subject: Re: [syzbot] [dm?] KMSAN: uninit-value in _find_first_zero_bit
From: syzbot <syzbot+3de65d76e09d6917dd63@syzkaller.appspotmail.com>
To: agk@redhat.com, bmarzins@redhat.com, dm-devel@lists.linux.dev, 
	iliastsi@arrikto.com, linux-kernel@vger.kernel.org, mpatocka@redhat.com, 
	ntsironis@arrikto.com, snitzer@kernel.org, snitzer@redhat.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1072c365580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=91dc2afa3484dd
dashboard link: https://syzkaller.appspot.com/bug?extid=3de65d76e09d6917dd63
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=12173753580000

The issue was bisected by AI to:

commit 7431b7835f554f8608b415a02cf3c3f086309e02
Author: Nikos Tsironis <ntsironis@arrikto.com>
Date:   Wed Sep 11 14:36:40 2019 +0000

    dm: add clone target

reasoning:      https://syzkaller.appspot.com/ai_job?id=2b144054-6679-49ca-8bad-becc918291d3

AI-generated root cause summary:
`dm_clone_metadata_open()` allocates `cmd->region_map` using `kvmalloc()`
instead of `kvzalloc()` (`drivers/md/dm-clone-metadata.c:571`), leaving the
bitmap uninitialized (unlike `dirty_words` and `dirty_regions` in
`__dirty_map_init()`, which use `kvzalloc()`). `__load_bitset_in_core()`
populates bits `0 .. cmd->nr_regions - 1` individually via `__assign_bit()`,
which on x86 executes inline assembly `bts`/`btr` with an input-only `"m"`
operand and no KMSAN unpoisoning (`instrument_write()` only invokes
KASAN/KCSAN), so KMSAN continues to treat the buffer as uninitialized.
Additionally, when `cmd->nr_regions` is not a multiple of `BITS_PER_LONG`, the
trailing padding bits in the last `unsigned long` word are genuinely never
written. When `dm_clone_metadata_open()` subsequently calls
`bitmap_full(cmd->region_map, cmd->nr_regions)` (line 592),
`_find_first_zero_bit()` reads full `unsigned long` words and branches on
`~addr[idx]`, triggering the KMSAN uninit-value report.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3de65d76e09d6917dd63

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+3de65d76e09d6917dd63@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 7431b7835f55 ("dm: add clone target")

loop0: detected capacity change from 0 to 8192
loop1: detected capacity change from 0 to 2048
loop2: detected capacity change from 0 to 2048
=====================================================
BUG: KMSAN: uninit-value in _find_first_zero_bit+0x111/0x130 lib/find_bit.c:149
 _find_first_zero_bit+0x111/0x130 lib/find_bit.c:149
 find_first_zero_bit include/linux/find.h:391 [inline]
 bitmap_full include/linux/bitmap.h:486 [inline]
 dm_clone_metadata_open+0x9e9/0x1100 drivers/md/dm-clone-metadata.c:592
 clone_ctr+0xd6f/0x1b50 drivers/md/dm-clone-target.c:1829
 dm_table_add_target+0xb42/0x1810 drivers/md/dm-table.c:736
 populate_table drivers/md/dm-ioctl.c:1602 [inline]
 table_load+0x69b/0x17a0 drivers/md/dm-ioctl.c:1645
 ctl_ioctl drivers/md/dm-ioctl.c:2212 [inline]
 dm_ctl_ioctl+0x1549/0x1c20 drivers/md/dm-ioctl.c:2234
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0x23c/0x400 fs/ioctl.c:590
 __x64_sys_ioctl+0x97/0xf0 fs/ioctl.c:590
 x64_sys_call+0x302f/0x3350 arch/x86/include/generated/asm/syscalls_64.h:17
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Uninit was created at:
 slab_post_alloc_hook mm/slub.c:4785 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 __do_kmalloc_node mm/slub.c:5600 [inline]
 __kvmalloc_node_noprof+0x7cb/0x1800 mm/slub.c:7207
 dm_clone_metadata_open+0x26c/0x1100 drivers/md/dm-clone-metadata.c:571
 clone_ctr+0xd6f/0x1b50 drivers/md/dm-clone-target.c:1829
 dm_table_add_target+0xb42/0x1810 drivers/md/dm-table.c:736
 populate_table drivers/md/dm-ioctl.c:1602 [inline]
 table_load+0x69b/0x17a0 drivers/md/dm-ioctl.c:1645
 ctl_ioctl drivers/md/dm-ioctl.c:2212 [inline]
 dm_ctl_ioctl+0x1549/0x1c20 drivers/md/dm-ioctl.c:2234
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0x23c/0x400 fs/ioctl.c:590
 __x64_sys_ioctl+0x97/0xf0 fs/ioctl.c:590
 x64_sys_call+0x302f/0x3350 arch/x86/include/generated/asm/syscalls_64.h:17
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

CPU: 1 UID: 0 PID: 6149 Comm: syz-executor223 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================
