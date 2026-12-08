Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761465;
	b=3UYngPC5e0mGLQSyP26Sq/lMeZhT0hrp/Wx+M5ZqBB1SCJn/KhxGuKUCUm2wubltUBmi
	 javocSViK+PARoS03CfjPqBnV+OO4o2UtrAA+Fn6l/X7Cvnnm8LXc89ih/CYIQiV8vJ8L
	 erWqI8u4Bj2CB7hcv+tJFeStXi0PMU/sn46wXVI68YtIvY+u+28f0P3m1kxNgC69IDwZX
	 T1Rk7L6++U9ZWCbTlnZ6tPKLabUgfRtreJMZt0UIKfSj6nMjdBrMvgnGUEcFSoJG3eGg/
	 dMl9znkRtW/94/S7/MjIFhQ/ken30fGmLmR1fHq9Q6lcNhHnPJVqepaGi2vRx+1zl4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761465;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=mAxprCpbf9H7XPWXmgMsJx1rCz7TBqhwQG4LJC09JBY=;
	b=hnXFIVZPAnRqClfPDZDLdnWJkyJxa/xKaMD499f+vUUHFZwXpsxM/f9I6vFqLM29TRcf
	 x8pzewIIQv3OMSeKEeiXpe/MUOpwmJ5BuaWHP5QjwnI72/YS/sRDE9m/f+cnLKYQTJJoK
	 wkRevyIkmoqDd0bthjib+Ha+dZosX410ZDdZvAoAHTKKpyZHBAXjaCWZHMaDmAEKwnnNn
	 yntjbA34sFJx8QJmFbA8ua1ybgrqabxCo1nj5iCW5ooSrVB65QMfzfswWBz63XfqK6dbD
	 Z0pKS4ohKwsFGAgSkltyccj5GkiTqpX4J/KuZXtFFoF0TkTW/z6Kx7PUZcymYc0n5uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=PvDEqSa0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=i1FefICa;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ADE606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07ADE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=PvDEqSa0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=i1FefICa
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 2E5B2EC1444
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:24:23 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Tue, 08 Dec 2026 15:24:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm1; t=1796761463;
	 x=1796847863; bh=mAxprCpbf9H7XPWXmgMsJx1rCz7TBqhwQG4LJC09JBY=; b=
	PvDEqSa0gO2Z1obCknBJPsm3XLwDpO0Jjm7LptkS6Nf2jt2rlLsgntl2m2+ymZHE
	Sa1OvTzzDs80ZMxg6ehMIu/FKNX/Rs/XG0jyBELsLNu7taas6hkIPcGk4PRwwn1y
	cDZiB8/yA7qEc6bDeNfpAuWfXtumxb1uRcSAy/UThUfSaI1jDzxMkrMpCeaJ/4S6
	KLnRMqtJScFbmZK9melVqivusC3IOMFO6XL9VsiJyYB92uBIGlm8Nn22BnL/c/Av
	fLkn5GN5t0r35391+zruiUN7z0wb7jAZvJzmwAFsVUZOBRVxDvA0wOvo9gkWroP/
	0E1ii+LxpSAuV8WQ8m3yZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796761463; x=1796847863; bh=m
	AxprCpbf9H7XPWXmgMsJx1rCz7TBqhwQG4LJC09JBY=; b=i1FefICaz7F9liogs
	tnQs1L0r7JaLwqKoleMCzBFi3aOrvdsPYkC6NuItCswIBJ2Zvce3o56jeC20DPbl
	COYGXa+9QN1VpKk9YrmmRDB2Ca1Ghbfvgn5STpbiK6rRSf2b4XHEPwzJyCIUHtlX
	OFgqx0GObFUzkRGye6HMGRtbdXWZCt/U9AafbYK2vMkx2w5iG2Va/bsZaTzVB8Rw
	Mt1fU3zp6t8r4mPqvThwir1jC0FkWlOi/swTiabYp7EnkFrTzOlRxjT/jGIksuLw
	sEEAoBqIeadVo/OKU8reFUpkhCfvrIZA0sN9aC6Wpxdc5BUXKD650bsbAku1p9RG
	B4E3A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796761463; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:hHOLKXNY6Yz5r6c2wvMdiJWSfats9HboE59z7eRMdtcakFT
	YFaPkB7GdTt/HEzv3KI1faxzxylvzcTYRxuySMVU/nM93Rb77o94kaRLVKVDoIxj
	pK58BaUA3V8AMbbwm01saPshT5Z1tr8x+eLG2U74tIfeJEnlWp1BcgE+rS25hYs7
	qau25Cv/noivCfAUkHuIZQvKGxx6kwiFxv2+pjiO/DQ2nNWl5psfLiwUJH14DMeT
	9Whx8BPa5ztvr3rt2nNeOY7CtyC4Wha5lLw+0D9zZvl3UvNGcc/LZsk6RViTo8TO
	ICVmIlAoAYbeMqSfjGxoJ+jmVMtGn84OU93pyfQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:ZUHOyJ+WgLzllxpOOqi5IVXbN45ycfp8lo67H1RX4KM=:n9TV5/h3x6OdJxvzEetgnNLOvvdZjyHgtN7URjs/Sw0=;
X-ME-Sender: <xms:d2cYa4vS3qtDqGaQmoVb8S0FA0P0KcOMMsttcZnLJqjCVsBJUxhXlg>
    <xme:d2cYa8abzKcof3m6oGteJBzk--O6LnLWrv4HZmZHeXi9-izxUyiiQEzjn23Ctb_SE
    b0yumoIgNN_M3xy7HsHoEZv38tyEKsT74I9SSSH2tgacfq2E2YE>
X-ME-Received: <xmr:d2cYa5aivBDOqNIG3vWRJrvLvxj0wBTmPSGQZBjPaShV2dhHkqg1KreT--ooHdJf0m2DMxxI8axyAqc5bQUYZvdsLlrb-Yo>
X-ME-Proxy-Cause: dmFkZTENVbimSjXClXdmc7E0mF8YUzfLxPvEhVtINj/wh5xXIQx7mAVBDj6Tguep71e5WP
    ohxQ+BXxL7xGWJgG2Z5E+ngv11edyyvg/PpLeI0MIf76urgVQMBAPxNTPTN8M2gpH80pU1
    J6/qR5C4NPnv3OUzeeGRGlxu68qDqJ9zxcB32nonX+IgS+XY6PItXGfQ8PuHFnjvg0sAp5
    pz81xMKRvc83522ueHSO98KtzH3bCc1JfXQulNbXk91e2FjM/tlCtJ05/GX5m5k+CeZZH9
    oEqyCBSWXyU6tWVyr4EHmVOqrubYC7rzvsfGqxSBB332rAy9uEDLc+aPU8jBXr4jsiEQKG
    Q2CeslDez+F1KNCDkOomU5zIHmQMr4edj3yiCpYVwlry7jJHWg6y2pBDkzyxHm3UjaOr4q
    JWiQbu2ipqTFqFosYfnlYIhaqMeoH897b2b+f1Ztvu3I9QsegrCPM60Si+BZGdIqkKhTDu
    H9aIAiFiIS7UT4BpqcQzkw5X0bXlt77z9StqOzBV4sCsMdNkte8PQlxyK6xWPD4gspP4+a
    Z11JHHAlbZ3s9NKfYoAjtdCNWN2Bm3Bm6CranI7ycFD51eTqqIIvKDW+kkOp7O6EbPZUJq
    YS8WyO82XDWnoXY8M0GYmGJGxWh7kGTXJqO+j4iEfhdK0RdB5HFQXEnFYyTg
X-ME-Proxy: <xmx:d2cYawV_IfnOlpm9d7syet3l6PKMMUv97P3B-8CCK9KvXiDcFYwB_w>
    <xmx:d2cYa42IIjvLF3ojEVv9bCdt8lhi8fBXxU1o8MHr01xoXCFL6Tdr3A>
    <xmx:d2cYa_a-CR4F9HC-gmR7Dxc2EYwu8vfNOp3E7MBZkeLPk87g3sEvsg>
    <xmx:d2cYazpcfvlc35S90ABYPGp-wNIsXCy8jSau7L4C5H00-KLr8JBiEw>
    <xmx:d2cYa7eZt1QLkZtbZf8pGCXxAJL6Mos3Eo_WmfpOilBD3IKg6XmjI2vP>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 15:24:22 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 4/7] afs: use d_splice_alias() in afs_vnode_new_inode()
Date: Wed,  9 Dec 2026 07:23:07 +1100
Message-ID: <20261208202401.4038405-5-neilb@ownmail.net>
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

As afs supports the fhandle interfaces there is a theoretical possibility
that the inode created for mkdir could be found by open_by_handle_at()
and given a dentry before d_instantiate() is called.  This would result
in two dentries for the one directory inode, which is not permitted.

So this patch changes afs_mkdir() to use d_splice_alias() and to
return the alternate dentry from ->mkdir() if appropriate.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/afs/dir.c      | 27 ++++++++++++++++++++++-----
 fs/afs/internal.h |  1 +
 2 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/fs/afs/dir.c b/fs/afs/dir.c
index dc3f22735709..154fb970d361 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -1259,7 +1259,7 @@ void afs_check_for_remote_deletion(struct afs_operation *op)
 /*
  * Create a new inode for create/mkdir/symlink
  */
-static void afs_vnode_new_inode(struct afs_operation *op)
+static struct dentry *afs_vnode_new_inode(struct afs_operation *op)
 {
 	struct afs_vnode_param *dvp = &op->file[0];
 	struct afs_vnode_param *vp = &op->file[1];
@@ -1276,7 +1276,7 @@ static void afs_vnode_new_inode(struct afs_operation *op)
 		 * the new directory on the server.
 		 */
 		afs_op_accumulate_error(op, PTR_ERR(inode), 0);
-		return;
+		return NULL;
 	}
 
 	vnode = AFS_FS_I(inode);
@@ -1287,16 +1287,28 @@ static void afs_vnode_new_inode(struct afs_operation *op)
 		afs_init_new_symlink(vnode, op);
 	if (!afs_op_error(op))
 		afs_cache_permit(vnode, op->key, vnode->cb_break, &vp->scb);
-	d_instantiate(op->dentry, inode);
+	return d_splice_alias(inode, op->dentry);
 }
 
 static void afs_create_success(struct afs_operation *op)
 {
+	struct dentry *ret;
+
 	_enter("op=%08x", op->debug_id);
 	op->ctime = op->file[0].scb.status.mtime_client;
 	afs_vnode_commit_status(op, &op->file[0]);
 	afs_update_dentry_version(op, &op->file[0], op->dentry);
-	afs_vnode_new_inode(op);
+	ret = afs_vnode_new_inode(op);
+	if (IS_ERR(ret)) {
+		afs_op_set_error(op, PTR_ERR(ret));
+		ret = NULL;
+	}
+	if (ret)
+		afs_update_dentry_version(op, &op->file[0], ret);
+	if (op->create.ret)
+		*op->create.ret = ret;
+	else
+		dput(ret);
 }
 
 static void afs_create_edit_dir(struct afs_operation *op)
@@ -1343,6 +1355,7 @@ static struct dentry *afs_mkdir(const struct mnt_idmap *idmap, struct inode *dir
 {
 	struct afs_operation *op;
 	struct afs_vnode *dvnode = AFS_FS_I(dir);
+	struct dentry *alias = NULL;
 	int ret;
 
 	_enter("{%llx:%llu},{%pd},%ho",
@@ -1363,11 +1376,15 @@ static struct dentry *afs_mkdir(const struct mnt_idmap *idmap, struct inode *dir
 	op->dentry	= dentry;
 	op->create.mode	= mode;
 	op->create.reason = afs_edit_dir_for_mkdir;
+	op->create.ret	= &alias;
 	op->mtime	= current_time(dir);
 	op->ops		= &afs_mkdir_operation;
 	ret = afs_do_sync_operation(op);
 	afs_dir_unuse_cookie(dvnode, ret);
-	return ERR_PTR(ret);
+	if (ret)
+		return ERR_PTR(ret);
+	else
+		return alias;
 }
 
 /*
diff --git a/fs/afs/internal.h b/fs/afs/internal.h
index 578fe7d35ab4..6690df4f092a 100644
--- a/fs/afs/internal.h
+++ b/fs/afs/internal.h
@@ -899,6 +899,7 @@ struct afs_operation {
 			int	reason;		/* enum afs_edit_dir_reason */
 			mode_t	mode;
 			struct afs_symlink *symlink;
+			struct dentry **ret;
 		} create;
 		struct {
 			struct dentry	*unblock;
-- 
2.50.0.107.gf914562f5916.dirty

