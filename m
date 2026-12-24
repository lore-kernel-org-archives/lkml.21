Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079684;
	b=PJ+vGM8vqsBVO1gfC+4irYIRQAjKaoD6QRpfQGU9CRS8PeghW3wehjzxb/YTkIxHhr/s
	 6GZZ217CtPD5fNEYdip6w4jJT+FeRGu0oRc4Zl8IGiAAqkyIIsT2/0iUbwncCq4CyrOU3
	 OuyOPbGghHMJ5tZBIHtrK0E5CPlvXIoTJb2VJweRfDeizjf8w45ZkuXugicVtvPtuBB5u
	 h4FApMLlfkKBwz0D6omCSqhvK2ILIrEjP4zuRKBgxAZ9WUaR0uEK5QBDEHBrnlxvpkh8g
	 cb3Fd8mJM5/nuTdI7Uow0FPxFR3i2Uti7hPNSYYNaolrUbvpaRpRQHWR6zFnFs9VGcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079684;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=u23YQxYCMEq5ufQpIWRh/R7UTJjHNlnAP4+BeZ4x5kM=;
	b=3TijL2OWSvKZGqBE8bwlrq4vricQDWVFLQNUe4RrqGk3kWw05MI8yMgPT0fuN54Xk0DX
	 zgiZRQ3vDanLnHj8M4a41h3hXYPMVzO4RAWDT6V9DHW8nU2xsrD4MTRw9UbZrr2cZz9l2
	 /LpGuhPNwQz5u7QtN7d/laDCYUcUpz+5eip5PICqCgEsvgkScqOjlMZD6wTb/MM6Ufp7r
	 SQrLf2wpjLUEqZl6L92Yq38uqUNWBoWxdP8cbcr9uYQb2iPUKQaW8rJzQJyfsKTgWrzyE
	 58NwkLjP8X2klY+PLr5pHt2i6Le5HM3zcEk7lgkak3MqPdWT4Ad1YpbADL5f3GQqmdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.80
Received: from mail-ot1-f80.google.com (mail-ot1-f80.google.com [209.85.210.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8E4606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C8E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f80.google.com with SMTP id 46e09a7af769-863a494dddaso3970831a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:34:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079682; x=1798684482;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u23YQxYCMEq5ufQpIWRh/R7UTJjHNlnAP4+BeZ4x5kM=;
        b=RdZH0ItH+pFWtjSt6lfcnzMzSNP1rWhW3yC8zt5QLCwX+HBtFUN8+jjN6NyquTX0/e
         w9k031Sk0I0k4wmzGN1RKNa9Djca1gBWB9hfsSLxBPIjEooXy7wwzIc9tCDlU9u18TU+
         ll+V+QX54j7rvzzv9IjUILv49BePE71CQF9Ex7XPbl3kJXbD1KygwjkDLx9jhT+HIT/A
         sjClEmBVMqzaEddJKn8FF1P6DXyH7dRUNUhfpq5yC0+OaVegz87whrGZEYwBXDeYgyEL
         67k7TdDu1h0cDBXnhBsiGBa7bXcNuslhtTJP3YSeSbBjy0ruCh2q/tz0l9mk7baLZ2vD
         8DRA==
X-Forwarded-Encrypted: i=1; AL+hErFo3YAh3C7TlEoPtIHCmLHI1VbKeed6Fjush6NFCDKATwYwRaqaFovqz9LZ9Mp+RXUzBj86D8/Qjq0kYno=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeWH6CcAiA5/S+9ksSPRnNjur4Ak4mcb3hNtCPU+g39mF5bDwH
	RhGDLX/saF1SsPRDjmrTTla5hF6W5dA2i35U+dHJjUMmAY2E9OMg53SExJbfr9PNhpdSQJXAazF
	1FKjfbNUrPUe+oKRspPcLYKKQUrJISwvCdzN+HPaAz3/Ehn6WCoPpp78jNes=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1510:b0:568:195a:3ba8 with SMTP id
 5614622812f47-5892d696295mr6211979b6e.29.1798079682703; Wed, 23 Dec 2026
 18:34:42 -0800 (PST)
Date: Wed, 23 Dec 2026 18:34:42 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2c84c2.2b5b5d80.356c7.0a21.GAE@google.com>
Subject: [syzbot] [dm?] KMSAN: uninit-value in _find_first_zero_bit
From: syzbot <syzbot+3de65d76e09d6917dd63@syzkaller.appspotmail.com>
To: agk@redhat.com, bmarzins@redhat.com, dm-devel@lists.linux.dev, 
	iliastsi@arrikto.com, linux-kernel@vger.kernel.org, mpatocka@redhat.com, 
	ntsironis@arrikto.com, snitzer@kernel.org, snitzer@redhat.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c4a6ad67fcaf Merge tag 'perf-tools-for-v7.5-2026-12-21' of..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=110b48ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e827de4d0c646b4
dashboard link: https://syzkaller.appspot.com/bug?extid=3de65d76e09d6917dd63
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e47124d5cc70/disk-c4a6ad67.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/b0b57467f488/vmlinux-c4a6ad67.xz
kernel image: https://storage.googleapis.com/syzbot-assets/5fc8367dd91a/bzImage-c4a6ad67.xz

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

=====================================================
BUG: KMSAN: uninit-value in _find_first_zero_bit+0x111/0x130 lib/find_bit.c:149
 _find_first_zero_bit+0x111/0x130 lib/find_bit.c:149
 find_first_zero_bit include/linux/find.h:391 [inline]
 bitmap_full include/linux/bitmap.h:486 [inline]
 dm_clone_metadata_open+0x9e9/0x1100 drivers/md/dm-clone-metadata.c:592
 clone_ctr+0xd6f/0x1b50 drivers/md/dm-clone-target.c:1829
 dm_table
 dm_table_add_target+0xb42/0x1810 drivers/md/dm-table.c:765
 populate_table drivers/md/dm-ioctl.c:1602 [inline]
 table_load+0x69b/0x17a0 drivers/md/dm-ioctl.c:1645
 ctl_ioctl drivers/md/dm-ioctl.c:2221 [inline]
 dm_ctl_ioctl+0x1549/0x1c20 drivers/md/dm-ioctl.c:2243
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
 dm_table_add_target+0xb42/0x1810 drivers/md/dm-table.c:765
 populate_table drivers/md/dm-ioctl.c:1602 [inline]
 table_load+0x69b/0x17a0 drivers/md/dm-ioctl.c:1645
 ctl_ioctl drivers/md/dm-ioctl.c:2221 [inline]
 dm_ctl_ioctl+0x1549/0x1c20 drivers/md/dm-ioctl.c:2243
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0x23c/0x400 fs/ioctl.c:590
 __x64_sys_ioctl+0x97/0xf0 fs/ioctl.c:590
 x64_sys_call+0x302f/0x3350 arch/x86/include/generated/asm/syscalls_64.h:17
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

CPU: 1 UID: 0 PID: 20668 Comm: syz.3.5694 Tainted: G             L       syzkaller #0 PREEMPT(lazy) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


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
