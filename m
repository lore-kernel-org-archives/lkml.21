Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492496;
	b=yZ505bzjyvIuufcGAwNbKC/mod2gQKkRdnClrJLWVXGOVzaFpKfVguEPS2AwhWGhGCzf
	 sVlR83ZL5+W9dFlQKGX5zJo0Z05cXKkXoTePo7iKLHkvpuCodCmfXWGNIIV+/oWbY8GwA
	 Qpv+bBBUJLKfm6TUTFqFNseGrw3n9VuF94weLOd2/0axQiq1HnqKkh0xZOGZw92UcAJ8O
	 E9dBVep58/726ZPvmUw46kEsG8OpD2WoW75n12i7QafqfOp7uqivXJmALR0/lXZXteHYB
	 sqQC+uR3YLUiValf9zYp/GJb0S8QCyl9IWXTzcds1rTqSWKGvniEKcuitSWDyGpSJpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=+jNwAbInAVOObE5WboyNzOU1N1lxQBZDBlDDJ6NWyRE=;
	b=ot5l8C5smsW9/vPen3eTTZ8zfw6bmMgeIT0crlqb7yo4mPlvwoEPNFlZQ7DIUfUMQLKA
	 wXAmfpiXrD7X5pdbu8pkWt2vJmWqyXyIsB+R5J2oHT9sAcuGuInPuA/GoXL6hAI/8s6Kb
	 vUjcMGYiKrrAlMKOP4zN8qzkHeChf552D0zFXNvwzQrb2ykd3d6bLVSWPUeOkYaSxXdIl
	 zS29CuuIe/QtvPLbsEVOcSbrwteWsRlW70IDuCbs0it+JxgIlP3ZbdUxI1O/4HYBdxyvt
	 aQoSLg6LNxfUJczOcNFTe+omm/5IMgOopJnu3s8+ipC+8U7e+ul1885CHLpvF1INs6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qw+cA2XU;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8751606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8751606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qw+cA2XU
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so796131b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492495; x=1799097295; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+jNwAbInAVOObE5WboyNzOU1N1lxQBZDBlDDJ6NWyRE=;
        b=Qw+cA2XUScAiBT5j1mPFdA/sJPollM+w2NGNQ9K/sTyns2Kr065BTbazu7GtCD9jTz
         dNKuv2aI8/KSOoiinwqmgw5Iibx4psvi/0BgJDmInkhPgWqvJck5cWVlZO+L7pPwe6CD
         YTkGlIOTtM1DnoahfLcZ2QBbj4uNQl1TEAVFxh6HRqiujpdlclLFoOs7GITEM3Ye6PBt
         XPp8V9Xnk2SkmhQGiD0e4GKHE0jbKZvS7yoMwigyMg5ux4kduKRm+Wfq5WOcqXRKwXgh
         w0ugxT0oUK8Jg09LyucSc2krfHnoQSkL92w9BWyKEvrvRUCbT/VWWJu1ZJImxe0cJHFh
         TUWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492495; x=1799097295;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+jNwAbInAVOObE5WboyNzOU1N1lxQBZDBlDDJ6NWyRE=;
        b=XPfWGYDDob9e4FH5X60m57gawfKDF3yT2PpQHgnS4Z/eSS31GQf/STRmVASXgnEF7X
         odhihsu+FkbI7eiP9rC73LSaYUGo/6os0ihmPasCODJsWs3MAI8s4fkOpQLeaOaYcVty
         jDzyjnPGfuufxkRHBs9Qtzl+KT76BMe2Oqhj8zyGUW9N1C/hvR9p02POP5kGQMfODDTD
         X5CMpOmBGQ0MTNE2PDWNGWrYGPofmTa2mng97zuHZpOPDc+ZSlppjgqBi3yE6d5duTJb
         Qq5GTy/iHISMCs2bQr1QgtYGKvya2OdPL54vhSgPvAF5cdbkV/vNlb5itKrT9uSBog+a
         d1+A==
X-Forwarded-Encrypted: i=1; AL+hErFvIsU8aLZ9uEzZyhfQXpyBkXhgDZ3y6XYfT4kawXEATi2Xpw3MATFHrXmV0xQiVxy6Y8A8AoNe/A9MjJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGiB4DB9Cr8tGrL4RnAHAaCK5U5RI7VnITWM0o3m0Oygd+YvLS
	mk9xzhb1XhuPsV2LBcwQDeu68gaIhLQGAEgz04JLa4j+POhpSgmEDA6Q
X-Gm-Gg: AZFdTZdPAQ3SKYdPWW3917eoGn1lU/PRwEGBw+0NxUDDU4Pqy8T1rh1k9gL1Tu9AV0V
	2FPm2c7Ad7WdodDO0tJ+WMT/3AJmnMpLiPGv3BUgSpqrb7o9y3YZSoyM9mwpdTxfvQ7Z2vXdzh5
	vsNvDiIjEkuGeCYr3E08ONLUPDMZjSGEwAIkaw/d9IOkLTDWHmFnXfVgHMkcgb2UeCqOhgzbc2u
	V4A4dja23KM4aE4KdsaZxb61TQkoYTfDswVOKWCsZ4/GwlYknKmTJep1Sfn0HcV1/j4f0ReKliC
	ZclYX9in24veWtL/kzdmbg2xXgxRpt16IsFEeSXCgQBWWejp3ENWiCjn7TJMf/wvRYBPe/Fxhjw
	6EtFbrpeuZIZ5OW+kll0Wm4jMExJOOb6H9DaS5xOj14e6lrcop7+ouPusZPYovWb8GGnGInFVfo
	ad+XHb/GvfQfkdCWgFeizR+ligPaH/ciMLRIPVWzjH+52ZojX/mCsXEo7XFvUxrFtYCMUvDYWYw
	GjJYBNUpZ5TxrKFHefkWsRZ8tjuDERhgnWjq0hCOlL5qTmyOv+FGVqxzAAcBfOacY6WYncn2RIE
	x/Frghg/lzZx9FYAAqTD3/aPzEB2nR9FAoMclOnJVs47YIC2bso38/fS7F5959K54APVSgzGhO9
	p9giLVHS5CfcAkaZKG7dGzAN5H9f8/t06QP84T24wVjc5
X-Received: by 2002:a05:6a00:4144:b0:899:67fe:3c52 with SMTP id d2e1a72fcca58-8f274c6bb79mr16333640b3a.15.1798492495179;
        Mon, 28 Dec 2026 13:14:55 -0800 (PST)
Received: from [127.0.0.1] (ec2-35-94-208-218.us-west-2.compute.amazonaws.com. [35.94.208.218])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm20559186b3a.5.2026.12.28.13.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:14:54 -0800 (PST)
From: Ahmed Al-Mansouri <engineerahmedmansouri@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: [PATCH] jfs: check the sync list instead of lsn in dbUpdatePMap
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
Date: Mon, 28 Dec 2026 23:14:54 +0200
Message-ID: <179849249441.1069.15992225402415165288@gmail.com>

This replaces an earlier copy of this patch that reached the lists
HTML-mangled and was never readable.  It is the same change, sent as plain
text.

syzbot bug: https://syzkaller.appspot.com/bug?extid=7773ed6e5dfbfb0c202a

dbUpdatePMap() tests mp->lsn to decide whether a dmap metapage is already on
the transaction's sync list.  That sentinel is wrong: a metapage linked by a
transaction that logged no page of its own keeps mp->lsn at zero, so a second
call for the same page takes the insert branch and calls list_add() on a node
that is already linked.

The patch tests the list instead.  It follows 3c778ec88208 ("jfs: fix
corrupted list in dbUpdatePMap"), which initialised the synclist nodes and made
removal leave them empty; that is what makes list_empty() the right question
where the lsn sentinel now lies, so this completes that change rather than
competing with it.

What is and is not verified: the patch applies to current mainline, checked
against today's fs/jfs/jfs_dmap.c, and the bug it addresses is still open and
still crashing on syzbot's trees, last crash within the last day.  The
reproduction is syzbot's; I have not reproduced it locally.

jfs: check the sync list instead of lsn in dbUpdatePMap

syzbot reports a double list_add in dbUpdatePMap():

  BUG: corrupted list in dbUpdatePMap
  list_add double add: new=ffff888020396898, prev=..., next=...
  dbUpdatePMap
  txAllocPMap
  txUpdateMap
  jfs_lazycommit

dbUpdatePMap() decides whether a dmap metapage is already on a transaction's
sync list by testing mp->lsn.  That test is not reliable: mp->lsn is only set
when a page-lock of the transaction is logged, and the branch below sets it to
tblk->lsn, which is still zero for a transaction that logged no page of its own.

The first dbUpdatePMap() call for the dmap page therefore links the metapage
while leaving mp->lsn at zero.  txUpdateMap() reaches dbUpdatePMap() again for
the same page from txAllocPMap() for the inode extent, sees mp->lsn == 0, takes
the else branch and calls list_add(&mp->synclist, &tblk->synclist) on a node
that is already linked, which trips the list debug check.

This follows 3c778ec88208 ("jfs: fix corrupted list in dbUpdatePMap"), which
initialised the synclist nodes and made removal leave them empty.  That is what
makes the node itself able to answer the question: the list says whether the
metapage is linked, so test that.  With the metapage already linked the second
call only recomputes lsn and clsn and moves the node after the tblock, which is
what the lsn branch already does.

diUpdatePMap() has the same test; it is left alone here because its branch
asserts mp->clsn, and a metapage linked with lsn zero has not set clsn yet.

Reported-by: syzbot+7773ed6e5dfbfb0c202a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=7773ed6e5dfbfb0c202a
Signed-off-by: Ahmed Al-Mansouri <engineerahmedmansouri@gmail.com>
---
 fs/jfs/jfs_dmap.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/jfs_dmap.c b/fs/jfs/jfs_dmap.c
index a841cf2..2863f9a 100644
--- a/fs/jfs/jfs_dmap.c
+++ b/fs/jfs/jfs_dmap.c
@@ -640,7 +640,13 @@ dbUpdatePMap(struct inode *ipbmap,
 		lastlblkno = lblkno;
 
 		LOGSYNC_LOCK(log, flags);
-		if (mp->lsn != 0) {
+		/*
+		 * mp->lsn is zero for a metapage that was linked by a
+		 * transaction which logged no page of its own, so it
+		 * cannot tell whether the metapage is on the list.
+		 * The list itself can.
+		 */
+		if (!list_empty(&mp->synclist)) {
 			/* inherit older/smaller lsn */
 			logdiff(diffp, mp->lsn, log);
 			if (difft < diffp) {
