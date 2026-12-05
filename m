Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480693;
	b=Jy968Vy7SI3XA5Cdab+ohtE2XQWLLvNGDaCHJ1n7Uri08cB/HaJX11V1zJBXtZO5/OKi
	 ORxqB9H2I7WKbq0WkC0nhmckTYpxdcohieivqSfLXeQWLsCCxbyx6MwcN1TZKRqNJL5Cf
	 ANn/BDbegDHLjpsvFqjiwl/wSGSzNiQbFFoqDm4zrYnGh2BpqummlaF+B41Xvq/XZ7ul8
	 TVuAVoh4OKGlhDTU3/ZHFv3+aVrXIqTXUNHRknJ7crfT62eDuGuHKMP6VUFyeshib3wY0
	 Ab/ffw7uB6fz7iQZIKehgvyK5KF4UJOYpIuSORQZ+yB4VIILNowUb+Jzfn5yGgyTvnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=HI5/SRmRz78W/2ZebOkvQukskhBBjyFrF8utJySUebNxdIhnYgLGo7ZaP8fehDwtwZpm
	 X9O49euFF/UCGWPKPmF2CUztlwQD22QQzE0Nqp8GsW4LcD2Os8WObvIuGIuH8v6mMBIaw
	 8LQig1+p5/Jbs3rgXgDHDIJ4uhIufrsfBc4QGRc1jbzMjIPXx5nKy9B4VSelBBc+yOGkD
	 C380H1AvKRMAktc8QgIPqPdQY7GMJSiHrwTmcvUzKSJINfBT7RN1amY7sN+wdDfNkPcC4
	 q2e03HtHdP41A1ytbgU0ErXPZ0tb1lp2qYX5IJsnSS00433xKgrvKOhLpOjhkGlz2TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y//Px3HH";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EEE606A68E
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5EEE606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y//Px3HH
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so1005441f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480691; x=1797085491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=y//Px3HHdFWz3y7tZIO4/Oj/6ovrqwoOz+qO6XargpWcsRaai5WWsnU2aRohONFUB9
         4Y/5sWR3ztaYxxNl8gT/kHdqobWjWD17hdq6aIvQeTF3aEcVJhhaiPGAlkNUaNjCTrt1
         rLmkE+UHwzMSHQkav/SILivZAyMXtReUPBC+G2wvNhloud/dGiAjmtlSNA7z+zNhvPGI
         JKu+TEiDuo244Iz+ltwHD7XsESeX0O4H027JdoGCcNZlQ5s/5vnXA+7P4jePg5fcvt4Q
         vw2Q3AWbCgDF9phliB+9ked38smzPlk68DT1e3s+D3e6ACEgp11AXcNDEekgz6iO8UYM
         /l8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480691; x=1797085491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=OUnyLP06h36hlqFFWUCwI5v48qVt6ddVBwNl6iR970znvZMZsiqlTE0/iuwDOPYcap
         6Zq4iqxvqX+CHsG6SyzReObt783exjK8DQVPqvlWgBpYnLMeHq2frmcr6y7oPVcJ/3wL
         g33pAKX3CYfH9qd9Sc0AFFUjua4CE/kQ1wyOUY70U2eGBvxU1j/Z3+TKkxbGGB89Rhn+
         +8HtpaG8EZ57voa5r22s+3p3z5R0SwTwWLkZysaSQlXyfSBjzpaI5bOnIpdIm6iAWa2X
         lGMNAMYcureMCRvJ8wgK3RCRoB+SFBd5YxJ4+lgQVM+4tmFo6etOo/7m9YSNYoCJU2AF
         4ypg==
X-Forwarded-Encrypted: i=1; AL+hErFy+9FVuC7uk5vpWC9nCKd10hN55tbmNmEW22clNe57/RHsrecaCBAXyUfEP2l9ZC+TZd10+PVDL0jZDYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb0ci43xkFzHqpCbgtTvqY6Gsf1Vc+bB5u6JzmTIKtIzyMOiC3
	XBukzAm9deYpyEqLK6P2ddeqLUfCad2my7Cn4x26joce04rSdLp7UaM8
X-Gm-Gg: AZFdTZfKxfAwKbODduInJA8s2nE9Wn54BIvij2LtDKmzRHFr0FBtWKZyYHJA6L8767f
	WPDRM7qb0W+G7HTW1HAs4bwdftSxosyrbS8AXsNsjUSqpyqMuq3IXqPFNLhtDABdeHXPEACsZJk
	ngWXLfVxMAHvziAklDGnw0DqmE38JjdN7ltRQjd3g0DvrEC2MFdQrsNQAjDvmtKtV5I/GNsOQLX
	+CoVCyRv90BD2jFTl12gkpsqnPCwodIPe/5ZI7e0SWUEwD3NwNhrW/qFHVj5yHpb3zCOSfwg7pA
	Bxgu4axNVUJiDyvH183L/9ki5VlcnaiC6eQ5BCBSVV2NLriPDQisqNKvMwvirtKbJFsP0ULPauD
	iMW5Cxfe1fRtuQbkCYJlAHUA2B9zJZMbvo7qNr23Ur9Rcv6FcGt40WdJXEb9/eYvZr6j6EowWac
	DACoX4dijCekwL7PiU/NfR+EzZr8Ebuj+Xfu4cZsJI83U6QvjcqIZcZNUMxhp1utzVId0AoDl1l
	XrqbgG8UaJjVmErZCaHpXY+Swec0fhYOu+/RZThalEebzfKfFspTqP7/HxxH1Vax4u3zHEEUi/Q
	eNPA/r8ssfpXSGjFtbGXXXEd
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4d1eb7d825dmr7656366f8f.40.1796480691154;
        Sat, 05 Dec 2026 06:24:51 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:50 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v5 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Sat,  5 Dec 2026 15:24:00 +0100
Message-ID: <20261205142411.164484-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
References: <20261205142411.164484-1-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

