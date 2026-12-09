Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.81.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860281;
	b=ZvhrzmJaSnPeSkI4bF8/UNuca1k/Bt6yiziYWY5xXYvjHzQUP5fchWScId1XWF8wXQkj
	 e87+fFxNt2hOxl6iAswIAbXis59DSzxmp/7rKnjSmvK+M6TsbzAUYXLlbiKfYnNSRHxl6
	 0BVZO0qjdXUL1QFdqqyfd1IRtF69BxcOt7rFWYuBPfot0GRuwzFNczvW6AQyO+bTudp63
	 0ZOfK+bnwshA63hi1FLiBxNnqOeoFNZZ4zGbpnTg59skpfbghGuZb+m8BrfdljLZockNb
	 XgPm0UQyUs0+M+nohVilfaT4Fn2Kj+bcEfqA70azbqHCKteyq5mdT/3iSolbzFaKQTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860281;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=eGYYUFf5UZaPTmr/xxSQDHc2ogLPzGOqfi+hGJgYQ2c=;
	b=n7cgoTTUrk67PJ46prOG8UXT0uJDB9PWpUPWl9vwpw3g0pEEXFVoi+Sjfqj0sQCq37nj
	 aegfAdT3yYVCAJPhnfdCCH4Sx3S8I6S8qeSgQf8WGXpZoZShCfjlWsNSsSdVKJfgAPkC2
	 zQmBRKgYJyGKCJMeKy85v3VGXvS7kpE8MuM0OBPDGrtK+PdVsOJKOe4zSzpLz+ms/BuVK
	 siior/ISmdf6F9tI37NLQ90i2LDQkLmPUk8sggj3wGkMMbEz0FEApQaHWP9/btdQgZrOn
	 o5vQJu/4gbi21bblybHIDNnSw75W4YqFECzqkwWeoNg+aoOi5V2GimM1/0zz9X0uJLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b="v/C1f72o";
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=e1yMPnyZ;
	arc=none smtp.remote-ip=92.204.81.216
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [92.204.81.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27FB606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C27FB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=v/C1f72o;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=e1yMPnyZ
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRR8xFYNl; Wed, 09 Dec 2026 23:51:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860264;
	bh=eGYYUFf5UZaPTmr/xxSQDHc2ogLPzGOqfi+hGJgYQ2c=;
	h=From:To:Cc:Subject:Date;
	b=v/C1f72o8zpWRSYc2gad5zoBZWnHSpucY9zmFU61dPLHYCfbOC+titUV++GRl/zO5
	 FHsQEmyxGvKujUz/WpU+KP7WueM0deOiHlikEWvzPxMxJVrnMgX0RdK8ROOkTniNM1
	 HaigAVSDpmWIn0gyrqSarsDCaV7Kv4Sv8NFM+BMZGmcp4IeeksqHHK4lYrpXYof9DQ
	 cQ+1WLZnq94bcAX+vwmQ2rm2+U2Iawolx123w/6gL33/tK9U4UbCBs22u1PK/gM9hy
	 YmP3uZlXE//dld1Lmkf16UGXvNzUTU8z6h322EG7jzmJ2WBSXR19DE4ZW6MrfbsnfL
	 4e/YlVhRR5d8w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860264;
	bh=eGYYUFf5UZaPTmr/xxSQDHc2ogLPzGOqfi+hGJgYQ2c=;
	h=From:To:Cc:Subject:Date;
	b=e1yMPnyZO1UzGpecfq+tTHrQdbpIeJgy749k4SkqTV5yClO+zpLlZILWa8w/iQ8g7
	 J3EdURvUPtNLJ4guoMW2jKgajhViMT1Eqq4H84PqxtdaXR7tcCqdYcWoUArLc+MFJ7
	 GOfKMK59huJ8Jqwf2jhngOBOFawKncPtjAjGOtArxoo0M/f6dp9hnGLtU8tY3eZnwZ
	 8oHSzMa29Ls2OaEMYyz1AdnoDRoMJF3UED1BlQ/n+fzYKNY+6PvQGBXSMaDK+MwyKK
	 nOooCppGlUQQCLVao52uig5CgF8ql5QIzG3zAqfs3xQqQDDxcv2XxKNcnMK1Gt9ZFt
	 b1rwosv5QTUqg==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e967
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17
 a=1KwyjEPoHUs1rspk:21 a=c92rfblmAAAA:8 a=FXvPX3liAAAA:8
 a=f0mgfVUe52eVul3gcOYA:9 a=GvGzcOZaWPEFPQC_NcjD:22 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: 42491d23b93e7b0298b0f893b05df5b9:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 00/23] Squashfs: fix a lot of AI issues and AI style issues
Date: Wed,  9 Dec 2026 23:50:26 +0000
Message-ID: <20261209235049.821595-1-phillip@squashfs.org.uk>
X-Mailer: git-send-email 2.47.3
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
X-CMAE-Envelope: MS4xfEpXTU+8E6iN/FtnY5Yz3JyRPZCocaSOAAbUxa3iDVOj42/+8wPFrLfDn+XUavvDN64XIn6yl5GXWI7RVwt2fLLX07dF8FmFW1zxkkZtbgbvqCPVlBGW
 iawOfJ9xQtIz62260o9sJu9b/MWzPWzSIq85h/sFUczGhqcl3rYaVc1cK5ADayJgr54Z8Gq+mHs+ccR6WRNbY2XsARtYH6AqvcNG8EkoBxEBX4HL9D5jG0Gp
 Ulcy9eVtw6mSJLS5hJxSZi97hviqLA5UqlaUGIU62JYUt+lDbWm9yEa8J1MK6oKf

This is the v5 patch-set taking into account AI driven feedback
(Sashiko and Claude Fable) from the previous v3 and v4 patch-sets.

The AI driven changes to this patch-set are as follows:

1. Sashiko on the v4 patch-set.

v4 issues:

https://sashiko.dev/#/patchset/20261125014737.347231-1-phillip%40squashfs.org.uk

1.1 Complaints about lack of Fixes: tags

Andrew Morton asked me to remove the Fixes: tags from all patches that
were not destined for stable.  Hence I removed them all from the
intermediary v4 patch-set as none were destined for stable.  This
patch-set has added a Fixes: tag for patch [01/23] which is intended
for stable.

1.2 SQUASHFS_INVALID_BLK being used as a no-xattrs sentinel.

The code has been updated to use an inode flag.

1.3 Incomplete sanity checking against squashfs_i(inode)->xattr_size

This has been rejected for the reasons that the Claude Fable AI later
raised.  There is no guarantee that Squashfs filesystems generated using
third-party implementations are 100% correct here, and more explict
checking may break these.

2. Claude Fable on the v3 patch-set

2.1 Tightening of fragment index table sanity check to not allow padding

Due to the previously mentioned reasons that filesystems generated using
third-party implementations may not be 100% correct, the tightening of
the sanity check has been removed.

2.2  Rejection of full size compressed blocks

If a block compresses to be equal to the uncompressed size there isn't
any data saving using the compressed data.  But again filesystems
generated using third-party implementations may not be 100% correct,
and so this sanity check has been removed.

2.3 Removal of checking every index entry with its neighbour if a cache
    is used

Extra commit message comments added to patches [19/23] - [21/23]
describing why this is now unnecessary. This is:

When a 4 page cache is used, the index table is not fully scanned for
correctness. This is because there are now sanity checks within the
code which do the same thing, and the fact that memory is limited to a
maximum of four pages make it unnecessary.  Previously, the scan of the
index table was part of the mount time checks to ensure malicious
alteration of the table entry count within the super-block couldn't on
its own force the code to make a large memory allocation, because the
entire index on disk also had to match the table entry count, which is
much more difficult to achieve.

2.4 Move regression fix patch

Regression fix patch [22/23] has been moved to [01/23], and it is now
independent of the other patches.

2.5 [01/23] squashfs_compressed_size() isn't a pure conversion of
    SQUASHFS_COMPRESSED_SIZE()

The conversion of the SQUASHFS_COMPRESSED_SIZE macro also removes some
obsolete code which was used only by Squashfs v1.x filesystems.

A commit message comment has been added.

2.6 [10/23]'s reproducer says fragment_table_start is at offset 72

Reproducer comment fixed.

2.7 [20/23] has "Read fragment indexes into memory" in the xattr code.

Comment fixed.

2.8 Patches [19/23], [20/23], [21/23] Introduce variables of the same
    name holding different values

Variables renamed to avoid confusion, for example
msblk->lookup_table_start renamed to msblk->lookup_blocks_start.

3. Additional changes

3.1 Patch [15/23]

Add commit comment that the reproducer needs a 64-bit architecture using
4K pages to create the exploit.

3.2 Patch [16/23]

Rewrite reproducer so that it doesn't rely on the removed sanity check
to produce the exploit.

3.3 Patches [19/23], [20/23], [21/23]

New functions renamed to avoid confusion, for example
squashfs_inode_lookup_start() renamed to squashfs_get_lookup_block().

4. Patch-set description

This large patch-set is inspired by the recent spate of AI generated
code reports.  Four of the patches directly fix AI reported issues, and
the rest have been found manually by a read-through and testing of the
code.

In all cases (except patches 2 - 9, 19 - 21) the patches deal with
over-sights relating to variable overflow, arithmetic overflow, variable
signedness or just lack of sanity checking of data read from disk.
These can cause the code to fail, and which could be used as a potential
exploit.  

Patches 19, 20, and 21 fix potential excessive memory use exploits.  The
code in question was written in the early days when Squashfs filesystems
were small, but with very large filesystems it could try to allocate
memory in excess of 4 MiB, and up to 64 MiB.   

The patches can be broken down as follows:

Patch 1 is a fix for a regression introduced in folio conversion.  It
is independent of the other patches, and it is targetted for stable.

Patches 2 - 6 are preparatory patches.  They convert old fashioned
#define macros into inline functions.  These being typed make widths and
signedness explicit, and allow additional checking to be added in later
patches.

Patch 8 fixes an incorrect offset value in TRACE statements in
squashfs_read_inode().  This was new to the v2 patch-set.

Patch 9 was new to the v3 patch-set.  The patch is an attempt to stop
Sashiko from getting stuck in logical contradictions when some
sanity checks are introduced later.

Patches 10 - 18 fix various issues relating to variable overflow,
arithmetic overflow and add additional sanity checking to prevent these
issues from occurring.

Patches 19 - 21 remove the excessive allocation of memory by introducing
caches, which limit the maximum usage to 4 pages.

Patch 22 was new to the v2 patch-set.  It deals with some issues Sashiko
reported in the original patch-set.

Patch 23 was also new to the v2 patch-set.  It adds an additional belts
and braces sanity check.

Patches 10 - 22 have reproducers which show how the existing code faults
can be exploited, in some cases which can allow a Squashfs filesystem
to be tampered with to make files readable by unprivileged users.

 fs/squashfs/block.c            |  20 ++-
 fs/squashfs/cache.c            |   8 +-
 fs/squashfs/dir.c              | 118 ++++++++++----
 fs/squashfs/export.c           | 146 +++++++++++------
 fs/squashfs/file.c             | 101 +++++++-----
 fs/squashfs/fragment.c         | 108 ++++++++++---
 fs/squashfs/id.c               |   9 +-
 fs/squashfs/inode.c            |  86 ++++++----
 fs/squashfs/namei.c            | 146 ++++++++++++-----
 fs/squashfs/squashfs.h         |   9 +-
 fs/squashfs/squashfs_fs.h      | 104 +-----------
 fs/squashfs/squashfs_fs_i.h    |   4 +-
 fs/squashfs/squashfs_fs_sb.h   |  25 ++-
 fs/squashfs/squashfs_helpers.h | 358 +++++++++++++++++++++++++++++++++++++++++
 fs/squashfs/super.c            |  96 +++++++----
 fs/squashfs/xattr.c            |  49 ++++--
 fs/squashfs/xattr.h            |  21 ++-
 fs/squashfs/xattr_id.c         | 173 ++++++++++++++------
 18 files changed, 1151 insertions(+), 430 deletions(-)

BTW checkpatch.pl complains about the '#' lines in the BASH script
reproducers. Let me know if that will cause problems.

Phillip
---
Squashfs maintainer and author
