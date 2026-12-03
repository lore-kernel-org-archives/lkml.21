Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256568;
	b=35l3pWNOLcTglC/GZ+5VVtk/7K2RRHXZqAsbnaqcmiWAsILCbopKB1+ni2hf2Nzz0fQz
	 Fncue71zyDs4p2a4FiyUV517jczxFfC83G5T7R0R66mq4nQcUsMTbkthPKC/i4Y6sQQzC
	 rlhC/mJo6U87ORm9WUlj+L3PeX4t7dnlehRs4P6DHEFRzOl12Gg4urggkyhUb/w79LF2L
	 H+/EK3c38zh1OVYRZpaLlVapB9qM/0kyjRPcPURVnmmFN7aMlRUD7JVjB0hm4wmghsfk+
	 0ggoaeu4KWzwYmhkzVncJHTuUBNxHXDy/7HM/odmnnxl2auIhdfDBkvy5Ge6IAUCltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256568;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=J9O+TDlsWViP/g5CwT4nFPTCNWdo4maymYCQIwPZe2I=;
	b=uLoUtwN6H7DUt4IgvqsL72vGBmozEqrmULqoW7HusE8g66AZ/z7SKIchnUgyniCh1Gkr
	 qYmY5pG+wh9oC1r7MR+GilciObVjeOukLXvSIYOoZ+ZmAkZ45QFunNNwCb5b/uRI9aTDL
	 KuFqj5n0Z6TFQcGLcAt4Ml8eH2ud4uWb9vyik2xE8WKrQZ0uulh9fYyo+tty/9OqT+d7B
	 YHZP2dgab9xIinC+ATZF2JJX1i7DC1VWIlBxSc8YluQKg7QZbt1zbXJFylzbbvq5MpxBm
	 6fydVWCudBZcuqa2OrOEhcioJU/PHzsjpBtWceHyk/CnGDwpQjdxz68vXVVkbdmuT3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b="gAL/mSbT";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ztpVRaRR;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAA3606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAA3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=gAL/mSbT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ztpVRaRR
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 925297A020A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:09:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 19:09:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796256567;
	 x=1796342967; bh=J9O+TDlsWViP/g5CwT4nFPTCNWdo4maymYCQIwPZe2I=; b=
	gAL/mSbTitjvswHLO7I314ML3fr6Y98nMyqF+3IKmRa3tLjIYYh71drlTQxKZtrB
	omHtSOoT8AXeRSl6HS06TSOsYK8S63v7Em6YGynUUjPCDxddGaD+Hm1t5t2QQvst
	cRALv3k3k3k9O0CvJfBnFQ702PzDFih36tP8EplDpRmaA/XXGlxaVB+8Od02ZSz5
	9k7d25KVDRLJpdoaGWTFvTH66xApk8HLY6kJjrgZi2poPAUXn3BYdpQY3vNWqT+P
	BwPQyaopjjGWu86Xasr7T6flWgasUxLZJpFkCZAg1rTxdLjoXQymV6uDt93ov9Wv
	/RwgPwwi8tPmjBPdk5bTDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796256567; x=1796342967; bh=J
	9O+TDlsWViP/g5CwT4nFPTCNWdo4maymYCQIwPZe2I=; b=ztpVRaRRffeiOZlYV
	Qr1wxP12iRjWG1oIC1b4Oo9cNFX5z0XVY9Iuo77R0Iwxpns6HSvSSwkiVqDD55E8
	VE67Wjjrv1G0x4MlNrCBHyDXOVldg5bfHlsxLLJxZGc8JYcOZ7ngO27Wjng3sB4A
	hxP2mOQZgR0jpnRstMi5/RdeKVNJVGNU49ANL+S9XGuQO2Jmf6aKu8eDAaZfFU04
	hHHbFh4tA8qKjIW9EO+gFSslLEjUtdVo/2pPwd83mDW73Xa/yRnQqGVhpLPRTzXt
	5URWenA2s3B9DZ1dxe8kcqANOpd5M+iAhHXYmVKVAJ1wSxtcJ8rA1xwyOduhCKS6
	Wq/sg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796256567; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:C6UP4uUMWgm5FQwyRyho0uxoj9kKbgBbbbM87LLqpiME0Bv
	gGneh6TGMGHKGLZpVfyo7fYv3vyx1QE/sX9HRWRzdm4NctzUzjhz4/3KREHR+gcG
	BJKXDCip+vZZWVF3qumR5dzsoeZVj6OE0ySmx0tpW0dG6tET3Li51GJC663eEqon
	tKDM7Xf4IAdBvoN2wXwimvXP4+bnVa0gFSpXP6uvpv5KdikkeGCGZh/jzXwKr69e
	OwN7nxi0p6NhYODq5GQ2TyiwvALYy7FGniT+RlzhUuItPkprEkecKC0+nKrZI0o8
	XoCjfJlJ67Vu8K1gN64Te3Exampb0pnszDzo1wA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:EZs4QJ1CW4xLbt6avM/+Q/lT40juTDA6LxMw38+w/24=:oqd19PoLu2PwccP21uyrGeF6vEhHaoejDyGRIBFYLGA=;
X-ME-Sender: <xms:N7MQawMuBkBpa6aYKVaqsiZZwoX2TrP1zAU7bieqchLWK73FDsjOiQ>
    <xme:N7MQa95dXHthu3wqTgUF7ttXVLGQuiOo_WwWSv5eZlnWvmiGsi7IrMFaemGpYdceC
    N_CUQV5Q2QETy1GjtpIF-aP581ZHA4vIqbmspAi-vUQn9_AZXEr>
X-ME-Received: <xmr:N7MQa87Wcwsje47O6kYLDERCx4vTxHw5YYuuq3TfDmMXgrULG4yojdFWPLxD2hOP1EVAP3uHzurtxa2GvYTznmPFgl3Zt3A>
X-ME-Proxy-Cause: dmFkZTFiYO2lhFE0JIXrPiNmrdHpx79D0CG2DkbpFuzkET1R9vGOgr87AOjLEawtpzpC94
    iZ5AwH8IdiUPCSLjpONTVpJXbOdh1msnhm5RsS2c+Gh9mRTQmHeXJkzaEj7qgomwMM3PSZ
    OWlgAYjDZzHjlHLQj/tXNzXsU72a6NZF8pqNe0vn5ggH3KcMHtn5QpoMRlM0opz0s/liXl
    ahu5ewl975DBa3/QdFCXdlKb+XIjzgXg/gWz9ll1XSCzoU4m6AbjSfIfAlPWgeOC95Lfus
    2VnTCdNv8UwAEMbDHgDTSTG1XiOoptlHd+63y0k7H4ICfJ7ssg7bJlVNxx1kEyyoaUa0OW
    78eLVu5L+M+n66lKiBaiwnOeTsAn+VhPzrhmlB+0Bm4zK2pzcrbJ7ZmrRVWvBLC+Tjxz13
    feWioi8fbo9nrmH9BJaaOvcOQReHLZsXKjadNoFROO+F/EGamdK9PCVWQF4VMn6+V9tzD1
    uhYIF94+mDDB0seYwRgOkiCVMih4DWwL8Yita00m1muOz2H0cxszbGgz77I8S3EtFx6Fie
    63hl5GxmzBJq5MtaeczBveg74SN/o84SM6w0mVSMqd+KXuDlLj4L0a193ZAtHWrUUGQlZV
    sjLGnhJs2Zdi45Jtxd707dGwHR2CKIG3D6YSug3zkEVmJCm/IxHnUK5uq6Tg
X-ME-Proxy: <xmx:N7MQa90KrQW2oKG2QHiD2nIJVpsNJFHepXBUNxtxy3-0CpMkt0JlMQ>
    <xmx:N7MQa4UjUS1QluyyZ9DLD4Lonne4oY8rYWroizC3twQN2KMyIvhVrw>
    <xmx:N7MQa46KvAdYYm4Mu67QxXRdIUZ8zYOA4ZsfRBS3TeZ3D1QY7fTq2g>
    <xmx:N7MQa_KbqZ3fRqTobhLH4U_o5MPkh40FBtkoyCrwedO6v4Do1rFZtQ>
    <xmx:N7MQa4_LHfmvRLHa-3JdSp-0xxpY5Gx6I0z7rmVrwTs9kA3dXbK-YmsS>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 19:09:26 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 7/9] vfs: don't return -ENODEV from vfs_lookup_open()
Date: Thu,  3 Dec 2026 11:08:02 +1100
Message-ID: <20261203000848.2986775-8-neilb@ownmail.net>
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

-ENODEV is not generally an error meaning "the object is a device"
and nfsd - the only intended caller of vfs_lookup_open() - does not
benefit from knowing it was a device file.  So return -EFTYPE in
that case.
Also switch to testing the dentry type rather than dereferencing the
inode to get the type.  This requires d_is_negative_acquire() as no lock
is held.

-EISDIR is widely used to mean "the object is a directory which is
   not what is wanted".
-ELOOP is sometimes used elsewhere to mean "a symlink was found but
   cannot be handled".

Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 26 ++++++--------------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index c911de1fe8e9..ebd340adfee0 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4746,9 +4746,7 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
  * determine the type of file found from the error.
  * -EISDIR : a directory was found
  * -ELOOP  : a symlink was found
- * -ENODEV : a block or character device special file was found
- * -EFTYPE : any other non-regular file was found, such as FIFO or SOCK.
- *           or ->atomic_open responded to __O_REGULAR.
+ * -EFTYPE : any other non-regular file was found, device-special, FIFO or SOCK
  *
  * Returns: the opened struct file, or an error.
  */
@@ -4792,28 +4790,16 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 	if (IS_ERR(dentry))
 		return ERR_CAST(dentry);
 
-	if (d_really_is_negative(dentry)) {
+	if (d_is_negative_acquire(dentry)) {
 		error = -ENOENT;
 	} else if (!(file->f_mode & FMODE_CREATED) && (open_flag & O_EXCL)) {
 		error = -EEXIST;
-	} else if ((dentry->d_inode->i_mode & S_IFMT) != S_IFREG) {
-		switch (dentry->d_inode->i_mode & S_IFMT) {
-		case S_IFDIR:
+	} else if (!d_is_reg(dentry)) {
+		error = -EFTYPE;
+		if (d_is_dir(dentry))
 			error = -EISDIR;
-			break;
-		case S_IFLNK:
+		if (d_is_symlink(dentry))
 			error = -ELOOP;
-			break;
-		case S_IFBLK:
-		case S_IFCHR:
-			error = -ENODEV;
-			break;
-		case S_IFIFO:
-		case S_IFSOCK:
-		default:
-			error = -EFTYPE;
-			break;
-		}
 	} else if (!(file->f_mode & FMODE_OPENED)) {
 		nd.path.dentry = dentry;
 		error = vfs_open(&nd.path, file);
-- 
2.50.0.107.gf914562f5916.dirty

