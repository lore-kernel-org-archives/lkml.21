Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890626;
	b=lTItxiWVBSuY69GOMiygYYRQza/3OeIGVsVcutIUTuKa32MGcni2RUKPDfOv3JEPuOFc
	 CDdT4b9TEMANCcsRj+LaP/Y1cS9V2HUQ6j1YWAPpqeolhAMI3xEE8wWw/7P8XcpOGbFz7
	 1aOXCxjLYTVIkQQ0+OZcVPk8fzxWXDCA7OuyHQYVtBpvyBZA4Il8+H4td1jP6mqYJZ3+l
	 DS6dH6lUUi31QHjkWcvwFDfJ2WbN2me5D3AUQjkRhTR2os5V5u3KL+FIavo1Hl5R/OrzJ
	 G+DS9PLk6fLSXr1WTvEDrHJtNSi4EpXDj+r3pHmGml2w4tpRVR7zYm6+pzDO67b/G3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/6Mwk0zYOyH6Sabz+9DQeszrUEe7tzB/6IQb5/aAP8s=;
	b=B6zcjPT3bwdGEhfKkSKQUsydAa/OXPMp+wOy7j5Jy+P0cVdG0mjLV9JQbImg3jV1mEfq
	 e+GUmx3BYxuwmmd62Bx2E7ETIFKD5isigs30CVydhdJkapMVcpnaune/pnux+dl8N9lzv
	 sfyitLy/LN2pLL61GtXFcc8d6T17vKVYsnR58zuRPK5lPVLA1qUr4BkhDYmorPIIQFavt
	 28hrEZ5yIISstgDqVMNJ1IJ5IWDWzNJYn5jsJuJjSpg0+XC1vwRA8huLIvOqbKPdGetE2
	 o9WkzzpWzIwhYDT7FYrxSF4hkEE/d02BKES40nAK4jI3MLpAuZ49EUTRx+LEXhu5ytA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGX+BW+d;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC76F606A692
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC76F606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGX+BW+d
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5624bc0023fso49862941cf.2
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798890625; x=1799495425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6Mwk0zYOyH6Sabz+9DQeszrUEe7tzB/6IQb5/aAP8s=;
        b=DGX+BW+dfw+VuDoc8VMcOBbhIRo04bA9nD4y4KCu2rzE2lJ/wR4PjFem+tlTHP9xEe
         7xc26AY1IQSEM+d1qR8DryqJ18TED6Q2nqBg02L/JggH+LblfZSs1y7ROOS2CYKm44Pt
         2td2SAvG1jC4RGAE8g6v/JUJpdJyDaoZLqaclZrjT0sTZ12EjkRiTO237Zy7JygYCezL
         7HFH2AEwcNY1MYZH/ZpOAZq6hyyoyDZQ9y8KsNotGDjzPu+hcPd0KDqyQR9x/Q5FZLtH
         sMtnnacfWP7pF5yfFa6BdAJje6ygF9R4vResb4MoDgmv0h+DuJ20rCMD/VklOVIK+Oes
         80/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890625; x=1799495425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/6Mwk0zYOyH6Sabz+9DQeszrUEe7tzB/6IQb5/aAP8s=;
        b=SEJlABEKb1j5WyJmACPoy8Pv9UY2U0cQiKmjH7TQcVK+KMssx3sjeKun/Py/TRDvAR
         fvRf/fivwQQK55vE4QLmuSNTPdseOw1vAhEphpQDdfo3Smt92v84v4ISnlywY5D0W24X
         WUsQyYXCpMQWuQoS2ZhY1BRBz0F3vV4wfVZp9lpoEEXaMFvNo0NF8Y4I7gqvJX/bNhEk
         dTp4WilsKnCuECV521D2q1zIS8z9ulqyMDHL0wqfozZbMsJEO0LVkudE+i976b2FyDAS
         NBplQpZrkGvDK/+paJ/SCVS3lYgBxNnqjL9cQb/oxY1sV5mZpfVLiO4d9/sDQHci75ss
         4bzw==
X-Forwarded-Encrypted: i=1; AL+hErG2mxNeQyrnGnFPYndnRg7uA4O/7Vl/fZNmsu4BCLFlzHsxeYII/92Qyl0f2/VQkRvHXupBEL/z992fjio=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuDSd7toXuE0IEouKAi7TAkGuAvHx2VTnjp9/oGCQ8s3fEkVlF
	Y8ml8Ij9/GnMtYhwQc7ALqhbQFJ6ufCJzMK1/bcljrSMYOydErY94vD5
X-Gm-Gg: AZFdTZcB6y/G6jicM3+QMvBQ/Z6k/57q6cVQ7OeW257mawK9QSy0j78uZt6An2moVKD
	gymIEkIFFDqSeDfv+KQbMz88cqmusAK5oOl0jgpf3ujYJBKMXYWEew2e50EQuj2mHeCflhTxZ/P
	mcZ+OjMXsecNivhJ0/YAKdpjg79CxFLZfTZAGKJWKzIpWqb7sPh9iiqWzxUiKEL/EaHbYLHQ5+2
	Hlob5JFUH8amLbr+km5SV0Hyg2cVcUn8/pd/JVhkyS4gSTOyF/1u6BZYEa7rjD7Sa/TjrbezRpR
	e30WnRWouqSwCRJV+/jlM2l0tzt7mN9O3I4zWRyZ61AZk/l9bIbEm4V32mOitc9Ceth3PyLe87a
	QJTxK9XUS9Zc2+mKSOAhVeBXYU9lbswCwT8l0nExpXe80ao7WxdAVI/k5jWKR0AeRdGvLPQzXD5
	oB9Ab/QM4SKlJ77CSkk8FkY9FWLTOO2mjVpUz0/3bTScPBMqPUrnEw+6ELRDuzUPgEA9njEuQOQ
	fy9TTlMPUY6d05wkdqOZDwPyAbDE/bCOO1KBsbS5ccyoyUMRgFs1xmKTIMe8W1DeWyjOlFeSCp0
	DBDXhWNi44SfMuR+G0EEnJBe7ofDuhhiK1+ES9uTVAfQVlYiJSyvXd44dQTP9ntm6KmytxaHGgu
	nw4vJz1PGIvq3HwkVpirxBliRMQDb0xiYjy/iWmDvwxteoAKZ4sJvW9LdasTida+tam1Y7j2lZa
	zP5iuKq09rRrfhy4U8kaLM33WpjrQ=
X-Received: by 2002:a05:622a:120f:b0:55d:3721:8733 with SMTP id d75a77b69052e-5608f4d7a16mr614350191cf.33.1798890624484;
        Sat, 02 Jan 2027 03:50:24 -0800 (PST)
Received: from battlestation.varone.cloud (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm335777591cf.7.2027.01.02.03.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:50:24 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] ntfs: write the mft record before the blocks of a split index
Date: Sat,  2 Jan 2027 06:50:18 -0500
Message-ID: <20270102115019.3681656-3-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102115019.3681656-1-rich.varone271@gmail.com>
References: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
 <20270102115019.3681656-1-rich.varone271@gmail.com>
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

If the power fails while a folder gets new files, some files that were in
it long before may be impossible to open afterwards. The log then says:

  Child node vcn 16 is outside $INDEX_ALLOCATION in directory inode 0x1b.

After a split, half of the entries of the old block are only in the new
one. The way there begins in the mft record of the folder. The size of the
index is there, too. The cut block can be written before this record, by
the writeback of $INDEX_ALLOCATION or by ntfs_inode_sync_filename().

Count the splits of a folder and those that are on disk. If one is not,
ntfs_writepages() writes the extent mft records, then the base record,
then all dirty index blocks, and waits for each of these steps, also in
background writeback. ntfs_inode_sync_filename() then starts it and waits,
instead of writing only the block with the name.

All index writeback now holds the mrec_lock of the folder while it sends
blocks or writes the records, but not while it waits for the blocks. Use
of the folder waits for it. In ntfs_inode_sync_filename() the mrec_lock of
the file stays held until all dirty index blocks of the folder are on
disk. Readers and writers of the file that need it wait. If the flusher
does this, it writes nothing else; before, it waited for single blocks
only. All extent mft records of the folder are written each time, changed
or not.

Worse than before while a split is not on disk yet, by reading the code:

 - If the split took a free block inside the index, the record is written
   first and leads to the old content of that block for a while. If the
   index root moved there, no file in the folder can be opened until the
   block is written. Before, fsync() of a file wrote this block first.
 - A delete that empties an index block can move an old name from the
   index root into another block. The record without that name is now
   written first. If the power fails between the two, the name is lost.
   Before, background writeback had no order here, but fsync() of a file
   wrote the blocks first.
 - If the disk refuses an mft record, the index blocks stay in memory,
   although the disk would take them. Before, they were written. rmdir of
   the folder, or a rename over it, now returns the error. With the next
   patch fsync() does, too, but sync() and syncfs() can return success. A
   freeze can succeed, and the flusher can then write to the frozen
   volume.
 - In memory reclaim, and for $MFT itself, the name is not written at
   once. It waits for the next writeback of the folder.

Not covered: the order among the index blocks, a name that a delete moves
between two of them, extent mft records, a non-resident $ATTRIBUTE_LIST,
the $BITMAP of the index, a moved file that was not changed, an index
inode that is being freed, and a volatile drive cache (no flush is sent).

In a virtual machine 2500 files were created, and the disk was checked as
it was after each write. With the three patches old files were missing in
115 of 5369 states, for less than 0.05 s at a time. Without them it was
3352 of 5067 states, for up to about 26 s.

An AI assistant (Claude) found this, and wrote the patch, the tests and
this text.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Link: https://lore.kernel.org/all/20270101230052.206241-1-rich.varone271@gmail.com/
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
More on the cases that are not covered:
 - The index blocks go out by offset. A cut block can be on disk before
   the one that leads to its other half, in a deep index hundreds of
   blocks before. In a test up to 1840 of 5000 old files were then missing
   for a moment, without the patches up to 3929 (also when mounted).
 - A split took a free block: all 100 old files were missing until it was
   written, with and without the patches.
 - A non-resident $ATTRIBUTE_LIST is written on its own. With writeback
   every second all 5000 old files were missing for up to 1.1 s, without
   the patches 1.2 s.
 - The $BITMAP of a very large folder is not resident. If it is older on
   disk than the index blocks, a later split can take a block that is in
   use. The names in it are then lost for good, as before (by reading).
 - A moved file that was not changed can be under neither name on disk
   until the new folder is written, as before.
A refused index block is lost, as before, but after a split the volume is
now marked as having errors.

Cost: 2,000 moves into a folder that got 10,000 new files, and a sync(),
did 28,100 to 28,600 writes, without the patches 25,400. At 5 ms per write
(simulated) this took 71.5 and 73.3 s, without the patches 68.6 and 68.7.
On a busy PC it was up to 33,400 writes, without the patches up to 25,500.
fsync() in such a folder took 3 to 6 % longer. No lookup, listing or
stat() in a large folder took over 10 ms while its index was written at
5 MB/s, as long as nobody created files in it. With creates there, lookups
wait for the same lock, as before.

More tests, all with the three patches on ntfs-next in QEMU, disks in RAM:
 - Script from the report: no old file missing in 25 copies of the disk,
   without the patches 147 of 300 in 2 of 25.
 - Five random loads, about 7,000 states each: old files missing in 25 to
   170 states per load, without the patches in 425 to 2020. Names of files
   after their own fsync() were missing in 10 to 53 states per load,
   without the patches in 283 to 1269.
 - KASAN and lockdep, five kinds of load: no KASAN report. Lockdep gave
   one in 1 of 6 random loads, without the patches in none of 5:
   ntfs_release_mft_write_refs() released an mrec_lock it did not hold. By
   reading, the cause is not in the patches: writeback can find an inode
   before ntfs_init_big_inode() has set up its lock. Two more reports come
   without the patches, too: lockdep for a direct read of a small file,
   and a warning in ifs_free() (fs/iomap/buffered-io.c).

 fs/ntfs/aops.c  | 96 ++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/ntfs/index.c |  1 +
 fs/ntfs/inode.c | 29 +++++++++++++--
 fs/ntfs/inode.h |  5 +++
 4 files changed, 128 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index f8a3b993ab6d..727cfd2dcb78 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -252,6 +252,96 @@ static void ntfs_readahead(struct readahead_control *rac)
 	iomap_readahead(ntfs_read_iomap_next, &ctx, NULL);
 }
 
+/*
+ * Write all mft records of @dir and wait, the base record last.  The index root
+ * can be in an extent record.  Then it can reach the disk before the others.
+ */
+static int ntfs_write_split_records(struct ntfs_inode *dir)
+{
+	struct ntfs_inode *ni, *mft_ni = NTFS_I(dir->vol->mft_ino);
+	struct mft_record *m;
+	int i, err;
+
+	down_read(&mft_ni->runlist.lock);
+	mutex_lock(&dir->extent_lock);
+	err = ntfs_get_block_mft_record(mft_ni, dir);
+	for (i = 0; !err && i < dir->nr_extents; i++)
+		err = ntfs_get_block_mft_record(mft_ni,
+						dir->ext.extent_ntfs_inos[i]);
+	up_read(&mft_ni->runlist.lock);
+	/* The caller holds the mrec_lock of @dir, which covers its extents. */
+	for (i = dir->nr_extents - 1; !err && i >= -1; i--) {
+		ni = i < 0 ? dir : dir->ext.extent_ntfs_inos[i];
+		m = map_mft_record(ni);
+		err = PTR_ERR_OR_ZERO(m);
+		if (err)
+			break;
+		/* An earlier write can have failed, which leaves it clean. */
+		NInoSetDirty(ni);
+		err = write_mft_record(ni, m, 1);
+		unmap_mft_record(ni);
+	}
+	mutex_unlock(&dir->extent_lock);
+	return err;
+}
+
+/*
+ * A split cuts an index block.  The way to the other half of its entries begins
+ * in the mft record and can go on through other index blocks.  So after a split
+ * write the record, then all dirty blocks, or these entries can be lost.  If
+ * the record fails, the blocks must stay in memory.  mrec_lock keeps new splits
+ * out meanwhile.  Readers need it too, so drop it to wait for the blocks.  A
+ * block that the disk refuses is lost, as in any page cache write.
+ */
+static int ntfs_index_writepages(struct iomap_writepage_ctx *wpc)
+{
+	struct inode *vi = wpc->inode;
+	struct writeback_control *wbc = wpc->wbc;
+	struct ntfs_inode *dir = NTFS_I(vi)->ext.base_ntfs_ino;
+	struct writeback_control all = {
+		.sync_mode	= WB_SYNC_ALL,
+		.nr_to_write	= LONG_MAX,
+		.range_end	= LLONG_MAX,
+	};
+	unsigned long splits;
+	errseq_t since = 0;
+	int err;
+
+	mutex_lock_nested(&dir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
+	splits = dir->index_splits;
+	if (splits == dir->index_splits_done) {
+		err = iomap_writepages(wpc);
+		goto unlock;
+	}
+	err = ntfs_write_split_records(dir);
+	if (err) {
+		/* The blocks stay dirty, so a retry after -ENOMEM has them. */
+		if (err != -ENOMEM)
+			NVolSetErrors(dir->vol);
+		goto unlock;
+	}
+	/* Mark older errors as seen: only errors of this pass count here. */
+	errseq_check_and_advance(&vi->i_mapping->wb_err, &since);
+	wbc_attach_fdatawrite_inode(&all, vi);
+	wpc->wbc = &all;
+	err = iomap_writepages(wpc);
+	wbc_detach_inode(&all);
+	wbc->nr_to_write -= LONG_MAX - all.nr_to_write;
+	mutex_unlock(&dir->mrec_lock);
+	/* Others can clear the error flags that this returns, so ignore them. */
+	filemap_fdatawait_keep_errors(vi->i_mapping);
+	err = err ?: errseq_check_and_advance(&vi->i_mapping->wb_err, &since);
+	mutex_lock_nested(&dir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
+	/* A split that came in meanwhile is not covered. */
+	if (!err)
+		dir->index_splits_done = max(dir->index_splits_done, splits);
+	else
+		NVolSetErrors(dir->vol);
+unlock:
+	mutex_unlock(&dir->mrec_lock);
+	return err;
+}
+
 static int ntfs_writepages(struct address_space *mapping,
 		struct writeback_control *wbc)
 {
@@ -294,7 +384,11 @@ static int ntfs_writepages(struct address_space *mapping,
 	    igrab(inode))
 		need_iput = true;
 
-	ret = iomap_writepages(&wpc);
+	/* Without the reference the index is being freed: no order then. */
+	if (ni->type == AT_INDEX_ALLOCATION && need_iput)
+		ret = ntfs_index_writepages(&wpc);
+	else
+		ret = iomap_writepages(&wpc);
 
 	if (need_iput)
 		iput(inode);
diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index 5d4f449cdb44..af004cf45b5d 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -1857,6 +1857,7 @@ static int ntfs_ib_split(struct ntfs_index_context *icx, struct index_block *ib)
 		kfree(si);
 	}
 
+	icx->idx_ni->index_splits++;
 	ret = ntfs_ib_cut_tail(icx, ib, median);
 
 out:
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 86c0dc22b70e..9f35c2f519ee 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -541,6 +541,8 @@ void __ntfs_init_inode(struct super_block *sb, struct ntfs_inode *ni)
 	ni->vol = NTFS_SB(sb);
 	atomic_set(&ni->stream_open_count, 0);
 	ntfs_init_runlist(&ni->runlist);
+	ni->index_splits = 0;
+	ni->index_splits_done = 0;
 	mutex_init(&ni->mrec_lock);
 	if (ni->type == AT_ATTRIBUTE_LIST) {
 		lockdep_set_class(&ni->mrec_lock,
@@ -2837,7 +2839,7 @@ static int ntfs_inode_sync_standard_information(struct inode *vi, struct mft_rec
  */
 int ntfs_inode_sync_filename(struct ntfs_inode *ni)
 {
-	struct inode *index_vi;
+	struct inode *index_vi, *ia_vi;
 	struct super_block *sb = VFS_I(ni)->i_sb;
 	struct ntfs_attr_search_ctx *ctx = NULL;
 	struct ntfs_index_context *ictx;
@@ -2942,10 +2944,33 @@ int ntfs_inode_sync_filename(struct ntfs_inode *ni)
 		fnx->last_mft_change_time = fn->last_mft_change_time;
 		fnx->last_access_time = fn->last_access_time;
 		ntfs_index_entry_mark_dirty(ictx);
-		ntfs_icx_ib_sync_write(ictx);
+		/*
+		 * A file from another folder needs its name on disk now.  But
+		 * a cut block must not go alone, so after a split write the
+		 * whole index in order, see ntfs_index_writepages().  Not in
+		 * memory reclaim, where iomap_writepages() refuses to run.  Not
+		 * for $MFT: this waits for the lock of the root folder, and who
+		 * has that can wait for $MFT in ntfs_mft_record_alloc().
+		 */
+		ia_vi = NULL;
+		if (index_ni->index_splits == index_ni->index_splits_done)
+			ntfs_icx_ib_sync_write(ictx);
+		else if (ictx->ia_ni && ni->mft_no != FILE_MFT &&
+			 !(current->flags & PF_MEMALLOC))
+			ia_vi = igrab(VFS_I(ictx->ia_ni));
 		NInoSetDirty(ctx->ntfs_ino);
 		ntfs_index_ctx_put(ictx);
 		mutex_unlock(&index_ni->mrec_lock);
+		if (ia_vi) {
+			/*
+			 * Keep the error of a refused block for fsync().  A
+			 * refused record leaves none, but fsync() writes the
+			 * record again.
+			 */
+			filemap_fdatawrite(ia_vi->i_mapping);
+			filemap_fdatawait_keep_errors(ia_vi->i_mapping);
+			iput(ia_vi);
+		}
 		iput(index_vi);
 	}
 	/* Check for real error occurred. */
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index 58083ddf3ea1..2b28d00bab44 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -98,6 +98,9 @@ enum ntfs_inode_mutex_lock_class {
  *   compression block is zero on disk.
  * @target: symlink buffer.
  * @linuxflags: Linux-specific file attributes loaded from the $LINUXFLAGS EA.
+ * @index_splits: number of index block splits so far (@mrec_lock).
+ * @index_splits_done: @index_splits as of the last index writeback without an
+ *   error (@mrec_lock).
  */
 struct ntfs_inode {
 	rwlock_t size_lock;
@@ -151,6 +154,8 @@ struct ntfs_inode {
 	loff_t cb_zeroed_from;
 	char *target;
 	u32 linuxflags;
+	unsigned long index_splits;
+	unsigned long index_splits_done;
 };
 
 /*
-- 
2.56.1

