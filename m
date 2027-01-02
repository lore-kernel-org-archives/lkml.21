Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884778;
	b=uXP7AhxVzgfLVtrm81JLKNyvowIrbGQlxZQyuljAT8d1Ay5UzzMNY0aKsXeRZhsL/Sfj
	 sS2lkOd6RUaLATDa5CedRQcSC+s+LKdwWJzkU2PzFyvLveRgSX+OfimSCyCUL/gfWHNlB
	 I1PJ3qtmahldGkSVdDr80ufrnPF+V7xlJ/jZa6EPAKpaZBZiOBHQMbsUH3aoqBdpCc6Fx
	 7lBv9jixjfSy3jbLQTNNKHX/z5RrIEE69OBIafrGiIzlAMT/Wx4/Bi7pGubaImTQBRGAg
	 zi3b2t/hT2OEs40Uq0s8zn0IJnC44lVPT+wBG01gK6/29V59Clz8lbsLNH0x/cboq0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zVzCOVKXN5UX4ZULA2vYK3NuTg34d3Jf8UYWsVRog+w=;
	b=nUYiVcNctqzIaNCfIy4tnnNYWzHOly1B0DvyzPo+ARCcpYJyjt3v0vS/I+OuDNj9/+sn
	 7oF26JVcd8I1OTOtMwqBOAAZlOwnC8gCznM79HejDN5wNnkmrGjbR9nsv5oYqyaPcfGN3
	 9R6YOU5+bkTkvCzPGclFrgbwgHgZ1KDt2RvrPFsUXiOFB2DvaxumWACs2M7c1Ok1OzFsF
	 oCkc6Dul6E9jdwhG5GoBdURSCMC8yrB1x5AqBc47XdmL2xE1Z4c7f5JDjEIa9xIAv4LTV
	 51HbY+wO0yU7qyLQRynjvMsjYLDOUmJWzGujztr7MMGEI/kmN8daFdIfh7/i/M6if6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nY3Mhuy+;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AD3606A697
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65AD3606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nY3Mhuy+
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso79180405e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 02:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798884776; x=1799489576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVzCOVKXN5UX4ZULA2vYK3NuTg34d3Jf8UYWsVRog+w=;
        b=nY3Mhuy+cNMJ6NvR0lAnBo8x0kZx8gcS/5iNE806lC/1A1CSlxF/gWrPjvPVnt1qfz
         j4dcqAhIJsCyLUf6tDB/VgOx8UJLWfvJdw4o02a8PeFgwWE8R9kLD94gKM85T2oL87TN
         heU+9N94OpAtW1zU4nETGpkiZGGpozYE3nDPXs5v14EO3WEhjuxdbzckjswwLHniLYyP
         GzKYsIfjQXCJjo+C82vRQmSsIgWvv/ma0gq7QyHRDvzSjZzkqwA+3Wk8n2XaSXB8gkGr
         h3HZEl3OBaK/3stdxaOVXeTeoXjUXL1hB5JKsNUYDttwy66UeJ+lPSzavYisOtfRNRcu
         km4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798884776; x=1799489576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zVzCOVKXN5UX4ZULA2vYK3NuTg34d3Jf8UYWsVRog+w=;
        b=hYRR5NNCbjvpiT2Jwb/wLAHfGgcumDooSV3waxVvCpUfUpEA6cPImNt0u2+IcMZLpD
         ysiXMuu0ULy8oh4+N9GvObw0Co2J6FdaG2CO7DOmB6y4ZGynE9m/LJHnhS4BVtwE7WUO
         tjU1aR0fxb/1z4WSU43+Yn4P6LYjhP+L3IUo3jmCgep0HFVdHkCD9n2FGKLFqSZ0zFKr
         Y5OSadaplOqYT1ZZLyQdXkpaczhbSU/NOJao6ngRjq7ndxFQRrYlddYR22F+fvkQeMtw
         bBirDiMQXwBN3QyNuApSIiQjxdZ2jJs3yW3fXLAVpmyUjRHvmSZvTcpwprHKAoLjw1lN
         m9KA==
X-Forwarded-Encrypted: i=1; AL+hErFCjhzK5tamZVqEJiwXJHmTf5A9xiJkzVE96nYuEjt15e4lwf5BmST4J2Ow1S8D03i/bInoG2i4iEkrv2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uErTqqtCH6Rvn7Mh5xXP+Nm+6uMqMPE5gUJ3MSCncfDc+uZ10nX
	Ju04oj7K83E+v3DHPvuGZIstczHcfF96a93DHAYhMTIx9Dk0E3qI10mK
X-Gm-Gg: AZFdTZcKO6DlkcSR/CddmqVh4HI2fv+LAdGCsq033szrJeadLDW4Pz9R4Nc+UotkBjL
	3rW7GZKqt46OXiKyTIfV7Q+yYzmb3b2bdXGg0SXA968tqlaO5tuKA+urBqmMQgegzVYf3DKkVbA
	js/xRxTB6v0ZogcclqNCG1BmQBkS68OOE9OW8eiAoShAq6pSbrIOVVz+ur3J38EYVwt7FA01PFW
	0sjVuSGnXZFSzF0nNzm6GjH9O4zcyp73GynwmD5AjphUYLxv/aSFp0NSwbsV4pomUNmx0P/4Io6
	Ibv2bxrdkAMC9Rug7Ro5mg9RsyIRnl5E6E/91XgeX7ve/B1DdW8qf82GfhC1hlc4j9H6bVrc8k4
	Fuc/9GqIU2XECH9eLL3/Ms63knqJzGUZ59gSuhavyqRfw2g7X7W99cf/NfwabsYZQ0ciyNGWHoa
	9Ne5y7P4uEiIX5nL9cilP8+E0D2pQrRDjaEt9+n6FLQJp2Rd0hsxdTaKSRCHb8uG6ZHOS8AbQV0
	A/8cfVscz04xJyddjhqwrtryoNOK4ji7opr/7WSJepeOvKUFQL4tFziPmOD0ornKIUW6aLtV5zm
	PFBinR+5RjNi3aUkjCj6xch+EITqLUjv+Q==
X-Received: by 2002:a05:600c:34cd:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdcf8e348amr574476525e9.27.1798884775705;
        Sat, 02 Jan 2027 02:12:55 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.20.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm931021385e9.6.2027.01.02.02.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:12:55 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Jingbo Fan <fanjingbo1@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] ext4: fix stale data and lost mmap writes after direct write beyond EOF
Date: Sat,  2 Jan 2027 12:12:49 +0200
Message-ID: <20270102101250.534007-2-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102101250.534007-1-karimjobeily@gmail.com>
References: <20270102101250.534007-1-karimjobeily@gmail.com>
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

A buffered write that starts beyond EOF zeroes the part of the old EOF
block that lies beyond EOF (ext4_block_zero_eof() in
ext4_write_checks()) and calls pagecache_isize_extended() once i_size
has been raised. A direct write that starts beyond EOF does neither.
iomap_dio_rw() writes back and invalidates the page cache only over
the range being written, which does not reach the folio straddling the
old EOF.

This has two user-visible effects.

1) Data stored through a shared mapping beyond EOF, in the folio
   straddling EOF, becomes file content when a direct write extends
   the file past it, and is written to disk later:

	pwrite(fd, buf, 1000, 0);
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	memset(p + 1000, 0xee, 3096);
	munmap(p, 4096);
	pwrite(dfd, abuf, 4096, 8192);		/* O_DIRECT */
	pread(fd, buf, 4096, 0);

   Bytes 1000..4095 read back as 0xee instead of zeroes, also after a
   remount. With a buffered write at offset 8192 they are zeroes.

2) With blocksize < PAGE_SIZE, the folio straddling the old EOF stays
   writably mapped, so page_mkwrite() is not called for stores to the
   blocks of that folio that are now inside i_size. No blocks are
   allocated for them and the stores are lost:

	pwrite(fd, buf, 1000, 0);		/* 1k blocksize */
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	p[0] = 1;
	pwrite(dfd, abuf, 4096, 8192);		/* O_DIRECT */
	memset(p + 1500, 0x44, 2000);
	msync(p, 4096, MS_SYNC);

   Once the page cache is dropped, bytes 1500..3499 read back as
   zeroes.

Before the write, zero the partial block beyond the old EOF as the
buffered write path does. That zeroing goes through the page cache, so
if there is such a block, wait for in-flight direct I/O first: an
overwrite inside that block may still be in flight under the shared
lock, and the zeroing would read the block before the overwrite lands
and write the old data back over it.

On the iomap buffered I/O path ext4_block_zero_eof() can leave the
inode in the DISKSIZE_GROW_PENDING state, in which the size update at
I/O completion would not advance i_disksize while the inode is still
removed from the orphan list. Wait for the zeroed block there.

The blocks behind the EOF block in the folio, which are holes, are
handled where the write updates i_size, in ext4_dio_write_end_io(),
with page faults locked out: take the invalidate lock, write-protect
the folio, zero it from the old EOF to the start of the write or to the
end of the folio, update i_size, and drop the lock. A store made before
that is zeroed as data beyond EOF; a store made after it faults and
sees the new i_size.

This cannot be left for after the update, which is where
pagecache_isize_extended() does it, and it zeroes a dirty folio only.
If the folio is written back in between, it is clean by then and the
stale data stays. And a task that sees the new i_size may store to
these blocks at once; zeroing after that destroys its data.

An extending direct write holds i_rwsem exclusively and is always
completed by the task that submitted it, so i_size is stable in
->end_io and the invalidate lock can be taken there. Everything that
waits for direct I/O to drain while it holds the invalidate lock takes
i_rwsem first.

With blocksize == PAGE_SIZE there are no such blocks, and only the
zeroing before the write applies, as for a buffered write.

Found with a randomized file operation tester that compares every read
with an in-memory model and stores data beyond EOF through mmap, run
on User Mode Linux; the two sequences above were reduced from its
failures. An AI coding assistant (Claude) was used to write the
tester, to analyse the failures and to prepare this patch.

Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
v2:
 - handle the folio straddling the old EOF in ext4_dio_write_end_io(),
   before i_size is raised and with the invalidate lock held, instead
   of calling pagecache_isize_extended() after iomap_dio_rw(). That
   left stale data in the file with O_SYNC and O_DSYNC, zeroed a store
   made right after the size update, and was skipped after an error
   (Sashiko)
 - wait for direct I/O in flight to a partial EOF block before it is
   zeroed (Sashiko)
Tests and numbers for each are in the cover letter.

No Fixes tag: as far as I can tell the direct write path never did
this. The first sequence also fails on a 6.6 kernel.

This overlaps with "ext4: sync pending zeroed EOF block before extending
direct I/O" from Jingbo Fan (20261219031419.24008-1-fanjingbo1@gmail.com),
which adds the same ext4_iomap_sync_zeroed_eof() call at the top of the
extend branch. If that one goes in first, the ext4_block_zero_eof() call
has to sit in front of it and the call added here goes away. I can
rebase on whichever order you prefer.

"[PATCH v11] ext4: keep disksize grow blocked on failed zeroed EOF
writeback" (20261224115958.92752-1-zhuruofan.zrf@alibaba-inc.com) moves
that call into ext4_dio_write_checks(), so the same applies there.

 fs/ext4/file.c | 97 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index 1957311b5..091920b62 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -23,10 +23,12 @@
 #include <linux/fs.h>
 #include <linux/iomap.h>
 #include <linux/mount.h>
+#include <linux/pagemap.h>
 #include <linux/path.h>
 #include <linux/dax.h>
 #include <linux/filelock.h>
 #include <linux/quotaops.h>
+#include <linux/rmap.h>
 #include <linux/uio.h>
 #include <linux/mman.h>
 #include <linux/backing-dev.h>
@@ -487,11 +489,79 @@ static void ext4_inode_extension_cleanup(struct inode *inode, bool need_trunc)
 	}
 }
 
+/*
+ * A store through a shared mapping can put data anywhere in the page that
+ * straddles EOF, while ext4_page_mkwrite() only maps blocks up to EOF.  If the
+ * block size is smaller than the page size, the blocks behind the EOF block in
+ * that page can be holes: data stored there is beyond EOF, and no block is
+ * there to write it back to.  A direct write that starts beyond EOF moves
+ * these blocks inside i_size without touching the folio.
+ *
+ * So before such a write updates i_size, write-protect the folio and zero it
+ * from EOF to the start of the write or to the end of the folio.  No stale data
+ * is exposed then, and the next store calls ext4_page_mkwrite() again, which
+ * maps blocks up to the new EOF.  Page faults are locked out from here until
+ * the caller has updated i_size and drops the invalidate lock.
+ *
+ * This is what pagecache_isize_extended() does after an i_size update, with
+ * the same test for when there is nothing to do.  Here it is done before the
+ * update and atomically with it: after the update, the folio could be written
+ * back and a task could store to these blocks before the folio is handled.
+ *
+ * An extending direct write holds i_rwsem exclusively and is completed by the
+ * task that submitted it.  So i_size is stable here, and no task that holds
+ * the invalidate lock can be waiting for direct I/O to drain.
+ *
+ * Returns true if the invalidate lock was taken.
+ */
+static bool ext4_dio_zero_eof_folio(struct inode *inode, loff_t pos)
+{
+	struct address_space *mapping = inode->i_mapping;
+	unsigned int bsize = i_blocksize(inode);
+	loff_t isize = i_size_read(inode);
+	loff_t rounded_isize;
+	struct folio *folio;
+
+	if (bsize >= PAGE_SIZE)
+		return false;
+	/* Is there a block behind the EOF block in the page with EOF? */
+	rounded_isize = round_up(isize, bsize);
+	if (pos <= rounded_isize || !(rounded_isize & (PAGE_SIZE - 1)))
+		return false;
+
+	filemap_invalidate_lock(mapping);
+
+	folio = filemap_lock_folio(mapping, isize >> PAGE_SHIFT);
+	if (IS_ERR(folio))
+		return true;
+
+	/*
+	 * See folio_clear_dirty_for_io() for details why folio_mark_dirty()
+	 * is needed.
+	 */
+	if (folio_mkclean(folio))
+		folio_mark_dirty(folio);
+
+	/* Writeback has zeroed a clean folio beyond EOF already. */
+	if (folio_test_dirty(folio)) {
+		size_t offset = isize - folio_pos(folio);
+		size_t end = min_t(loff_t, pos - folio_pos(folio),
+				   folio_size(folio));
+
+		folio_zero_segment(folio, offset, end);
+	}
+
+	folio_unlock(folio);
+	folio_put(folio);
+	return true;
+}
+
 static int ext4_dio_write_end_io(struct kiocb *iocb, ssize_t size,
 				 int error, unsigned int flags)
 {
 	loff_t pos = iocb->ki_pos;
 	struct inode *inode = file_inode(iocb->ki_filp);
+	bool locked;
 
 
 	if (!error && size && (flags & IOMAP_DIO_UNWRITTEN) &&
@@ -515,7 +585,11 @@ static int ext4_dio_write_end_io(struct kiocb *iocb, ssize_t size,
 	if (pos + size <= READ_ONCE(EXT4_I(inode)->i_disksize) &&
 	    pos + size <= i_size_read(inode))
 		return 0;
+
+	locked = ext4_dio_zero_eof_folio(inode, pos);
 	error = ext4_handle_inode_extension(inode, pos, size, size);
+	if (locked)
+		filemap_invalidate_unlock(inode->i_mapping);
 	return error < 0 ? error : 0;
 }
 
@@ -694,6 +768,29 @@ static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	count = ret;
 
 	if (extend) {
+		loff_t old_size = i_size_read(inode);
+
+		/*
+		 * If the write starts beyond EOF, zero out the partial block
+		 * beyond the existing EOF, as it may contain stale data
+		 * written through mmap.  iomap_dio_rw() writes back and
+		 * invalidates the page cache only over the range being
+		 * written, which does not reach the old EOF block here.
+		 *
+		 * The zeroing goes through the page cache, so first wait for
+		 * direct I/O that is in flight to that block.
+		 */
+		if (offset > old_size) {
+			if (old_size & (i_blocksize(inode) - 1))
+				inode_dio_wait(inode);
+			ret = ext4_block_zero_eof(inode, old_size, offset);
+			if (!ret)
+				ret = ext4_iomap_sync_zeroed_eof(inode, 0,
+								 LLONG_MAX);
+			if (ret)
+				goto out;
+		}
+
 		handle = ext4_journal_start(inode, EXT4_HT_INODE, 2);
 		if (IS_ERR(handle)) {
 			ret = PTR_ERR(handle);
-- 
2.43.0

