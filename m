Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587644;
	b=Z5p7GkTwnJ+P/Lffm1icjXyv7+Vd+tE72a9v7niD/BU610TF2TYYd2D+Uuc6MAOSDCms
	 mopXU4CAPyPmLVuyTju3hPawBhgSm+1sI1g1HOmcREWBNGQsgsysn8hBcuPV+xD1QCARc
	 9jn8WD3mcOK7mmYmY+/ROYqIHJ7ftJbS+oqOYrmwzMyRt8KBxm9EhGHXbEEv9aWVNaJ+w
	 WjKg3/+3r/WVhfb4VzQBH5p10cdG/hTCaKv9KNJVJTo3rHQmPSZhuLqghfsAI0mbbU9IM
	 3dquBSA7T1EPX5fFGS0AITb9VZsY1hWGuN2FwZV7IunlLZgAeh54IQ2X0jCfLvd4Weg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fTdxQb8Mg+ZbtBkImd1sY4t4iF/I8/JAsiGRgWFXAr8=;
	b=EWtxgy/2Goic0n3G2EFLjops7rkMkGXsQtt/S7GMUvzJeDU9L5V88tcp0K6067yiUMwg
	 o8DmsBebLbIDVPlu8+2BQCyTkFwVnqEFEsA7tfJA8wJXRSYPpmgcc+e4NRrmTAT06IxyF
	 eKvdMMb36zXha0ga0iNQZktxS169eBBH/5PBKfksICxB3PN9m1tsra2RUBQjGkQj4ucuE
	 aGKPHXuerUaZUgRDwvemc7/lxsLdy0eZj2v89/qVHaqaG8zJ/c7+QvoFCzePq6JFm7sUj
	 5VzTUVa9C4sncXZ9wIW0cQT04bBF7hrfc214cMx4CLYIxRS/M2Q6Sm48ajgs9xu8d5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=bLeWjV6x;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BD9606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BD9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=bLeWjV6x
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f55eda5cfbso5260965ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797587644; x=1798192444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fTdxQb8Mg+ZbtBkImd1sY4t4iF/I8/JAsiGRgWFXAr8=;
        b=bLeWjV6xn+Woj4f5CKjr9QKtPldYK0OGRU8kHVDRPb8JNv0dItw8U/eFcCqW0U60hv
         p6dqAewOh1Ms4qxpsMDbKp4vivmPwrMoDwV4UL+29K0VMVPVzwlR46OqckC36rzdbO7W
         nbqWro7Wx8XrGbp/zAqujPaB6Ee+sudeuvOwMQ2HzhJUMNMeWkl/bCAxtsKwVFJ99Mc6
         lP/aVCqnGe30m+jIOZj/dMWQn/URfzw7pMYealYvrfCd3mb0skNSCCHbR1zWr2jq1fML
         eWf/67MM66P4m7REiz1Q9okNYMUIkMhwIoFzOa1XZ1WhG+CHcqxhIVD+kU5xQWgAirU2
         FHaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587644; x=1798192444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTdxQb8Mg+ZbtBkImd1sY4t4iF/I8/JAsiGRgWFXAr8=;
        b=VqfS8EZ1CgyVoDqY/ER1km9x8M9I7SF+XU+1iCe2RulDwuDRBlroYYeP/JchLUIjTW
         9FfFc0yiaA+dqsr4ohTMcYd7NuYnMq3NK4XnM9UvsS6194C3WdHUhdY7hV6CuM88oq2g
         DeO1308G5A2ll7K5Ql5w7aiSIUK62TVN0BTHBgUdTRkx1TlEf0VVMfBNXxhLQeF1m5nA
         2ewgff1kciwb/DPmAo+a0yCsPVQhg7Bs+Ow0ZSmuNQLYVkj9N6AF36o42i4VlJbcbGle
         6oG+2TOPJaVQS/Cfx5mLz0WQnlXYfLwleETMJ3bUvfuz9O5a0yF/4AVFyhCHCmswYb2s
         p+5g==
X-Forwarded-Encrypted: i=1; AL+hErHQ3i8ovzgXm43hHeSSchTcv5xd3DKQll1bKbf90P0SLo1URMUNGLYfhOUIDyRuBgDAw9Z1iBCFYvtmV7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ8nGCJwRB1/Q828re8oe5JupYuevthEMeCNdJ5gvxuBOONn1b
	n2fMLl97EdQtv/JxQV5hLd2Gdz3UvgI1X+NjTY3v9IXT9GDMYJJl8IWZ+Xnz5Eif5CRFduNhZ64
	HgkCnGxM=
X-Gm-Gg: AZFdTZfrK1ClRl7Wla+3pjbFD7M73BS9gKaf+6rwe9VCEQYW2VWyPJRuCqfpFwI1265
	99T6i3ug1h6WHYqjy6zsdHXTzISW4MHyt/uGhYyXXBvcotMVJJ6+cnpuDAAvr6vBLsWTQXhHeft
	JQ8/hbJNDEQYaEbQpdZY8V5mx01g5HF+Pm+j+wBEBWklD+nZNpPvL3oIigtqdPxhd8UJ4VojlHv
	pur6bIExl5ddQ2HcT4g9FzFckFV7ZxyFz0/sR5jbxnNOjjWyPSCiyWCl+M7zfJ42DtvV4kbUXLo
	3JiWhULThtu07Gr/V9vZQ09sK8U2w7YVrBa1KfvNFDLrBvG/qT3v31gitzuY3kZj76YbNn36GaI
	CJZ9B+Fjqwa784bv1wTBDfAHdzpAMDb5eNicCIQFIOiW46syiAOs74ZiBo5M9jhtry9/vtDSjnM
	ZiH5YrsE/8/dgcIBHJQnpwCQ17n+m9AKw3zeNgkgwbEwWDVi1uu5/EDFvjANr3e3L4aRCI9Qqvh
	cuexitY8QqWR5CW0qLWgX8tK7iJ6tY8hWD5je4l1Wzoj61FZGHD3bewqcrbL08GUDPTKsWA+kYa
	F1a2qwQHw1BanroqxRmyxiSLU1PnjD1YHa5+6c6MnICfuBu+WzO2tvM+xEY+ByHcrjBlkl9t0oB
	3U6G5TzpHuklUIaB3BzMa9yJuDa4+OHhOkWE=
X-Received: by 2002:a17:902:d2cb:b0:2f0:7707:22a0 with SMTP id d9443c01a7336-2f56b5383e2mr15027055ad.16.1797587643635;
        Fri, 18 Dec 2026 01:54:03 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5614355a2sm20008505ad.75.2026.12.18.01.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:54:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Phillip Lougher <phillip@squashfs.org.uk>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] squashfs: make metadata cache size configurable
Date: Fri, 18 Dec 2026 09:54:02 +0000
Message-ID: <20261218095402.4156575-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

SquashFS hardcodes SQUASHFS_CACHED_BLKS to 8 (64 KiB across eight 8 KiB
uncompressed metadata blocks). On a 42.5 MiB SquashFS rootfs backed by
SPI-NOR with 29 metadata blocks (232 KiB uncompressed across inode,
directory, and fragment tables), the 8-entry block_cache thrashed during
boot, re-reading 72 KiB of unique metadata into 7.82 MiB of flash traffic.

Add CONFIG_SQUASHFS_METADATA_CACHE_SIZE gated on SQUASHFS_EMBEDDED,
mirroring CONFIG_SQUASHFS_FRAGMENT_CACHE_SIZE, with default 8 so existing
configs keep current behavior. Bound the range to 2..1024: setting 0 or 1
would let calculate_skip() return 0 and divide by zero in
fill_meta_index(), and 1024 caps per-mount memory (8 MiB on 4 KiB pages)
and the linear lookup under cache->lock in squashfs_cache_get().

Allocate cache->entry with kvzalloc_objs() and free it with kvfree() so
large entry counts do not require a high-order contiguous allocation, and
keep calculate_skip() capped at min(SQUASHFS_CACHED_BLKS - 1, 7) so raising
the cache above 8 does not coarsen the meta_index stride and increase
metadata rescanning while smaller values still stay within cache capacity.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: akpm/mm.git mm-nonmm-stable (base-commit below; sending
  as RFC for early review ahead of the v7.5 merge window). Independent
  of the separate squashfs_readahead() EOF-clamp RFC.
- Kconfig verification: verified olddefconfig keeps default 8 with
  CONFIG_SQUASHFS_EMBEDDED=n, selects 64 when CONFIG_SQUASHFS_EMBEDDED=y,
  and clamps out-of-range values 1 -> 2 and 2000 -> 1024.
- Runtime testing: compile-tested only on mm-nonmm-stable. On v7.4-rc7
  (ARMv7 NPCM7xx, CONFIG_SQUASHFS_EMBEDDED=y,
  CONFIG_SQUASHFS_METADATA_CACHE_SIZE=64), this exact min3() revision
  booted the SquashFS rootfs and walked 3248 entries on a read-only loop
  mount of the 44,630,016-byte SquashFS image cleanly with no kernel
  warnings. An earlier v7.4-rc7 revision differing only in
  min_t(u64, min(...)) instead of min3() also verified via
  kprobes/kretprobes squashfs_cache_init("metadata", 64, 8192) and
  squashfs_cache_init("fragment", 8, 262144) paired with matching
  squashfs_cache_delete() calls on unmount, walked 3248 rootfs and loop-
  mount entries, and matched a 555336-byte file SHA-256 against the
  rootfs. Not exercised: runtime calculate_skip() clamping above 7
  (needs a multi-GiB file), vmalloc fallback at entries=1024, and
  runtime values other than 64. Downstream earlier tested
  SQUASHFS_CACHED_BLKS=64 hardcoded on Linux 5.15.
- Build testing: compiled fs/squashfs/file.o and fs/squashfs/cache.o on
  mm-nonmm-stable with ARCH=i386 W=1 KCFLAGS="-Werror" COMPILE_TEST=y
  under CONFIG_PM=y (at both default 8 with SQUASHFS_EMBEDDED=n and 64
  with SQUASHFS_EMBEDDED=y) and CONFIG_PM=n (default 8), 0 warnings; the
  v7.4-rc7 revision also cross-compiled/booted for ARMv7 (NPCM7xx) with
  0 warnings in touched files. Not compiled for ARCH=x86_64 or
  ARCH=arm64.
- Tool-assisted preparation: Gemini assisted in porting the downstream
  change, rebasing onto mm-nonmm-stable, drafting the commit message,
  and running checkpatch.pl and the compile checks.

 fs/squashfs/Kconfig       | 19 +++++++++++++++++++
 fs/squashfs/cache.c       |  4 ++--
 fs/squashfs/file.c        |  7 ++++---
 fs/squashfs/squashfs_fs.h |  2 +-
 4 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/fs/squashfs/Kconfig b/fs/squashfs/Kconfig
index a9602aae21ef..612c381c15ce 100644
--- a/fs/squashfs/Kconfig
+++ b/fs/squashfs/Kconfig
@@ -285,3 +285,22 @@ config SQUASHFS_FRAGMENT_CACHE_SIZE
 
 	  Note there must be at least one cached fragment.  Anything
 	  much more than three will probably not make much difference.
+
+config SQUASHFS_METADATA_CACHE_SIZE
+	int "Number of metadata blocks cached" if SQUASHFS_EMBEDDED
+	depends on SQUASHFS
+	range 2 1024
+	default "8"
+	help
+	  By default SquashFS caches the last 8 uncompressed metadata
+	  blocks read from the filesystem.  Each cached block holds 8 KiB
+	  of metadata (allocated as PAGE_SIZE buffers, so at least one
+	  page per entry).  Increasing this reduces repeated reads and
+	  decompression when the metadata working set exceeds 64 KiB, at
+	  the cost of extra memory per mount and a longer linear scan
+	  under cache->lock.  Decreasing it saves memory at the expense
+	  of extra reads from storage.
+
+	  The minimum is 2 because calculate_skip() caps the skip factor
+	  to min(SQUASHFS_CACHED_BLKS - 1, 7) and fill_meta_index()
+	  requires a non-zero skip factor.
diff --git a/fs/squashfs/cache.c b/fs/squashfs/cache.c
index a81a1d396074..d0e568874292 100644
--- a/fs/squashfs/cache.c
+++ b/fs/squashfs/cache.c
@@ -313,7 +313,7 @@ void squashfs_cache_delete(struct squashfs_cache *cache)
 		kfree(cache->entry[i].actor);
 	}
 
-	kfree(cache->entry);
+	kvfree(cache->entry);
 	kfree(cache);
 }
 
@@ -338,7 +338,7 @@ struct squashfs_cache *squashfs_cache_init(char *name, int entries,
 		return ERR_PTR(-ENOMEM);
 	}
 
-	cache->entry = kzalloc_objs(*(cache->entry), entries);
+	cache->entry = kvzalloc_objs(*cache->entry, entries);
 	if (cache->entry == NULL) {
 		ERROR("Failed to allocate %s cache\n", name);
 		goto cleanup;
diff --git a/fs/squashfs/file.c b/fs/squashfs/file.c
index f969d7b204d5..aa4ab7a192ee 100644
--- a/fs/squashfs/file.c
+++ b/fs/squashfs/file.c
@@ -211,8 +211,9 @@ static long long read_indexes(struct super_block *sb, s64 n,
  * to distribute these over the length of the file, entry[0] maps index x,
  * entry[1] maps index x + skip, entry[2] maps index x + 2 * skip, and so on.
  * The larger the file, the greater the skip factor.  The skip factor is
- * limited to the size of the metadata cache (SQUASHFS_CACHED_BLKS) to ensure
- * the number of metadata blocks that need to be read fits into the cache.
+ * limited to min(SQUASHFS_CACHED_BLKS - 1, 7) to ensure the number of
+ * metadata blocks that need to be read fits into the cache without widening
+ * the rescan stride when SQUASHFS_CACHED_BLKS is raised above the default.
  * If the skip factor is limited in this way then the file will use multiple
  * slots.
  */
@@ -220,7 +221,7 @@ static inline int calculate_skip(u64 blocks)
 {
 	u64 skip = div_u64(blocks, (SQUASHFS_META_ENTRIES + 1)
 		 * SQUASHFS_META_INDEXES);
-	return min((u64) SQUASHFS_CACHED_BLKS - 1, skip + 1);
+	return min3(SQUASHFS_CACHED_BLKS - 1, 7, skip + 1);
 }
 
 
diff --git a/fs/squashfs/squashfs_fs.h b/fs/squashfs/squashfs_fs.h
index d126db0533dd..8fcda5003c7c 100644
--- a/fs/squashfs/squashfs_fs.h
+++ b/fs/squashfs/squashfs_fs.h
@@ -105,7 +105,7 @@
 #define SQUASHFS_XATTR_PREFIX_MASK      0xff
 
 /* cached data constants for filesystem */
-#define SQUASHFS_CACHED_BLKS		8
+#define SQUASHFS_CACHED_BLKS		CONFIG_SQUASHFS_METADATA_CACHE_SIZE
 
 /* meta index cache */
 #define SQUASHFS_META_INDEXES	(SQUASHFS_METADATA_SIZE / sizeof(unsigned int))

base-commit: a96e503e1ea8fb1f6cfce089fe1d4ea76dad4470
-- 
2.98.0.rc1.299.g237ac43ce3-goog

