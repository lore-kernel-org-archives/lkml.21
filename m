Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208251;
	b=a48GpjRSSWzQdgdn+cROeV8ewX3DDUtM/jDbKssaAEMBddsPWSv8FGB0KTfNMSXy+34b
	 XRvkJMObq/N97yGD/mj5VIHdZS7kNkpvkBH1fGAibnZEj4uGBtKLjR3BuZ4j8uo9t50NQ
	 sma19ogFXMKqJLaOXksFQwPPUTKLhhSynu/JJH4LLSOQ45hB3CtYRGPU1HqBgVU3A+yUg
	 OWOsZeiNNR/PU63YjT/r2D4YpLEFHEK7XTDUSXassiGd5EmqlBJ01q2VKBAR3NedAQBPo
	 RqUVj+ct4v9e6hz66BOwbSk9Ni3k1Ieg7H4mx3k7gNItr+AKEvmmnoLNDWaVi5NTHVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=G0dxyV5bn8YtXk7/6VWkbUr0NVAFaLo7qKNS1O8Kt3o=;
	b=HhUoe9p+VJmT/oXE/8nPKcMhevCFF44jVgiqkltu6HJv3P2ShJh2DqY2QF3vSaOTKyUe
	 YSu1lxEn2lRAEfC8rj//wIeKmL/rVSKJHRtcEp27ETaUMtmrNTrJCHajPP5IOeN72w5PD
	 n8a5cfljCpQlOJ+qRzZsuehvULAn/E+Z/Jt+joD7RAFZFnaJ/EE/q/QVrhX3nbQSWvQ3N
	 gP/w3TNwSwM1HtPy0mK9i3XWo5D87wElo5hxbSYKsXiAVAeAOC5vuZqArw7lUf5Si8zyw
	 Hrluib3gLLwVnnXzYErnm8ZSsMALgxoCoEUyulUWA79Qudf1S7qep5R4FbNwcFa7UGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQFiQp8s;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41434606A687
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41434606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQFiQp8s
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so16916377a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796208248; x=1796813048; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G0dxyV5bn8YtXk7/6VWkbUr0NVAFaLo7qKNS1O8Kt3o=;
        b=VQFiQp8s0R5pky2+0DPGqVeOG5yihqITUkZC1Zw8G92SvF1Jemv+srKBWXkwQQO8mi
         zIOE75TDuuvu5tqXMAwMT1UlB3uNWuzYU1bYQZZE1+ELi3hE8zz5J2xnkfcZZuD7llR9
         YOXpnZW/gUkSGLtwUOp/8oFTWnukDExUQOVhltNt0h7zmtTg0MWfrD5zZl25QXTrrkUy
         N8onL0QjR0UbWH+Pwajuo2SRZ75hvHZxN9+IpDhlclDiylGpDXFECrOnyZhxZj6n7w1u
         er+xrGkDVeOqAc7U+TrVIZKe74i5OF7kwv0oq9fCu/ac09LuiN6Gkss9DWWjXtCUafuS
         TVLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208248; x=1796813048;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0dxyV5bn8YtXk7/6VWkbUr0NVAFaLo7qKNS1O8Kt3o=;
        b=bxVIWaW7WzS5Y5rlh8MX0v50AVZlInp4BljeKGhc6X5l6GOjvDeWB1UWqlXdwgfR2d
         kiYwdn3cBnTRonfjjyEymhqgVfJR4rRv2Hy1cWMbgZeHWPgRMVFFbIPvrMtSTA//6lzW
         ljTvoiCwtCLHWKFdALUF2YhJVRMZXHqG4/UFyfEObpe0nO+sRwCZ8lSJzVya0nvNuEt/
         XJSq69P5qy/XY3GLjICN37SURW3G2p3p+EqqbN5J8V857nMyy391ax+ZdM7jPMpusIL1
         yc0nozGvbljiOxXoKcysE80cDvyN5qT2aSwPoeZAL9AyZP/4xNSVYu1Cv7Mb+GHQejzJ
         3QJQ==
X-Gm-Message-State: APuU4Z+cd+Z0Sr6JuHNIXuc/S4+qmX2wgrstAqwAo+4dB+V3Oh37P+0T
	Z7zDc3qkclWHpkd2mGV1Qp9cy+PZaDMApdW1fjpkH390zEqIeHLO/OD8
X-Gm-Gg: AZFdTZdnboLFkXTrG3hpxxTl3UQ4BP1M9H6ekbXfvk+EmRLF+YCdag74eorhgQZZ2Cz
	wNW9nf+XMj7UBNleXNEUs09XaOZsCxV7hltgJVVM/EmhLhRf0FeiTRyBkRY/POO7fpdh83xlmMO
	HW1IrkvANl+z+QUl5zNaUfvblIP1mFrhSkTtierNKpHZq+THe9Pum4KV8rsy1RT+ljQoII+fEzG
	vdZEOMph2Zh3l8jBnlDOxCYsrb5maEZy58LeiiGNFgAuMntms3yIlpSrF9YWditbNG4tsHTmcwW
	Ci1xVr75iQXI1oqVTiiwGy2Us9mr1xKFGSA8sWGCRIbUXN1n8UySGH1vHoejz+zcecXkmN2h3S/
	5ECO9eOvdH0h4BuaXNoSrsv0pQWzp0Mt6qGSW7ioT1WwAvvKqoX67ki4OcSjFE7TC2bh1mDml3+
	0aCxfkmXo2a4HkDEEhgKeWtOe7AlGt2LbVEnhhemcMJTUBMuEINDJZJm91dPfHea5e5N2ZnV/6h
	YLHH0Euuwbr1oppXo6gEneCNiXMbsVHzBck1TTCpoSWe0xGvo3FlQfcphj5FtFUrh5qnOWfst+M
	3sbATGYSSx7DeYT+I+MQlgeKW8NtxwKkvq/ByNqGg/8aNbEy
X-Received: by 2002:aa7:d58b:0:b0:6aa:e44a:ae9e with SMTP id 4fb4d7f45d1cf-6ba1f76f20bmr22403535a12.1.1796208247382;
        Wed, 02 Dec 2026 02:44:07 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109b55sm15664857a12.32.2026.12.02.02.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:44:07 -0800 (PST)
Date: Wed, 2 Dec 2026 11:44:01 +0100
From: Bartosz Chronowski <immersa.bartosz.chronowski@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>, 
	jfs-discussion@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org, kees@kernel.org, yun.zhou@windriver.com, 
	syzkaller-bugs@googlegroups.com, syzbot@lists.linux.dev
Subject: [PATCH v2] jfs: reject inconsistent aggregate metadata
Message-ID: <odmj36iktthfauso6sxragkluqy4sxgasldcjf2ybpwsvse6lf@gywfsr6pivyh>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Mounting a crafted JFS image can trigger a kernel BUG in txLock(),
causing a denial of service. Two images for this report contain
different inconsistent aggregate metadata that passes existing checks.

In one image, the first dmap page records dp->start as 1792 although
its logical dmap boundary is 0. dbAllocNear() and dbAllocDmapLev()
use dp->start to form block numbers from free dmap leaves. dbAllocBits()
then sets a bit indexed by that block number. With the shifted start,
the bit can differ from the free leaf used to select the block, and an
already allocated block can be returned.

In the other image, aggregate inode-table entries for BMAP_I and
FILESYSTEM_I record filesets 2 and 16 instead of AGGREGATE_I.
diReadSpecial() accepts those values. diWrite() later passes the
fileset-map inode to txLock(), whose waitLock path invokes BUG() on a
lock collision when that inode's fileset is not AGGREGATE_I.

Check dp->start against the selected dmap boundary before allocation
and return -EIO on a mismatch. Also reject an aggregate special inode
whose fileset is not AGGREGATE_I before mount can use it. The dmap
checks were adapted from syzbot AI patch v7.

Reported-by: syzbot+a843f6ae2130a987d63b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a843f6ae2130a987d63b
Link: https://syzkaller.appspot.com/ai_job?id=922ceb61-4be2-4af9-b2fe-9977a2549134
Signed-off-by: Bartosz Chronowski <immersa.bartosz.chronowski@gmail.com>
---
Changes in v2:
- Rebased onto mainline 9437ee8b6cf6.
- Reject invalid fileset values in aggregate special inodes at mount;
  the existing dmap start guard alone missed a second txLock path.
- Clarify the two distinct malformed metadata paths.

Testing:
- On unpatched mainline, two syzbot C reproducers triggered the
  txLock BUG in 4/4 and 1/4 VMs, respectively.
- With this patch, neither triggered the target BUG in 4/4 VMs;
  each syz-crush run had an effective 270-second C-repro cap.
- Direct guest runs showed the aggregate inode image rejected at
  mount with -EIO and the other image rejected by the dmap check.

v1: https://lore.kernel.org/all/b63dd8ae-464b-40d7-bbb8-031cfdc90909@mail.kernel.org/
 fs/jfs/jfs_dmap.c | 25 ++++++++++++++++++++++++-
 fs/jfs/jfs_imap.c |  5 +++--
 2 files changed, 27 insertions(+), 3 deletions(-)

diff --git a/fs/jfs/jfs_dmap.c b/fs/jfs/jfs_dmap.c
index a841cf21da7d..9bdbc55d8f90 100644
--- a/fs/jfs/jfs_dmap.c
+++ b/fs/jfs/jfs_dmap.c
@@ -98,6 +98,9 @@ static int blkstol2(s64 nb);
 static int cntlz(u32 value);
 static int cnttz(u32 word);
 
+static bool db_validate_dmap(struct super_block *sb, const struct dmap *dp,
+			     s64 expected_start);
+
 static int dbAllocDmapBU(struct bmap * bmp, struct dmap * dp, s64 blkno,
 			 int nblocks);
 static int dbInitDmap(struct dmap * dp, s64 blkno, int nblocks);
@@ -886,6 +889,12 @@ int dbAlloc(struct inode *ip, s64 hint, s64 nblocks, s64 * results)
 
 		dp = (struct dmap *) mp->data;
 
+		if (!db_validate_dmap(ip->i_sb, dp,
+				      blkno & ~(s64)(BPERDMAP - 1))) {
+			release_metapage(mp);
+			goto read_unlock;
+		}
+
 		/* first, try to satisfy the allocation request with the
 		 * blocks beginning at the hint.
 		 */
@@ -1902,7 +1911,9 @@ dbAllocCtl(struct bmap * bmp, s64 nblocks, int l2nb, s64 blkno, s64 * results)
 			return -EIO;
 		dp = (struct dmap *) mp->data;
 
-		if (dp->tree.budmin < 0) {
+		if (dp->tree.budmin < 0 ||
+		    !db_validate_dmap(bmp->db_ipbmap->i_sb, dp,
+				      blkno & ~(s64)(BPERDMAP - 1))) {
 			release_metapage(mp);
 			return -EIO;
 		}
@@ -2134,6 +2145,18 @@ static int dbAllocDmap(struct bmap * bmp, struct dmap * dp, s64 blkno,
 	return (rc);
 }
 
+static bool db_validate_dmap(struct super_block *sb, const struct dmap *dp,
+			     s64 expected_start)
+{
+	if (le64_to_cpu(dp->start) != expected_start) {
+		jfs_error(sb, "corrupt dmap page: start %lld expected %lld\n",
+			  (long long)le64_to_cpu(dp->start),
+			  (long long)expected_start);
+		return false;
+	}
+
+	return true;
+}
 
 /*
  * NAME:	dbFreeDmap()
diff --git a/fs/jfs/jfs_imap.c b/fs/jfs/jfs_imap.c
index b84ba4d7dfb4..033f3352a114 100644
--- a/fs/jfs/jfs_imap.c
+++ b/fs/jfs/jfs_imap.c
@@ -456,8 +456,9 @@ struct inode *diReadSpecial(struct super_block *sb, ino_t inum, int secondary)
 	dp += inum % 8;		/* 8 inodes per 4K page */
 
 	/* copy on-disk inode to in-memory inode */
-	if ((copy_from_dinode(dp, ip) != 0) || (ip->i_nlink == 0)) {
-		/* handle bad return by returning NULL for ip */
+	if ((copy_from_dinode(dp, ip) != 0) ||
+	    JFS_IP(ip)->fileset != AGGREGATE_I || (ip->i_nlink == 0)) {
+		/* reject an invalid special inode */
 		set_nlink(ip, 1);	/* Don't want iput() deleting it */
 		iput(ip);
 		/* release the page */

base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.43.0

