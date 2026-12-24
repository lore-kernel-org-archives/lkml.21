Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102417;
	b=SlOf6hBC+PataIMkFnoaIdA1wVE/VAXpbqzwc684BsGAaEyIXMI/to4mrjZOGxkzzbEB
	 /tr0sjTixQHwMzMVHYa1lJ26VYPB1XzHlUjHLTL4siJB+wOeOceuve/0KlmtSzUUwZFg3
	 hHDuFKhIn7QBFuUgBVZB1RchAcFfiw19uYUkRGEeo4ToLRdodNeRnKwEJLQYMPrMLIco/
	 u65Ijoli8uyVNa4fZYuKLQhp3i6dCDyUytgdOwcSNXzLY5JnWNRpJD7lbGfWT6dKFoKAZ
	 AFAFecqOwZyFfuof0Zdf546B/FQOf64HJXouPtoJvYCj2HVDcpiVX5Ny7UZ2rUfDzZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102417;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=CNrHhwtTozNNfQOK1j5vegDBNvo7ZwvuROSxaMTdm5s=;
	b=gl/ROS7Owl1ozhIO+N7DnOlIvcFsxvnzBXv0KAeghTrAFq2gOJtn0dx7xb8rsW7tlS3f
	 Up56aJpZ2ub8ns3oEfI2VS2I+qVywI9rBXtPRR5pB+/Ny3Pv6D1cP2d6K+2eCzr4X12rw
	 0YZLGjZefo2ysIHNN/kIXt4M1arAFidRSf80oCSlyvJHLDiSM50xYZNC4CphP13JuUj5/
	 H206SBxykRyI2279aRfvLiEJZcKwq8ZsLCaGMgrMqDUlJtDoo7I3EbQz/01gFCb7gJdmh
	 Nx2LAF16fur+YTRkQkgnfG1Hlmkq7G7ef6jSUAABY0MNEWHoMtcpvEQxKbLl14qN9wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7588606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7588606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86658b5223aso2622853a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:53:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102416; x=1798707216;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CNrHhwtTozNNfQOK1j5vegDBNvo7ZwvuROSxaMTdm5s=;
        b=GZ9IWwI9dLguKbtZYOiNhv0SJ7Pb80iBh/lFIBsAdgYhvrwTT9zTI1+37XRDI/ijcH
         pydyzC0GxFJtJj0P9kjRtRSsEHTnegWy1Cnsfp7etItMAAqLVypLCDzBoo1xFh+w6NJ2
         /J2Z4D31FRohiwx6rNFW81233Z+mPjsJdrg7ZzrUL5nHs2SFq/pg3pQsPRMsSq+/H1+i
         k3VD0USAnThEJv/yNsZAKZX4fbB2d4c06e4FY7nYxs3EjrHo9E0rhEr9N+2voHCQS+Yw
         zSQuT1LcMeWnUgJ93CWDUVpSYqK+4UP3QeV+nCJsR+VosjP2VpGtmxE8CYraBrc9j4TJ
         kx6Q==
X-Forwarded-Encrypted: i=1; AL+hErFvVhLR4no384NYGLQSfAekb4dyT3+esjidiF6lwKUHMkpPbb7swJH4zmXqA8nezYilbCrXGHAA66CVwtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlThiuVC6DoSk0srWw/s8DlLd2sCGdDlInMXxOZdFfKiKEb9S9
	EC3GvP+R93Wr4Dmex7lRYe8PyfRoYXJyUzd231UAOinm3UmDD+o9Ty5JdeWxLkmMzn1wvxaBJOL
	HYUrQhAm02TPfenbci9obPih9n0sPgykav+yHoV3KZz8+kfgWJPQtoVqMQwI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:e89:b0:56d:3258:bafe with SMTP id
 5614622812f47-589299372f0mr5878745b6e.6.1798102415964; Thu, 24 Dec 2026
 00:53:35 -0800 (PST)
Date: Thu, 24 Dec 2026 00:53:35 -0800
In-Reply-To: <6b2cd2cc.eb87b31e.378437.001b.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2cdd8f.2b5b5d80.356c7.0a22.GAE@google.com>
Subject: Re: [syzbot] [media?] KMSAN: uninit-value in dvb_register_frontend
From: syzbot <syzbot+de61d8634de82280b12d@syzkaller.appspotmail.com>
To: darron@kewl.org, hverkuil+cisco@kernel.org, hverkuil@kernel.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, mchehab@kernel.org, 
	mchehab@redhat.com, ribalda@chromium.org, stoth@linuxtv.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    902b6b938e50 Merge tag 'for-7.5/io_uring-20261221' of git:..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=153cda87580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=91dc2afa3484dd
dashboard link: https://syzkaller.appspot.com/bug?extid=de61d8634de82280b12d
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=173ea7b5580000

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

usb 1-1: New USB device found: idVendor=0b48, idProduct=1008, bcdDevice=1.00
usb 1-1: New USB device strings: Mfr=0, Product=0, SerialNumber=0
dvbdev: DVB: registering new adapter (DEC2000-t)
=====================================================
BUG: KMSAN: uninit-value in dvb_register_frontend+0x71e/0x770 drivers/media/dvb-core/dvb_frontend.c:3070
 dvb_regi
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

CPU: 0 UID: 0 PID: 5913 Comm: kworker/0:4 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Workqueue: usb_hub_wq hub_event
=====================================================
