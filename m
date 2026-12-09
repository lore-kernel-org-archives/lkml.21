Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860291;
	b=IkQhiE/lDcMPWhgwcxGzXLor2k5VjSoD0grvjyvEXirjqXxP6M00UawXUf9Tc8QIB7lc
	 4quy6IoRKEoVLKkeMI8z3nwYeZ0PBPPj6K4hUnyOURmJbuZe2eePv0IraKx9zri1/c50l
	 HRT0ttg/ZOdyubqvrQn9hlB7DN9xioyUysYZ+B5AxhymDsrH3D4+vkReRUlLwhmS22i6I
	 85AVIaugD0iJiE4Zje5YZZ76bbffwzxNcH/+yNdjyi2bt/SFebk91rTQZ8+E+Bueisp3y
	 uI7ISvLNGFRxvrC59BiA4+0vBWt3U4TeHpffoIcB7wFWNfnwIvTSfXCnCgUQhiMvJMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860291;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=X1NrYR8RrA/MRB9rmisn+6WOg8WaTqy3ek0PmvJ9mQc=;
	b=1S1rY6WeuIyFgzVaVrUCxdIV2ThljUzMbTVcQqfpx20+7fQh4VAgiCHFk86X1vIlM0tK
	 w2gpMxz5LRA3Spa2F0GDX1Z0dcZtl8PH/WdaLoMHMsw5b3s+QuOwKLOuo94dPAnufQadZ
	 Oc6ZXi9HnDkAdbmpZl2Vcnr/ZJELCTqIoQabRU9hnQ/MB3pIRSWljmWp6BktlTqjhsx09
	 4gRc4dlkGI3ShPLiiJFQS1mPAivJc5prpl3CK2F9OJDxhVDspCNKHAhe548eOUy7kNM0x
	 CTyR2QGeQodhj6uRj/Pz7Fg6C9k53Jt61e1khK8c6Mf/WgS9VZU2YMvKz9VUGM7/BkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=yim1uzIY;
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=GK+H2g76;
	arc=none smtp.remote-ip=188.121.53.88
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [188.121.53.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF42606A696
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF42606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=yim1uzIY;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=GK+H2g76
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRRSxFYP1; Wed, 09 Dec 2026 23:51:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860284;
	bh=X1NrYR8RrA/MRB9rmisn+6WOg8WaTqy3ek0PmvJ9mQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yim1uzIYE2YYAe7DVJAdI7MJS0OCPnhjWnmVzglCViDqBeeNszvB9amWskPmbDLqs
	 yCHYHlJSpfRXPc7iTPZFK+bYoFaQFJmSFt0mxpzp0CYuNAN8EoagWzdeW9LaqO8MPI
	 nesE8SEPvS+Xhu20/wbfa6zuk5DKVHlWwR0BG4Lz/PksNlcQWooICXOvxRZoXN/oCF
	 XIpu/dUpabSjbdirfS6uvD8OsFhINDkrQV22JW8R4Fyv5Nu2PCvnNuPleGRVU8ht7z
	 0B3uYjoz5acaeNJQlfFKRuNZ++a7bz4vCP82sVQ+j9j/7T5U2CDrVVHcunifa+2aIn
	 Ja9vfRpCwIScw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860284;
	bh=X1NrYR8RrA/MRB9rmisn+6WOg8WaTqy3ek0PmvJ9mQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GK+H2g76pQtEAoG1gi1FdKrqAXcwFmJlo4LXuf2tXuFPnC2z/U7x3RFz1B2fGfgaL
	 5UP5oWGzR0RDpe4HaWqSCxS9IU12WzHpPr9ZIfwscBPwUv6qtHjQRfWBYn7PihLfHe
	 kiEibeFS/W585w6fxgiBVi3JtNtm0YgXNG+vAg/hNNUhA4xc09StwbE4yN98ZtJLgz
	 UoZLfRLVyRHMWihMX6jVEVtLUx7xriTdtNEd19jUJf6DGTooEJXh4cOELMc+atMtcq
	 9ZpMdUL5s8MBa25GwR85LBYZObcUfw9zAMZRwiUkfKudgApriiZx5d0vjhBkyp1wAs
	 rEzhxVpoR3siQ==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e97c
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=yKgdCBhA7QK4Y9OD5tEA:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: d244bdb4408190898fe992a54817fb42:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 10/23] Squashfs: fix fragment bytes overflow on 32-bit architectures
Date: Wed,  9 Dec 2026 23:50:36 +0000
Message-ID: <20261209235049.821595-11-phillip@squashfs.org.uk>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209235049.821595-1-phillip@squashfs.org.uk>
References: <20261209235049.821595-1-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfBPcCnsv4BLkb8B+aGXU8FD3OIomxYTY1L+v49zVT37lJtJUBHJeEfNtctAZP31Hqgve2wErHAHhS6ww44Qg4y74ViN27HCV8R8DZBX/oRTv6MlbPG5Z
 va6NhL64zSgVDPwyv1JRdkh4mcmKLrFABpEpomkYpSrsSK1xc5zGjx0Tt1C10gR2r1mLCJ3ZXFdLEk346Ct9txvvFo1ZP/3Sn7vMMFmsCOucsrpDH5gkBjxr
 DtTJFPiE86l9wXZW/ZJ6zxZeCQhefmT771A8YVPVM9tuZxgfpft98Ikf7ixgBjY8

In helper function squashfs_fragment_bytes() the u32 fragments
variable is multiplied by sizeof(struct squashfs_fragment_enty).

On a 32-bit architecture the type of sizeof() is a 32-bit unsigned
integer, which means the computation will overflow for fragments
values above 268435455.

The knock-on effect is the size of the in memory fragment index
table will be incorrectly computed, and a much smaller than expected
index table will be allocated and read into memory.

Later when a fragment index beyond this is looked up in this table,
this will produce an out of bounds access.

The fix is to explicitly widen the fragments variable to a long long
in the squashfs_fragment_bytes() helper function.

Reproducer
=========

The following script when run on a 32-bit x86 kernel (which lacks
KASAN support) will produce an I/O error.  On a 32-bit ARM kernel
with KASAN enabled, the out of bounds access will also produce a
KASAN report.

[  193.817260] ==================================================================
[  193.818057] BUG: KASAN: slab-out-of-bounds in squashfs_frag_lookup+0x23c/0x264
[  193.820408] Read of size 8 at addr cc126708 by task stat/357
[  193.820720]
[  193.821675] CPU: 3 UID: 0 PID: 357 Comm: stat Not tainted 7.2.0-13187-g66498c75b4f8 #113 VOLUNTARY

=================================================================
#!/bin/bash

ARGS="-no-duplicates -no-sparse -no-hardlinks -quiet -no-progress"

finish() {
	popd 2>&1 > /dev/null
	rm -rf $DIR
	exit 1
}

# Create a Squashfs filesystem with 1026 files and 513 fragments.
# This will create a two entry Squashfs fragment index table.
#
DIR=$(mktemp -d)

pushd $DIR 2>&1 > /dev/null

# Create a Squashfs pseudo file which is fed to Mksquashfs
echo Create a Squashfs pseudo file which is fed to Mksquashfs

dd if=/dev/urandom of=urandom bs=1024 count=50 status=none
for i in $(seq 1 1026); do
	echo "$i l urandom" >> pseudo
done

# Create the Squashfs filesystem
echo Create the Squashfs filesystem

if ! mksquashfs - img.sqsh -pf pseudo -p "/ d 0777 0 0" $ARGS; then
	echo Failed to create Squashfs filesystem
	finish

fi

# The fragments field (fragment count) in the superblock is at offset
# 16 bytes.
#
# Over-write the fragments count with 268,435,457 little-endian.  On a
# 32-bit architecture, this when multiplied by 16 will overflow, giving
# the value 16.
#
# Ultimately this will cause the kernel code to create and read a single
# entry index table (where in fact the table has two entries).
#
# Then stating file 999 which has a fragment id in the second index,
# will cause an out of bounds access.

# Write 268,435,457 in little-endian format to file
/usr/bin/echo -en "\x01\x00\x00\x10" > file

# Over-write the fragments count in the superblock
echo Over-write the fragments count in the superblock

dd bs=1 seek=16 if=file of=img.sqsh count=4 conv=notrunc status=none

# Mount the filesystem to /mnt
echo Mount the filesystem to /mnt

if ! mount -t squashfs img.sqsh /mnt; then
	echo Mount of Squashfs filesystem failed
	finish
fi

# Stat file 999
echo Stat file 999

stat /mnt/999

popd 2>&1 > /dev/null

rm -rf $DIR
=================================================================

Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
---
 fs/squashfs/squashfs_helpers.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/squashfs/squashfs_helpers.h b/fs/squashfs/squashfs_helpers.h
index 4088e598400f..524d4a77686d 100644
--- a/fs/squashfs/squashfs_helpers.h
+++ b/fs/squashfs/squashfs_helpers.h
@@ -55,7 +55,7 @@ static inline s64 squashfs_mkinode(u32 start, u16 offset)
 /* fragment and fragment table defines */
 static inline s64 squashfs_fragment_bytes(u32 fragments)
 {
-	return fragments * sizeof(struct squashfs_fragment_entry);
+	return (s64) fragments * sizeof(struct squashfs_fragment_entry);
 }
 
 static inline s32 squashfs_fragment_index(u32 fragments)
-- 
2.47.3

