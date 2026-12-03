Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267006;
	b=Phf3BXWEgcAu3YcEOch5oXDieQ2inkdjMm79t7n2VKwQU1Rwt4/c9jRRKjc+C+tkj4Js
	 wdKAeTKpez4XUvZo1FiPEIA1128mh0VtbmK63A7EvRhXi0P6i/fmVOrNRWajJVGxF538O
	 gxu1mXM3iT3lfHuk/nHGt41PUnbuKvA7zPn3xOeKFnrkJL6RVQ7f2bU/IA54PErQGFCZx
	 ktgK0wJ8odJRn0IMbbVB4Rz0TgCbdQMk1xV+26MxqzfOruIUhZ2DJ5tw4sAPtcoDOMBkY
	 Lank91eZWlg5v7cxc7iHMARy9XHxFls6lZ7ReRNTa6moiz1gPdpJ1n4Ynx9P2RRA0OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=leYxK4E8tPXV2kWjhzKTeJvyiuKIvRXgc4oUPIulwaI=;
	b=hhD8XHLy2b3RgBuRglWJZh1naycuWF/aF7QcTR6K/niM3+4AUB4Zjj3hkgYmHkIpj0AX
	 xFFR+et/5dRcM2CndojqwKb5qZIZVxFYGZhzrC9ZlRKV1eXjHb/dNQ2cKMuxEZjJHyJn4
	 LMEgUxeFAe/aPyckG24oBv/cWM3T6HSLBwwte8Dp8aNNBTRBoRTpe1ZNeP1rVFP4yHUyn
	 geiEa5wlPEe32tKdyytCPZEN/ddixbrTGg9KQfigQv287yn8/ta6VRPmPgU7dNDYKcvGG
	 BoF+OlkZtBSL0kCKxUeKV0oJa0qSkkBRa7LwvYZIP7Ki0R8fuCR9NSj+C8KE6P28DoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgAOfnhh;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C358606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C358606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgAOfnhh
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38644aedba1so23290906eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 19:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267006; x=1796871806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leYxK4E8tPXV2kWjhzKTeJvyiuKIvRXgc4oUPIulwaI=;
        b=PgAOfnhhIfWZnAR5UZhtBEeBHfgoX5L6xVUAstaYzG4RQPgXzBe5q9GcZw9aaruDeZ
         twGI94UYv/bw7PojzXDsQhGFtMSXC7yURoyItFJUtmMt8EJGFz2tGko4aAVM1nh0y5Pl
         RISgn6Us6lDTwINGjawTlfSBmUwzR6ijJoM3HywK8UHCLd7cGupJ4ngt+uexLPDxcmmG
         qR+JBcczC828nkjy6G0maN94X7zDcwQ8z+1Yn6lPXY5Vg074iqeum2n0NFJ66huI7UmE
         CcErecccdANvlL1s3iUg025gao+UqXIi+mTk1WkLHTi3D+DG0BhZH9M32XkpL0S0cnnx
         kiHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267006; x=1796871806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=leYxK4E8tPXV2kWjhzKTeJvyiuKIvRXgc4oUPIulwaI=;
        b=nI7isLU+pNlTf6r+A1eD6CW/uFs2GN4+9huU9BwzigzP+o+eflQoU7f56+uu6oRevO
         pF3AY8XK5x+bi/k/lg9p7Y1NUKLPud7AcnbgNQdvkzf/hbYmVX3LrCV286r13Xr8MEMX
         mTmH7qnLYh4XLupwMJ665KECBylkoOjLkxK0rd5jQSkUp1rnJKU4meqfgS5y5VozZxvf
         Zs8h++IJp//lDrS1JxKXOJ21HhbhSj9oOPXUhcQztbYXk+PjhpGlyrv3Ma5BnIuLxbmD
         LklP+wytSFxEaPyPB1rvCCKFiB3r1Cuu9j9zCkFPNf3r6udFdpZonbVRNKtbyWei8OhX
         pXFQ==
X-Forwarded-Encrypted: i=1; AL+hErHy2gad+fGH8G+lKlAyvAdoYuwdpNStmbfaAli+619PMg4PW7NWPZiE0cbnDa/hX94x028nqFAeFWwYRcI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DFSqggtgIO9igkAIoaHI611nZd1YPA3lIGmq7eb0cVBWd8NSK
	nTh7aGr2yMxrp8YCADrGWkUv6MmJlWNm+2xWZF/QaYS60tV44kOwz0no
X-Gm-Gg: AZFdTZfRdkIRWlVZ6dbHohW7lzqlMEEg2V97Bj+TRLwZlA3BXac5ixxDnJSkDep/AoM
	y4lz6E2+dQAzqDjz7A8HqGo52YI6nCmXkGlrpcaEDbaSK1WRapXJ0iOnhCZQls9fzGAD9L47NHS
	SvX5sh94rBC4BrZFEDSJrLoynBofHsAm0vgJG93NgIWtBqoaI+WNJHo8h47y/VEHWSnGXHKpgbO
	11QaV3v84JSGej0NcbFGzE8T2LKBs98ucewU4eqZFUmffSQ/YAoLzJOqY+/bq8CZxy+WKvOtcPt
	TH6TIarRBFbY47R68Gl3Et9rPLd78m/9oFEz/86YSeUGqzpSKgHiijbzngEq54CRbltAYkzFn1V
	F6UT4RFy7mLQbodZEkdiA7lPkSmuUb2NKKnfOMRZrK9BePU9kCpODOuQDwWKllvHx6FwL+65KfK
	AufAHShK2Hzsg5zw5FSInGSOgnyycVK3OIqcDHEQQpTk83EXdQAt/HTzFq2dIxDVs1itFu9BuC8
	DZF3l7P0r1hglf9UmIFa0wqRMPsB155Aoxl7KyfjG/LVLnpnv9ahBj/x54qLEhDvy0b5IBceyzo
	tRZH12rt8LglOtYPESTyVz3Ki9QmUDaaIQNmiQnkEZam+7OGjnlCnNwKnbYLTjXoHHAt0ORBsdI
	X10GC+b0YtersgkStZOvNh1IYiuwsnzH3mUqiaASaPchaeL4aMOsPvTnVNoMOlWrT/NpNFqNZ9E
	4=
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr29284027eec.5.1796267005361;
        Wed, 02 Dec 2026 19:03:25 -0800 (PST)
Received: from LAPTOP-97G9G880.domain.name ([106.222.201.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm46555084eec.12.2026.12.02.19.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:03:24 -0800 (PST)
From: Karthikeyan KS <karthiproffesional@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haris Iqbal <haris.iqbal@linux.dev>,
	Karthikeyan KS <karthiproffesional@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] jffs2: return -EIO when a decompressor reports failure
Date: Thu,  3 Dec 2026 03:03:09 +0000
Message-ID: <20261203030310.261227-2-karthiproffesional@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203030310.261227-1-karthiproffesional@gmail.com>
References: <20261203030310.261227-1-karthiproffesional@gmail.com>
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

jffs2_decompress() passes the decompressor's return value straight up.
The rtime and zlib decompressors report failure by returning a positive
1, and lzo by returning -1, which userspace sees as EPERM. A positive
value breaks the kernel's error convention: a function that can fail
returns 0 or a negative errno, and generic code (the page cache, the
write path, IS_ERR()) relies on that, so a positive value is read as
success. JFFS2's own callers only check for non-zero, which hides the
violation: the value travels unchanged through jffs2_read_dnode(),
jffs2_read_inode_range() and jffs2_do_readpage_nolock() to that generic
code.

That causes a crash in read(), a BUG in jffs2_write_end() on a partial
write, a fault in garbage collection, or a read() that returns 1 on
every retry.

Return -EIO from the failure paths of the rtime, zlib and lzo
decompressors. jffs2_decompress() is their only caller.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: c799aca31bfe ("[JFFS2] Add LZO compression support.")
Fixes: fe051552f507 ("jffs2: Prevent rtime decompress memory corruption")
Cc: stable@vger.kernel.org
Signed-off-by: Karthikeyan KS <karthiproffesional@gmail.com>
---
Changes in v2:
- Return -EIO from the rtime, zlib and lzo decompressors instead of
  converting a positive value in jffs2_decompress(). The Sashiko review
  pointed out that lzo's -1 reaches userspace as EPERM and suggested
  converting every non-zero value in jffs2_decompress(); returning -EIO
  from the decompressors fixes that as well.
- Add a Fixes: tag for the lzo return value.
- Describe the read() that returns 1 forever.

v1: https://lore.kernel.org/20261025173152.147123-1-karthiproffesional@gmail.com
resend: https://lore.kernel.org/20261202142144.6358-1-karthiproffesional@gmail.com

Failures seen on qemu without this patch (crafted flash images):

On a read, filemap_get_pages() returns 1 without filling its folio
batch, filemap_read() carries on and dereferences the empty batch:

  jffs2: Decompressor "rtime" returned 1
  jffs2: Error: jffs2_decompress returned 1
  Unhandled fault: page domain fault (0x01b) at 0x00000000
  PC is at filemap_read+0x1d8/0x5b4
  Call trace:
   filemap_read from vfs_read+0x23c/0x318
   vfs_read from ksys_read+0x74/0xf0
   ksys_read from ret_fast_syscall+0x0/0x54
  Kernel panic - not syncing: Fatal exception

If the folio is already in the page cache but not uptodate, for example
after a failed mmap fault, the failed read goes through
filemap_update_page() instead. filemap_get_pages() then returns the 1 as
success, filemap_read() copies no data and returns 1, and read() returns
1 without an error. It returns 1 again on every retry, so a caller that
retries short reads never finishes.

On a partial write, jffs2_write_begin() has to read the old page in.
When that fails it returns 1, generic_perform_write() carries on, and
jffs2_write_end() is called for a folio that is not uptodate:

  jffs2: Error: jffs2_decompress returned 1
  kernel BUG at fs/jffs2/file.c:270!
  PC is at jffs2_write_end+0x50/0x3b4
  Call trace:
   jffs2_write_end from generic_perform_write+0x144/0x280
   generic_perform_write from generic_file_write_iter+0x64/0x10c
   generic_file_write_iter from vfs_write+0x230/0x3e8
   vfs_write from sys_pwrite64+0xa0/0xc8

Garbage collection has the same problem. read_cache_folio() returns
ERR_PTR(1), which IS_ERR() does not treat as an error, and the "folio"
at address 0x1 gets mapped:

  jffs2: Error: jffs2_decompress returned 1
  Unhandled fault: page domain fault (0x01b) at 0x00000001
  PC is at __kmap_local_page_prot+0x8/0x5c
  LR is at jffs2_garbage_collect_dnode+0x1dc/0x518
  Call trace:
   __kmap_local_page_prot from jffs2_garbage_collect_dnode+0x1dc/0x518
   jffs2_garbage_collect_dnode from jffs2_garbage_collect_pass+0xa54/0xec4
   jffs2_garbage_collect_pass from jffs2_reserve_space+0x12c/0x344

 fs/jffs2/compr_lzo.c   | 2 +-
 fs/jffs2/compr_rtime.c | 2 +-
 fs/jffs2/compr_zlib.c  | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/jffs2/compr_lzo.c b/fs/jffs2/compr_lzo.c
index c553bd650..21c625423 100644
--- a/fs/jffs2/compr_lzo.c
+++ b/fs/jffs2/compr_lzo.c
@@ -74,7 +74,7 @@ static int jffs2_lzo_decompress(unsigned char *data_in, unsigned char *cpage_out
 	ret = lzo1x_decompress_safe(data_in, srclen, cpage_out, &dl);
 
 	if (ret != LZO_E_OK || dl != destlen)
-		return -1;
+		return -EIO;
 
 	return 0;
 }
diff --git a/fs/jffs2/compr_rtime.c b/fs/jffs2/compr_rtime.c
index 3bd9d2f3b..b3b5bc5a0 100644
--- a/fs/jffs2/compr_rtime.c
+++ b/fs/jffs2/compr_rtime.c
@@ -96,7 +96,7 @@ static int jffs2_rtime_decompress(unsigned char *data_in,
 		positions[value]=outpos;
 		if (repeat) {
 			if ((outpos + repeat) > destlen) {
-				return 1;
+				return -EIO;
 			}
 			if (backoffs + repeat >= outpos) {
 				while(repeat) {
diff --git a/fs/jffs2/compr_zlib.c b/fs/jffs2/compr_zlib.c
index 5698dae5d..856728ed3 100644
--- a/fs/jffs2/compr_zlib.c
+++ b/fs/jffs2/compr_zlib.c
@@ -174,7 +174,7 @@ static int jffs2_zlib_decompress(unsigned char *data_in,
 	if (Z_OK != zlib_inflateInit2(&inf_strm, wbits)) {
 		pr_warn("inflateInit failed\n");
 		mutex_unlock(&inflate_mutex);
-		return 1;
+		return -EIO;
 	}
 
 	while((ret = zlib_inflate(&inf_strm, Z_FINISH)) == Z_OK)
-- 
2.43.0

