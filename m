Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761468;
	b=Sy9c1v3Bj3EdJOgw9XERWGwOeSfp1dwBJ5bpSTdSF5E95RsYQ8e/SE6jKOGO1d1on8ho
	 qEwoCZKP2PhT5xtpWr4UaoLZxJU2Yi+wfb/W97/7u0unJQnLLpCytPqcg4//cLk/5jF21
	 ejDiqdkBUydJtkEL10Y3qApEHkLyt3rskbROdpBsy6UWgITzR5806BbWRjAJSdPfkvTMT
	 QyLx1xtkyqR3j2Pi4CvkHTqt77Hxh2dYCd1xEQP9+dMrCF5fEKZfZv3Pm8hxCb8sPM1hB
	 0eWz3DlDGzOFduOryIdIyRJ2iB2N+V0lC3wUksa8MK2v3DIp8olrfm8A0dcokjqM5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761468;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=Zzqxga53d5xsqnZpJfmSsVLanjPHo7ZfRYmGygd/LtA=;
	b=eOLOqydY8ii93wssd03741EXxT3oSHMIEeQnXWeG25QczB/y4dubrm7ut1XEoDRhf/26
	 xrpnewQ8sXJGnrd/xUsVqtgUXWymamCCZyn8gKTTtsLCZ9kLwgjEFMK/5J5PGvFb4xpcp
	 XAcXM8RkPav3XUxj+nKbsJbS1zY0zu9q7JRfbi25Nvozr3vbl5MegmPm8YHALK/bDGf4h
	 1ViANlSHcKyIB0XLL/GQMj0vZgNk2+AbJyLYVgrOMQ15w33BYAJNAAq9PDm6PENHaqTqH
	 2+Bn+u0hmuZHR8pcFlEdr8wlr8B1zDiTTlcBb6PeGbu+J2I6R7qjsiqUrzl1MAkFRnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=h9L0W4c+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="03s6qG/r";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A36606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A36606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=h9L0W4c+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=03s6qG/r
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 6B50BEC0C10
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:24:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Tue, 08 Dec 2026 15:24:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm1; t=1796761466;
	 x=1796847866; bh=Zzqxga53d5xsqnZpJfmSsVLanjPHo7ZfRYmGygd/LtA=; b=
	h9L0W4c+ut12xTq3J1hzouwgN5LJfycSS0fkm/I0D5AA5RYWVXcCa1dYYFGzGLIe
	VAFZ+3K+mCIM8CbFLL98onFYFDfbBt2O633+tbtluwOs9s7yP+jz0z86FDYaR3+i
	xkPrx+PHION10EC9n177WAD3R8E+L414p1WOMD8NYS95E17OqG8vXwPcNleTZ5eh
	PRv3+taEhl7AADS2/SwbDtVJtgKmlNE1pZ22ttCPIXTWmr2SFuQQnmfAa4ueG8Hr
	pKUBO91n9BKvmgVkYDYu/4zC2QDXyfZv9Ofo3N4VMjEKwDfdKuBrtEvG0OSp/+u0
	WS+9itrKvzDHXintmJQt8A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796761466; x=1796847866; bh=Z
	zqxga53d5xsqnZpJfmSsVLanjPHo7ZfRYmGygd/LtA=; b=03s6qG/redL6sg0JO
	VsLNGTA2piDwZpcnpMeZLMVWI0YHOjVE/qy9rF5dF/LaW0x/voU6qR+BMTi+Va7w
	8xlnarGs3nERPUFZLWpxdzrIf94+sgbTI/Ru5MjdH7zKu5XXkngpM8k379wNzJYy
	ASpubX9exBnbCugyGYzvpzlERE2nzO+yFNJoQSs1kUKa7yIaNkXCQon+8bxRI8J4
	P3me3GPW3EObc8Z/Elw0Wf2wVWENDQnVUSPYBk5ZDT3SRnHFuldqDr4hf82vLm1d
	QY0FpsHRaMP1lGy4VYpVnBq7lkqI9YYqjh2bW8ekaA/UuH07D2RlYvWFUHQ1I9R6
	RtRvQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796761466; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ERoOxudCIeUtaE6AHmerShW6xjbBKwqsln7ViUAAkI/Khbb
	OErTplIyZTCeyeSNrtj7W7ejF0IQI6qLjGdDChs/9Mwy2bZw9pyodc1shFu+1Aac
	rPNqfguTeXdvLx1/ve2oiQPy2rX+uNc86uCyCCwp+3WRHnb7iDAH2N5bf7oI/v4j
	SQarQ2+ZigyBfN2IyKzjrfBzFHjpkAsdqhQvBSjow7V0Bq7qIUPLJniFaCQh/Pfj
	Sc772fKBLmKfKH/r2FeVv2cHZ2O14jxFvS3DFbcZ6QM6Jx4SijFMJ33JwjQ4nFQ3
	iTBebuwolJcZt3btqaun4dFcdCA0tE0gR/35IRQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:gKYsZ0FEclKXAloc7LNBy1gwbrRDCo3oMILMtOIKg+k=:JQ1fFduK1KbPKAX5oUHC3oKpPD7dy0m4iZSySnokdvw=;
X-ME-Sender: <xms:emcYazV0HSg1poHN-bBpaxIIZaDYwWhbUgzEPpPNK5TW2FFgO4APgg>
    <xme:emcYaygtbkgE-3-0b17kcPHEFSLXnuXQAXkAOW4u3DWU1hsp6acZITC65PMZSHa7l
    VTJc8AregTxZUDdGyUItJZfxPIYhI4y9Nyk0IN65gvfaOhejw>
X-ME-Received: <xmr:emcYa1CVfaC6Vi6FEqJofUIiyR75x6L0LqyhA7Y3Zw2gVQVhchoPouD6e2acqx8nEYGhjCE8pKJuxAFBsuxP3bsY3B9tQik>
X-ME-Proxy-Cause: dmFkZTENVbimSjXClXdmc7E0mF8YUzfLxPvEhVtINj/wh5xXIQx7mAVBDj6Tguep71e5WP
    ohxQ+BXxL7xGWJgG2Z5E+ngv11edyyvg/PpLeI0MIf76urgVQMBAPxNTPTN8M2gpH80pU1
    J6/qR5C4NPnv3OUzeeGRGlxu68qDqJ9zxcB32nonX+IgS+XY6PItXGfQ8PuHFnjvg0sAp5
    pz81xMKRvc83522ueHSO98KtzH3bCc1JfXQulNbXk91e2FjM/tlCtJ05/GX5m5k+CeZZH9
    oEqyCBSWXyU6tWVyr4EHmVOqrubYC7rzvsfGqxSBB332rAy9uEDLc+aPU8jBXr4jsiEQe8
    q8cKzCvKPRVngIa9HDxA6xNB+BLjhvEGx4OsU0ZqZnrPO/ePMOuUiM0kUE8mgm+2H/xTWH
    CkH39+pUWzaOsPr6W3F1Ucj8Q6teiEtEgTJNzAaTScxVH9Ve9fveRcKssYpenz7V2twzFz
    jDYVK0zOQx8LskZFCPbmztTz4+8zKHUs89B8igeNa/dAY0k9BzK8ubwTHvTTGCZRYGxT0r
    liTZSuA4EIoKZZ4C+qntkDXnN6tlGqM6v49VOz9Ivqr6H80VZJXaRuR/IB2OCSppcm0YAF
    qXDgYxX3bsAwQxF1Nld0yQpPmGZb2MTFZIPLB6/KeCGoaGuBFKm9A65qtyAw
X-ME-Proxy: <xmx:emcYazf005f3SzZDLsXEE6B1XycqTLBkw71Kr5d8ZiDnGMfAkNH0-w>
    <xmx:emcYa9dagYj053kozHdrLtOtwHpj6-kHiz97Q3GMbkQA1X1PZ7O2mQ>
    <xmx:emcYa3jEj0ix5ZqWyvu6kn3oxUXfUWiH9Q2gQ4cyJizBkt3ltJH5wQ>
    <xmx:emcYa5SAWU3U2eQ4jkwzsuHUOof52JDE_OGPUleY_clzYLk7I22rGQ>
    <xmx:emcYa2m_md_A2HgnjFB07DnseXfdGALaxvCWRusiG1unNLqvQMM79e7p>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 15:24:25 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 5/7] afs: use d_alloc_trylock in afs_sillyrename()
Date: Wed,  9 Dec 2026 07:23:08 +1100
Message-ID: <20261208202401.4038405-6-neilb@ownmail.net>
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

Rather than performing a normal lookup (which will be awkward with future
locking changes) use d_alloc_trylock() to find a dentry for an
unused name, and use an open-coded lookup_slow() to see if it is free on
the server.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/afs/dir.c       |  6 ++---
 fs/afs/dir_silly.c | 56 ++++++++++++++++++++++++++++++++--------------
 fs/afs/internal.h  |  2 ++
 3 files changed, 43 insertions(+), 21 deletions(-)

diff --git a/fs/afs/dir.c b/fs/afs/dir.c
index 154fb970d361..26baf4450413 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -19,8 +19,6 @@
 #include "afs_fs.h"
 #include "xdr_fs.h"
 
-static struct dentry *afs_lookup(struct inode *dir, struct dentry *dentry,
-				 unsigned int flags);
 static int afs_dir_open(struct inode *inode, struct file *file);
 static int afs_readdir(struct file *file, struct dir_context *ctx);
 static int afs_d_revalidate(struct inode *dir, const struct qstr *name,
@@ -969,8 +967,8 @@ static struct dentry *afs_lookup_atsys(struct inode *dir, struct dentry *dentry)
 /*
  * look up an entry in a directory
  */
-static struct dentry *afs_lookup(struct inode *dir, struct dentry *dentry,
-				 unsigned int flags)
+struct dentry *afs_lookup(struct inode *dir, struct dentry *dentry,
+			  unsigned int flags)
 {
 	struct afs_vnode *dvnode = AFS_FS_I(dir);
 	struct afs_fid fid = {};
diff --git a/fs/afs/dir_silly.c b/fs/afs/dir_silly.c
index 982bb6ec15f0..e07c882c4fc7 100644
--- a/fs/afs/dir_silly.c
+++ b/fs/afs/dir_silly.c
@@ -112,7 +112,8 @@ int afs_sillyrename(struct afs_vnode *dvnode, struct afs_vnode *vnode,
 		    struct dentry *dentry, struct key *key)
 {
 	static unsigned int sillycounter;
-	struct dentry *sdentry = NULL;
+	struct dentry *sdentry = NULL, *old;
+	struct inode *dir = dentry->d_parent->d_inode;
 	unsigned char silly[16];
 	int ret = -EBUSY;
 
@@ -122,23 +123,44 @@ int afs_sillyrename(struct afs_vnode *dvnode, struct afs_vnode *vnode,
 	if (dentry->d_flags & DCACHE_NFSFS_RENAMED)
 		return -EBUSY;
 
-	sdentry = NULL;
-	do {
-		dput(sdentry);
-		sillycounter++;
-
-		/* Create a silly name.  Note that the ".__afs" prefix is
-		 * understood by the salvager and must not be changed.
-		 */
-		scnprintf(silly, sizeof(silly), ".__afs%04X", sillycounter);
-		sdentry = lookup_noperm(&QSTR(silly), dentry->d_parent);
+newname:
+	sillycounter++;
 
-		/* N.B. Better to return EBUSY here ... it could be dangerous
-		 * to delete the file while it's in use.
-		 */
-		if (IS_ERR(sdentry))
-			goto out;
-	} while (!d_is_negative(sdentry));
+	/*
+	 * Create a silly name.  Note that the ".__afs" prefix is
+	 * understood by the salvager and must not be changed.
+	 */
+	scnprintf(silly, sizeof(silly), ".__afs%04X", sillycounter);
+	sdentry = d_alloc_trylock(dentry->d_parent, &QSTR(silly));
+	if (sdentry == ERR_PTR(-EWOULDBLOCK))
+		/* try another name */
+		goto newname;
+	/* N.B. Better to return EBUSY here ... it could be dangerous
+	 * to delete the file while it's in use.
+	 */
+	if (IS_ERR(sdentry))
+		goto out;
+	if (!d_in_lookup(sdentry)) {
+		if (d_really_is_negative(sdentry)) {
+			/* try to get an in-lookup dentry */
+			d_drop(sdentry);
+			sillycounter--;
+		}
+		dput(sdentry);
+		goto newname;
+	}
+	/* This name isn't known locally - check on server */
+	old = afs_lookup(dir, sdentry, 0);
+	d_lookup_done(sdentry);
+	if (IS_ERR(old)) {
+		dput(sdentry);
+		goto out;
+	}
+	if (old || d_is_positive(sdentry)) {
+		dput(old);
+		dput(sdentry);
+		goto newname;
+	}
 
 	ihold(&vnode->netfs.inode);
 
diff --git a/fs/afs/internal.h b/fs/afs/internal.h
index 6690df4f092a..7b666ab9a026 100644
--- a/fs/afs/internal.h
+++ b/fs/afs/internal.h
@@ -1111,6 +1111,8 @@ ssize_t afs_read_dir(struct afs_vnode *dvnode, struct file *file)
 	__acquires(&dvnode->validate_lock);
 extern void afs_d_release(struct dentry *);
 extern void afs_check_for_remote_deletion(struct afs_operation *);
+extern struct dentry *afs_lookup(struct inode *dir, struct dentry *dentry,
+				 unsigned int flags);
 
 /*
  * dir_edit.c
-- 
2.50.0.107.gf914562f5916.dirty

