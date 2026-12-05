Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480696;
	b=YJ0ybP/L3a5kfAQc/9Vcp0OOaAKHRMxiL1anxCSPprnwC0sLWFAqoBmNI4x9Xeb0Fcvs
	 EOeWQU0zosXmTl9/9Uhh2pdM+YjV3gXGC8uxjIpXF8Au0SwWqNiVU0fpiLTIipztmcDLp
	 JgieN3D3css+hCNVETnzjgZ7bzdRqCqd/Y5CijVEiE0VTcOPKCqf3NzAEa4RAYC1uI/De
	 5654+ajRTPIlgyIHy0C5I5/qz2JBUdL9QIL/BehZxhOEl4s5TJfaftfA0UmOZgwQFEG6l
	 EikfAgupjfkQL7tnRAyhLluQryFU9xyAO3OPjEn1+cUNUfiZKLC1nWipxJ7KcsQ+/AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fDJnUkG7FvdmRzIT/slXXJNfhxARKcayWNK2CqOC9jE=;
	b=RXXZO9WSjOyCvakG3tZ6VDslXGiovowXjYCIDBg+jUX1f37ZRaQ9fryAGKzGJmDEd2iP
	 ghNk0EoiTscqsawK/RAhtAau+ooZGR4JPHKmZXBZTaD9hg+hpvKzM1uKjoLICN6Hc23z8
	 8UfKkFr3MMGG/ubn+i2JuBLDlXGtZCLCTDyQH8vcP4KK5jPFKaPLUOoNkFWXEayv6pcM9
	 S99Rx0Wrzat7ibe569NrZ0s4hDsicKO2Gw1AYhUNwOPQgNtn9N2SOk7uixnrM+isUS2Pu
	 Uf8aFwmlBePHN+ckeyS4RQHzUVTFxhQGjRd7FJurPDZpSYZ4Ge56wsHcymc5shz7bVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZslVd22X;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5341160A2611
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5341160A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZslVd22X
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1583549f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480695; x=1797085495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fDJnUkG7FvdmRzIT/slXXJNfhxARKcayWNK2CqOC9jE=;
        b=ZslVd22XK0vsK/TCBg0xlITYaDa1Aba+M7ihTH560N/zNPnmMfh42aVuEYwYLcR3oG
         LIk7QzdzejOVnP4HGyIQ+dFUbaMpsf/Tr4mSTa6hd8zSH42zeM7g2JVtbvjemE2UdTwD
         M2dtYbE3Ogz+Xz0VqIRoLpFt1s+9bGU2RGzR0gowQks8aKiHFWgI+WbsMiOPfiRTtzPE
         Nr0/IFN3wOad9CWwcePPQuyengl76Fr8OfGjDzeLyxJWg+0JSZyXr9rQfV901hL7s17u
         FBIgpxB8PLwr+SufTYXG4728kTPbUACTF2Sp2BYQ1Guz4wozRAe1TzIE6VDhZNDvh4Oy
         Z5aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480695; x=1797085495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fDJnUkG7FvdmRzIT/slXXJNfhxARKcayWNK2CqOC9jE=;
        b=vE4KJpCFhr8AnRocjtx8k23030PdnAJKpuRPlLG5Xc7hj+DkFLKovHc/ce4kaBOF0V
         z0DYPgauHZ/RfwpMm2i6mu8/zPon/pBi5TzkOiPlZWkn4udZmrQS6eOUy2Q499W4U2xK
         +HdhRAH8fxO5rEIMR0jfUVp6qaMoA7wbM/KiG34S3hQpBnMZ1yJXgaNaVWkxaqFqcVQ4
         J6XcvPzOO+78m15l79W787uLM62pFfoBy69Vwup393qMGmvbuxlecGvoc5ye5rEQZPff
         RXIR1aX/glctZQitfZg8ho2prlJpISzYOdFgOeodgf9rT2+6E689BQ2F/BdqX6uwWf1v
         wrMQ==
X-Forwarded-Encrypted: i=1; AL+hErEY9gNTK4R5OGUkI6z/1ZDibYFk+CMLslc1RRC47jZOpjMX9SRGhH7sfibQexr+tDxRxolNgqDU28iJPJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9fK4iCXcmXlOIzM3D46ndSue0JhYZC9mIw2FRL+Bd02HVD2lk
	kjm0HHO8QuBSQ3E6a1/KS4V90oB2cdk4zsPbubmAt7PgnUj55Y5kVlLO
X-Gm-Gg: AZFdTZchQDm30V4UxvEUPBDwqplDJhiw0J4jg1PRDhuB/U6vKXA3Eo37jLlPgbCVVO4
	POIjoQZcobYuirm9Q0dCU8nqLXD/ww1jZwpCS1TkEbW6FRKDz3gDUWA4l8PaW9umG90ftp8pRqR
	f83IG9zwJ2PI1kf5LhzGUdbzN7cgbsMQXXR11EJFhfAq9v+aqH/UUHMq6PPhnwzZy3ddpzmI02V
	m8OmiTRHXMKe7B1cyfe1BA/x1is3NdAgd4Rz9zkfdCZsVCC/PSGFwfxXHC9tN2CS2MlUe5ascne
	t8VhvOzYCsgcCPKVGSb8alZAStGzEuov5QwneON3jhSHuW/qUaiVFmhx9YkBUSHafhWSRmQGDiH
	x7X9QLACzqlg209BYvoZU+crC1L80lmlvubeEnDGtwachVqqInvn4t/O/UBULCdjMfNl5HPTBBN
	BwfPJuCoMuNg5M017Y1g/kG4TLNG+ShQafqaONAyg5tJVkUNEpQZySgrZxRvBv0fL94SLS0Ua47
	RBbxPYcWwCTXq8DvbK54hWwqy7M/Bosphq6jIGyZVtQ6N+sr/0xcydMJSSUhvqvac3KBdJNdurF
	mr2rHuvpC0fGTsHvPmCMl+Qt
X-Received: by 2002:a05:6000:98b:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4d382e474c2mr7658636f8f.39.1796480694594;
        Sat, 05 Dec 2026 06:24:54 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:54 -0800 (PST)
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
Subject: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor out set_preserve()
Date: Sat,  5 Dec 2026 15:24:02 +0100
Message-ID: <20261205142411.164484-4-koray.fra@gmail.com>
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

Move FILE_ATTR_SIZE_* constants from the user-facing
include/uapi/linux/fs.h to the internal include/linux/fileattr.h.

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           | 26 +++++++++++++++++---------
 include/linux/fileattr.h |  4 ++++
 include/uapi/linux/fs.h  |  3 ---
 3 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..77e2f1bc22ad 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 79371aa93a61..d9e89e171f3e 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -3,6 +3,10 @@
 #ifndef _LINUX_FILEATTR_H
 #define _LINUX_FILEATTR_H
 
+/* Version UAPI's struct file_attr based on size */
+#define FILE_ATTR_SIZE_VER0 24
+#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
+
 /*
  * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
  * flavor. They must NOT include flags that are read-write via one API flavor
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index a13c7b32a1bd..f77e2b929f6d 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -240,9 +240,6 @@ struct file_attr {
 	__u32 fa_cowextsize;	/* CoW extsize field value (get/set) */
 };
 
-#define FILE_ATTR_SIZE_VER0 24
-#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
-
 /*
  * Flags for the fsx_xflags field
  */
-- 
2.56.1.dirty

