Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951206;
	b=gKzbkZOKHOEVt0SEjPJj7eqEgvsAvDxcZiEK+S6HPXI+TAJVsEMaWf4yUqBCkM76D9kv
	 GBp/+OT6zJH2cRQCHTfpvNl86IY5mFVOclgWyV77kwqr5FRRn208QOI5Fa+vZqnFYUA3t
	 eR12Zj0utHyWtjdy6Qet5tZ973KPnv09x1jnf4mYBkE0mN0ehL6nTQEjThprOyZBv7LNF
	 9uQKk6qA9BVmUuxJmHu9BH2/qruDoRyFXS0uM7qgj8nZJ11nYamSFA2mQiEVNsVukmZ1g
	 1Tx9JbQqDDEYyTsomEdfUt4rw+yMNx+1aImq2b8/RNi7uIc+unWzH8UxPSpiEEV690A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CP8ICAwfgBaRHCrr5GKBkCjVIhdU2Ndyxl+qwZc8ZvI=;
	b=VEClYhvJTyCrBdVw6JPCNmXiO8NSYab6VZvZM55HaWJjcJxMR0TEzPBDPX/12Cr0PxaQ
	 OuKQBc2A+AgCupmiS3sP74xv4Cktp3MXp7Mh8+f040YkZMAtWKLmwM+M72+StHwsACltx
	 F238wBYaJ/JutJDz++RYPPaZcDRw2ur+eprCcN/fobIcWx2EeoVt2VHWbzqtIv4cu5XZ/
	 nWUrGJfrWnVFahyr83RnDoZiksXDHYwS0rrsW6Mn+o0O9kkzDr2vXqBz7RZBwXF/xZ2Rm
	 CoEWhEqGuM5Gt60ZKLvEGROr3poQRBnWUwKlG93uDvX5AFdqOn7e4VwRoZ6u9m7UjYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qurOzr3o;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1964B606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1964B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qurOzr3o
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b6fc6923f7so1667517b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951205; x=1797556005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CP8ICAwfgBaRHCrr5GKBkCjVIhdU2Ndyxl+qwZc8ZvI=;
        b=qurOzr3oJIFsntY0nAwQ5uM7LfXkx55iEsJ/hPop/GJIuJQWRXA+Y47zi0UbXAoOgu
         MhKbqABXlvyjRW3aGvMT4IDZhnnS9Y9zneOs7w6Jrm8hZjXvkf/zREdxmppavOVmFfPn
         81zGO8wLFl6hP23H03CnuezB3Q+OMABifOr7yomN9qd+i4j42fR4+JbWDh5W2n1E3flb
         /z/SCtz/1WKne0WVcioMxgH2xvRB8Q7d1sDxJB+Jf/ATOlEAX0lN92Ca6e76T8UepIR6
         mr4xXCq58gd2FGz2TTmhSsi/YCoqhakizYdNYSYQUHQv4Ha+Uumw2+NDhGqk8RGiD1oY
         AfGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951205; x=1797556005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CP8ICAwfgBaRHCrr5GKBkCjVIhdU2Ndyxl+qwZc8ZvI=;
        b=CwY2SZYxLWphvrKLxg6O3F1PQcmVhev9Fqwfoh38QzPfoxypeLkIlruoh8KEhjFxhy
         dVRoT0fLDo00zMoRrbQMZx2kc9kYZ6f0drNgElLvQs6tEwetuPfoxfk9jDtjDbO+gBSD
         RInGrE2edJuMYC3RT0uNyiaJlicc6sLIj0+WNpPNnRVhb71aKuiPdlTYlYtSJLKf23/R
         ZFVzco8rgjkp2f88Y0kTtPNYtd7OlnbsH0qZmSNErjlqbCNOFrJxkO3PodG/BJGIz+x9
         3aWcTTohGAy7V/ReMm5rgy+xeJQYdruzVbixo42Dw/IIvcW+vqk7aYktpoS/JSgek0Fk
         FiKA==
X-Forwarded-Encrypted: i=1; AL+hErEHWFQZjamNXwyFJY2k/u5qD0xLtEsPX8x6rR4o5ccMuUo8NX1xqBZj2OT4chl8ZymclobkKEJh0xyRBlc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8f7R9JKVMo5pKznYZYxUbN76T8N27iz4mhx5yqI76nU+huv6w1
	dwF62ZNzJp4MWfVVU9v8jVinWhecGD+HGyarTVC282j2Bm1yI+ufpiRXkyE8yY/WPoA=
X-Gm-Gg: AZFdTZcL2aPk/cQl4sR+wJITEgAxdkE2lnBHEJ3+PudmrVbqUCIq5JYsl46SaVCklEN
	J0P6rc8p6Ad/SHOF2p+eDfu6mTmWcjJZijWU9O3pPODYUyZIY+BkwwOYD4PoWcrgPHDDbKmiQnf
	N3lFnPNJdHzNEIzyD8GI2URZw9T63AVDWgadZDomm2bzsGd/MEFOoEyO0/ral1qZzKzoSLFftNR
	zB4KxqAl7UYkek8FkxWJPLuVrRYTDvT/p2cP5Wf3pBWLxiAlFh8IEh81Dz1k3EUYYqtfyga18nb
	1Rs/KPciD1gkC2v4VMKFS/ZEf1clKNtEW/dw+LF34Ujv5puUB764WaTdsBulZvavlNWp30ybXlZ
	det9R/F910uf5CxkpEuo7rZB0cRIfNCdvfgastswiFVVJCispcpbwbiyxZnmmi6TBLeT5++E6+C
	lAA1Oq9FJk25YxiTi8JZQX9Id4yCXkcVASKqv/kchzelZG+uaHX9mzPNIodzMxKwZ4kUP7HS1YX
	M9ZML3xIC1Miq8TaeTws+tWG/kX5maWM6xBP/qhGGWxGjdAuqHGSJcDyW3dUGtBIZENT0X9uoG9
	THrKsPkpNQDGAmYRPzVcgXI8InATmEmgGQRqJOTsDiYD6NplgW7Za06S+EfTngidbOxZE5G9/i+
	XlAmLwTN1pO0J8TtYX5h8lV5hzUyFfKQXqS4DnckOKlhaZH0HjQeXkTMLN2vcQRJJuxQmzXM=
X-Received: by 2002:a05:690c:a209:20b0:8ab:4c8f:2844 with SMTP id 00721157ae682-8b75ead046emr3995167b3.39.1796951204809;
        Thu, 10 Dec 2026 17:06:44 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:44 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	"Darrick J . Wong" <djwong@kernel.org>
Subject: [PATCH v6 00/11] hfsplus/hfs: convert regular file I/O to iomap
Date: Thu, 10 Dec 2026 17:06:22 -0800
Message-ID: <20261211010633.502503-1-slava@dubeyko.com>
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

Switch the HFS+ and HFS regular file data path from buffer heads and
blockdev_direct_IO() to iomap.

Patches 1-2 add generic iomap helpers. iomap_dio_end_io() is an
->end_io handler that extends i_size after a direct write.
iomap_dio_fallback_buffered_write() writes the part of a direct write
that iomap_dio_rw() could not perform directly through the page cache,
after waiting for in-flight direct I/O.

Patches 3-6 convert HFS+. The file operations are moved to file.c,
the extent lookup/allocation logic is split out of hfsplus_get_block()
into hfsplus_map_extent(), and hfsplus_map_extent() returns -EIO
instead of mapping allocation block 0 when no extent covers the
requested block. Patch 6 converts the regular file I/O to iomap. The
B-tree files keep the buffer_head-based address space operations.

Patches 7-11 convert HFS in the same way. Patch 7 makes
hfs_file_fsync() commit the MDB directly instead of flushing
mdb_work: the completion of an asynchronous O_DSYNC direct write runs
on the WQ_MEM_RECLAIM s_dio_done_wq and calls fsync, which must not
flush a !WQ_MEM_RECLAIM work (generic/113 triggers the warning after
the iomap conversion). The differences from HFS+:
- The HFS allocation block size is a multiple of 512 bytes, but not
  necessarily a power of two (for example, mkfs.hfs uses 131584 bytes
  for an 8GB volume). So, the file offset is converted into the
  allocation block number by division, and the physical offset is
  calculated from fs_start and fs_div.
- The allocation block numbers are 16-bit.
- The B-tree files are S_IFREG too. They keep the buffer_head-based
  hfs_btree_aops, and hfs_file_truncate() distinguishes them by CNID.
- HFS has no symlinks, so no separate symlink aops are needed.
- HFS doesn't support holes, so extending writes and truncates
  zero-fill the gap up to the new end-of-file.

Testing (KASAN and lockdep enabled):
- HFS+, xfstests -g auto: 8 failures out of 799 (generic/193, 285,
  294, 405, 563, 631, 634, 740) vs 14 without the series. These 8 fail
  without the series too, and generic/091, 263, 363, 617, 760 and 803
  pass now.
- HFS, xfstests -g quick (with "hfs: fix next unused CNID correction
  after catalog record delete" applied for testing): 4 failures out
  of 650 (generic/452, 563, 634, 740) vs 12 without the series; these
  4 fail without the series too.
- HFS smoke tests on volumes with 512-byte and 4K logical blocks:
  buffered and O_DIRECT writes, writes beyond EOF (zero-fill),
  truncate up/down, fragmented files, O_DIRECT overwrite, mmap writes,
  SEEK_HOLE, rollback of a failed truncate up, data check after
  remount, fsck.hfs.
- No KASAN, lockdep or WARNING reports.

Viacheslav Dubeyko (11):
  iomap: add iomap_dio_end_io() helper
  iomap: add iomap_dio_fallback_buffered_write() helper
  hfsplus: move file related operations to file.c
  hfsplus: rework hfsplus_get_block() logic
  hfsplus: return -EIO from hfsplus_map_extent() if no extent covers the
    block
  hfsplus: convert regular file I/O to iomap
  hfs: don't flush mdb_work from hfs_file_fsync()
  hfs: move file related operations to file.c
  hfs: rework hfs_get_block() logic
  hfs: return -EIO from hfs_map_extent() if no extent covers the block
  hfs: convert regular file I/O to iomap

 fs/hfs/Kconfig          |   2 +-
 fs/hfs/Makefile         |   2 +-
 fs/hfs/btree.c          |   2 +-
 fs/hfs/extent.c         | 158 +++++++++++++++-------
 fs/hfs/file.c           | 240 +++++++++++++++++++++++++++++++++
 fs/hfs/hfs_fs.h         |  28 +++-
 fs/hfs/inode.c          | 161 ++++++++--------------
 fs/hfs/iomap.c          | 265 ++++++++++++++++++++++++++++++++++++
 fs/hfs/iomap.h          |  17 +++
 fs/hfsplus/Kconfig      |   2 +-
 fs/hfsplus/Makefile     |   5 +-
 fs/hfsplus/extents.c    | 180 +++++++++++++++++--------
 fs/hfsplus/file.c       | 288 ++++++++++++++++++++++++++++++++++++++++
 fs/hfsplus/hfsplus_fs.h |  27 +++-
 fs/hfsplus/inode.c      | 274 +++++++++++---------------------------
 fs/hfsplus/iomap.c      | 254 +++++++++++++++++++++++++++++++++++
 fs/hfsplus/iomap.h      |  17 +++
 fs/iomap/direct-io.c    |  96 ++++++++++++++
 include/linux/iomap.h   |   5 +
 19 files changed, 1615 insertions(+), 408 deletions(-)
 create mode 100644 fs/hfs/file.c
 create mode 100644 fs/hfs/iomap.c
 create mode 100644 fs/hfs/iomap.h
 create mode 100644 fs/hfsplus/file.c
 create mode 100644 fs/hfsplus/iomap.c
 create mode 100644 fs/hfsplus/iomap.h


base-commit: a3d51b7e9f42337f0a6e6df61e4961e0ebd5868d
-- 
2.53.0

