Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248493;
	b=aza6+5t5TRc++eJiYtw5yswgpt7uXmTxnKAygL80JjG86xNk6YFIVqBy2c8LEXeaf+RW
	 CmYLefKBV+u4t7n+NR0vwJ8PmWDOA2tTEzKsdJtyMmICuKdWU0pFQTRBQGvueiEvbSsVH
	 UZyde1Hi9IAPYEoogFV/MuJRP4vdEbUDikaeiPw9BJFnO4S95OKFShcDNJGBrBqAMLZ+H
	 7xbUWIX1AzASWwIebpTa+WygdTjCrRKkfy8O9PBekeiDUo2Yhao58/VjgH3qsIT4k+s8s
	 ZNcLUi8jU33IFi1Y768EO1EeG9IjY5Sca2spkp02g1K/VasjiWGc9qigCtsX+FS3E/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSKRepyUcFq13ukWMqe9aaJepc0nfY+xwF6CpoNe6Zs=;
	b=XJmdAp1cMEcFm+pbQ5sAaTl97RqDmkhEQ2AFJ/8rDEhfXNQ1GL40kvrySaHuAJip1haa
	 g4Qwv5tOEbymA3WMhDhj+LHcRGJktBByNKgs0vgBdeDFfEFR8nBq1zqYBVutFBcT6cnv0
	 Rx96ajAPUfwYS9eJybGOpfw5s6vo0ye9BOmltRt/8ZQknI9+uexeeRqyEekvhpUx3zJZB
	 rgF5tF7v8jH3Em+12srI0GINtrkxDE7RlVwMqc26ynkkgTKiVC3nrxRhhYShRerLfNOSf
	 JrUo65LW3H0afLSU2dGmq1lM91S718Ixa7ME8DNQMkep1U+RTgWdGtuNOT5xoyxsEoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtPTRtvK;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1363960A2612
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1363960A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtPTRtvK
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so10388733f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248490; x=1796853290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSKRepyUcFq13ukWMqe9aaJepc0nfY+xwF6CpoNe6Zs=;
        b=dtPTRtvKuYLsTN/ahPbB7mNPQr516D3KqevLKQpcobsif04TPoc9iwgvUhKb7t/ZM/
         JWVv4l+JCFkGB62akWdPakpm8lWmpiW5eK8nuZx6CwiATvfK9wFDSpewemLGLP09AZqq
         Eirs96+wOiL56OBe6IG1BDVDta0U/aUUhKz73APsxDk2ElenByKX+7DP7H+x6EisKz6c
         1O6Z9sw4Th4l4+wPxXARINvD96bEFBYj4vqtvBOY+9Eu+YWUmaIhKj7FkV8R3KadnuGJ
         w6xpCUyeuXJYiLQW0tX7FUXCeJ4BxPMUycdNnn5nyEBARCiY8HTTLAknyVVHtPGGNfVg
         yCeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248490; x=1796853290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSKRepyUcFq13ukWMqe9aaJepc0nfY+xwF6CpoNe6Zs=;
        b=K3FdzjtNggn+0JXP0mpzqaLKD8rUUpwym2nAh7cGE1fpV7UKpEKEESOXj4hj/85SaZ
         s1IRm0UotAr1Fm9+/hYNZs30EK4OzBRU5CO7si745ZxeHkbidwM42AlLatM/hDkVJM21
         HBEuIzqeExRKnlrK6Tl0Jq6Chulztn6EunAJuwXco7dEmF7pJGNUJ/wPfa1r/gcCtGUT
         PkOTzsDIp9/t1D9swoIFg6kNE6JCKPEkJkBTkfBZUQKmdmlBiJB/LrF346j+IloCe/SC
         9KNwf+fyUsX7J6na+YKFltjbZtkhpewhwkzYOCKiPWxzulUQH/HYWgA47Vs8aiXzghdW
         4i1A==
X-Forwarded-Encrypted: i=1; AL+hErEhqJqLEDCh4/lNVroFXGGuAvR/UsOIqbO7tK0i0hWzaAePFxq5hOM09Cys7j8blOJ/bBVEGveUyRF+vVY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qqo//GunDCpZOa7QUn5vBdb2ijUnhj6b3gM/m4oqaGk/oAYVO
	xqvZAsdd1QxPYCw9VSXApfQM2RmJkkyZe+AIsC5d8tI+OniEnI+J74JJ
X-Gm-Gg: AZFdTZcEAjRAD2RxWNnlMYiCk/I7utssK8xQDENLF1Tyc1zH52LaYqRSLwO93NaZv+L
	bzguRw8ZBNRoAvPNtvZWMw2htAkmawirZ0ydwA2gfr3q4DqZxIFBKdXt8xGG0Tmve5MrOBoJ38f
	ZP60vqZPEvpRcn38yJ9aWXueye5Dwu++cJCuUjWMR8w6XiS7mob8ergssfQxbqdNhnKLLYkyxe9
	eMT+DDSyQYmK2yK42w4TKeu2W/pJ+7NQsj9zkUfFbl9nPBwsXRW8Rls1Fxvhdumqp6r2+q6bR3X
	q4RNIqaNCjI6eyZ+MfdsikmQ63HGjDz/hncb1muJuaYeLe/IKel8F3zInFGAvlhryEg+ivP0P/o
	RlGGOgq8jagKBRbcyQ8AjJpUH5MRCt0w9EUzfzpIHmjF+eGYLhDxKLdcq3YeYONymI+3MtPQEoC
	mN68nraV4IPBop56KonrxtRKm/2AX4cQgyYOQyMysrJ+QS6456TtG8f4TYEeGll8Q0mtlgDSRx0
	ZrdDfl0exWz7prghr50BR4dd8DaJFnj6k+P53n/6c6ElkHkxund9uhQn0VXbx21ltmHZAulQLRG
	YKmGtkVSxgJbh6wIEZ0nFQoaVw==
X-Received: by 2002:a5d:64c9:0:b0:4a6:bc53:2478 with SMTP id ffacd0b85a97d-4abb0d5256fmr81133818f8f.13.1796248490464;
        Wed, 02 Dec 2026 13:54:50 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:50 -0800 (PST)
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
Subject: [PATCH v4 5/7] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
Date: Wed,  2 Dec 2026 22:54:25 +0100
Message-ID: <20261202215427.798262-6-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
References: <20261202215427.798262-1-koray.fra@gmail.com>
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

Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
xflags instead of FS_*_FL flags.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 50be49f4c913..ca088e7d636b 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 flags = 0;
+	u32 xflags = 0;
 
 	if (NVolShutdown(ni->vol))
 		return -EIO;
 
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		flags |= FS_COMPR_FL;
+		xflags |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		flags |= FS_ENCRYPT_FL;
+		xflags |= FS_XFLAG_ENCRYPT;
 	if (vi->i_flags & S_IMMUTABLE)
-		flags |= FS_IMMUTABLE_FL;
+		xflags |= FS_XFLAG_IMMUTABLE;
 	if (vi->i_flags & S_APPEND)
-		flags |= FS_APPEND_FL;
+		xflags |= FS_XFLAG_APPEND;
 	if (vi->i_flags & S_NOATIME)
-		flags |= FS_NOATIME_FL;
+		xflags |= FS_XFLAG_NOATIME;
 	if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
-		flags |= FS_NODUMP_FL;
+		xflags |= FS_XFLAG_NODUMP;
 	if (!NVolCaseSensitive(ni->vol))
-		flags |= FS_CASEFOLD_FL;
+		xflags |= FS_XFLAG_CASEFOLD;
 
-	fileattr_fill_flags(fa, flags);
+	fileattr_fill_xflags(fa, xflags);
 	return 0;
 }
 
@@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
-		      FS_NOATIME_FL;
+	u32 allowed = FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_NODUMP |
+		      FS_XFLAG_NOATIME;
 	u32 readonly = 0;
 	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
 	unsigned int new_fl = 0;
@@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (err)
 		return err;
 
-	if (fileattr_has_fsx(fa))
+	if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
 		return -EOPNOTSUPP;
 
 	/* chattr passes the unchanged read-only flags back to us too. */
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_COMPR_FL;
+		readonly |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		readonly |= FS_ENCRYPT_FL;
-	if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
+		readonly |= FS_XFLAG_ENCRYPT;
+	if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT))
 		return -EOPNOTSUPP;
 	allowed |= readonly;
 
 	/* Case folding is a read-only, mount-wide property. */
 	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_CASEFOLD_FL;
-	if (fa->flags & ~allowed)
+		allowed |= FS_XFLAG_CASEFOLD;
+	if (fa->fsx_xflags & ~allowed)
 		return -EOPNOTSUPP;
 
 	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
+	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
 		return -EPERM;
 
-	if (fa->flags & FS_IMMUTABLE_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
 			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
 	}
-	if (fa->flags & FS_APPEND_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
 		linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
-	if (fa->flags & FS_NODUMP_FL)
+	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
 		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
-	if (fa->flags & FS_NOATIME_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
 		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
-- 
2.56.0

