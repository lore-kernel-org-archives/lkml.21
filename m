Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256572;
	b=4gb2zgIYz1+i0GkWgEwG/xT6n4YU5vdnL+TchVth0K5CHahS/lXYmg5TGjTnPVCCVYrp
	 t47Ak7vnGgW/w4rbiILTfGJ2c7rXuEQcOhkUvPO5VG1+MH3BnnDRAOiTNFWXrh9135FWX
	 0y22ei/DPxVue2xW00MWOs8IqsAXHPEn/FkYtu/RX1KgJn3gQHSEzTObb/mAkBtwm6ah+
	 wo84a/mGjd5dVF9GIJisZU1zfOjyQ48GzVPD3cxEQSYSWyHvn8HE2bCPNNWi58ynBGx9P
	 pcI9/ua+jBN4UcJpgYqu7K9cJZYHjfl8S4BMlIr3pWAPjSAF6usYuvmPsRkCHljldOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256572;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=odrA1dZ0NxKCnMzTiQ6A4WCCNs9H+0TysUyV/3DPPyo=;
	b=DPkGLvqb3iJblu9SEb3LDXmmlbov9zo4cSS8pAFATQWOo4fIkdg2Ayi+aVbwK9QvQmLj
	 x+oDyqn4aHf9RbbDmOK/E4wUuFyEkh2zj38qKNGGrkZNtc3E0mdrLzycmtBXlMla5J/M8
	 VpsAjyr4rYT78p2hH4+5lprdW3UP1nr8mzzv/D8VX2s7d3844Xu4NQOsn7hr7qC2qyDSz
	 KHpil4ttnuYPVpYb9EYo6M88wjulY2V3XnGT+WhkQJxZonWdK27vnU4DfjQ/mzhoepNFl
	 GZFqzel1hcrzDIVXfOY+BflNLs9+lSWh8Xa3G8gra2ghQD61ceOn9R4zhYWdM9bMUzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b="x5KDkM/E";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YMxffZz7;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7662606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7662606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=x5KDkM/E;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YMxffZz7
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id F21DD1D00215
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:09:30 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 02 Dec 2026 19:09:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796256570;
	 x=1796342970; bh=odrA1dZ0NxKCnMzTiQ6A4WCCNs9H+0TysUyV/3DPPyo=; b=
	x5KDkM/EVoT09jeCgebP28phCXLUKCpvao1XclIU0TUcs5oP0R6YBDx1e8/WbIFQ
	DMA8JFyoW+pu+AQqXpk+KtStFAlejxetEpAXtDZnR0Yp65lteW2kuaAoZaRwTTAS
	lcDE1+rTwdin1ZYtkPVEGL51pvqXSq7aKraeBiy50HuUAKG9EFXOAE02hy2VDW2q
	TLHpLv7ukAUY2mCbVSo8DKToQVcnQax9pAMR+6R8kkRXecDBjyWlYsDOmzGxKwLn
	QDb06uoLwiiDnDrGSZrlwiQp0D5aP0eYnt+zR3Cuu3BUe/rQxmwNlK66eR/JHMSo
	/7f4SiNY8r+y+nLeYt8YVg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796256570; x=1796342970; bh=o
	drA1dZ0NxKCnMzTiQ6A4WCCNs9H+0TysUyV/3DPPyo=; b=YMxffZz7SEiw+5Gqq
	qOHyjLJvLz4QBBxq3YB06AAD5SpRDxjhKvRDV/GFDBQDLlNhUtjKa6UFEL1y3PiF
	nhGPnoCeCxeHd+fGoIl5hpSyzePtbkvbxWitDWji4HcROb3r6U3BMXaHQSIrGMAA
	LdMHi6HgDcGbOlobfoXG1XdT8UAnMFOQJgrYNNwJrGMXG8rxvCL0klWFf1amCtI9
	zmRuX8czDTq8QTyCwdg/HSNL3fjlta2j3ANXaKqFR3GuaxweUw7t7qbvVkeU0No7
	aJimgPXJrX6eyNKGr9tghAAV+/3U+0FlsTEghOOwX4UFCpD2xXyJNtgvM2TIgdF4
	o76CQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796256570; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:N3rwTp6YIFHq5sYtLueD4VXfrIj6uNnQpb1yre8IBzaO06A
	iCl4AItnOE1+3XdOqxhPbJBrHMWCor/SESJyj4BQZKjESoHiEsJZoiNYDdxEktlz
	P7F9X7XO8QXM8sY8Q98eZwYE6Onh1dar6p9rCbo/nIV0FICuB5bT87VgYL+EsWJY
	BQtiZwIXSIN0yYlnE5HsHtFP/P8WKgNQF2/oxP9uu1DsBzFKb4Pw/7p5jQhXoy8h
	4Z6oTNTLeEVf6THFKmH4jzooziWMWONp6rNbSYSEvrrWy/H2wvmAnZs+P3CP1h2O
	emPfHvnqy/FpjQEk6Ff/fMbeoORDjiJufMDhTJQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:6MWvrODqAYh9CVQlIovhVcrEjk9ZIE3SI4GtnVzt6wY=:wmzVPYctoN/oMhNvgU+Z8EleEE8VKf6NDWWKqrsqM1A=;
X-ME-Sender: <xms:OrMQa0mWE_MeijdY38cBvGRTno8OaBUGtTe9YgpVG2Zwn7RHfBJZKw>
    <xme:OrMQa6ynSJg7Tz5cpSHpYH50fCV0y56xb_ZIJ_HTxgVi8fmwQjcofdz4jraAKOyNw
    hpLxgW7jqkLgnZ3SCcT4zQMAFXvocMPEgxvUI7sojV-1AI->
X-ME-Received: <xmr:OrMQa4RXRlRtXh-0WNmvCUD6rNZvRE-PG1FgbA-nTdfqMY_ANqQ6DLI1LreFyniehIw_7TbTiGtrCjcnSJXYA5SDnZ2_72M>
X-ME-Proxy-Cause: dmFkZTEk7W2urxng3XGtsqgBSAihcmhsvNGvgXw20nbGEMVLbua2VpqSQVrQQ/bg3x9oHI
    2U248MaPJhG1HzmtvnLR7bUOngaQ85sTLwQMHyZTX2+3WJ49HqLEx3VpN0ufoRwVheXDP9
    1D+etNYMr6+5PlweDNJSWG483gtmONAADgd5K0nT21v2vfFhL8m4RTj+eg7dQ3ozUH7HQg
    MgdWvFgOGeSEuZmAnXMq9gn/Vv+Xdk6tiYB/+BCyjeg3w53kPBpMn3UVSHc5luDO87vMyU
    TngMqapyON7sXN+NdQktZie+TxW/kvzHrC5wvPlLBxT34IdTsnDVjZEExUIc0lXeC+WCUs
    GKy0WfUpoYSgc8ymhS4+NAu6GBPrM7QndddEbFKhHwoGs5n8k1wxmG6w7etwJ6ouMieBC1
    vLfXahHmRfChP8WPmg+uaY/cFpBZk5DuI06BrTvlgVAjkYFWY/yz7i3nCnllm6ljNurK0c
    vlTgEAihi/uc9x9ElPBBnJU+lLCL1TVPMSTrzwkU5qlUntEaAN3eHSq27l1PwvXKRneiV6
    gf9S6RbxqvKQCup5fISFATY6LL0Qu+3nihlEYOXd8kb9HAivEyBb7c/MQle/RD71LqmmeE
    FJrb5tnq0Rw+ZeDY5UqWjtkiVP5TupBcGc5t4cJKpX8vTgW7SX5HBsOZXipQ
X-ME-Proxy: <xmx:OrMQa1tcuaIM3ssmCXeTt3WygfDOET_LYiagnDjSluviYn9jzfKKQQ>
    <xmx:OrMQaysK74AcuUOQi7Uq8NTUFMx068TXW3vFRfaOUCy-5OAzqBscdA>
    <xmx:OrMQazzjOBRVxWr-F0oRL2bcoiKjCV5uhAQISzrORFsTC07HNIzDiw>
    <xmx:OrMQawiyr0o4kPqIwM6wwi9h500_YKoIPJ2pWrUPhl5lnLsTBcWzog>
    <xmx:OrMQa414-R5mw6_Dxg70s1oWBwGl_nWHSLcq-822g3shrvxRU8nAliwA>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 19:09:29 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 8/9] vfs: change vfs_lookup_open() to use do_open(), not vfs_open()
Date: Thu,  3 Dec 2026 11:08:03 +1100
Message-ID: <20261203000848.2986775-9-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261203000848.2986775-1-neilb@ownmail.net>
References: <20261203000848.2986775-1-neilb@ownmail.net>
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

The vfs_open() call misses permission checks which should happen before
an open is attempted or accepted (Some ->atomic_open functions do
separate permission checks, others complete the open unchecked and leave
the VFS to perform the checks).  This can be addressed by using
do_open() instead of vfs_open().

Much of the code in do_open() will have no effect as the relevant
LOOKUP_ flags aren't set.  Truncation will be done (which nfsd is not
expected to use) along with some audit logs and security hooks.  The
important benefit is getting the may_open() check.

So change vfs_lookup_open() to call do_open(), having first set
op.acc_mode to the appropriate combination of MAY_READ and MAY_WRITE to
be checked by may_open(), and op.dir_mode, op.dir_vfsuid to allow
for stick-directory checks.

As do_open() will consume nd.path on success (and some errors)
replacing with a NULL path, we must get an extra reference to the mnt,
and put whatever do_open() leaves in nd.path.

do_open() must be called even if FMODE_OPENED as some ->atomic_open
don't do permission checks - it checks FMODE_OPENED before calling
vfs_open_consume().  While it does perform all the type checks that we
need, it doesn't guarantee the same error codes so we keep the existing
checks and only call do_open() on a regular file.

Fixes: 536227b814bd ("VFS: add vfs_lookup_open() for nfsd")
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index ebd340adfee0..77a03e44029a 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4729,6 +4729,9 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
 	goto out;
 }
 
+static int do_open(struct nameidata *nd,
+		   struct file *file, const struct open_flags *op);
+
 /**
  * vfs_lookup_open - open and possibly create a regular file
  * @parent: directory to contain file
@@ -4777,6 +4780,9 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 
 	nd.path = *parent;
 	nd.last = *last;
+	nd.inode = parent->dentry->d_inode;
+	nd.dir_mode = nd.inode->i_mode;
+	nd.dir_vfsuid = i_uid_into_vfsuid(&nop_mnt_idmap, nd.inode);
 	nd.flags = LOOKUP_OPEN;
 	if (open_flag & O_CREAT) {
 		nd.flags |= LOOKUP_CREATE;
@@ -4785,11 +4791,18 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 		op.mode = mode;
 	}
 	op.open_flag = open_flag;
+	op.acc_mode = ACC_MODE(open_flag);;
+	if (open_flag & O_TRUNC)
+		op.acc_mode |= MAY_WRITE;
 	dentry = lookup_open(&nd, file, &op);
 
 	if (IS_ERR(dentry))
 		return ERR_CAST(dentry);
 
+	/* do_open() may consume nd.path */
+	mntget(nd.path.mnt);
+	nd.path.dentry = dentry;
+
 	if (d_is_negative_acquire(dentry)) {
 		error = -ENOENT;
 	} else if (!(file->f_mode & FMODE_CREATED) && (open_flag & O_EXCL)) {
@@ -4800,11 +4813,10 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 			error = -EISDIR;
 		if (d_is_symlink(dentry))
 			error = -ELOOP;
-	} else if (!(file->f_mode & FMODE_OPENED)) {
-		nd.path.dentry = dentry;
-		error = vfs_open(&nd.path, file);
+	} else {
+		error = do_open(&nd, file, &op);
 	}
-	dput(dentry);
+	path_put(&nd.path);
 
 	if (error)
 		return ERR_PTR(error);
-- 
2.50.0.107.gf914562f5916.dirty

