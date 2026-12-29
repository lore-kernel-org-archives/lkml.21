Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525851;
	b=zW0jVPIs2QcJgz/remjtRjHLwIkm+tehbHB0pQduurjsrprffiqQG406CG7UzUE5BzXY
	 afivN1vYajYq7ICUqcC2nCYTUdq5stI4FrhrtQ+b0ENkg75WSzsIJTWKRsdRbcvGi41OL
	 7rdMM4iJNJyeYC8xJehQFa64OXVdyKytiqSIzOEnRTr7CzrBUmO0080XDpzX5Swk6ykMB
	 FceoETrc7M88hdxb2pawFL2uITXlnZSS0rlRu5D/0sQYGcHizq1rvU2SQLhZtHQo12Acc
	 1LxCqrsAdFWASHP50hVlj7k9g1DzNV1piNXw/Kdq9j+5CNu7WWcpOZxGe2I9w0TIk0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525851;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=ioDSbXJmyIyrbsljse5h/G4/mGFKlgd7vxl0Nc4vEYY=;
	b=SXUZTBKrpzh8/DeJZoJRuLDiFYpmUqBN/kFs9+Eu0AnuFCK7BSoA/d74iXjo3FEiCJOL
	 RxXbJVzxBUEOguGlwG+mDMsn4xze/KImbJBWwVzCUZr4ii1U3ku6AFh5jqG4QHDeNXUhq
	 tb1bAbAqYXMIAddASQ8l2ClDeETBoeh/npnYHnbb/huxD7K57xl0jaBSf6Y5Qh2oo1Tsf
	 mdv8VaTyQV97XcNP1zBls6ferWVHleGInmzQoAM27YukodHsJXXjYt1fgfiAZet6xaIFn
	 ed46E/z1vPOhYAb/c/thCFcEVHPqqbC/vCsSguEUgT9F+X+Mf8YaBk5RxGsdRlFViug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67248606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67248606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8684d0254feso1684477a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:30:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525850; x=1799130650;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ioDSbXJmyIyrbsljse5h/G4/mGFKlgd7vxl0Nc4vEYY=;
        b=K375+u8giKnHcanqw47Xu02DgW5ozgFNAAyw8VX8vubpRViCt+mbMOWMWSazc7fT6I
         l6ua0iL9nKAlJ+CjBv6TevrV0vHh9AEK10D+M6Fl4JWsDxuCR0sClGHG7S1LW1IrIHOL
         xUhhjqZcwRGNgrvASBijxHWKbmcMLbUP/5bDXBodG/9VS5Bn9Bmi2/QZfx+3zwh75h4K
         R0IfZbOUVZ1rDAfC36y/BR77RDNehBjuJMyTQKFMz0TAxZi8tGylaiz6NZ9JngeVgC97
         JjVDkTu4AnOY2NZZQde3zM9Kq/4Ho9ZwXeMCgWxDKc3dv36Lt70qwAPAf3NzNQKWv/u3
         OLPg==
X-Forwarded-Encrypted: i=1; AL+hErHuUC3YikXb38wV/E606fFdfFzczm3o/NoX9SdFwfKAdq6qifC/GnjNC2aM4b1xM/rK8SgYX71fLEAT8Kg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpDUigIuwC0Bree54iVs1DxejtoLGM9xIs7RxYVzgS/7ENwgY6
	URG5hlSSBDgIxUnfRBDndgMuV2VyzlR5cPm3KDenhluUj5Fyd/3CHVTTeDhi+UKpvb5XwoSJ+fe
	CMdt/epkCpIebGxGYtKYlGdp5GqTfK0g3ob81ZFd3wSQzd3Ek88xvj9iVoYk=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:6c6:10b0:58c:e2ea:5814 with SMTP id
 5614622812f47-58ce2ea5b50mr5735228b6e.28.1798525850446; Mon, 28 Dec 2026
 22:30:50 -0800 (PST)
Date: Mon, 28 Dec 2026 22:30:50 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b33539a.4c78ddbf.218105.001a.GAE@google.com>
Subject: [syzbot] [raid?] KMSAN: uninit-value in super_90_load
From: syzbot <syzbot+d79e961d58a0236e3d78@syzkaller.appspotmail.com>
To: akpm@osdl.org, greg@kroah.com, linux-kernel@vger.kernel.org, 
	linux-raid@vger.kernel.org, magiclinan@didiglobal.com, neilb@suse.de, 
	nixiao@fygo.io, song@kernel.org, syzkaller-bugs@googlegroups.com, 
	torvalds@osdl.org, yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    19ccdec18fd3 Merge tag 'for-v7.5' of git://git.kernel.org/..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1604014b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=460eede322bee63d
dashboard link: https://syzkaller.appspot.com/bug?extid=d79e961d58a0236e3d78
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=177e9773580000

The issue was bisected by AI to:

commit 6d7ff7380b2e28c2807da3bf9fa614d91d15bacf
Author: NeilBrown <neilb@suse.de>
Date:   Fri Jan 6 08:21:16 2006 +0000

    [PATCH] md: support adding new devices to md arrays via sysfs

reasoning:      https://syzkaller.appspot.com/ai_job?id=304d10cb-f710-4a46-8505-a35edd3df9b7

AI-generated root cause summary:
When an md device with `mddev->major_version == 0`, `mddev->persistent == 1`,
`mddev->raid_disks > 0`, and `mddev->pers == NULL` accepts a disk via
`md_add_new_disk()` (`ADD_NEW_DISK` ioctl), `md_import_device(dev, -1, 0)`
allocates `rdev->sb_page` with `alloc_page(GFP_KERNEL)` (without `__GFP_ZERO`)
in `alloc_disk_sb()` and skips loading any superblock (`super_format < 0`),
leaving `rdev->sb_page` uninitialized and `rdev->sb_loaded == 0` while
prepending `rdev` to `mddev->disks`. A subsequent write to sysfs `new_dev`
enters `new_dev_store()`, which unconditionally picks `rdev0 =
list_entry(mddev->disks.next, struct md_rdev, same_set)` and passes it as
`refdev` to `super_types[mddev->major_version].load_super(rdev, rdev0,
mddev->minor_version)` without checking whether `rdev0->sb_loaded` is set.
`super_90_load()` then reads the uninitialized `refsb->set_uuid{0..3}` fields
inside `md_uuid_equal()`, triggering the KMSAN uninit-value report.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=d79e961d58a0236e3d78

AI patch candidate, your feedback is welcome:
md: ensure reference rdev has a loaded superblock
https://lore.kernel.org/all/6f91c741-8967-4012-b925-129adcf84ebb@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+d79e961d58a0236e3d78@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 6d7ff7380b2e ("[PATCH] md: support adding new devices to md arrays via sysfs")

md: async del_gendisk mode will be removed in future, please upgrade to mdadm-4.5+
=====================================================
BUG: KMSAN: uninit-value in md_uuid_equal drivers/md/md.c:1247 [inline]
BUG: KMSAN: uninit-value in super_90_load+0x1c0c/0x2300 drivers/md/md.c:1469
 md_uuid_equal drivers/md/md.c:1247 [inline]
 super_90_load+0x1c0c/0x2300 drivers/md/md.c:1469
 new_dev_store+0x967/0xd90 drivers/md/md.c:5014
 md_attr_store+0x521/0x8a0 drivers/md/md.c:6334
 sysfs_kf_write+0x208/0x2f0 fs/sysfs/file.c:145
 kernfs_fop_write_iter+0x58c/0xac0 fs/kernfs/file.c:352
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0xbbf/0x15a0 fs/read_write.c:672
 ksys_write+0x1da/0x470 fs/read_write.c:724
 __do_sys_write fs/read_write.c:735 [inline]
 __se_sys_write fs/read_write.c:732 [inline]
 __x64_sys_write+0x97/0xf0 fs/read_write.c:732
 x64_sys_call+0x19ce/0x3350 arch/x86/include/generated/asm/syscalls_64.h:2
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Uninit was created at:
 __alloc_frozen_pages_noprof+0x801/0x1160 mm/page_alloc.c:5606
 alloc_pages_mpol+0x329/0x830 mm/mempolicy.c:2577
 alloc_frozen_pages_noprof mm/mempolicy.c:2648 [inline]
 alloc_pages_noprof+0x131/0x2a0 mm/mempolicy.c:2668
 alloc_disk_sb drivers/md/md.c:1094 [inline]
 md_import_device+0x2f8/0xf00 drivers/md/md.c:3970
 md_add_new_disk+0x882/0x26b0 drivers/md/md.c:7846
 md_ioctl+0x35ba/0x3a80 drivers/md/md.c:-1
 blkdev_ioctl+0x80b/0xd10 block/ioctl.c:799
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0x23c/0x400 fs/ioctl.c:590
 __x64_sys_ioctl+0x97/0xf0 fs/ioctl.c:590
 x64_sys_call+0x302f/0x3350 arch/x86/include/generated/asm/syscalls_64.h:17
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

CPU: 0 UID: 0 PID: 6068 Comm: syz-executor581 Not tainted syzkaller #0 PREEMPT(lazy) 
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
