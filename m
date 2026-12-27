Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373966;
	b=u5kgi7HJWxzeLqc/IIfwT0uxGt7qOzbUrnGGJPgzkuf515S5O4pRCl5qreoS2klSGJHX
	 KlQgWJNw8s9nqyWwlzXqFeAEwRCWLaoNUch9pP06vrpxLBsdG30MVZqvWz2+HhD+cD/UT
	 NxflprVMzwLBuSS6+GbhAEGXrnzlcsd3/M9cyBJWLTf6cJxWQfULyp5BKv3wBsIkg4USx
	 ThBc/goOMKLSyN6h1K4TTfAC83VMSd0xzD/tXGaHw9AuIE0/qEuTLkeJmK5RmeMXlTJJ2
	 k5je+JzoaF3/f3Go/quoPCwq9XfQxkwgjmdKY8SVS9r4dwg/F4pQSQqOpZgq0aaCMEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373966;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PpvKSMpHCT8H3Djob9H5pW3a8roEYlkY4KDsg/o6Xho=;
	b=Vqr/c4aL95GL42eJNDO0tDymTnKOSglCxocMOF9PBkkSx9IKA3IquF3KJ3/uWoolMbXc
	 9MPF2AaxJEY8Elp0Ygg3AkjnQ5tuan11J8zvNx+0fFvpx99YOpMIl/cfrUrYkTl5JfeE7
	 qMRcgSSQHpi2v/s6uWFODu4KTRhrE6Z7Efk118EE92tm/waVAM3TjvtGq02vssxfkKmSM
	 llnpYw4sCC8b+ZyGLdR5eSGnNPWWlmxW6p6PWtiVa4zh+5q3B6Rqk4gSixAq1J+Jlv6oQ
	 IK9y/6V2sgzKisTvJXNf0Y2g9QYoVJdCfFxwMXH4zcVquPRknQz1Z8rlniBGf09whDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E55606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c55ba309c2so5399242b6e.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:19:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373965; x=1798978765;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpvKSMpHCT8H3Djob9H5pW3a8roEYlkY4KDsg/o6Xho=;
        b=c/vEHl/Zs+VGSE7TI61oG8uQoHZQNSmf6qDuMSfMXHn6B1FHz3N/hmclzF6+ECgXfP
         beu6OO6WW1GatK75qjX9r2yqjKgUx/SlByFHtwF2d9W5CjwGzluCVvVK2J1907sEmW3t
         ZN8oWQ/CX4tos8KLYaFex4bt/lRC33ZP8pOLP3qL+0qPIr+NUD4RZYxKVeVIVi0QJdJx
         bphV1XK1oGaOhx1xE7NO6eRn7OL4h3NKo5PyEZMUjsGC1gB7rmz8v2EjY4XymnL++Cm/
         4gwIKXp8GshqcxansbwZOOQXimlRFgqmHEvDOqLXwcgu9E7duiTGbicFCj6mwCRV0FOS
         /nhw==
X-Forwarded-Encrypted: i=1; AL+hErG/XZ8LpKkRXG6u4d8Z56z4ozehZRDSYa41h5K349GCLhd8+TaHIkmEuqtOybi08XKC5JfmIQR3OT0t1DM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvfDs2FGXKs+Ja0x4M7vgwTWnS9cS0ar2LxcjMG0KeksEJEDO6
	4EZt2lDL22eL7p1iBOLpIFIZd5Hc38xWdcv/4fskCpm8QRYKTtaul4P9Ql/EsmhacKRZFgpMe75
	3RsBZAiz9afXPyZ1geDmBDmw1mAoHrqZ/fi7KDBSH7iymqaFTr78qFJ9UVDI=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c121:b0:4a1:296:adec with SMTP id
 5614622812f47-5899c4c0214mr15253612b6e.15.1798373965291; Sun, 27 Dec 2026
 04:19:25 -0800 (PST)
Date: Sun, 27 Dec 2026 04:19:25 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b31024d.be6d0952.1f44bd.000d.GAE@google.com>
Subject: [syzbot] [usb?] WARNING in kobil_write/usb_submit_urb
From: syzbot <syzbot+63c3cbd608ca52f1909d@syzkaller.appspotmail.com>
To: gregkh@linuxfoundation.org, johan@kernel.org, linux-kernel@vger.kernel.org, 
	linux-usb@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=17203a87580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e5f22949337dd194
dashboard link: https://syzkaller.appspot.com/bug?extid=63c3cbd608ca52f1909d
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1761ea87580000

AI-generated root cause summary:
In drivers/usb/serial/kobil_sct.c, kobil_write() repeatedly reuses and
asynchronously submits a single port->interrupt_out_urb (and
port->interrupt_out_buffer) without any completion tracking, busy flag, or wait
synchronization, while kobil_write_int_callback() is an empty stub. It only
sleeps for a fixed msleep(24) between multi-packet chunks and returns
immediately after submitting the final chunk, ignoring usb_submit_urb() return
values. If the previous URB is still active (e.g., due to a slow/NAKing USB
device, bInterval > 24 ms, consecutive write() calls, or a wMaxPacketSize == 0
endpoint causing an infinite loop), kobil_write() overwrites the active transfer
buffer and transfer_buffer_length and resubmits port->interrupt_out_urb,
triggering the WARN_ONCE at drivers/usb/core/urb.c:387 or racing with
__usb_hcd_giveback_urb().

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=63c3cbd608ca52f1909d

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+63c3cbd608ca52f1909d@syzkaller.appspotmail.com

------------[ cut here ]------------
URB ffff888053327800 submitted while active
WARNING: drivers/usb/core/urb.c:387 at usb_submit_urb+0x79/0x18b0 drivers/usb/core/urb.c:387, CPU#0: syz-executor915/5673
Modules linked in:
CPU: 0 UID: 0 PID: 5673 Comm: syz-executor915 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:usb_submit_urb+0x7c/0x18b0 drivers/usb/core/urb.c:387
Code: 4c 89 f0 48 c1 e8 03 80 3c 28 00 74 08 4c 89 f7 e8 89 69 ae fa 49 83 3e 00 74 40 e8 2e 80 21 fa 48 8d 3d 07 51 45 0a 48 89 de <67> 48 0f b9 3a b8 f0 ff ff ff eb 11 e8 13 80 21 fa eb 05 e8 0c 80
RSP: 0018:ffffc9000cbb78e8 EFLAGS: 00010293
RAX: ffff88801d5b4b80 RBX: ffff888053327800 RCX: 0000000000000000
RDX: 0000000000000002 RSI: ffff888053327800 RDI: ffffffff91ee7610
RBP: dffffc0000000000 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: ffffed1001fe9e85 R12: ffff88804e192400
R13: dffffc0000000000 R14: ffff888053327808 R15: 0000000000000820
FS:  000055557db20400(0000) GS:ffff88808a724000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ffff1812ff8 CR3: 00000000507ae000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 kobil_write+0x547/0xbe0 drivers/usb/serial/kobil_sct.c:314
 serial_write+0x117/0x220 drivers/usb/serial/usb-serial.c:371
 n_tty_write+0x5dc/0x1230 drivers/tty/n_tty.c:2388
 iterate_tty_write drivers/tty/tty_io.c:1008 [inline]
 file_tty_write+0x50d/0xa20 drivers/tty/tty_io.c:1056
 new_sync_write fs/read_write.c:580 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:672
 ksys_write+0x150/0x270 fs/read_write.c:724
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f51521efcde
Code: 08 0f 85 f5 e2 ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 90 41 57 41 56 4d 89 c6 41 55 4d 89 cd 41 54 55 53 48 83 ec 08
RSP: 002b:00007fffceb58408 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 000055557db20400 RCX: 00007f51521efcde
RDX: 0000000000000003 RSI: 00007fffceb58485 RDI: 0000000000000004
RBP: 0000000000000004 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007fffceb58485
R13: 0000000000000063 R14: 00007f5152236948 R15: 0000000000000003
 </TASK>
----------------
Code disassembly (best guess):
   0:	4c 89 f0             	mov    %r14,%rax
   3:	48 c1 e8 03          	shr    $0x3,%rax
   7:	80 3c 28 00          	cmpb   $0x0,(%rax,%rbp,1)
   b:	74 08                	je     0x15
   d:	4c 89 f7             	mov    %r14,%rdi
  10:	e8 89 69 ae fa       	call   0xfaae699e
  15:	49 83 3e 00          	cmpq   $0x0,(%r14)
  19:	74 40                	je     0x5b
  1b:	e8 2e 80 21 fa       	call   0xfa21804e
  20:	48 8d 3d 07 51 45 0a 	lea    0xa455107(%rip),%rdi        # 0xa45512e
  27:	48 89 de             	mov    %rbx,%rsi
* 2a:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
  2f:	b8 f0 ff ff ff       	mov    $0xfffffff0,%eax
  34:	eb 11                	jmp    0x47
  36:	e8 13 80 21 fa       	call   0xfa21804e
  3b:	eb 05                	jmp    0x42
  3d:	e8                   	.byte 0xe8
  3e:	0c 80                	or     $0x80,%al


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
