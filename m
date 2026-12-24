Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123718;
	b=jkeDpKnY6gX41V3Na/HOZov3FiCxIOa+VgolWwO1T3VHb+Xwx02Yf4xkZmRWqfc6uKOE
	 Rgnbvq0+nTZfp/EwPD27/akn8aOEApeaztddntqLQtnUQZVJyf/OU8Twuu3SHIVOfP70h
	 sVGItGiLTptpt6JYOiJsOQxx9K0v+2cTSpT6vtnswt/1Y38gnJBGesAPycl5oWy5iHgRI
	 doJ9OJIpdIRZ+zqeMlTZB0GdK74wRjyme2hI6T4n1nOKzG1DD91tpIJX1RqzsN22LujCV
	 55YL0VN8COm0oaflsHi04To22QBCP5ROpr2I1r+SqY00ew0WZZeG1EBqSILDv8MqHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123718;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=F2s+qCT7SK4tWaHYvP729ypipaOTf2cPYip7hOUdK4I=;
	b=FWXPNwckBfgbw83bAivL6jYlhT/VNxG/PN0kNs1AOlDBnx8xSajqV75iqEMWcEsMsKGR
	 4jwyyKrDjEaznZrCbRXV90HQO/P14zIWYsdPJ0O7MIHv5c8/oVsz1p8JdQ+pJtIRrLo9Z
	 q0q+T0O5kjj5YlZ/b33aQCFw9snRf1mWw8LG+iGAO78lkP6yBqTS+KA2b434JxREGX4XG
	 DpwLg4IsZHmDLjs//4nnqJ6Be6IDaVAW/EvUCy8UQLRRH+42HZTgfM0lIOhlLyZ4DDbhU
	 v8GdJ6Yva5BGtrSSO0Bw2JwweCJD7gNjU7htUw/ph2mwd6w4pVJ5hNZwS/59cBop3MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB17606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-58688320465so3350919b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:48:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798123717; x=1798728517;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F2s+qCT7SK4tWaHYvP729ypipaOTf2cPYip7hOUdK4I=;
        b=yoyn0bILXaZn6gIXsMO89t03CvQYLpThybj86RNmTMEZal0oBpXHevQ+m9v3p7QE5+
         5obXW0Iy3y/zgvVdmAg2gA18cS31xQEozfI9Y8gOmo2e6ZiQv5uuKRov6Sps74wJYzvE
         JUypWfo6Ub7BxmVTZYKeHzN4NdES/H4S3NsL73TiqaTXKcN9ERwZEGeMhHhQvE7Fcah+
         RX1jN4ZCWAd3nwyhFQNhv4kAuCLz9PCwOUXRLmBvuziY5kzxmJQXBi7VrbJVu3qAIIdO
         Wm9zUKwmQciprQ1B9L1OfXUc4F7h1q6ka4hdCGvATEFtLOd46eTaBOjlhlCm5tpUBRRd
         EwAw==
X-Forwarded-Encrypted: i=1; AL+hErGmmbOl4LEYaA+GB/MjlB1RFZqNIVzioC9QFNNmW79GLZCeyyw3m6EW+O3qz1FmDVI5BuNSZ2d0PigmZFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCAlh8S8GuctJasTZWeApLY5LEYkd86GPRZ7JmgAIU+Nk0c9qS
	RKV4zYEvnslWs+1pWu88Yt/6tN4eUJM8bZw+qYhwewC17U+PGx5r/4KF/T2qtnMdoQLbLGzUjMw
	q6YKT2/OLwtT9BzghbHW/WdHJiTCU7advyjlFS+/aj9scXYiDv0PSGy+7SeM=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1308:b0:586:59a8:f46e with SMTP id
 5614622812f47-5899dccf05amr7943774b6e.32.1798123717464; Thu, 24 Dec 2026
 06:48:37 -0800 (PST)
Date: Thu, 24 Dec 2026 06:48:37 -0800
In-Reply-To: <6b2c13c3.ae0c2b3a.1ce7c2.000f.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d30c5.7f7ffe79.20474.0000.GAE@google.com>
Subject: Re: [syzbot] [ntfs3?] KMSAN: uninit-value in ntfs_iomap_begin (3)
From: syzbot <syzbot+6e9a4e07b1542f705b62@syzkaller.appspotmail.com>
To: almaz.alexandrovich@paragon-software.com, linux-kernel@vger.kernel.org, 
	ntfs3@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=127da039580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=91dc2afa3484dd
dashboard link: https://syzkaller.appspot.com/bug?extid=6e9a4e07b1542f705b62
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=10574fb5580000

The issue was bisected by AI to:

commit 8100b9f6561f61529795bd271dd743bdeb06a073
Author: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Date:   Wed Oct 7 21:59:11 2026 +0000

    fs/ntfs3: allow a zero cluster count for resident attributes

reasoning:      https://syzkaller.appspot.com/ai_job?id=f727c472-69e5-4e18-9e96-ce620647394f

AI-generated root cause summary:
When mounting a corrupted NTFS volume whose non-resident $DATA attribute reports
alloc_size covering a VCN that is not mapped by its unpacked runlist,
attr_data_get_block_locked() in fs/ntfs3/attrib.c returns 0 (success) with *len
= 0 and leaves *lcn uninitialized when new == NULL. In ntfs_iomap_begin()
(fs/ntfs3/inode.c), local variable lcn is declared uninitialized and compared
against EOF_LCN (line 992) and RESIDENT_LCN (line 1008) before checking `if
(!clen)` (line 1026), triggering the KMSAN uninit-value report. Additionally,
the same contract violation affects ntfs_compress_write() (fs/ntfs3/file.c),
which compares uninitialized lcn against SPARSE_LCN without checking !clen,
potentially looping infinitely if lcn happens to equal SPARSE_LCN.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=6e9a4e07b1542f705b62

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+6e9a4e07b1542f705b62@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 8100b9f6561f ("fs/ntfs3: allow a zero cluster count for resident attributes")

loop0: detected capacity change from 0 to 2048
=====================================================
BUG: KMSAN: uninit-value in ntfs_iomap_begin+0x8bf/0x1610 fs/ntfs3/inode.c:992
 ntfs_iomap_begin+0x8bf/0x1610 fs/ntfs3/inode.c:992
 iomap_iter_next include/linux/iomap.h:389 [inline]
 ntfs_iomap_next+0xdff/0x1340 fs/ntfs3/inode.c:2339
 iomap_iter+0x67/0xbc0 fs/iomap/iter.c:122
 iomap_read_folio+0x6ad/0xe20 fs/iomap/buffered-io.c:688
 ntfs_read_folio+0x79b/0x7f0 fs/ntfs3/inode.c:863
 filemap_read_folio+0xcd/0x360 mm/filemap.c:2570
 do_read_cache_folio+0x8f6/0x10a0 mm/filemap.c:4221
 do_read_cache_page mm/filemap.c:4287 [inline]
 read_cache_page+0x63/0x1d0 mm/filemap.c:4296
 read_mapping_page include/linux/pagemap.h:957 [inline]
 inode_read_data+0xb3/0x4f0 fs/ntfs3/inode.c:1282
 ntfs_fill_super+0x8140/0x90c0 fs/ntfs3/super.c:1680
 get_tree_bdev_flags+0x6f2/0x930 fs/super.c:2111
 get_tree_bdev+0x38/0x50 fs/super.c:2134
 ntfs_fs_get_tree+0x35/0x40 fs/ntfs3/super.c:1870
 vfs_get_tree+0xae/0x5d0 fs/super.c:2171
 fc_mount fs/namespace.c:1306 [inline]
 do_new_mount_fc fs/namespace.c:4094 [inline]
 do_new_mount+0x88a/0x1a60 fs/namespace.c:4170
 path_mount+0x7a2/0x2150 fs/namespace.c:4521
 do_mount fs/namespace.c:4534 [inline]
 __do_sys_mount fs/namespace.c:4761 [inline]
 __se_sys_mount+0x704/0x7f0 fs/namespace.c:4738
 __x64_sys_mount+0xed/0x180 fs/namespace.c:4738
 x64_sys_call+0xe65/0x3350 arch/x86/include/generated/asm/syscalls_64.h:166
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Local variable lcn created at:
 ntfs_iomap_begin+0x175/0x1610 fs/ntfs3/inode.c:953
 iomap_iter_next include/linux/iomap.h:389 [inline]
 ntfs_iomap_next+0xdff/0x1340 fs/ntfs3/inode.c:2339

CPU: 0 UID: 0 PID: 6131 Comm: syz-executor130 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================
