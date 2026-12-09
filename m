Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860296;
	b=M9/16Ij6/JhIlQ+ZrZVlQQi2XnNY5e2QT0IgTsAjij0It1KHZUVslOEL3lXINLS+mabU
	 UXtmZG72lP2eNHQwKUok3PKj5dV5+m5u7wzeV08CuIr2V+Yg5y4eiamT+Cx8Dv29sTjsQ
	 lyaW2XIBtZXe4YGw9lLSCfVDZDIO53/Rn6DC2A08WsiIMSKH6FVkGuVekiuHIEucyffVW
	 G5XCywPdQWUO79zMGfe9vlS/WzUSusBc+EIHz+YkDMrRe1iz4Jnf3ACIjgC3CL8u8kGok
	 9wI6HQ0BUZZeFNKyt8Tll2YpAOzaekEFYr5MAl26dzflhrU/3+Sx72YHH4ZcB6g+KSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860296;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=q3UvCa9I9SxglALDaPXAG6D+9mf24LuuOXRYC3IsXuU=;
	b=R+2TtR2FiA45qmsL7CWDcMhLPgVE6E8WmZ4Ee5PSaktj8WOquijd3u+0WWTgKSfivnih
	 8rp46BkxzzQk1DpeyIvV6+fbUtY/aqszlK1qqg9XjwvF3kUdylujtcTB6QSwolPCRA9S0
	 TKXLuXPQS/jCHQ680rr8V6cFsXB3JZY2xII5lU2aVd9Qr+rN9LWuI8ecjsjRWhBjLAoHt
	 3UHptIuGn1RqbzNPjcw07YFOB4E0vDluLOcMiO2l44E1hSJ4I5g6w7YdrrfuyHg5bSGO+
	 wD3f27NmR9ua+8NLin97fX6zfXxPpje45ILyHMWNM+jCwWR6E98pDT3ThGHpQQ1c4Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=J1O+3YrE;
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=bA63L6Gs;
	arc=none smtp.remote-ip=188.121.53.81
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [188.121.53.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F2B606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F2B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=J1O+3YrE;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=bA63L6Gs
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRRQxFYOt; Wed, 09 Dec 2026 23:51:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860282;
	bh=q3UvCa9I9SxglALDaPXAG6D+9mf24LuuOXRYC3IsXuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J1O+3YrEoM9YyWB8JLvJz+bH2dG/QUFb8yIKuIl8c2qu/YeQesfsAlO6YQz+6GeE4
	 cNxgBdqaJimtGR6djOdfEzw0rg/8PKbwnENO4BONw+Bv4VXM+cn64DqD/4f5vxxSDZ
	 prZIhdejIpu7kcQeKzL8GWkHuYaDkzu203bTQ4B3BPPXkrMCarnkDe111dD2b/qiVG
	 XVv8HDhDbF+Qyup3srPPYUTedscgMm91kQ1HJS6KQqxNSaISzxRVr70drAt1b128qg
	 9ITQnk9cLztiQ5WRvr0Zt7QPSrc9cfISXrLAtvGsuoUz+5mfqt2tDIEFWxCTJ5ia2k
	 sma/929KcrX0Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860282;
	bh=q3UvCa9I9SxglALDaPXAG6D+9mf24LuuOXRYC3IsXuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bA63L6Gsg1oVlvNHh0Nl8ZfqwdizudQpI9TPpH5sGVqNJG+Bxu5KruR0AUKEKv1+r
	 nUv1v2cxqULD/OtJ6gattsNutEO7rOCstnTTvpUJCwfCLwDCrHcc9W7crY5E2cnXdf
	 8HQsISkZvvBWw+LOuzMisvznSZwPuSfW8UZMIr4qcsEgthp8lwkOkRxYbFW19YZesg
	 XI+y2AHrmVeTTx9YNq72ppSitkXyENejpMjmcb4JcnZCAY7/tUqsXifqwQuSklAJIy
	 fnPmA8s9vw/hqBY/nwSSGNYQy5ShWwtM6D1bOzNPObqBTlUWI7GhNfDhcdobKABg0B
	 kezt4DK0GTOWA==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e97a
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=zrJx8fS5UJxIVRjR8XIA:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: 65637f89555b03cac25472a4f3f84415:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 09/23] Squashfs: don't compute start or alloc memory on empty directory or index
Date: Wed,  9 Dec 2026 23:50:35 +0000
Message-ID: <20261209235049.821595-10-phillip@squashfs.org.uk>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209235049.821595-1-phillip@squashfs.org.uk>
References: <20261209235049.821595-1-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfIF0yEykvXWrWzy119z8JOIifAUGncVVPWodV3upIWLLDq6OjY9nPf8AKdW3agXhuF0YScOfuInJiAsbMwRJKjWUDJPsftg5gmin95whslglv6lVXRKZ
 TN+tzNtXXbGOSgw4DzuyCdhhnW0zRMv5GKgr6TLMI2P6jaRaG1zYkSExDoUmzNXE9aak1XBwBCRfs3cSwwGybhaFcsXsnp+m/VEPdewoHV1Rcc3NtiJyfBVE
 sNZ8w2YqlhFJbxV9vgc5tFQWeCSCN9maqratSyhRTfPHiKM2srjOORRaCdhAS5Zl

If a directory is empty (length equals 3), then there is no data to be
read from the filesystem.

This means we can optimise directory reading and lookup with empty
directories by skipping allocating memory to read data into, and
also skip computing the start location.

If the directory index is also empty, we can also skip allocating
memory when reading the index.

This commit also fixes the TRACE statements to display the start
and offset of the directory data within the directory table,
rather than the computed location on disk, or the incremented values
after squashfs_read_metadata() has been called.

It also adds sanity checks to ensure that the directory length is not
less than 3 bytes.

Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
---
v4:
  - Ensure allocation is freed when jumping to finish label in
    squashfs_readdir()
  - Correct TRACE statement to use dir in squashfs_lookup()
---
 fs/squashfs/dir.c   | 31 ++++++++++++++++++++-----------
 fs/squashfs/inode.c | 16 ++++++++++++++--
 fs/squashfs/namei.c | 32 +++++++++++++++++++-------------
 3 files changed, 53 insertions(+), 26 deletions(-)

diff --git a/fs/squashfs/dir.c b/fs/squashfs/dir.c
index cd3598bd034f..28b4e5f2b90b 100644
--- a/fs/squashfs/dir.c
+++ b/fs/squashfs/dir.c
@@ -99,19 +99,14 @@ static int squashfs_readdir(struct file *file, struct dir_context *ctx)
 {
 	struct inode *inode = file_inode(file);
 	struct squashfs_sb_info *msblk = inode->i_sb->s_fs_info;
-	u64 block = squashfs_i(inode)->start + msblk->directory_table;
-	int offset = squashfs_i(inode)->offset, length, err;
+	u64 block;
+	int offset, length, err;
 	unsigned int inode_number, dir_count, size, type;
 	struct squashfs_dir_header dirh;
-	struct squashfs_dir_entry *dire;
+	struct squashfs_dir_entry *dire = NULL;
 
-	TRACE("Entered squashfs_readdir [%llx:%x]\n", block, offset);
-
-	dire = kmalloc(sizeof(*dire) + SQUASHFS_NAME_LEN + 1, GFP_KERNEL);
-	if (dire == NULL) {
-		ERROR("Failed to allocate squashfs_dir_entry\n");
-		goto finish;
-	}
+	TRACE("Entered squashfs_readdir [%llx:%x]\n", squashfs_i(inode)->start,
+			squashfs_i(inode)->offset);
 
 	/*
 	 * Return "." and  ".." entries as the first two filenames in the
@@ -142,6 +137,19 @@ static int squashfs_readdir(struct file *file, struct dir_context *ctx)
 		ctx->pos += size;
 	}
 
+	if (i_size_read(inode) == 3)
+		/* The directory is empty, nothing more to do */
+		goto finish;
+
+	dire = kmalloc(sizeof(*dire) + SQUASHFS_NAME_LEN + 1, GFP_KERNEL);
+	if (dire == NULL) {
+		ERROR("Failed to allocate squashfs_dir_entry\n");
+		goto finish;
+	}
+
+	block = squashfs_i(inode)->start + msblk->directory_table;
+	offset = squashfs_i(inode)->offset;
+
 	length = get_dir_index_using_offset(inode->i_sb, &block, &offset,
 				squashfs_i(inode)->dir_idx_start,
 				squashfs_i(inode)->dir_idx_offset,
@@ -211,7 +219,8 @@ static int squashfs_readdir(struct file *file, struct dir_context *ctx)
 	return 0;
 
 failed_read:
-	ERROR("Unable to read directory block [%llx:%x]\n", block, offset);
+	ERROR("Unable to read directory [%llx:%x]\n", squashfs_i(inode)->start,
+			squashfs_i(inode)->offset);
 	kfree(dire);
 	return 0;
 }
diff --git a/fs/squashfs/inode.c b/fs/squashfs/inode.c
index 66858fabed1a..96b5b9c336dd 100644
--- a/fs/squashfs/inode.c
+++ b/fs/squashfs/inode.c
@@ -257,8 +257,14 @@ int squashfs_read_inode(struct inode *inode, long long ino)
 		if (err < 0)
 			goto failed_read;
 
-		set_nlink(inode, le32_to_cpu(sqsh_ino->nlink));
+		/* The directory size must be 3 or larger, as it includes "." and ".." entries */
 		inode->i_size = le16_to_cpu(sqsh_ino->file_size);
+		if (inode->i_size < 3) {
+			err = -EINVAL;
+			goto failed_read;
+		}
+
+		set_nlink(inode, le32_to_cpu(sqsh_ino->nlink));
 		inode->i_op = &squashfs_dir_inode_ops;
 		inode->i_fop = &squashfs_dir_ops;
 		inode->i_mode |= S_IFDIR;
@@ -282,9 +288,15 @@ int squashfs_read_inode(struct inode *inode, long long ino)
 		if (err < 0)
 			goto failed_read;
 
+		/* The directory size must be 3 or larger, as it includes "." and ".." entries */
+		inode->i_size = le32_to_cpu(sqsh_ino->file_size);
+		if (inode->i_size < 3) {
+			err = -EINVAL;
+			goto failed_read;
+		}
+
 		xattr_id = le32_to_cpu(sqsh_ino->xattr);
 		set_nlink(inode, le32_to_cpu(sqsh_ino->nlink));
-		inode->i_size = le32_to_cpu(sqsh_ino->file_size);
 		inode->i_op = &squashfs_dir_inode_ops;
 		inode->i_fop = &squashfs_dir_ops;
 		inode->i_mode |= S_IFDIR;
diff --git a/fs/squashfs/namei.c b/fs/squashfs/namei.c
index 2260a3f05fde..30e9383f0992 100644
--- a/fs/squashfs/namei.c
+++ b/fs/squashfs/namei.c
@@ -72,6 +72,9 @@ static int get_dir_index_using_name(struct super_block *sb,
 
 	TRACE("Entered get_dir_index_using_name, i_count %d\n", i_count);
 
+	if (i_count == 0)
+		goto out;
+
 	index = kmalloc(sizeof(*index) + SQUASHFS_NAME_LEN + 1, GFP_KERNEL);
 	if (index == NULL) {
 		ERROR("Failed to allocate squashfs_dir_index\n");
@@ -126,13 +129,20 @@ static struct dentry *squashfs_lookup(struct inode *dir, struct dentry *dentry,
 	struct inode *inode = NULL;
 	struct squashfs_sb_info *msblk = dir->i_sb->s_fs_info;
 	struct squashfs_dir_header dirh;
-	struct squashfs_dir_entry *dire;
-	u64 block = squashfs_i(dir)->start + msblk->directory_table;
-	int offset = squashfs_i(dir)->offset;
-	int err, length;
+	struct squashfs_dir_entry *dire = NULL;
+	u64 block;
+	int offset, err, length;
 	unsigned int dir_count, size;
 
-	TRACE("Entered squashfs_lookup [%llx:%x]\n", block, offset);
+	TRACE("Entered squashfs_lookup [%llx:%x]\n", squashfs_i(dir)->start,
+			squashfs_i(dir)->offset);
+
+	if (len > SQUASHFS_NAME_LEN)
+		return ERR_PTR(-ENAMETOOLONG);
+
+	if (i_size_read(dir) == 3)
+		/* The directory is empty, and so there's nothing to do */
+		goto exit_lookup;
 
 	dire = kmalloc(sizeof(*dire) + SQUASHFS_NAME_LEN + 1, GFP_KERNEL);
 	if (dire == NULL) {
@@ -140,10 +150,8 @@ static struct dentry *squashfs_lookup(struct inode *dir, struct dentry *dentry,
 		return ERR_PTR(-ENOMEM);
 	}
 
-	if (len > SQUASHFS_NAME_LEN) {
-		err = -ENAMETOOLONG;
-		goto failed;
-	}
+	block = squashfs_i(dir)->start + msblk->directory_table;
+	offset = squashfs_i(dir)->offset;
 
 	length = get_dir_index_using_name(dir->i_sb, &block, &offset,
 				squashfs_i(dir)->dir_idx_start,
@@ -218,10 +226,8 @@ static struct dentry *squashfs_lookup(struct inode *dir, struct dentry *dentry,
 	err = -EIO;
 
 read_failure:
-	ERROR("Unable to read directory block [%llx:%x]\n",
-		squashfs_i(dir)->start + msblk->directory_table,
-		squashfs_i(dir)->offset);
-failed:
+	ERROR("Unable to read directory [%llx:%x]\n", squashfs_i(dir)->start,
+			squashfs_i(dir)->offset);
 	kfree(dire);
 	return ERR_PTR(err);
 }
-- 
2.47.3

