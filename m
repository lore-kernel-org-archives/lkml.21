Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719292;
	b=MNt4T+XLWfX9cZj7rL5/+Rwy6tySqDr50aWhoqNggVxdcMfg0+mEUc8wqvWsOs010gvS
	 /D7sWgxr4wvrE4FEsdFhptAnBs6bCBMas+tISARmV+YRTNiK+vY0Z5JAqHTRzVcvsu+jL
	 fuA4fCasL5SBDvzDXIXs/euwnz0382P5BEBnJiuzNOT4gfGIjLi2euuTxkGZrpyXlBda/
	 qOS3nIm2WFXeb9fJuHzgzAzEpZ+O0I130mZahxn5qR1XxP9ZyvIHbp6W9eSA4pqqFLeGm
	 Eh3xiW8rGAMbHBqFU5K7Ynvt+YSkybqD/UE/FL6WYWH6tk4Kd95Fd2ZyBCMvTzkHS/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719292;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=AbHfYQZoZuRX4m1lQDMUu6NtWZYxVMJ1zFs4V3od880=;
	b=iOHmPalCdcHY5+E0JynklZg4nGOXuJaamWeWibxGns+j1CvyYNmCWl43Ic5mXtxZm4T5
	 SJCJ8UTQW6Cc/li57QF2hQuq6Mfnok3K6fYOARjo+3aMGASoQRleDoNlzP8Lb/oRSzUNX
	 P2H6XrE18J1FWenkpPZV6hLQjE7lrYwp55ihxxhbJ+tnFCTEAEIy2SoDGoO07/2DbAjHN
	 WruqK64l139L/mGl3BlatMWJJmsvY8UwlxYg8fGTXzhoSxsCiZ6J98//ADDspt0HdNfFI
	 sEeRcbZ50ZSC0/UJNwwmFzwgv0KZD0QCigzzpj3eN0j81CZ+WJMVauyV6YcSRy8EOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D388606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D388606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-59848c8e814so555988b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:14:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719291; x=1799324091;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AbHfYQZoZuRX4m1lQDMUu6NtWZYxVMJ1zFs4V3od880=;
        b=reKO4SfzjQXy2jObaJKWCPqU7Ji0wjWrjOW/rHHozeBiJOqhF24NYOIkbMmCZ0Y9/T
         w3MHaNPHN+BNq78fWzP9Cu1LElwNyrsmNpDfRDxXVxHKLjLn2+MfExnxTHx3NOU98SAe
         7qBCo3KU7sK/TISV6Dh47cJ5N5REU2pllI0XG72ELfJ2gSrtqvL/ZRmPTlUqF+gFt0fy
         ef5bvc4EvdfORsobKRU9yoNBVaXMEjeHvDvLtBzAkG62J/I/B1Md47xIzAFCV5UBOXRt
         0/pboDrzMLbtzITl78dDsKlN3r39ZRo3wls4dTSidM+JRqpmN3W0okUpBzFaGdQfAkUy
         jvEw==
X-Forwarded-Encrypted: i=1; AL+hErF/UD8tY5IrtOmMDeOLE9EAzGAmy3foFbVDtQvMRFB7W6ttO9TzmIYbAa+dz68FRwMHCgkOEABy9R0mSyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIA85Z6hspFXMPdfivwxEN4FDwFgEOM8S+D4756csirwkwmaUe
	r9msftP1gx/U+ebu6gpCv5SI+prOYeYldBfERmBlWfbbo6Mbf+wuOIexmvVcoKwbuMDgjHPLdZY
	UdPiqagVW4xZLf0oiJOjhqEwgW94df5nQwuixZO10fBoGBv7p8tSUH7dr97U=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:14c4:b0:57e:9c9d:d3d2 with SMTP id
 5614622812f47-589987a1481mr22990924b6e.0.1798719291422; Thu, 31 Dec 2026
 04:14:51 -0800 (PST)
Date: Thu, 31 Dec 2026 04:14:51 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b36473b.c414113d.21e78.1371.GAE@google.com>
Subject: [syzbot] [usb?] KMSAN: kernel-usb-infoleak in ti_set_termios
From: syzbot <syzbot+5787ec80ee492e6a02cc@syzkaller.appspotmail.com>
To: bence98@sch.bme.hu, dakr@kernel.org, gregkh@linuxfoundation.org, 
	johan@kernel.org, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org, 
	stern@rowland.harvard.edu, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=16b5c0ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=460eede322bee63d
dashboard link: https://syzkaller.appspot.com/bug?extid=5787ec80ee492e6a02cc
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: i386
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=11b5c0ed580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=16e9d8ed580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/299566f4ffac/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/28298482c882/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/75e07973354a/bzImage-a79543c1.xz

AI-generated root cause summary:
In `ti_set_termios()` (`drivers/usb/serial/ti_usb_3410_5052.c`), the 10-byte
`struct ti_uart_config` buffer `config` is allocated with non-zeroing
`kmalloc_obj(*config)`. Its `cXon` (byte 7) and `cXoff` (byte 8) fields are only
written when software flow control is enabled (`I_IXOFF(tty) || I_IXON(tty)`).
When neither flag is set, those two bytes remain uninitialized slab memory and
are transmitted to the USB device via `ti_port_cmd_out()` ->
`ti_command_out_sync()` -> `usb_control_msg()` -> `usb_submit_urb()`, triggering
the KMSAN `kernel-usb-infoleak` report. Allocating `config` with
`kzalloc_obj(*config)` (or initializing `cXon`/`cXoff` unconditionally)
eliminates the uninitialized bytes.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=5787ec80ee492e6a02cc

AI patch candidate, your feedback is welcome:
USB: serial: ti_usb_3410_5052: zero-initialize ti_uart_config
https://lore.kernel.org/all/c8a97e94-2a88-4403-a52a-c490e36e265f@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+5787ec80ee492e6a02cc@syzkaller.appspotmail.com

=====================================================
BUG: KMSAN: kernel-usb-infoleak in usb_submit_urb+0x532/0x24a0 drivers/usb/core/urb.c:438
 usb_submit_urb+0x532/0x24a0 drivers/usb/core/urb.c:438
 usb_start_wait_urb+0xc5/0x440 drivers/usb/core/message.c:62
 usb_internal_control_msg drivers/usb/core/message.c:117 [inline]
 usb_control_msg+0x27e/0x590 drivers/usb/core/message.c:167
 ti_command_out_sync drivers/usb/serial/ti_usb_3410_5052.c:1466 [inline]
 ti_port_cmd_out drivers/usb/serial/ti_usb_3410_5052.c:1494 [inline]
 ti_set_termios+0xc58/0x1af0 drivers/usb/serial/ti_usb_3410_5052.c:987
 serial_set_termios+0x19f/0x290 drivers/usb/serial/usb-serial.c:552
 tty_set_termios+0x107b/0x16a0 drivers/tty/tty_ioctl.c:341
 set_termios+0x8a7/0xc80 drivers/tty/tty_ioctl.c:516
 tty_mode_ioctl+0x608/0xc70 drivers/tty/tty_ioctl.c:-1
 n_tty_ioctl_helper+0x147/0x6b0 drivers/tty/tty_ioctl.c:982
 n_tty_ioctl+0x29b/0x690 drivers/tty/n_tty.c:2496
 tty_ioctl+0xd9b/0x1a30 drivers/tty/tty_io.c:2791
 tty_compat_ioctl+0x6a9/0xd20 drivers/tty/tty_io.c:-1
 __do_compat_sys_ioctl fs/ioctl.c:702 [inline]
 __se_compat_sys_ioctl fs/ioctl.c:645 [inline]
 __ia32_compat_sys_ioctl+0x7f9/0x1250 fs/ioctl.c:645
 ia32_sys_call+0x2163/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:55
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Uninit was created at:
 slab_post_alloc_hook mm/slub.c:4785 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 __kmalloc_cache_noprof+0x51f/0x1100 mm/slub.c:5746
 _kmalloc_noprof include/linux/slab.h:984 [inline]
 ti_set_termios+0x87/0x1af0 drivers/usb/serial/ti_usb_3410_5052.c:898
 serial_set_termios+0x19f/0x290 drivers/usb/serial/usb-serial.c:552
 tty_set_termios+0x107b/0x16a0 drivers/tty/tty_ioctl.c:341
 set_termios+0x8a7/0xc80 drivers/tty/tty_ioctl.c:516
 tty_mode_ioctl+0x608/0xc70 drivers/tty/tty_ioctl.c:-1
 n_tty_ioctl_helper+0x147/0x6b0 drivers/tty/tty_ioctl.c:982
 n_tty_ioctl+0x29b/0x690 drivers/tty/n_tty.c:2496
 tty_ioctl+0xd9b/0x1a30 drivers/tty/tty_io.c:2791
 tty_compat_ioctl+0x6a9/0xd20 drivers/tty/tty_io.c:-1
 __do_compat_sys_ioctl fs/ioctl.c:702 [inline]
 __se_compat_sys_ioctl fs/ioctl.c:645 [inline]
 __ia32_compat_sys_ioctl+0x7f9/0x1250 fs/ioctl.c:645
 ia32_sys_call+0x2163/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:55
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Bytes 7-8 of 10 are uninitialized
Memory access of size 10 starts at ffff888015cf78d0

CPU: 0 UID: 0 PID: 5977 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(lazy) 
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
