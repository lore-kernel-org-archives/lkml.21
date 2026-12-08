Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761463;
	b=qhst5n5Obp2DxoylRTx033vK+TpotXNFVQpgot4XEy9nJ584ixCnCe8UcgBYHn8MfRsl
	 w7j6CMJiynYt1lTrkIE7hJQrurXzDPoubQ40TGxu4iK8gePSmKMVU4vUUctK1Ko0wg8A5
	 iK4GAtlco5mpjE/CFS+kJXhIwVCo9r2gCgvlmjm2twndepZSr94wixNol9xsvuxh+Ty6o
	 3YWqfHF5Atz07Zw42Ps/IW/IUBJsuW27PQ//bCAqIQkt6kgz/9YZTs9+k48A0p+9M8Blf
	 1TbYYE48xWuvyawYP0ZhAc2wNumyrpM9P/8tqAxEDd1/HoqshWZZMvbpnuGFY3Sbwug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761463;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=vk/ObdzSzT72PJAE0XYS/9WMMb52IdtVFOXlnuEP2+Q=;
	b=CVRDEFFM7/3dcOsFVaS7W5SWsO02LnEfQzLiaIoCgePnLxpsvE7bXYK185uVlxPLr5f3
	 f3PGYa3GSaof3Zxxd8zyKUPH/hQVkZKVvQCcJaDexbQnqDT0PA7l1RjZG2f8VIGq384a5
	 TNQZVVwAvHTpJfDF4l/+Q3NB22mOl103YZXoTW48RuvIh5OePaiHBnsRVURuIZlbCLN0T
	 T+K5BZfSUKKmHe+58YJqLzOT+06FqgNU/mKwy1Pz6yLuuVeBDpPsKj9be0BWIlVpSmlw/
	 TwAYw5EmK7fmVcSn/i9K7zzLptcvAHw1O5WfsL0YIQk9Pf+IN59xR+ZUfwEAyZQwRfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b="F/g+Cx/B";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iyag4iUI;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B44606A697
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B44606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=F/g+Cx/B;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iyag4iUI
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 0FC4EEC1419
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:24:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Tue, 08 Dec 2026 15:24:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm1; t=1796761460;
	 x=1796847860; bh=vk/ObdzSzT72PJAE0XYS/9WMMb52IdtVFOXlnuEP2+Q=; b=
	F/g+Cx/B7UkIPhTQ8rLyTdQgc187HYgO53FUM/+3Z5RaJB5KApH4uDUkD1U9usTa
	Cmrl5NtAGKiXFCX8SRUTZ78TI4XwwHS5t5ALYR+BQTml3TdvwyNGLly0HW+TKW8U
	FfBoagxwZ0va5mwKugYp5KZmMn+WatXynFKFzXRbIHeYumP7Dj9UWf4k7IvH+prj
	ZLy5MjhH1bzoUdZtMqKZtZD4S+nAgHRnb+vzX75WW9FwlX0Xb2tZb1Rx2Gt/5nEd
	wBdFB9URabu/ZHtkPfJi4bAqRM3sa5eKyBbgZtSITg5Ob+yjiGIje0ZOEZCFS8nh
	iIn1Z3wYbJlwylPSmnGDNg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796761460; x=1796847860; bh=v
	k/ObdzSzT72PJAE0XYS/9WMMb52IdtVFOXlnuEP2+Q=; b=iyag4iUIpStRIC9C3
	JAkd3QI9MznT9LtAp/vMJIHUEg9Tx9nATVnlG5Al5pPLiIRsCyu1TK2EenYiIZqV
	8U3OUzubVlrfY2Kq7kzOB1A97pamt+wKlbmqgAGCUlmO+ftK6/sNFqTZ2W09Fxrp
	8lPjORpaibcaXoGucI3l69oPr1s3p5b56UfU014kMCbSIx6iWDRln5NjIJtCsNV+
	hGwSn40z2IpWb6K7iTJj6SEsAX3zmK3Y4/dSRXTM9Nz+MPQVwsW1PwNJAHQrbuMl
	UM9VUh7LCGCByQ3KmA38AOPg9wKdoWXbQ/+AitPlmX02zKiTHr0mpkBBZB5skgpY
	Z1OkA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796761460; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:FOamxOkDUEfN04JJe8qyk8DTQ9mDHZVBNT3hyWfB3RXeSdi
	bDZHaPVDy48NngxdQeBc5BI4If68f1KDcw8rbfVvTFaiQPPXG3az6PB8bW3W7MAi
	5EZFGqS5BRFTGiudaH3Y15sfu6ZGRGJApfjBk2uP5yA8ScPMz3qVkdeBxjkW/Krv
	ugxq/+YBXJKFV2htxuEKXx84I7WTb2uCpQcSPvP0kc+Lasf/prHgUVsOx+uHSXec
	R32u2EebpTPlZL1geSuLxAPF4f6J6PRpSuDYuJVQR0hBZJeAKC1DiHJu12aH5vnX
	ZxMbiwsyWzVA3R/+z6C8r1csFXwX5/xR2GY5BXQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:iNaNPzVH1ccLO5yXOw33+gFVjJrbr/AwKVIiEVV9KK4=:hBjbWc19EORZgs/wb7ibGEjovSbPylhQ24j1ga0875Y=;
X-ME-Sender: <xms:c2cYa-WHsGNXACOU8Ov_CgWx_9FJdiKzEtLiTTIjqHC9DzhJ9xNszw>
    <xme:c2cYaxiv_Y_fAo9R54YRwPgE-nOujpFa0Te6r7GwnUGZpGMQt_OEnZ6Is9Mlltqke
    Q4ZZPjeZChy8UOaooWFGTxY90q5Q7_o-z8UyOaNgDC6FC-xbSo>
X-ME-Received: <xmr:c2cYa4CIlfCXAzO9pmHsJNJJP0DlRLbHhTZvIsY7B8HOKe02hXCjOPL6S6W9gUtkmKe12K0ciUp4P-4jP8FfnORr9Z5ak8Y>
X-ME-Proxy-Cause: dmFkZTENVbimSjXClXdmc7E0mF8YUzfLxPvEhVtINj/wh5xXIQx7mAVBDj6Tguep71e5WP
    ohxQ+BXxL7xGWJgG2Z5E+ngv11edyyvg/PpLeI0MIf76urgVQMBAPxNTPTN8M2gpH80pU1
    J6/qR5C4NPnv3OUzeeGRGlxu68qDqJ9zxcB32nonX+IgS+XY6PItXGfQ8PuHFnjvg0sAp5
    pz81xMKRvc83522ueHSO98KtzH3bCc1JfXQulNbXk91e2FjM/tlCtJ05/GX5m5k+CeZZH9
    oEqyCBSWXyU6tWVyr4EHmVOqrubYC7rzvsfGqxSBB332rAy9uEDLc+aPU8jBXr4jsiEQsh
    qEDqqzLlaFeFq72inAPFYFBzHGdXjMOg3lLD/552nbiQxNmWYyyo+LqS/T5M+KPKwLIOhP
    R+KyxKHQsqUshCToZyW7Y7Pt9WK8vjnzuNKin270umsehHdH0Ej8AZJL3flYbgMDset9bS
    Ml6EHd+BVAIqPlrSMubDr/+BHJ80IOjaLj8f3xu6P5OqquHa1l2JwS1M/C3awEZy4jpw+q
    W2lAWxFKD6w+2etx0p6BgY35G9SNELj3tTQLQADTFe2Flb7CJZ4aricTSrpO0ca4vpk3LX
    UTF6UarRjQw3EltR1x6zfWOhPy44hz/N6m6iNfm+kcESSjX0l9negHtJ0HXQ
X-ME-Proxy: <xmx:c2cYa6efwwa4lgCTBYFl-k9RVgtxSZ23j92Gfe9e7enbiSeRQyN2ZQ>
    <xmx:c2cYa4f500OjG1VcxMsGoleTCwdmyZd9jPojiaQ7TO13Es6Zg9t-pg>
    <xmx:c2cYa2h1jy-M7Bnfb7KPCvXQOcX4qNpCEhqvoSutp25tXw3hvOr2_w>
    <xmx:c2cYa8R2b56zgoR9Jt4ITneH8xEKYYX09eO_NjxeQNCyru0AreYLVQ>
    <xmx:dGcYa9kmi5hh_2n7P7zD2w8fHdhgtFJ1NodSb2FCKBFeV2FvorDW3pta>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 15:24:19 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 3/7] afs: don't unhash/rehash dentries during unlink/rename
Date: Wed,  9 Dec 2026 07:23:06 +1100
Message-ID: <20261208202401.4038405-4-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261208202401.4038405-1-neilb@ownmail.net>
References: <20261208202401.4038405-1-neilb@ownmail.net>
Reply-To: NeilBrown <neil@brown.name>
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

From: NeilBrown <neil@brown.name>

afs needs to block lookup of dentries during unlink and rename.
There are two reasons:
1/ If the target is to be removed, not silly-renamed, the subsequent
   opens cannot be allowed as the file won't exist on the server,
   but they shouldn't fail until the unlink/rename completes.
2/ If the rename source is being moved between directories a lookup,
   particularly d_revalidate, might change ->d_time asynchronously
   with rename changing ->d_time with possible incorrect results.

afs currently unhashes the dentry to force a lookup which will wait on the
directory lock, and rehashes afterwards.  This is incompatible with
proposed changed to directory locking which will require a dentry to
remain hashed throughout rename/unlink/etc operations.

This patch copies a mechanism developed for NFS but uses the new
DCACHE_PRIVATE flag rather then ->d_fsdata.  DCACHE_PRIVATE is given
the private name DCACHE_BLOCKED within afs.

The flag is set when lookups and revalidates must be blocked.
d_revalidate checks for this flag and waits for it to become be cleared.

->d_lock is used to ensure d_revalidate never updates the time stamp in
->d_fsdata while DCACHE_BLOCKED is set.  It also avoids updating the
timestamp if the d_parent has changed.

For a ref-walk, ->d_lock provides all needed sequencing.  It is taken in
__d_lookup() to increment the refcount and is held by afs when checking
the refcount and setting DCACHE_BLOCKED.  d_revalidate() is called after
__d_lookup() so it will see DCACHE_BLOCKED if needed without any extra
barrier.

For RCU-walk, d_revalidate() is called before refcount is incremented,
so as well as setting DCACHE_BLOCKED we must
write_seqcount_invalidate(&dentry->d_seq).
If d_revalidate is called before that write_seqcount_invalidate(),
then the RCU-walk will be retried as ref-walk.  If it is called
after, then DCACHE_BLOCKED will be seen.

The unlocking in afs_rename_edit_dir() is not needed.  It was previously
needed because it would not be safe to d_rehash() after calling
d_move().  But now that we don't use d_rehash() that is not a concern.
afs_rename_put() is always called and is sufficient for all rename
unlocking.

For rename, we can clear DCACHE_BLOCKED in afs_rename_put() as that will
certainly be called.  For unlink, afs_unlink_put() might not be called
if op->ops is updated to afs_fetch_status_operation, so DCACHE_BLOCKED
must be cleared in afs_unlink().

Previously d_rehash() was avoided when unlink returned -ENOENT.  So now
we must d_drop() in that case.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/afs/dir.c      | 114 ++++++++++++++++++++++++++++++++--------------
 fs/afs/internal.h |   5 +-
 2 files changed, 80 insertions(+), 39 deletions(-)

diff --git a/fs/afs/dir.c b/fs/afs/dir.c
index 75f8f70cfeff..dc3f22735709 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -49,6 +49,16 @@ static int afs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 static int afs_dir_writepages(struct address_space *mapping,
 			      struct writeback_control *wbc);
 
+/*
+ * This is set to stop d_revalidate looking at, and possibly changing,
+ * ->d_fsdata (a timestamp) on a dentry which is being moved between
+ * directories, and to block lookup and possible open() for a dentry
+ * that is being removed without silly-rename.
+ * When set to block open()s, we also invalidate ->d_seq.
+ * When set only to protect ->d_fsdata, we don't need to invalidate ->d_seq.
+ */
+#define DCACHE_BLOCKED DCACHE_PRIVATE
+
 const struct file_operations afs_dir_file_operations = {
 	.open		= afs_dir_open,
 	.release	= afs_release,
@@ -1031,6 +1041,12 @@ static int afs_d_revalidate_rcu(struct afs_vnode *dvnode, struct dentry *dentry)
 	if (!afs_check_validity(dvnode))
 		return -ECHILD;
 
+	/* Is a rename/unlink is pending?  If not we need to see any
+	 * updates made before it completed, so use "acquire".
+	 */
+	if (smp_load_acquire(&dentry->d_flags) & DCACHE_BLOCKED)
+		return -ECHILD;
+
 	/* We only need to invalidate a dentry if the server's copy changed
 	 * behind our back.  If we made the change, it's no problem.  Note that
 	 * on a 32-bit system, we only have 32 bits in the dentry to store the
@@ -1079,6 +1095,11 @@ static int afs_d_revalidate(struct inode *parent_dir, const struct qstr *name,
 	if (IS_ERR(key))
 		key = NULL;
 
+	/* Wait for rename/unlink to complete */
+wait_for_rename:
+	wait_var_event(&dentry->d_flags,
+		       !(smp_load_acquire(&dentry->d_flags) & DCACHE_BLOCKED));
+
 	/* validate the parent directory */
 	ret = afs_validate(dir, key);
 	if (ret == -ERESTARTSYS) {
@@ -1158,7 +1179,14 @@ static int afs_d_revalidate(struct inode *parent_dir, const struct qstr *name,
 	}
 
 out_valid:
-	dentry->d_fsdata = (void *)(unsigned long)dir_version;
+	spin_lock(&dentry->d_lock);
+	if (dentry->d_flags & DCACHE_BLOCKED) {
+		spin_unlock(&dentry->d_lock);
+		goto wait_for_rename;
+	}
+	if (dentry->d_parent->d_inode == parent_dir)
+		dentry->d_fsdata = (void *)(unsigned long)dir_version;
+	spin_unlock(&dentry->d_lock);
 out_valid_noupdate:
 	key_put(key);
 	_leave(" = 1 [valid]");
@@ -1530,20 +1558,12 @@ static void afs_unlink_edit_dir(struct afs_operation *op)
 	fscache_end_operation(&cres);
 }
 
-static void afs_unlink_put(struct afs_operation *op)
-{
-	_enter("op=%08x", op->debug_id);
-	if (op->unlink.need_rehash && afs_op_error(op) < 0 && afs_op_error(op) != -ENOENT)
-		d_rehash(op->dentry);
-}
-
 static const struct afs_operation_ops afs_unlink_operation = {
 	.issue_afs_rpc	= afs_fs_remove_file,
 	.issue_yfs_rpc	= yfs_fs_remove_file,
 	.success	= afs_unlink_success,
 	.aborted	= afs_check_for_remote_deletion,
 	.edit_dir	= afs_unlink_edit_dir,
-	.put		= afs_unlink_put,
 };
 
 /*
@@ -1588,11 +1608,13 @@ static int afs_unlink(struct inode *dir, struct dentry *dentry)
 		afs_op_set_error(op, afs_sillyrename(dvnode, vnode, dentry, op->key));
 		goto error;
 	}
-	if (!d_unhashed(dentry)) {
-		/* Prevent a race with RCU lookup. */
-		__d_drop(dentry);
-		op->unlink.need_rehash = true;
-	}
+	dentry->d_flags |= DCACHE_BLOCKED;
+	/*
+	 * As RCU-walk calls d_revalidate() before incrementing d_count
+	 * it may have already run.  We need to invalidate d_seq so
+	 * legitimize_path() will trigger a retry.
+	 */
+	write_seqcount_invalidate(&dentry->d_seq);
 	spin_unlock(&dentry->d_lock);
 
 	op->file[1].vnode = vnode;
@@ -1603,6 +1625,13 @@ static int afs_unlink(struct inode *dir, struct dentry *dentry)
 	afs_begin_vnode_operation(op);
 	afs_wait_for_operation(op);
 
+	if (afs_op_error(op) == -ENOENT)
+		d_drop(dentry);
+	spin_lock(&dentry->d_lock);
+	store_release_wake_up(&dentry->d_flags,
+			      dentry->d_flags &~ DCACHE_BLOCKED);
+	spin_unlock(&dentry->d_lock);
+
 	/* If there was a conflict with a third party, check the status of the
 	 * unlinked vnode.
 	 */
@@ -1899,11 +1928,6 @@ static void afs_rename_edit_dir(struct afs_operation *op)
 
 	_enter("op=%08x", op->debug_id);
 
-	if (op->rename.rehash) {
-		d_rehash(op->rename.rehash);
-		op->rename.rehash = NULL;
-	}
-
 	fscache_begin_write_operation(&orig_cres, afs_vnode_cache(orig_dvnode));
 	if (new_dvnode != orig_dvnode)
 		fscache_begin_write_operation(&new_cres, afs_vnode_cache(new_dvnode));
@@ -2023,11 +2047,18 @@ static void afs_rename_exchange_edit_dir(struct afs_operation *op)
 static void afs_rename_put(struct afs_operation *op)
 {
 	_enter("op=%08x", op->debug_id);
-	if (op->rename.rehash)
-		d_rehash(op->rename.rehash);
+	if (op->rename.unblock) {
+		spin_lock(&op->rename.unblock->d_lock);
+		store_release_wake_up(&op->rename.unblock->d_flags,
+				      op->rename.unblock->d_flags &~ DCACHE_BLOCKED);
+		spin_unlock(&op->rename.unblock->d_lock);
+		op->rename.unblock = NULL;
+	}
+	spin_lock(&op->dentry->d_lock);
+	store_release_wake_up(&op->dentry->d_flags,
+			      op->dentry->d_flags &~ DCACHE_BLOCKED);
+	spin_unlock(&op->dentry->d_lock);
 	dput(op->rename.tmp);
-	if (afs_op_error(op))
-		d_rehash(op->dentry);
 }
 
 static const struct afs_operation_ops afs_rename_operation = {
@@ -2135,7 +2166,11 @@ static int afs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		op->ops		= &afs_rename_noreplace_operation;
 	} else if (flags & RENAME_EXCHANGE) {
 		op->ops		= &afs_rename_exchange_operation;
-		d_drop(new_dentry);
+		/* Block revalidate on new_dentry until rename completes */
+		spin_lock(&new_dentry->d_lock);
+		new_dentry->d_flags |= DCACHE_BLOCKED;
+		op->rename.unblock = new_dentry;
+		spin_unlock(&new_dentry->d_lock);
 	} else {
 		/* If we might displace the target, we might need to do silly
 		 * rename.
@@ -2148,15 +2183,10 @@ static int afs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		 * and becomes the new target.
 		 */
 		if (d_is_positive(new_dentry) && !d_is_dir(new_dentry)) {
-			/* To prevent any new references to the target during
-			 * the rename, we unhash the dentry in advance.
-			 */
-			if (!d_unhashed(new_dentry)) {
-				d_drop(new_dentry);
-				op->rename.rehash = new_dentry;
-			}
 
+			spin_lock(&new_dentry->d_lock);
 			if (d_count(new_dentry) > 2) {
+				spin_unlock(&new_dentry->d_lock);
 				/* copy the target dentry's name */
 				op->rename.tmp = d_alloc(new_dentry->d_parent,
 							 &new_dentry->d_name);
@@ -2174,8 +2204,21 @@ static int afs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 				}
 
 				op->dentry_2 = op->rename.tmp;
-				op->rename.rehash = NULL;
 				op->rename.new_negative = true;
+			} else {
+				/*
+				 * To prevent any new references to the
+				 * target during the rename, we set
+				 * DCACHE_BLOCKED which afs_d_revalidate
+				 * will wait for.  d_lock ensures
+				 * d_count() and DCACHE_BLOCKED are
+				 * consistent, and d_seq ensure RCU-walk
+				 * is retried.
+				 */
+				new_dentry->d_flags |= DCACHE_BLOCKED;
+				write_seqcount_invalidate(&new_dentry->d_seq);
+				op->rename.unblock = new_dentry;
+				spin_unlock(&new_dentry->d_lock);
 			}
 		}
 	}
@@ -2186,10 +2229,11 @@ static int afs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	 * d_revalidate may see old_dentry between the op having taken place
 	 * and the version being updated.
 	 *
-	 * So drop the old_dentry for now to make other threads go through
-	 * lookup instead - which we hold a lock against.
+	 * So block revalidate on the old_dentry until the rename completes.
 	 */
-	d_drop(old_dentry);
+	spin_lock(&old_dentry->d_lock);
+	old_dentry->d_flags |= DCACHE_BLOCKED;
+	spin_unlock(&old_dentry->d_lock);
 
 	ret = afs_do_sync_operation(op);
 	if (ret == -ENOTSUPP)
diff --git a/fs/afs/internal.h b/fs/afs/internal.h
index 7cea5ba0d20d..578fe7d35ab4 100644
--- a/fs/afs/internal.h
+++ b/fs/afs/internal.h
@@ -901,10 +901,7 @@ struct afs_operation {
 			struct afs_symlink *symlink;
 		} create;
 		struct {
-			bool	need_rehash;
-		} unlink;
-		struct {
-			struct dentry	*rehash;
+			struct dentry	*unblock;
 			struct dentry	*tmp;
 			unsigned int	rename_flags;
 			bool		new_negative;
-- 
2.50.0.107.gf914562f5916.dirty

