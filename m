Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932452;
	b=p8LH/Yo6tc2kbwtomcIsd5IV7nSGSYdMkp8ciMSzmu40XVtnB0jkr+OQLkQWU6yW/Z4v
	 fsvOtmcr3+OPdVNQMIG3oBM8equ1Zh0+Da2lxSAjHRTKaI1TFqLLOrcrcWJTO0UlMkJoH
	 SZfL7MwY2GwGeirlicuwVc+aHHR0Dl2HYeilp7WMk2P+O6N5ak3VoNuDD40EOudJEEeXm
	 GR9Q2KF8AWPmPTMZzjObmRX4Mcx4TokVgwpgRsK1RJQ2Q+GmmDeTlxUhFmschzwLyH/+Z
	 IkZv9ZNBiHvErzqQ9+XBzJ4g7dgfr40gc7ZTm/X6ov+Ze7HqUyoicHbWZsLkiGybPnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932452;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NYjN4HjYaXo8A9zWrc2zThjEcWuaKbIYxjB+d3OqHhA=;
	b=uNXMJvNNU93/+V6ZcvzXXq1L8NL4NVFdNFU00+jn4Z0546L1x/X4lo8zWZVa+JMUzIOm
	 xO+doQVZ1UW93zPOmtALBIo0u3VqV+dZVtvS9G0JVjh9osakluBU3w7A9E+5Y/0+V4zWK
	 xVdCSQs5Rt/VnemJ8Ogaxy3NhLEu+A8UHKbJ0WHhDZ+3u2HG3P972yLIwKDZ+PBK9kLjE
	 tYSjIHUS5pAOyfhX+NZfH5xBTtDLUloFbwiRYgNViDMl1Gjc1sVK4ZlytO+Z+isS5N3xM
	 JPVLJVNBgfs2rieq3mqsEWlwrYw4veB6If25wyUFlsWVxNhOBRcKYtoXnc/GYuWnnSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FG/VOK5Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E23606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG/VOK5Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C555F1F000C1
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795932451;
	bh=NYjN4HjYaXo8A9zWrc2zThjEcWuaKbIYxjB+d3OqHhA=;
	h=From:Date:Subject:To:Cc;
	b=FG/VOK5Y39oYNB6Up9wlMnscK6cn8pWxZCi/m6O5d6howMXRNp3BpCyYCd4TblngU
	 OASrFcmmihyU0Q79dZcL47glfv77XBplh+S9um0Ebkh06xv91nBkDthBZPCZuOwb/h
	 uDFEdZ5wwLrjxF99SwUBW8xsI2Lx+NVMZp1YCamyJo1W9XH3jFk+apfRX20qWj0kuJ
	 ai2yEkfrvR2Yi6KDFvJRb13rftKlQnCJDJp5ieIAQ8q25u1jZNvPwBEqmrOaNcQsXO
	 KqHXC8ggK2QVZPn7E0qiBZddj9R8AgucKdq/MGG21JhU3L0g6CcLCXHIkDVQi4T+W2
	 gSzN1jeYyuxEA==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so1663228566b.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:07:31 -0800 (PST)
X-Gm-Message-State: APuU4Z94QcUBw+QIiKT8iWrrV1xj3ZynbPH5hXxfV6DoXeT3e7EH8zSQ
	X4903FCRkZIz1aH85gsDwKH1leUs8BmRnz8higNsqMaHsLBNQBiliJ/Vo+pdI8y8mc29xsp4Ulc
	aPcxYuXrJD5ki8RSfZ51Oda328SJ36+Y=
X-Received: by 2002:a17:907:1396:b0:c48:a838:c16d with SMTP id
 a640c23a62f3a-c513ab4925bmr1622567866b.30.1795932450461; Sat, 28 Nov 2026
 22:07:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 15:07:18 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_fqxJ80-cfmdi5J0aGWnu0WichbRzGS2LM-1xxT+oqsQ@mail.gmail.com>
X-Gm-Features: Aa3M54oL6vxPkroD9HKORobflJYxeC-OwJPo8PUhQKEBM78kREmw9JubxUJeEEo
Message-ID: <CAKYAXd_fqxJ80-cfmdi5J0aGWnu0WichbRzGS2LM-1xxT+oqsQ@mail.gmail.com>
Subject: [GIT PULL] ntfs fixes for 7.4-rc5
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	"open list:NTFS FILESYSTEM" <ntfs@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

This is ntfs fixes pull request for v7.4-rc5. I add the description of
this pull request below. Please pull the following ntfs fixes.

Thanks!

The following changes since commit 23c62304dde29abe92013d85910d03a77dada35d:

  Merge tag 'for-linus-7.4a-rc3-tag' of
git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip (2026-11-14
10:59:13 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git
tags/ntfs-for-7.4-rc5

for you to fetch changes up to ea04295b4f1f4c40b955e85f432ddde72f659ee3:

  ntfs: convert a named $DATA stream safely when making room in a
record (2026-11-21 21:05:20 +0900)

----------------------------------------------------------------
- Convert the correct named $DATA stream when making room in a full
  MFT record. Check for an exact name match, skip cached sibling
  streams, and avoid waiting on folio locks under the MFT record
  lock to prevent resize deadlocks.

- Wait uninterruptibly for metadata reads to prevent fatal signals
  from leaving metadata updates incomplete or causing spurious
  mount failures and read-only remounts.

- Flush sibling attribute mappings during stream fsync to make data
  moved out of an MFT record during resize durable. Skip self-parent
  FILE_NAME entries to avoid recursively locking the root directory's
  MFT record.

- Limit mount-time $MFTMirr comparisons to system records 0 through
  15. This avoids false corruption reports and read-only mounts when
  Windows 10 leaves later mirror records stale on volumes with large
  clusters.

----------------------------------------------------------------
Baolin Liu (1):
      ntfs: limit MFT mirror comparisons to system records

Namjae Jeon (1):
      ntfs: flush sibling attribute mappings during stream fsync

Wahid Khan (1):
      ntfs: convert a named $DATA stream safely when making room in a record

Yue Yang (1):
      ntfs: don't let a fatal signal interrupt metadata reads

 fs/ntfs/aops.c     |  60 +++++++++++++++++++++++++++++
 fs/ntfs/attrib.c   | 111 ++++++++++++++++++++++++++++++++++++++++++++++++-----
 fs/ntfs/bdev-io.c  |   2 +-
 fs/ntfs/bitmap.c   |   7 ++--
 fs/ntfs/dir.c      |   4 +-
 fs/ntfs/file.c     |  11 ++----
 fs/ntfs/inode.c    |  40 +++++++++++++++++--
 fs/ntfs/inode.h    |   2 +
 fs/ntfs/lcnalloc.c |   2 +-
 fs/ntfs/logfile.c  |   4 +-
 fs/ntfs/mft.c      |  20 +++++-----
 fs/ntfs/ntfs.h     |   4 ++
 fs/ntfs/super.c    |  23 +++++++----
 13 files changed, 242 insertions(+), 48 deletions(-)
