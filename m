Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538072;
	b=17G1HcAnejRgDKmAO5R3/QCMKeTdZ8EW/gL8FYJNh53KIsCH1vEUclgEv9eZh9mkigSa
	 WUzepfl2dzraTrLMp8mIPOzyZKjicb/m8kXzj3yVE8dY+i9Cq/NUuNb6nfCNJUEaqK8z/
	 Rmwe1FC8wTO2b0nWEVKu7/lFMBmka3mC7liWnWX92gO0K4+ZW25N+/OLP6WArRmSrEz57
	 8H2vVBnP4x7M48lMA02wO83Y/0mXT6qQmQih2sEPHxpK4MAu4WUYuxDP0Tb0F3vo9vjmW
	 oO9fNcK+KleBa2QTaz83FMg9yHwqmwho+mu2A2eRdGoyKT8Hc02YOCEWB76Lp4OCKhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538072;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mucQiwfoWWcnKPAYIzfqaIXr2JMQZ+fPApTs0LDDRjw=;
	b=IEk7RWtdQq6Sv0DTDkUMHnyuNWnzIRiaLu+LCKuseoV4yMGji2c9Axhy5dtVMZW3yL7l
	 QpRj9VK4GRrzukOHl++uGkuGNT0A37qTo4TvsrbyNKPSz8VNGsegjZgYwkE7tEil5C2Lu
	 13DMdWG03vktReJTk6cFJxc1wsycgO5ZkMophA6nnitWh5H5fD53r2EEcJov8prY0cGQR
	 GuncVXLpjt7FMbVQrkzfBpTGwtJmmz0nrOtGO7+hOirO8oVxo1iDBvJnWm22MV/I2FSIw
	 bpGZrOm5I5a1mQWgFLzAdwCaIXQaEmuLlZRm2yOgb6V0tTLZ68CZxFbwNNTh/YbJCXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=LepE00Pu;
	arc=none smtp.remote-ip=203.205.221.155
Received: from out203-205-221-155.mail.qq.com (out203-205-221-155.mail.qq.com [203.205.221.155])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6163B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6163B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=LepE00Pu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796538062; bh=mucQiwfoWWcnKPAYIzfqaIXr2JMQZ+fPApTs0LDDRjw=;
	h=From:To:Cc:Subject:Date;
	b=LepE00Pud1/4dZaVdPyidepoX/vnFfElVZwn9jxOlAHnT2Xz4unr9zxaXOumHXWjG
	 7BYi3x7ulOCy9hyC2lhUlCrd3B8R9yhSbNL/IqiraHDCUzZ703BneKaZoPOAYHGV7T
	 nTKUf3VkDM4GSvZJEsmS9X3u1wu9QMGSlpB2U5Co=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 540264E1; Sun, 06 Dec 2026 14:21:00 +0800
X-QQ-mid: xmsmtpt1796538060tepp1nf60
Message-ID: <tencent_C3E0AE894D4C98B8274827B1B0CB2B379D0A@qq.com>
X-QQ-XMAILINFO: MS1AjjpKGz7z0KL58h0s8kxuSfqVdZE4tmr/YfyenNsHGydLv+4h1U16jnNH6W
	 b17fPz4l52Gm8OrPdHefUEVe53YFRRexFtfDGTT3lmNJqpFIQL3q6PH9ziWHlHdeBKpu4yELwYyL
	 mWr4YfpF9EAldY9Guondqhvv32CB9fOSoR774hU67/ofQ5fK+Sx9/LDfgsVP4QtDR/NmFhCKd8Dm
	 HdFSaMTOfziPJ1487IsA/c0vjhDabADisbXBmsOyPZfUDL5YBhAtYGYbVMjiLS5UDsxyoAH4QyiJ
	 zF3webdZ1gguegssPYFLTRcY9h0V44dzOieHo+hrotpjMAv+wlYDIeNMThuqzlc4F6O8hzxLzm8r
	 zlZaC6g931emenhDdh3cjGziMzgha3Jr20GMBVzeV9SC/Yx8WIPFTxUNyf/nqNCKD1nByGQoWE6t
	 BM0ffGCKsKB/YeqAuIuNQOCyEUzD/5X0sYYT3rUaP3Uzohj1jDSMLeX2Bi1UPUKEM4RT7WiDVHr2
	 Caw1vxYhqx+eq013j5mXTMgrqjL3Lrkwy91RYTeYLqtmDGhwYPix9yeFiUEolOC8x7y69fosXEoM
	 G/808jBE1bgMyJtrxX/7LAIAA+QHzdRVpw9wvbnZ+jyprBYPGlSxRlsxQ50O+cf+767NULe0eliP
	 OCfoCaYTbh0ZDIVWbjP25haETk33C7W2EU5kncWy7L5148DPVBX2w0CxCm0vgmIwrAiw+qB/7XBz
	 /iEPYIctV8jhtLVcbU7jiuCOZnn8aHtotmy3YM80TrDlYXvsXayKSKLJCn2SbcOZvjCVA1qIEuM2
	 TIbc1UGy8J8aT9c6PMVuzaGg3UPWTNmD7x3XpFS4Qi+M5xHLr41sdi8z7rLp354W+8zdmZflxhVy
	 HecJUmcVvSDVZEYqLsdbkrmIzZQeFHd0hZUzFk1Ho++oi1/l/TfqXzxYGxYBOUHqo6fgAboksyv4
	 RYfnibhDHaspt43Y82WmuaeIsD6CojdSw/fYRM0yRyh30o8DKG1deYfyosMj0xti90m8KGEk0hi0
	 fZoDTHAdxpJd2bpcJI5GgY/7bvNKPmqVeRs1o851AHnYcAGRKPoVjqKpz73JEPXmsCtrVekQ==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Shuai Liu <847807867@qq.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	syzbot+5e630048345c54c4d7f4@syzkaller.appspotmail.com
Subject: [PATCH] jfs: fix UAF of log in remount-ro path
Date: Sun,  6 Dec 2026 14:21:00 +0800
X-OQ-MSGID: <20261206062100.2040137-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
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

Remounting read-only closes the log via jfs_umount_rw(), and for
inline logs lmLogClose() frees it, while in-flight transactions may
still hold on to the log pointer.  A transaction that has begun but
not yet reached lmLog() is invisible to jfs_flush_journal(), which
only drains log->cqueue and log->synclist; such a transaction later
dereferences the freed log in lmLog(), resulting in a
slab-use-after-free, as reported by syzbot.

Extend txQuiesce() to block until log->active drops to zero: txEnd()
wakes log->syncwait when the last transaction completes with
log_SYNCBARRIER set.  Call it from jfs_umount_rw() before flushing
and closing the log.  An inline log is private to its mount, so no
txResume() is needed; external logs are shared between mounts and are
not freed by lmLogClose(), so they are left untouched.

This also closes the same window in the freeze path, which uses
txQuiesce() followed by lmLogShutdown().

Reported-by: syzbot+5e630048345c54c4d7f4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=5e630048345c54c4d7f4
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 fs/jfs/jfs_txnmgr.c | 11 +++++++++++
 fs/jfs/jfs_umount.c |  9 +++++++++
 2 files changed, 20 insertions(+)

diff --git a/fs/jfs/jfs_txnmgr.c b/fs/jfs/jfs_txnmgr.c
index 083dbbb0c3268..3a4e5defabb10 100644
--- a/fs/jfs/jfs_txnmgr.c
+++ b/fs/jfs/jfs_txnmgr.c
@@ -2855,6 +2855,17 @@ void txQuiesce(struct super_block *sb)
 	}
 	TXN_UNLOCK();
 
+	/*
+	 * Block until all in-flight transactions complete.  txEnd()
+	 * wakes this wait queue when the last transaction completes
+	 * with log_SYNCBARRIER set.
+	 */
+	set_bit(log_SYNCBARRIER, &log->flag);
+	TXN_LOCK();
+	while (log->active)
+		TXN_SLEEP(&log->syncwait);
+	TXN_UNLOCK();
+
 	/*
 	 * We may need to kick off the group commit
 	 */
diff --git a/fs/jfs/jfs_umount.c b/fs/jfs/jfs_umount.c
index 18569f1eaabdb..6683ebf67a2d9 100644
--- a/fs/jfs/jfs_umount.c
+++ b/fs/jfs/jfs_umount.c
@@ -136,6 +136,15 @@ int jfs_umount_rw(struct super_block *sb)
 	if (!log)
 		return 0;
 
+	/*
+	 * lmLogClose() frees the log for inline logs, while in-flight
+	 * transactions may still hold on to the log pointer.  Quiesce
+	 * them first.  External logs stay alive for other mounts and
+	 * must not be quiesced without a matching txResume().
+	 */
+	if (test_bit(log_INLINELOG, &log->flag))
+		txQuiesce(sb);
+
 	/*
 	 * close log:
 	 *
-- 
2.43.0

