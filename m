Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798674214;
	b=NaHjhLUYWvrvllGt5kA2wCYGlCkbgRMI2ePIe+xBsmB3i6zlrsNRPMNmWqw/H6qR+/cp
	 SNQUeUiInh/6jhzu+tlGTPfdy7KDgBZiWjZNOvmnbGq+rjnjzx0wfj7+Tmr3XH57KgI2m
	 q8kp+rg5iUEM0/eLUYl+mvVFuaugelZTdY5FP3FI0Jp0Dm1zjNlsfHWGpvQtnmt5X50Qo
	 yBrQyjRApQUDfehOJ3vkOA6IIDBUlVeUPuUzeRsPwRmsLlSU1tgflJaKQ6ZoVpGqyaECP
	 RjOcdBHeT3fdgHmsBAAskk97DLchUMAbxD5IqOgTyejer3sF+oKZvjCmheDO2U9kyew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674214;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=dF5JfSSF1sPPDGAwX4xrWhewrSXTKClyCUf6omdw/JM=;
	b=4ZUPTyATg/J0ytuUPLR1M9ckK6VyGZRdF6DeQ4sIdr+NUX8lW+l/JbsHAdUh2egixKSQ
	 E1m34i8rUZA7bHvtzfDsZgt5Bo9SSXto1eHMhoDZxEpy4WgWq43V5YQCpzQKO4sW+719w
	 3nVeAjjJ4MA9B0JA3Paia7e9BE7ifpV6JMjfPs9juEvY7+Yotew7iUdUIE45Zz5UgjdKp
	 l82rBhVpVJUASfWPCwqyXRjHQGKvI3yUMeR6CvV9MWlmnQ1i7EmmJ8dL365NSDFJSHzc/
	 cs00XfYiqyPhbefCXbcX4xqHS+UMRNY1BMDDSAXbdBL4F0Wa2dId5vukzz+jlOprnmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FB1606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FB1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-59484ac6899so1443150b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:43:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798674213; x=1799279013;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dF5JfSSF1sPPDGAwX4xrWhewrSXTKClyCUf6omdw/JM=;
        b=iFu84NBmUDUlHpEaxsSh3hGunl9KuvBRZ29WWejDjmglgV6ftRTZxL+O8KSWo/F71A
         KUTJklhahsyS+gQfQ9pmqrd0Iy+uNXN+3HKTA8Yw92NVj98pVFeR1+njWYufNHv3t7Nb
         xQTDPqEpibDDheTecDhTjMf6FRUOAUSjvODgHcetIlg373nT6982H60WTVkE5p++C3WP
         6RLjMqt+xGfL4xpA4197V4XRoy0p0RAKPvRGuRvYbGCNpZKm/aapGuyKISvqSe2406HA
         nb3ji+gfxVk/MmCIKSiuqCwNxGWoXtEZXwWmxJUdAKgOlEON/gw9whVDdDUShMHh3/nY
         7aIg==
X-Forwarded-Encrypted: i=1; AL+hErF76bheCrzy5VXvMgsjBLZ9YNuggBuwZbcuIm8+ASD5zN5r6tdzcNtyaLjqzwjJtkO/OXQTsQxOFmgdmqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFanCfWlZUC3zxjzth+UlkWwAYJvQAfvqedc2DiZb22pL94cpYN
	i8GWush1h82R7lV/28CSgAzboX2bLdEtO061YvSzRz/fnWNulqha2hrDA/95rw8bM5AHbQQ0RcB
	7hO6VV6FBABmpkdy7matoh14jYTHR/VPYl+ZGq7F188GeYENWaAHCEPkWuHI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:509f:b0:589:6f1d:c3dd with SMTP id
 5614622812f47-5899e5aed6fmr23981299b6e.42.1798674213053; Wed, 30 Dec 2026
 15:43:33 -0800 (PST)
Date: Wed, 30 Dec 2026 15:43:33 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b359725.6a70fc7c.20349.000f.GAE@google.com>
Subject: [syzbot] [usb?] KMSAN: kernel-usb-infoleak in sisusb_send_bulk_msg
From: syzbot <syzbot+9f724f45b5822c0ed4c7@syzkaller.appspotmail.com>
To: gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org, 
	linux-usb@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	thomas@winischhofer.net
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=15e4c87b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=460eede322bee63d
dashboard link: https://syzkaller.appspot.com/bug?extid=9f724f45b5822c0ed4c7
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: i386

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/299566f4ffac/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/28298482c882/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/75e07973354a/bzImage-a79543c1.xz

AI-generated root cause summary:
In `drivers/usb/misc/sisusbvga/sisusbvga.c`, `sisusb_send_bridge_packet()`
declares an uninitialized stack variable `__le32 tmp` and unconditionally
assigns `packet->data = le32_to_cpu(tmp)` even when `sisusb_recv_bulk_msg()`
fails without populating all 4 bytes, overwriting the `packet->data = 0`
initialization. Its caller `sisusb_do_init_gfxdevice()` does not check the
return value of the 6-byte read call before doing `packet.data |= 0x17` and
sending the 10-byte `struct sisusb_packet` back out via
`sisusb_send_bridge_packet(sisusb, 10, &packet, 0)`. This copies the
uninitialized stack bytes into the USB output buffer and submits them in a
bulk-OUT URB, leaking kernel stack data to the USB device. The sibling function
`sisusb_send_packet()` contains the exact same unchecked
`sisusb_recv_bulk_msg()` / uninitialized `tmp` assignment bug.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=9f724f45b5822c0ed4c7

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+9f724f45b5822c0ed4c7@syzkaller.appspotmail.com

usb 4-1: Product: syz
usb 4-1: Manufacturer: syz
usb 4-1: SerialNumber: syz
usb 4-1: USB2VGA dongle found at address 41
usb 4-1: Allocated 8 output buffers
=====================================================
BUG: KMSAN: kernel-usb-infoleak in usb_submit_urb+0x532/0x24a0 drivers/usb/core/urb.c:438
 usb_submit_urb+0x532/0x24a0 drivers/usb/core/urb.c:438
 sisusb_bulkout_msg drivers/usb/misc/sisusbvga/sisusbvga.c:224 [inline]
 sisusb_send_bulk_msg+0xf9a/0x1de0 drivers/usb/misc/sisusbvga/sisusbvga.c:379
 sisusb_send_bridge_packet drivers/usb/misc/sisusbvga/sisusbvga.c:567 [inline]
 sisusb_do_init_gfxdevice drivers/usb/misc/sisusbvga/sisusbvga.c:2098 [inline]
 sisusb_init_gfxdevice+0xaa8/0xcd60 drivers/usb/misc/sisusbvga/sisusbvga.c:2177
 sisusb_probe+0x1740/0x19b0 drivers/usb/misc/sisusbvga/sisusbvga.c:2883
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
 sisusb_send_bulk_msg+0xc30/0x1de0 drivers/usb/misc/sisusbvga/sisusbvga.c:368
 sisusb_send_bridge_packet drivers/usb/misc/sisusbvga/sisusbvga.c:567 [inline]
 sisusb_do_init_gfxdevice drivers/usb/misc/sisusbvga/sisusbvga.c:2098 [inline]
 sisusb_init_gfxdevice+0xaa8/0xcd60 drivers/usb/misc/sisusbvga/sisusbvga.c:2177
 sisusb_probe+0x1740/0x19b0 drivers/usb/misc/sisusbvga/sisusbvga.c:2883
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
 sisusb_do_init_gfxdevice drivers/usb/misc/sisusbvga/sisusbvga.c:2097 [inline]
 sisusb_init_gfxdevice+0xc95/0xcd60 drivers/usb/misc/sisusbvga/sisusbvga.c:2177
 sisusb_probe+0x1740/0x19b0 drivers/usb/misc/sisusbvga/sisusbvga.c:2883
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
 sisusb_send_bridge_packet drivers/usb/misc/sisusbvga/sisusbvga.c:578 [inline]
 sisusb_do_init_gfxdevice drivers/usb/misc/sisusbvga/sisusbvga.c:2096 [inline]
 sisusb_init_gfxdevice+0xbad4/0xcd60 drivers/usb/misc/sisusbvga/sisusbvga.c:2177
 sisusb_probe+0x1740/0x19b0 drivers/usb/misc/sisusbvga/sisusbvga.c:2883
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

Local variable tmp.i131.i created at:
 sisusb_send_bridge_packet drivers/usb/misc/sisusbvga/sisusbvga.c:553 [inline]
 sisusb_do_init_gfxdevice drivers/usb/misc/sisusbvga/sisusbvga.c:2096 [inline]
 sisusb_init_gfxdevice+0x788/0xcd60 drivers/usb/misc/sisusbvga/sisusbvga.c:2177
 sisusb_probe+0x1740/0x19b0 drivers/usb/misc/sisusbvga/sisusbvga.c:2883

Bytes 6-7 of 10 are uninitialized
Memory access of size 10 starts at ffff888091030000

CPU: 1 UID: 0 PID: 5700 Comm: kworker/1:6 Tainted: G        W            syzkaller #0 PREEMPT(lazy) 
Tainted: [W]=WARN
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Workqueue: usb_hub_wq hub_event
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
