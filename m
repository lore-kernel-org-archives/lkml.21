Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616900;
	b=cZtHLaEmNPet1uxwLbM7h9VEpNFX6g9GnpBE8W3UmPRzaZk7txagD0gaG0jCl24Hqd80
	 ydpOahMNtfhlr0ThV/QDy558y9IUYN7+Q1FuxDD6utin4fB7K8S41kLVRwEnpjtP/F0o/
	 bK2ZTvRxlBCKivQjHhXdm62OiwdD2pnmVqNcUsNuQukslw6CEjncGOqHx+/zqobvYguHW
	 5C306r/xm+kYIQ/LNaaX5KXDToJ6mcZPkrgHEcRu3sp+E/mTJuSlUz9l5g2Lyxi6aEwow
	 JedEZrCYc+iDNuxVYdxID1Uia/SlX6ygFjztp2hUpTC3qVzX18lyrrjIprnjibmyuEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616900;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=W5vSQ3JyiMtF+Z+s/BnYdMp6zIHlmUVQizfsEn7v7Ek=;
	b=ibd2+OTzNG4cEjK1OIxytW7DtdnfHhrq49Dxw4soyUPhHQRTe46qt/VdaL9NrAU29Kg1
	 YmQq+lTRYZ3sdizRL14I1aquN1tWZjBW2KCDBqUoEqZqdciNg3WbyGxOOnRb62NwmDxU7
	 IX2u7oe5KHDVKRnAmQPrTYdh2ZOBG8MZWuW6RyrPzNP+8EZd2LgLvQv2Rh+Whnh2f2RBD
	 fJOKaPL384JQlZFO4gtWhcTIurUa5/rMhmbcu7fVglYe7/cdrRNWaTI9bOdaRfdoWX4UU
	 1o3SO2C7Jv+71mQmz0MANexB+uB+HOiaHXxEa6Fx5Pqe2FFKPfg8qseFVrzvIrDUnow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74D42606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D42606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=W5vSQ3JyiMtF+Z+s/BnYdMp6zIHlmUVQiz
	fsEn7v7Ek=; b=5lHMY1Dre48GjGtkb6GpPdYR2T+RAm5eGv26MV5lcPEu8sCULl
	6PKOu6yRnBqPCeJZJL7+ddpVIJOE1ikXShgnl/Jw87SFmBSmSYFDX+bxIdqNoLf6
	gTHGIgLre4SxhQMWXkiUsFNEX0aNpUSj9GuSfxs8+Ne07nr+1yHz5BvHI=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:4510:6a3f:2081:501a:dbd6:fe59])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBW1_kttzRrWn9hAA--.18042S2;
	Wed, 30 Dec 2026 15:48:02 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: shaggy@kernel.org
Cc: jfs-discussion@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	syzbot+e78517cafd28382f60f3@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH] jfs: prevent zero-LSN entries from being linked onto synclist
Date: Wed, 30 Dec 2026 15:47:46 +0800
Message-Id: <20261230074746.548022-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <6b3478c5.00b9346b.be1cf.0770.GAE@google.com>
References: <6b3478c5.00b9346b.be1cf.0770.GAE@google.com>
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
X-CM-TRANSID:BrQMCkBW1_kttzRrWn9hAA--.18042S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZFy3XrWkZw4xKF1xGr4rZrb_yoW5ur45pa
	nakFnrWayqqr18Xr1DJFy8Xw4rt34rGrW2yw18Gwnagwsrtw1xur4xtF1xu3W5Jr4F9Fy0
	qF15KrW5ur15X3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9C14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vEOx0_GF4l42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JU3l1PUUUUU=
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgUDEWszyeR4pQAAs9

JFS uses a zero LSN (mp->lsn == 0 or tblk->lsn == 0) as the sentinel
indicating that a metapage or tblock is not linked on the log sync list.
Cleanup paths such as remove_from_logsync() and txUnlock() rely on this
invariant and skip unlinking when the LSN is zero.

When log->lsn is 0, as it is during the first transaction with
-o nointegrity, lmLog(), diUpdatePMap(), and dbUpdatePMap() can still link
entries with lsn == 0 onto synclist. Teardown then skips unlinking those
entries before freeing the metapage. A later transaction can reuse the
tblock and list_add() can dereference the stale metapage link in
diUpdatePMap().

Skip logsync list insertion in diUpdatePMap(), dbUpdatePMap(), and lmLog()
when the LSN is zero. Preserve the previous log LSN when lmWriteRecord()
returns zero, and reinitialize tblk->synclist when a tblock is reused.

Fixes: 3c778ec88208 ("jfs: fix corrupted list in dbUpdatePMap")
Reported-by: syzbot+e78517cafd28382f60f3@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e78517cafd28382f60f3
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 fs/jfs/jfs_dmap.c   | 2 ++
 fs/jfs/jfs_imap.c   | 4 ++++
 fs/jfs/jfs_logmgr.c | 5 ++++-
 fs/jfs/jfs_txnmgr.c | 1 +
 4 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/jfs_dmap.c b/fs/jfs/jfs_dmap.c
index a841cf21da7d..8c68011dc6f4 100644
--- a/fs/jfs/jfs_dmap.c
+++ b/fs/jfs/jfs_dmap.c
@@ -638,6 +638,8 @@ dbUpdatePMap(struct inode *ipbmap,
 			continue;
 
 		lastlblkno = lblkno;
+		if (!lsn)
+			continue;
 
 		LOGSYNC_LOCK(log, flags);
 		if (mp->lsn != 0) {
diff --git a/fs/jfs/jfs_imap.c b/fs/jfs/jfs_imap.c
index b84ba4d7dfb4..b510e07cff3b 100644
--- a/fs/jfs/jfs_imap.c
+++ b/fs/jfs/jfs_imap.c
@@ -2806,6 +2806,10 @@ diUpdatePMap(struct inode *ipimap,
 	 * update iag lsn
 	 */
 	lsn = tblk->lsn;
+	if (!lsn) {
+		write_metapage(mp);
+		return 0;
+	}
 	log = JFS_SBI(tblk->sb)->log;
 	LOGSYNC_LOCK(log, flags);
 	if (mp->lsn != 0) {
diff --git a/fs/jfs/jfs_logmgr.c b/fs/jfs/jfs_logmgr.c
index 306165e61438..6f32485fcd49 100644
--- a/fs/jfs/jfs_logmgr.c
+++ b/fs/jfs/jfs_logmgr.c
@@ -246,6 +246,8 @@ int lmLog(struct jfs_log * log, struct tblock * tblk, struct lrd * lrd,
 	 *	initialize/update page/transaction recovery lsn
 	 */
 	lsn = log->lsn;
+	if (!lsn)
+		goto writeRecord;
 
 	LOGSYNC_LOCK(log, flags);
 
@@ -319,7 +321,8 @@ int lmLog(struct jfs_log * log, struct tblock * tblk, struct lrd * lrd,
 		lsn = lmLogSync(log, 0);
 
 	/* update end-of-log lsn */
-	log->lsn = lsn;
+	if (lsn)
+		log->lsn = lsn;
 
 	LOG_UNLOCK(log);
 
diff --git a/fs/jfs/jfs_txnmgr.c b/fs/jfs/jfs_txnmgr.c
index 083dbbb0c326..7702ed1c0e32 100644
--- a/fs/jfs/jfs_txnmgr.c
+++ b/fs/jfs/jfs_txnmgr.c
@@ -423,6 +423,7 @@ tid_t txBegin(struct super_block *sb, int flag)
 	 * memset(tblk, 0, sizeof(struct tblock));
 	 */
 	tblk->next = tblk->last = tblk->xflag = tblk->flag = tblk->lsn = 0;
+	INIT_LIST_HEAD(&tblk->synclist);
 
 	tblk->sb = sb;
 	++log->logtid;
-- 
2.34.1

