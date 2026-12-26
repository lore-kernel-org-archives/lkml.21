Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275137;
	b=LID/CQ7lee/8OQtHXi/cvFf2x4oRZcRQToX+ayni5poTm3/cfYLhEPq0mBz5ft83OJju
	 MF02eGk9WYghgRp7WeQ2BTyohmixfS16vCSLNzuZrSY8W6EvG/CXeN8kBqOaN+XxCQIen
	 WnNsAloQhX5MOsBCe8SOIJg/LGL9LMMPnxxalZnVq93YES9tt2xIPbXlL3jXlEaPHiPER
	 KX6AueTFWa5Gkl0k3rSIHReHGMCVRUgEsRRpz6vPNkQX4WIWsICIHUbR8vWuW40xlJx1j
	 q8Ma1FVtwtNw2L2/YQ0fzDu24YFO1PkIaK48RI5oJ0t4v8DScfhEY/dWZE3tBTA+i6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275137;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Utty36ol0JX35afqwx1/CEz6lkp/1Cn858BYx6sWFM0=;
	b=rPUF0pUlY3QmfP70lsvy4vJ4KMwOaAUG6dm7ZJ5IeZDDQMPWtKEgEZhH6EuZCknqucI4
	 qRo3oN7rDSxnkbY/mLkpRyAzd62eSH3U/u/qt2JdiGUWotFWBIsvCzj7UdScagm17rq7k
	 nuA5zPMPcxnjOk+k8a1cHdntgw8djZq09ECUkJR43nnUIsH+pwDzQvE2D9RmFa/Id/qaQ
	 MOf8y5p4ww459jC9Ktsc/o+YS/bov71HLP3aKFrAeVj0XWI2ChzQePXJFHYKuxAWbRadg
	 LJmWuRdPDG9qsneC01wTienAUSrTGtMuk5FWbIi1wYFkGb7N00/Wmag6m9mo8IS+X9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC439606A33A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC439606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d397221d8so224799eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:52:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275136; x=1798879936;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Utty36ol0JX35afqwx1/CEz6lkp/1Cn858BYx6sWFM0=;
        b=2lmz+BYPQy1N5N33tlUaGZwLiDwg26FQVyJYyyCVslhHaybwJ3MPGQLTHyvdivQ7A5
         n4koftohFSMboDAvkt5CejiDuM5sene0PtchrLA6fGWdqHc7zkA4Jaxk/bPJ75TLaQBr
         j0DRhBdnJh18EAUWAEB2y+Vi6mfMU1wQRUiJ5QCvSgAtzIPDeDZWxzqG/dDGvHQq2ooj
         zQ8Zt+86a/Tv6+ID/ZZ0/LnVaWRWljOGJ8xlBNyvvc38PQp2y6aqowS13r7ukjk4wuYE
         8usYQt2EXupErYHP1bt+gNufEUtSBvKjDpl6oGF2FwWr0gvAyjJU8vTegKc6F4/VFu72
         5LfA==
X-Forwarded-Encrypted: i=1; AL+hErEqtu78J5xOf0N1b3DQRthCm3dHVv7sqAoD6W2vCccOEH9eRNRHfiTXXAejFLW28JwDcCELALouo8SD9cU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0pciovp7PrwOS50/WlMkiFLoamyaFu2XpsRC+M05cLAajSC6a
	bsS+nZy6B/ThKZVLP7kxXIPPsvRHfgxhlAN3+SMCXH9TG0UJAl0pio5i
X-Gm-Gg: AZFdTZcQGUcXfH2F1HN4ZR2oxkjNQBcGAkUcAmvI9lXSc77iURzp4n+davWjTJGqqWg
	BbiJj3jDJho10VOtBjypc5w05FQJwTEY5EEYV1W/AddBVmLx04bUMAVFdK1RmAGXV0PTmXjG2M7
	AZdqmuKan+k5dnMSBvMU27t/m/S5TheAikoglcEYQICLUBdznacUYWhJ01bgbGabJtJi7gMPnRt
	6SqN/JT6QO2LYRoirsUBgghzmbwTsHBP726sCDGO/oUsUrmju4QiAgWken73QDgtVh7mjkvdUBC
	n5Ebzr9/EVHhmUCIBRbDcAbElynHbgSfG7Tzs3fRM8oUIwmybSRX9fwmayISxm9FcHOd86Jf118
	1pO7CIEawHb42ZFiYdFUSb2yFbPFpaxt6OhWDXSABkKgeMt8xRtZlykfIgHDSjHtr4jBcTEEmYI
	1zocRdVGYmsu302K1POjHqTfidY2uaBIUesClnbRja1jtBFDA9mOgWYAtCF1jWP4TzS7BLMrL1d
	uHTjf7tDOo02WRp35lb4cGD1af7yuZOR/ruXitMWLN1Ssnj6t+RbC/eQFEj9wuQyfPrixOHGK4l
	lyefMh6u1GYr9ZCKW2LbbjqwPu7ROF0MP+jL7growzGt4bewMJ9XUYhUmjbIqrLzoZcTwNiQ
X-Received: by 2002:a05:7300:6d06:b0:38d:a31:3aac with SMTP id 5a478bee46e88-38d0a313ec9mr17724784eec.11.1798275135898;
        Sat, 26 Dec 2026 00:52:15 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm63369660c88.9.2026.12.26.00.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:52:15 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, bfields@fieldses.org
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] fs: break leases before truncating files on open
Date: Sat, 26 Dec 2026 16:52:11 +0800
Message-ID: <20261226085211.2926933-1-yifeichu24@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An O_RDONLY | O_TRUNC open modifies a regular file, but the lease check in
do_dentry_open() interprets the open flags as a read-only request.  As a
result, a read lease or delegation is left in place and a write lease is
only downgraded.  do_open() truncates the file later in handle_truncate(),
after the filesystem's ->open() callback has run.

This can silently truncate a file while a read lease is active.  It can
also make an open fail with -EWOULDBLOCK after a filesystem has already
truncated the file in ->open(), as happens with atomic O_TRUNC handling in
FUSE.

Treat O_TRUNC on a regular file as a write-mode lease request in the
existing do_dentry_open() check.  This breaks the lease before ->open()
without adding a second check for writable truncating opens.  For a
read-only truncating open, take write access before opening and hold it
through handle_truncate(); this prevents a lease from being granted in
the interval between the lease check and the truncate, as in
vfs_truncate().

Fixes: f3c7691e8d30 ("leases: fix write-open/read-lease race")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/namei.c | 32 ++++++++++++++++++++++++++------
 fs/open.c  |  7 ++++++-
 2 files changed, 32 insertions(+), 7 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4293,13 +4293,18 @@ static int may_open(const struct mnt_idmap *idmap,
 	return 0;
 }
 
-static int handle_truncate(const struct mnt_idmap *idmap, struct file *filp)
+static int handle_truncate(const struct mnt_idmap *idmap, struct file *filp,
+			   bool write_access_held)
 {
 	const struct path *path = &filp->f_path;
 	struct inode *inode = path->dentry->d_inode;
-	int error = get_write_access(inode);
-	if (error)
-		return error;
+	int error = 0;
+
+	if (!write_access_held) {
+		error = get_write_access(inode);
+		if (error)
+			return error;
+	}
 
 	error = security_file_truncate(filp);
 	if (!error) {
@@ -4307,6 +4312,7 @@ static int handle_truncate(const struct mnt_idmap *idmap, struct file *filp)
 				    ATTR_MTIME|ATTR_CTIME|ATTR_OPEN,
 				    filp);
 	}
-	put_write_access(inode);
+	if (!write_access_held)
+		put_write_access(inode);
 	return error;
 }
@@ -4800,6 +4806,7 @@ static int do_open(struct nameidata *nd,
 	int open_flag = op->open_flag;
 	bool do_truncate;
 	int acc_mode;
+	struct inode *trunc_inode = NULL;
 	int error;
 
 	if (!(file->f_mode & (FMODE_OPENED | FMODE_CREATED))) {
@@ -4846,17 +4853,30 @@ static int do_open(struct nameidata *nd,
 		mnt = mntget(nd->path.mnt);
 		do_truncate = true;
 	}
 	error = may_open(idmap, &nd->path, acc_mode, open_flag);
+	if (!error && do_truncate && !(file->f_mode & FMODE_WRITE)) {
+		struct inode *inode = d_inode(nd->path.dentry);
+
+		error = get_write_access(inode);
+		if (!error) {
+			ihold(inode);
+			trunc_inode = inode;
+		}
+	}
 	if (!error && !(file->f_mode & FMODE_OPENED))
 		error = vfs_open_consume(&nd->path, file);
 	if (!error)
 		error = security_file_post_open(file, op->acc_mode);
 	if (!error && do_truncate)
-		error = handle_truncate(idmap, file);
+		error = handle_truncate(idmap, file, trunc_inode);
 	if (unlikely(error > 0)) {
 		WARN_ON(1);
 		error = -EINVAL;
 	}
+	if (trunc_inode) {
+		put_write_access(trunc_inode);
+		iput(trunc_inode);
+	}
 	if (do_truncate) {
 		mnt_drop_write(mnt);
 		mntput(mnt);
diff --git a/fs/open.c b/fs/open.c
--- a/fs/open.c
+++ b/fs/open.c
@@ -934,5 +934,6 @@ static int do_dentry_open(struct file *f,
 	static const struct file_operations empty_fops = {};
 	struct inode *inode = f->f_path.dentry->d_inode;
+	unsigned int lease_mode;
 	int error;
 
 	f->f_inode = inode;
@@ -981,6 +982,10 @@ static int do_dentry_open(struct file *f,
 		goto cleanup_all;
 
-	error = break_lease(file_inode(f), f->f_flags);
+	lease_mode = f->f_flags;
+	if (S_ISREG(inode->i_mode) && (lease_mode & O_TRUNC))
+		lease_mode = (lease_mode & ~O_ACCMODE) | O_WRONLY;
+	/* O_TRUNC modifies the file even for a read-only open. */
+	error = break_lease(file_inode(f), lease_mode);
 	if (unlikely(error))
 		goto cleanup_all;
 
-- 
2.43.0
