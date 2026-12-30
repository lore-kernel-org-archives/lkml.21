Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600902;
	b=Ndx7z718DBx/7SvXUzizEYRxXbmbPCQId++hMBqIKK2Jkp1xgxW4eEa8y6OZUYbSgVSb
	 xYUztfh51i6lFZyV3uD9JHajXuz24CGa5pPdFHC1IKmtYuEJ0yUlf99zt3KjLcY9Q+KEb
	 DysyBF1yVxKrSXybu/AeXJlW2gIy6ErITPlxGfRlpON/berbpoITH98KAOw/098chn/WL
	 qgm2IYx4XpSWkZG42MIyqhdXo4CBVV5OAWaCKgHeDUIIrQdC5loPLF2YpFIXbJJ98+FsR
	 JhipNVQLaUdgUr30Iof6sEHcQezND6MY78gjwDOCmuZQbhE4hfpk0sWDhdVxvRegCaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600902;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=gtOIq1uoqggAB+oC4FQyoO9VDbKO3gq0xtv2zwg8ET8=;
	b=lMEr2hA3lestz5lCOlBSYSLAua/X0l1Nq4JpszjIwlDGdO1bQN5hRj9avPsMVsRo+BSf
	 V+WQ1QS5+ui116RIXel6XAN5OLjqraoQPMz7uvtC9XHn4FeH6Qg1xGsIOyDf4Cyvrjw8v
	 U/NPBBRTZB13uWi7swRxs832cpFLpdaU0MFbBKH9ucXDTPbBQ5jrXS10ifBtgXm0F1kKz
	 3jCgwZD4PalQKCbqdiRMw0WObPTI3QNVVrOfI7HpUUl424dleWStnngTx1E9ctJpaWkPa
	 8PnX+SdC8zzhcoJo9Vb4OqxpHAztTIvAacUCF+byPyZyN/u4He5rxLX4akkZxGVvPRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E9F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-462dec1c4c5so2980442fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:21:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600901; x=1799205701;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtOIq1uoqggAB+oC4FQyoO9VDbKO3gq0xtv2zwg8ET8=;
        b=g7r004PEsMbMsiKEg5ejdizSALyNGL8HRMsbzIgVAgswx7HCzPk9m+1WNY4+NrYpis
         uo6VxErQ0qd3l+2Q0uhN+G34PQqTzWjT4NzO6JMlqWfFUkA1QzFC50I3iCRxP2uvJCo9
         W0F/WWr5IVddLnLjnDsghpi5vhJL8QBnE4UdeeetTZb9nz87V+Rnak8KTYMj03ZGDRVT
         3n+/8L7TlzZ0wq0cLZ/Z8M6LXYp04y/akMN6ubp57Qd/xa5AHE1TRzqM1/+FO/OLl0T2
         YviGsEH7lQULdJLOsjj3OvYUysFCTLaFACY00nqBoRFwe634lgee5PT0X7zbuD5BvGak
         A7vg==
X-Forwarded-Encrypted: i=1; AL+hErGDpGwmygjwDgbjdUEq78SJineKPgpU3oe+MSbf+W0+sUUUSh+zqEcMUtzE+67VYvmmS2KJ9SRWr4x5LHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmA3LIECLd7WOiVQxn9cTETLiv7C665tQvJdHRDWuAtVEBhhc3
	7oaKVbHJGWiJWcOCR2AhtIjJ63wleaUwYUS68UIDpGmHLfSbOMyF+pMz4BtLrX3RbTlSYLK7v1B
	om8cEbOQtb+tBDz+yh5L8iXPqzfrbshNconvx2LBYvoEsGWh9nZ2d5i8aTXA=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c126:b0:583:79d7:838a with SMTP id
 5614622812f47-5899a4979e8mr21904498b6e.9.1798600901460; Tue, 29 Dec 2026
 19:21:41 -0800 (PST)
Date: Tue, 29 Dec 2026 19:21:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3478c5.00b9346b.be1cf.0770.GAE@google.com>
Subject: [syzbot] [jfs?] KASAN: slab-use-after-free Read in diUpdatePMap
From: syzbot <syzbot+e78517cafd28382f60f3@syzkaller.appspotmail.com>
To: brauner@kernel.org, cel@kernel.org, dave.kleikamp@oracle.com, jack@suse.cz, 
	jfs-discussion@lists.sourceforge.net, jlayton@kernel.org, 
	linux-kernel@vger.kernel.org, shaggy@kernel.org, 
	syzkaller-bugs@googlegroups.com, yun.zhou@windriver.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=16c037bb580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b3f1e1c92b3ef8ea
dashboard link: https://syzkaller.appspot.com/bug?extid=e78517cafd28382f60f3
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=12eccfb5580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/d69a14993349/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/1e5ad6b8b12d/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/58bcbfa0dea3/bzImage-a79543c1.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/8b8a1746a0e9/mount_0.gz
  fsck result: failed (log: https://syzkaller.appspot.com/x/fsck.log?x=15d9b66b580000)

The issue was bisected by AI to:

commit 3c778ec882084626ac915d6c6ec88aff87b82221
Author: Yun Zhou <yun.zhou@windriver.com>
Date:   Sun Nov 9 07:58:18 2025 +0000

    jfs: fix corrupted list in dbUpdatePMap

reasoning:      https://syzkaller.appspot.com/ai_job?id=86de4464-83a5-4c38-9a05-bc2fd83fddb8

AI-generated root cause summary:
JFS uses `mp->lsn != 0` and `tblk->lsn != 0` as the sentinel indicating that
`mp->synclist` and `tblk->synclist` are linked on the log sync list, so all
unlinking paths (`remove_from_logsync()`, `last_write_complete()`,
`metapage_release_folio()`, `release_metapage()`, `__invalidate_metapages()`,
and `txUnlock()`) skip list deletion when `lsn == 0`. However, `lmLogInit()`
leaves `log->lsn == 0` when `log->no_integrity` is set (via the `nointegrity`
mount option / `open_dummy_log()`), and `lmLog()` skips initializing `tblk->lsn`
when `tlck` is NULL, `tlckBTROOT`, or has no `mp`, allowing transactions to
reach `txUpdateMap()` with `tblk->lsn == 0`. `diUpdatePMap()` and
`dbUpdatePMap()` (as well as `lmLog()` when `log->lsn == 0`) unconditionally
link `&mp->synclist` onto `&tblk->synclist` (or `&log->synclist`) even when `lsn
== 0`. As a result, the metapage is never unlinked before `free_metapage()`
returns it to the `jfs_mp` slab cache, and `txUnlock()`/`txBegin()` leave
`tblk->synclist.next` dangling at the freed metapage, causing a
slab-use-after-free read of `next->prev` (offset `0x18`) in
`__list_add_valid_or_report()` when `diUpdatePMap()` calls
`list_add(&mp->synclist, &tblk->synclist)`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=e78517cafd28382f60f3

AI patch candidate, your feedback is welcome:
jfs: fix lbmIODone UAF and prevent zero-LSN synclist links
https://lore.kernel.org/all/8dc98254-c0db-4083-ae15-e3a8e24e2ee3@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+e78517cafd28382f60f3@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 3c778ec88208 ("jfs: fix corrupted list in dbUpdatePMap")

==================================================================
BUG: KASAN: slab-use-after-free in __list_add_valid_or_report+0x4e/0x130 lib/list_debug.c:29
Read of size 8 at addr ffff88802eac3018 by task jfsCommit/138

CPU: 1 UID: 0 PID: 138 Comm: jfsCommit Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 __list_add_valid_or_report+0x4e/0x130 lib/list_debug.c:29
 __list_add_valid include/linux/list.h:104 [inline]
 __list_add include/linux/list.h:169 [inline]
 list_add include/linux/list.h:192 [inline]
 diUpdatePMap+0x5c8/0xd70 fs/jfs/jfs_imap.c:2831
 txUpdateMap+0x808/0x9f0 fs/jfs/jfs_txnmgr.c:2358
 txLazyCommit fs/jfs/jfs_txnmgr.c:2734 [inline]
 jfs_lazycommit+0x3f3/0xa20 fs/jfs/jfs_txnmgr.c:2803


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
