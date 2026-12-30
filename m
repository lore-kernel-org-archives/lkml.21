Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658449;
	b=GdLgfMF1Uvuob8g7zAMi7/DFLYMrqekdYQ+sX37rBrhigpXzpB8B+mDKTLrSQ+e0sAzz
	 2heBGkzG6FizjKaFClJ/DqbKkIFHWAagb2Nkix8pveBVox8m/mtU1uKDtYy0JfbtLGegP
	 zyf4akwVBExGLsJBrQ5+4M0PmtO9bMaPRmU89wJ4Mj0mn9MgP/VZJ4IvA/dsRALaWRFdy
	 7J5xBPuylEQSFGjXykBFToGSOC5NvHzdSan9vaOFTK9DeaEoEPgNyr6wA+iGQ8pgtyHcs
	 l2AeeX0kFi4iJ43f9H8mHYZMFzh8duJ8fvviAmzHd3VByRLO+3M1cey1Ow1L3ndC30Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658449;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=nUyZIB7yD9o5wacaogw5tDxss00MeIYybquoxEmdtVo=;
	b=hJ2UIMwNmvURvDDaO7Xr9VSqbMFhECW/kTUVBw95xjZtO3ijwSUVXsmDS85o9SwG09Cf
	 QuXe5PxRE17Zw+hfOBRm/rJo9eP+QnoPvA7wdjdIidZ3PE3uitUu6dsiMuOfVAw/0+2sF
	 jaCee+pMxM3Jb18GC7d3Q1btYdyAoUJiZbpMe2Gy/vg6L8NCaCB5ktIRFVK4kbuwhXMAv
	 P2uk9dVG31233UAq2MvEjP6ulWUOwQFFOmlDa2lK7Q2yieZImf7DLz3ghi4bFbRVaa9Jf
	 PIjfmDySHsTdUVxpxKTIxDjVseHzBJNHqlXm6cGVEk5nR2wHe0ljT9tXlK4DhcSknwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3775E606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3775E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-58047a75c63so3215842b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:20:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658448; x=1799263248;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUyZIB7yD9o5wacaogw5tDxss00MeIYybquoxEmdtVo=;
        b=hNm71RqgkN2NnEu2E0FPNdx1BdLt7npZFyL00CTiBDInarQ63hr3QwAU9rRPRodgcl
         jKPtvSt3njK2MulY2tKVniYXgQBdPJQ37E4A9vJvlQw8bA7NX+gw5DPhnO0SBtB+atUE
         2MnHDLzIk4CBWa4ovz/HRXCw1aHC5pKUBHajqoQHXl9B2nCnvoY52krJ+VD7TDHL3huJ
         pVEVxYn/VbDskzKDka/0mBEau2Vr4CTwmZ9EOz9WNapIiyRchJ/0FZY6zABZSNPBehaD
         cPz2AoL1T4/iKVm8OfVfJanw4uSbo3eJr3GInZH74WXtuSHe6H/No9KQVB8wAH9JF/N4
         4qYg==
X-Forwarded-Encrypted: i=1; AL+hErH96NZViikL765vukiw6xGiiOT5Qge0PIx2Xhvz/qg6qQFeYe34c1n+9Kx5jzEi00YtnqdIFtrtjUH9Qoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjXaJ0hoAnQUKMllk7dL/Nju+MZMsLF0AHa751AVGINYiMCvh3
	Gdy1h1iQG0Q3LuBd419X9YYuCRIaGh7Nn6hn1Gg/xvV1KuzgguGMDiZOAmx46qCzP22XzvEdzxt
	t7+689prI3IbScMvrEdQgXhjQ28tAzQt2Af/ap0REtxSg8p1K/wiN8BisSRo=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2e49:b0:594:d8c:9d09 with SMTP id
 5614622812f47-5940d8ca180mr8808125b6e.61.1798658448196; Wed, 30 Dec 2026
 11:20:48 -0800 (PST)
Date: Wed, 30 Dec 2026 11:20:48 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b355990.c414113d.21e78.136c.GAE@google.com>
Subject: [syzbot] [i2c?] KMSAN: kernel-infoleak in i2cdev_ioctl_smbus (2)
From: syzbot <syzbot+182789e06938f059140a@syzkaller.appspotmail.com>
To: andi.shyti@kernel.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c4a6ad67fcaf Merge tag 'perf-tools-for-v7.5-2026-12-21' of..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=145445e9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e827de4d0c646b4
dashboard link: https://syzkaller.appspot.com/bug?extid=182789e06938f059140a
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: i386
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=16ec5f9b580000

AI-generated root cause summary:
In `i2c_smbus_xfer_emulated()` (`drivers/i2c/i2c-core-smbus.c`), the 34-byte
stack receive buffer `msgbuf1` is left uninitialized except for `msgbuf1[0] =
0`. For an emulated `I2C_SMBUS_WORD_DATA` read or `I2C_SMBUS_PROC_CALL`, the
function requests a 2-byte read (3 bytes with PEC) via `__i2c_transfer()` and,
upon receiving `status == nmsgs`, unconditionally composes `data->word =
msgbuf1[0] | (msgbuf1[1] << 8)`. When an `i2c_adapter` driver violates the
`struct i2c_algorithm.xfer` contract by returning `nmsgs` without writing
`msgbuf1[1]` (e.g., a short read in a USB/HID/media I2C adapter such as
`drivers/i2c/busses/i2c-cp2615.c`, though the report does not record which
adapter was active), uninitialized stack byte `msgbuf1[1]` is stored into
`temp.word` and copied to userspace by `i2cdev_ioctl_smbus()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=182789e06938f059140a

AI patch candidate, your feedback is welcome:
i2c: cp2615: validate USB bulk IN response lengths
https://lore.kernel.org/all/8636d404-becb-4064-802c-c2c8b2f43344@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+182789e06938f059140a@syzkaller.appspotmail.com

=====================================================
BUG: KMSAN: kernel-infoleak in instrument_copy_to_user include/linux/instrumented.h:131 [inline]
BUG: KMSAN: kernel-infoleak in _inline_copy_to_user include/linux/uaccess.h:201 [inline]
BUG: KMSAN: kernel-infoleak in _copy_to_user+0xcc/0x120 lib/usercopy.c:24
 instrument_copy_to_user include/linux/instrumented.h:131 [inline]
 _inline_copy_to_user include/linux/uaccess.h:201 [inline]
 _copy_to_user+0xcc/0x120 lib/usercopy.c:24
 copy_to_user include/linux/uaccess.h:230 [inline]
 i2cdev_ioctl_smbus+0x588/0x660 drivers/i2c/i2c-dev.c:383
 compat_i2cdev_ioctl+0x5ce/0xcb0 drivers/i2c/i2c-dev.c:602
 __do_compat_sys_ioctl fs/ioctl.c:702 [inline]
 __se_compat_sys_ioctl fs/ioctl.c:645 [inline]
 __ia32_compat_sys_ioctl+0x7f9/0x1250 fs/ioctl.c:645
 ia32_sys_call+0x2163/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:55
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Uninit was stored to memory at:
 __i2c_sm
 i2c_smbus_xfer_emulated drivers/i2c/i2c-core-smbus.c:505 [inline]
 __i2c_smbus_xfer+0x2690/0x3d20 drivers/i2c/i2c-core-smbus.c:629
 i2c_smbus_xfer+0x2d9/0x480 drivers/i2c/i2c-core-smbus.c:555
 i2cdev_ioctl_smbus+0x4a3/0x660 drivers/i2c/i2c-dev.c:378
 compat_i2cdev_ioctl+0x5ce/0xcb0 drivers/i2c/i2c-dev.c:602
 __do_compat_sys_ioctl fs/ioctl.c:702 [inline]
 __se_compat_sys_ioctl fs/ioctl.c:645 [inline]
 __ia32_compat_sys_ioctl+0x7f9/0x1250 fs/ioctl.c:645
 ia32_sys_call+0x2163/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:55
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Local variable msgbuf1.i created at:
 i2c_smbus_xfer_emulated drivers/i2c/i2c-core-smbus.c:343 [inline]
 __i2c_smbus_xfer+0x993/0x3d20 drivers/i2c/i2c-core-smbus.c:629
 i2c_smbus_xfer+0x2d9/0x480 drivers/i2c/i2c-core-smbus.c:555

Byte 1 of 2 is uninitialized
Memory access of size 2 starts at ffff8881319f3c4e
Data copied to user address 00000000ff8fadfe

CPU: 1 UID: 0 PID: 6131 Comm: syz-executor308 Not tainted syzkaller #0 PREEMPT(lazy) 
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
