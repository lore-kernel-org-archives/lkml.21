Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492753;
	b=JTIOthTDpng6yOEO+xMG215yAw5UTE6D2lhl6o+S/wBAu8GvcGrqdq64ktjziiO4Q/vM
	 VwYgKy9toYDQ3UdAbh0gwm5J//k99DlRlzEmhI961YRu7Q2VJg22iQC5yQ+Prt2XDCC8t
	 nrKR0qmgM1BLVcPZtAD4J3TodH/20XrccczxNb0jrpMOJxhMpSV3i43rr/48vSfz22Lm5
	 MnfJnLeZjdQgOHFb3LVbbfq2Hf/tZ0RmiN1a4Ait9MrwICDvTL/bufLRBbOUMvxvfoxNh
	 XgtUgalFew+SaQuU97ZKc3RiI0g2nDxlh6UcjP/ug1SEjxWQeE/saG8pHc1t51hpzAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492753;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=EeWHOC3D2p9BjBHkMWj8/4XqaCxtZkZNcqmU0xHt1MY=;
	b=AGO5sDyxwtqiSYeR4Ig/vy5IOeyIX7YSNaj464lIi7zIrPtrKpvonqxFgBzN/SobRUsN
	 jMZsM7/tH1NY6LCMLO0UpjARlmFk/Nl/l7jlRW9zs6cW3pj9bmEJfD77B0nUIjci7glFb
	 GxMQhWRjwVs8aRL6yOlTY4DrJOukHSH8v/R0XaDFAvpsAFAr0MSmof3bEvG0lkdk0SLqR
	 nOjDN7EwVM6XhXeGpz9bDdPk+Ix/ErvqnXuWdRAur0E2NNNsKL8WnXdqUCecdX5WfAihS
	 evKuGkNCbP8VyhsTuDMyzzBe99JDoZFxQGlZn13gQusUjRQ4e3g0eaEC6LWU5Q19ArA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F19606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F19606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-568042aaf90so52568b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:32:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492752; x=1798097552;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeWHOC3D2p9BjBHkMWj8/4XqaCxtZkZNcqmU0xHt1MY=;
        b=KfDSymW1pcuEZvvXd0fUo8ARVwWVv8IYLdbny58tCrKsZ57NcjchTFyYcZrupy+V9Y
         6GX/SUyEE0OLmVamglhBYQQxwzVw2Y8rMZZwjWk46DtpLR9LNOUEsk/Wo8huzcXVCmBl
         8wUwbe3dEZpTwK27I8avOLE7qK9/7kdXpedIQLsASkZL1hGAIdEibnNPSIXt4coQjQ+N
         dJYxojVuAZbzlqXzdJDIiyXRGiydR3Gq6AReAosDaSrbtcJdCoTIGAqxOQBSNZxLwK88
         pR3b5f48VmPKqnCiUmHIAYgQETNZX0nGEDQwauOZmd9njgL4xuoJo+GVv0TAZckocbzc
         wgmw==
X-Forwarded-Encrypted: i=1; AL+hErHGOKc7oa1a1bQuMyGZ//tNGgkpYM30g0yIRlMmFU4HKKU/c3de7LEaZcl/I8dAB4kRZHt/Ss/q/rx3MmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE57arFXrE7uonWEuUq3ai1aR7obfDnvqlaLGZatTLjso7p2OsV
	2pZtv6nGD/4kq3HcpGeK3GYuJIZssAysMZPEo/MyXmWXrrn0hz4i3BqwCN14mmbVIY8OSt8cHPi
	dqIBv3CZh3c5hS7DpHusx6fNH8UcdyhZ8CP57pT5GBnJ/OyxtbrLuuqFwp5o=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fcb:b0:53c:5052:ea07 with SMTP id
 5614622812f47-5826f2a5739mr653293b6e.5.1797492752330; Wed, 16 Dec 2026
 23:32:32 -0800 (PST)
Date: Wed, 16 Dec 2026 23:32:32 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b239010.24c498d1.e8363.0003.GAE@google.com>
Subject: [syzbot] [fs?] upstream test error: kernel panic: VFS: Unable to
 mount root fs on unknown-block(NUM,NUM)
From: syzbot <syzbot+3d03951176fbb06f221b@syzkaller.appspotmail.com>
To: brauner@kernel.org, jack@suse.cz, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	viro@zeniv.linux.org.uk
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    09a36f3815fa Merge tag 'for-7.4-rc6-tag' of git://git.kern..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=15c0f97d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=241ed059340ca5cc
dashboard link: https://syzkaller.appspot.com/bug?extid=3d03951176fbb06f221b
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/b481e7d8e7f7/disk-09a36f38.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/52d309c67465/vmlinux-09a36f38.xz
kernel image: https://storage.googleapis.com/syzbot-assets/74b910d16ceb/bzImage-09a36f38.xz

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+3d03951176fbb06f221b@syzkaller.appspotmail.com

md: ... autorun DONE.
kworker/u4:0 (66) used greatest stack depth: 14552 bytes left
/dev/root: Can't open blockdev
VFS: Cannot open root device "PARTUUID=00000000-01" or unknown-block(0,0): error -6
Please append a correct "root=" boot option; here are the available partitions:
Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0)
CPU: 0 PID: 1 Comm: swapper/0 Not tainted 6.1.24 #1
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/26/2026
Call Trace:
 <TASK>
 arch_irqs_disabled_flags arch/x86/include/asm/irqflags.h:146 [inline]
 dump_stack_lvl+0x3a/0x50 lib/dump_stack.c:118
 dump_stack+0x10/0x16 lib/dump_stack.c:129
 kmsg_dump include/linux/kmsg_dump.h:123 [inline]
 panic+0x10d/0x298 kernel/panic.c:1066
 mount_block_root+0x171/0x20c init/do_mounts.c:429
 mount_root+0x1f9/0x220 init/do_mounts.c:340
 prepare_namespace+0x13a/0x16f init/do_mounts.c:433
 kernel_init_freeable+0x208/0x21e init/main.c:1726
 kernel_init+0x15/0x120 init/main.c:1633
 ret_from_fork+0x22/0x30 arch/x86/kernel/process.c:153
 </TASK>
Kernel Offset: 0x23400000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
---[ end Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0) ]---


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
