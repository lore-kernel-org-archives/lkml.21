Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078979;
	b=zUsQF7rm5yWptTvAbFpO0mu1bNEuZrU8v5WHrYwsuygYOlHNU2xxadi5yQxqOq+Wteob
	 JzvRF0MW1GCs0X9YqGdUEsLjwaikYrUcUXGETtQ7nnNqg3FzG4tdkglOrrOTOpj3fHhvn
	 5ZlG3uvJLbxZyPXJ8QSljl7ec4MF2dzvXs2F7aXHx9UHqTCxyDHUcs1Hrmv3/jTN01S69
	 p7uAn8+uqeDsEfyadGjhhmSe88YdZwZY2g82UB7V1JSCwpIFyUZSiElno6Spf584VY8m3
	 FROW9z7wygK/Vmg12FciPQ4v/iOjRQl8Iv+htuOepE0rsAVPG3eK5xVdV0WglRKHrgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XjUZXwdeKAvhCrQgHewwRlln2JFIWv/21DEVfjhGusU=;
	b=AT3R7un1Gag9BEpRonhEpLgnt9kNkGa40YfPGJoN0YwiSe5lQrbwlxHE1Ma3dt0upj2z
	 mGeCCyI4GkmDc617LvIHTjwkGFOi0O2G+tvMWUDDFA7OXWHPwdEjMdy6LQ69Qlhm4syYT
	 3wIOzmdzg+A0wyjetfIgjsuu4nOMqwP+oM38E0Inz/u/ZU2YKJoNq+GTgirtqi7z9R5EB
	 ZXOFFiyp6yxI6SwXZ8Cce2LO9U9MUnqEzgo9wpXq3Zjxkfzqj9jhHMtCZyQ58NQ6erXkS
	 bnx+cLfkxgegPmWRjXT3z51nuZ/CutHqoBbhz7hEpN0/mjqYq0LOEdlcV2dPrJOCFsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVboV0u9;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F34606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63F34606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVboV0u9
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so1337144a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078979; x=1798683779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjUZXwdeKAvhCrQgHewwRlln2JFIWv/21DEVfjhGusU=;
        b=hVboV0u9FCmb0zefYo/6JTofHLmoALOWgH7TVW+hLK2psga9tR3EWmfKdMZwmocdDR
         godLJgM2uk4b1VqLS30WB8PD2Rq66GzIDjFOqFREuDgmNTI7ZyEqHVbzhASZtdmMe+P+
         mDUnIsVBx+EP6zVly1J/FUvWx1TY7sv8DHs+wswd11UkBTf+w83tnndEpADNGP7Tro4F
         SkwuLefIDDtTHlMs2ZnDQ7qMzWIKV0f7kyGcRWO3QwcOOrSPRzOx2kPrAlsdGqnKBWUj
         vislmf5hoduyf/h2BWtb1spa1GVOFil4TG2q02+h6p0sBNoErkA1OQLRojDyTu5Qkumn
         lpAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078979; x=1798683779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XjUZXwdeKAvhCrQgHewwRlln2JFIWv/21DEVfjhGusU=;
        b=DGe6JcFOrv5Bexc/YcIxJFNzglCgiRRlk+3TeyUZ2+O3poiwaL4D3NmTXbVlizFca1
         TEdaWFzKggA4lZlfkYSasTxtas9ZxCGrUb67vv6IFGQGXUWiZdrINH4QR7pbkpVHNyzw
         6a0w1Xr7r6TQE0s402vfsdSz5Ze+hoSCkzN2RybRIfIxtIPj1sVLqyf5Xo7n5VDAFFGJ
         CU2Yphzfqk49g3x+6lftBdHp4vHu6bQR7brSiLVQnPk/9tuX1MuEP/fHvS3TwISrOqbp
         Iwg2KjP2mSYXlSf9Zg+Bvlk3DQrJqwQpmC2gS8F4QFUI2tZfVxwkzlcjyg+6nrPWQ96N
         USLg==
X-Forwarded-Encrypted: i=1; AL+hErEuM5MoXPBL5wTJuhJ0zJxrIfxIkcsw/aUdZAo3l7dkmiapEHJTP0boCeC8DF3j3eXxnZSohlA5eOqO9OM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmY61Qj/9fSUMVqF8qsp4cbddg2HL5bdNJnTpo+xb18ZDK9/TT
	hT6qzrFDToeczBYt/1bB0KId/H+iBvBzjukGVwkR5SAucDov+r1qDZtO
X-Gm-Gg: AZFdTZdP5r+m2ZYz6Jx52CKJUDg1Ra17tPs4ZqHC7jujs1awQgR50DUP1wwDHNb6kuP
	212OypN02SDaJAMQXzAmSTl+chld/wB4crVgfhsEKfYQZnUQaGAB2KqbeeixTGF2pE9wS1C2XUD
	f9GOq064m5+KS4b9bvhl26WlaMt7DjG5yV4fN7jw51MeC4g+MWSx5Pu0xASU6L/YQBDGN4YdtxM
	I6OZgKaQX41H44nsKLStdGiYtVn9FfNvHA82EBg6ZPQC5zQIn4LDiibkk4W9baBf/5DbXgHkek9
	QndfYBADMTdzpQG/RUAiWfi4YQ2/ns/+EtK2fd+J5EGpWHEVVztFk6ezXLZvIm6knhb3/NRDlau
	8UFtcW7lar/UxfyPl/ozIPaajSAu4aCF2tItwHud5czLtMp2R3IKXfHnfTj02gW8e1aix6xwQlD
	bJWaz+hHMwtjDBIN8njvFtfVmRujG5o1GVD7Sl2RGG3edjCZH82q4lD3gres+PF1E7Myj+m0PcG
	xQ1ig1TSewVIzNH4i+nXPshkLurEyChm+7k/6M78H9NuICmmQXgXSeez3Rc5qo/nUUIHhoHj5K8
	emCtiDGis7H8INRNwijzHvzLVJOz7ZFr5qHeIgm46qg5zWKyT9C4VBpZkJz3lzkiygQ9bojmdCW
	a/kdlF+Ux
X-Received: by 2002:a17:90b:2645:b0:3bb:9fc6:2ea with SMTP id 98e67ed59e1d1-3bbbb49a685mr6007573a91.46.1798078978662;
        Wed, 23 Dec 2026 18:22:58 -0800 (PST)
Received: from localhost.localdomain ([14.22.11.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm24954315a91.15.2026.12.23.18.22.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:22:58 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	Pavel Zun <pavel.zun@gmail.com>,
	Hungyu Lin <dennylin0707@gmail.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH 1/4] fs/ntfs3: make base system files immutable
Date: Thu, 24 Dec 2026 10:22:39 +0800
Message-ID: <fb88116bab052cbb388b5ee53c58067f4d8acece.1798077277.git.zyhengzhang@tencent.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <cover.1798077277.git.zyhengzhang@tencent.com>
References: <cover.1798077277.git.zyhengzhang@tencent.com>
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

From: Ziheng Zhang <zyhengzhang@tencent.com>

By default, ntfs3 hides NTFS metadata files from readdir(), but they
remain accessible by name via ntfs_lookup() -> dir_search_flags()
regardless of the showmeta mount option.  When mounted without
sys_immutable (the default), these base metadata inodes are bound to the
full file inode/file operations without S_IMMUTABLE, and only
ntfs_unlink_inode() and ntfs_rename() reject metadata files.

As a result, userspace can open /$MFT or other base metadata files for
writing, call write()/fallocate()/truncate(), link them, or modify their
extended attributes and permissions (via setxattr(), chmod()/chown() ->
ntfs_save_wsl_perm() / ntfs_acl_chmod() -> ntfs_set_ea()).  Furthermore,
two paths bypass S_IMMUTABLE even when set:

- ntfs_fileattr_set() lets a privileged caller clear S_IMMUTABLE or
  modify flags on base system files via FS_IOC_SETFLAGS (chattr -i) or
  FS_IOC_FSSETXATTR / file_setattr(2).
- ntfs_init_ads_node() creates a new named $DATA attribute (alternate
  data stream) during lookup when LOOKUP_CREATE is set (e.g.
  open("/$MFT:stream", O_CREAT | O_RDONLY)), mutating the base inode via
  ni_insert_resident() before VFS checks IS_IMMUTABLE() on the target.

Modifying base NTFS system files from userspace can corrupt the volume.
Specifically for $MFT, userspace modifications can violate the internal
MFT locking contract on current mainline: write()/fallocate()/truncate()
on /$MFT can reach attr_set_size_ex($MFT, ATTR_DATA) ->
ni_ins_attr_ext(..., is_mft_data=true) -> ntfs_look_free_mft(...,
mft=true), and setxattr()/link() on /$MFT can reach
ni_create_attr_list($MFT) -> ntfs_look_free_mft(..., mft=true), without
holding sbi->mft.bitmap.rw_lock (and for ni_create_attr_list(), without
sbi->mft.ni->file.run_lock either), allowing lockless races with
concurrent file creations.

Always mark non-directory base NTFS system files (ino < MFT_REC_FREE &&
!S_ISDIR(mode)) with S_IMMUTABLE in ntfs_read_mft(), regardless of the
sys_immutable mount option, reject fileattr modifications on them in
ntfs_fileattr_set(), and forbid LOOKUP_CREATE ADS creation on immutable
base inodes in ntfs_init_ads_node().  Directories are skipped so that
the root directory (ino 5) and $Extend (ino 11) remain usable.  The
ino < MFT_REC_FREE boundary is used instead of ntfs_is_meta_file()
because $ObjId/$Quota/$Reparse/$UsnJrnl record numbers are only recorded
in sbi after their inodes are read by ntfs_read_mft(), and this matches
the record number boundary used by fs/ntfs in commit f72df3a4c33b
("ntfs: make system files immutable to prevent corruption").

Update Documentation/filesystems/ntfs3.rst accordingly.

Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
Fixes: 33f29fc7c67e ("fs/ntfs3: add fileattr support")
Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
Notes:
- Sasha Levin's pending "[PATCH 1/2] fs/ntfs3: do not create streams on
  system files"
  (https://lore.kernel.org/ntfs3/20261220212349.1731228-1-sashal@kernel.org/,
  part of a 2-patch series with "[PATCH 2/2] fs/ntfs3: keep named
  streams on $MFT out of the $MFT::$DATA path",
  https://lore.kernel.org/ntfs3/20261220212349.1731228-2-sashal@kernel.org/)
  adds an ntfs_is_meta_file() check covering metadata files including
  records outside the first 16 MFT records.  The IS_IMMUTABLE() check
  here also covers immutable regular files (via chattr +i or
  sys_immutable).  Both patches modify the same location in
  ntfs_init_ads_node() and require a small conflict resolution.
- Piyus Kedia's pending fix for attribute list cleanup on stream inode
  eviction
  (https://lore.kernel.org/all/20261207170045.2895105-1-piyus@iiitd.ac.in/)
  is also relevant to failed ADS lookups and applies independently of
  this patch.
- In ntfs_fileattr_set(), this patch applies cleanly in either order
  with Hungyu Lin's "[PATCH v2] fs/ntfs3: accept unchanged read-only
  fileattr flags"
  (https://lore.kernel.org/ntfs3/20261204082133.58562-1-dennylin0707@gmail.com/).
  There is a context conflict with the pending ptime RFC v4 in
  ntfs_fileattr_set().
- Older stable kernels without fileattr and ADS support require an
  adjusted backport of the base system file protection.

 Documentation/filesystems/ntfs3.rst |  4 +++-
 fs/ntfs3/file.c                     |  4 ++++
 fs/ntfs3/inode.c                    | 11 +++++++++++
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/ntfs3.rst b/Documentation/filesystems/ntfs3.rst
index e1d86dcc3316..bf7c1c0d2ad2 100644
--- a/Documentation/filesystems/ntfs3.rst
+++ b/Documentation/filesystems/ntfs3.rst
@@ -67,7 +67,9 @@ this table marked with no it means default is without **no**.
 
    * - sys_immutable
      - Files with the Windows-specific SYSTEM (FILE_ATTRIBUTE_SYSTEM) attribute
-       will be marked as system immutable files.
+       will be marked as system immutable files.  Non-directory base NTFS
+       system files (MFT records 0..15) are always marked immutable regardless
+       of this option.
 
    * - hide_dot_files
      - Updates the Windows-specific HIDDEN (FILE_ATTRIBUTE_HIDDEN) attribute
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index a02244e3b532..6a791659696c 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -142,6 +142,10 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (unlikely(is_bad_ni(ni)))
 		return -EINVAL;
 
+	/* Base NTFS system files are managed by the driver and immutable. */
+	if (inode->i_ino < MFT_REC_FREE && !S_ISDIR(inode->i_mode))
+		return -EPERM;
+
 	if (fileattr_has_fsx(fa))
 		return -EOPNOTSUPP;
 
diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index c31423c4e0c1..5518be74b99a 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -502,6 +502,14 @@ static int ntfs_read_mft(struct inode *inode, const struct cpu_str *name,
 		inode->i_flags &= ~S_IMMUTABLE;
 	}
 
+	/*
+	 * Base NTFS system files (MFT records 0..15) are maintained by the
+	 * driver itself; always mark non-directory ones immutable regardless
+	 * of sys_immutable so userspace cannot corrupt them.
+	 */
+	if (ino < MFT_REC_FREE && !S_ISDIR(mode))
+		inode->i_flags |= S_IMMUTABLE;
+
 	inode->i_mode = mode;
 	if (!(ni->ni_flags & NI_FLAG_EA)) {
 		/* If no xattr then no security (stored in xattr). */
@@ -565,6 +573,9 @@ static int ntfs_init_ads_node(struct inode *inode, const __le16 *ads_name,
 			return -ENOENT;
 		}
 
+		if (IS_IMMUTABLE(&nb->vfs_inode))
+			return -EPERM;
+
 		/* Create new ADS. */
 		err = ni_insert_resident(nb, 0, ATTR_DATA, ads_name, ads_len,
 					 &attr, NULL, NULL);
-- 
2.43.7

