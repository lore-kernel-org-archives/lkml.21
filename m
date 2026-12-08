Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728368;
	b=lQ0bikkinjFNKfFCwSgvb/FUv0rUcMkk/15Ytat761pNHgiEXX5MKa/Wh3tNzJccxCDq
	 t8oLYA+wQtfoV/aZP4sOqNtq+F9QfieOlwdPQm9fffzwTkY9FfxEbq4eskityEZy9CV9Y
	 n5J3oDcOS0CIvGKQP6uHLj2ej8VZIlND5r4G/eiwcjBXHlBT3PmZx3sJZgpnHGYd+9k3d
	 W8xWrHSXRxrIxjpE2PKR9TjGe8RJRJZ2K9ijL2FnvWwPrALqtrIXcIWPA9c7oY3RP141/
	 jtc4r+151W0Naro0/PPeHL4BGOsKsz+XDV6qZS5iOhFmCw0pKI8HuSxUdvSHE7OCEuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728368;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=uQXxx67mfMuHwWq3bu015R6Ml+iO0uLpVR2U4sh82Io=;
	b=nWb2fJ9MZMhXg0D3KUCxAVgXWNpN6rRjhPOkD5pOVZrFasXPiTaPeHAAdIerBzdVuMWC
	 /xjEyoVueE+CfG7Ze66FA7D4PVOQxDYi2rm++7jWgw9BAkhrwd1cb9i+4mLOpCg6b2v22
	 85dI17GssrNcw9sierSZo0eLd3h9nSdXRrq3CNmuloSGzr/Mu6V8AfkW7uwmqXgPuKNTH
	 T5ILjBuT4rY24aX3EAkhc/QOYCw3bBDJQkXi/WEKQzHdpHHwViVX8MrvRs+GhtN2X6F05
	 kUOyEVki35sLjz3jL9qAFYfQhBhgIH7T+/F9i9uoSzE3cpAtf5LKx44fduqpcn2pydw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F87B606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F87B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-4f61e12e8e0so534476b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:12:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728366; x=1797333166;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQXxx67mfMuHwWq3bu015R6Ml+iO0uLpVR2U4sh82Io=;
        b=grZpiBjqCoIrCBr2iJbmCeF+JYF3bWegs5QxbUqpAtClA/0Pn79OSM8bnSGzbfUgOc
         rtrpPBkRUL3fQvvU2ccLTdwsrnGt8rwWlNllVfmilh+MV/nxBY7h2a2x30se7yRgNVe6
         2429ccPPQzg/Di7+uEgBihIDGH2WzMSju+6WiHkz5QSmwIbZCwgKMkISFCXfz9s1G8Ge
         zs1OPAXTp0z8pDjQ2bxCz/2nDBMQlwjlUDSjh6LSlzH+5blloGj7/tLin1QABCF/FOhe
         9OBct8YH2LG+fu+06oQ6pA9oe70n3czbF8NqgKUMn7PIV4iEr0hGAVqb5Wyk5TMJcnJb
         N84g==
X-Forwarded-Encrypted: i=1; AL+hErEDquu0fsHFCChh0zp4VS8EjsxV01QvtSMShojCKv2/Uuo7Wmy+H10NYOmqim2N6i0xfAHMSZJsX8IVZEU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MgCurnqqLQXdCgjqb8ZbjsJjwS5Qmy1bWdF4eW9LQUM9//4RA
	icFaYXBjNLRW1D2s8UXWBpy6Y/c+20yoNpMXJ1//m2YDXvsDntjsNm8tF11BkaNUXtqQP7xLO2J
	TlrRr/Y9V8K7IzAX2ZVdF/HbGZlrI9JnGrQ6wZD8OuG+66I7bVlv3H4GJ1qA=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c123:b0:57e:6453:87cc with SMTP id
 5614622812f47-57f2085262emr11540182b6e.66.1796728366550; Tue, 08 Dec 2026
 03:12:46 -0800 (PST)
Date: Tue, 08 Dec 2026 03:12:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b17e62e.5bcce40b.3b9993.00a0.GAE@google.com>
Subject: [syzbot] [rdma?] KCSAN: data-race in rxe_receiver / skb_queue_tail
From: syzbot <syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com>
To: jgg@ziepe.ca, leon@kernel.org, linux-kernel@vger.kernel.org, 
	linux-rdma@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	zyjzyj2000@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    292ac9b693fa Linux 7.4-rc6
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
console output: https://syzkaller.appspot.com/x/log.txt?x=10feeeb5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=12de098a40e11adc
dashboard link: https://syzkaller.appspot.com/bug?extid=96410bbea3c2f06f292f
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/224d4d358d89/disk-292ac9b6.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/1b65894092ca/vmlinux-292ac9b6.xz
kernel image: https://storage.googleapis.com/syzbot-assets/2c6ae1cd5642/bzImage-292ac9b6.xz

AI-generated root cause summary:
In the Soft-RoCE (rxe) driver, `rxe_resp_queue_pkt()` enqueues request packets
onto `qp->req_pkts` via `skb_queue_tail()` while holding `qp->req_pkts.lock`,
whereas `rxe_receiver()` concurrently calls `get_req()` ->
`skb_peek(&qp->req_pkts)` without holding `qp->req_pkts.lock` or using
`READ_ONCE()`. Because `skb_peek()` is an unlocked helper that performs an
unmarked read of `list_->next` and `skb_queue_tail()` does not publish `newsk`
with a preceding release barrier, the concurrent append and peek cause a data
race on `qp->req_pkts.next` and lack memory-ordering synchronization for the
queued `sk_buff` and its `rxe_pkt_info` control buffer.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=96410bbea3c2f06f292f

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com

==================================================================
BUG: KCSAN: data-race in rxe_receiver / skb_queue_tail

write (marked) to 0xffff88810cc353b8 of 8 bytes by task 578 on cpu 0:
 __skb_insert include/linux/skbuff.h:2325 [inline]
 __skb_queue_before include/linux/skbuff.h:2431 [inline]
 __skb_queue_tail include/linux/skbuff.h:2464 [inline]
 skb_queue_tail+0x67/0xb0 net/core/skbuff.c:4197
 rxe_resp_queue_pkt+0x21/0x40 drivers/infiniband/sw/rxe/rxe_resp.c:53
 rxe_rcv_pkt drivers/infiniband/sw/rxe/rxe_recv.c:185 [inline]
 rxe_rcv+0xa53/0xbf0 drivers/infiniband/sw/rxe/rxe_recv.c:370
 rxe_loopback drivers/infiniband/sw/rxe/rxe_net.c:528 [inline]
 rxe_xmit_packet+0x55e/0x6e0 drivers/infiniband/sw/rxe/rxe_net.c:554
 rxe_requester+0x19ea/0x2050 drivers/infiniband/sw/rxe/rxe_req.c:830
 rxe_sender+0x16/0x50 drivers/infiniband/sw/rxe/rxe_req.c:864
 do_task drivers/infiniband/sw/rxe/rxe_task.c:127 [inline]
 do_work+0x132/0x300 drivers/infiniband/sw/rxe/rxe_task.c:191
 process_one_work kernel/workqueue.c:3507 [inline]
 process_scheduled_works+0x583/0xa90 kernel/workqueue.c:3590
 worker_thread+0x56c/0x770 kernel/workqueue.c:3671
 kthread+0x248/0x2a0 kernel/kthread.c:436
 ret_from_fork+0x146/0x330 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

read to 0xffff88810cc353b8 of 8 bytes by task 65 on cpu 1:
 skb_peek include/linux/skbuff.h:2189 [inline]
 get_req drivers/infiniband/sw/rxe/rxe_resp.c:62 [inline]
 rxe_receiver+0xaed/0xec0 drivers/infiniband/sw/rxe/rxe_resp.c:1602
 do_task drivers/infiniband/sw/rxe/rxe_task.c:127 [inline]
 do_work+0x132/0x300 drivers/infiniband/sw/rxe/rxe_task.c:191
 process_one_work kernel/workqueue.c:3507 [inline]
 process_scheduled_works+0x583/0xa90 kernel/workqueue.c:3590
 worker_thread+0x56c/0x770 kernel/workqueue.c:3671
 kthread+0x248/0x2a0 kernel/kthread.c:436
 ret_from_fork+0x146/0x330 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

value changed: 0xffff88810cc353b8 -> 0xffff888104eae700

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 65 Comm: kworker/u8:4 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
Workqueue: rxe_wq do_work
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
