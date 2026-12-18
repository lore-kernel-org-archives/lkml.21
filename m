Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588743;
	b=bQYKhderyM+dNOKDHyCiGOLbs3CJUhlUkdF/HzDVq6TAn+o0/S+qdjahA9C4CIF8BAYu
	 QWG3A05XeJ/ymvWybjaeXkWVgw9ddz1D5KKv2VbfxznlsoN1ot/chnJsZUxQYm0eyyVz3
	 Jhm3WXrSS6Tn0o9W7GJ40SFUQQe4cYYX2zTmS9WuWi4cgsfnrlViJC63YjQ/+jA0yzxd6
	 2pJ6NFBeJGRDZT/dF3Vt9XYLUb/8rlM10wIMG6hw++T+XtN5M3rflk9FWz+zUhYXTlQp8
	 cQ9Bs7af1eWvH7zVXbcnSBlI/Ikhw0vz9Geof4JqlW1CZUzBk7GJPS/wftCA0phf1uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
	b=vYIZIGUOQ73nUl+o4yndBbJRrle57H2Lxu+bkMIxskDOCKeeBhZq5fRJh9feEGiHdd7R
	 iVa+8rnGvH4M0xsx2cORoMCHOkvV1W4dhV3BjucwUcRUKXSA95QSJ6LaUEzY4eO2KUlVC
	 f+L89HFdqdBBgA7vkxm8tx1DlKzVxntE96oGrEM3YYOkgyuTJyX8G6Vs9QuEBAJ2C9YTx
	 Tzr5l9rVUxGB+YR5iiCL9fQz5g5aFoXRFw0SqrjyFRRaZ9xdgGREmtnldfUO4tmbLPjL9
	 nSJCFAPr8Wjk5z35wznMx0Tpm05/GUXVgNI/2iZjItlBP1tnB6dQhkAm/r7EyIZsQlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+5RuLNn;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195AB606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195AB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+5RuLNn
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f2288ffb7cso26499b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588742; x=1798193542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
        b=q+5RuLNnw1IlxAuR+ZGWMJmlVv1x703gZ6HQgvS2oKs5TmSqZhRNqSzvxGW0M8iD+Y
         JcT/CRhVFoE0LYH0L+m6lBYIHqHVYmsJzgVLehIRBfs9H4QtzhAEjyVOvyixRHd5rTkS
         EY4xoSjBBmwAujy3NVhJ7mgXxkyd2yMt7iNVcImy5zudDUZ6F99iERQ3um5x21n5i9j2
         2mFxMP1IUIy3HQvRL8wlZ3X4gvzt7B7PjN3RT8moHl01AzIC9RRZ+LdLCaMmNvUxgNyG
         jZj6UrmFSM3OlEDSJEkrml0Sd8BaDPIPaxXGaXd33YZ0UB+MR54H+CWOdzTeVmpSJDXG
         cNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588742; x=1798193542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
        b=vMfrJ9e573/8oo2+nyf0rpNK2ivBE1aXIpFDxoCp2rB234OHCknVDcT6B8IaRClqBU
         Iw4SXBjJfNZavoiOqYM86X/mAHAbz3rod5PnQAPBO7Hzpuh9wUlBlnflU87+T4cEBuqd
         u+H/FmTC6vKyowQwUTdHyzyb2bSJGr6L1mc4u/6In6RT2/Ne7OGMaZ60WBJNmuQeKOaf
         NwhuSs3FbejH/lfD8q/snDdic1i3DiBbQ+VgACpQz8e7KquUTJ7BflKXCbZqWyAqyKTA
         NXKyJH7nxV9SBOXM7Qo+/u7Io/mOfs9Q531l7pgukIxRRB0L/fw19YUIEVh78Ft5wjwr
         12TA==
X-Forwarded-Encrypted: i=1; AL+hErErKRrwmztlVQAMI0CVPUXJSL1lo5qtDEHTvj1x0QYjo/wkgVCQpl2CagV2rMUZrq7cjNJWKt8C5fEJtyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa5few7SSqc5DkLYWfjD0x1oAkcRG3wJwyA/IEno5zszhgeOS7
	MeMPWSoDvaf8+e0c3c/m2AWRgNYEx4au1SYoPueCKsl4QH4hOhVZe/Zg
X-Gm-Gg: AZFdTZdhG0Ral2H22+/CURFUALjgn7mQVr1TkQdoZkixNVLyBmTBgqFyidQ4UdverbP
	861ZUpEOx1qLtHcYbjd6nMJQ/geIv7OfajhspOnmUK+ku7yzQXA/cwyVDU13fhyj3hgRpUYB3Sf
	cVR2OvDK7z4p+Y4Dth+hQQQSAAAwx2Ep6fAQ9sfXG8A5UQn6nLKUtA4ApnKSgubuAba3W+W4kTx
	KgqWbCJp57zPTFeWny8ls41RSvxulwERbaCnUiyENyVPH3dTP8KaYdnbP6aAlfK0u1ZdmkeFpEB
	Ca3O0HxVlnFLcblmf+Hl/eULj/k1c0VZKam+7CZy/wFf1E+p1M8J2WXOqfsd1BNJ8mezTQnD6E8
	ZcjCW4kOC+/JQNGAhBdNcrkk6LZ/9LnL6E8/TVGMxqv1ZbhSFrcL4/dDs+ckfEPzFXDRZjV8oqv
	njSJzbo/e1fFjGSu9IIPteVDPqNDNMR5SbVN00wAi4oxuBvKv5ITHn+I67TuUu+yk1JZWzs0+yX
	0+YpRE1TL6v2vnkcJrbIsM/L4HiwrYd/7hNbY2uvaChVcg2I1tSnwTaUwQoOkt6YQkTxOl59CkG
	dBZzvw2VSwuIAZJSyFK4olunxiFuREzYwTb5uGj3Lz5IyK6WDQ1P8PbWca3XpMHlGo3lHMTqRTl
	pAJTleubUOB8rQ6/ppHqrl5dcPnmU5hFpaiZF
X-Received: by 2002:a17:90b:4a50:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b96ffe48e7mr5927731a91.5.1797588742298;
        Fri, 18 Dec 2026 02:12:22 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:12:21 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 00/11] fs: report the direct I/O alignment of simple block based file systems
Date: Fri, 18 Dec 2026 18:11:51 +0800
Message-ID: <20261218101202.241119-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Only a few file systems report STATX_DIOALIGN. Kernel users that do
direct I/O to a file need it: loop and zloop fall back to the limits of
sb->s_bdev when a file system doesn't report it, and the NVMe target
needs it to use direct I/O only for commands that meet it [1].
Christoph asked for a generic STATX_DIOALIGN, wired up to the simple
block based file systems, instead of another copy of that fallback [2].

Patch 1 adds generic_fill_statx_dioalign(). It reports the limits of
sb->s_bdev: the logical block size for file offsets, and for memory the
DMA alignment of the device, as iomap_dio_rw() checks. Files with
->direct_IO go through __blockdev_direct_IO(), which checks memory
against the logical block size, so they get that for memory too.

Patches 2-11 use it in ten block based file systems that do direct I/O
and don't report STATX_DIOALIGN yet: affs, exfat, ext2, fat, hfs,
hfsplus, jfs, nilfs2 and udf. ntfs3 reports its own alignment instead,
which can be larger than the logical block size. affs, hfs, jfs, nilfs2
and udf get a ->getattr for regular files.

loop and zloop keep their fallback for now: btrfs, gfs2, ocfs2 and
zonefs have rules of their own and don't report STATX_DIOALIGN either.

Tested on arm64 in a virtme-ng guest with KASAN and lockdep, on Linus'
master 93204efc930b with and without the series. Each file system on
two memory backed null_blk devices with a dma_alignment of 1, one with
512-byte and one with 4096-byte logical blocks; hfs doesn't mount on
the second. On a 1 MiB file: statx, then an O_DIRECT write and read of
8 KiB, each compared with a buffered read, with

  A: buffer and file offset aligned to what the series reports
  B: buffer aligned to half of dio_mem_align
  C: file offset aligned to half of dio_offset_align

Without the series no file reports STATX_DIOALIGN. With it, all 17
report what they should:

  exfat, ext2, nilfs2: 2 for memory, the logical block size for offsets
  fat, hfs, hfsplus, jfs, ntfs3, udf: the logical block size for both

Directories don't report it. A works, apart from one read below. B and
C fail with EINVAL, except where the file system turns direct I/O into
buffered I/O: all of B and C on ntfs3, their writes on ext2, and every
write on nilfs2. With the page cache dropped before each I/O, fincore
after it shows no page of the file cached for A, except the nilfs2
writes, and cached pages for what ntfs3 and nilfs2 turned into buffered
I/O. Each O_DIRECT result is the same with and without the series, and
dmesg has no warnings.

The read in A on nilfs2 on the 4096-byte device returns zeros in the
last 2 bytes of each 4 KiB, with and without the series. That comes
from null_blk: with 4096-byte blocks it marks only the first sector of
each block it writes, and returns zeros for a read that starts at
another sector. The same read straight from the device does the same.
I'll look into null_blk separately.

affs is only built: Ubuntu has no mkfs for it, so the OFS check in
patch 2 is not tested.

W=1 builds of the changed objects have no warnings with gcc 15.2 for
arm64 and clang 21.1 for x86_64. The series also applies to
next-20261217, where the arm64 W=1 build has no warnings either.

Claude Code (Claude Opus 5.5, an AI coding assistant) wrote these
patches and this cover letter, and ran the tests above, after I asked
it to do what Christoph asked for in [2]. I reviewed them.

[1] https://lore.kernel.org/r/20261217143505.401025-1-zwwe1f@gmail.com
[2] https://lore.kernel.org/r/20261218075851.GA12127@lst.de

Chung-Wei Lan (11):
  fs: add generic_fill_statx_dioalign()
  affs: report the direct I/O alignment
  exfat: report the direct I/O alignment
  ext2: report the direct I/O alignment
  fat: report the direct I/O alignment
  hfs: report the direct I/O alignment
  hfsplus: report the direct I/O alignment
  jfs: report the direct I/O alignment
  nilfs2: report the direct I/O alignment
  ntfs3: report the direct I/O alignment
  udf: report the direct I/O alignment

 fs/affs/file.c     | 14 ++++++++++++++
 fs/exfat/file.c    |  1 +
 fs/ext2/inode.c    |  1 +
 fs/fat/file.c      |  1 +
 fs/hfs/inode.c     | 12 ++++++++++++
 fs/hfsplus/inode.c |  1 +
 fs/jfs/file.c      | 12 ++++++++++++
 fs/nilfs2/file.c   | 12 ++++++++++++
 fs/ntfs3/file.c    | 17 +++++++++++++++++
 fs/stat.c          | 30 ++++++++++++++++++++++++++++++
 fs/udf/file.c      | 12 ++++++++++++
 include/linux/fs.h |  2 ++
 12 files changed, 115 insertions(+)


base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.53.0

