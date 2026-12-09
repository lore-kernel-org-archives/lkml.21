Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827207;
	b=zl95fdoU+BEYYLa73J9T0yk6koT2sn28IKdyF+sZRatMxw0zvP6db7LXDqs9gZURxLWo
	 OARVC8HrEEtzrv3pY7wYYmmTbulZDAoYsNZZU5pmrh+mGxRDwRZ6kb5Arh1agZET6SUWa
	 dNSe0PVNjKNfcKIiUCdnrBYX/vwmLYQhcJBmf23Q//rHzrAGvgMyo+7jeS52QL88YX9Vj
	 vtSgi67QJpSlBx+0ikeFYor8V793zv4VScMkrMbvRd7MLXgldgodcSg/OyXwc3NTPmF8H
	 HLuKMGSnkVW4xrLeOgOIvWjgeC1l+qGa5BUKy1cFvLlxUwWbqIP1/WnO+JgGomWxANg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=JI9pB45fU5/ahrmBe1vT0aRe35cqzFBzzB6dLPUeIsbGcLPYIt47yxA+k12/Oprr7baN
	 OxZPIMLdYgG0UPSPTAN9Zf7jHa4PW+9jJ8qwouls+r06SfzSInD8mphLbNn9Hp/nHR9+w
	 HyZgSkGS/Qa3AVMP+2YP+jIriJ70bFyPP3bGH5xCS+DcjvXbpD1POW/o3jq7DwH+GlE3u
	 8kfTH4CCV01i5+YF3WtXLp0NRZvE7EKSS2JwJc02jyoNVKqPYJLVAvB4gzYxEV223GgG4
	 xSbu53v2+lQNwxW+xj93339pFa23ILWJP9X2BvdtXhE0jk8MX/F6ye/7r1ZmlYtsW+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E953E606A686
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E953E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo830135f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827204; x=1797432004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=qgveiqCC9y8wloi7sZCkLN7wmIgVt5O4TilhdUei4+ujMzMVygtrQLs149HXEIMdza
         tJEFfPDc56WC6t9OXAZp4IMBNj6M48nrA7fFv1us/cHU5I7OSydQoCHE24DUxnYglg2p
         /tRzLWUJpYZgGno5/9yt90KuIa5pbnE3PUzChy7+hpw8qOd7oZpeEUEkNqt8R/MEP2qW
         L13VSfqNKVWpasEVd1mdLM+Qjn74XmeO9TFtheTUaScYclXfEeHCWL5uX/B7PLn1RwhB
         /xlH8JgonH2hyIiB6Zt3t+74ttowg0ybH5EHs4c0zGKgSC3gkv4t4e74/CEHjtUOmJVH
         brIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827204; x=1797432004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=0lpWXgAEYkaObGHoQGsc8ppJHrf64JelllPIDG2XTa8az9jiS7513u1WMV/wlKbIgM
         t0j8A18VxA0cSbBpaz3DvWUvGfikO4QFNvsi4kWBh/Ptfqesehz9I6r+I7wnfXWD3Bm2
         cymnNQtjOxfbtL5XjvjDRKKHm/4IjgdU4ZwgVesrlVNLJ9NeBp+AvdPmF0Pzr6RqGOkA
         rsqTdETAP7XcC5iY/dzPJS9yRUwtv3/kdHGeOFLJrPoFki6n6BG4jO55LClCnaamzQLK
         B3IxMOXd/gYSqL3DlAuAEn26gv+q7kQpRTdSsn/C53fGPJPFLU2yB0YqgtU0cSgfgs4E
         5NRA==
X-Forwarded-Encrypted: i=1; AL+hErEC7UhZsT+siLRGx0bcmdN/biZcab1r5627vih7QJfltK4jCpHxItdtsDqtg/Kthxhc0gpUwRVZYXG6dug=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlsz+n7fvKDnwHmRYDGF3t/rZy2oCzOqqpGKupWNd4zmLrtwGM
	MlKYmAq+P+rypt74fKgm8mgmjiGJobD0uvmviUYueTdXWyX5djRdHKnl
X-Gm-Gg: AZFdTZfya1ZIuENKNBFqn1PYe2RE4AAuZkvHGOcbkFQaFlGpHFJ4AaSdMiFeDvDwGj6
	y6Q58oopz5tWPV0y1ioJf95AZL3faRbMliHswfuG0xQQtYV9oqd2cnFPmFoebMQCpkFcHTNItxg
	hN6nUuR9uw/YNsO4Eo8U49Jm7C9Cmca2HUvCgkXIeJcsNDn/QFotRdli7A7huEsmkmgmmh7X/l9
	xP5pGrgpQ3u8cjQG/svcmmR9bqVicQeAbtEPdkuP0e/NDrX+l0Lc5wT/P9OPmjZKvwg/1/0Dubb
	ag0w2IbCbtIIHj5TbcMlNqSAqBmT59/WLsnJQX4PZ6385TMrql7pkf3oOh7NC63Xmg7FoCA7ggc
	PND7Q67tJ9qPcQaPUrkWhrftoRi1vk2nkHRtW5BFquJYn39EPxlbYhLT99qWFuJGwmzgfljtdVf
	DAWcddQVhNagmTGZrhNR92NSCuhuBdZoy2KyvQlYJLaqwN+OcKpkSj37KqZYNyGrJEYbaHZw64u
	9coJG7ZexedQDcjcx/cgP1wzGCdlB8LpNLGu6STinXM8EFy3TWw2TY8vq7T0w2FiOl7PB/bIGK1
	M8ZuwWgiA2l6Mr8pfCJ3ngoj
X-Received: by 2002:a05:6000:2601:b0:4e1:7594:a89a with SMTP id ffacd0b85a97d-4e17594a8eamr883866f8f.2.1796827204242;
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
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
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v8 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  9 Dec 2026 15:39:40 +0100
Message-ID: <20261209143951.211723-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

