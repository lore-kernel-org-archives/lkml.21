Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078976;
	b=Noi7bJhVwrqZoOhUYlmt4sRz1YXacLxEBptUqSB+xAlV/Mlbcgz+hR7uc7KVnAkGZ++9
	 5CUnIjSx5Lkaxsmnirs4IPTYjUrjQAfZAgFIVrqiYJfs4/34eIslsMb6M4uGBJCDjhSx0
	 OAVq0v8qgDqSTESBHn8GCZyHSnZVYQC+vP+uCLbE3Rc8cwhCasQ5m9jirRzagu3lXUoMA
	 arE9/lK3RIHyvGrPR2VafyNz81sEv989E0Puyo1WhE0ksk3MQ26EtnvdrCaUc+yJb+h66
	 Yf4NkdjXk0HGKVQ9qoS4KTcx56YWWg8WPCgohPY80IC95x95pDxYbeYm2WbiIWoRI5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xDqVgLE0AOe4OaKeOl/1XH18kE6r0wrJsdhWOd1zkWM=;
	b=ZIDsj+25mNaSnrYEdbOlHPg70TQnbSmSz2kG2aFvX2c/9UN1LhL/bf1j5l9I+zV6qJDJ
	 zTqmMKHMbKvGifXUbuhUu1KhtGWadyOPKRPQuUkPLtc88ZxE34hD9/y6yBb9MnEMlCFNh
	 HClnK714j6bmlsXTWX4opTjd+doL/R0aw2y0LR+6JpD1W43rAm3tzt+o2gtAxZ25wc8Qp
	 4Kiy3y8Zg31LgU85NqbvqgHpNx4NmpBYZSeujoLlHGoJWkIDo4bhbFdgTmTOxgswQCD0F
	 nFrhcyTnIt+VZZ6BdX1zS4rJ3z6Dk1RS76IodcXyPK58mw8VGEdAl2lA6wbS6oqQlig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTIZPgAC;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D80606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D80606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTIZPgAC
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1249402a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078975; x=1798683775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xDqVgLE0AOe4OaKeOl/1XH18kE6r0wrJsdhWOd1zkWM=;
        b=eTIZPgACWm8OJPIt4gSvMKgtDgdf5A7fGTMMFDdz8UDBKhilZXkBVzHLKozJy9G+hk
         ftRQTJxRnNAe0SUTE396KT3SgjsSj438KgTs3zjS+WEkn7VEj/FgFcRFL9RzhaLFwXwd
         RtWbN5UJ8YxXlJL2hWLNBHl+iJGpE4+x4tjJExEBzliMp6b0POIhz+qhRif/jGitlCg6
         W8Rv5XuwBwHT61N+54Fe+ZqpSI5ORq5NyG9jsZYFvI4guGz/vJVcIWQQsYyYcRyxX9Gu
         HNkXgnooiz4EDsZIdJRYN3Oz0kiRYHtAKNmq2nMDbJ3oXPoI5rKZ+CyUSe5OGCLhKOew
         Vh4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078975; x=1798683775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDqVgLE0AOe4OaKeOl/1XH18kE6r0wrJsdhWOd1zkWM=;
        b=gHQn4KaYWU6nokv4FM2GDR/00k46zl5L+uq5dstW03X+57jHa3T9yLlNmdHLA256uV
         FwxFK8c1ndwGH9mkeRdKIJAtdHj/orPukf+SIMFgHdd+KMhwDoZTdMWaXs4cBnVJWY5c
         Na3bLMbEbhBAH0aXgmVgaARnNCByHHpV1PHlqsAVGHtZOLCT1kijzFzq5/pK9Re2CjyN
         xO7JvlXQdpHGFTF/skUg3K12q8nr9mhzjFtBw9aIqe5fffLsWV8K3GSnqgEeqSFthF1J
         FtfSH4Sgfsr1m4eFsYGSpyoM7jjXuKJU9WABDNj54/b4KB//BjFTvDBjMRvsveieGk1K
         uKbQ==
X-Forwarded-Encrypted: i=1; AL+hErFE4gEaEnG2AU8gwvTJPtxLemDewgL+57koSYAoBmVwB5G2hyy6lgRAMAts8DuCW5ymSnXNd0trOjLsy7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqdqJVoluV1rfo/koo6IRIoh6/79Yn8B5DvPuujHPjDvqp5VBO
	o79gxjhT3y5Tbbklu7tRBo2QV5njZwRt9FQhylpSQOkSbKjJwmVvb/TQ
X-Gm-Gg: AZFdTZfW++MWq9E4c02F0YbibLH4qbS9N76INrwOn3B6M2O3wW6u5Ffx3LRPJjsXnJZ
	1yh63pE3My81Q0+VEpBswyMLWCZlKlCKBjfnQSMyBjsXxj3hVWi0e+Rfkav4DoLBhurKpHXd137
	Mq5n2T2jTdwAt/uxLlNQyJw1pbdcaQ35Si/s0/8QrVJmyDcxXUllYJxgYrBS70ndoLN0lFDjh0w
	oFAk8JXRN0KP66agDh8OJkyqQdIN9Wl7b7SLm0sQCCdu1RHD4xateaPLJeLg/sr4G8WU7UDwVMM
	QewjU0jhtkqmWw7+1LelXUOuZY4eBSez+l6yHEj0+vYxNa64zfbWdcvQhpxTgMEabObsu/VS0L9
	8iS3/3vQKkabUm9r24dDhzI+wNIr2FHErFVvPBtdgBi/uBqYLHZGgfnAPsdhj0rleX8pned0b1+
	YuOwU8b+llHVk7eK++d9Sw2D3bbfTR8REW2AnROfVpQTNzkXZRcQNV7GiEkWZVD+XbHZxyw3pFo
	HuNsXpZj3Rv+p7VcToB0zA31wXigkqTJdBA8UMSO6LPGSQFdVr/QMRQLsnsLwTJeXmCRKq46mcI
	CqK7qG2PLO9NpAovjeoLb2mb1OpfhPC12UMLyRRifDOjfLnKtoF4peRYJ5lsCCpxn3L8D0rz79N
	/mQa2OwmGK2t5Rcucpd1tW0+bIXR4Kw==
X-Received: by 2002:a17:90a:da8f:b0:3bb:7cb7:a754 with SMTP id 98e67ed59e1d1-3bbbb454e4bmr6073845a91.33.1798078975357;
        Wed, 23 Dec 2026 18:22:55 -0800 (PST)
Received: from localhost.localdomain ([14.22.11.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm24954315a91.15.2026.12.23.18.22.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:22:55 -0800 (PST)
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
Subject: [PATCH 0/4] fs/ntfs3: protect system files and fix MFT locking
Date: Thu, 24 Dec 2026 10:22:38 +0800
Message-ID: <cover.1798077277.git.zyhengzhang@tencent.com>
X-Mailer: git-send-email 2.43.7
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

This series addresses two related issues in the handling of NTFS system
files and MFT record allocation, followed by a reservation-zone
improvement and a dead-code cleanup:

- On a default mount (without sys_immutable), userspace can modify base
  NTFS system files through ordinary file operations, fileattr changes,
  and O_CREAT alternate data stream lookups.  In particular, mutations
  to /$MFT can enter internal MFT allocation paths without holding the
  locks expected by ntfs_look_free_mft().
- During MFT expansion, nested ntfs_look_free_mft(..., mft=true, ...)
  calls can recursively acquire sbi->mft.ni->file.run_lock when the MFT
  reservation zone is exhausted.

Note on scope: this series addresses recursive acquisition of the MFT
run_lock (sbi->mft.ni->file.run_lock).  The separate MFT bitmap lock
(sbi->mft.bitmap.rw_lock) recursion during $MFT::$BITMAP expansion is
addressed by Sasha Levin's pending patch [3].

Series overview:
- Patch 1 makes non-directory base NTFS system files immutable, blocks
  fileattr changes on them, and rejects LOOKUP_CREATE ADS creation on
  immutable base inodes.
- Patch 2 prevents recursive acquisition of the MFT run_lock in nested
  ntfs_look_free_mft() calls.
- Patch 3 attempts to replenish a depleted MFT reservation zone with
  contiguous free records to reduce allocation failures during
  subsequent MFT extensions.
- Patch 4 removes the now-unreachable reserved_bitmap fallback and its
  unused fields, and updates the stale recursive comment above
  ntfs_extend_mft().

Patches 1 and 2 are intended for stable kernels (Patch 2 depends on the
protection introduced by Patch 1).  Patches 3 and 4 are not intended for
stable backporting.

Relation to pending patches on ntfs3@lists.linux.dev:
- [1] Sasha Levin, "[PATCH 1/2] fs/ntfs3: do not create streams on
  system files"
  https://lore.kernel.org/ntfs3/20261220212349.1731228-1-sashal@kernel.org/
  and [2] "[PATCH 2/2] fs/ntfs3: keep named streams on $MFT out of the
  $MFT::$DATA path"
  https://lore.kernel.org/ntfs3/20261220212349.1731228-2-sashal@kernel.org/:
  [1]'s ntfs_is_meta_file() check covers metadata records identified by
  ntfs_is_meta_file(), including metadata files outside the first 16 MFT
  records.  The IS_IMMUTABLE() check in Patch 1 also covers immutable
  regular files (via chattr +i or sys_immutable).  Both patches modify
  the same location in ntfs_init_ads_node() and require a small conflict
  resolution.
- [3] Sasha Levin, "[PATCH] fs/ntfs3: do not retake the MFT bitmap lock
  while extending $MFT"
  https://lore.kernel.org/ntfs3/20261216155352.896326-1-sashal@kernel.org/:
  [3] fixes recursive acquisition of the MFT bitmap lock and explicitly
  leaves the nested run_lock recursion unresolved.  Patch 2 addresses
  the latter.  Patches 2 and 4 overlap with [3] in ntfs_look_free_mft()
  and struct ntfs_sb_info and require conflict resolution when applied
  together.  I am happy to rebase this series on top of Sasha's patches
  if that is the preferred merge order.
- [4] Hungyu Lin, "[PATCH v2] fs/ntfs3: accept unchanged read-only
  fileattr flags"
  https://lore.kernel.org/ntfs3/20261204082133.58562-1-dennylin0707@gmail.com/:
  Patch 1 applies cleanly in either order with [4].
- [5] Piyus Kedia, "[PATCH] fs/ntfs3: do not free the base inode's
  attribute list with a stream"
  https://lore.kernel.org/all/20261207170045.2895105-1-piyus@iiitd.ac.in/:
  relevant to failed ADS lookups and applies independently of this
  series.

Base tree and applicability:
- Based on Paragon linux-ntfs3 master/devel (6ad211033e3e), which
  includes 3435277b32fa ("fs/ntfs3: check wnd_set_used() in
  ntfs_look_free_mft()").
- All 4 patches apply cleanly to linux-next (742bc5bf1c12).
- Patches 1-3 apply cleanly to torvalds/linux master (204d9a62039b).

Testing:
- Built fs/ntfs3/ with W=1 after each patch on x86_64 with
  CONFIG_PROVE_LOCKING=y, POSIX ACL and LZX/XPRESS support.  Also built
  the final series as a module with CONFIG_NTFS3_64BIT_CLUSTER=y (W=1):
  no build warnings.
- scripts/checkpatch.pl --strict reported no errors, warnings or checks.
- Tested default, sys_immutable, and nocase mounts under QEMU with
  CONFIG_PROVE_LOCKING=y (ADS was enabled in all configurations tested).
  Verified that opening base metadata files for writing, changing their
  file attributes, and creating alternate data streams were rejected
  with -EPERM.  Additional tests on $MFT covered truncate, chmod, chown,
  xattr, link, rename, and unlink.
- On a default mount, verified normal directory (root and $Extend) and
  regular file operations, including ADS access on immutable regular
  files.
- Created 55,000 files on a fragmented 4K-cluster volume using eight
  workers with periodic low-record unlinks, then unmounted and remounted
  the volume and created another 10,000 files.  No operation failures or
  lockdep warnings were observed.

Ziheng Zhang (4):
  fs/ntfs3: make base system files immutable
  fs/ntfs3: avoid recursive MFT run_lock acquisition
  fs/ntfs3: replenish depleted MFT reservation zones
  fs/ntfs3: remove unreachable reserved_bitmap MFT fallback

 Documentation/filesystems/ntfs3.rst |   4 +-
 fs/ntfs3/file.c                     |   4 +
 fs/ntfs3/fsntfs.c                   | 191 ++++++++++++----------------
 fs/ntfs3/inode.c                    |  11 ++
 fs/ntfs3/ntfs_fs.h                  |   8 --
 5 files changed, 100 insertions(+), 118 deletions(-)


base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
-- 
2.43.7
