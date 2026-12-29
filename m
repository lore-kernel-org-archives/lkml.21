Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548892;
	b=F7bvcpgdZkl7teo/mWkCOj1IbqdZ8ZFUsRxfcHsksByBkWsgqvYjpGFzenzdQd1vUQke
	 9BKxYF6hD2nCk+5AQ5q+FcLzFwtYWftyoVVOAKJWjJ23W4DzWBu6IXI1sMi8Mm6LTyEji
	 AMAvDnhkcX7gEL/rLJZ0gvZGU7qqijlU/MIkQ6tlodgfuduqqdP112OVX90mTeKU/86Qv
	 p+EImxkATo5z8ofhQ3qjBDM8dE/VjhQq+iW530NMOiE58W7V2P5ONdT/o1q/CSn/i8Xbg
	 zCzfR1NqN7DgAWa1nDfdnOPmXVsditTZREhuplOeQ9dBQD3VyNSjvq5aGH0VgVS/gGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548892;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=9+wZ3Wy6WM3cMignNSJbR+gPjNnS+be6PnQP/gI1nvA=;
	b=tIDTM1daGhk5qgklnC0zHSWxpJ/xGbmE/n/pWGLJjvEoAVXoJeSimhWTydNEqloVNd55
	 WBT1/SQTfwhwhMKVdNf+nC8+/0qQHiNqkCkiDgLWVFf4UfeR6Vd7g+x4LgMvHrOX5Y1X5
	 sqJHEu8MZ6nogzmCkWUKeqcEZTnuePOvS4bB+OwSR2csRITsNoQK3q5SgnbcRmBYXUuMv
	 2P+7FA40x0H+m0RNf9nVsJrjMV6z3WFCi1q30hzVE5UvRgcoyU5yVx28252iqx8+ZHLtY
	 a9rYA6cVb8b+1P+hmuBq+/l2b/zTVceVQ6PktVAXlares9EwC7yMHL/327fLz2RIedA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8796606A695
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8796606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-580350eb90aso345564b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:54:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548891; x=1799153691;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9+wZ3Wy6WM3cMignNSJbR+gPjNnS+be6PnQP/gI1nvA=;
        b=iyk3tcqnxsghOmqQGTCDgdajh0Soa75DCufrIY5kqVPZqyH6dpznodi7g4NHY9fRa6
         Z6rNBb7eX+oUn9Kyqh4RWlM+fDENmeRn0MHRduvUCYzaJHwXuvIqf5ktrBGU7BI+2JZT
         5wTCN/ilTlcL5LVUl9GeK4VCjdFsUBud87jXbS8WnC1Zjeu+mJxH8o+BbJoGCc6x8Vfn
         0fywJRfu2fWHZqzMlrAWJx9fXO+uu8bDDSuXU2DEb4PW/L5W8BLn1UdfR0h9JaOinbvk
         tsx9abk8950OxczVqyqTLZgDj4nlo+B/tHAizioTFYtFIsZeQOZIjz/BPLkC6vTvl1ai
         oxYw==
X-Forwarded-Encrypted: i=1; AL+hErG2gqktq/ZHL1Hz36hDd6nACGlSrx8he7JjlJC05IqzHoKjBRptko7Vainu1ixVukGpjgY/UG81dsV8LOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP8JnmP1YWWZMNwTqtDfc8k7cfuXoeC4EtCGMIBl/ADoZqnC76
	iGKCKL4DMukZGWeIGOATQ2Ybk5gGF3NY9CcKIciIhwlUfXePm/YF4Ils5xBpbtPFTdwPnhzNrG3
	DiBm00kLDyGEcz5kXX+BvpF/7YVd/Gxt6LgrMlB7oL1BUtvrg9/5kRNbwd5k=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1b0a:b0:586:4b08:18b6 with SMTP id
 5614622812f47-5899c9bfa5cmr21839450b6e.28.1798548890989; Tue, 29 Dec 2026
 04:54:50 -0800 (PST)
Date: Tue, 29 Dec 2026 04:54:50 -0800
In-Reply-To: <691d5900.a70a0220.2ea503.000e.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b33ad9a.c835f8c0.2fdb71.0037.GAE@google.com>
Subject: Re: [syzbot] [jfs?] UBSAN: array-index-out-of-bounds in diAllocBit
From: syzbot <syzbot+015483fc71d1413f40ee@syzkaller.appspotmail.com>
To: aha310510@gmail.com, brauner@kernel.org, cel@kernel.org, 
	dlemoal@kernel.org, jfs-discussion@lists.sourceforge.net, jlayton@kernel.org, 
	linux-kernel@vger.kernel.org, shaggy@kernel.org, 
	syzkaller-bugs@googlegroups.com, vulab@iscas.ac.cn, yun.zhou@windriver.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    ec4bfec84a86 Merge tag 'scsi-misc' of git://git.kernel.org..
git tree:       upstream
console+strace: https://syzkaller.appspot.com/x/log.txt?x=13211a1d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=33b3a35055bbd411
dashboard link: https://syzkaller.appspot.com/bug?extid=015483fc71d1413f40ee
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=17211a1d580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=169e6187580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/a1a6175ccef4/disk-ec4bfec8.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/2e32f1a9411d/vmlinux-ec4bfec8.xz
kernel image: https://storage.googleapis.com/syzbot-assets/6289966dd42c/bzImage-ec4bfec8.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/0d18727df6b9/mount_0.gz
  fsck result: failed (log: https://syzkaller.appspot.com/x/fsck.log?x=1672f039580000)

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+015483fc71d1413f40ee@syzkaller.appspotmail.com

------------[ cut here ]------------
UBSAN: array-index-out-of-bounds in fs/jfs/jfs_imap.c:2105:2
index 8592359 is out of range for type 'struct iagctl[128]'
CPU: 1 UID: 0 PID: 5633 Comm: syz-executor154 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 ubsan_epilogue+0xa/0x30 lib/ubsan.c:233
 __ubsan_handle_out_of_bounds+0xe8/0xf0 lib/ubsan.c:455
 diAllocBit+0xb88/0xd30 fs/jfs/jfs_imap.c:2105
 diAllocIno fs/jfs/jfs_imap.c:1844 [inline]
 diAllocAG+0x13f7/0x1de0 fs/jfs/jfs_imap.c:1676
 diAlloc+0x1de/0x1690 fs/jfs/jfs_imap.c:1590
 ialloc+0xd2/0x910 fs/jfs/jfs_inode.c:59
 jfs_symlink+0x2ff/0xfb0 fs/jfs/namei.c:918
 vfs_symlink+0x18e/0x380 fs/namei.c:5914
 filename_symlinkat+0x1a5/0x430 fs/namei.c:5939
 __do_sys_symlink fs/namei.c:5966 [inline]
 __se_sys_symlink+0x4d/0x2b0 fs/namei.c:5962
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f38dc9c6f39
Code: c0 79 93 eb d5 48 8d 7c 1d 00 eb 99 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffc4b744538 EFLAGS: 00000246 ORIG_RAX: 0000000000000058
RAX: ffffffffffffffda RBX: 0000000000000000 RCX: 00007f38dc9c6f39
RDX: 0000000000000000 RSI: 0000200000009b00 RDI: 00002000000099c0
RBP: 0000000000000000 R08: 0000000000000000 R09: 00007ffc4b744570
R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffc4b744570
R13: 0000000000000002 R14: 431bde82d7b634db R15: 00007f38dca260c7
 </TASK>
---[ end trace ]---
