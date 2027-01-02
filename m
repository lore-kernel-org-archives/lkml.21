Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880764;
	b=mN+sSqPmmQxMwqu4S9rUK9OBWJX7f/mD7hSEZFZjxR/8D9hhSiM2wHIDw938LJR0PgHO
	 PegWwdSfE3fW0rTwLnl4fXZC328k5rO+GVPbIb9GIjkmjBMs3MRXrb1z20/dYJ5fGE3xN
	 iGWYoSxiGfD7t8hzDOWubamtLDkvC3CRXRbAcB6ss4H1ImJ1rYLAb6TVq3RUMvk0AK3Fv
	 bTkXoJNC9WGUnKFjBnmx1S0o742yoLdfpzlivevNYnWXGdmDmMuB/W7/49WXTie6In6Q2
	 1FBSj6/wzLzD9zy9dWfqIp8otrpM+MJvGvkkEnWwOnjJUlaNcYjioTnNuG/NnBoKvNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880764;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=05aU7Tj0kF22W8cxSuvT89x5eHukuF7BmaJOZYsoQr8=;
	b=u27wKXnbUHe1QBA24JRV3ptX14hwt+nRf9NZf07rhDHOI4rJ5r8fXMhyVLS0IKfrAcuX
	 BI2wz2OWJhGrOLgBrqk40FH3sM+5ISSKpQRDUZBPai6KD64nDMKnQ98oUA5bZtu6GjHYJ
	 MEcm8R9jxkqJ1STKW8fXb9VBFCjye6qQtLZWlMWYFbEEodUX4G5VvR4+bTEsxpPCD0g9z
	 pshJlCnQH9HMRGIWfNUHv24TM0bh5Cae0xNfwIuhAHg2loz7MNfyZHOn2MvLlBCnMkUnV
	 fZIGTxbS+7xSZH0xiptbAQBt2k7n42HFYRlGhhvv3VDBf0aTLGY1nNDy/sLu0DX4IQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xWABlpby;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C7C606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C7C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xWABlpby
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798880755; bh=05aU7Tj0kF22W8cxSuvT89x5eHukuF7BmaJOZYsoQr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xWABlpbyVzSzw6/6OhFBeusJaTwcKmCiWII86IdH2GOYZVPwTnn5vKleR5Df+nrtO
	 lOSlpDmQP16D/8W/0dqMVbO90bDZ1HOl3HI9RzV3Z1a1+5FwBsyZTeRi0TRPD2xwBH
	 bj2CqjnHyhxPU0v+6bSKujHJa88eNjTdwZfXmeJw=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 174AC690; Sat, 02 Jan 2027 17:05:52 +0800
X-QQ-mid: xmsmtpt1798880752tdiau6mdn
Message-ID: <tencent_9A48E7B2E4CB5737D1E0EA88154D20B8FF0A@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XjIvm2fA25/WGbuqz/wQ+7X9lerGWeF6gTB/pQI3m0MV4rWUUuT
	 dhFp4WEWQfrbfUbRBsSJKrxsDa3gxue9Ox+zjtAF1KMILryBvuS8nqxgVLozAJtB3R/u72txM+3N
	 V5+PAu37ooVF5Ewl6aRMwrxv6cNRO5KkZ2+ccK7oU01F+oV1My+pNzm5DK4209i6JI87Y4whhEzg
	 wCnd+AsJdOnI11lEJIK0mS4zeqp+G7BS8zAOo7cUN1w5Y7bnduTIToEO/wU34XK3tiYQt6UEXUM6
	 xDddRhdTIz7UT58FdtjBg/U5jxbfCLBbG0zEw+yikqvxNv7SWpcv8b02XmVcUzXQ+6Xw9QL9jjuT
	 2k+ZqQIThQnl8kIlkEB5GC0Gpv6h3jj33ubVeVPAGZILwLJIf5sjD8DftFi8TCMaELMol06EOQtb
	 jtPdg0KtRBSsUXR4dH24OwWZXYd64glcY8drZj8mTkepRA2NwvTrs2qMZNODKUwSRFy4eaitjtWc
	 RjzB4MUD/d7YrCwQQAm2OGNkpIAI/9fJLdE14oETobtx0kTphR9eW1pD0WKjbkAYI05XD+1ETRFV
	 6pMBAhVyn0rGG1pb4NCdKMeHHc4tJVyPJQEpPgARPblQxtq3LyUJaFbsLLEgm2wYQutmAoWBIlI1
	 mH2vxhl/R5PnppayocaMAuCvrx/CkdH63v7oQ4io5TzWdB42ZMQ4eE9t8cYMkfi0G84sfbn8vACj
	 Hut32WIS1HVxKMl0YWSlGRNsApItk6rw6icMZoIQdhG2i7dBKFKpmAX6BBW8rIc3RKZG6UhbZBWY
	 dtkQ3IUzbXe7VcAZomR2R3lnlmqywnsxOhEwJ8Vm4hpPf4MjIiz1Z1UMnCgHWNYPi9tZmJ2QBrbC
	 lGS+xPrcEvC+8izlxglOXO5IAARkD+WGkigdW/bOwMDbi4c9vRp2bXGkf+6rVPZXNSCK0pZ1FMP8
	 dt58aVNgFkRzL7EQergPnysisoit0G/dthFcsFZoPfru3lXkRfXWbsFlf5LXZsSvjV2fkEE+55Xg
	 uDYikBWUirSELUt5bVggpD8TGhsCC2dGrztwtJ2Tf8SO6dHJ2It/Of5+uY5DrcPl2057iPnvN5lF
	 QNtI07
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Shuai Liu <847807867@qq.com>
To: linux-kernel@vger.kernel.org
Cc: jfs-discussion@lists.sourceforge.net,
	shaggy@kernel.org,
	syzbot+a611fee16e627d7bf101@syzkaller.appspotmail.com
Subject: [PATCH] jfs: zero-initialize log record descriptors
Date: Sat,  2 Jan 2027 17:05:52 +0800
X-OQ-MSGID: <20270102090552.27684-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b389d4e.6a70fc7c.20349.00b4.GAE@google.com>
References: <6b389d4e.6a70fc7c.20349.00b4.GAE@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

struct lrd is 36 bytes and lmWriteRecord() copies the whole descriptor
into the log page.  Several callers leave parts of the descriptor
uninitialized: lmLogInit(), lmLogSync() and lmLogShutdown() only fill
in the type independent fields and the syncpt member, and logMOUNT()
does not initialize the union at all.  The uninitialized stack bytes
are written to the log and can later be read back from the page cache,
which KMSAN reports as an uninit-value in sw842_compress() when the
page is compressed by zswap.

Zero-initialize the log record descriptor at all these sites as well
as the commit descriptor used by txCommit().

Reported-by: syzbot+a611fee16e627d7bf101@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a611fee16e627d7bf101
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 fs/jfs/jfs_logmgr.c | 6 +++---
 fs/jfs/jfs_mount.c  | 2 +-
 fs/jfs/jfs_txnmgr.c | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/jfs/jfs_logmgr.c b/fs/jfs/jfs_logmgr.c
index ae3bd0cd8547..a0e7c9cd569c 100644
--- a/fs/jfs/jfs_logmgr.c
+++ b/fs/jfs/jfs_logmgr.c
@@ -923,7 +923,7 @@ static int lmLogSync(struct jfs_log * log, int hard_sync)
 	int free;		/* free space left available */
 	int delta;		/* additional delta to write normally */
 	int more;		/* additional write granted */
-	struct lrd lrd;
+	struct lrd lrd = {};
 	int lsn;
 	struct logsyncblk *lp;
 	unsigned long flags;
@@ -1237,7 +1237,7 @@ static int open_dummy_log(struct super_block *sb)
 int lmLogInit(struct jfs_log * log)
 {
 	int rc = 0;
-	struct lrd lrd;
+	struct lrd lrd = {};
 	struct logsuper *logsuper;
 	struct lbuf *bpsuper;
 	struct lbuf *bp;
@@ -1628,7 +1628,7 @@ void jfs_flush_journal(struct jfs_log *log, int wait)
 int lmLogShutdown(struct jfs_log * log)
 {
 	int rc;
-	struct lrd lrd;
+	struct lrd lrd = {};
 	int lsn;
 	struct logsuper *logsuper;
 	struct lbuf *bpsuper;
diff --git a/fs/jfs/jfs_mount.c b/fs/jfs/jfs_mount.c
index dac822f15070..9a2ee6ba2280 100644
--- a/fs/jfs/jfs_mount.c
+++ b/fs/jfs/jfs_mount.c
@@ -489,7 +489,7 @@ int readSuper(struct super_block *sb, struct buffer_head **bpp)
 static int logMOUNT(struct super_block *sb)
 {
 	struct jfs_log *log = JFS_SBI(sb)->log;
-	struct lrd lrd;
+	struct lrd lrd = {};
 
 	lrd.logtid = 0;
 	lrd.backchain = 0;
diff --git a/fs/jfs/jfs_txnmgr.c b/fs/jfs/jfs_txnmgr.c
index 85192dd4461a..d2964610e6ae 100644
--- a/fs/jfs/jfs_txnmgr.c
+++ b/fs/jfs/jfs_txnmgr.c
@@ -1132,7 +1132,7 @@ int txCommit(tid_t tid,		/* transaction identifier */
 	     int flag)
 {
 	int rc = 0;
-	struct commit cd;
+	struct commit cd = {};
 	struct jfs_log *log;
 	struct tblock *tblk;
 	struct lrd *lrd;
-- 
2.43.0

