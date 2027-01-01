Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803675;
	b=Ngi17vxXrGI+V5t5nWt+NVD6c2hOa3fzVS3lkWiI3wv8zsbfo6qhLu/xpJpB+Q8hCU+H
	 PXJyMzj7G/bSQX6y3E4pjgZST3Tq/4lIQ+Ww3i+6Al9KOAhSqBIyAb0oVN942IgqJVSjO
	 qvZc9met7282cccG4/mJcJeK0BIkJiLB2f2UBA/K9MI8eqjUMDCbQkIRCxFG9On/SSwb8
	 h6h5Pd12TDO+eB+DoGllXMti1KsEIBww209lUGTFWYSh9GxDayZsq9erIfqctf1lLTdYN
	 OSSvw/OYMNRUDH6CHqEZ8TzLZNH883eG9PYe3PsFtSSaZ0jl7wSTXx+1E0qUK1HuO4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vJT1m5fex4zpSr5hbEz4sh0kNABe06fLJ/TENE7xEnI=;
	b=mDpq+Ic9D05vfHPduIUdExlpGNlBIspgot16Hsr43goNX5MlTkhixskz1AHphgUBDkEy
	 eQ4v47oYK+NKm1Wj4AljJY/eSabKl6S98rjD/GJKdBe8iDpgcQRKnwK6/FM/4sw97wfb9
	 eoxZHMJ3yVrpD+FtmAnJTNXM1xizpK5nOgHve8Ygnx2OQfEW8bRqzeVIvMaLhNHdnxHCp
	 SDeOOgSmor0DcMuQ484+5sTfmdWrmPmOr00EjK+/oRPNCVtsmkev1o3UzYnvnP72MHkkp
	 QlrklcP31xDtvX5RRpxU+hVi6dGSd4BLNc/pX8OW+m0oKozo8Mkep6307io+U/rBYuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wd4KhdEL;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD049606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 11:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD049606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wd4KhdEL
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so62234675e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 03:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798803673; x=1799408473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJT1m5fex4zpSr5hbEz4sh0kNABe06fLJ/TENE7xEnI=;
        b=Wd4KhdELEifigQhcXLhFu75T5gXs+VSYbJd9v9Fw/SNk3NQGJK7FWhaHnCifN+4RDR
         aFfDbhj/C/76RmgBIgG/HdhsgtJWqFRmsvXOa5L3HPOcWa7LD882x7nKRf67WEGrW9OE
         MBHNRGhpyfPshrq42vgsTC9/LnlvmdTqTnTccXtSp850CLpDOyMvcqpSVsCkSeEnzVVf
         0hOjegsdpIWmMtMmm+jUzOL6Rp5AR5PLZXXq0OuafOy4raMLfDIa5aaP5l6EhwHNKZAN
         1Y+F2htA3KId6WINcXQk/9DTy1no/v36K1YbMIO4UT1XbnokhI0j2l2G2nf9sBO768Zk
         575w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803673; x=1799408473;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJT1m5fex4zpSr5hbEz4sh0kNABe06fLJ/TENE7xEnI=;
        b=jekNkpk3SHHDG75S2X+8srXGmZCbuKdKX1eRMhNcYJHDeecWRiwW7LvRTcRxb2ywDs
         9etJj0Ww+5FZysG0vwQpoAzyR2hv3iaP4vhhxmSFqLDKFPvEklwnOEijexAo5knCKApw
         Y+kRnOdSZnRLiekHO4O8Ml85fAwYbHx63sJELDtC2iVL/DRhyJXyYBcysY2G5ZouR9TS
         PjH4sgfDHx7DaXAQyfOPexXag79gl5H3NpUPu5c1zzHGrXpj8es8ZdaD3lWszguMjtX3
         7e6gBEfXYXxp7SmoVWtrNvm0GVQAvH9h9HuBOfmpCJukAM4Rp4YZDL2Vysmhn/ZG31XM
         eCtA==
X-Forwarded-Encrypted: i=1; AL+hErER5rBjFMCb/yDGD9gFIgxbDz8wTHPlrhb6UA5AG/sQZgJVCvudXFtFSgrNucQTYNp1il2RSdfUN/9/1Zc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5bvoPtdsuUSYFD9umopJzG5AGQ0TnY+IXRjiTcTVCmVOOenuE
	V5OrXuZgMrf8GtUgBoVQeTTD+w94A3DH2vGY5cSV6Riv11mD3lAjC40R
X-Gm-Gg: AZFdTZdLpGxRLPmVemB0/nEiY1KOHiXRuTHdZ3NpF1VpInOlRIgxwhKkNHocKrLGsCR
	PgB09uNGk0DlX3I4XQeNZEPEatoZzj/ihYnP/bP8MyTpH0zFNtFDRGdQAyYiRvZxOBB4Lp105+J
	8hGEYnLqEYMKrIHyLMzccvaXEttaVt+UL2QHEBXe63Wu97xDx8ZIWvq6rXOvENJEOpq8Z0Wa1Kk
	DGmseMSEPnnCWqb6NvD7r+JVxzb1J8bKR8POdWZxlVdQQ9U/f35ACr6JDQtjGcop9wFzq0R9TAm
	fBBFv+ci3Wu3MLdXOCZGHhlQVZtpC/l97LsIF0C8pzcKCGCF9V1aa0Q8GODvs/WwsL5EHCjfoU1
	o/ZBt9vIfRy4O4wE1QFAzp/ll69/kKR6EIg93RudeNK1t34plGwt5KIgyGb5btxfcw4+xwlKP5D
	fFtKThX2FS+k5/a8GAGU3PRKq4gPEH2P8C8dgyjjyJJYHb2e66xcdro65j4lfkI7t8YcDQ/9xi9
	DAaMT7yiMCLooKQFcwp/iAxdT5WQYur+HVRrndP7Y1RyqoN37a8PejOg8vs3J5ZfE2WHCcQT01e
	GZAsZnUIExHzfPCIlEee7bWrnqW9zMWOTQg=
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdcf8b5cbemr517226305e9.16.1798803673170;
        Fri, 01 Jan 2027 03:41:13 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1198588255e9.3.2027.01.01.03.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:41:12 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] f2fs: fix hole punching at and beyond i_size
Date: Fri,  1 Jan 2027 13:41:08 +0200
Message-ID: <20270101114111.455182-1-karimjobeily@gmail.com>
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

Two problems with FALLOC_FL_PUNCH_HOLE when the hole reaches beyond
i_size.

Patch 1: a hole that starts inside the file and ends, not block
aligned, beyond i_size makes the file larger after a power cut.  A file
of 500000 bytes has 1003520 bytes after recovery; with a hole that ends
16G further it has 16G.  Without a power cut, one block stays allocated
beyond i_size.

Patch 2: a hole that starts at or beyond i_size is ignored, so a hole
punch cannot give back the blocks that FALLOC_FL_KEEP_SIZE preallocated.
XFS, btrfs and tmpfs free them.  ext4 is being fixed [1], and the
generic test that comes with that fix [2] fails on f2fs until patch 2.

Patch 1 stands alone and is the one for stable.  Patch 2 needs patch 1:
without it, the first block of such a hole would be reserved as well.

For patch 1 I also looked at setting FADVISE_KEEP_SIZE_BIT in
f2fs_punch_hole(), as commit 17cd07ae9507 ("f2fs: fix to set KEEP_SIZE
bit in f2fs_zero_range") did for zero range.  That keeps the size, but
the block is still reserved beyond i_size for nothing.

Tests, on f69035c81d74, QEMU/KVM, x86-64, 4K blocks, default mkfs.f2fs
and mount options:

 - seven positions of the hole relative to i_size, each with fsync and a
   power cut: three have the wrong size without patch 1, none with it.
 - falloc -k, then a hole punch beyond i_size: 2048 sectors stay
   allocated without patch 2 (and on ext4), 8 with it (as on XFS, btrfs
   and tmpfs).
 - the test of [2]: fails without the series and with patch 1 only,
   passes with both.
 - a random power-cut test (write, truncate, fallocate, mmap write,
   direct write and fsync or fdatasync, then sysrq-b, mount and compare
   with what was synced): 200 of 200 runs are right with patch 1, 494
   of 497 with both.  The three others fail in the same way without the
   series: old data is back after truncate and fsync.  That is fixed by
   "f2fs: write a checkpoint in fsync after a node block is removed",
   which I sent separately; with all three patches 300 of 300 runs are
   right, with files up to 32M.
 - fstests: the 147 tests of the quick group that are in log, shutdown,
   punch, zero, prealloc, collapse or insert, without and with the
   series: 132 pass and 15 are not run in my setup, either way.
 - PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and F2FS_CHECK_FS, with all three
   patches: the sequences, 3 x 3000 random operations and 40 power-cut
   runs without a warning.
 - v6.12.124 has both problems; the series fixes them there after small
   changes to patch 1.

Not tested: zoned devices, compression, encryption, 16K blocks.

An AI coding assistant (Claude) was used to write the power-cut test
that found the first problem, to find the causes, and to write the
patches and their descriptions.

[1] https://lore.kernel.org/r/20261213152842.56121-3-dingf3ng@gmail.com
[2] https://lore.kernel.org/r/20261212075112.90119-1-dingf3ng@gmail.com

Karim Al Houssam al Jobeily (2):
  f2fs: don't reserve a block beyond i_size when punching a hole
  f2fs: punch holes that start at or beyond i_size

 fs/f2fs/file.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

