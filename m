Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712886;
	b=krasUsuYJkatq/gGf6oA8Xy/fSGOapj1dv3IwbWsjNI0Oc16HuhJdMqbpQ5dk0t5v1L/
	 a3Kl4NTYpWznIjODLb2qTbsAEJ0BK/p7z4AFYvPv37JtDdo8zgsMJw/3kUcxoMeonnc+3
	 sf7PHF5DesnE54+BlsVX6tvai48+Rv1aMWdVCTIPeEBhISd7C5pcBdEq4ia3PTNwUsX4a
	 CD2YB6+zJTMoL26l7uXge5pF8Pj9rnL4H8ipjE+6ZKIyIliQWRwTmC2bTKtZJDcrERWHS
	 CWuWyf6rLPZtSF897adwrMXtjfBMudvJR4pX+YyMwr8BK38mJwz4VZk7t2zESLmaXjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=35GnlGuflTMtOxbz1cwavb0n1huRMqOVYqcYPpzQ/Ic=;
	b=ZIIu70n9LQUeKE35Gtr2oyvVlMv4YSy4z/j4KJB7opkVOyCzKoYO4PR91AU13vt3MvDT
	 w/czBBOWVa0aZB2kMPMxOITOOziGbHH3UmtlA3Woek9PZqgMvQnCEA0cSRfanvc+IQ9D/
	 R0MNfnFj6dUJSOekqpv7ptZUpHptJKSQarwofOpzbVx0yEg2QR+Y7GADe5oEXI2pd61JQ
	 ADQvgc9AXO41qRKLioyBx3R2q1ChV+FXOCvQXZOJkn4HfXsyHnN4ecFSL0bg7OVlR4Eji
	 oY9xdd4+O8CPw/AiM9CGcXB0XyGozN+ROrx1l7odTQgPtsnsjFYHlSqtQ6L8rbRCK+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dU2WBOH0;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3A5606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3A5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dU2WBOH0
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso3415281a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798712885; x=1799317685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35GnlGuflTMtOxbz1cwavb0n1huRMqOVYqcYPpzQ/Ic=;
        b=dU2WBOH0mcSZ1EQen6S/Dv6/DUQhxqUCnlxHYbSiAdKVyXe/WnbFj5zP4bpBClLD6B
         fyUs3GsTvp2cMuDnkCVgx+gbVgkV+rwsygrgJCfvgbSXhaSC3r+LJ+t8hrHs+eoJpPBd
         iwinUeT+eheJuidiMDkY3iHys3Ibs66od9rfSDzOOhB4bRO4zfI8JSa+oSHYiXeExDsa
         KwLde4TTr4aE2o2CKvyH+sH2m+f5qWxAUl56sV0UtTzl6F90mwaqhX6zvBTWHuegVBjm
         J2z3Op2RAcd0UvgboM1qExRvLP6fD2L9vOzSfrDgKsYAWNdhOJ2K9vo2Om+LfgWapozr
         EBYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712885; x=1799317685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=35GnlGuflTMtOxbz1cwavb0n1huRMqOVYqcYPpzQ/Ic=;
        b=h5q3E/XzHDR+JMMnYPmD6bMKIVvHlEPjvEYCywGet08j/jnQ4S6JAgh9eZZ9kzRcjX
         0Oh8vLL+kNt+zBVZxBGYwj8zn5LXFeFPj6pk4j+vCwPN5zNHaHpyYSX2GLy6Bs8S+FBT
         AMxGCQnwFhNNHglJiF19CaFfC03t9Cfge1qBHBoRD60k+Wvbifz4SpSNDZayKMShgaUr
         SYEvmunb1l2ngkqxPhyr9ZhK7jfaUyR5VvfWHjn4wFuC3ml6XUmb11jfKJEIogydaUAv
         pkTLSyDfSXB6GveGSRyJ84LxP8MgPn6MA79u9CP0bG2/HcDVYiejv1j5LLEpqfw2hgFx
         aGZw==
X-Forwarded-Encrypted: i=1; AL+hErH4koGpKYJVSqT5LjQCV7Bv5Q9ppO93NP53fHTpE10HwyE2cdBvgOFbfth8VqDoJlw7CctmDMkb92UvDLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3tFHj/N3KpkQfFZd86SnplzFlheWiDrOrT/Cz1QMx5h5c4hre
	X4xdR3xSWDZeWReRMCgnzEWzX8gQt5OQ/CtqbVrCVm0o4JzkBNN/GuSf8TOJgO1CHq6vpUpoF/H
	UkBLoduI=
X-Gm-Gg: AZFdTZexgOXNT9tO4vAXlRlq633UuczRqfX8LeBrmk+Va2Qp08/q/7h53CY18iiuAyI
	OsysN68Z1Csgn49BWfpKcq5hB294lBoCQncaQ2oEYJ6ogW2flOyjh9ZlXlT0NUNopbYiRvTrM1G
	MOLXwKx+9RUnC8bcbFmu3F1SDTOfVQK7BaZk4KhikLDbnH3iuhiMyTaNUcoMV21F+kHKkv5lGjl
	61BXNMq7N0perjBb/UM69bKBcJ++Tz8UFQMy/zZ8a8hSwwActONXNVfL6BwHxN6GwSnXfX+8tSn
	i8ojah+t2Ds+QNS3K2VtoEasQXCJihi1q+Eai82M4QA9p/j6sVdjcJzKvOqHoioaw1RnlvMvgHy
	yLKJoUHEycsvYeQC/6/aaucdqfXxCpLUWUCWReITl4lR27D9CRjWeyRLFaQ+L2ZnMpgur+f0+Rs
	sBGCmiLSm00qkUauWM+1bGVNsvmd1r81WlYl2v4IsHA6qoMIeqIl8ko/SP4dfFvA95W/HX0mCue
	FIEgFm1zyCdz7YRe9u3gd9y1I0M8xaqwF9beFMcwfe7Fb0i3Y1NnhA68JGlWDMC3D0sLXupABlq
	YXdSlt2uQKoJuHzuG0R0IFliXzHKujoaufg0dJm9jEfB38X/Gnf8kVKZ
X-Received: by 2002:a17:90b:1fc7:b0:3bb:8c11:c7ad with SMTP id 98e67ed59e1d1-3bbbbbcb534mr21956475a91.63.1798712885120;
        Thu, 31 Dec 2026 02:28:05 -0800 (PST)
Received: from localhost ([116.132.239.219])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm65075188a91.0.2026.12.31.02.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:28:04 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: tytso@mit.edu,
	linux-ext4@vger.kernel.org
Cc: vlad@drpetric.com,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	yi.zhang@huawei.com,
	ojaswin@linux.ibm.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] ext4: do not zeroout unwritten extents during end-IO conversion
Date: Thu, 31 Dec 2026 18:27:55 +0800
Message-Id: <20261231102756.2988662-2-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261231102756.2988662-1-sunjunchao@bytedance.com>
References: <20261231102756.2988662-1-sunjunchao@bytedance.com>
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

In ext4_convert_unwritten_extents_endio(), ext4_split_convert_extents()
enables EXT4_EXT_MAY_ZEROOUT whenever the extent is within eof_block.
On split failure (e.g. -ENOSPC), ext4_split_extent_zeroout() zeros all
blocks outside @map on disk and marks the entire extent written.

This causes silent data corruption: under dioread_nolock writeback
(buffer_head or iomap), adjacent unwritten extents from separate io_ends
are merged by ext4_ext_insert_extent(); parallel aligned DIO writes also
share an unwritten extent under shared i_rwsem.  If one end-IO fails to
split and falls back to zeroout, it overwrites another io_end's or DIO's
already-written/in-flight data with zeros and marks the whole extent
written, so the second end-IO succeeds silently.

End-IO only holds i_data_sem and cannot distinguish empty fallocate
blocks from adjacent live io_end or DIO data in the extent tree without
adding cross-range tracking across buffered and direct I/O.  Instead,
pass an explicit allow_zeroout flag to ext4_split_convert_extents() and
disable zeroout in ext4_convert_unwritten_extents_endio().  A genuine
split failure now returns an error (recorded via mapping_set_error() for
writeback, or returned to DIO) rather than silently corrupting adjacent
data, while pre-IO and written-to-unwritten (ZERO_RANGE) callers keep
their existing behavior.

Reported-by: Vlad Petric <vlad@drpetric.com>
Closes: https://lore.kernel.org/linux-ext4/CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com/
Fixes: dee1f973ca34 ("ext4: race-condition protection for ext4_convert_unwritten_extents_endio")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/extents.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261ee5c..1c048c75a82c 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -43,7 +43,8 @@
 					due to ENOSPC */
 static struct ext4_ext_path *ext4_split_convert_extents(
 	handle_t *handle, struct inode *inode, struct ext4_map_blocks *map,
-	struct ext4_ext_path *path, int flags, unsigned int *allocated);
+	struct ext4_ext_path *path, int flags, unsigned int *allocated,
+	bool allow_zeroout);
 
 static __le32 ext4_extent_block_csum(struct inode *inode,
 				     struct ext4_extent_header *eh)
@@ -3808,7 +3809,8 @@ ext4_ext_convert_to_initialized(handle_t *handle, struct inode *inode,
 
 fallback:
 	path = ext4_split_convert_extents(handle, inode, &split_map, path,
-					  flags | EXT4_GET_BLOCKS_CONVERT, NULL);
+					  flags | EXT4_GET_BLOCKS_CONVERT, NULL,
+					  true);
 	if (IS_ERR(path))
 		return path;
 out:
@@ -3852,7 +3854,8 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
 					struct inode *inode,
 					struct ext4_map_blocks *map,
 					struct ext4_ext_path *path,
-					int flags, unsigned int *allocated)
+					int flags, unsigned int *allocated,
+					bool allow_zeroout)
 {
 	ext4_lblk_t eof_block;
 	ext4_lblk_t ee_block;
@@ -3880,9 +3883,11 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
 
 	/*
 	 * It is only safe to convert extent to initialized via explicit
-	 * zeroout only if extent is fully inside i_size or new_size.
+	 * zeroout if the caller allows it and the extent is fully inside
+	 * i_size or new_size.
 	 */
-	split_flag |= ee_block + ee_len <= eof_block ? EXT4_EXT_MAY_ZEROOUT : 0;
+	if (allow_zeroout && ee_block + ee_len <= eof_block)
+		split_flag |= EXT4_EXT_MAY_ZEROOUT;
 
 	/*
 	 * pass SPLIT_NOMERGE explicitly so we don't end up merging extents we
@@ -3968,8 +3973,12 @@ ext4_convert_unwritten_extents_endio(handle_t *handle, struct inode *inode,
 	ext_debug(inode, "logical block %llu, max_blocks %u\n",
 		  (unsigned long long)ee_block, ee_len);
 
+	/*
+	 * Never zeroout during end-IO: blocks outside @map may hold live data
+	 * from another io_end or parallel direct I/O write.
+	 */
 	return ext4_split_convert_extents(handle, inode, map, path, flags,
-					  NULL);
+					  NULL, false);
 }
 
 static struct ext4_ext_path *
@@ -4000,7 +4009,7 @@ convert_initialized_extent(handle_t *handle, struct inode *inode,
 		  (unsigned long long)ee_block, ee_len);
 
 	path = ext4_split_convert_extents(handle, inode, map, path, flags,
-					  NULL);
+					  NULL, true);
 	if (IS_ERR(path))
 		return path;
 
@@ -6533,7 +6542,7 @@ struct ext4_ext_path *ext4_split_convert_extents_test(handle_t *handle,
 			unsigned int *allocated)
 {
 	return ext4_split_convert_extents(handle, inode, map, path,
-					  flags, allocated);
+					  flags, allocated, true);
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_split_convert_extents_test);
 
-- 
2.39.5

