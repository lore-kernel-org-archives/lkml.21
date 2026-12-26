Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281632;
	b=kh6pEgNaupmrRmrrtaVNPrPDweoAeCRKGRrIxG6urnTPPMLIWd0iq+MREdSDyDRbfkTW
	 FCOsIR4wo/yaXQWJeuyXrIi6j94tqpLqUiCwY7cLTwp20E7ow7zyIpvu+2gcLUuK4rRQF
	 iI+aE/DmrhvsA1wQypo4JZ/pBS3xdKZ37MVDcUt9K+oifIUyS+8wq/7sDWbzdRxIzAnSE
	 5lsjJ9p78Vyldsiuwq0gqvCVTKGnpjeD9lfovoJygmYreYUmakgAejED8grsj5riwGQqL
	 EPlDlJe3SBQk9GvqPuZCKLMRlhDcQrF7gvik+fvAVXoL4ZR3gyQRSXAk+sZozJN4dGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aib5UDrz8fHF4ihTDPnVB2Ilm2/nQVgw6+VVViJsDh8=;
	b=C8dsGL2DN7Ljnyyn//32SmzuDft1sBNm3xF6rwbJGGLXvXRdebiaDSBQjh3K+/wae8v5
	 8UZlkG2Bmmb3Ek3EC16ya5bRDKXOLkLvNoXitK41jWPt0HAHn/g4Q0y8nIUe1SLdM/vtN
	 Z7oyhw/9uFm0p2u5B/pWeI6Wf5ZJBADa04tIDF6Ox2JktsJ06eQPCFerOQbHlaS1c/PJz
	 5zRb8ZVN3pVJH+jnWAa2qF5ICRSyCPreggTbNsU27+yxXZtFFhrje0qYS/dZ9SfhKmwKd
	 xT/EclShxVl4s/ji0oUkZAQ1bcmRUw/oUlW1NRRrla/WUis/GgLn20asIpyfirLxbvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhORROhO;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90AE606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhORROhO
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-952c36154ceso405339685a.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798281631; x=1798886431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aib5UDrz8fHF4ihTDPnVB2Ilm2/nQVgw6+VVViJsDh8=;
        b=fhORROhOiw/Qi2OednP4MPm6KpBwqAeSqS0otEyWpv4Qbx1pakenr3nNqfx0sEdZeP
         WrToYFLcC33GzHgX7KEtIzgaJAsaLiPE6JMOItSyXTiSYso83jo2VfhvilWZnJoGZivx
         +1umUhAFHpdH+qxKjJLtWls43wgXqiNDX6MpV1YCDsEM6UfurZtJ0z1jTEVJxKd5MGH1
         4RfRljT6u1Ub4SYis/gbNsPAZneIKuYHXbPFsMZFBcbnV0MhVYaLlHvC5Cb+aUl9TDit
         MevZrxXelRYaQ6gpapFKW1GMkqusLfEEmxdJNHGnSTfCf8WN6588jqc4G7gF4X+jx+V0
         MTog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798281631; x=1798886431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aib5UDrz8fHF4ihTDPnVB2Ilm2/nQVgw6+VVViJsDh8=;
        b=EjlI5z2TGnkbzWunQ/GleD8sgBxA/3cAEagOtEx5xUAuP1NOWf8Iy2DOWw8SttTamP
         jmzDuA4LFmoEXZ7Xv2L3wOgRXRX0yJq4GQfFoBWJuQ1G3cMo/stzYX3hGDG9BmlFcUHl
         Shw+/6eH3sELMLO5EfbZYCqYn9jccq0BN6nwqzRpdy6upRgopSejVC/KzlGvC5fvSu8f
         A5LuTN+03i2b+tYjgUY3efF89t8yYHbh7lSlj3PTmMXhKYbp53ZnKU25JsnNPOR1Oks0
         NNDz6oVEMwycwebvMDkOa5AbVUlSBa7S08xaAKZ7u0MuYvuCFWCZbRjPLhrr9ADeo6yX
         Gw+Q==
X-Forwarded-Encrypted: i=1; AL+hErHjTSVSTTRnYXwqA0lcJgJsZ+2HTlBLdJl8f+182O4u3379FBikL0l36wtMkj84A0sl1MlcjD85rAA/jmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI5E2AByoSuy+76oLdTEiFx3tqKoxP/vuhGGAa0z2WUm1uRsMe
	QO0Eqybu36jm7B3L8ajQ1LsYuyIeFEyu+3CU25J1B+yb8Nct3k0wkUhq
X-Gm-Gg: AZFdTZf1j4ATNv6w+c1K5pNHAgBnwwingfqmEvsVnxvpeoYD8MuyRfq51sdFRxZpUsI
	t5TcU/VU8VawTjKbAcAuuZV/g6GPQhCcXTnZLkQHAGAe5jrzVaZ4PediGXflRqPn7BhwpOA2weQ
	lQ3aHb75FJMIDPgoG3HcMr+4c236Dndo6ae+0DSkvU0mmH3/xxRe7hvv3G4WL/BwDX5aPc6ZTgv
	l78h5jOb9PvVA1dIRvJu9O6RxV82y58qmlw6V/PrwsuuA7/qz8lwCs/KWzWRATrchStPhRM2/nu
	1sQWCn5N7Mz48VHN5oI/v1DmqPxDv3jlOZrQ255rpEafT1fKaO7Ro5UVu7DsH5MGPxfuXCX0bhq
	1huQAQzl5dcXtoC8NdKGDYe9R0Tv0HYivXo5Xawr5bo9WvjEzNXbtHH2ZfbLGjKK9pPcgih3N7m
	S19Q5/b99jbpe7INvKZt6UZakOx5S2O9FUpu6mdMRWIfPXktOO5rhD1c8lv9Rjlh83Xm/1nsVTb
	Rv6xoWtvV2dZH0alPaM7c1xzrNDARQ5NBHY9yxZugUUrGtMwnWnMeEa0jNg1RuNgVETxuB44Fry
	wPDNEacX1hQYOLTaxyh5jfpHlxTuEYPBKA/1+ElzGyBf4+1fzTZJqopaRDMWK2BkfvwVYZchh3S
	UgwivAo25Hsy1LL52K0Nf6aw4xuA=
X-Received: by 2002:a05:620a:4555:b0:957:74ac:2b6c with SMTP id af79cd13be357-95774ac6371mr2104971685a.44.1798281630737;
        Sat, 26 Dec 2026 02:40:30 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm1681256485a.25.2026.12.26.02.40.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 02:40:30 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] xfs: flush zeroed page cache data on synchronous fallocate
Date: Sat, 26 Dec 2026 18:40:18 +0800
Message-Id: <20261226104018.43384-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

When fallocate() is invoked with FALLOC_FL_PUNCH_HOLE,
FALLOC_FL_ZERO_RANGE, or FALLOC_FL_WRITE_ZEROES on an O_SYNC, O_DSYNC,
IS_SYNC, or wsync file, XFS zeroes partial unaligned edge blocks (and
full ranges when forced) via xfs_zero_range(), leaving zeroed buffered
pages dirty in the page cache.

Previously, __xfs_file_fallocate() only called
xfs_log_force_inode(ip, false, NULL) when xfs_file_sync_writes(file)
is true.  That neither writes back dirty zeroed page cache pages nor
flushes the data device cache when the log force is a no-op (for
example, a partial-block punch whose metadata is already durable), so
a power failure after a synchronous fallocate() returns 0 can resurrect
the pre-zeroing contents on disk.

Propagate did_zero out of xfs_zero_range() through
xfs_free_file_space() and the fallocate helpers, record whether data
or log synchronization is needed while still holding the iolock (so
concurrent IS_SYNC flag changes remain serialized), and perform the
flush in xfs_file_fallocate() after dropping XFS_IOLOCK_EXCL /
XFS_MMAPLOCK_EXCL and releasing any zoned space reservation, matching
xfs_file_buffered_write_zoned().  When did_zero is set, call
xfs_file_fsync(file, offset, offset + len - 1, 0) so dirty zeroed
pages are written back with per-file writeback error reporting,
metadata is forced to the log, and the data device cache is flushed
when the log force is a no-op.  When xfs_zero_range() did not zero any
data, keep xfs_log_force_inode() to avoid unnecessary device cache
flushes on aligned operations such as hole punches over existing holes.

Discovered and verified with a KVM power-cut crash-consistency harness
on mainline (isolated unaligned and sub-block O_SYNC PUNCH_HOLE and
ZERO_RANGE crash-recovery tests, NVMe aligned-hole flush-count check,
and GCC/Clang W=1 =y and =m builds).

Fixes: 3c2bdc912a1c ("xfs: kill xfs_zero_remaining_bytes")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Changes in v2:
- Sample xfs_file_sync_writes() while still holding XFS_IOLOCK_EXCL
  (preserving serialization against concurrent FS_XFLAG_SYNC updates),
  but execute the final flush in xfs_file_fallocate() after dropping
  XFS_IOLOCK_EXCL/XFS_MMAPLOCK_EXCL and releasing the zoned space
  reservation via xfs_zoned_space_unreserve().  This avoids introducing
  a zoned GC AB-BA deadlock, zoned reserve-pool starvation, or
  lock-hold stalls on concurrent I/O in the final sync path.
- Propagate did_zero from xfs_zero_range() through
  xfs_free_file_space() and the fallocate helpers so xfs_file_fsync()
  is only called when xfs_zero_range() actually zeroed data, preserving
  xfs_log_force_inode() for aligned hole punches and other operations
  that do not zero via xfs_zero_range().
- Link to v1: https://lore.kernel.org/r/20261226054343.55369-1-fanjingbo1@gmail.com
  (addressing all findings reported by Sashiko AI review)

 fs/xfs/xfs_bmap_util.c |  7 +++---
 fs/xfs/xfs_bmap_util.h |  2 +-
 fs/xfs/xfs_file.c      | 57 +++++++++++++++++++++++++++++++-----------
 3 files changed, 48 insertions(+), 18 deletions(-)

diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
index 4808bb728..49a61ac7b 100644
--- a/fs/xfs/xfs_bmap_util.c
+++ b/fs/xfs/xfs_bmap_util.c
@@ -885,7 +885,8 @@ xfs_free_file_space(
 	struct xfs_inode	*ip,
 	xfs_off_t		offset,
 	xfs_off_t		len,
-	struct xfs_zone_alloc_ctx *ac)
+	struct xfs_zone_alloc_ctx *ac,
+	bool			*did_zero)
 {
 	struct xfs_mount	*mp = ip->i_mount;
 	xfs_fileoff_t		startoffset_fsb;
@@ -940,7 +941,7 @@ xfs_free_file_space(
 		return 0;
 	if (offset + len > XFS_ISIZE(ip))
 		len = XFS_ISIZE(ip) - offset;
-	error = xfs_zero_range(ip, offset, len, ac, NULL);
+	error = xfs_zero_range(ip, offset, len, ac, did_zero);
 	if (error)
 		return error;
 
@@ -1042,7 +1043,7 @@ xfs_collapse_file_space(
 
 	trace_xfs_collapse_file_space(ip);
 
-	error = xfs_free_file_space(ip, offset, len, ac);
+	error = xfs_free_file_space(ip, offset, len, ac, NULL);
 	if (error)
 		return error;
 
diff --git a/fs/xfs/xfs_bmap_util.h b/fs/xfs/xfs_bmap_util.h
index c7b48b260..b70a07350 100644
--- a/fs/xfs/xfs_bmap_util.h
+++ b/fs/xfs/xfs_bmap_util.h
@@ -63,7 +63,7 @@ enum xfs_alloc_file_space_mode {
 int	xfs_alloc_file_space(struct xfs_inode *ip, xfs_off_t offset,
 		xfs_off_t len, enum xfs_alloc_file_space_mode mode);
 int	xfs_free_file_space(struct xfs_inode *ip, xfs_off_t offset,
-		xfs_off_t len, struct xfs_zone_alloc_ctx *ac);
+		xfs_off_t len, struct xfs_zone_alloc_ctx *ac, bool *did_zero);
 int	xfs_collapse_file_space(struct xfs_inode *, xfs_off_t offset,
 		xfs_off_t len, struct xfs_zone_alloc_ctx *ac);
 int	xfs_insert_file_space(struct xfs_inode *, xfs_off_t offset,
diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f55a2de84..2f97cfbb3 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -1437,7 +1437,8 @@ xfs_falloc_write_zeroes(
 	int			mode,
 	loff_t			offset,
 	loff_t			len,
-	struct xfs_zone_alloc_ctx *ac)
+	struct xfs_zone_alloc_ctx *ac,
+	bool			*did_zero)
 {
 	struct inode		*inode = file_inode(file);
 	struct xfs_inode	*ip = XFS_I(inode);
@@ -1472,7 +1473,7 @@ xfs_falloc_write_zeroes(
 	 * already-written blocks here; it skips holes and unwritten extents, so
 	 * unallocated/unwritten edge blocks are left for the allocation below.
 	 */
-	error = xfs_free_file_space(ip, offset, len, ac);
+	error = xfs_free_file_space(ip, offset, len, ac, did_zero);
 	if (error)
 		return error;
 
@@ -1523,7 +1524,8 @@ xfs_falloc_zero_range(
 	int			mode,
 	loff_t			offset,
 	loff_t			len,
-	struct xfs_zone_alloc_ctx *ac)
+	struct xfs_zone_alloc_ctx *ac,
+	bool			*did_zero)
 {
 	struct inode		*inode = file_inode(file);
 	struct xfs_inode	*ip = XFS_I(inode);
@@ -1538,9 +1540,9 @@ xfs_falloc_zero_range(
 		return error;
 
 	if (xfs_falloc_force_zero(ip, ac)) {
-		error = xfs_zero_range(ip, offset, len, ac, NULL);
+		error = xfs_zero_range(ip, offset, len, ac, did_zero);
 	} else {
-		error = xfs_free_file_space(ip, offset, len, ac);
+		error = xfs_free_file_space(ip, offset, len, ac, did_zero);
 		if (error)
 			return error;
 
@@ -1631,18 +1633,26 @@ xfs_falloc_needs_zoned_resv(
 			 FALLOC_FL_COLLAPSE_RANGE));
 }
 
+enum xfs_falloc_sync {
+	XFS_FALLOC_SYNC_NONE,
+	XFS_FALLOC_SYNC_LOG,
+	XFS_FALLOC_SYNC_DATA,
+};
+
 STATIC long
 __xfs_file_fallocate(
 	struct file		*file,
 	int			mode,
 	loff_t			offset,
 	loff_t			len,
-	struct xfs_zone_alloc_ctx *ac)
+	struct xfs_zone_alloc_ctx *ac,
+	enum xfs_falloc_sync	*sync)
 {
 	struct inode		*inode = file_inode(file);
 	struct xfs_inode	*ip = XFS_I(inode);
 	long			error;
 	uint			iolock = XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL;
+	bool			did_zero = false;
 
 	xfs_ilock(ip, iolock);
 	error = xfs_break_layouts(inode, &iolock, BREAK_UNMAP);
@@ -1677,7 +1687,7 @@ __xfs_file_fallocate(
 
 	switch (mode & FALLOC_FL_MODE_MASK) {
 	case FALLOC_FL_PUNCH_HOLE:
-		error = xfs_free_file_space(ip, offset, len, ac);
+		error = xfs_free_file_space(ip, offset, len, ac, &did_zero);
 		break;
 	case FALLOC_FL_COLLAPSE_RANGE:
 		error = xfs_falloc_collapse_range(file, offset, len, ac);
@@ -1686,7 +1696,8 @@ __xfs_file_fallocate(
 		error = xfs_falloc_insert_range(file, offset, len);
 		break;
 	case FALLOC_FL_ZERO_RANGE:
-		error = xfs_falloc_zero_range(file, mode, offset, len, ac);
+		error = xfs_falloc_zero_range(file, mode, offset, len, ac,
+					      &did_zero);
 		break;
 	case FALLOC_FL_UNSHARE_RANGE:
 		error = xfs_falloc_unshare_range(file, mode, offset, len);
@@ -1695,7 +1706,8 @@ __xfs_file_fallocate(
 		error = xfs_falloc_allocate_range(file, mode, offset, len);
 		break;
 	case FALLOC_FL_WRITE_ZEROES:
-		error = xfs_falloc_write_zeroes(file, mode, offset, len, ac);
+		error = xfs_falloc_write_zeroes(file, mode, offset, len, ac,
+						&did_zero);
 		break;
 	default:
 		error = -EOPNOTSUPP;
@@ -1703,7 +1715,7 @@ __xfs_file_fallocate(
 	}
 
 	if (!error && xfs_file_sync_writes(file))
-		error = xfs_log_force_inode(ip, false, NULL);
+		*sync = did_zero ? XFS_FALLOC_SYNC_DATA : XFS_FALLOC_SYNC_LOG;
 
 out_unlock:
 	xfs_iunlock(ip, iolock);
@@ -1715,7 +1727,8 @@ xfs_file_zoned_fallocate(
 	struct file		*file,
 	int			mode,
 	loff_t			offset,
-	loff_t			len)
+	loff_t			len,
+	enum xfs_falloc_sync	*sync)
 {
 	struct xfs_zone_alloc_ctx ac = { };
 	struct xfs_inode	*ip = XFS_I(file_inode(file));
@@ -1737,7 +1750,7 @@ xfs_file_zoned_fallocate(
 	error = xfs_zoned_space_reserve(mp, count_fsb, XFS_ZR_RESERVED, &ac);
 	if (error)
 		return error;
-	error = __xfs_file_fallocate(file, mode, offset, len, &ac);
+	error = __xfs_file_fallocate(file, mode, offset, len, &ac, sync);
 	xfs_zoned_space_unreserve(mp, &ac);
 	return error;
 }
@@ -1750,6 +1763,8 @@ xfs_file_fallocate(
 	loff_t			len)
 {
 	struct inode		*inode = file_inode(file);
+	enum xfs_falloc_sync	sync = XFS_FALLOC_SYNC_NONE;
+	long			error;
 
 	if (!S_ISREG(inode->i_mode))
 		return -EINVAL;
@@ -1762,8 +1777,22 @@ xfs_file_fallocate(
 	 * completely full file system.
 	 */
 	if (xfs_falloc_needs_zoned_resv(XFS_I(inode), mode))
-		return xfs_file_zoned_fallocate(file, mode, offset, len);
-	return __xfs_file_fallocate(file, mode, offset, len, NULL);
+		error = xfs_file_zoned_fallocate(file, mode, offset, len,
+						 &sync);
+	else
+		error = __xfs_file_fallocate(file, mode, offset, len, NULL,
+					     &sync);
+	if (error)
+		return error;
+
+	switch (sync) {
+	case XFS_FALLOC_SYNC_DATA:
+		return xfs_file_fsync(file, offset, offset + len - 1, 0);
+	case XFS_FALLOC_SYNC_LOG:
+		return xfs_log_force_inode(XFS_I(inode), false, NULL);
+	default:
+		return 0;
+	}
 }
 
 STATIC loff_t
-- 
2.53.0

