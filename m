Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703854;
	b=37FQdIuO0f3bxakCchn9q4+4QV7M6UPeyPpC2wuZuA+cKkaOoFTpT5rOC3bWOj+LmSY9
	 m/kWv9qN5nRmrkmqDZ1WWYkLcr2370Gw0ZYGu5kgSuV/ZVC5orIsggyI8U/qC1e4u6vgH
	 vkmtxnuNJGHrzRUcxRxA5hM1DpXGJ95+nDiMfruHyAJ2dhEPN4iGL6TawArD7kHgxiOea
	 wgzPYAMlFDWW797cWBX4mJOCdWbTeKqu6Wh6JmnLNBQIOASQo/10v2kT6O2qw5Ps3F2qo
	 5FqyVgACWGKliakUr5RtmvL3SwM8JvOwaWFwcMZqzLv+PmiIuclxfRM6WYLuMqWaPvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703854;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=rI59By/5Pvj25O+D9UcN/XWs7vEZb5SyHJmQizDGz8E=;
	b=nfQH9Wv/McJFUm12euF+Jg15ahRTonIrNt1FVEyAW4DhyMhTdh0zxB4hiJ5tg8a/kh58
	 YG2E30SOZiaojiRey7IXLuh20LyaDr0sU8FhpqNKGtWUsjzyjW0ivwvZfj62wqcj/UBcH
	 Ix4k46sABHeEOnRfLjaajLB70ee9SQX6HxeKUgglpef3HrShgY/h7+0PPQKoHmk8iUMXE
	 JgAzOEIkbIYAvWzOwEZQwUDy1hGCg+h/NqtI+Y1nb71a+X7mkFQc9Sq268J6In+Q6ZaCs
	 T4w+7ISnT1N5PgbbOkImDgVRNcwtfS/1fWANqgAH92yc9nPVBytPLMkIEQOpPZvrAIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C901606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C901606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5848dfa446eso983888b6e.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:10:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797703853; x=1798308653;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rI59By/5Pvj25O+D9UcN/XWs7vEZb5SyHJmQizDGz8E=;
        b=qOtuS9CBvJSEwFFlR2rbdClp7gZ0eAjC91U0OUqI7VlDo37bPyN6eovrfQL+xBKbmk
         fbkp5yyvxA+ERbkM4nkC3TK/lrs/lw/dL8H98vvpwfGuSga0SWYq0RS/H0hCLoF2Nrww
         3UZYBuGucXsXPVKLM27VqJSQTsAeEFPOjvprPEA4WUbMyCwpRa4YU5cb71CHFuwL/Gts
         hGR5IsIuBdIGfEQ/SppNx7ikpiDrPpXYRFMGWBOHy37z/DIEFwv5HqIfA0WrGul4L+IE
         D7Ocbg3CwW28rmsJO6V4CPPUaJolHu8EjCkDZNdt/ciT5pU35HaUVp6WiS86JLrBaDTU
         JXxw==
X-Forwarded-Encrypted: i=1; AL+hErHqZZdw6NMP0FJQa/JSGfasWvjsmb8I3BQZUrjv7ogEo71cIfXr/VhXFhGF7YUT2OHq9JK/7qCVVhIy44o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH13F+HE27jRqIm/iY23oRg9TQ8jT1Yc4aVWvrjJYsmyj/jrM/3
	mvDCjQTSRvYLb7Ys0k6De7x8F39R3lcOppffIj6evYPCJUoYTfRpPuaTsI+RoPxElV2niOQRpN8
	UrsbkvUYDL6GO6WZMrDTgayk3iqW8vNjjNseHrTZkYrGzKsvKvz9eiGwhvYA=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f5f:b0:573:2541:180e with SMTP id
 5614622812f47-5856b11f109mr1650950b6e.10.1797703853394; Sat, 19 Dec 2026
 10:10:53 -0800 (PST)
Date: Sat, 19 Dec 2026 10:10:53 -0800
In-Reply-To: <6abed2d2.eb639fcc.2b981.0006.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b26c8ad.32eedea3.a494a.0001.GAE@google.com>
Subject: Re: [syzbot] [btrfs?] kernel BUG in btrfs_backref_release_cache (4)
From: syzbot <syzbot+918038c3f9425b05dcd3@syzkaller.appspotmail.com>
To: clm@fb.com, dsterba@suse.com, jbacik@fb.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mason@kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    015013480955 Merge tag 'riscv-for-linus-7.4-rc8' of git://..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=112b6f7d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d4caaca205c5490b
dashboard link: https://syzkaller.appspot.com/bug?extid=918038c3f9425b05dcd3
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=146f1f6d580000

The issue was bisected by AI to:

commit 75bfb9aff45e44625260f52a5fd581b92ace3e62
Author: Josef Bacik <jbacik@fb.com>
Date:   Fri Sep 19 14:40:00 2014 +0000

    Btrfs: cleanup error handling in build_backref_tree

reasoning:      https://syzkaller.appspot.com/ai_job?id=1b6d6f8e-0fda-4d0e-9c43-2c0cea9c1d49

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+918038c3f9425b05dcd3@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 75bfb9aff45e ("Btrfs: cleanup error handling in build_backref_tree")

BTRFS info (device loop0): relocating block group 2097152 flags metadata
assertion failed: !cache->nr_nodes, in fs/btrfs/backref.c:3163 (cache->nr_nodes=2)
------------[ cut here ]------------
kernel BUG at fs/btrfs/backref.c:3163!
Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
CPU: 0 UID: 0 PID: 5652 Comm: syz-executor130 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:btrfs_backref_release_cache+0x1fe/0x230 fs/btrfs/backref.c:3163
Code: 0f 0b e8 f5 e5 80 fd 48 c7 c7 c0 9e 7c 8c 48 c7 c6 20 9f 7c 8c 48 c7 c2 20 96 7c 8c b9 5b 0c 00 00 41 89 e8 e8 e3 3f df fc 90 <0f> 0b e8 cb e5 80 fd 48 c7 c7 60 9f 7c 8c 48 c7 c6 c0 9f 7c 8c 48
RSP: 0018:ffffc900021cf7e8 EFLAGS: 00010246
RAX: 0000000000000052 RBX: ffff88801463e020 RCX: 47336f48c68cf700
RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
RBP: 0000000000000002 R08: ffffc900021cf567 R09: 1ffff92000439eac
R10: dffffc0000000000 R11: fffff52000439ead R12: dffffc0000000000
R13: 1ffff110028c7c04 R14: ffff88801463e0f0 R15: ffff888049ee13a8
FS:  00005555863e6400(0000) GS:ffff88808abd8000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000055733b93707c CR3: 000000004d00f000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 relocate_block_group+0xb6a/0xea0 fs/btrfs/relocation.c:3753
 do_nonremap_reloc+0xa7/0x560 fs/btrfs/relocation.c:5390
 btrfs_relocate_block_group+0x6dd/0xaf0 fs/btrfs/relocation.c:5557
 btrfs_relocate_chunk+0x114/0x820 fs/btrfs/volumes.c:3771
 __btrfs_balance+0x1b5f/0x29d0 fs/btrfs/volumes.c:4710
 btrfs_balance+0xaa6/0x1180 fs/btrfs/volumes.c:5097
 btrfs_ioctl_balance+0x3da/0x640 fs/btrfs/ioctl.c:3521
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:584
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f6b54990d7b
Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
RSP: 002b:00007ffcef21d6c0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007f6b549ede08 RCX: 00007f6b54990d7b
RDX: 00007ffcef21dd30 RSI: 00000000c4009420 RDI: 0000000000000004
RBP: 0000000000000004 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffcef21dd30
R13: 00007f6b549ede17 R14: 00000f9b00000000 R15: 00007f6b4ca08008
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:btrfs_backref_release_cache+0x1fe/0x230 fs/btrfs/backref.c:3163
Code: 0f 0b e8 f5 e5 80 fd 48 c7 c7 c0 9e 7c 8c 48 c7 c6 20 9f 7c 8c 48 c7 c2 20 96 7c 8c b9 5b 0c 00 00 41 89 e8 e8 e3 3f df fc 90 <0f> 0b e8 cb e5 80 fd 48 c7 c7 60 9f 7c 8c 48 c7 c6 c0 9f 7c 8c 48
RSP: 0018:ffffc900021cf7e8 EFLAGS: 00010246
RAX: 0000000000000052 RBX: ffff88801463e020 RCX: 47336f48c68cf700
RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
RBP: 0000000000000002 R08: ffffc900021cf567 R09: 1ffff92000439eac
R10: dffffc0000000000 R11: fffff52000439ead R12: dffffc0000000000
R13: 1ffff110028c7c04 R14: ffff88801463e0f0 R15: ffff888049ee13a8
FS:  00005555863e6400(0000) GS:ffff88808abd8000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000557355e5f5f8 CR3: 000000004d00f000 CR4: 0000000000352ef0
