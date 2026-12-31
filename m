Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707691;
	b=z32UKRHitLoTNXz0cMAqvGxgCaDGsUmVuwp8uLMkmCLHPk5j3M7Us+khAKk8h/3M2OIc
	 AADk4bLkR8N8ucvICh1AT8qptoulIgrsYyW+T4U7w/ZHgc56yPZk4734ckfprd8SUFBtc
	 2sCAqpHcDGvj/fGjjNAjRSFQSVX5zVtqhgoZgFjuM9ppEaiGzmdrOv5fwQufp/KfRSj5w
	 GaEJXNb4KDmXOZiCjj3solQz4oO9y6S0q/kYV4wMPg/7TaWkdeL16xzVjZBA6wRbsBeM4
	 JRLXqA5oVF9j+fGIE4hIAYyvVthovXVRvlENhY4rXE+c+JJ/LNaRn6OgwIKkYsOFHDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707691;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=LSQ/pNjqbtGYh1XCV0Ff/K8rLigJQsCQxPJbfRY/DNk=;
	b=U2YiaucmO7iI6uxGV6cGyvdp1MzE9X6ya7exsKZjhIZTMdIGyjL5KWP1SD4KEh85L9XW
	 2fEotfOZe0YNDMQjkvDgFjbf9yPNuzN24SGq4ruSLhPyarYrRs67+emYs0HqTuyEvhTKm
	 jM1coHDUkixC5E7eqN353JmxPu15NvtP4YxXcOgfeuglXMBpaW9EZruf2rKP1tzePt7kf
	 eQVXe3+YiSwhWfvT6ZMRXhxaKOYo2I47/MYV81O+ggHZmy/xL7DdGbr7Onb4M/dbSpiKh
	 /w8+MhjgIv/jzkeSDD9H7crjHMcfZxIIHHFPoq4/yKucM8xoH6ENMRdz6rwnCiTZILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2FF606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-4b94bb43008so1106794b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:01:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707690; x=1799312490;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LSQ/pNjqbtGYh1XCV0Ff/K8rLigJQsCQxPJbfRY/DNk=;
        b=x7CJScF0biQpFaaq0AmlJtbCwAoBLkMfDkb+yMjrjWLo2TRvgHIAlEB4CdYYQlq85H
         MQaOS1CzQXbsVEb7SkKhMI6qTxkODM6rqGaXYO3gXq9VV6Zb6pN8y5ODAE+CIaOpZIGk
         Hyv9GQtlK5oOI9xuiHbgSVkuh5dwVza/PJCHmc7f8Zx54F2YhKxg3pZ0PpaGC2uxNAyX
         3j11dsF72eOXTgVXERBJsN2WePPL8R4VFAPJHuS/738aee6L3aScMKhkzYPksARB47Hn
         DQJku9wia9MJ+/yNIPEL6gj1t6v+iRs4JyUewqrDEhd24hqFB26oYyXoVFn5oWT67Zkc
         B/OQ==
X-Forwarded-Encrypted: i=1; AL+hErGyRcO7GCb8ViqV1wXRqNNqC7L1DZXXc3wofVbopCyLMAjweK6GXsOsmQgEDdaltmrgDljL39ElUNSdjI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgJxRMvX1Fo0jid12o2wtDyA8YvXzbQZdMvA7mo1axSa89OQvS
	FepS+LsoH0mbbvx2/C7t6WUY2VXe5Ut2h7HlnmHu8DL/Mp17sqwoEn1rfagvgWm0w7dBlESx4qR
	Ci+uLwXIGaLutVYZBMI5pELx97Cr5aH6E9FlclqyxR3H0HM8AdMTcaAXM9H4=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:660c:b0:599:db03:f533 with SMTP id
 5614622812f47-599db03f820mr253591b6e.15.1798707690444; Thu, 31 Dec 2026
 01:01:30 -0800 (PST)
Date: Thu, 31 Dec 2026 01:01:30 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3619ea.2d87765f.1a89df.0022.GAE@google.com>
Subject: [syzbot] [mm?] KMSAN: uninit-value in sw842_decompress (3)
From: syzbot <syzbot+c57728cc946747c9f5fd@syzkaller.appspotmail.com>
To: davem@davemloft.net, haren@us.ibm.com, herbert@gondor.apana.org.au, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=140f51ff980000
kernel config:  https://syzkaller.appspot.com/x/.config?x=460eede322bee63d
dashboard link: https://syzkaller.appspot.com/bug?extid=c57728cc946747c9f5fd
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/dc93d7dc8743/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e63cc7dc2670/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/28639e7c025c/bzImage-a79543c1.xz

AI-generated root cause summary:
KMSAN reports an uninitialized-value read in `sw842_decompress()`
(`lib/842/842_decompress.c:306`) on the 5-bit opcode `op` loaded by
`next_bits(&p, &op, OP_BITS)` at line 300, whose origin points directly to
`alloc_zpdesc()` (`mm/zsmalloc.c:299`) inside `zs_store() -> alloc_zspage()`
with no intermediate `__msan_memcpy` origin chain. Static audit ruled out the
obvious hypotheses: `mm/zsmalloc.c` is KMSAN-instrumented (not excluded in
`mm/Makefile`), `obj_write()` and `zs_obj_read_sg_begin()` use matching offset
and `ZsHugePage()` calculations, `zs_store()` holds `zspage_read_lock()` across
`obj_write()` on reused zspages (and new zspages are not yet published or
movable), `__zs_compact()` and `zs_page_migrate()` hold
`zspage_write_trylock()`, `zswap_store_page()` handle/xarray lifecycle is
consistent, and `lib/842/842_decompress.c` bit-reader helpers properly bound
reads against `p->ilen`. Because the verified code paths appear sound, the exact
trigger that left the byte read by `next_bits()` with the original untouched
`alloc_zpdesc()` KMSAN poison/origin remains inconclusive (potentially an
elusive race, state corruption, or KMSAN metadata-propagation edge case not
captured in the report).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=c57728cc946747c9f5fd

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+c57728cc946747c9f5fd@syzkaller.appspotmail.com

=====================================================
BUG: KMSAN: uninit-value in sw842_decompress+0x78f/0x1860 lib/842/842_decompress.c:306
 sw842_decompress+0x78f/0x1860 lib/842/842_decompress.c:306
 crypto842_sdecompress+0x46/0x60 crypto/842.c:53
 scomp_acomp_comp_decomp+0xaf2/0x11b0 include/crypto/internal/scompress.h:-1
 scomp_acomp_decompress+0x30/0x40 crypto/scompress.c:286
 crypto_acomp_decompress+0x598/0xe10 crypto/acompress.c:297
 __zswap_decompress+0x388/0x910 mm/zswap.c:996
 zswap_decompress+0x336/0x470 mm/zswap.c:1034
 zswap_load+0x1b3/0x6c0 mm/zswap.c:1771
 swap_read_folio+0x9d5/0x13d0 mm/page_io.c:513
 swapin_sync+0x1b1/0x210 mm/swap_state.c:768
 do_swap_page+0x13e7/0x8a70 mm/memory.c:5118
 handle_pte_fault mm/memory.c:6775 [inline]
 __handle_mm_fault mm/memory.c:6924 [inline]
 handle_mm_fault+0x3256/0x7760 mm/memory.c:7091
 do_user_addr_fault+0x181f/0x2610 arch/x86/mm/fault.c:1343
 handle_page_fault arch/x86/mm/fault.c:1483 [inline]
 exc_page_fault+0x70/0xb0 arch/x86/mm/fault.c:1536
 asm_exc_page_fault+0x2b/0x30 arch/x86/include/asm/idtentry.h:595

Uninit was stored to memory at:
 next_bits+0xabe/0xd90 lib/842/842_decompress.c:118
 sw842_decompress+0x1bc/0x1860 lib/842/842_decompress.c:300
 crypto842_sdecompress+0x46/0x60 crypto/842.c:53
 scomp_acomp_comp_decomp+0xaf2/0x11b0 include/crypto/internal/scompress.h:-1
 scomp_acomp_decompress+0x30/0x40 crypto/scompress.c:286
 crypto_acomp_decompress+0x598/0xe10 crypto/acompress.c:297
 __zswap_decompress+0x388/0x910 mm/zswap.c:996
 zswap_decompress+0x336/0x470 mm/zswap.c:1034
 zswap_load+0x1b3/0x6c0 mm/zswap.c:1771
 swap_read_folio+0x9d5/0x13d0 mm/page_io.c:513
 swapin_sync+0x1b1/0x210 mm/swap_state.c:768
 do_swap_page+0x13e7/0x8a70 mm/memory.c:5118
 handle_pte_fault mm/memory.c:6775 [inline]
 __handle_mm_fault mm/memory.c:6924 [inline]
 handle_mm_fault+0x3256/0x7760 mm/memory.c:7091
 do_user_addr_fault+0x181f/0x2610 arch/x86/mm/fault.c:1343
 handle_page_fault arch/x86/mm/fault.c:1483 [inline]
 exc_page_fault+0x70/0xb0 arch/x86/mm/fault.c:1536
 asm_exc_page_fault+0x2b/0x30 arch/x86/include/asm/idtentry.h:595

Uninit was created at:
 __alloc_frozen_pages_noprof+0x801/0x1160 mm/page_alloc.c:5606
 __alloc_pages_noprof mm/page_alloc.c:5617 [inline]
 alloc_pages_node_noprof+0x96/0x190 mm/page_alloc.c:5631
 alloc_zpdesc mm/zsmalloc.c:299 [inline]
 alloc_zspage+0x28e/0x1820 mm/zsmalloc.c:1048
 zs_store+0x8ba/0x1fc0 mm/zsmalloc.c:1341
 zswap_compress mm/zswap.c:950 [inline]
 zswap_store_page mm/zswap.c:1550 [inline]
 zswap_store+0x2888/0x4340 mm/zswap.c:1663
 swap_writeout+0x720/0x1230 mm/page_io.c:249
 pageout mm/vmscan.c:619 [inline]
 shrink_folio_list+0x7264/0x9bd0 mm/vmscan.c:1857
 evict_folios mm/vmscan.c:5451 [inline]
 evict_folio_lists+0x47d4/0x6ef0 mm/vmscan.c:5630
 try_to_shrink_lruvec+0x14b6/0x4000 mm/vmscan.c:5685
 shrink_one+0x545/0xc40 mm/vmscan.c:5750
 shrink_many mm/vmscan.c:5816 [inline]
 lru_gen_shrink_node mm/vmscan.c:5903 [inline]
 shrink_node+0xa246/0xb2e0 mm/vmscan.c:6928
 kswapd_shrink_node mm/vmscan.c:7720 [inline]
 balance_pgdat mm/vmscan.c:7891 [inline]
 kswapd+0x4f2b/0x7800 mm/vmscan.c:8166
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

CPU: 0 UID: 0 PID: 5240 Comm: dhcpcd Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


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
