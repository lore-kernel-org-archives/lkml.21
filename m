Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920212;
	b=y95QoR7GF+F9+lI9kox3K5YMgITi7I5x2lBII9D8T7LibA3uRGQDV3wAe5JNNnOD3Kcp
	 zkOmLuVt9qjTVnXYF1pxxb2zOPQ1KKQRvimmmfiMihS6DTuSZxa9l+lh9vbk+ePZh/ztR
	 VclnWhzfBZfStOuvGYQnbh1yrcCfLoXgkehwVmFzkV3QOZQ5Buf++v8zNeWdMJ8jEKmTa
	 OFEiodm8xknN+ejlBoLnGYr+J5yo0cWq4EV9X4K/watuBOVCdY7VaNVausIC2/hvHCtAL
	 iCSZm4kZza8vopBnR4JRGq99NWoSKjjJthLzJlav4AwfV+FkswNozrKg97BTZtOK5rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
	b=TxLARDu8RXhcaUe9R+A704FsbjY9fnJ3u0bPpBr7Xm+p72Rf4AobeVgSMyb3Y7pBt3We
	 SSAHKkxZPuFvtBnM3v383dsmHgX+Qq5A58BByFtzFE+i0x0l3u7fCZwZH1axBUTgMTFHw
	 +vuhDClZuZ7eYUG9uVa9j1LRLUpPjKJrvUSulGj3RJ7urMMoIQWfl6efTsZPtivBadqOn
	 BYnZcAlvVWY4KOFG6Nh5ycRnbc1HojfyZg3JhNhYlXFtqj6SsxToGod94C/Q/aryH0S+B
	 oWsnJ2op5MVe9HN2BwyF9laCBQqS3LNSNkHZ6V5VnNzuya8e9VVhTw9pQGr78U7PJBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3704606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3704606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso71415465e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920210; x=1796525010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=0fSQRdE7qkwEoPatP0uwNSzPwAcK54OhJ7HG6Lsa6xE5WIHGK674gIWkcgdBYFh9Co
         uT825bCjE+f2QDnx45FLOQhL3QGAOWZv5m2epeyCxL58fVQZkeJ8Nt2OIJ7upmBopfgc
         bvVmpcCQGr1JyLejGGhxtT0Nf7DwRvmuJLDqI6EoVTsyxrI0ia6ZqlvHJHaAzF7qoy8e
         kF5KaoYQG44Gt3xvCDxl60rvQhico7bK/zbXfU3CH+DjGumhTJq8eLTJuCxNtkaWBoIT
         NSwWE70LcabHGd45eLsGL2DEUrpoFSRDwK0f4U/0g/QxGLXvoG8WNnLI809U5XNQZHxD
         Vsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920210; x=1796525010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=EM2rJBocvlkbZ0C0GvJ+vI84CRtJQaBzdiSpnROXs3AXajs+yxdRQqmUgVP9URRShi
         el5TU050NpbmpXvjhBi3tU5EEikhZH8fE2h4/Hnh78pX8PTE7UDJl46UiHg5Y1J/8lQO
         f022l9QAPtgAes+ZnuDsfrGkXSIJxdGPCLlgKRL9QdWTIeIHP2QIwXC9zuQTmqFJPZlp
         9ZAMy5b4U55SygRCFrHJ8I6iLiQCAz7PNhsb+FZDpQSOl62X07Jb7KTKfgXT8iNuOrUK
         yMle9R7g7M817cjq+e24cwoL7tvX1M6GCzvKIwOvqxkwBlzuJwzqId/IzepssOdyitBI
         /gFA==
X-Forwarded-Encrypted: i=1; AL+hErG5tzVhCRJTTAo3ynhFHWl1SXd1BGzWGLUWf+Y3hNZhIGe5tQJs+urQUpHPa9DBK6pndwV4RRZywXpAk0w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4isOQXKzQHguJu6c1lFPeLzyYdGnyOBGsFws6VxZ3/05XWvSG
	DhhfROYd1y2vEL3d83K9JFhrdi8yxNKghtrQL61CkYENIGGmpiL98utT
X-Gm-Gg: AZFdTZdLD7btXZB0lhuNeqSpwXGAxzTGHamFWHDXseqZV825450YjRiRjjzpbRZR5Fa
	qFPk3uz0yhsseI0Vqd2LOBy+LtNFJgw3Lj1rGqw6+uWF+lE48fitilWcCLic2Y7K9oB4FFQzrUJ
	vxOdIcYdGeFi6g8AhdjJH2ABroMlspmlv5/RQRi7FKuBSmW0+f+duvdg0GVJ1yT5NB+7XjrV7Gh
	X+06ZhdRncu3fTOOWMo6NkqkihGcRJK+4MbrAWq1PH+hEB8kzc3z/0wDQaR2lCAK5Rm95e1rLx6
	6vtBWOXeSd/yPoFlznGO+nIE2xrzbAmKjCJBfbiWL6f/Ove8FsS24UkJsojPiKmrygIh8iiR+jy
	Qb08Re3ZXspJJe6xwlKzN9EW4Y0RTs7AwXxetjceHFlj+s/Hdp7KgkkG+6p308uF1EF6RIuCQoA
	AmHHV08wtrutgHxhyV/6zlT/d3LaRnXyUaRiAytmveyJ6KmigEK/EAK/VqjxiuwF+xvOorydLfr
	NbSFsQBtDCUAQ35J7x5FK+mH7H5ulVSy+nnB4UEQcznQ5HCWTb331nStvXLTZXQGfiwj7d8LrWs
	BOG7plXfcNwDteTZyKlQCBjUSZuFh9JQQLq4EPg8aH4DaA==
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr622456625e9.21.1795920210127;
        Sat, 28 Nov 2026 18:43:30 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:29 -0800 (PST)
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
Subject: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
Date: Sun, 29 Nov 2026 03:42:29 +0100
Message-ID: <20261129024233.2361718-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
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

Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 833e03810b24..40d6518f1d8e 100644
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
2.56.0

