Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605829;
	b=CkY60jRiEwtBxwAIWNVwDLxm9YEEQX1hUVI2GoSGyw2g4Q7z8JkQNkGdv6+ZmzFWWijj
	 vcPyplWeKfKLegMVA53wnyYQEgVXYM03gnkllzNdR7kbaKm8RIzC4s95hL40Rj6eZUSN8
	 olhvFHUy/WoxLk/LYCYyNiCRkUsj8HT+QO7QRF/kh/EiidUqFtDAYGETuVKa2c9kK9Ke2
	 fr29zY+q1Mz7tOCqlQo7oImugDXs3D8z4VF82OKiGEjjB9jQPV0UirrJcWMdO6Cl3j2z/
	 wNxQCExdmJNDID/jF6WRsMWGlGnics1Og0pgfq+kF0MRdr0wExhrvPi9iD25BM5MtsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605829;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fO5mpQgf6h6YB16fpCY2SApycciVghXsh4kcXlnoXVs=;
	b=JtJojRmKFOQXuHVrPIq7wzDp8g1oLTvJuppEBUQUNivxpmJUfkG2wRUltHlECfPFwXG5
	 81lE9m4I8oLpQOZCwS0vk66lj3jmmJuBwOc+7oskqeJwwJ7vXlzbKB40hy0rRwEXeUqii
	 SNpPEcoACneMQe3BL+jronKz3aJnQ9M3JP9x4OCNzaZBWOHYHUGgrqQwkd8TNR9V5GWrx
	 YFSsiYw25uvQjQT2SIpX1CkI7iOasVxGmM15STfW6gQOqTEkfM5TUeCGVcPZ3+zLoH5YS
	 /mg5zEmZNIaIsoDrptpDMFvgoKggbCuy2fTGAVFh1XulhXI9flEx2p+bPDXeqmtK8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFCF606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFCF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-591a460c1c0so1036221b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:43:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798605828; x=1799210628;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fO5mpQgf6h6YB16fpCY2SApycciVghXsh4kcXlnoXVs=;
        b=0tCwCiek9WgXoPkR6TRTFis2hGDvtCniXGd7Dfbxe2PVH0CQXr9LGWEx5aPDP8QqwI
         2S3b1dHfLWGJOfkAJzl+s4V2kuuIVk5UrAVGnibi3jLdyfgRrwpl8B5Ieilg/3IAPFMM
         /1ncZF9aXcpaStDRE7/AeTUiLOopY+vek0J3mA5ZV3QQqd4dLaX0kWEeX4Jj5wx0GLwO
         sGBVr18ax471RjXXBYEOaSpDloujVWhG/FPGgI6jUHo7meNaxKPUYObqJE4wIFYqvX2Z
         kNJWwVgPwPrl/7du5ICdc8G4wAfyjwjcogrNivcXPXcu+4UpoxUOcw8y2rlcfhgmMpHr
         WZdg==
X-Forwarded-Encrypted: i=1; AL+hErH0eRm924es5zYDzw7j7wKXA1PVlYZz4MrIKUVej9xoOr+kuDZVVgxjjRJfN7Pc+3suqhJLnZ3+lgypJvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGI+ZdzQYLQslIEcHwybXmMkPpQ0pacZ4Gr+P6W7IPdh+dVRGS
	1VwvDRfplJclQByyydmITIGgOtFrHz3SwQxwChmiolAh8OSG0tD1WjcYqMV6+FmYFA63soSSUNc
	IO/6fjsycPAijFq/tBr0GtstPutR+wu6BYX1qtvMceqC9NYLkEKqwIw3djdA=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1513:b0:4f3:68d6:f131 with SMTP id
 5614622812f47-589a049657emr23870928b6e.2.1798605828092; Tue, 29 Dec 2026
 20:43:48 -0800 (PST)
Date: Tue, 29 Dec 2026 20:43:48 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b348c04.2bb10d91.2b21c9.0275.GAE@google.com>
Subject: [syzbot] [usb?] KMSAN: uninit-value in idmouse_open (2)
From: syzbot <syzbot+eb269880649b099d5a49@syzkaller.appspotmail.com>
To: aderesch@fs.tum.de, echtler@fs.tum.de, gregkh@linuxfoundation.org, 
	gregkh@suse.de, johan@kernel.org, linux-kernel@vger.kernel.org, 
	linux-usb@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=139d9773580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=460eede322bee63d
dashboard link: https://syzkaller.appspot.com/bug?extid=eb269880649b099d5a49
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: i386
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=1337a687580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=13a2f1ff980000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/299566f4ffac/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/28298482c882/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/75e07973354a/bzImage-a79543c1.xz

The issue was bisected by AI to:

commit 4244f72436ab77c3c29a6447af81734ab3925d85
Author: Florian Echtler <echtler@fs.tum.de>
Date:   Fri May 6 17:05:39 2005 +0000

    [PATCH] USB: upgrade of the idmouse driver

reasoning:      https://syzkaller.appspot.com/ai_job?id=846a174b-b417-4dda-936a-51cf84ae3147

AI-generated root cause summary:
In drivers/usb/misc/idmouse.c, idmouse_probe() allocates dev->bulk_in_buffer
using kmalloc(IMGSIZE + dev->bulk_in_size, GFP_KERNEL) without zero-initializing
it (65,552 bytes, served by ___kmalloc_large_node()). In idmouse_create_image(),
the while (bytes_read < IMGSIZE) loop calling usb_bulk_msg() uses break instead
of goto reset when usb_bulk_msg() returns an error or signal_pending(current) is
true. As a result, execution falls through into the right- and lower-border
validation loops (lines 183-190) even though dev->bulk_in_buffer was only
partially filled, reading uninitialized heap memory at line 184 (and potentially
line 189) and triggering KMSAN. Because result remains negative after the early
break, idmouse_create_image() still returns an error (-EAGAIN if a border check
fails, bypassing FTIP_RELEASE, or the original negative result at reset:), so
idmouse_open() fails and never exposes the buffer to userspace.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=eb269880649b099d5a49

AI patch candidate, your feedback is welcome:
USB: idmouse: fix uninit-value read in idmouse_create_image
https://lore.kernel.org/all/f528b733-5e13-4f15-97f7-66cf4dd19573@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+eb269880649b099d5a49@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 4244f72436ab ("[PATCH] USB: upgrade of the idmouse driver")

=====================================================
BUG: KMSAN: uninit-value in idmouse_create_image drivers/usb/misc/idmouse.c:184 [inline]
BUG: KMSAN: uninit-value in idmouse_open+0x15d8/0x1950 drivers/usb/misc/idmouse.c:252
 idmouse_create_image drivers/usb/misc/idmouse.c:184 [inline]
 idmouse_open+0x15d8/0x1950 drivers/usb/misc/idmouse.c:252
 usb_open+0x238/0x2f0 drivers/usb/core/file.c:47
 chrdev_open+0x882/0xb70 fs/char_dev.c:413
 do_dentry_open+0x6fe/0x1db0 fs/open.c:1010
 vfs_open_consume+0x61/0x600 fs/open.c:1141
 do_open fs/namei.c:4973 [inline]
 path_openat+0x2972/0x37c0 fs/namei.c:5138
 do_file_open+0x4b6/0x680 fs/namei.c:5169
 do_sys_openat2+0x174/0x3f0 fs/open.c:1501
 do_sys_open fs/open.c:1507 [inline]
 __do_compat_sys_openat fs/open.c:1569 [inline]
 __se_compat_sys_openat fs/open.c:1567 [inline]
 __ia32_compat_sys_openat+0x238/0x300 fs/open.c:1567
 ia32_sys_call+0x2c39/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:296
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 do_int80_emulation+0x143/0x320 arch/x86/entry/syscall_32.c:170
 asm_int80_emulation+0x1f/0x30 arch/x86/include/asm/idtentry.h:598

Uninit was created at:
 ___kmalloc_large_node+0x297/0x400 mm/slub.c:5555
 __kmalloc_large_noprof+0x3e/0x240 mm/slub.c:5562
 _kmalloc_noprof include/linux/slab.h:981 [inline]
 idmouse_probe+0x378/0x8b0 drivers/usb/misc/idmouse.c:352
 usb_probe_interface+0xd4b/0x13f0 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_set_configuration+0x35bf/0x3cc0 drivers/usb/core/message.c:2280
 usb_generic_driver_probe+0xfc/0x290 drivers/usb/core/generic.c:250
 usb_probe_device+0x395/0x670 drivers/usb/core/driver.c:293
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_new_device+0x1052/0x2120 drivers/usb/core/hub.c:2713
 hub_port_connect drivers/usb/core/hub.c:5585 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5725 [inline]
 port_event drivers/usb/core/hub.c:5889 [inline]
 hub_event+0x55f9/0x7580 drivers/usb/core/hub.c:5971
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

CPU: 1 UID: 0 PID: 6218 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(lazy) 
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
