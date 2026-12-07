Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642294;
	b=131mVhMbuomnfL5MLuKa5cMujaD+DfltccFmgkc58KDJu3KL4UjcXxoVDarY9FN5Etlw
	 TnhLmHV7XTwm4qpeaFqgFysBpNgO3vQKF1YPAqTrUGiacYLyXCI5bTtAMQ94La0y0jHYt
	 zcGveeYdUUgyyYOH0uUMApE8Vp2hYeB6Ll/qJLYuzV54ErIj9weApQIoICz5zvQYk2bYE
	 FwjilP443USrwUALkC/hq+IRIItWsfwRFIQ1LmnKKUjj4Srz5vK9tTO8GvBqXycJoTBQ9
	 HDmeoB4tOo0hgfewOf7M54xrG2DUiPBDPaO89vUeXiRDfsd6wESJ7LNdBoa2EB40SqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642294;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G8Fi95hmFZONedUpYYBLQ83ZbA4O6nR+rtAIJIatkao=;
	b=MbrDYdDALJVBiXLiHpPu6lPd1D0l9H9Ac3Mi8t5q5KPZEZCvq/1WgYgOMVpNZQ/5LiFZ
	 7d3ZU+YYPDzsFFbLT+72jA2nyp/QWW4tX0RktsLz9dnVnMttSnaFJzrBoUURGpkRbsOJN
	 QW/eMHf0Y0YWNI/+DABRzP5mdmW/utvgAPZSzwsJ02XIBXMZHHrAMSF7mYNwfutq3F9zx
	 EaFBnDiK7/Sb8OO8CnBbhO6e9d/C6t8imprpAZR9/6Rpb+vbjRawowQmBPdh05L7+zorS
	 pSByHaacv7Rejo5dbq0D5SlXqNzH+d5oPUGkewNhDlVwIYzwN/urN525OxxIhqNSg2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3jtAZ+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0BB606A684
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3jtAZ+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C4C1F00A13;
	Mon,  7 Dec 2026 11:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642293;
	bh=G8Fi95hmFZONedUpYYBLQ83ZbA4O6nR+rtAIJIatkao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M3jtAZ+Wk1xN2+HqQna/aXocZOxHmdUG5dxgQxG1VLRNb93wzcysybBfh4A7w7WN/
	 a8z09sDIBcSdHDp97VGDJeVsUFbMjYBdrH5aQOPYDLqqYjKGCdU9Z6yCBaWwMlgS9K
	 ExLmUL5VfadxgtKNfeaUKzCDIt51kjXE2Hm6b+UiUq2rti6pG0EwUplH8qTLvOyvBK
	 mSbiJwg1usAhB/RYQdF3tm8/lO1DbrVFanjBZtrCS9is2X/J5geyrnDYw5zIuG39c9
	 UkaWly1otTvhuQ9O2jCCkS77PRTRKPO/lpCieR+CECXTM1QW6pmMF3lbaAzOL3Jm2M
	 x7xCLguY9MVTg==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>
Subject: [PATCH 5/5] f2fs: support no-wait in timestamp update and suid/sgid removal on write
Date: Mon,  7 Dec 2026 11:18:06 +0000
Message-ID: <20261207111801.3397360-10-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207111801.3397360-6-chao@kernel.org>
References: <20261207111801.3397360-6-chao@kernel.org>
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

From: Chao Yu <chao@kernel.org>

f2fs_write_checks() calls file_modified(), which ignores IOCB_NOWAIT, so
a no-wait write may block in file_remove_privs() -> notify_change() ->
f2fs_setattr() when it needs to remove suid/sgid. kiocb_modified()
should be used instead, it returns -EAGAIN for no-wait write rather than
blocking.

However, since commit 85c871a02b03 ("fs: add support for non-blocking
timestamp updates"), generic_update_time() refuses to update timestamps
for IOCB_NOWAIT if the filesystem implements ->dirty_inode, as
->dirty_inode may block:

int generic_update_time(struct inode *inode, enum fs_update_time type,
		unsigned int flags)
{
	...
	if ((flags & IOCB_NOWAIT) && inode->i_sb->s_op->dirty_inode)
		return -EAGAIN;
	...
}

f2fs implements ->dirty_inode, so w/ kiocb_modified() alone, every
no-wait write which needs to update mtime/ctime, i.e. almost every
no-wait overwrite, would fail w/ -EAGAIN:

xfs_io -f -d -c "pwrite -q 0 8192" -c fsync /mnt/f2fs/file
sleep 1
xfs_io -d -c "pwrite -N -V 1 0 4096" /mnt/f2fs/file
pwrite: Resource temporarily unavailable

f2fs_dirty_inode() doesn't block, it only adds the inode to the dirty
list w/ spinlock held, so let's implement ->update_time for regular
file, which calls inode_update_time() and __mark_inode_dirty() directly,
as suggested by the comment in generic_update_time(), to update
timestamps for IOCB_NOWAIT as well, and then use kiocb_modified() in
f2fs_write_checks(), then above no-wait overwrite succeeds:

wrote 4096/4096 bytes at offset 0

Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/file.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 4d7e59408308..b2de8ff6fbb7 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1395,6 +1395,22 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return err;
 }
 
+/*
+ * f2fs_dirty_inode() doesn't block, so timestamps can be updated for
+ * IOCB_NOWAIT as well, generic_update_time() refuses that for any
+ * filesystem w/ ->dirty_inode.
+ */
+static int f2fs_file_update_time(struct inode *inode,
+				 enum fs_update_time type, unsigned int flags)
+{
+	int dirty = inode_update_time(inode, type, flags);
+
+	if (dirty <= 0)
+		return dirty;
+	__mark_inode_dirty(inode, dirty);
+	return 0;
+}
+
 const struct inode_operations f2fs_file_inode_operations = {
 	.getattr	= f2fs_getattr,
 	.setattr	= f2fs_setattr,
@@ -1404,6 +1420,7 @@ const struct inode_operations f2fs_file_inode_operations = {
 	.fiemap		= f2fs_fiemap,
 	.fileattr_get	= f2fs_fileattr_get,
 	.fileattr_set	= f2fs_fileattr_set,
+	.update_time	= f2fs_file_update_time,
 };
 
 static int fill_zero(struct inode *inode, pgoff_t bidx,
@@ -5759,7 +5776,7 @@ static ssize_t f2fs_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	 * Do it after zeroing post-EOF data, so that a failed write won't
 	 * update timestamps or remove suid/sgid.
 	 */
-	err = file_modified(file);
+	err = kiocb_modified(iocb);
 	return err ? err : count;
 }
 
-- 
2.49.0

