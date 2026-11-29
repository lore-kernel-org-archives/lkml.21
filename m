Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994267;
	b=IjmBHQVuT/FFDT3+UA9S6bRMi11bnWb9XFQBl3fHrYV08VXdJMLtIFejaC11aFmdxjCB
	 P5fUfRj0LJENOPvrPgIBdW4yjTXF0nBz5GkK7WT+pCrNeV3GxM5sMnXGtiFk9OfA3phdc
	 Rr8YddhO6MRsTv7zSG/8ops17Jn/T/o2S4wftraKLbXeHKWz/I1Z4jTRUcj5/b3IlXpHh
	 x5SdjC4a7ox0/Rl8sFV2hBQGVYaYyCdm5VeHYcddSl7oaaTQP+UjUosf8gEwa3/Y6Ordu
	 E/09kAiK/lSDm3/EF7FMvIOftYF0MBR33VZsOIr8E0hnWxtJEwcJQ7qJZcU1witYDCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994267;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=o/IT1ZT32Pa1PUjSRWcOvyLhsAYwTxyLN15fH5gMLQk=;
	b=jIpZqBQIDX0A1G9+fCOnaayqFh1vgMiaQWcSPWoEajvFzQaFo0hkqJnRaCWHhuP3ygGs
	 idIoOCm3HdzUPVBcmnMPAGO7zXq1SCwWqp6/Pl5GRg9b0vmfhUKxZF4kGe55wPCzvulow
	 TVV4KKpb8+KztB32xc3USVjK0NXmLXRwUU0+OAJHzpHl3kKhVbePrDQwRcHF5j6t+/kht
	 0o8VYFNPTJs3+U8RixT72OwY6BApU++F0WuBGuaLiMjgSKF6d3jtZRIqwU5pr0cbEIUWW
	 wH7/4YZg4NZDlYWd6a4zuRkZWrFtQn2vc9YVxNtJeoVBSA6edvpOj4Hg2bzUdQ0cjZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AA4606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09AA4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8634b4bb1f7so3716012a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:17:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994266; x=1796599066;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/IT1ZT32Pa1PUjSRWcOvyLhsAYwTxyLN15fH5gMLQk=;
        b=1+/q1WFWeu+/TBTdJbj0DTg1FlG24moSdszMeXuj6FBLsxPHc2CrdV5ULGbcf4c2zL
         KVslUv3OlOlbqxkuxNCTJA3R09dV/Co1u4BShJfJGfUMK9RiKXFH3ISY8bpK2sh8NHVR
         Da1b89gSJddasurSnmDkDKn/xrd/oXDLlvDgqd4PdEXh+UccLiIHQhwdH6FSRGE7A08A
         t9Hy8RNa6bxTuE+r4kL0LPB/XAoT7XbEOlsbwM42mKpqtim33AzwaZJOGfKG+DGGV8FD
         DqiRAu7IH8S8K3ofBRqWnHoVYYrFkPGrthpSHFRZ7qChBUmFy8GGWwhnODc8L4ecwevb
         c6FA==
X-Forwarded-Encrypted: i=1; AL+hErHOOSMo/JIfK9Edda9NYyHH7JVFIUTZ4A7b049x+DjEWzv4VfvbRnV61O82NOQUEaCbZZyVg24I1ymEe5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5g6C2WGGHrHsl5kTmYchWuazNu392ih+VFDNDbfyMD/wEmK2M
	50j9rixs7ugUg6Qa4tkn9X8DH/OhuW7mRk3jW0oCXuRbNJ9pM66NGAwzlJ2HqCkLvj7MrLG92mM
	YjmCskw7a/ijunzsK9stEQ87bjc8pG1dDUrmtU1dsu1A/I5aiucqQZxbswLw=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:50ab:b0:4fa:8d48:3a6a with SMTP id
 5614622812f47-57a0a21202dmr33271579b6e.18.1795994266049; Sun, 29 Nov 2026
 15:17:46 -0800 (PST)
Date: Sun, 29 Nov 2026 15:17:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0cb29a.c4dd33ab.25911d.002b.GAE@google.com>
Subject: [syzbot] [rds?] memory leak in rds_sendmsg
From: syzbot <syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com>
To: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	horms@kernel.org, kuba@kernel.org, linux-kernel@vger.kernel.org, 
	linux-rdma@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	rds-devel@oss.oracle.com, santosh.shilimkar@oracle.com, 
	sowmini.varadhan@oracle.com, syzkaller-bugs@googlegroups.com, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    7cd8495c0f16 Merge tag 'io_uring-7.4-20261127' of git://gi..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=130406bd580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=8025cb9d600652c3
dashboard link: https://syzkaller.appspot.com/bug?extid=b3f058b8e3b0d80d5bfb
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=162bc1d9580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=170406bd580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/65e3c2f2accb/disk-7cd8495c.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/bab7aacdf4c7/vmlinux-7cd8495c.xz
kernel image: https://storage.googleapis.com/syzbot-assets/267cdac798e7/bzImage-7cd8495c.xz

The issue was bisected by AI to:

commit 401910db4cd425899832a093539222b6174f92a2
Author: Sowmini Varadhan <sowmini.varadhan@oracle.com>
Date:   Tue Feb 27 17:52:43 2018 +0000

    rds: deliver zerocopy completion notification with data

reasoning:      https://syzkaller.appspot.com/ai_job?id=3aeb77a2-ddcd-480e-94a3-97a0c28d61ad

AI-generated root cause summary:
A struct rds_msg_zcopy_info object allocated in rds_message_zcopy_from_user()
can be leaked when an RDS socket is closed before all of its queued zerocopy
rds_message objects have been freed. rds_release() purges rs->rs_zcookie_queue
after rds_send_drop_to(), which removes messages from the socket and connection
queues but does not clear rm->m_rs or wait for transport references such as
cp->cp_xmit_rm to be dropped. When the last reference to the rds_message is
later released, rds_message_purge() unconditionally calls
rds_rm_zerocopy_callback(), inserting the rds_msg_zcopy_info into
rs->rs_zcookie_queue before calling sock_put() to drop the final socket
reference. Because rds_sock_destruct() does not purge rs->rs_zcookie_queue, the
socket is freed while the zcopy notification object remains linked in the
now-freed queue.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=b3f058b8e3b0d80d5bfb

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+b3f058b8e3b0d80d5bfb@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 401910db4cd4 ("rds: deliver zerocopy completion notification with data")

BUG: memory leak
unreferenced object 0xffff88812a3e1880 (size 64):
  comm "syz.5.22", pid 5979, jiffies 4294947590
  hex dump (first 32 bytes):
    d8 2c fa 09 81 88 ff ff d8 2c fa 09 81 88 ff ff  .,.......,......
    01 00 00 00 42 00 00 00 00 00 00 00 00 00 00 00  ....B...........
  backtrace (crc cc362ab):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4733 [inline]
    slab_alloc_node mm/slub.c:5033 [inline]
    __kmalloc_cache_noprof+0x35f/0x3f0 mm/slub.c:5676
    _kmalloc_noprof include/linux/slab.h:991 [inline]
    _kzalloc_noprof include/linux/slab.h:1312 [inline]
    rds_message_zcopy_from_user net/rds/message.c:456 [inline]
    rds_message_copy_from_user+0x219/0x4d0 net/rds/message.c:513
    rds_sendmsg+0x1486/0x1d00 net/rds/send.c:1338
    sock_sendmsg_nosec net/socket.c:800 [inline]
    __sock_sendmsg net/socket.c:818 [inline]
    ____sys_sendmsg+0x54a/0x580 net/socket.c:2713
    ___sys_sendmsg+0x12c/0x160 net/socket.c:2770
    __sys_sendmsg+0xcd/0x140 net/socket.c:2802
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff8881274f96c0 (size 64):
  comm "syz.2.19", pid 6180, jiffies 4294947912
  hex dump (first 32 bytes):
    d8 1a 5b 03 81 88 ff ff d8 1a 5b 03 81 88 ff ff  ..[.......[.....
    01 00 00 00 42 00 00 00 00 00 00 00 00 00 00 00  ....B...........
  backtrace (crc fce564):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4733 [inline]
    slab_alloc_node mm/slub.c:5033 [inline]
    __kmalloc_cache_noprof+0x35f/0x3f0 mm/slub.c:5676
    _kmalloc_noprof include/linux/slab.h:991 [inline]
    _kzalloc_noprof include/linux/slab.h:1312 [inline]
    rds_message_zcopy_from_user net/rds/message.c:456 [inline]
    rds_message_copy_from_user+0x219/0x4d0 net/rds/message.c:513
    rds_sendmsg+0x1486/0x1d00 net/rds/send.c:1338
    sock_sendmsg_nosec net/socket.c:800 [inline]
    __sock_sendmsg net/socket.c:818 [inline]
    ____sys_sendmsg+0x54a/0x580 net/socket.c:2713
    ___sys_sendmsg+0x12c/0x160 net/socket.c:2770
    __sys_sendmsg+0xcd/0x140 net/socket.c:2802
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

connection error: failed to recv *flatrpc.ExecutorMessageRawT: EOF


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
