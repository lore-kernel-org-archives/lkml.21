Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492215;
	b=m8mDangmZ0h1bl9BoSXeo4r1ZKw4t6Ul/LSf2F6nCCNybfQD9+2/vSnkziZaxVdW7fQ8
	 a8gT7A0WxO0/IgdkprPX/6UCzaE0rmsER7EqwoOd5LMUvm4004MEz16RVjguzpYwhqpbf
	 A+d3Ihc370a5aXKA9/jt1ieGdNZpp99jMKjMM2ovcAMY0TyhvYTfKtxpsrCgm2SnXPPyr
	 m7I0dixz/k+xNaSADkjkppTxiZvN9MtDvN5IrEg4FqqSzgwGeGr0RDYWFyzSxtBxRAQLU
	 Pt+2Pzd8JckxQjBlyuUIq3X6A9xSma754S1wT4qHlw61vSuhXG5+uJvPHFh74x79Rig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=GQIkQILTYI2dYsqFcQo7aJrpoupftdiEp/Q8+xMdPYc=;
	b=jUngM2LfJnsgc4NU5gW/XlM+ksYCcqA6toBRn3EmDju6i/ZkSem8tyQwgPZympRCLPkJ
	 rSUW4EWdRBmXtUAe8LW7ludfHwhnlfWeP6Emtirtse6VPfesuGrE5ueHKAhY4Unhb2vsu
	 favF6Kc3DcQWSyizT09Y7j0fAET6s2oSHT+m5U/yVIvFmSRFjurHNQbU1GdtSnj432Gq6
	 NqI2EbogKaUZ3+nLfJfHXbJWeBy/ZEzrPpdb84a7fjyc8ovlRspplAQnRa50GxkGqnw0j
	 aZFk7Fh8wNGojhHE6bG78rkrc1RxXSvGdcQr2OnlPnUU+Wauykslm4IYEqGhe7HoSxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJak0rUh;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99696606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99696606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJak0rUh
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so2086356a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492214; x=1799097014; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQIkQILTYI2dYsqFcQo7aJrpoupftdiEp/Q8+xMdPYc=;
        b=ZJak0rUhhDFFR++hzZK8DKu+vc3t75bn2tCBTOMp6ER+sL8GZHTKgdZu+erbJLPkJO
         UiGmK4Uz0UVOOhCpCVGF4oFfOppayOzfn3+IGNom/z5g2Xqd2rh+Zh6GHag418wofWda
         dZBv/bJT4ktPj398nvzuaDCc63FcEtNnIXTaAsOctTOPvcuEkHT/Xi31cDe4SKXYkBho
         RtworItKPbH0nUR0JCIvc+cJmIhNRsMWnmw/khpb7/9UP+uxZF2GkdRqh9J4kW1bFGwU
         1fw5d+fq/d51V+FDTv16nCXhdi6eggYtiE0OQUucVn+d1euIEh29E2TDYXzv3JqWSmo9
         4sFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492214; x=1799097014;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GQIkQILTYI2dYsqFcQo7aJrpoupftdiEp/Q8+xMdPYc=;
        b=X1HfjNowedq8T90QDBslx1gC2jA25o7Dch04nPIsViGQXePToqjrIpa7PJo6GaaYAh
         qbVtA2/aLGonY841cAs1LBLaBW5mqtFkOskG8yjwCKFUhBPB6/KLm6W/bgdO2Z1DbzFx
         3rmJItuwOqroi0sjWSE2wD1a4f+UV2VmKvGeogkWZLMAdU6n4DSLBPuNlJNPmgs9+9kc
         Rkal3bi0eud/tsOrfTdw0IgJN4IgvzITC85mzrby0UexsOigbPBHVbdOA+bFDxCkjwyL
         R1YEWzYYOurmmlLu54COcHoQEriATtSuTfogpAfh+BHBb1MuW8UOj+vpbNts4USIAsGV
         352w==
X-Forwarded-Encrypted: i=1; AL+hErEUz+GgJ90zoykR8rqEkqp3Dk/4agaEd2YMtDB9FMoQ5cIdrzNe8INrjvZ1Ohl/aSeSBi+LyDx92SwdRT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsB4KWnDqFa38IHh4Zhg2eOGIQv1YqAf31DgXGghK3jUlaR2Fc
	9uVTGo9XyZ78whD0mU6WCW5s4PpLrHguDI4KZui9Q84bjpJIUpP3/eSN
X-Gm-Gg: AZFdTZdC+lRuMQVq3jS5oaBfwWAY9uIjkxcrroKD6UL12hU1ZrZ0s6snBc1yMiFbnEl
	aFamD285Ny56a1voIRqL9+MQfO1S2ChWvwM4YCruXMp4DU//f8W32bAh0ay8c7PYp5318iVHcSI
	sPRaG8idIJJdDeOjkoUC1+LWThHRPOEy3mRX2mz1Wf5ZXIxhkRi6BmpsImbswepDlSHB8icvIIs
	2Xq9JkjjJtj8JWDb2V6cY77Z5/JOS0VqCfTcPrUBz5fZzuKq3ERznCz+YmyqZm7v+Ys6HgzSGtW
	qLE+4vUOgm2+vk78AsJbrzcJ8ioP2K12wKSL54Tf7x7icADAE8kEmZAPXEDxjpXEgk/JObUs/Oc
	9nzVzfioqSh6hPCbIb0sHRQzLeoOv2WHtLcVyTrU6x8K3Nn8K+WIH3MwJYkdf6gv2QN+1n4leLO
	biA83ZtKymYhwkvaBZvBhtZpcvpHX6Cv3gB5Kp8+rhGSGxqv+vO39IvQzh9cbXcNfcJEMVdFAOj
	X+vARPF6LlO7oBOCiaOYAH+3JSB5Hf2xbICU7oY393iVkDwQ1dT79b5Dmg3It4LQZTGY969g678
	T7MbnlSWneCPPWhsQikOip6T0pU4tlA3uVWsN6zZ2Cu+Lj2Jfk7tfWULmy/MQqxEffYd9xBe8O1
	1nOk+LinukKrMrAPomo4ChCbFUDFcZ/H35C5L3Mu0WRW7
X-Received: by 2002:a17:90b:5287:b0:3bb:c456:a8c3 with SMTP id 98e67ed59e1d1-3bbc456b1acmr14536481a91.47.1798492213738;
        Mon, 28 Dec 2026 13:10:13 -0800 (PST)
Received: from [127.0.0.1] (ec2-35-94-208-218.us-west-2.compute.amazonaws.com. [35.94.208.218])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm12565763a91.4.2026.12.28.13.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:10:12 -0800 (PST)
From: Ahmed Al-Mansouri <engineerahmedmansouri@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: [PATCH] jfs: hold LOG_LOCK while walking the log's superblock list
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Date: Mon, 28 Dec 2026 23:10:12 +0200
Message-ID: <179849221233.981.7681965869278950937@gmail.com>

syzbot bug: https://syzkaller.appspot.com/bug?extid=194bfe3476f96782c0b6

Observed fault

jfs_flush_journal() general protection faults while it walks log->sb_list.
Six processes mounting and unmounting no-integrity JFS images on their own
loop devices, PREEMPT full, KASAN:

  general protection fault, probably for non-canonical address 0xfbd59c000000001b
  KASAN: maybe wild-memory-access in range [0xdead0000000000d8-0xdead0000000000df]
  RIP: 0010:jfs_flush_journal+0x54d/0xab0
  R15: dead000000000100  R12: dead0000000000d8
  Call Trace:
   jfs_umount+0x11d/0x2b0
   jfs_put_super+0x6b/0x110

syzbot's original report of this bug shows the same RIP in the same inlined
helper (fs/jfs/jfs_logmgr.c:208) with a different pointer value, because the
walk there reached the poison through a different path (jfs_fill_super ->
jfs_umount).  The dump above is the one we reproduce on demand, so it is the
one quoted here.

Root cause

jfs_flush_journal() calls write_special_inodes() at line 1570, and again in the
retry loop at 1579.  That helper walks log->sb_list with no lock held, while
every mutation of that list holds LOG_LOCK(): list_add() in lmLogInit() and
open_dummy_log(), list_del() in lmLogClose().

A no-integrity mount attaches to the single global dummy_log, so several file
systems share that list.  When one umount reaches lmLogClose(), list_del()
poisons the removed node's next pointer to LIST_POISON1, 0xdead000000000100.
A second umount inside write_special_inodes() has already cached that node and
follows the poison: R15 above is LIST_POISON1, R12 is that value minus the
log_list offset, which is the struct jfs_sb_info pointer the walk computes from
it, and dereferencing that is the fault.

Commit ca5848ae87d24886a7886f5a22278bd4045c15f8 ("jfs: hold LOG_LOCK on umount
to avoid null-ptr-deref") took LOG_LOCK across jfs_umount()'s teardown and made
write_special_inodes() tolerate NULL inode pointers.  The walk in
jfs_flush_journal() itself is still unlocked, because jfs_umount() calls
jfs_flush_journal() at line 59, before the LOG_LOCK region that starts at line
66, so a umount racing another umount's list_del() in lmLogClose() can still
follow LIST_POISON1.

Why the walk needs the lock

The list is protected by log->loglock on every add and every remove; this
reader is the one place that skips it.  log->loglock is a mutex, so holding it
across write_special_inodes() is safe, and lmLogSync() already does exactly
that from lmLog() and from jfs_syncpt().

The fix

Take LOG_LOCK() around each walk, the way lmLogSync() already does when it
calls the same helper, and drop it between retries so the 250 ms wait loop
still sleeps.

Test result

The fault was reproduced in our own build on v7.4 with this bug's C reproducer:
six processes mounting and unmounting no-integrity images on their own loop
devices, KASAN enabled, faulting at 580 seconds.  The patch applies to v7.4 and
to current mainline.  The patched build itself has not been booted yet, because
the CI that builds and boots it is unavailable to us right now; I will follow up
with the result of that run when it is done.

jfs: hold LOG_LOCK while walking the log's superblock list

jfs_flush_journal() calls write_special_inodes() to push dirty metadata out of
every file system sharing the log.  That walk of log->sb_list runs with no lock
held, while both list_add() in lmLogInit()/open_dummy_log() and list_del() in
lmLogClose() do take LOG_LOCK().

With several no-integrity mounts the log is the shared dummy_log, so the
unlocked walk in one umount can race with the list_del() of another umount.
list_for_each_entry() caches the next pointer, so a node deleted underneath the
walk leaves it following LIST_POISON1:

  general protection fault, probably for non-canonical address 0xfbd59c000000001b: 0000 [#1] SMP KASAN NOPTI
  KASAN: maybe wild-memory-access in range [0xdead0000000000d8-0xdead0000000000df]
  RIP: 0010:jfs_flush_journal+0x54d/0xab0
  R15: dead000000000100  R12: dead0000000000d8
  Call Trace:
   jfs_umount+0x11d/0x2b0
   jfs_put_super+0x6b/0x110

syzbot's report of this bug shows the same RIP in the same inlined helper
(fs/jfs/jfs_logmgr.c:208), reached through jfs_fill_super().

Take LOG_LOCK() around each walk, which is what lmLogSync() already does when it
calls the same helper, and drop the lock between walks so the retry loop can
still sleep.

Reported-by: syzbot+194bfe3476f96782c0b6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=194bfe3476f96782c0b6
Signed-off-by: Ahmed Al-Mansouri <engineerahmedmansouri@gmail.com>
---
 fs/jfs/jfs_logmgr.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/jfs/jfs_logmgr.c b/fs/jfs/jfs_logmgr.c
--- a/fs/jfs/jfs_logmgr.c
+++ b/fs/jfs/jfs_logmgr.c
@@ -1567,7 +1567,9 @@ void jfs_flush_journal(struct jfs_log *log, int wait)
 	if (wait < 2)
 		return;
 
+	LOG_LOCK(log);
 	write_special_inodes(log, filemap_fdatawrite);
+	LOG_UNLOCK(log);
 
 	/*
 	 * If there was recent activity, we may need to wait
@@ -1576,7 +1578,9 @@ void jfs_flush_journal(struct jfs_log *log, int wait)
 	if ((!list_empty(&log->cqueue)) || !list_empty(&log->synclist)) {
 		for (i = 0; i < 200; i++) {	/* Too much? */
 			msleep(250);
+			LOG_LOCK(log);
 			write_special_inodes(log, filemap_fdatawrite);
+			LOG_UNLOCK(log);
 			if (list_empty(&log->cqueue) &&
 			    list_empty(&log->synclist))
 				break;
