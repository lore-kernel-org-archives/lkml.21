Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099662;
	b=L3HXnsGeSW/927TIP8uvZM0J4eAHpgfeKAvbQjKlM5NcsP9Nwa1dozjrmj3bE0edqJUu
	 QfXqdCbMqNQ3abhiOSsM2QHpr/MdsDAxBPGk0IjXgIO/y+MkMyOaE6Vi2JOgXj9EYkgKX
	 WaJNrSiX4LGolBvqsCiIdmQSsOlzwv0DUyaZbsvHIIysuWVwtfeZsXRSSjtqwB32/MX2j
	 g0a3HKXOtGDmMGNVxc5W41a0rh5xRhgIs2JW5v1fkXHYHgTYLRFB/6LPjD997qZRyY7gb
	 hMaoF+iXaCEi8ixcUPKR3LOkx0oHGQ4HjpbOh3TmlyZRGFmMntO1wx57y7wYtvH3uUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099662;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=ivVap2ss6y8GswxDMy9xnOiAs8Z7SlRel7boajbCzus=;
	b=v0o1uoAVsF79oilE1k0i8gMjsgvmXrduECbRq/o4k9LStuo2mJv5nYhrdBRD/sL/DeAx
	 bPtYjsxEZLajL9tNXQSvDZak3SGktBBxnMROci3ViA1KdAxcHmwZ+9A0nDhAE3IQet701
	 etKxcK2bje5X2mJedfvOzCGqN8EO9Rwz6OAgjZk3xAPJ4KP/V8rkrJ36ANB/MtEUaeNBj
	 Q2L4YezPlh1KybeOAC/k7USxy0tkDhDo1HByRv77fayerUhunOxROLNFb+6BWPIGIVWFZ
	 sxnfjegIZ1UPi1U7UDt/CSQS+YYOkYKObXlS/wpjFcjnsCD+GqbOyQn+NsOoGCHetSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.206
Received: from mail-oi1-f206.google.com (mail-oi1-f206.google.com [209.85.167.206])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29C6606A326
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29C6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f206.google.com with SMTP id 5614622812f47-5824dae3648so2723897b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:07:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099660; x=1798704460;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivVap2ss6y8GswxDMy9xnOiAs8Z7SlRel7boajbCzus=;
        b=H73XW5lfKYK8YZ/pIiD9WOwLUBpi2Xdp89r5xYPC3ZFVbMnEK90H12GKq2M+BUn4zc
         ljK9nxbZrE3NfOVZB0f44WaERntTcBON8NVTPnDXNuXsXQAZR3ZlXixsLO16+wycenIm
         1nBty+G+smpb/TJX3i2gjUde+Qf2kcMvIHYg2+0wcINlK4oiMmAG/ZUpbJIMTgg4VSub
         7PV/ZRfOniqYYqcWlR+FSL1JKJD10BwC3hVeP4WczFCLuGOb3p3swVtlSqjTpA6PAY9c
         dNYEzMTznh5OJ8OdbKGlw7FXzl8i98FBGoRqMJ45J/ksHcRnfJePS/y7JXIYvxTuEEzH
         tLNg==
X-Forwarded-Encrypted: i=1; AL+hErE/OcwlCExy3lGwaZRaksnUG4iT0H/y7uRzup7+yN/1LmB76pNpGX7tQwrquTof4tYhpGZDSCAFiVtd2oQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE00xoJfrlGVNG7naF+Dj7F/+WjHj3vatnyODV7/Pseu4Z+5mff
	tIW8n0+rRmkyWZe2jDUL7FGa9L5r7KXC3HcFdWw3SOCV3xCOlhjCe1kKoUcqKB+KS+CcCB2lVEa
	t2OahS7l7XRwRjoHcImONWyhnXftpOP1wmhU9LkeyysaZOsFMx1ewhgaLyc8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2f19:b0:57e:812d:612e with SMTP id
 5614622812f47-5892cc7e124mr6301308b6e.10.1798099660790; Thu, 24 Dec 2026
 00:07:40 -0800 (PST)
Date: Thu, 24 Dec 2026 00:07:40 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2cd2cc.eb87b31e.378437.001b.GAE@google.com>
Subject: [syzbot] [media?] KMSAN: uninit-value in dvb_register_frontend
From: syzbot <syzbot+de61d8634de82280b12d@syzkaller.appspotmail.com>
To: darron@kewl.org, hverkuil+cisco@kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, mchehab@kernel.org, mchehab@redhat.com, 
	ribalda@chromium.org, stoth@linuxtv.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    204d9a62039b Merge tag 'liveupdate-v7.5-rc1' of git://git...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=157f4365580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e827de4d0c646b4
dashboard link: https://syzkaller.appspot.com/bug?extid=de61d8634de82280b12d
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/8ab3b45173a6/disk-204d9a62.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e76b1142288d/vmlinux-204d9a62.xz
kernel image: https://storage.googleapis.com/syzbot-assets/1520606c3d42/bzImage-204d9a62.xz

The issue was bisected by AI to:

commit 363c35fc448943c3d6121332d28bcda2d2fbf87c
Author: Steven Toth <stoth@linuxtv.org>
Date:   Sat Oct 11 14:05:50 2008 +0000

    V4L/DVB (9222): S2API: Add Multiple-frontend on a single adapter support.

reasoning:      https://syzkaller.appspot.com/ai_job?id=ddb3e3f3-7bd8-453e-a8c0-0e6a0a0c3f10

AI-generated root cause summary:
ttusbdecfe_dvbt_attach() (and identically ttusbdecfe_dvbs_attach()) in
drivers/media/usb/ttusb-dec/ttusbdecfe.c allocates struct ttusbdecfe_state
(which embeds struct dvb_frontend frontend) using kmalloc_obj() instead of
kzalloc_obj(), leaving most fields of state->frontend uninitialized. The attach
functions only populate frontend.ops and frontend.demodulator_priv, and
dvb_register_frontend() only initializes refcount, dvb, frontend_priv, and the
pre-strength portion of dtv_property_cache, leaving id, exit, tuner_priv,
sec_priv, analog_demod_priv, callback, and the eight struct dtv_fe_stats fields
in dtv_property_cache uninitialized. When dvb_register_frontend() logs the
registration message at line 3070, it reads the uninitialized fe->id, triggering
the KMSAN uninit-value report. The same uninitialized allocation also exposes
the eight uninitialized struct dtv_fe_stats fields (296 bytes from kmalloc-2k)
to userspace via the FE_GET_PROPERTY ioctl.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=de61d8634de82280b12d

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+de61d8634de82280b12d@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 363c35fc4489 ("V4L/DVB (9222): S2API: Add Multiple-frontend on a single adapter support.")

usb 8-1: config 1 interface 0 altsetting 0 has 2 endpoint descriptors, different from the interface descriptor's value: 5
usb 8-1: New USB device strings: Mfr=0, Product=0, SerialNumber=0
dvbdev: DVB: registering new adapter (DEC2000-t)
=====================================================
BUG: KMSAN: uninit-value in dvb_register_frontend+0x71e/0x770 drivers/media/dvb-core/dvb_frontend.c:3070
 dvb_register_frontend+0x71e/0x770 drivers/media/dvb-core/dvb_frontend.c:3070
 ttusb_dec_probe+0x2c79/0x4490 drivers/media/usb/ttusb-dec/ttusb_dec.c:1695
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

Uninit was stored to memory at:
 dvb_register_frontend+0x717/0x770 drivers/media/dvb-core/dvb_frontend.c:3072
 ttusb_dec_probe+0x2c79/0x4490 drivers/media/usb/ttusb-dec/ttusb_dec.c:1695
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

Uninit was created at:
 slab_post_alloc_hook mm/slub.c:4785 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 __kmalloc_cache_noprof+0x51f/0x1100 mm/slub.c:5746
 _kmalloc_noprof include/linux/slab.h:984 [inline]
 ttusbdecfe_dvbt_attach+0x5d/0x1b0 drivers/media/usb/ttusb-dec/ttusbdecfe.c:201
 ttusb_dec_probe+0x2279/0x4490 drivers/media/usb/ttusb-dec/ttusb_dec.c:1686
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

CPU: 1 UID: 0 PID: 819 Comm: kworker/1:2 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Workqueue: usb_hub_wq hub_event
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
