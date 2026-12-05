Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483683;
	b=NxUNF6v1oTHMKNK/xDAXIdKl6scsPMn/7KDtY8aPBD/RrjKmEgLFZB5QG/SJudxZbu9T
	 ajzieflO5mBSNGsO3CSa8BF6gGMOxwIzqe+KaNRj1j2YFc3o34TIXPUyUtCrHPlLcQZIt
	 UEXsQObPHyin0NdBrvEqI7t2r9PkLZgi3Gw1kaRVlwFn9P2UyL16s1hMWYAmA/00aMIuL
	 h4F8eHgtYiXmw/skhHljC1pLtPx3gFfM4QMiDMyPt1flThqve6xkLjXq6ZooEz9bghLUS
	 3a1vvd43EGwjxnFT0bvf1hTr8+DByjecQczKcNW2ulVLscJeij7zqZFiS2+RiKfhU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483683;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=ItjcHHtJH/lCgJEyArOOzZ4ErZ5TBUdAihP5z2YV9j4=;
	b=4MHDGuhWHQzsMhw54QAOX7VkwN9YdG2Y/CEJ9WfDwcJVZJ33hGiKmSMquQ2cSsQfBq4J
	 yl8RX6ngkqiJ6hSDELXBnJoXdDA1UT6MuU97irilKcjCFBK+AITJNp2Mxy5S1HB6aLIIM
	 ctnTWShGmsLJeQbdvmyRlmcYQF1/9a6YfEnbt2t+0mH6zr4OHjXIV5WPqXQk3qotGljC9
	 OiWLRtZFFNwBOx5i+PdyKT7D5Sv1JTSZr71aS2tfVKHQz75Ndwh3SW/J6P7Y3ShhMe0O5
	 eGqEKyYabb8eKJRAyY1uPgHV7Kqa0GLxOj/3BWcEtaUM7taTWC1TDefhM9aqziL5p0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21CD606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A21CD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad1fd4f2eso1651987eaf.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 07:14:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483681; x=1797088481;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ItjcHHtJH/lCgJEyArOOzZ4ErZ5TBUdAihP5z2YV9j4=;
        b=jphXHVOYE6DYoFrpXi190BXUJhSn3ByqxTMfw+blzeFosWnXjB2V1bFoQLsCuVzQVB
         AcKIs/E7CVMpfPJjOPOJSpY0nAegAAclCv1fmOuSDmxEPDt1nEP9cC3cJQqrGepfK6N4
         SAJjc0lcJCKAmWWL0YOLgjYhJGhedLOqHpiJVEnnxiAaqL82Mb1Bu88NETTUQSQ2n8fB
         mip67dPlYr2m3TnZTWqcltdtRr2iHwlqsVO7XfIJFMzpUfjGQnXyIvv/qf3uxXLaqPor
         Ncw5ijQ7ge+alf4R27FLOZ+pdZOF/pogKfQK81yWgyv0NVrzxeuUcTMpirSNFBqJVent
         qO0g==
X-Forwarded-Encrypted: i=1; AL+hErF5fiG4WGXGW+8YY24SEkqAo2GUKN7+XGef+32c9Ad2r4FO6oNZPFjVtXIDa7iuT1ngT/6MZ+7UQcGU8DE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NxaQ9a2c15OOdPzPeG/hiITpje5DBtMyl7uXwyzPWFm3aJ0lT
	iRZye0xVGNCUD0zVqASSLfKG+oHUtSF+UnT9Da/78EzTRmP+JfM8xoYet9byHLLzTBQT6lrnzHp
	Uh3F8iwZJ3gs8MuHTuxdAIzCMYCiFZg8Ue4L5BjfCDKsIo4MCmlojrTnrLQM=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:c60a:10b0:71a:f0dc:ec6 with SMTP id
 006d021491bc7-71bf21b0267mr3372155eaf.58.1796483681643; Sat, 05 Dec 2026
 07:14:41 -0800 (PST)
Date: Sat, 05 Dec 2026 07:14:41 -0800
In-Reply-To: <6b1115f2.8744ccba.1c9cf9.00b9.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b142a61.7375a9b9.1d867b.10fd.GAE@google.com>
Subject: Re: [syzbot] [jffs2?] kernel BUG in jffs2_do_read_inode
From: syzbot <syzbot+40179a6b1f86287d2848@syzkaller.appspotmail.com>
To: 847807867@qq.com, dwmw2@infradead.org, linux-kernel@vger.kernel.org, 
	linux-mtd@lists.infradead.org, miquel.raynal@bootlin.com, richard@nod.at, 
	sashiko-bot@kernel.org, syzkaller-bugs@googlegroups.com, tglx@linutronix.de, 
	vigneshr@ti.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    28a23309c8e4 Merge tag 'for-7.4-rc5-tag' of git://git.kern..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=179f2fbd580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=fc1834b4a2e3ba54
dashboard link: https://syzkaller.appspot.com/bug?extid=40179a6b1f86287d2848
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=16cb5e6d580000

The issue was bisected by AI to:

commit 67e345d17ff8c2085a54c293001ae548f7be7b21
Author: David Woodhouse <dwmw2@infradead.org>
Date:   Sun Feb 27 23:01:36 2005 +0000

    [JFFS2] Prevent ino cache removal for inodes in use

reasoning:      https://syzkaller.appspot.com/ai_job?id=04b4d0fa-a2b6-4d59-9054-c08c1045284f

AI-generated root cause summary:
`jffs2_do_read_inode()` in `fs/jffs2/readinode.c` does not handle
`INO_STATE_CLEARING` (state 6) in its `switch (f->inocache->state)` statement
and falls into `default: BUG();` at line 1365. When `iget_failed()` runs on a
JFFS2 inode (e.g., after a failed `jffs2_iget()` or failed creation in
`jffs2_create()`/`jffs2_mkdir()`/`jffs2_symlink()`/`jffs2_mknod()`),
`make_bad_inode()` unhashes the VFS inode before `iput()` invokes
`jffs2_evict_inode()` -> `jffs2_do_clear_inode()`, bypassing VFS
`__wait_on_freeing_inode()` serialization. A concurrent
`jffs2_garbage_collect_pass()` (which also omits `INO_STATE_CLEARING` from its
`switch (ic->state)` at `fs/jffs2/gc.c:365`) can then call
`jffs2_gc_fetch_inode()` -> `jffs2_iget()` -> `jffs2_do_read_inode()` while the
`inocache` is in `INO_STATE_CLEARING`, triggering the `BUG()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=40179a6b1f86287d2848

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+40179a6b1f86287d2848@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 67e345d17ff8 ("[JFFS2] Prevent ino cache removal for inodes in use")

jffs2: error: (6057) jffs2_do_read_inode: requested to read a nonexistent ino 2
jffs2: error: (6057) jffs2_do_read_inode: Eep. Trying to read_inode #2 when it's already in state 5!
jffs2: error: (6057) jffs2_do_read_inode: requested to read a nonexistent ino 2
------------[ cut here ]------------
kernel BUG at fs/jffs2/readinode.c:1365!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 1 UID: 0 PID: 6057 Comm: syz-executor269 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
RIP: 0010:jffs2_do_read_inode+0x699/0x6a0 fs/jffs2/readinode.c:1365
Code: f5 fe e9 ab fe ff ff 89 d9 80 e1 07 80 c1 03 38 c1 0f 8c fd fe ff ff 48 89 df e8 b2 72 f5 fe e9 f0 fe ff ff e8 78 65 81 fe 90 <0f> 0b 0f 1f 44 00 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90
RSP: 0018:ffffc900047f78a0 EFLAGS: 00010293
RAX: ffffffff8346b128 RBX: 1ffff110056609d2 RCX: ffff88802a960000
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffffc900047f79d0 R08: ffff88802a960000 R09: 0000000000000006
R10: 0000000000000100 R11: 0000000000000005 R12: 0000000000000006
R13: 1ffff920008fef20 R14: dffffc0000000000 R15: ffff88802b304e92
FS:  00007fd47b96b6c0(0000) GS:ffff8881247f6000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f13ba2a8fa4 CR3: 00000000453c8000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 jffs2_iget+0x228/0xcc0 fs/jffs2/fs.c:277
 generic_fh_to_dentry+0x9f/0xf0 fs/libfs.c:1472
 exportfs_decode_fh_raw+0x1c8/0x770 fs/exportfs/expfs.c:460
 do_handle_to_path+0xa4/0x1a0 fs/fhandle.c:274
 handle_to_path fs/fhandle.c:423 [inline]
 do_handle_open+0x6dd/0xb10 fs/fhandle.c:447
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fd4811be109
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d0 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fd47b96b188 EFLAGS: 00000246 ORIG_RAX: 0000000000000130
RAX: ffffffffffffffda RBX: 00007fd47b96b190 RCX: 00007fd4811be109
RDX: 0000000000000000 RSI: 00007fd47b96b190 RDI: 0000000000000003
RBP: 0000000000000021 R08: 0000000100000008 R09: 0000000100000008
R10: 0000000100000008 R11: 0000000000000246 R12: ffffffffffffffd0
R13: 0000000000000016 R14: 00007ffdaca98780 R15: 00007ffdaca98868
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:jffs2_do_read_inode+0x699/0x6a0 fs/jffs2/readinode.c:1365
Code: f5 fe e9 ab fe ff ff 89 d9 80 e1 07 80 c1 03 38 c1 0f 8c fd fe ff ff 48 89 df e8 b2 72 f5 fe e9 f0 fe ff ff e8 78 65 81 fe 90 <0f> 0b 0f 1f 44 00 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90
RSP: 0018:ffffc900047f78a0 EFLAGS: 00010293
RAX: ffffffff8346b128 RBX: 1ffff110056609d2 RCX: ffff88802a960000
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffffc900047f79d0 R08: ffff88802a960000 R09: 0000000000000006
R10: 0000000000000100 R11: 0000000000000005 R12: 0000000000000006
R13: 1ffff920008fef20 R14: dffffc0000000000 R15: ffff88802b304e92
FS:  00007fd47b96b6c0(0000) GS:ffff8881247f6000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fff71b98000 CR3: 00000000453c8000 CR4: 00000000003526f0
