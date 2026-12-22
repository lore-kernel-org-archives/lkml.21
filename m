Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903481;
	b=LBflJ7wIXPG2ug9tJ1IlX8mB8Ov/ytl406kUKIKVu+fIg34f41J88DE9yk7yQ+at0Pw2
	 WxAtFR2n1QjhkLB0Vnltou26/HDFzP0h4RXm6C67ieFg7fHczGeU5iJMEl8xaHmk0z4gV
	 x08aGvbN/oBd6DFB7LBOv7U1SEzJtiYefoeXxLx4Lkh/vNw5vQY4LUXGfxHvMnVoQF5AO
	 lBZbfme6z/PstOBR8hwJ0ffg5GAk1wiFpCRf63heqqOntrSNy4xMdm8lEwelwB/BHwCup
	 aSd1ZEqqKZgh9PEuFOLTj01Zzhq4EjneQ6LpHPKrD3dqTOzwf/sUpVXQXg/jsn+xR9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NoNaIsYprdxFCMtSe/OxxmWtSGdOJkH+fvFv9L0etkM=;
	b=X0QbOKDiUCr65KFFkAVGsdeYDac89FAnEqdyY9s5xs0uQ8hHg9a/PrUdsFxQFbxh3ttR
	 DtHv5Pv8vZU9OVVJVet2wvJ/7RoKVgYaD26j4DG/8rqBzw3z1wJ3YSZjah5IA9uRCwRbx
	 EOKy0Vk9UVzX8PqWNVGFMg1bnn2465xX8yOA8H8Gmo06Uf0a391QOoHYUQbqHXr/xclLC
	 CDqd5H6h3Vvh4rSXHLtN/pIy9JKVSCoH39rf9LhMFGe1wu7wFmsDrFCPePrgA8EUos4jO
	 NDiiVUxaBS2t8J0C/ob+1rGDdytzZFL8I4WM7Nmtz/yaLDdSPWxPe0VHu6HgjuMfv3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/8QIQDL";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FD8606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FD8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/8QIQDL
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so827376eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797903480; x=1798508280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NoNaIsYprdxFCMtSe/OxxmWtSGdOJkH+fvFv9L0etkM=;
        b=d/8QIQDLCNZFLsbr2suxuopeT8HbMJzgyY4emWIdOtgriV1sVQkNDYNEYCBkNF0ice
         G5Uo4FNspq8EpW6M2oJjE19ekWop1wla6iQzdIraqsU3YPhHxO1XP+9HTUGYuAbzLMzE
         XdUlZ3Q3zFtH+RQHHoODIFwvfX0uueJ5zv9GyJvsEYsIgS3xfyfSMWoFnWRBfPF1By19
         s6xJ8M5ZwnVNlRmZsd7fkIyl3C+OcgXb/n/Oege3nmwKUjIK52XmIlFuh9uqBt+L74FZ
         Ogwk7L9RaQgfxp5JCEPEbArzo3pOf1uPyDzE8YepyaWRFGRQHuIsG4Sljx4yzMD/4r4T
         Z+MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797903480; x=1798508280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NoNaIsYprdxFCMtSe/OxxmWtSGdOJkH+fvFv9L0etkM=;
        b=JzglnOtE3FQSXDSonISbaxSMkLzu7pu8n0E1Q9kjKxgpQVDsiniKb73sT5zbeJ2Eo5
         U/UOqzpoad7Q/19WBCpjK0BGQ84r0VX9O715TQpoENR+7TfVPtXMl2A149dvAhTLxN3t
         DUdS11QTxyKNy6umaLazOUFkZ8WR4YSgCX9ec9GZCNeuBx0zwTHs6MNdfMDGNjSVqoPy
         zqi3X8evD2p5lSBAEby07AooNNOp34qKrkyREQ/H1FqZJK2T2y+3ZgDRBoobStbGFRjr
         p/ZrdMkCSTYF7Sl9woFOGitpMwN1KNyhvOqZYtPTYM3C+PLN+nEWNbrp74xKwLnfiPjw
         D04Q==
X-Forwarded-Encrypted: i=1; AL+hErHt+Jh7aKncEbnaum/yTE+EY0ArS343jZMfe96WVzLgETbotJAA0CoYAQnmK6Pbm9FyYliFfcREV9k2zcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI+/GnisELitJSkC6S1UasoUppj2zg6n24xrpq6/I2CO4vFZn7
	6n29QhpuZ+FOlzO5pDZKe9mQNoYlZg0LUxvdePWsmyDRjce1+alhuCVP
X-Gm-Gg: AZFdTZdz0Gj6DO+sTvcdOdRwhHoaNKeXLjH5Iem99K9mdsyuiWFsFsISrJH02Dx/uh8
	iacVdcBz4JJ4Io/g539u6z9taTqI2+VatCsRMfJbfry4uacT6IoZjQk8gTK+SiBGi4L0qiKNgtf
	AbnUoXv7a0S1MeCJklauQ/mfi5BNO2YTx6tug9cDoeEoXOPENhiQm6uSrufiZKuVEL9HxPgTVj+
	nmt4XOlpX8FlxxB9H7wjfHseieFyMWeyozRG9FOro/jK4hrKcITliQHkDuACLORWMywiCaeaZdB
	jWxv5xZEJA48x4sdPm4T7vI1hQbctBVIQBeSHg6k802Fc8I9bPBc/YNOCRLXGOJ1l9TY5zF+zT2
	6AmnsTQDAnjCkbAj0Ft8T50UUrFICYyRD9pbCP1B061q6zL5aWKDX5RAcDolYKQSmY9hG+UcZei
	CWoUeWbO6PmGJ4OCdLI4EAAO7Ee9YjxKJJURiO692+HLmuVeOjdYnTr2DUGK4ZuyjVcgFOGtYGY
	Aquqn5rEODJqoobmPXJKDwConjMmhRsHyE+0/BGzPuOruamL4Jen74wy3eNu8wLbvTb9cL2LXmr
	uVrXdLsbt42Suo0+w6VCc5/+C9m10xlOnD4gOJ24GszfrA==
X-Received: by 2002:a05:7300:5383:b0:38a:cbdb:36a2 with SMTP id 5a478bee46e88-38b277cf0c5mr565429eec.24.1797903480464;
        Mon, 21 Dec 2026 17:38:00 -0800 (PST)
Received: from ksxx.zopyr.us ([23.122.133.223])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm27827418eec.22.2026.12.21.17.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:38:00 -0800 (PST)
From: Yufei Pan <discodization@gmail.com>
X-Google-Original-From: Yufei Pan <pan@zopyr.us>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH] f2fs: don't checkpoint a new symlink without its inline target
Date: Mon, 21 Dec 2026 17:37:57 -0800
Message-ID: <20261222013758.1251744-1-pan@zopyr.us>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221173748.1248029.f2fs-symlink@zopyr.us>
References: <20261221173748.1248029.f2fs-symlink@zopyr.us>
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

f2fs_symlink() adds the entry and the inode under f2fs_lock_op(), drops
the lock, and only then writes the target with page_symlink() and
flushes it.  A checkpoint in that window (sync(2), syncfs(2), an fsync
that needs one, or the background and GC checkpoints) commits the entry
and the inode without the target.  If the power goes before the next
checkpoint, the symlink is left with i_size 0, or with i_size set and no
data: lstat() works, and readlink() fails with ENOENT from the "broken
symlink" check in f2fs_get_link().  (By the code, an encrypted link
fails with EUCLEAN from fscrypt_get_symlink() instead; only unencrypted
links were run.)  Of two such links kept for the check, a 38-byte target
left with i_size 0 and a 4000-byte one left with i_size 4000, fsck.f2fs
1.16.0 reported nothing for either, and its repair left both
unreadable.  The caller can't avoid it: the window is inside one system
call, which leaves no descriptor to fsync.  Commit d0cae97cb600 ("f2fs:
flush symlink path to avoid broken symlink after POR") made the window
shorter and noted that "there is still a hole to produce broken
symlink".

A target that fits inline needs no data page.  Write it straight into
the inode's inline data, with FI_DATA_EXIST and i_size, before
f2fs_unlock_op(), so that a checkpoint commits the entry and the target
together or neither.  fscrypt_encrypt_symlink() moves under the lock
with it; it is meant to be called inside a transaction and allocates
with GFP_NOFS.  A failure of either still takes the same rollback.

Longer targets, and all targets on a noinline_data mount, still go
through page_symlink() after the lock is dropped and keep the window:
their data block is written by writeback, which may call
f2fs_balance_fs() and so cannot run under f2fs_lock_op().

The helper uses the node cache interface (f2fs_get_inode_cache() and its
companions), which first appears in v7.4-rc1, with
commit 4e80250bcfbc ("f2fs: cache: implement metadata cache") and
commit 493b9dc8b52c ("f2fs: cache: use node cache").  Kernels before 7.4
need the helper written against their own node page interface.

With a reproducer that loops symlink() against syncfs() and stops the
filesystem with F2FS_IOC_SHUTDOWN (F2FS_GOING_DOWN_NOSYNC), 1203 of the
23256 38-byte links found after the cuts had no target before this
patch, and none of 25054 after it.

The problem was found by the power-loss tests of a backup tool, run by
an AI coding assistant.  The assistant was asked to find why those tests
saw links with no target on f2fs, then to reproduce the bug, fix it, test
the fix and report it as Documentation/process/coding-assistants.rst
asks.  The analysis, this patch and its tests were done with Claude Opus
5.5 in Claude Code, and reviewed by the submitter.

Fixes: 57397d86c62d ("f2fs: add inode operations for special inodes")
Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 7.3
Signed-off-by: Yufei Pan <pan@zopyr.us>
---
Notes, not for the changelog:

- Base: the f2fs tree's dev branch at 772e8b2754c2 ("f2fs: fix LFS
  remount failure with ipu_policy=NOCACHE"), the T: entry in
  MAINTAINERS.  The patch also applies as it is to mainline at
  426c963dc351 (7.4-rc7 by its Makefile), and before or after Yifei
  Chu's pending "[PATCH v3] f2fs: log a failed symlink rollback",
  which touches the rollback further down.
- The report, with the reproducer, is the message this one replies to.
- Tested in a 16-vCPU x86_64 KVM guest (Debian 13, f2fs-tools 1.16.0)
  on kernels built from that base with and without this patch, both
  with CONFIG_PROVE_LOCKING and CONFIG_DEBUG_ATOMIC_SLEEP:
  * reproducer, 8 copies for 360 s, images on tmpfs, 38-byte target:
    before, 114125 cuts, 23256 links found after the cuts, 1203 of them
    with no target; after, 103203 cuts, 25054 links found, none with no
    target (an earlier run after the patch: 110867 cuts, none).
  * 4000-byte target, which this patch leaves open, 6 copies for 150 s:
    before, 2009 of 8973 links found had no target; after, 1639 of 7640.
  * symlinks of 1 to 4095 bytes, read back at once and after a remount,
    on default, noinline_data, dirsync, extra_attr with
    flexible_inline_xattr, and fscrypt v2 (AES-256-XTS/CTS)
    filesystems: the same routes and results before and after, and
    "fsck.f2fs --dry-run -f" was clean on each afterwards.
  * lockdep stayed on and reported nothing in any run; no WARN or BUG.
  * no new warnings from a full build, make W=1 fs/f2fs/, or sparse
    (git 56b9aef); checkpatch --strict is clean apart from the sign-off.
- Not done: a power cut on real hardware (every cut here was the
  shutdown ioctl; in November the same loss also showed on 7.0.14 with
  dmsetup suspend --noflush and no shutdown ioctl, not repeated on these
  kernels); xfstests; builds for other architectures, allmodconfig and
  allnoconfig; fault injection on the new error path; a backport to
  kernels before 7.4 (the Cc: stable tag says it needs one); a search of
  lore.kernel.org for earlier reports (its bot check stopped the
  assistant's client; patchwork's f2fs project was searched).

 fs/f2fs/f2fs.h   |  2 ++
 fs/f2fs/inline.c | 28 ++++++++++++++++++++++++++++
 fs/f2fs/namei.c  | 19 +++++++++++++------
 3 files changed, 43 insertions(+), 6 deletions(-)

diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 8d5ecee0ee86..e3da9a7672d6 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4872,6 +4872,8 @@ int f2fs_convert_inline_folio(struct dnode_of_data *dn, struct folio *folio);
 int f2fs_convert_inline_inode(struct inode *inode);
 int f2fs_try_convert_inline_dir(struct inode *dir, struct dentry *dentry);
 int f2fs_write_inline_data(struct inode *inode, struct folio *folio);
+int f2fs_write_inline_symlink(struct inode *inode, const char *path,
+			      unsigned int len);
 int f2fs_recover_inline_data(struct inode *inode, struct f2fs_cached_block *entry);
 struct f2fs_dir_entry *f2fs_find_in_inline_dir(struct inode *dir,
 		const struct f2fs_filename *fname, void **dentry_block,
diff --git a/fs/f2fs/inline.c b/fs/f2fs/inline.c
index 2c50a72580af..a18f0eb9686b 100644
--- a/fs/f2fs/inline.c
+++ b/fs/f2fs/inline.c
@@ -308,6 +308,34 @@ int f2fs_write_inline_data(struct inode *inode, struct folio *folio)
 	return 0;
 }
 
+/*
+ * Write the path of a new symlink to its inline data, as page_symlink() would
+ * store it: @len counts a trailing NUL, which is not written.  The caller holds
+ * f2fs_lock_op() from adding the entry on, so that a checkpoint commits the
+ * entry and the path together.  Return -EAGAIN if the path doesn't fit inline.
+ */
+int f2fs_write_inline_symlink(struct inode *inode, const char *path,
+			      unsigned int len)
+{
+	struct f2fs_cached_block *ientry;
+
+	if (!f2fs_has_inline_data(inode) || len - 1 > MAX_INLINE_DATA(inode))
+		return -EAGAIN;
+
+	ientry = f2fs_get_inode_cache(F2FS_I_SB(inode), inode->i_ino);
+	if (IS_ERR(ientry))
+		return PTR_ERR(ientry);
+
+	f2fs_cache_wait_writeback(ientry);
+	memcpy(inline_data_addr(inode, ientry), path, len - 1);
+	f2fs_mark_cache_dirty(ientry);
+	f2fs_put_cache(ientry, true);
+
+	set_inode_flag(inode, FI_DATA_EXIST);
+	f2fs_i_size_write(inode, len - 1);
+	return 0;
+}
+
 int f2fs_recover_inline_data(struct inode *inode, struct f2fs_cached_block *entry)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index aaf5d988e08d..e9c7606f0bee 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -705,15 +705,22 @@ static int f2fs_symlink(const struct mnt_idmap *idmap, struct inode *dir,
 	err = f2fs_add_link(dentry, inode);
 	if (err)
 		goto free_inode;
-	f2fs_unlock_op(sbi, &lc);
-	f2fs_alloc_nid_done(sbi, inode->i_ino);
 
-	/* Write the symlink path to the new inode. */
+	/*
+	 * Write the symlink path to the new inode.  A path that fits inline is
+	 * written before f2fs_unlock_op(), so that no checkpoint can commit the
+	 * new entry without it: after a power cut, such an entry would remain
+	 * as a symlink that can't be read.
+	 */
 	err = fscrypt_encrypt_symlink(inode, symname, len, &disk_link);
-	if (err)
-		goto unlink_free_inode;
+	if (!err)
+		err = f2fs_write_inline_symlink(inode, disk_link.name,
+						disk_link.len);
+	f2fs_unlock_op(sbi, &lc);
+	f2fs_alloc_nid_done(sbi, inode->i_ino);
 
-	err = page_symlink(inode, disk_link.name, disk_link.len);
+	if (err == -EAGAIN)
+		err = page_symlink(inode, disk_link.name, disk_link.len);
 	if (err)
 		goto unlink_free_inode;
 

base-commit: 772e8b2754c2db930cf4036e049096ccd3928378
-- 
2.47.3

