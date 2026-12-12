Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108402;
	b=Wg075MmsGj1CW0X2mr7LL7oW3CvTLgXIhUscjj7FeZS6DRv1of6dA9o0nEut3/foUE0+
	 EfkXNUGGUU2mgwKRsnaq7Ifm0aHT7OVU1wG3oJ8pjR7VBk8taFuQVSKNNaR8OnIMHUEXz
	 STGQlrEffFbKxRRN8fSyi6LXiXKxvtpwutZCFCsnkYW+X3C5QhfrkOmxKTsNkna5JbP14
	 yCyCcXjsCH1Dg6BdS8vz7JFfqQ4x2xqLT5k4MkVNEPxc1K2izxUhy8K7FadR0MlGpfYgw
	 xAyJXU448NhifLqpxCjNOoTmSVIWe+bQOF9sJDMQFLp9d7V3BRKyDz3cj5E0JZioITQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108402;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=EGwIXSKrpYHTmLBXm30BFFOegKudj68+IsYeO0PZ5x0=;
	b=B8xEhqH6M4g3KbD6pLQjs0HOfddxPR7RPhKVTQ2kCpiRa6WnxMdynrVC+iHjXrbV2fqz
	 l6xWTMy8jZGy+9Z6lwKtnmmTWvHgaSwlSSnNoSJPEjgx3lLKbKiFxMC1OpM+a9sgS8ZkM
	 nL3o/NEriGTHlqibDojwLlr8zBSLcksgjj5u4i57tTKlIZ0+okssa58EWKhtEQMn9WHNH
	 TwibzkhXoipPS5v2V14gAaS0PB5B9lnpuVGUhCWq04EH6g0RaZs9WIsjCEWHNi4Xlq+g9
	 bmeI5fFe492xZuZVZeUD2QD+r1hdhKY85E+U/dLl1XjAGhhjWnAEtzPVMJEC2m40DAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D62606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D62606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57391a89682so1035196b6e.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:46:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108400; x=1797713200;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGwIXSKrpYHTmLBXm30BFFOegKudj68+IsYeO0PZ5x0=;
        b=YaZRT6fcWwhrxLnG5pTddda5DqAmkZxOlQK8roJGU+/nJrNSkyQultHloMxWuuSXJN
         wvHt6qoSTeSl9/mBBgjX0w3XQgT8TLr4dtuOYrzpZaQJI3gJhJA8CO+27juB/M7TpNkw
         1Qvp1XcLsdhITXo0SjAM/qlJjUcmlYP3meNg/0bNg2hGYFmOH8emwpRE+tFfX7YMFlaP
         EPPn/gWk5WfV/A+O/c0MbnLwBITlrnNIXoA+iaIEBvfMVjLcDhYab+IT3ng/pBuItnya
         hQfJ0L9bWYqEc0Itw6PXiR0KNZwXGYq64gylcq/+NuoDLL9K13HncrCxM/tBENGy7GD5
         y7rg==
X-Forwarded-Encrypted: i=1; AL+hErF31rG3jbXWZ7xGAF7WLEBmUNUhc3OqzFHLvgyPZNS/QjI5OiQfILyzQr0J0Eub5jGsj9DgXMZemZma7k0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8We+O6TrZrugXgSY0RTM/vRce3LjvnDIPDcMThATpJXQarZOUm
	tbkUHMtubSsLFtKMEhVYOCKTwAa6kgtYopR2vPQ++k3o0ULtl4FBQFVKHz8KMsA1L34pY4st4YQ
	ZedUE4vPhhSFAlplVcOFIuhThqpPtC/XKz0hsStF/eNXFwquLEYttEwow0oU=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1810:b0:57f:965a:feca with SMTP id
 5614622812f47-57fed813994mr3308588b6e.9.1797108400655; Sat, 12 Dec 2026
 12:46:40 -0800 (PST)
Date: Sat, 12 Dec 2026 12:46:40 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1db2b0.77af066b.f53e0.00f6.GAE@google.com>
Subject: [syzbot] [fs?] [trace?] KCSAN: data-race in HAS_UNMAPPED_ID / tracefs_permission
From: syzbot <syzbot+2001d5c1c7b202318c13@syzkaller.appspotmail.com>
To: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, mathieu.desnoyers@efficios.com, 
	mhiramat@kernel.org, rostedt@goodmis.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    07aa4b02beee Merge tag 'wq-for-7.4-rc6-fixes' of git://git..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=1451997d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
dashboard link: https://syzkaller.appspot.com/bug?extid=2001d5c1c7b202318c13
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e0065fab70cf/disk-07aa4b02.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/b5ee9585a534/vmlinux-07aa4b02.xz
kernel image: https://storage.googleapis.com/syzbot-assets/246cd0072561/bzImage-07aa4b02.xz

AI-generated root cause summary:
`tracefs_permission()` invokes `set_tracefs_inode_owner()` during VFS permission
checks without holding any lock synchronizing against concurrent lookups, opens,
unlinks, or permission checks. Because `set_tracefs_inode_owner()`
unconditionally performs plain writes to `inode->i_uid` and `inode->i_gid` (and
plain reads of `root_inode->i_uid`/`i_gid`) whenever
`TRACEFS_UID_PERM_SET`/`TRACEFS_GID_PERM_SET` are not set in `ti->flags`,
concurrent VFS operations race on `i_uid` and `i_gid`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=2001d5c1c7b202318c13

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+2001d5c1c7b202318c13@syzkaller.appspotmail.com

==================================================================
BUG: KCSAN: data-race in HAS_UNMAPPED_ID / tracefs_permission

read to 0xffff88811bc3d534 of 4 bytes by task 11309 on cpu 0:
 i_gid_into_vfsgid include/linux/fs.h:1502 [inline]
 HAS_UNMAPPED_ID+0x90/0xd0 include/linux/fs.h:2191
 may_delete_dentry+0x389/0x4b0 fs/namei.c:3711
 vfs_unlink+0x43/0x4c0 fs/namei.c:5645
 filename_unlinkat+0x1db/0x400 fs/namei.c:5737
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2b/0xe0 fs/namei.c:5769
 __x64_sys_unlink+0x1f/0x30 fs/namei.c:5769
 x64_sys_call+0x18ee/0x2550 arch/x86/include/generated/asm/syscalls_64.h:88
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

write to 0xffff88811bc3d534 of 4 bytes by task 11605 on cpu 1:
 set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
 tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 may_open+0x25b/0x350 fs/namei.c:4275
 do_open fs/namei.c:4849 [inline]
 path_openat+0xb71/0x11e0 fs/namei.c:5016
 do_file_open+0x16c/0x290 fs/namei.c:5045
 do_sys_openat2+0xa1/0x140 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0xf2/0x120 fs/open.c:1460
 x64_sys_call+0x1f72/0x2550 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 11605 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
==================================================================
==================================================================
BUG: KCSAN: data-race in tracefs_permission / tracefs_permission

read to 0xffff888100626720 of 4 bytes by task 11309 on cpu 0:
 set_tracefs_inode_owner fs/tracefs/inode.c:160 [inline]
 tracefs_permission+0x3a/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 lookup_inode_permission_may_exec fs/namei.c:-1 [inline]
 may_lookup fs/namei.c:1967 [inline]
 link_path_walk+0x881/0xde0 fs/namei.c:2610
 path_parentat fs/namei.c:2866 [inline]
 __filename_parentat+0x1ad/0x460 fs/namei.c:2890
 filename_parentat fs/namei.c:2908 [inline]
 filename_unlinkat+0x91/0x400 fs/namei.c:5706
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2b/0xe0 fs/namei.c:5769
 __x64_sys_unlink+0x1f/0x30 fs/namei.c:5769
 x64_sys_call+0x18ee/0x2550 arch/x86/include/generated/asm/syscalls_64.h:88
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

write to 0xffff888100626720 of 4 bytes by task 11605 on cpu 1:
 set_tracefs_inode_owner fs/tracefs/inode.c:186 [inline]
 tracefs_permission+0x12b/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 lookup_inode_permission_may_exec fs/namei.c:-1 [inline]
 may_lookup fs/namei.c:1967 [inline]
 link_path_walk+0x881/0xde0 fs/namei.c:2610
 path_parentat fs/namei.c:2866 [inline]
 __filename_parentat+0x1ad/0x460 fs/namei.c:2890
 filename_parentat fs/namei.c:2908 [inline]
 filename_unlinkat+0x91/0x400 fs/namei.c:5706
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2b/0xe0 fs/namei.c:5769
 __x64_sys_unlink+0x1f/0x30 fs/namei.c:5769
 x64_sys_call+0x18ee/0x2550 arch/x86/include/generated/asm/syscalls_64.h:88
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 11605 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
==================================================================
==================================================================
BUG: KCSAN: data-race in HAS_UNMAPPED_ID / tracefs_permission

read to 0xffff88811bc3d530 of 4 bytes by task 11309 on cpu 0:
 i_uid_into_vfsuid include/linux/fs.h:1450 [inline]
 HAS_UNMAPPED_ID+0x41/0xd0 include/linux/fs.h:2190
 may_delete_dentry+0x389/0x4b0 fs/namei.c:3711
 vfs_unlink+0x43/0x4c0 fs/namei.c:5645
 filename_unlinkat+0x1db/0x400 fs/namei.c:5737
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2b/0xe0 fs/namei.c:5769
 __x64_sys_unlink+0x1f/0x30 fs/namei.c:5769
 x64_sys_call+0x18ee/0x2550 arch/x86/include/generated/asm/syscalls_64.h:88
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

write to 0xffff88811bc3d530 of 4 bytes by task 11605 on cpu 1:
 set_tracefs_inode_owner fs/tracefs/inode.c:186 [inline]
 tracefs_permission+0x12b/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 may_open+0x25b/0x350 fs/namei.c:4275
 do_open fs/namei.c:4849 [inline]
 path_openat+0xb71/0x11e0 fs/namei.c:5016
 do_file_open+0x16c/0x290 fs/namei.c:5045
 do_sys_openat2+0xa1/0x140 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0xf2/0x120 fs/open.c:1460
 x64_sys_call+0x1f72/0x2550 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 11605 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
==================================================================
==================================================================
BUG: KCSAN: data-race in may_delete_dentry / tracefs_permission

read to 0xffff88811bc3d534 of 4 bytes by task 11309 on cpu 0:
 i_gid_into_vfsgid include/linux/fs.h:1502 [inline]
 may_delete_dentry+0x107/0x4b0 fs/namei.c:3698
 vfs_unlink+0x43/0x4c0 fs/namei.c:5645
 filename_unlinkat+0x1db/0x400 fs/namei.c:5737
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2b/0xe0 fs/namei.c:5769
 __x64_sys_unlink+0x1f/0x30 fs/namei.c:5769
 x64_sys_call+0x18ee/0x2550 arch/x86/include/generated/asm/syscalls_64.h:88
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

write to 0xffff88811bc3d534 of 4 bytes by task 11605 on cpu 1:
 set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
 tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 may_open+0x25b/0x350 fs/namei.c:4275
 do_open fs/namei.c:4849 [inline]
 path_openat+0xb71/0x11e0 fs/namei.c:5016
 do_file_open+0x16c/0x290 fs/namei.c:5045
 do_sys_openat2+0xa1/0x140 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0xf2/0x120 fs/open.c:1460
 x64_sys_call+0x1f72/0x2550 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 11605 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
==================================================================
==================================================================
BUG: KCSAN: data-race in HAS_UNMAPPED_ID / tracefs_permission

read to 0xffff88811bc3d534 of 4 bytes by task 11309 on cpu 1:
 i_gid_into_vfsgid include/linux/fs.h:1502 [inline]
 HAS_UNMAPPED_ID+0x90/0xd0 include/linux/fs.h:2191
 may_delete_dentry+0x389/0x4b0 fs/namei.c:3711
 vfs_unlink+0x43/0x4c0 fs/namei.c:5645
 filename_unlinkat+0x1db/0x400 fs/namei.c:5737
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2b/0xe0 fs/namei.c:5769
 __x64_sys_unlink+0x1f/0x30 fs/namei.c:5769
 x64_sys_call+0x18ee/0x2550 arch/x86/include/generated/asm/syscalls_64.h:88
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

write to 0xffff88811bc3d534 of 4 bytes by task 11605 on cpu 0:
 set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
 tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 may_open+0x25b/0x350 fs/namei.c:4275
 do_open fs/namei.c:4849 [inline]
 path_openat+0xb71/0x11e0 fs/namei.c:5016
 do_file_open+0x16c/0x290 fs/namei.c:5045
 do_sys_openat2+0xa1/0x140 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0xf2/0x120 fs/open.c:1460
 x64_sys_call+0x1f72/0x2550 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 11605 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
==================================================================
==================================================================
BUG: KCSAN: data-race in tracefs_permission / tracefs_permission

write to 0xffff888100626720 of 4 bytes by task 11309 on cpu 0:
 set_tracefs_inode_owner fs/tracefs/inode.c:186 [inline]
 tracefs_permission+0x12b/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 lookup_inode_permission_may_exec fs/namei.c:-1 [inline]
 may_lookup fs/namei.c:1967 [inline]
 link_path_walk+0x881/0xde0 fs/namei.c:2610
 path_openat+0x142/0x11e0 fs/namei.c:5012
 do_file_open+0x16c/0x290 fs/namei.c:5045
 do_sys_openat2+0xa1/0x140 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0xf2/0x120 fs/open.c:1460
 x64_sys_call+0x1f72/0x2550 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffff888100626720 of 4 bytes by task 11605 on cpu 1:
 set_tracefs_inode_owner fs/tracefs/inode.c:160 [inline]
 tracefs_permission+0x3a/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 may_open+0x25b/0x350 fs/namei.c:4275
 do_open fs/namei.c:4849 [inline]
 path_openat+0xb71/0x11e0 fs/namei.c:5016
 do_file_open+0x16c/0x290 fs/namei.c:5045
 do_sys_openat2+0xa1/0x140 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0xf2/0x120 fs/open.c:1460
 x64_sys_call+0x1f72/0x2550 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 11605 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
==================================================================
==================================================================
BUG: KCSAN: data-race in link_path_walk / tracefs_permission

write to 0xffff88811bcdee28 of 4 bytes by task 11309 on cpu 0:
 set_tracefs_inode_owner fs/tracefs/inode.c:186 [inline]
 tracefs_permission+0x12b/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 lookup_inode_permission_may_exec fs/namei.c:-1 [inline]
 may_lookup fs/namei.c:1967 [inline]
 link_path_walk+0x881/0xde0 fs/namei.c:2610
 path_openat+0x142/0x11e0 fs/namei.c:5012
 do_file_open+0x16c/0x290 fs/namei.c:5045
 do_sys_openat2+0xa1/0x140 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0xf2/0x120 fs/open.c:1460
 x64_sys_call+0x1f72/0x2550 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffff88811bcdee28 of 4 bytes by task 11605 on cpu 1:
 i_uid_into_vfsuid include/linux/fs.h:1450 [inline]
 link_path_walk+0xc4a/0xde0 fs/namei.c:2652
 path_parentat fs/namei.c:2866 [inline]
 __filename_parentat+0x1ad/0x460 fs/namei.c:2890
 filename_parentat fs/namei.c:2908 [inline]
 filename_unlinkat+0x91/0x400 fs/namei.c:5706
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2b/0xe0 fs/namei.c:5769
 __x64_sys_unlink+0x1f/0x30 fs/namei.c:5769
 x64_sys_call+0x18ee/0x2550 arch/x86/include/generated/asm/syscalls_64.h:88
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 11605 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
==================================================================
==================================================================
BUG: KCSAN: data-race in inode_permission / tracefs_permission

read to 0xffff88811bcdee28 of 4 bytes by task 11309 on cpu 0:
 i_uid_into_vfsuid include/linux/fs.h:1450 [inline]
 HAS_UNMAPPED_ID include/linux/fs.h:2190 [inline]
 inode_permission+0xba/0x3c0 fs/namei.c:649
 may_delete_dentry+0x1b7/0x4b0 fs/namei.c:3703
 vfs_unlink+0x43/0x4c0 fs/namei.c:5645
 filename_unlinkat+0x1db/0x400 fs/namei.c:5737
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2b/0xe0 fs/namei.c:5769
 __x64_sys_unlink+0x1f/0x30 fs/namei.c:5769
 x64_sys_call+0x18ee/0x2550 arch/x86/include/generated/asm/syscalls_64.h:88
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

write to 0xffff88811bcdee28 of 4 bytes by task 11605 on cpu 1:
 set_tracefs_inode_owner fs/tracefs/inode.c:186 [inline]
 tracefs_permission+0x12b/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 lookup_inode_permission_may_exec fs/namei.c:-1 [inline]
 may_lookup fs/namei.c:1967 [inline]
 link_path_walk+0x881/0xde0 fs/namei.c:2610
 path_parentat fs/namei.c:2866 [inline]
 __filename_parentat+0x1ad/0x460 fs/namei.c:2890
 filename_parentat fs/namei.c:2908 [inline]
 filename_unlinkat+0x91/0x400 fs/namei.c:5706
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2b/0xe0 fs/namei.c:5769
 __x64_sys_unlink+0x1f/0x30 fs/namei.c:5769
 x64_sys_call+0x18ee/0x2550 arch/x86/include/generated/asm/syscalls_64.h:88
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 11605 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
==================================================================
==================================================================
BUG: KCSAN: data-race in HAS_UNMAPPED_ID / tracefs_permission

write to 0xffff88811bc3d534 of 4 bytes by task 11309 on cpu 1:
 set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
 tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 may_open+0x25b/0x350 fs/namei.c:4275
 do_open fs/namei.c:4849 [inline]
 path_openat+0xb71/0x11e0 fs/namei.c:5016
 do_file_open+0x16c/0x290 fs/namei.c:5045
 do_sys_openat2+0xa1/0x140 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0xf2/0x120 fs/open.c:1460
 x64_sys_call+0x1f72/0x2550 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffff88811bc3d534 of 4 bytes by task 11605 on cpu 0:
 i_gid_into_vfsgid include/linux/fs.h:1502 [inline]
 HAS_UNMAPPED_ID+0x90/0xd0 include/linux/fs.h:2191
 may_delete_dentry+0x389/0x4b0 fs/namei.c:3711
 vfs_unlink+0x43/0x4c0 fs/namei.c:5645
 filename_unlinkat+0x1db/0x400 fs/namei.c:5737
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2b/0xe0 fs/namei.c:5769
 __x64_sys_unlink+0x1f/0x30 fs/namei.c:5769
 x64_sys_call+0x18ee/0x2550 arch/x86/include/generated/asm/syscalls_64.h:88
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 11605 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
==================================================================
==================================================================
BUG: KCSAN: data-race in tracefs_permission / tracefs_permission

write to 0xffff88811bc3d534 of 4 bytes by task 11309 on cpu 1:
 set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
 tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 may_open+0x25b/0x350 fs/namei.c:4275
 do_open fs/namei.c:4849 [inline]
 path_openat+0xb71/0x11e0 fs/namei.c:5016
 do_file_open+0x16c/0x290 fs/namei.c:5045
 do_sys_openat2+0xa1/0x140 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0xf2/0x120 fs/open.c:1460
 x64_sys_call+0x1f72/0x2550 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

write to 0xffff88811bc3d534 of 4 bytes by task 11605 on cpu 0:
 set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
 tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 may_open+0x25b/0x350 fs/namei.c:4275
 do_open fs/namei.c:4849 [inline]
 path_openat+0xb71/0x11e0 fs/namei.c:5016
 do_file_open+0x16c/0x290 fs/namei.c:5045
 do_sys_openat2+0xa1/0x140 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0xf2/0x120 fs/open.c:1460
 x64_sys_call+0x1f72/0x2550 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 11605 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
==================================================================
==================================================================
BUG: KCSAN: data-race in tracefs_permission / tracefs_permission

write to 0xffff88811bcdee2c of 4 bytes by task 11309 on cpu 0:
 set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
 tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 lookup_inode_permission_may_exec fs/namei.c:-1 [inline]
 may_lookup fs/namei.c:1967 [inline]
 link_path_walk+0x881/0xde0 fs/namei.c:2610
 path_parentat fs/namei.c:2866 [inline]
 __filename_parentat+0x1ad/0x460 fs/namei.c:2890
 filename_parentat fs/namei.c:2908 [inline]
 filename_unlinkat+0x91/0x400 fs/namei.c:5706
 __do_sys_unlink fs/namei.c:5772 [inline]
 __se_sys_unlink+0x2b/0xe0 fs/namei.c:5769
 __x64_sys_unlink+0x1f/0x30 fs/namei.c:5769
 x64_sys_call+0x18ee/0x2550 arch/x86/include/generated/asm/syscalls_64.h:88
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

write to 0xffff88811bcdee2c of 4 bytes by task 11605 on cpu 1:
 set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
 tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x2b4/0x3c0 fs/namei.c:653
 lookup_inode_permission_may_exec fs/namei.c:-1 [inline]
 may_lookup fs/namei.c:1967 [inline]
 link_path_walk+0x881/0xde0 fs/namei.c:2610
 path_openat+0x142/0x11e0 fs/namei.c:5012
 do_file_open+0x16c/0x290 fs/namei.c:5045
 do_sys_openat2+0xa1/0x140 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0xf2/0x120 fs/open.c:1460
 x64_sys_call+0x1f72/0x2550 arch/x86/include/generated/asm/syscalls_64.h:258
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 11605 Comm: syz-executor Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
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
