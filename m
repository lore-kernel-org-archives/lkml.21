Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652802;
	b=Dx7KYwB6rIchFLFI7jRIxbTrGIYstR4oYrqp07wG++9N5Vpcfe1QQKUC0tUulNy7tEzi
	 alR9UkpqS7/GHl46JI+8B1JlHqQhKOyxtCtyoag8UmhnGSypZgRK3hsqaHZxH/FUbBp60
	 M+W4qpsjsRtiUUFru0Pbh+ftaKnThJ/lJPTSgzV+b6W9QnakWOMajGrLgQdxdPIzrcgSj
	 4l/Lq9hN/sShbcnpyvyqp/4m87KeAbdhDSDH0ZZ+2bWQcACB1lXP9NW+joqhVNRqRUyY+
	 PAPXRvnjILeNzpANQZ723BZiIy99pO52+NRCGJhGfmQ2+/mSEnWlgOpluIC6eY3N69Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FERUOb48qhGy5e8CRWd7sDc6EsCPrHgZ0oLXGtqivr8=;
	b=JsNsI5XA2yIKBp2moHy/om2iIx9LFTilAKmlpsKysngZa/ijooOvZf9MI5PMZz6GOv7h
	 vz7OwXdIFFyq810K/Seoa19iyD0VNcdEMn6W7SnSUqdPufopio8e0h4yQ/X1MuLUYrolC
	 3a5i/O+Rg7FnvxU2nAMOs8AZvV1++8JFIBelRlu1ghG+2havbwuK9d9OVkihkU4v5QOfh
	 qJ97Fgp/HCJ4ZYisvEECFs24vWMzeNtPoneWyNjZwLNn7rZauU8uIjvrn+dV/bHs3tO/s
	 hDS5asQQGmixXzhk/UnuYxY67FmDvKbjKocEpefjf3qYf7AXGX0VvsEDOlxQeiuyGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="UA/JVQDk";
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4196606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4196606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UA/JVQDk
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c4d288b67ccso263465666b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796652800; x=1797257600; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FERUOb48qhGy5e8CRWd7sDc6EsCPrHgZ0oLXGtqivr8=;
        b=UA/JVQDkmd7pzW+D/j/a8eAklxXQz7YvDNPuddrawEJ1h2jzBlregOSgujY/AFfT5x
         Bb7wV5wn6Dpkgp9vdp4XBxHVuBpn4fO//K0ThVlyZnvuXioYgan/B0Pb4LY3A4CILpt7
         pdg5/5oQ70lppWMxFGsnBx1MKeM4SwOv+ZGtljbgJjgsLjIBn2DUc+z8daXCLw0Jz1Jv
         ZW/KIWyF33zeWqvFmx/t89jmKo1XCJs1P8Zto14QvjUWk1s0AMRAT+8zBx12v/xGvyzH
         t3g6ZfBGaK8/RQdhb6OGSNkbDOZruicfm38MpCaZ8wAMcehii5WljqIR5Pw6htexj6UZ
         MbxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652800; x=1797257600;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FERUOb48qhGy5e8CRWd7sDc6EsCPrHgZ0oLXGtqivr8=;
        b=fiU1U1IdQIKy/7x834B0hqwDhEf0BgZvndIwWp0yc/dgVxtgMZhl6hM2aU1+KhBBq2
         hnqIr5SRIMYrDvsHtkVteyQpn9Z5AHsqx9EWIrqJFPoYI7fS3ebln3ibs7fCxJqM9M9M
         aoKbeTPByA1yAfKvPlzA9Fp9EI4o3CoMXIOutmrAbLWD8O19qx3hSrnJreXBwFSAnv3z
         Z90r1wrfLdcn2ErTmwZM/Wia2u01FEnwpsh/D0E3s6qSCT+TuLNezIYBOTAYmTrchUfk
         uTRFQSY4l8Cyz1Di2A/dlzY+B7SAvD4XH0OXAN07UW6vxRZXVXD8Qdm/a2bdemva1CoR
         MNrA==
X-Forwarded-Encrypted: i=1; AL+hErF0uGDPgboV9KaT75ta2gHJfsyrprsu0DCP5KwNQG+a83eeqCzy2GnDUm4YKB386xyR+gIVDNWTCMWOw0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oJfrWJEJX3MXA5oLurvzVXSv433swQUUiwsX2Uh4xyM+nt8jA
	vy7gpx9jRvzrxm5roFQOlANwXWZnBPy6nCZ1yMFmeHNuxgc1Ah7JSOar8Nx3q3ZHy0kXYSnCPuY
	6TLM/FskznSIIRG0X63qhvg18IciceQ==
X-Received: from ejrn8.prod.google.com ([2002:a17:906:6888:b0:c4c:af4a:3a2])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:960b:b0:c52:5fd7:6fd9 with SMTP id a640c23a62f3a-c5262510517mr731687666b.41.1796652800043;
 Mon, 07 Dec 2026 06:13:20 -0800 (PST)
Date: Mon,  7 Dec 2026 14:12:57 +0000
In-Reply-To: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207141258.4085122-5-jprusakowski@google.com>
Subject: [PATCH 4/5] f2fs: propagate errors from buffered fallback of O_DIRECT writes
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Eric Biggers <ebiggers@google.com>, Daeho Jeong <daehojeong@google.com>, 
	Hans Holmberg <hans.holmberg@wdc.com>, Yonggil Song <yonggil.song@samsung.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

f2fs falls back to buffered I/O for O_DIRECT writes in two places:
f2fs_file_write_iter() when f2fs_should_use_dio() rejects direct I/O
(e.g. compressed files or unaligned requests), and f2fs_dio_write_iter()
for the remainder of a partial direct write. In both cases the data is
then written back and dropped from the page cache by
f2fs_flush_buffered_write() to preserve O_DIRECT semantics, but errors
are lost:

- f2fs_flush_buffered_write() ignores the result of
  filemap_write_and_wait_range(), so a write that fails at writeback
  time (e.g. on compressed files with dm-error in generic/250 and
  generic/252) is reported to the user as fully successful.

- In f2fs_dio_write_iter(), if nothing was written by direct I/O and the
  buffered write fails (e.g. with -ENOSPC in generic/299), the function
  returns 0 instead of the error.

Follow direct_write_fallback(): if the buffered write fails, return the
number of bytes written by direct I/O, or the error if there were none.
If writeback fails, reset ki_pos to the start of the buffered part,
since we don't know how much of it reached the disk, and return the
direct I/O byte count or the error.

For f2fs_file_write_iter(), flush before generic_write_sync() and while
still holding the inode lock, so the error can be returned and the range
can't be re-dirtied by another writer in the meantime.

Writing a part of a compressed cluster marks the whole cluster dirty
(set_cluster_dirty()), so flush and invalidate whole clusters for
compressed files; otherwise dirty pages outside the written range stay
in the page cache.

Also don't fall back to buffered I/O in f2fs_dio_write_iter() for
IOCB_NOWAIT, where f2fs_buffered_write_iter() would just return
-EOPNOTSUPP. Return -EAGAIN instead if nothing was written, so that the
caller retries in a blocking context.

Fixes: a1e09b03e6f5 ("f2fs: use iomap for direct I/O")
Fixes: 92318f20d703 ("f2fs: preserve direct write semantics when buffering is forced")
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/file.c | 77 +++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 61 insertions(+), 16 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 2f36869a7cdc..d624ed10c464 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5899,17 +5899,32 @@ static const struct iomap_dio_ops f2fs_iomap_dio_write_ops = {
 	.submit_io	= f2fs_dio_write_submit_io,
 };
 
-static void f2fs_flush_buffered_write(struct address_space *mapping,
-				      loff_t start_pos, loff_t end_pos)
+/*
+ * Write back and drop the page cache of a buffered fallback of an O_DIRECT
+ * write.  Writing a part of a compressed cluster dirties the whole cluster,
+ * so extend the range to cluster boundaries for compressed files.
+ */
+static int f2fs_flush_buffered_write(struct address_space *mapping,
+				     loff_t start_pos, loff_t end_pos)
 {
+	struct inode *inode = mapping->host;
 	int ret;
 
+	if (f2fs_compressed_file(inode)) {
+		loff_t cluster_bytes = F2FS_BLK_TO_BYTES(F2FS_I_SB(inode),
+					F2FS_I(inode)->i_cluster_size);
+
+		start_pos = round_down(start_pos, cluster_bytes);
+		end_pos = round_up(end_pos + 1, cluster_bytes) - 1;
+	}
+
 	ret = filemap_write_and_wait_range(mapping, start_pos, end_pos);
 	if (ret < 0)
-		return;
+		return ret;
 	invalidate_mapping_pages(mapping,
 				 start_pos >> PAGE_SHIFT,
 				 end_pos >> PAGE_SHIFT);
+	return 0;
 }
 
 static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
@@ -5994,6 +6009,13 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 		ssize_t ret2;
 		loff_t bufio_start_pos = iocb->ki_pos;
 
+		/* A buffered write can block, so don't fall back for NOWAIT. */
+		if (iocb->ki_flags & IOCB_NOWAIT) {
+			if (!ret)
+				ret = -EAGAIN;
+			goto out;
+		}
+
 		/*
 		 * The direct write was partial, so we need to fall back to a
 		 * buffered write for the remainder.
@@ -6002,8 +6024,15 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 		ret2 = f2fs_buffered_write_iter(iocb, from);
 		if (iov_iter_count(from))
 			f2fs_write_failed(inode, iocb->ki_pos);
-		if (ret2 < 0)
+		/*
+		 * Return the number of bytes written by direct I/O, or the
+		 * error if there were none, same as direct_write_fallback().
+		 */
+		if (ret2 < 0) {
+			if (!ret)
+				ret = ret2;
 			goto out;
+		}
 
 		/*
 		 * Ensure that the pagecache pages are written to disk and
@@ -6011,12 +6040,20 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 		 */
 		if (ret2 > 0) {
 			loff_t bufio_end_pos = bufio_start_pos + ret2 - 1;
+			int err;
+
+			err = f2fs_flush_buffered_write(file->f_mapping,
+							bufio_start_pos,
+							bufio_end_pos);
+			if (err) {
+				/* We don't know how much of it was written. */
+				iocb->ki_pos = bufio_start_pos;
+				if (!ret)
+					ret = err;
+				goto out;
+			}
 
 			ret += ret2;
-
-			f2fs_flush_buffered_write(file->f_mapping,
-						  bufio_start_pos,
-						  bufio_end_pos);
 		}
 	} else {
 		/* iomap_dio_rw() already handled the generic_write_sync(). */
@@ -6095,6 +6132,22 @@ static ssize_t f2fs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 			f2fs_buffered_write_iter(iocb, from);
 
 		trace_f2fs_datawrite_end(inode, orig_pos, ret);
+
+		/*
+		 * If buffered IO was forced, flush and drop the data from
+		 * the page cache to preserve O_DIRECT semantics.
+		 */
+		if (ret > 0 && !dio && (iocb->ki_flags & IOCB_DIRECT)) {
+			int err;
+
+			err = f2fs_flush_buffered_write(iocb->ki_filp->f_mapping,
+							bufio_start_pos,
+							bufio_start_pos + ret - 1);
+			if (err) {
+				iocb->ki_pos = bufio_start_pos;
+				ret = err;
+			}
+		}
 	}
 
 	/* Don't leave any preallocated blocks around past i_size. */
@@ -6118,14 +6171,6 @@ static ssize_t f2fs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	if (ret > 0 && may_need_sync)
 		ret = generic_write_sync(iocb, ret);
 
-	/* If buffered IO was forced, flush and drop the data from
-	 * the page cache to preserve O_DIRECT semantics
-	 */
-	if (ret > 0 && !dio && (iocb->ki_flags & IOCB_DIRECT))
-		f2fs_flush_buffered_write(iocb->ki_filp->f_mapping,
-					  bufio_start_pos,
-					  bufio_start_pos + ret - 1);
-
 	return ret;
 }
 
-- 
2.56.1.915.g69d5ec7298-goog

