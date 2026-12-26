Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798266345;
	b=GKhUJDeD/b5EULzSWNpdL9Oh5Tx7XI0nsBoUvHM0OO2HoMKDMxOn1P4OxtP41GaYG5I/
	 AVn4TkAhbsjwGaynh62kiptbQgyn3aS1GyybeabLx4RBsdpc3eq6lfx2Egu4lA5pfQd2y
	 oFqu4ior4qiyhVHKcwFuSkvM+mzT5HlJkosCQfub/5L0FDAP4YwgZZtlks0WZSVBk0qgf
	 //SpoB0XCnYvyBnCifC9E8OqXRvVeTi4GCvXuMpl7tALs4jxuh6dR4hEOq4ZpSjYU45+B
	 pc5BxktaS7t1dIKIXOGF1jOit9VoQBQ1qF2vQklhM/bOhx4ElIS/w2pdMVKK/Kuh79A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798266345;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=N8nLbva2MEOsQRAJztlgUm6Rvc7aZQOMAkkrn9n3iQ8=;
	b=QrPY23yBhdOF+A6WIetuMVR2z24WBsnUMYzg69cAvGlv5e6dOQaG1TClUQJBDN518ko0
	 gXKIFQTcLTydnvi+Quw0Uy9ZrH1dIxN1wHH4N36hiAwCZxDlKIf09OR36aak53xZP32Z+
	 SR2Wdr0rUT5/+4oOP2lUaabHU7AyykEoa332w3pf4Ntahp6ablXFDqdsuihTbYIlK3vqX
	 wAvbNYMFyq9K+L01KcOgvvfqT2xny1Fp5kEEzw8uTafRc7eCP9OV/GSTG1hCgueaBL4W/
	 sGWNQvGrNcHGIoS1g4tNSs1geyAdGYeVxUB7Pm49E4pYuxt73OSeC7d6hzld0BUui5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766D5606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-53c4858eb76so1581094b6e.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:25:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798266344; x=1798871144;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N8nLbva2MEOsQRAJztlgUm6Rvc7aZQOMAkkrn9n3iQ8=;
        b=NHNiprsWzEnk0tc1BgSZuJjb79+cBK5vldW+aOHZm7BrgI63U8OcpAYUTzY3DwwWzy
         JHg9GTeji2+Gi8L7xq8HQAD2wH7SvfGNb+4aSFrPzJxrjlyoaAszEfScSqbGU3pNXJSK
         jqO53Zx+Vj2A4mUTpNf7550RY4AwG7B4VzpSz9Tf9/h4/cw9Aye4q5JOJXbc0TnHuOeA
         Y7GBbgs2si7+s1Ubwj44bRBY6Q7YId0kkgAME8WuFIf74kZBLGbebAeKAk0ZZyz1o5Ef
         LYcFU/2TiD7fH8tmZroj0OSo5fsPaQwd7M+U3RO/vaYt0JRviCCiLJSQeVdWLr+IDy/k
         uzjw==
X-Forwarded-Encrypted: i=1; AL+hErHxp6Vxlg8KRhQ14OT/62nyDDqlET9QtEt9VK9t2Ui3cHxT9PlHfnD9OXyy0W1LGvFIRw8yMEuRlB0eehA=@vger.kernel.org
X-Gm-Message-State: AB4q+uECE43b/ZsPBGLBFZmT/ezIOm6Q5xpPKLL3OeqS+KJMXvi1bWPv
	MGBc/RGBfHhy9AOsFtHVxmNLG5X4Y1BJsbLnssLb+tIfg7EBFfxcmZjuCt59o4iG8uSkdUX2nTf
	S70rUJJKaKFovqM93mNSnOhrR5wqGpB6CC3GlXEw3CICtkyX8uIPrv9ljLgA=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:164c:b0:4ab:230c:5faa with SMTP id
 5614622812f47-5899d7b3f6cmr12075780b6e.18.1798266344477; Fri, 25 Dec 2026
 22:25:44 -0800 (PST)
Date: Fri, 25 Dec 2026 22:25:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2f5de8.0ec92fba.aa95.003b.GAE@google.com>
Subject: [syzbot] [fs?] KCSAN: data-race in capable_wrt_inode_uidgid / setattr_copy
From: syzbot <syzbot+84ec296457910c4b95c7@syzkaller.appspotmail.com>
To: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, serge@hallyn.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    8e6c3adc3a61 Merge tag 'asm-generic-7.5' of git://git.kern..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=145b4fb5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d17aba6382fc8aa1
dashboard link: https://syzkaller.appspot.com/bug?extid=84ec296457910c4b95c7
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/424c69c7d3e3/disk-8e6c3adc.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/abb939e9c599/vmlinux-8e6c3adc.xz
kernel image: https://storage.googleapis.com/syzbot-assets/a654af07e5d9/bzImage-8e6c3adc.xz

AI-generated root cause summary:
In `vfs_setxattr()` (`fs/xattr.c`), `cap_convert_nscap()` is called before
acquiring `inode_lock(inode)`, so its permission check in
`capable_wrt_inode_uidgid()` -> `privileged_wrt_inode_uidgid()` reads
`inode->i_gid` (and `inode->i_uid`) without holding `inode->i_rwsem`.
Concurrently, `chown_common()` -> `notify_change()` -> `ext4_setattr()` ->
`setattr_copy()` holds `inode_lock_killable(inode)` and updates `inode->i_gid`
via `i_gid_update()`. Because `i_gid_into_vfsgid()` and `i_gid_update()` (and
their `i_uid` counterparts) in `include/linux/fs.h` also perform plain unmarked
accesses without `READ_ONCE()`/`WRITE_ONCE()`, KCSAN reports a 4-byte data race
on `inode->i_gid`. Calling `cap_convert_nscap()` outside `inode_lock(inode)`
also leaves a TOCTOU window relative to `chown` because `cap_inode_setxattr()`
skips checking `XATTR_NAME_CAPS` once the lock is held.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=84ec296457910c4b95c7

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+84ec296457910c4b95c7@syzkaller.appspotmail.com

==================================================================
BUG: KCSAN: data-race in capable_wrt_inode_uidgid / setattr_copy

read to 0xffff888107054514 of 4 bytes by task 9381 on cpu 1:
 i_gid_into_vfsgid include/linux/fs.h:1501 [inline]
 privileged_wrt_inode_uidgid kernel/capability.c:477 [inline]
 capable_wrt_inode_uidgid+0x12d/0x190 kernel/capability.c:496
 cap_convert_nscap+0x121/0x340 security/commoncap.c:662
 vfs_setxattr+0xb0/0x2b0 fs/xattr.c:358
 do_setxattr fs/xattr.c:698 [inline]
 filename_setxattr+0x1c4/0x410 fs/xattr.c:726
 path_setxattrat+0x2c1/0x320 fs/xattr.c:770
 __do_sys_lsetxattr fs/xattr.c:811 [inline]
 __se_sys_lsetxattr fs/xattr.c:807 [inline]
 __x64_sys_lsetxattr+0x71/0x90 fs/xattr.c:807
 x64_sys_call+0x22c1/0x2550 arch/x86/include/generated/asm/syscalls_64.h:190
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

write to 0xffff888107054514 of 4 bytes by task 9412 on cpu 0:
 i_gid_update include/linux/fs.h:1538 [inline]
 setattr_copy+0x108/0x4a0 fs/attr.c:348
 ext4_setattr+0x7ad/0xc80 fs/ext4/inode.c:7281
 notify_change+0x91f/0x990 fs/attr.c:560
 chown_common+0x2df/0x450 fs/open.c:829
 do_fchownat+0x100/0x210 fs/open.c:857
 __do_sys_lchown fs/open.c:882 [inline]
 __se_sys_lchown fs/open.c:880 [inline]
 __x64_sys_lchown+0x4a/0x60 fs/open.c:880
 x64_sys_call+0x1670/0x2550 arch/x86/include/generated/asm/syscalls_64.h:95
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 9412 Comm: syz.7.10458 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
==================================================================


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
