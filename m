Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827487;
	b=i9+Y3pGvZKAxHhr3ahDWqktoQ2bOSs8jB0ZlHtx3XvOayk8AJNvuAZXDPXI2qhB7Gweo
	 Ua/Svfhy/ytof88PWf5J//Q73cjxJ//9CtFDMAIXDzJtoCz0ISAH2htxvLNYBNu/6zjc9
	 p4p2x+ma8vac4x0z4gpkgu9C0YOwuWiIr1pcIenMHm7/cq1rzHXM+uTrz9NE8HhNuXgBT
	 2vmm/yf2lBwOmlbCbNDr2F4+Xg+VI4ovewynXK69V29yb8IlSmzd5fHWp86axLVuVbIvy
	 Go96jNnhasaao4SQ/UZsAdnr7tc8gTpglIEHGElUtjRbYEc6hLx4h/uPWnYSWQD8CzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lB0jN/B113r9EovEcf43NdJws12fwJ8WnAeSVo+3rKg=;
	b=U0lmC0p2kJhsTKLGnjlZuqt7HIOHbh5JPbt4/FsVnNa1mU2v4Zy20uYgdI32e25ZFUYG
	 +VIu/4qJ5uoGSenPbQ/10GalIkPu9XucKaaiM3b4Nd4v1u4wFSsww+xnXXputUz2PgPpd
	 MwqcSHoHWUkXKipqOAN+wFM4z0Xdx/34G28cooi4+Z/MumpmiOOi6mGCgOy/Ckyy2/QLv
	 wzagGf46YIt3FloNK020/nt0TG9Q6U1Mbsgs7Nn0aw0lenXbFgPcUkzSiNnZscTXUm+GN
	 Yulfle3vLf6yz6UU5QPp5M3+aBAvMiareHrPfYqTIS6oZh//0fbUcAtxI6CtA4Qejiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KhIueka/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49AB606A698
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49AB606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhIueka/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so30164575e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 10:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827483; x=1799432283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lB0jN/B113r9EovEcf43NdJws12fwJ8WnAeSVo+3rKg=;
        b=KhIueka/3Qcav56Zy+xsNNTY99dDsI1KNccfA0GZ+ZHss+tTmX5B2g0sr77LbKQHlZ
         +YofHCxUlNGA9IEMgEJb6A1bWTfJHsUIb3jBg49lWZH5Jpp/Grw9IQO6M3bqt4YmgTfe
         vt4JUHxGzMENlzXwoJYJh4Fz7fer2kmzR5zMTcYuY4TJEgt0J0X/rV7m4ywWLhi5zJk+
         D7bX4yYVzB90S5O5L+IXrBKJ3i4Q8+9p1XGMHZtAwBEyUD10C5skca0WQ4DYQPEViKyQ
         QAw2IusB4JyoXwl9EU8RUnck9JnLru/2p6RiNIExcvwZrzrf+sMobbM+c9i0OSRvIvm1
         Pzig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827483; x=1799432283;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lB0jN/B113r9EovEcf43NdJws12fwJ8WnAeSVo+3rKg=;
        b=LD1ss7bWh9VQTb5uLkIhciOrg/i4QiabVjnM1Qx3DCzQXXNJW56ZO5W7fvcoMBHN3A
         t3HAnWqqMii8ZXyozekDURaP63ZsIUdxN9VqGfRBOIHUakNUVlYWMKiaZoMEC+kR5OlR
         2R1RliHM3JuYWqHYPRmtIzfGoxvldjvTAvM104y5palj6qX8++jmDaJ3iwYBsfVJVeA5
         o6RdVyVSwqT+z01tVhd79+tt0j7d/Q2x53CL2VrsMvv+bsfMqV2KRP6d4YeIbzqLXMcj
         iDsmv81colFPiuD0TErP8jg1JNnU4DSoYVKf3UF+ZAWHBDK37IJoRFfucQ+OZYS5O06H
         dtQQ==
X-Forwarded-Encrypted: i=1; AL+hErEH+KLXMgrfNd0XkP5K7XXvbp8/7JFEZZR+vjgXUAQx3VdyO33qQ454Clqd7Wmx5TEOUPDnA9rvxKv1HbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGFWow7grd1t7XhYxZaY42rd55f4ekMLtGi4hUZ5OETqLQgw/U
	Ct/t8TeGzdRG1HBXa8aunScFx//RQhvmvbeWyptGDDrAk00pwv5FYPsv
X-Gm-Gg: AZFdTZeHzt+tUpwrL117nRiSyQZ4XPIMFyU+Vt0787pkI6ZjiOaTnT/hEj5yKN6xz87
	yP8T8/jBdB4DwpKiE8xiECJk6gZgQerSRSQzGjGNrp+66iY1Zicr8V/v5Jn1lLdCpNlXpjQxU+V
	Q0j2guT4rcxH250R9p+uSgQTroZ7jPlxQlO9+5r40DmccZnIP4/BxOe9O+aL/kW3bWr5Vt7O8ey
	llrW8Ho4CYk86wckun1avEdrwsE03ex5IicsjGyj9f7KTGqMYlablVDx7z3amyB6bL/zLAOwfCa
	wYcc3uEbHYzvV2EJ4HwV3LJeW/mFPwBT6rh5np6jTY83V71IEB3Sr/VsldP4aHRrC8n5Mxr2l+v
	0bsPVP77vhCQnbngemG1PnfjhBxouQPP7KtCqzIXvVpAfPu36J9xEqZSGc7FpPwOqsfgCNyagZ4
	iJzdHTHRneac2tqFnIw/GlMaOILwnNeyehB2lbO8n6ZCtLWGfFBrEZDxwRCC0SunMICpAtnFdUL
	qciGoj/K0B4ffW8OSHCa3LefSFfHdX2WMj2XjFiVNC73MFIt7BdBmUDGSZpwPaE9vDl/L6oIeS4
	o8CfyHNHBq1mk7xWnMR0mjnC2Khx2KqCSSwhuPKLk3fnrwNBl3uyB1cBRJHz3nQ=
X-Received: by 2002:a05:600c:c107:b0:4bd:c0ee:2035 with SMTP id 5b1f17b1804b1-4bdcf8bdd54mr391546795e9.30.1798827483196;
        Fri, 01 Jan 2027 10:18:03 -0800 (PST)
Received: from ADRIAN-PC.lan ([171.22.87.31])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm845248955e9.1.2027.01.01.10.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:18:02 -0800 (PST)
From: =?UTF-8?q?Adri=C3=A1n=20Garc=C3=ADa=20Casado?= <adriangarciacasado42@gmail.com>
To: agruenba@redhat.com
Cc: gfs2@lists.linux.dev,
	cucdylandeng@gmail.com,
	aisec@cuc.edu.cn,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Adri=C3=A1n=20Garc=C3=ADa=20Casado?= <adriangarciacasado42@gmail.com>
Subject: [PATCH] gfs2: check buffer status after waiting in gfs2_meta_ra()
Date: Fri,  1 Jan 2027 19:17:55 +0100
Message-ID: <20270101181755.515322-1-adriangarciacasado42@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224080916.3325498-1-cucdylandeng@gmail.com>
References: <20261224080916.3325498-1-cucdylandeng@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gfs2_meta_ra() waits for the first buffer in the extent via
wait_on_buffer(first_bh) and returns it unconditionally without
checking whether the read succeeded or whether the filesystem has
been withdrawn.

After a failed read I/O (such as reading past end of device on a
loop device), callers receive a non-uptodate buffer_head containing
stale or uninitialized data. In gfs2_quota_init(), this leads to
mark_buffer_dirty() being called on a non-uptodate buffer (triggering
WARN_ON_ONCE(!buffer_uptodate(bh)) in fs/buffer.c) and stale quota
entries triggering the !qd->qd_change assertion in gfs2_qd_dispose().

Check gfs2_withdrawn(sdp) before reading and replace
wait_on_buffer(first_bh) with gfs2_meta_wait(sdp, first_bh),
matching gfs2_meta_read()'s error handling (calling gfs2_io_error_bh()
only when a transaction is active and TR_TOUCHED). On failure, drop
the buffer reference with brelse() and return NULL.

gfs2_quota_init() already sets error = -EIO and checks if (!bh).
Update the other two callers to handle a NULL return properly:
- gfs2_dir_read_data(): set error = -EIO and jump to fail to avoid
  dereferencing a NULL bh in gfs2_metatype_check().
- gfs2_replay_read_block(): return -EIO when !*bh (and return 0
  otherwise); all callers already propagate non-zero errors.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Closes: https://lore.kernel.org/gfs2/20261224080916.3325498-1-cucdylandeng@gmail.com/
Signed-off-by: Adrián García Casado <adriangarciacasado42@gmail.com>
---
Notes:
- Build-tested with W=1 on x86_64 defconfig (CONFIG_GFS2_FS=m); no new
  warnings in meta_io.o, dir.o or recovery.o.
- scripts/checkpatch.pl --strict reports 0 errors, 0 warnings, 0 checks.
- C=1 (sparse) was skipped by scripts/checker-valid.sh because Debian
  13's sparse 0.6.4-5 lacks support for __typeof_unqual__.
- Not runtime-tested against the syzkaller/loop0 reproducer.

 fs/gfs2/dir.c      |  4 ++++
 fs/gfs2/meta_io.c  | 10 ++++++++--
 fs/gfs2/recovery.c |  4 +++-
 3 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/gfs2/dir.c b/fs/gfs2/dir.c
index 89a52b07a..553b33dcc 100644
--- a/fs/gfs2/dir.c
+++ b/fs/gfs2/dir.c
@@ -305,6 +305,10 @@ static int gfs2_dir_read_data(struct gfs2_inode *ip, __be64 *buf,
 				goto fail;
 			BUG_ON(extlen < 1);
 			bh = gfs2_meta_ra(gl, dblock, extlen);
+			if (!bh) {
+				error = -EIO;
+				goto fail;
+			}
 		} else {
 			error = gfs2_meta_read(gl, dblock, DIO_WAIT, 0, &bh);
 			if (error)
diff --git a/fs/gfs2/meta_io.c b/fs/gfs2/meta_io.c
index 63591a4be..faa6a2d13 100644
--- a/fs/gfs2/meta_io.c
+++ b/fs/gfs2/meta_io.c
@@ -473,7 +473,7 @@ int gfs2_meta_buffer(struct gfs2_inode *ip, u32 mtype, u64 num,
  * @dblock: the starting disk block
  * @extlen: the number of blocks in the extent
  *
- * returns: the first buffer in the extent
+ * returns: the first buffer in the extent, or NULL on error
  */
 
 struct buffer_head *gfs2_meta_ra(struct gfs2_glock *gl, u64 dblock, u32 extlen)
@@ -485,6 +485,9 @@ struct buffer_head *gfs2_meta_ra(struct gfs2_glock *gl, u64 dblock, u32 extlen)
 
 	BUG_ON(!extlen);
 
+	if (gfs2_withdrawn(sdp))
+		return NULL;
+
 	if (max_ra < 1)
 		max_ra = 1;
 	if (extlen > max_ra)
@@ -510,7 +513,10 @@ struct buffer_head *gfs2_meta_ra(struct gfs2_glock *gl, u64 dblock, u32 extlen)
 			goto out;
 	}
 
-	wait_on_buffer(first_bh);
+	if (unlikely(gfs2_meta_wait(sdp, first_bh))) {
+		brelse(first_bh);
+		return NULL;
+	}
 out:
 	return first_bh;
 }
diff --git a/fs/gfs2/recovery.c b/fs/gfs2/recovery.c
index 84db5bb7d..e9bba4b7f 100644
--- a/fs/gfs2/recovery.c
+++ b/fs/gfs2/recovery.c
@@ -49,8 +49,10 @@ int gfs2_replay_read_block(struct gfs2_jdesc *jd, unsigned int blk,
 	}
 
 	*bh = gfs2_meta_ra(gl, dblock, extlen);
+	if (!*bh)
+		return -EIO;
 
-	return error;
+	return 0;
 }
 
 int gfs2_revoke_add(struct gfs2_jdesc *jd, u64 blkno, unsigned int where)
-- 
2.47.3

