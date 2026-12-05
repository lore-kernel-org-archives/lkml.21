Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796479077;
	b=foGsfoPZDcJRTPIOSjjlXaR6OZ9r3yhBIZl5EjtC3ikCsgde3/tczuK6/RhUqqKxQ4u5
	 VBflt4B4oTNa56TI8IxzkIrDFFxrZJp2aN204uIJrEPOxekBNw+4AOvE6lTN2yI4Z2EL7
	 GnUZ9bYV+v9k+JZnOKvJKDQl6UTOS7vAAN5ULrp6LJ4oW9jcezqCwBcOQBVBIkKeQ2zIQ
	 k0q3joJ4RWlcA5MbfuSBLS/a6Yug+YNZmAOLw1tWLaXxLWthzP5R8DHMUV4eH51u7jtxC
	 BZnRUf8YNd4C0T6pu8yKsw6ti8LSAFTi3ay0AroqUUFwpes6Ip+Qf3ymVNKNyU9hYqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=IYEmDFBnRgppFBZETYalY0S5C16pEnGQ7UkARdaa2So=;
	b=sigUJ6L6DckIRyjZzvZwTW20bUtL8CCJU4oUXdzoUCgSKBwypRJhAq8OtKZK7bx7Ggr/
	 ZHg7HPtZe70n5/Qg5XNBeaT4cx+d5Hcwq84qGhKOnmOFI/rTLhpOe+T/EDH44VqpMNfd+
	 6tlhfpev7ykYhoFbJcgGACI691TuC0WoktCa1QTIjItRzYrwP2VHkCPZKhRXx2lKRjAcE
	 A3V6MCdivYL+WsOpozuurtZRc5bIRrIFvfJG4rX9PD1NeovLty8AKDsdQkXrJBM3/JQGP
	 hEl4HC4VeA72XlXn5stwB+OLqTJJSqyI+JO75ZtCccBDcVO4b+MLEwnzthiKhFAvpJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RcT8DVoT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CBF606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CBF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RcT8DVoT
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5329af5fa7so92554166b.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:57:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796479076; cv=none;
        d=google.com; s=arc-20260327;
        b=XQQW2DPYiLUYomxVj2XCVfD/PU6dSIWT43sD/va8NXoVxk9RMGhbP3n9JRgprbUa70
         jwzDPEzhry8EfBrp1GQG20chfN78c9jAH/2JZORvcCQAg87HB1+GXqH5GXfZsNKHus0l
         n+kY+SdpYKWzoTmWi88E+3LVs7yI2jNCr/OOPRV8X8RI78rMHTyOwXw7T0eBjSz+LmcC
         fLDAxZU+BIhfkwPgwzSmBeJAQ+1SPPtAEJ09ujbKnccB1fqo9Vksq1mv2x7KI94fnDfV
         i/kbduWYg3u6DeMpJOnfzQ+i57aTGcjbBXfyit2ZW5M39T9lsrPk4T3P2bNz1lfeWm9b
         LP/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IYEmDFBnRgppFBZETYalY0S5C16pEnGQ7UkARdaa2So=;
        fh=LuHxSkxW/IcD9WXxIP6zzsW+/I++OH/6m/1JGLxrS3Y=;
        b=HLFOLsEwx/tjDxa+vBZrM3fnt+oteqj9TF1FEuSddWE0UnpgR9zadZR7XeLcYa1/4F
         vQSIG2E/j/i7/VxZHFOEt4GKhC3KSyKImqf5EiMOW54HE+E8RNMzeJqSO3NuhgeJY5s5
         00LRtCF3jqd/zV8HPmQBETS1ALYB44iC4VPrIb5X3rLF/XAIpnpAwgSWqUu92/oNQYAB
         qDEsXAp94jHDncHJjfY8XzH8R+X481tqvJ+0Jr70PigpqXhv5qejIzylClffpB7soyi3
         cRAQnQEWhAum4sMo971F7Z3EPgjldkqF6aDy1I8jdKCy7Xhwk41jUPoU/DleJcpWWxiu
         NYuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796479076; x=1797083876; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IYEmDFBnRgppFBZETYalY0S5C16pEnGQ7UkARdaa2So=;
        b=RcT8DVoTLLlfpzsHQ2eZWSFzi/aEsPpNkuF7fcd8jWnkmjjLnmFil0IqTL7eQgGID9
         T1EMdJHEDhwIMl20AAXS3PPu+X3rbOniTjTd2kZ34aZErlRYmq2aAp3ei4RUyLMnT7km
         obNIP63z+kNloEv3Gw9Kr3pxnHW4ss6FF2uNF6qxZBQVJ52uAovK9x6VZrUlpr/OGADp
         6tYX1tasa7S/VtsCT7WIcR2/kqlJdh5aFw4CEZihl63FWuFEoBhSmaMRkWpOR0qPKmII
         +2cTWyFIyznXLK+Yc8NUglbKo/249NpAZTbjZdxpLxZA82bnuVxgbEJmdO+dK5GNGTQn
         WGxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479076; x=1797083876;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IYEmDFBnRgppFBZETYalY0S5C16pEnGQ7UkARdaa2So=;
        b=xNx0icFkFQ1PhXsrNKB22njf7SV18WHYZiT5vjPqjZJHf49rSeJEVE1JywBXINCVKK
         i+ku72hZEEYjrWkqYpcbFsf15pEj8pTkbdmkdFoIrx1ZwAfPohDVwvjYIEmbTGaaaUCd
         427m6N8xAA+cuCfedXfcVdjzzAfuCTbYyi5DDvb6ibWixor/KHgTnBKahAH/8K6AYLEg
         1ZsUAjpGBjfeMBoEjbWRjl3XATfVEmyMiwIIBs+eknaUh+TV0iXJJHp6A0bl8v5AJXvm
         aa4lEN1kZN9RWT5LBGCAq9+YCLGefjc6884JuEjj2pIuj1vkqUeoZ+RlizdY43+GyHaB
         X0nA==
X-Forwarded-Encrypted: i=1; AL+hErGSotNFMtpuzyqG026HGLDfIlyBc/buW0y5T7Fm4HGGDNOgX0qeJr82WGiClC4FqYEUxdccPP6tgSijn9I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5s8yXzdwqRgYTvRHP3IwQyCVVQVCyj59ItagqSzqI16+0GGwY
	INQxJ8NV55xYVa8fZKQjnWKY/hxQEMwq/yUJCnKeZk+glE+ZiqshGOacnF5r0S1AbMvNyBtzCog
	a+Hz/CGzBZcjh2hLfkZFydIx4JAbmoW/KN1j/mlrkAPY0E+E=
X-Gm-Gg: AZFdTZegnpHEKB2RVhhGhJSAle0lV+VbbN55o5s0kVTlCbV5LR08DYqS0zkq6Lgq7dI
	6Z+I4Tq0vKf72KSgHRRJF1T+ZNyq0QOB4UzzAu9fSroYcvE8CVG+sE6EOPEFf6mkrPlqrvI8086
	Os5+Udq2nm+3LnnXNAdSHruYfQ1rqgRDXF9KZ0ht1QpKtnfKUPbhnbdj5eOh0dH5Ke3/MAEPlD1
	arrXhxWHX9/FANmXqjCpfYlN7MUd6kzRrwz9JAFZfWK7yJyKPMw1a9BF9JjGBbXu6k2gKg/Arbl
	m8HNfMGIIEDKE1vmTn96IQxgK+ld1INrWk1VqLnuS4+wIJsqMuHhjCelLidFCcAkB9+/QPlhA/i
	O1pOhd0SYBf9COMVypqX2ysGXBkz8wtORmOK33gA=
X-Received: by 2002:a17:907:3ea1:b0:c52:3373:80bb with SMTP id
 a640c23a62f3a-c5261a3b450mr344549366b.6.1796479075281; Sat, 05 Dec 2026
 05:57:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sat, 5 Dec 2026 21:57:18 +0800
X-Gm-Features: Aa3M54oKOe3OOa9lTWdzO9Dd6eXJY85ZwcyCdU0w2RZ895FqhCOFJs9OazL-MeM
Message-ID: <CANypQFYAkHt6ARjeVAEb7pBeAroaHhqVm_1BL6gqQdKV4rAv1Q@mail.gmail.com>
Subject: [Linux Kernel Bug] BUG: spinlock bad magic in ocfs2_permission
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
	Joseph Qi <joseph.qi@linux.alibaba.com>, ocfs2-devel@lists.linux.dev
Cc: Heming Zhao <heming.zhao@suse.com>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a spinlock bad magic crash (due to a leaked
inode on failed mount) in the OCFS2 subsystem, reproducible on the
latest version of Linux (v7.4-rc5, commit fe6ff8d5d675).

It is triggered by mounting a crafted OCFS2 image that fails during
system inode setup, mounting another filesystem (such as HFS+) that
reuses the freed superblock address (requiring CAP_SYS_ADMIN to mount),
and calling openat() on a file with the matching inode number.  Below
is the kernel report:

BUG: spinlock bad magic on CPU#1, repro.out/9443
Oops: general protection fault, probably for non-canonical address
0xdffffc0000000148: 0000 [#1] SMP KASAN NOPTI
KASAN: null-ptr-deref in range [0x0000000000000a40-0x0000000000000a47]
CPU: 1 UID: 0 PID: 9443 Comm: repro.out Not tainted 7.4.0-rc5 #62 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix,
1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:task_pid_nr include/linux/pid.h:298 [inline]
RIP: 0010:spin_dump kernel/locking/spinlock_debug.c:64 [inline]
RIP: 0010:spin_bug+0xda/0x1c0 kernel/locking/spinlock_debug.c:78
Call Trace:
 <TASK>
 debug_spin_lock_before kernel/locking/spinlock_debug.c:86 [inline]
 do_raw_spin_lock+0x1bd/0x260 kernel/locking/spinlock_debug.c:115
 spin_lock include/linux/spinlock.h:347 [inline]
 ocfs2_is_hard_readonly fs/ocfs2/ocfs2.h:681 [inline]
 ocfs2_inode_lock_full_nested+0x120/0x1b40 fs/ocfs2/dlmglue.c:2440
 ocfs2_inode_lock_tracker+0x1be/0x660 fs/ocfs2/dlmglue.c:2685
 ocfs2_permission+0xb7/0x1b0 fs/ocfs2/file.c:1386
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x44e/0x5d0 fs/namei.c:653
 may_open+0x325/0x4c0 fs/namei.c:4275
 do_open fs/namei.c:4849 [inline]
 path_openat+0x14c4/0x1f80 fs/namei.c:5016
 do_file_open+0x203/0x440 fs/namei.c:5045
 do_sys_openat2+0x107/0x1e0 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0x138/0x170 fs/open.c:1460
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The crash triggers because openat() on a mounted HFS+ filesystem looks
up a path and receives a stale OCFS2 inode left in the global VFS inode
cache from an earlier failed OCFS2 mount.  Entering ocfs2_permission()
then reads the HFS+ superblock's s_fs_info as a struct ocfs2_super and
calls spin_lock(&osb->osb_lock) on non-spinlock memory.

That stale inode is leaked during OCFS2 mount in
ocfs2_init_global_system_inodes().  It first loads and hashes the root
directory inode (osb->root_inode) via ocfs2_iget(), and then loads the
system directory inode.  If loading the system directory inode fails,
it jumps to bail without calling ocfs2_release_system_inodes().

Its caller ocfs2_initialize_super() also bypasses
ocfs2_release_system_inodes(), so osb->root_inode is never released with
iput().  Because the mount fails before sb->s_root is set,
generic_shutdown_super() skips busy-inode poisoning, and VFS frees sb
while osb->root_inode remains hashed under (sb, i_ino).

When a subsequent mount (such as HFS+) allocates its struct super_block
at the same slab address and looks up a file with the same inode number
via iget_locked(), VFS matches (sb, i_ino) and returns the leaked OCFS2
inode attached to the new filesystem's superblock.

Subsequent VFS operations on that file invoke OCFS2 inode callbacks
against the new filesystem's s_fs_info structure, causing superblock
type confusion.  In ocfs2_permission(), locking osb->osb_lock hits
invalid spinlock metadata, triggering a spinlock bad magic report and a
kernel oops in spin_bug() when dumping the bogus lock owner pointer.

To fix this issue, we can call ocfs2_release_system_inodes(osb) when
loading the system directory inode fails in
ocfs2_init_global_system_inodes(), matching the error cleanup in the
global system inode loop right below it:

diff --git a/fs/ocfs2/super.c b/fs/ocfs2/super.c
index d2021405d408..1a8ff5d0f560 100644
--- a/fs/ocfs2/super.c
+++ b/fs/ocfs2/super.c
@@ -449,6 +449,7 @@ static int ocfs2_init_global_system_inodes(struct
ocfs2_super *osb)

  new = ocfs2_iget(osb, osb->system_dir_blkno, OCFS2_FI_FLAG_SYSFILE, 0);
  if (IS_ERR(new)) {
+ ocfs2_release_system_inodes(osb);
  status = PTR_ERR(new);
  mlog_errno(status);
  goto bail;

The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/15818V1oiyzLPQp7svkt5_GMJ1y7FO6bU?usp=sharing

Best regards,
Jiaming Zhang
