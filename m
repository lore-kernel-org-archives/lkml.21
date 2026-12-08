Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741387;
	b=qLMn5bbTr6+kQz8elLzWZj+0WpnAr2h0Ma1EZ8tAC/bSNQ6AKpu85S1KGFBTmi0oGg8Z
	 jOp5d33yqa6cbpB3pxPLaqrM2wffaEvOUvfzh61kj/WepBLO2XJeADPUBH9KUtImcnBpZ
	 QFq1b9Q3R7EG5oqK64wJ43blrzIwF0vhHngxXF7bv4XUmoBKXHUPsVWBjzrLtqa5Mbcyp
	 6AIzdC7hlGReHFNJsC1thiEE60+3PuddVz1RjQwrgLmry9WWA9klisIq33UKazdODV0eh
	 bjC8ccQ1kbUhY/a0cwms43DhpkMv39LY4K9DpD/y1s4+Cpq4MLqty2qg+j6M+OrJ1nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741387;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=HEe4iuNJYniwkHYtT94aXX5s1IZeq8VUF+zy9zLWWoc=;
	b=qIgXqFez0yyLIuS103EZTuhd5389ADtoCLGDjgE2xhw40Y0BOVPZUpa6ph+S0b7/eVt2
	 H1FCzvgZDOFZRR2YtiqEkkLcC5l4dse5Ngwp97FR2XTo8YFU8ZkaYhYqMVdpZtXGws6rh
	 J+j4uFO0A511cksAGT1EYEecFqD0s+/LfjKM4PaAV4JIg9QfeZPxloe2H7yD79Uiq4fhT
	 xV3UjkOUkV9I23sQYtvb9GbP/fDZTm5PxQqKMf+UsT+XUmIGubjU+BvDwTSnKTlDINpTT
	 D+uYik/AojLewqVfAZMXfnPasau6qxgQ3r+Eu8+irLPGdr4HhcuyvAMy4LRAJbckE5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DB1606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DB1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57391a89682so1698330b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:49:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741386; x=1797346186;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HEe4iuNJYniwkHYtT94aXX5s1IZeq8VUF+zy9zLWWoc=;
        b=aUNFidA0ofo2k0IKDA/ZahbejQGFiLdWmrJ2/j16qVaCGJszYtqSstT401EjOH19Rs
         Ic/jz20ONFLzJLwBbgmWCZHsIusrRDRA7sIGB+sHngFbcBAFU9Q5WhdjgXuokFYBKSny
         Kkx9zJ85z0QSFpAx8zFXcnT498FT7nsIKiRCWJE7/SGOwpossV1tAA4/ZAbMF4SdlrCi
         9U+Gd3MJlfzIsqb0mMVOwsioPEBEgvvFlJnIhjINS2uJ1Xgb6JDaifadjJQoFXx6hrSV
         dA9KJWtoau2Nw6Ng7lutMZfvYbZfEYZlsNhV91b1SMtJcUEnXM0Wg2FplsAO16nAVdtx
         RMaw==
X-Forwarded-Encrypted: i=1; AL+hErFBSYSnpCa647xVcB6+8c2T2f6haa/26yDV29nO/+5GMQpCtQruOMkc+ktu2lPTc5145j00BwA1h5Bx+Sc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hh5BbbOnzJpv1n8z6zctTG14+hMvM9hoPim4d14XiyS7JgBLp
	EzTMqxiuTqwch4NvvezmMFmkbULAN1t+8GQfC0e8QXXtgtd5qXdVtHvJhCMYUI5N7vutFsQwPcL
	l3ND4BF5DzRPqh5CDYUQYOgc/w1x5WLsqZwIlXWG2nG6NG8gimSJlGQ2mWfc=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3091:b0:57e:8312:4dc1 with SMTP id
 5614622812f47-57f207f523amr14558525b6e.25.1796741386054; Tue, 08 Dec 2026
 06:49:46 -0800 (PST)
Date: Tue, 08 Dec 2026 06:49:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b18190a.f374d554.853e3.0012.GAE@google.com>
Subject: [syzbot] [mm?] WARNING in __zswap_pool_empty
From: syzbot <syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, bhe@redhat.com, chengming.zhou@linux.dev, 
	hannes@cmpxchg.org, kasong@tencent.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, nphamcs@gmail.com, syzkaller-bugs@googlegroups.com, 
	yosry@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    292ac9b693fa Linux 7.4-rc6
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
console output: https://syzkaller.appspot.com/x/log.txt?x=1615efbd580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d101084bd46d029c
dashboard link: https://syzkaller.appspot.com/bug?extid=8c0d16449ca24f4c9d82
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-292ac9b6.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/7ad39aa68b38/vmlinux-292ac9b6.xz
kernel image: https://storage.googleapis.com/syzbot-assets/6ae481806791/bzImage-292ac9b6.xz

The issue was bisected by AI to:

commit 2732acda82c93475c5986e1a5640004a5d4f9c3e
Author: Kairui Song <kasong@tencent.com>
Date:   Fri Dec 19 19:43:41 2025 +0000

    mm, swap: use swap cache as the swap in synchronize layer

reasoning:      https://syzkaller.appspot.com/ai_job?id=6ddd54d1-ef2e-4a23-b63e-a52a03e1acc9

AI-generated root cause summary:
In mm/zswap.c, the zswap_pools XArray is configured with XA_FLAGS_LOCK_BH and
modified in __zswap_pool_empty() using xa_erase_bh(), based on the assumption
that the percpu_ref release callback only runs in softirq (or IRQ-enabled)
context. However, when a decommissioned zswap pool's final reference is dropped
synchronously by zswap_entry_free() -> zswap_pool_put() -> percpu_ref_put()
during zswap_invalidate(), it can execute in hardirq-disabled context when
invoked from __remove_mapping() in mm/vmscan.c while holding
swap_cluster_info::lock via swap_cluster_get_and_lock_irq(). Calling
xa_erase_bh() -> spin_unlock_bh() -> __local_bh_enable_ip() with hardirqs
disabled violates BH-enabling IRQ rules and triggers the
lockdep_assert_irqs_enabled() warning in kernel/softirq.c:453.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=8c0d16449ca24f4c9d82

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize layer")

------------[ cut here ]------------
__lockdep_enabled && !this_cpu_read(hardirqs_enabled)
WARNING: kernel/softirq.c:453 at __local_bh_enable_ip+0xc4/0x120 kernel/softirq.c:453, CPU#2: syz.0.1875/14043
Modules linked in:
CPU: 2 UID: 0 PID: 14043 Comm: syz.0.1875 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:__local_bh_enable_ip+0xc4/0x120 kernel/softirq.c:453
Code: 00 e8 80 c6 0c 00 e8 6b 37 4b 00 fb 65 48 83 3d 09 af f0 13 00 74 50 5b 5d c3 cc cc cc cc 65 8b 05 c5 f3 f0 13 85 c0 75 99 90 <0f> 0b 90 eb 93 e8 62 39 4b 00 eb 94 48 89 ef e8 68 d3 1d 00 eb 9d
RSP: 0018:ffffc900078d6bb0 EFLAGS: 00010046
RAX: 0000000000000000 RBX: 0000000000000201 RCX: 1ffffffff24d6e08
RDX: 0000000000000000 RSI: 0000000000000201 RDI: ffffffff8281e351
RBP: ffffffff8281e351 R08: 0000000000000000 R09: fffffbfff203e904
R10: ffffffff901f4823 R11: 0000000000000001 R12: ffff888027ef3c18
R13: 0000000000000000 R14: ffff88803f9a34d8 R15: 0000000000000001
FS:  00007f2d6248d6c0(0000) GS:ffff8880d4656000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f49e0dd2ff8 CR3: 00000000392bf000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 spin_unlock_bh include/linux/spinlock.h:407 [inline]
 xa_erase_bh include/linux/xarray.h:648 [inline]
 __zswap_pool_empty+0x81/0x1c0 mm/zswap.c:444
 percpu_ref_put_many.constprop.0+0x26c/0x2a0 include/linux/percpu-refcount.h:336
 percpu_ref_put include/linux/percpu-refcount.h:352 [inline]
 zswap_pool_put mm/zswap.c:466 [inline]
 zswap_entry_free+0x27f/0x640 mm/zswap.c:784
 zswap_invalidate mm/zswap.c:1717 [inline]
 zswap_invalidate+0xe8/0x160 mm/zswap.c:1700
 swap_range_free mm/swapfile.c:1391 [inline]
 __swap_cluster_free_entries+0x5fc/0xc80 mm/swapfile.c:2037
 __swap_cache_do_del_folio+0xc67/0xfe0 mm/swap_state.c:303
 __remove_mapping+0xc6a/0x1250 mm/vmscan.c:811
 shrink_folio_list+0x1489/0x5bc0 mm/vmscan.c:1604
 evict_folios+0x35b/0x1790 mm/vmscan.c:5104
 try_to_shrink_lruvec+0x32e/0x7b0 mm/vmscan.c:5278
 lru_gen_shrink_lruvec mm/vmscan.c:5429 [inline]
 shrink_lruvec+0x313/0x22e0 mm/vmscan.c:6206
 shrink_node_memcgs mm/vmscan.c:6445 [inline]
 shrink_node+0x74f/0x4410 mm/vmscan.c:6489
 shrink_zones mm/vmscan.c:6708 [inline]
 do_try_to_free_pages+0x2da/0x1500 mm/vmscan.c:6770
 try_to_free_mem_cgroup_pages+0x2bf/0x840 mm/vmscan.c:7051
 mem_cgroup_force_empty mm/memcontrol-v1.c:1502 [inline]
 mem_cgroup_force_empty_write+0x154/0x210 mm/memcontrol-v1.c:1518
 cgroup_file_write+0x1e6/0x8a0 kernel/cgroup/cgroup.c:4428
 kernfs_fop_write_iter+0x42a/0x680 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:667
 ksys_write+0x12a/0x250 fs/read_write.c:719
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f2d615a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f2d6248d028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007f2d61835fa0 RCX: 00007f2d615a9c99
RDX: 0000000000000001 RSI: 0000200000000240 RDI: 0000000000000009
RBP: 00007f2d6163b18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f2d61836038 R14: 00007f2d61835fa0 R15: 00007ffdcb2873e8
 </TASK>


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
