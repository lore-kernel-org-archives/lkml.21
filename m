Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066286;
	b=3irv2ES0Z1yKuEYwekttO1TIJptV+m4wxIIwhjdbHtZ3K3U/dlB0bweZwZltsmjVv6gC
	 eGNduJM807XtDhPrspQHxSzOvkAoLqxv3eiXekz8gWAVdeUZP14ezjobo8RkydqZ2tl6m
	 y8Mrb1y3mVgeDcUfKyXqTEAiRavwoaeS1CuHjSEW/FuDD6Ov2UI1gFFRqpmodZMel8Yc8
	 7EFtqmuKJC5XRGYPkhMclpnnIlkx8XRs2xgyEFaXDOGDUXTPQz5TyL/jrYjZeZbXEzzib
	 YcL1hyQvdf/DoreDhhkULEw1PrbqfbSLDuUVFBp5PTfQzpPKYipheb/7qe+PGS44zPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Igid9tlcalKIqF3WCBPiXes4zkom16cK38f47FfxsOI=;
	b=epzR7/S/kTiAen/bRMvYFzLgAvMFKTkD9J2jszfZmmIUC6jSdzMCFiRgSZWfMmBo99a8
	 +dy8yI9flPwjKpohMKbLlJa4BxA1aDI3N2o7E9Kx1M6uxKa1gcdBgrmuV76JhDwnKO2uA
	 z4jfcv8a8okn04xPJYw7zgd44xoX5Y57pQJfsiGicueQKdWXC4DCNcp5vnPTIsyNHFcT5
	 ftkiuWAN33jvzqpI2jFLH1rIV23LaiXTvdTK/nqryq17UN9zjA5TDo9V5E2DjYmW1Qscg
	 GxxCbtVpiBaVWkQhNw3nunkLrt9ZWTLRKGOkS6EDmBVSGvPlIsD62bGrlM9o/gLEzCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exXsvgjX;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9242606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9242606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exXsvgjX
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56074c14164so23412731cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066285; x=1798671085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Igid9tlcalKIqF3WCBPiXes4zkom16cK38f47FfxsOI=;
        b=exXsvgjXQG3dogOoYpEGIpv5yM2pMp08RkltMK3kjB3LUA2OImrpa1dDDSuxROrwtv
         RZKhOWlP8AAl0/fz7xf1Da45c3litgazza3/c4L2u4c8vEhKb4aqTNOzkwIbDF6RbUrY
         fxMKaBsmJUjPzhaHNMHgmvfCX4yN8blOJ6+jeXUldH7Bszh1kBWrYgn84E0LV5+rgBHy
         LbKj+iqSmTARgO2/6OBqMY9ni5RSRM6omEQI8iKpIGWmkfseato6xs2U/2S2jW7/4Pg/
         uO5OoOzJYQN0Pqm/x2K7pHN+BeGlWI+d2pZCy1fqHM1r11O2SwZkdlm/VZ9cFZejv9u0
         hXnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066285; x=1798671085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Igid9tlcalKIqF3WCBPiXes4zkom16cK38f47FfxsOI=;
        b=XuXt51B6GBL/3CqKquT0OUeFN558VXWVnuXcX2wWj8nEBhmcRYjkKapQI2QpoA1P8D
         EUO7FC4G67PKeZ/Efyy03SmFq5ztWLm7PK1vb2fyjLK7DgDC6F6W2TyCyHsbhfu8JcSP
         PCOQYyY9+X3YrAVuSty1RG31gG5qXTJJFVy2EpDjyu7f9V6uVxkkTJBX0/HeMOiIgE4H
         FNslwEwzRPePMz8tsVwtMI7ZWh0nbO6XaZvvfQA/OuPrggYNtvxZ06SLBgFTP8RUuZYZ
         YhmixrnFu3hkjAgPf/7zHzlx/lipbY7SbzFGwA5CncIVC5oGMe5TJWX1NsjrJiPI/3a5
         i8Cg==
X-Forwarded-Encrypted: i=1; AL+hErE6uY1GZThC3MKub5mcz4Os/WOQ5rfWfJB+ET2s7wNhquUMtwMlBkojWkTiuE+zJRKK3kyoRqrLVA1UJLs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYltQV83cJB3aKbEx+wxLiN6Mo233LnPKCXlh1siA7BnUw7ZcJ
	TTm6tGb0DWQLpoqqmfIXWYTjW/0zSRNdv51qATg3pRP79SPo+8LMB8GS
X-Gm-Gg: AZFdTZcB5fOfKSi490rdZRd9CKPveTHfHBFksDlkBou1dCSuqJTVPKuLGmtiQSL2jxX
	9hIsDJH/IH+orOQl1e1KTTIWOVjc0cIVaDGYViPPoILS83Kx1PQJsa4aBUG5qewEhnXZ5himpD+
	qwCq47xZHOCexBb7GQbnygK5/Blcc24fBblfRV+VjOYWz/1oJVV3xRNi7nT5PB/hJRPocoTmq6k
	xH51WsNosaWagppOenC8gk5ZOi7p2nMh75QuUiZ0NbMJW2IS0otamNkOXsy84zaBYs8QGObWkqe
	uCeIBYzi2/JcaOMmuyJndQ854cLUHijB+675osOdT5q9erH/pl0FVGIt3PEx/3ZmHHuleix767H
	G2HaCkgPdDx5k/7nOLpYaDJ2GmAVS90fMIxnx/Ix+bEsDIDveFN1dcPx7Mf4NKsx3ag2RJSJYBO
	pf4tpPjZ30Sa4AbkGAsTvmHc0MrQRzMnogHj7FVTSZ5Mq+YE6EbvH3IzNXjh9UpQgtW1N/2CbPA
	BijvGM/rF0QqMWK6QRXZg+SOayWxyrJKAOWD3ki9cWRRmh52jtOG56DefluogCZDxNhBqKzFinQ
	QjGhYzcICW6m1tuAeGo2Cu0AlXnwkFAi7xoy2C49E8r7t4DAvncvmHy4yIynCa6KHewffgKaO9I
	Eqgur7Nb71hFvPV0Tbg1VM2Qeig==
X-Received: by 2002:a05:622a:4d1:b0:560:409a:6b86 with SMTP id d75a77b69052e-5608f48c0dbmr112141491cf.50.1798066284649;
        Wed, 23 Dec 2026 14:51:24 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560a757ecdasm18812191cf.12.2026.12.23.14.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:23 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 00/10] fs: fix 32-bit truncation of directory page offsets and count
Date: Thu, 24 Dec 2026 01:51:11 +0300
Message-ID: <20261223225121.304-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

dir_pages() casts inode->i_size + PAGE_SIZE - 1 to unsigned long before
shifting, so on 32-bit kernels a directory larger than 4 GiB - PAGE_SIZE
reports a wrong page count.  UFS2 and nilfs2 support 64-bit directory
sizes and s_maxbytes above 4 GiB; ext2 directories can reach the top of
the 32-bit range, and qnx6 stores 64-bit directory sizes on disk.
Directory loops then terminate early or compute wrong page-local state.

The per-filesystem patches fix the 32-bit page-index-to-byte arithmetic
in ufs_last_byte(), ufs_readdir(), nilfs_last_byte(),
nilfs_check_folio(), ext2_last_byte(), ext2_readdir(), qnx6
last_entry()/qnx6_readdir() and minix_readdir() before dir_pages() starts
returning the real page count.  They also use i_size_read() for the
lockless exportfs lookup paths in UFS, nilfs2 and ext2, make rmdir update
i_size with i_size_write(), reject negative or unrepresentable directory
sizes at inode load, and skip pages at or beyond EOF before subtracting a
record length.

They also reject appending a directory chunk past the limit in
ufs_add_link(), nilfs_add_link(), ext2_add_link() and minix_add_link():
for UFS and nilfs2 s_maxbytes can reach MAX_LFS_FILESIZE, where the fixed
dir_pages() returns ULONG_MAX on 32-bit kernels; an unchecked append at
the page at EOF would extend i_size past that limit and make the next
dir_pages() call wrap the page count.  ext2 and minix use their on-disk
u32 size ceiling instead, where an unchecked append past it would
truncate the stored directory size.

The qnx6 patch additionally validates the block-tree depth and bounds
directory sizes by both MAX_LFS_FILESIZE and the block-tree capacity in
qnx6_iget(), widens qnx6_block_map() to u64, checks the unrounded
ctx->pos against EOF, and uses u64 offsets so a crafted inode cannot
trigger signed underflow, a wrong page count or a shift overflow.  It
also sets s_maxbytes so large directory offsets remain seekable and
releases the active superblock buffer on mount error paths so a rejected
root directory inode cannot release it twice or leak it.

The minix patches reject partial-record directory sizes at inode load,
guard short page scans, and check the actual end of a growing write
before modifying the folio.

The ext2 helper patch clamps a non-positive loff_t last_byte to zero and
makes ext2_readdir(), ext2_find_entry() and ext2_empty_dir() skip the
scan when the page has less than the minimum entry size.  This avoids the
unsigned underflow in "kaddr += last_byte - reclen" when i_size is
corrupt or shrinks concurrently (ext2_find_entry() can race with
ext2_rmdir() through the exportfs reconnect path, which does not hold
inode_lock).

The final patch fixes dir_pages() with DIV_ROUND_UP_POW2() on a single
i_size_read(inode) snapshot, keeping the arithmetic 64-bit and
overflow-safe, evaluating the numerator only once and avoiding torn
i_size loads on 32-bit SMP; a non-positive size returns zero pages.  It
includes <linux/math.h> directly.  The series should be backported
together after it lands; the final patch has no standalone stable request
because the preceding fixes and growth limits are prerequisites, and the
four growth-limit patches (2, 4, 6 and 9) intentionally carry no stable
tag.

Changes since v1:
- ext2: skip the page scan when last_byte is smaller than the minimum
  entry size; clamp negative last_byte in ext2_last_byte(); use
  i_size_read()/i_size_write() for the lockless exportfs path; release
  kmap with the original mapped address; use ((loff_t)n << PAGE_SHIFT)
  for ctx->pos (Jan Kara).
- ext2 growth limit: compare against U32_MAX - chunk_size; drop the
  stable tag as requested; add Reviewed-by: Jan Kara.
- nilfs2: print folio_pos(folio) + (loff_t)offs with %lld (Viacheslav
  Dubeyko); reject directory growth past s_maxbytes and add the missing
  Fixes tag; use i_size_read()/i_size_write() and skip pages at or past
  EOF safely.
- qnx6: handle negative and unrepresentable directory sizes in
  qnx6_iget(), validate the tree depth before shifting, avoid signed
  underflow and shift overflow, check unrounded ctx->pos before aligning
  it down, and clamp the readdir error position to i_size.
- ufs: reject directory growth past s_maxbytes; use i_size_read() and
  safe page-at-EOF checks; use ((loff_t)n << PAGE_SHIFT) for ctx->pos.
- minix: new patches using loff_t for readdir positions, rejecting
  directory growth past U32_MAX, and releasing kmap with the original
  mapped address.
- dir_pages: use one i_size_read(inode) snapshot with
  DIV_ROUND_UP_POW2() and include <linux/math.h> directly; no standalone
  stable tag of its own.

Link: https://lore.kernel.org/all/20261218180946.77-1-ndokutovich@gmail.com/

The series applies cleanly on the stated base and passes checkpatch
--strict; the modified files build as i386 and x86_64 objects.  The
dir_pages() arithmetic was runtime-tested around the 32-bit boundary on
i386; the filesystem impact follows from code inspection.

Nikolai Dokutovich (10):
  ufs: fix 32-bit truncation of directory page offsets
  ufs: reject directory growth beyond max file size
  nilfs2: fix 32-bit truncation of directory page offset
  nilfs2: reject directory growth beyond max file size
  ext2: fix 32-bit directory page offset arithmetic
  ext2: reject directory growth beyond 32-bit size limit
  qnx6: fix 32-bit directory page offset arithmetic
  minix: fix 32-bit directory page offset arithmetic
  minix: reject directory growth beyond 32-bit size limit
  fs: fix 32-bit truncation of directory page count

 fs/ext2/dir.c           | 73 +++++++++++++++++++++++++-----------
 fs/ext2/namei.c         |  2 +-
 fs/minix/dir.c          | 40 ++++++++++++++++----
 fs/minix/inode.c        | 12 ++++++
 fs/nilfs2/dir.c         | 82 ++++++++++++++++++++++++++++-------------
 fs/nilfs2/inode.c       |  3 ++
 fs/nilfs2/namei.c       |  2 +-
 fs/qnx6/dir.c           | 25 +++++++++----
 fs/qnx6/inode.c         | 60 +++++++++++++++++++++++++++---
 fs/ufs/dir.c            | 77 +++++++++++++++++++++++++++-----------
 fs/ufs/inode.c          |  6 +++
 fs/ufs/namei.c          |  2 +-
 include/linux/pagemap.h |  8 +++-
 13 files changed, 297 insertions(+), 95 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

