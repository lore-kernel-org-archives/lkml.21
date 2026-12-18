Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572732;
	b=lwP+iWuNswt4hDi4lAvRoLorC2fwIrUKoEBERdnARqJiDhVCBwfto5thHFvwf+EL4dJa
	 DMSkc2AkCY2TOu6303Y0G6OL1IrJBT6bznlSNVZkuTje5YfszXBbgQrRXVoK/9kLtAqcc
	 Syzs3bRk2nJ+5tTNIKSyvweC/arvZjrAUCKP/SfFbSFBROLiGnI/2nhOySvH/ZEPjFZHF
	 FAgMsVgo7jYH4U1dKEslSVy0l1HPISzMDRFAJuZMy+/XWoRpP+cHF+nV1whmD78dhdDva
	 P80BNnJcRURJ/EfPxbyIeq0Qk/v7eCyiI9frS/gl2lup+4NyNOQSOV7FpzuLzbUukDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ToScl3+YyHRgevB3l7N/GLWQCTkQaXWygz3cRTYaVg=;
	b=Q+CX9bQeJo7DR8vuDkTAYDwRiUmZSdI8ZkmZsLuzFXPnyP1WW6PGHXEJrcCoDSVW/evf
	 v0//GUM9iRJWjgORu9IVpqQYMovgux6JO8ojihVm0HbJC2NaDWTBOPFbqGk8xwXnL1Kdf
	 Oier9jg+yUVjLZfrGIqIqDGWeZpSS3H163FMRtn+xl4cywKySTWoefXQM6lvW79QUKmT7
	 ryk7V6otT8dpJg3gnYqKN1dS7PteCRDj0xaGMN72QxS4fz5vxsSxgcjdyeIZUUpc0qBYd
	 ot8VfIUkfPG3R1YUah9u9IBwF2LSfnXSLWSL9H8wouG3wQ6EhhKAGONFFFRQwzoxZTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x23tuZCk;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4E8606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4E8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x23tuZCk
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so1416309a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572731; x=1798177531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ToScl3+YyHRgevB3l7N/GLWQCTkQaXWygz3cRTYaVg=;
        b=x23tuZCkJa8tSuafPGUC8Nx56Suz6WM1eflIjkrs3xrFyjLihtATt1l9i37/TWnxLc
         k6V6xoXdGJ7YjCpjT+1jL3mFx5Opy0uTQ5NpBVxakn4tMAAV/FLL446org8OfriCvyWE
         UNxrw9n3qu2oRPyT6Kby90eFuoTCEcJLHMDv80jER18IH8Jlt4MuCKlYoviVNLbX132h
         RFGkTDknFcKhcBxs2Pc3WdcEPvI7I8s9u9jqIv3oKgHU1CMkR7wpmHk+djftnenCoVTR
         +Bs5ZZxwohpG8far+7x0WLqNWuBSjLcFYbxlI0unGOCuvqSEMiOAC/ULKTqY2Z6Q6Dc1
         6OHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572731; x=1798177531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ToScl3+YyHRgevB3l7N/GLWQCTkQaXWygz3cRTYaVg=;
        b=CN8w3zGudz8yoO2RCFLVgXvJYIiTHNO+Frl0rB4Q4mYoJ/aVyrt0BA527hq6wVJMvS
         VBQx4DGsTd0OVbvlsFk0smmY6/oXvSn5Ms8nmPKiSCGEfkEE9OPM+V/DqxZf1Rjk5URZ
         kSgbePScPcne/mdGuM7Xy/z9/LkuulvyC6cAfzoX1OS+NrFWN2MXZUgq93BpuU7hqq4v
         lYRHzvV6GV8nuUw7nKEGoaMsgwSH+n4rGI++YtRj0updhOL2LbCYx8JabUB/mKAcnKIL
         wvJgIKCpiyGafvXgJmaxbsUnEoZFzrOdrH/xvvcS2iLDBmhFSmrF1SgDJcMbtAaOZXLF
         Q5tA==
X-Gm-Message-State: AB4q+uFsynkICyhFiDmtU/B6YHKMak2KbqA6vdV+K+bTuvCpsawh4CU7
	gocjw1EQI54kinmjuiimQkBEKSlwpFkGam6L4Bz9QI582zispiY2RliY
X-Gm-Gg: AZFdTZd41uXazJXDFpXloCENanzdQoH5bN66WMX8zGUPzw17IXL3wFfAywWfSGO1+B8
	oOCk3t7xT3kLfYsFlhU/ZIeO46gszrVakkhmki4o6LtmL7cUQ71wvlRm8BHLHznI/M7gjz4cnhK
	f4Uf/IZxiTTsTVtUsQzPr72TVbH/DPTS5ELc/PRpT7NtBAoNbXogIytuh2DijLYItRz5m3fgvjJ
	nqsJ5gscTVT3Gj7/5N4HIbwH02UWccPZOLJnNR6raKJh0oPZtsQDRxK3CQkKbIyzrA1rgV1a1QU
	w4aX7Ws6sOsyM7xB7yLPumIKpqVWYXcvUiAgNxoM7XhJ9TR9BVymoHhDY6QHQiA/wciFpHnlQQX
	IgmNjS4d9chpNa2YDSqHv4eo712C2Jo1w7KXXcApJF34SpWVHLpn2o+8QkPQsbT8GOh3b7vbWc+
	oJ8i9LA1IujIb5XMgLW7BEawQCueanVASzzoJOp/K7/fPqQkCVvnRfaKwoHiB2oO+a1I7BxrbZd
	BA2yx4tnhkBpEE+V/kpXh01+UhhjSkFq5qItnZR3NZg4OaBwQ2d5tsuskSplAdtatcbZXAXGmKf
	AOQQG/AUVo838y8Nr+n9luXb7TtYlnDuW8npmVnnX7x3UwDu0Oy8vkqTmtE3rl82APza+UZEbOi
	uCD6twwzl
X-Received: by 2002:a05:6a21:6116:b0:408:d8f0:5424 with SMTP id adf61e73a8af0-42b4640f34cmr1151127637.68.1797572731242;
        Thu, 17 Dec 2026 21:45:31 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm7813076a12.23.2026.12.17.21.45.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:45:30 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 13:45:19 +0800
Message-ID: <20261218054520.84792-2-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218054520.84792-1-r772577952@gmail.com>
References: <20261218054520.84792-1-r772577952@gmail.com>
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

Check the inode hash table with find_inode_nowait() in
gfs2_alloc_blocks() when allocating a dinode, before
gfs2_alloc_extent() modifies the bitmap.  While the exclusive resource
group glock is held and the block is still GFS2_BLKST_FREE, a live
cached inode proves bitmap corruption.

Skip inodes with I_NEW, I_CREATING, I_FREEING, or I_WILL_FREE so
concurrent lookups, failing creates, and in-progress evictions are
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
 fs/gfs2/rgrp.c  | 35 ++++++++++++++++++++++++++++++++++-
 2 files changed, 41 insertions(+), 4 deletions(-)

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
index 3ac751eea055..a775d7fdac5b 100644
--- a/fs/gfs2/rgrp.c
+++ b/fs/gfs2/rgrp.c
@@ -2410,6 +2410,33 @@ static void gfs2_set_alloc_start(struct gfs2_rbm *rbm,
 	}
 }
 
+static int gfs2_inode_in_cache_match(struct inode *inode, u64 hashval,
+				     void *data)
+{
+	bool *found = data;
+
+	if (GFS2_I(inode)->i_no_addr != hashval)
+		return 0;
+
+	spin_lock(&inode->i_lock);
+	if (!(inode_state_read(inode) &
+	      (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE))) {
+		*found = true;
+		spin_unlock(&inode->i_lock);
+		return -1;
+	}
+	spin_unlock(&inode->i_lock);
+	return 0;
+}
+
+static bool gfs2_inode_in_cache(struct super_block *sb, u64 no_addr)
+{
+	bool found = false;
+
+	find_inode_nowait(sb, no_addr, gfs2_inode_in_cache_match, &found);
+	return found;
+}
+
 /**
  * gfs2_alloc_blocks - Allocate one or more blocks of data and/or a dinode
  * @ip: the inode to allocate the block for
@@ -2451,8 +2478,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64 *bn, unsigned int *nblocks,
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

