Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582764;
	b=ABmQCRW5UImNlEWB5npmYcI1lABcwhdhoaAhczMaqQhAl5kiU8K78mNgWR1udZHetr5K
	 FfdTUt50GIYqg4g4pw4bz9dd3q/ItiUV+xctIm2W1tdM0fpj1wd7Iuli5zBNnwwCrSNre
	 fOhNrZ94BZ8MjGTMviCRlt9rBQ+TJA2JRb+hPdS19iOGsB12YYoq6JfZJCRQJ1UDQag9N
	 y3qiM9zX41HO6DqOUK2i3SnON06SkRAIrKljGSNbzgfoHq9BINkS9wRueA8D1NKV8mHNM
	 jbZj7coIX5mjoYPjwV4wpl8c9dxKt1FAALJdk77mxBpey00vn6bhIcy+jVkVnxur8nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fuD2sd8I/UlQINzu5zaNoBfhn+odadwBFBWhIIvicIc=;
	b=H6iSDkPBxpf/s+tCXwLgmYHiz/m32QR7A9ZB6rH9FA9aRj+/SCFo8FvbFgQ9Wr2gTuBI
	 51PEDsVk+ynLXESN3TVtkEV+JNwHIBsIWOcmm8YeZ1dF66gK28HwAPmGNe+DmpMRgQ75k
	 8jOISaU1a8xRXrxNJl/WNFfFd0Z4/cGuzVE1EjU+szJH4ZEWI/CCK38xLL49I4yuW3IPG
	 upIS+LnLiKhf7UhrL0LEd1Tfe1qSHLvAgUZ0eMER44T5FMRtRG0+IA/wGGIGtBaONy+Zx
	 kJytzCY1RfLUEOKr6JVD5CQvxjGTD9cee5IroLjRIF0O3Vg3vAOEvARrZviPIP6da7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGh1dSE8;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6170606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6170606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGh1dSE8
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so804632b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582763; x=1798187563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fuD2sd8I/UlQINzu5zaNoBfhn+odadwBFBWhIIvicIc=;
        b=CGh1dSE8U3YjpnFQWteWwKxKlTKeU36ehCTypq1LkSNYz3yOjAn7mlmJhuA+BqFR2e
         tsckxiEEUu+yLr+afHhtNj2V1mCtmI4S/hKxoY3jUNgvJPyblSqNe2qSIcBcDzdARaTB
         PxlWehfWHdQJk7jIxXfZu0/I46c/jUgP6ws5apWVrgiv8QVPpYlixxK1nApNqWagBJSD
         8560mAZhbK0xsqP8eAKzJCiSz5Jn8pEQauY+bX/PxI3uzAP+4p2D9lYb1r5o1sqcTfAD
         5yFWIfxvZNILorP8JrVIZ3bfyC9nAw5F+DI80ArtcLF1UPVERC9tbctc0+Di3o5XgCKt
         ipgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582763; x=1798187563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fuD2sd8I/UlQINzu5zaNoBfhn+odadwBFBWhIIvicIc=;
        b=Rc55djCRaEd5UrVm3ueLqDsduCniXwgRV1MPVukFuomJI0rzKSj8G8CCk/4+uudsqz
         sbMua9LVr1B+urbYzYArzs4U9RK5zQk9xQ9UOGPozvssU+4YSedNuIVQo0MeTd2VG1Ji
         7KrImIRzrS1DlXto0dLWp+wqQKzQdPq80gw2ZMT/rCChc3scwjAjvZa30gPxeiE9SMF5
         ZEwKP3fJfV4xtAi54oqYN0gohELdbTQCpQFjCANJZk5PrqCmRq2+/+nVp4trVOWkE6Up
         WUI38xed2lGKb+4CAaej+WeOhr0QTNV5Y4ypPSFC/dMdguPN47jjOU9ulVRhcKvlxip5
         zLwg==
X-Gm-Message-State: AB4q+uFDttS5XBStZVmy5cp+YYfD18CDHA9pnqqGxb9sNFdh3isuIHRc
	JUB+1IIkqFvawr+iOKFIb9RxLRRXOutEbVQJbg+K6X6LF/UD+CG9r2iJ
X-Gm-Gg: AZFdTZeeOWvzHQNcZ+GnUgMODACadOdsQ/9Hhs5/aaCAnGxszmuMNjaprnKiEtwCfrt
	d68nDDi51lcFgEPoMbVvVdHVYUtF8fwpa/uBGKt3kgIigqcueeDIdc/DwQqkhTgBw2T6odtHpw0
	OAiNDcKFTCt17HUs6adx8N8saEca4ptZLdxlXjHI3TxUiSLjtipgCY6MOBazPVuQjmRiK9CgykZ
	7lVYK7uyyB8bG8TxqOmP/+aHX/UDeINwlLNcTJmycPNtM6L8//6HrMkBkv15+NVGm4TndKdB9+C
	6/3Pyyv6jKMBcmfMbOdz3bfOkzX6KBGqIIevNXQBlKy9CTAbslMAo5pRegxQFj1Ld3lwD8QUTde
	vXOewN/2zmvnZcpmmCfZMNHIHm0jCVFeNpbps8jzCl2ryGfQk7+TKdeWgrogpsh7z2pSIb0VtEM
	1qQifNkZj/JvqqOKPtpiiBdbaHXbw4qVaWMCOwsoU0dNk9uED9y4Gy8Klam3JSpyyQ8OuqCTp4i
	LfqmmT6PdIXG20kkIAT5+vOsj5lK66gWjuZ9jTK48e8vtfKxpwH9tdidGVfj9GENcz7FHg3qwit
	tFv6tQiz/WjQsY9cT9az0dpXDKdEbgdWeK8g8nJYK06WParEC/X6YEA+IBsSl9sN5fmEuWrJvn/
	CzjlHet1vug==
X-Received: by 2002:a05:6a00:847:b0:8f2:3ad8:43dc with SMTP id d2e1a72fcca58-8f23ad8446fmr252827b3a.24.1797582762846;
        Fri, 18 Dec 2026 00:32:42 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm10718065b3a.50.2026.12.18.00.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:42 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 16:32:31 +0800
Message-ID: <20261218083232.251194-2-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218083232.251194-1-r772577952@gmail.com>
References: <20261218083232.251194-1-r772577952@gmail.com>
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

When creating a new file or directory, gfs2_create_inode() allocates a
dinode block via alloc_dinode() and inserts the new inode into the
inode hash table keyed by its block address, retrying unconditionally
on -EBUSY:

	if (error == -EBUSY)
		goto retry;
	if (error)
		goto fail_gunlock2;

If a corrupt resource group bitmap marks a live dinode block (such as
statfs, rindex, quota, root, or an open-unlinked file) as
GFS2_BLKST_FREE, gfs2_alloc_blocks() hands out that live block address
and marks it allocated.  insert_inode_locked4() then finds the live
inode still hashed, drops its temporary reference, and returns -EBUSY.

Given a corrupted image, gfs2_create_inode() then spins forever while
holding inode_lock(dir) and the exclusive directory glock.  Concurrent
lookups block forever in gfs2_permission().

Check the inode hash table locklessly with find_inode_rcu() under
rcu_read_lock() in gfs2_alloc_blocks() when allocating a dinode, before
gfs2_alloc_extent() modifies the bitmap.  While the exclusive resource
group glock is held and the block is still GFS2_BLKST_FREE, a live
cached inode proves bitmap corruption.

Under inode->i_lock, skip unhashed inodes (to stay safe against
iget_failed()) and inodes with I_NEW, I_CREATING, I_FREEING, or
I_WILL_FREE so concurrent lookups, failing creates, and evictions are
unaffected; on a live collision, jump to rgrp_error to mark the
resource group read-only and return -EIO without touching the bitmap.

Also defer gfs2_cancel_delete_work(io_gl) and io_gl->gl_no_formal_ino
assignment in gfs2_create_inode() until after insert_inode_locked4()
succeeds, and yield with cond_resched() on transient -EBUSY retries.

Fixes: 4ec3c19d058f ("gfs2: Handle -EBUSY result of insert_inode_locked4")
Closes: https://lore.kernel.org/lkml/CANypQFZ_xTpeMAMNh_yQBsyEMvGYEQ-NeHv=tGghj3LHpR=muA@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/inode.c | 10 +++++++---
 fs/gfs2/rgrp.c  | 36 +++++++++++++++++++++++++++++++++++-
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index 75fb1a0c9142..b8a06007e62e 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -18,6 +18,7 @@
 #include <linux/iomap.h>
 #include <linux/security.h>
 #include <linux/fiemap.h>
+#include <linux/sched.h>
 #include <linux/uaccess.h>
 
 #include "gfs2.h"
@@ -845,16 +846,19 @@ static int gfs2_create_inode(struct inode *dir, struct dentry *dentry,
 	error = gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_iopen_glops, CREATE, &io_gl);
 	if (error)
 		goto fail_dealloc_inode;
-	gfs2_cancel_delete_work(io_gl);
-	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
 
 retry:
 	error = insert_inode_locked4(inode, ip->i_no_addr, iget_test, &ip->i_no_addr);
-	if (error == -EBUSY)
+	if (error == -EBUSY) {
+		cond_resched();
 		goto retry;
+	}
 	if (error)
 		goto fail_gunlock2;
 
+	gfs2_cancel_delete_work(io_gl);
+	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
+
 	error = gfs2_glock_nq_init(io_gl, LM_ST_SHARED, GL_EXACT | GL_NOPID,
 				   &ip->i_iopen_gh);
 	if (error)
diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
index 3ac751eea055..0aed7f614d0b 100644
--- a/fs/gfs2/rgrp.c
+++ b/fs/gfs2/rgrp.c
@@ -15,6 +15,7 @@
 #include <linux/prefetch.h>
 #include <linux/blkdev.h>
 #include <linux/rbtree.h>
+#include <linux/rcupdate.h>
 #include <linux/random.h>
 
 #include "gfs2.h"
@@ -2410,6 +2411,33 @@ static void gfs2_set_alloc_start(struct gfs2_rbm *rbm,
 	}
 }
 
+static int gfs2_inode_in_cache_test(struct inode *inode, void *data)
+{
+	u64 no_addr = *(u64 *)data;
+	bool live;
+
+	if (GFS2_I(inode)->i_no_addr != no_addr)
+		return 0;
+
+	spin_lock(&inode->i_lock);
+	live = !inode_unhashed(inode) &&
+	       !(inode_state_read(inode) &
+		 (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE));
+	spin_unlock(&inode->i_lock);
+	return live;
+}
+
+static bool gfs2_inode_in_cache(struct super_block *sb, u64 no_addr)
+{
+	bool found;
+
+	rcu_read_lock();
+	found = find_inode_rcu(sb, no_addr, gfs2_inode_in_cache_test,
+			       &no_addr) != NULL;
+	rcu_read_unlock();
+	return found;
+}
+
 /**
  * gfs2_alloc_blocks - Allocate one or more blocks of data and/or a dinode
  * @ip: the inode to allocate the block for
@@ -2451,8 +2479,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64 *bn, unsigned int *nblocks,
 		goto rgrp_error;
 	}
 
-	gfs2_alloc_extent(&rbm, dinode, nblocks);
 	block = gfs2_rbm_to_block(&rbm);
+	if (dinode && gfs2_inode_in_cache(sdp->sd_vfs, block)) {
+		fs_warn(sdp, "dinode block %llu already in inode cache\n",
+			(unsigned long long)block);
+		goto rgrp_error;
+	}
+
+	gfs2_alloc_extent(&rbm, dinode, nblocks);
 	rbm.rgd->rd_last_alloc = block - rbm.rgd->rd_data0;
 	if (!dinode) {
 		ip->i_goal = block + *nblocks - 1;
-- 
2.43.0

