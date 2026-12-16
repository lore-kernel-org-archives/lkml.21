Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396279;
	b=aO4Be+HTgRdEdtLZxZAKk2jJrNpXC2OOHdq9QQmQTevaHZgkwmDGPS8pBGp3bL/RFBqj
	 qKhuDNlWUwCnNjiFa4WlMumj7WEErJvp4DciHv5eVALlIr3EVXU3mFlz2cpaJFUlVvYlg
	 PLP7WkWnHSsmQFqEC4OgFyVmf95e74SI84/WP6eckAUUFCxXsYI2RGeNXFMGnhRHyyCdo
	 /0Aa/4U5fprrbDBZh0jRTXwGrLGRHvfkTha3qGJc5FP1deYacKU9tjauu5l9LDe14o2ZB
	 zYgv4/oDnj7FzceDF/brm2ZnaZB+4rAXWi+sXXUjE4sBPRICDs4ak3gA4XPdf991f3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396279;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=svoBRlBz38/jEv8B303obhBH6SeeiQFvWarWaLQDm5M=;
	b=ZY5Hj8xmS8uQMEou0/DIHQ2qqsyzDGSDj0FcXCQ3dJHi7+P62t69We/ZOow3R12krW/X
	 +iAfIRTABXW/XdTQY1Nclfm2WcDps5MPfLPRjd5wnqC0X84cnX0ImIuEPF+uL85ezphnA
	 MWhgOEvDKQIzN1rgR9LMjc1Qz2OUBgcyPSozVFpMhP/2Yks3go02xIfpjB5NrTqG9hLRh
	 qFzzqRHYiNPrkpiH+/qCLA3E1MsJ4pBQS3Z6EMKAlA0ukkKVwuiuiVdz3Xd9DVkFweZh6
	 6yLI+eHSnQA7Fc7q172ssTFSuf/9xhy1g2LLC1O/i8KhYUtCwVQ27/L2PdocSdzEXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B18606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8654beabcaaso531949a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:44:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396278; x=1798001078;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=svoBRlBz38/jEv8B303obhBH6SeeiQFvWarWaLQDm5M=;
        b=kkx27H1HbjtvwBOrpo8GSXMRC8LzlB0JuTz77j5usBZPxtzJk39dcIMpt6k3/ZPeY9
         BprVsm0ZaQ6bePwSge8ju5qz0EAwaUIBDYeUfWokyXtYp4DbZfeqgK7KeOXjOH8N1lIO
         1iA0hKbAtTWRoDXnZW07wzvwfAzSYrsEto8oNYlULrqDg5qXak2IQL32ZArqB7+Dzkfz
         FpZWIB7tIckPXuH92ikA+tallA/5PEaguAa3egIOhlB6brEN4HEfQ1qoV/fZFfxkdcL0
         KtKVKWL8ph+Enh/170SbqYSUlEuH2wv1GKJdyavjoM+n23uBV22QATjXQZ1P3kARYC5X
         zzAA==
X-Forwarded-Encrypted: i=1; AL+hErHL2PquLp7WqyqQSa5e5nZwEreFoZkcCTwfxtVfGGtgN6jwszG9cc1E0lAT8pSdHyG1wldOncgKzflDMyY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLT9VrSTmOAILlg+SQeK3O196ZtPfO3EwzLGvzhWlevaslTbIU
	KqhPqKk0HgIjN5G7TVzXvIJMn587BbQw+D1I5kAfLc3otWzLqKc8b5Uv7x73PdsrxVWZB9blmmZ
	emgfhPibhqWQqvMgmjQ1QR616vOXu8fG0jx3cF8c5jJXcnNJIBrWGdFrw53Y=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:c748:b0:71b:7e78:65d0 with SMTP id
 006d021491bc7-71ff28e0ff0mr778474eaf.37.1797396277848; Tue, 15 Dec 2026
 20:44:37 -0800 (PST)
Date: Tue, 15 Dec 2026 20:44:37 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b221735.68e0b293.1287c7.0001.GAE@google.com>
Subject: [syzbot] [jffs2?] KASAN: slab-use-after-free Read in do_verify_xattr_datum
From: syzbot <syzbot+1989e204392f8731ab08@syzkaller.appspotmail.com>
To: dhowells@redhat.com, dwmw2@infradead.org, linux-kernel@vger.kernel.org, 
	linux-mtd@lists.infradead.org, richard@nod.at, 
	syzkaller-bugs@googlegroups.com, viro@zeniv.linux.org.uk
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    e1a93c191830 Merge tag 'bootconfig-fixes-v7.4-rc7' of git:..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=15819573580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=60a43c1395495820
dashboard link: https://syzkaller.appspot.com/bug?extid=1989e204392f8731ab08
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/d9e14e00daea/disk-e1a93c19.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/955168432735/vmlinux-e1a93c19.xz
kernel image: https://storage.googleapis.com/syzbot-assets/63200835f883/bzImage-e1a93c19.xz

The issue was bisected by AI to:

commit ec10a24f10c8fbb6fd45701c795b6173e7dc80cc
Author: David Howells <dhowells@redhat.com>
Date:   Mon Mar 25 16:38:32 2019 +0000

    vfs: Convert jffs2 to use the new mount API

reasoning:      https://syzkaller.appspot.com/ai_job?id=46b2ffc4-e1a3-44af-9515-8ea917f8bded

AI-generated root cause summary:
In jffs2_do_remount_fs() (fs/jffs2/fs.c), reconfiguring a JFFS2 superblock
without explicitly changing the read-only flag (such as via fspick() and
fsconfig(FSCONFIG_CMD_RECONFIGURE), where fc->sb_flags and fc->sb_flags_mask are
both 0) causes the check `!(fc->sb_flags & SB_RDONLY)` to evaluate to true even
when the mount is read-only. As a result, jffs2_start_garbage_collect_thread()
spawns the jffs2_gcd_mtdX thread while sb->s_flags retains SB_RDONLY because
SB_RDONLY is not set in fc->sb_flags_mask. On subsequent unmount,
jffs2_kill_sb() (fs/jffs2/super.c) skips jffs2_stop_garbage_collect_thread()
because sb_rdonly(sb) is true, allowing jffs2_put_super() to free jffs2_refblock
and other metadata while jffs2_gcd_mtdX is still active, causing a slab
use-after-free in do_verify_xattr_datum() (fs/jffs2/xattr.c:143).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=1989e204392f8731ab08

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+1989e204392f8731ab08@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: ec10a24f10c8 ("vfs: Convert jffs2 to use the new mount API")

==================================================================
BUG: KASAN: slab-use-after-free in do_verify_xattr_datum+0xa50/0xbf0 fs/jffs2/xattr.c:143
Read of size 4 at addr ffff888055a153a8 by task jffs2_gcd_mtd0/11658

CPU: 0 UID: 0 PID: 11658 Comm: jffs2_gcd_mtd0 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 do_verify_xattr_datum+0xa50/0xbf0 fs/jffs2/xattr.c:143
 jffs2_verify_xattr+0x129/0x740 fs/jffs2/xattr.c:1305
 jffs2_garbage_collect_pass+0x21f/0x2170 fs/jffs2/gc.c:149
 jffs2_garbage_collect_thread+0x693/0x720 fs/jffs2/background.c:155
 kthread+0x38b/0x470 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

Allocated by task 11656:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 unpoison_slab_object mm/kasan/common.c:354 [inline]
 __kasan_slab_alloc+0x6c/0x80 mm/kasan/common.c:380
 kasan_slab_alloc include/linux/kasan.h:257 [inline]
 slab_post_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5033 [inline]
 kmem_cache_alloc_noprof+0x35b/0x680 mm/slub.c:5047
 jffs2_alloc_refblock fs/jffs2/malloc.c:172 [inline]
 jffs2_prealloc_raw_node_refs+0xf8/0x800 fs/jffs2/malloc.c:205
 jffs2_sum_process_sum_data fs/jffs2/summary.c:403 [inline]
 jffs2_sum_scan_sumnode+0x3d9/0x2870 fs/jffs2/summary.c:640
 jffs2_scan_eraseblock fs/jffs2/scan.c:546 [inline]
 jffs2_scan_medium+0x882/0x7240 fs/jffs2/scan.c:151
 jffs2_build_filesystem fs/jffs2/build.c:112 [inline]
 jffs2_do_mount_fs+0x775/0x22b0 fs/jffs2/build.c:416
 jffs2_do_fill_super+0x555/0xc60 fs/jffs2/fs.c:574
 mtd_get_sb+0x195/0x420 drivers/mtd/mtdsuper.c:59
 get_tree_mtd+0x597/0x7d0 drivers/mtd/mtdsuper.c:143
 vfs_get_tree+0x92/0x2a0 fs/super.c:1881
 fc_mount fs/namespace.c:1282 [inline]
 do_new_mount_fc fs/namespace.c:3941 [inline]
 do_new_mount+0x325/0xb00 fs/namespace.c:4017
 do_mount fs/namespace.c:4381 [inline]
 __do_sys_mount fs/namespace.c:4608 [inline]
 __se_sys_mount+0x31d/0x420 fs/namespace.c:4585
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 10362:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:239 [inline]
 slab_free_hook mm/slub.c:2780 [inline]
 slab_free mm/slub.c:6637 [inline]
 kmem_cache_free+0x189/0x6d0 mm/slub.c:6764
 jffs2_free_raw_node_refs+0x111/0x240 fs/jffs2/nodelist.c:517
 jffs2_put_super+0x74/0x170 fs/jffs2/super.c:336
 generic_shutdown_super+0x140/0x2d0 fs/super.c:723
 kill_mtd_super+0x23/0x70 drivers/mtd/mtdsuper.c:176
 jffs2_kill_sb+0x96/0xb0 fs/jffs2/super.c:350
 deactivate_locked_super+0xbe/0x110 fs/super.c:558
 cleanup_mnt+0x204/0x2a0 fs/namespace.c:1396
 task_work_run+0x1d9/0x260 kernel/task_work.c:233
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
 exit_to_user_mode_loop+0x204/0x770 kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [inline]
 syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
 do_syscall_64+0x336/0x540 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff888055a15390
 which belongs to the cache jffs2_refblock of size 240
The buggy address is located 24 bytes inside of
 freed 240-byte region [ffff888055a15390, ffff888055a15480)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffff888055a154c0 pfn:0x55a15
flags: 0x80000000000200(workingset|node=0|zone=1)
page_type: f5(slab)
raw: 0080000000000200 ffff888020383a00 ffff888020f38888 ffff888020f38888
raw: ffff888055a154c0 00000002000d0004 00000000f5000000 0000000000000000
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 0, migratetype Unmovable, gfp_mask 0xd2cc0(GFP_KERNEL|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 11656, tgid 11655 (syz.0.483), ts 681754602897
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1873
 prep_new_page+0x22/0xb0 mm/page_alloc.c:1881
 get_page_from_freelist+0x280d/0x2850 mm/page_alloc.c:3963
 __alloc_frozen_pages_noprof+0x230/0x470 mm/page_alloc.c:5505
 alloc_slab_page mm/slub.c:3384 [inline]
 allocate_slab+0x7d/0x5e0 mm/slub.c:3499
 new_slab mm/slub.c:3550 [inline]
 refill_objects+0x2d8/0x350 mm/slub.c:7554
 refill_sheaf mm/slub.c:2917 [inline]
 __pcs_replace_empty_main+0x339/0x690 mm/slub.c:4811
 alloc_from_pcs mm/slub.c:4887 [inline]
 slab_alloc_node mm/slub.c:5021 [inline]
 kmem_cache_alloc_noprof+0x458/0x680 mm/slub.c:5047
 jffs2_alloc_refblock fs/jffs2/malloc.c:172 [inline]
 jffs2_prealloc_raw_node_refs+0xf8/0x800 fs/jffs2/malloc.c:205
 jffs2_sum_process_sum_data fs/jffs2/summary.c:403 [inline]
 jffs2_sum_scan_sumnode+0x3d9/0x2870 fs/jffs2/summary.c:640
 jffs2_scan_eraseblock fs/jffs2/scan.c:546 [inline]
 jffs2_scan_medium+0x882/0x7240 fs/jffs2/scan.c:151
 jffs2_build_filesystem fs/jffs2/build.c:112 [inline]
 jffs2_do_mount_fs+0x775/0x22b0 fs/jffs2/build.c:416
 jffs2_do_fill_super+0x555/0xc60 fs/jffs2/fs.c:574
 mtd_get_sb+0x195/0x420 drivers/mtd/mtdsuper.c:59
 get_tree_mtd+0x597/0x7d0 drivers/mtd/mtdsuper.c:143
 vfs_get_tree+0x92/0x2a0 fs/super.c:1881
page last free pid 20 tgid 20 ts 681011905340 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1415 [inline]
 __free_frozen_pages+0xfb6/0x1090 mm/page_alloc.c:2971
 __tlb_remove_table_free mm/mmu_gather.c:228 [inline]
 tlb_remove_table_rcu+0x85/0x100 mm/mmu_gather.c:289
 rcu_do_batch kernel/rcu/tree.c:2650 [inline]
 rcu_core kernel/rcu/tree.c:2919 [inline]
 rcu_cpu_kthread+0xb2f/0x1700 kernel/rcu/tree.c:3007
 smpboot_thread_fn+0x5f8/0xb30 kernel/smpboot.c:162
 kthread+0x38b/0x470 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Memory state around the buggy address:
 ffff888055a15280: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff888055a15300: fb fb fb fb fb fb fb fb fb fb fc fc fc fc fc fc
>ffff888055a15380: fc fc fa fb fb fb fb fb fb fb fb fb fb fb fb fb
                                  ^
 ffff888055a15400: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff888055a15480: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
==================================================================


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
