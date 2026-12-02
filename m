Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206705;
	b=An/py8UmK2BLt5bIrChO2Alr1Ms8aGrEHPr9auS+JX6Hjnx2N2dYvKRJ8Cb2kSjvuKnj
	 Xvel398p1yNXNMEKyHtDsZf2WyZTcd22nkqvY59Qvs08E41zIuyN9rVmFAxptTEsmbZcJ
	 IXW4VBmEWe/LQ0aKauRQW31wX2vGNRS4M0B23eIVNF/4lliBCukcXTIVmPX1qEcd33RKA
	 yvsS7OMgueiFV0W56ipzpb7sMF5cBdTHiMNUw377heUf1H1s5I+CNLeLOJdBzfFqvv0C7
	 JCm+fmp7eh5AkyzH8AcUYPvlq0Xrps/KCAo2ajX8RuAN1CLOJo5zPm9baPwpoM5mNnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206705;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=v9nPtjm+YuO8VQ8hZjbS+euDTCJxir9H6jegdhaO2aI=;
	b=Lqo9G38P4OiBvMhebEWoodYhaBDirQdhBACYgHz2i0D7WWLP9WAHROe4pAyNxX/j6Z4V
	 ZyzuNAgQfIVrvVYIzsvAkFY3y84uHtIugGJGhNRN2rv41Bfo1uG7PpPEmzPQuJC5rzdVf
	 xAEFC7rljlThdbp7HQd5OE5vXqCryEdfujw28MAqxcRXIVyUrwrBYMS9cqokbUhF99fVt
	 rk9m2TBa8HucbpFzyGE4/C7OkMxUOoLAxNjXXj1vczGXNzq5TeSmgFlC78+XinGhxn9t2
	 jQMgShu2ITpHuJGn8ZtV4y5CrHL4MAmSMnn4f9W/6+BK1bts1m3CO4LWK+ZEW1DUGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=hSe9dSgj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=3rXIOnwp;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D30D606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D30D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=hSe9dSgj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=3rXIOnwp
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 657CE1400159
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:18:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 05:18:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796206704;
	 x=1796293104; bh=v9nPtjm+YuO8VQ8hZjbS+euDTCJxir9H6jegdhaO2aI=; b=
	hSe9dSgjq/FMkP9zlbhqLDZSM18CM6dPncbtVVyuZ226j5e7X7PVQoS5rpOz2qmm
	ysU0Aug4O26m8fwdN4eas6+KXl8ewmdvhqhGkrj8bly1mrvhVJnW18eNV0PTd03r
	uetCH79BuFHfa30BaQStY6/X7T+2RZx07Cc8z87OxtikTCSa676EM7BcOHKmcO1s
	aBqFxqgVry+BGuQEb1N9sBcFR+CnqIV0/StUnYs1s78DLjnMLrra7qBpa8vnJO8V
	nmouNPTI75HVOPXQEKrABABGOEgeC+qyoEB1Kh7FV00I+vA7sLY2xkJ9Gtv/LEPF
	8WgKktrZtwRB2PCNP9K3pA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796206704; x=1796293104; bh=v
	9nPtjm+YuO8VQ8hZjbS+euDTCJxir9H6jegdhaO2aI=; b=3rXIOnwpkSXCepVbE
	PThhvC3zpsV40MD5a7xBfmeNiDD4BKd67dsHxpciSMLD9E8Dz26eZDojpKRfH8Tw
	DXzyIs9CqKnvIMa+DLpeB0ySQtDS61WMhzbK0RlmiVM4MBUqVolLRl/gTXMvv/t/
	mc0vmHlmgNN95ml4Oyvu07pwKtrH3ZiWPB25XmG5CRBorL6pMoX9wzU7jzP9sxq4
	c4xsxGsuQYijsSwSStZJjj1m2NV6z0kFi3HaYmSX2rqzvNvW6c547xZqV11CwD9C
	IDQeD4naZWjjlD1KVGOByKN8VepzwQH3j6sY57eH0nd62OnbUfFCy9DI9EyyEXxb
	73GHg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206704; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fjSsufCDVyhGYleGqn701CtHdFjpBb6QMxwN5q25rj1bXjo
	svzAoiap7DMyTHxR8ezbCOJkDoLFAruwGFNUh6wtTf76ytkyZev/+ifaiROrnc2I
	MRHHCUHlUf9qhaejcGtO9oVmmgFOSqreBjfx1Zf96BwBTIY4qFTUrLsI6fit2Y9K
	tmlqDmysT0oBguJiO7r5LZGB8tDlCwnIaVPs/pSq68xm5kw7XdFgjHLsOY7zCl/O
	9ZN9NTBYoHfqNBAj8HATjh9V+ig96D6vM2mooMcrZI2wDKBFbUAX1DUFmDwYmue6
	837kcKGUCj3yLCj/MHH0Pv4Sbn9T0HW7/zG1MvQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:2R/OHRp2KngPNv1iqTroEmoQUXIhJ7BNhYoNGUc8e9E=:3BjNW0/J0JoyeExXEhFZcqhYPAFnntv+AYPMb2rbiCk=;
X-ME-Sender: <xms:cPAPa4zdASYfAb9iwv6eYKait0ZplMumvOAIwUQjopnsPrYCKDUaKg>
    <xme:cPAPazMxhyfBgaucJDVcuq47suL6wKEcOdAs-Zqinm1qn0_7N8JkcR4SMzp2FJvrf
    sPhwUz9RbX5gJLQIfAJJy6MdIxWI6bEPd_nNx3buHx3wQMWnw>
X-ME-Received: <xmr:cPAPa_8v6lv6nADldg-oNFSvIfAptN1TvlDXjoWnZgzTbR4ECVp4VsG6uVi5nK-0FYvC54-mJDGsQfDPudDsF0OT7n5GL0M>
X-ME-Proxy-Cause: dmFkZTGUi8fp1lUwQWd4jp3r4HiYfe6/DqaxDJTQmvP1bxvzNQ4qEi9O+OmGuQJrCjOAwJ
    5o7qaBbCUL1LENZiZLzzF/60R/+470A8tIC+z7IG63q3Uc0f2kTYDPAIlLrARK5WPrKR0Z
    oq0ZPX25Rpi3VULbVHewfauqoFkw2lgs/IpgP1CDb5xPLzbRtW99fbeR2HSyc0lO90bUdn
    RS/O2XcXifsEWNobSXBTgCtjnfOgoHpayqoTaesnj8AbicH8kUx85w8GAlogue+mnR0da9
    KAEOjDafDgy5K/sq7sA46nv+vFlMZfkmhl9F6htpFZmowa/rsCKbJmjVDnmFV+bUbdGPjY
    VciXo839/iHox/oOkQdAt/P0QXY5dIjf1GT/0efQzylgPXgfV3ko57IgS6JnfJfHzjeqE7
    Ckoq0UQfEFYvMPwbh3mbl5KCmwC2uCxIsXZjsdUO6ECLeYNhzNrTzUbf4AKe+x73AS2cxs
    OVsysXrXNw0+iQuOYA4bAK0DJLl6Md9alg2xs3KohPK5djE4MCFExAyjQLkPta472/M0rg
    httGBLVydDIN2W7xYbc8ge73a29MOSARWRVhS/7P4gdDBecFtRigF54OUDysvLH7wQdS9h
    tzrm88r+ObJKEFCZPovawgC/Rr/Y2bEgHV0HL9Ao/WiDSKJhynND95iwJnAA
X-ME-Proxy: <xmx:cPAPa7oKX1NBI5hUcIwa2Dq88Jz8PLgE1_ZTdPjLyjBiDM5yEzoz8Q>
    <xmx:cPAPa56it7M6vfPt7WfiLnQzbNqitFBNR8gz_giXu6l7owI63dhaPA>
    <xmx:cPAPazMenTBU5Ca2aHp1DqIsK5ukoCZNlNT1m6rfeZAgiiVj5VbGhA>
    <xmx:cPAPazO3CvyA0h3umjLEQfM_NS-uD5UlY_EsB_IxFKBYB1WRGzi7ig>
    <xmx:cPAPa6x8c-fDzaG1sSCxf1uERICyjP-e-s33oAyPmPLsBmQtQKGxjaSC>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 05:18:23 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 8/8] vfs: add MAY_SERVE_FILE and FMODE_SERVE_FILE
Date: Wed,  2 Dec 2026 21:16:41 +1100
Message-ID: <20261202101735.2750150-9-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261202101735.2750150-1-neilb@ownmail.net>
References: <20261202101735.2750150-1-neilb@ownmail.net>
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

Most access permissions have security implications, but some are for
convenience.
In particular:
 r/w/x access for the owner have no security implication as the owner can
  always change these flags.
 The different between 'x' and 'r' permission has no security
  implications.  A user with 'r' could find a way to map the file and
  execute the code, a user with 'x' could execute the file under a
  debugger and extract the contents.

When serving files over the network, the client can provide the
convenience of imposing these permissions while the server cannot
in general impose them.

A server must allow a client to read the content of an execute-only file
so that it can be loaded into client memory and executed.  A server must
allow a client to write to a file that was created without
write-permission - at least as long as it remains open after the O_CREAT
open which gave it that permission.  In this case the creating user will
be the owner.

nfsd already manages these permission requirements in most cases.
However the need to use ->atomic_open interferes with the ability of
nfsd to allow extra permissions.  To provide complete correctness we
need to instruct ->atomic_open to bypass the convenience permissions.

Also if core VFS code understands these needs we can achieve more code
sharing between nfsd and VFS.

So we introduce MAY_SERVE_FILE which instructs permission() functions,
and generic_permission() in particular, to allow read-access to
execute-only files and to allow all access to an owner.

We also add FMODE_SERVE_FILE which is passed to ->atomic_open so these
functions can handle when needed.  No ->atomic_open functions are
changed to make use of it yet.

Setting these in vfs_lookup_open() will mean that nfsd gets the
permission checking that it requires when it is changed to use
vfs_lookup_open().

Signed-off-by: NeilBrown <neil@brown.name>
---
 Documentation/filesystems/vfs.rst |  6 ++++++
 fs/namei.c                        | 27 ++++++++++++++++++++++++---
 include/linux/fs.h                |  6 ++++--
 3 files changed, 34 insertions(+), 5 deletions(-)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index d1d32540e85f..700d176936ae 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -644,6 +644,12 @@ otherwise noted.
 	FMODE_CREATED should be set if it is possible that this operation
 	created the object.
 
+	If atomic_open() performs permission checks, it should
+	check if FMODE_SERVE_FILE is set in file->f_mode. If it
+	is then it should assume MAY_SERVE_FILE and not deny access
+	to an owner, or deny read access to a file for which eXecute
+	access is available.
+
 	This method is only called if the last component is negative or
 	needs lookup.  Cached positive dentries are still handled by
 	f_op->open().
diff --git a/fs/namei.c b/fs/namei.c
index 30e2809265ce..6550be0464d6 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -441,6 +441,11 @@ static int acl_permission_check(const struct mnt_idmap *idmap,
 	unsigned int mode = inode->i_mode;
 	vfsuid_t vfsuid;
 
+	if (mask & MAY_SERVE_FILE) {
+		/* 'x' permission grants 'r' permission */
+		mode |= (mode & 0111) << 2;
+	}
+
 	/*
 	 * Common cheap case: everybody has the requested
 	 * rights, and there are no ACLs to check. No need
@@ -466,6 +471,9 @@ static int acl_permission_check(const struct mnt_idmap *idmap,
 	/* Are we the owner? If so, ACL's don't matter */
 	vfsuid = i_uid_into_vfsuid(idmap, inode);
 	if (likely(vfsuid_eq_kuid(vfsuid, current_fsuid()))) {
+		if (mask & MAY_SERVE_FILE)
+			/* Owner always gets access */
+			return 0;
 		mask &= 7;
 		mode >>= 6;
 		return (mask & ~mode) ? -EACCES : 0;
@@ -474,8 +482,20 @@ static int acl_permission_check(const struct mnt_idmap *idmap,
 	/* Do we have ACL's? */
 	if (IS_POSIXACL(inode) && (mode & S_IRWXG)) {
 		int error = check_acl(idmap, inode, mask);
-		if (error != -EAGAIN)
-			return error;
+		if (error != -EAGAIN) {
+			if (likely(error != -EACCES ||
+				   !(mask & MAY_SERVE_FILE)))
+				return error;
+			if (mask & MAY_READ)
+				/*
+				 * eXec permission allows us to Read for
+				 * file serving.
+				 */
+				error = check_acl(idmap, inode,
+						  (mask & ~MAY_READ) | MAY_EXEC);
+			if (error != -EAGAIN)
+				return error;
+		}
 	}
 
 	/* Only RWX matters for group/other mode bits */
@@ -4777,6 +4797,7 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 	file = alloc_empty_file(open_flag, current_cred());
 	if (IS_ERR(file))
 		return file;
+	file->f_mode |= FMODE_SERVE_FILE;
 
 	nd.path = *parent;
 	nd.last = *last;
@@ -4791,7 +4812,7 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 		op.mode = mode;
 	}
 	op.open_flag = open_flag;
-	op.acc_mode = ACC_MODE(open_flag);;
+	op.acc_mode = ACC_MODE(open_flag) | MAY_SERVE_FILE;
 	if (open_flag & O_TRUNC)
 		op.acc_mode |= MAY_WRITE;
 	dentry = lookup_open(&nd, file, &op);
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 79c376d4bc57..4337a77d051f 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -99,6 +99,8 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 #define MAY_CHDIR		0x00000040
 /* called from RCU mode, don't block */
 #define MAY_NOT_BLOCK		0x00000080
+/* Passed by nfsd - owner may have any access, X access gives R */
+#define	MAY_SERVE_FILE		0x00000100
 
 /*
  * flags in file.f_mode.  Note that FMODE_READ and FMODE_WRITE must correspond
@@ -121,8 +123,8 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 #define FMODE_WRITE_RESTRICTED	((__force fmode_t)(1 << 6))
 /* File supports atomic writes */
 #define FMODE_CAN_ATOMIC_WRITE	((__force fmode_t)(1 << 7))
-
-/* FMODE_* bit 8 */
+/* File used to serve file to a client, so MAY_SERVE_FILE applies */
+#define FMODE_SERVE_FILE	((__force fmode_t)(1 << 8))
 
 /* 32bit hashes as llseek() offset (for directories) */
 #define FMODE_32BITHASH         ((__force fmode_t)(1 << 9))
-- 
2.50.0.107.gf914562f5916.dirty

