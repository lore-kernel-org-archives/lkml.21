Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796220963;
	b=s39MgGnl+UkmZhS9NIT04gtEpkYYDSwxDz1o2x67/DxAxIkXOPX3HD0bM+86uY9utofi
	 GvNYqHkoeJfh5Yd8hQ0/wYy/Lkrapiid7D53lxlW/icon8N6p75551rdmNU7yi9dW1gX+
	 t3UNwL3vOgRXzNwhGkxWF7ZGkP8+mP2g0/m36mxvloZ4cj4kq5qYQdELtvHBLvPV6FwZl
	 QTbbBUJNTP5/Wxem1LW7oTL45q6cgHwxiNdxVms41TnBT6rZ2Fapo0vaxeZqTazXmPIzc
	 Owps913gQDOpYhG2r3W1rtyWtqaorpHzaQVw3e+szfI40ZQCD03G3mj1f1lJt1+rrKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ueA7AoLedaIWAjAg18HM9vw3vfye/YziRnFmX4T7dx4=;
	b=yAaRnJxxzF6mqb4VYZPh2EubDitl3VLFD6xQqslafJPribnBbMnDW+CwRWKupRhVtfIO
	 lyGFHcvpbC73vy7R7KTmDTUGS1lR7cNvZRelasEke5ZcdSrA1KH38wTopv1NUp8fjJGqn
	 U+SNQGHrS7G4hZQ5peNHDKGr6shg7ugWEDb+5zTD29xxFnG3MpMc6RJwSzv0kw90V3ADC
	 ye3pgDI4qmwD1lIagrxJNIeM+epJJHOkQ0pp4Qmyz8PLOQ3FRTo5Hz51ei9o1ARnAPryP
	 hBwQr1XVq+QCWTYg/phl7fdxqm2dqTMEtBIoBZWPQZmVXd9ec3E0TVy2JBANe70bhhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xH2UAu7B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760F0606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xH2UAu7B
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso23664621a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:16:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796220962; cv=none;
        d=google.com; s=arc-20260327;
        b=kbZduytbgQ5MKk2bLgfjm46V3WK9XDgedaKZlxNUv6YlRSYvedoZP5u9YU0QVQfh9B
         17h4kQWgB0zY7+HK77Brg/n1dtJFSZGYpmsuscO4glijkg5R14P/JpXt3tmnF03OZWcf
         aJEc/KGbnygoSwN70XvwG0fxh06gRnymGG3h2kZFYA1IBgIfWrFHZo4tAgLZjOCe8EXf
         6LcpZ8iCE31wsDoStu+8cVNl3ODS+cH1hyHV3/p2WzaU+//3z3HEp3mFB4KWQa1GzNol
         mGuRB3fuwHIpn+/bAOkkvpkNnJeGzo7u6FGrVexeY21syTdPVImKapMqRaGRJtqKt6c5
         NFmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=ueA7AoLedaIWAjAg18HM9vw3vfye/YziRnFmX4T7dx4=;
        fh=Rxd4n2WUF3f+ZLbSv8v7LPvCom7Fm5Ksiv8W1WPT9fw=;
        b=bm/PmrM29KeYAh1+1wrD4IV8lT5ViJHG4zH2h+TraUe7A16tixaZCKFUMaBf200G4G
         i4a8JjkqEc66VNOZJ5eJsuitRhirAF6F5ZZzLAzQr97gjtnxayLmP9y39CG8cb4dfaYz
         7VMbTZXN8jLlc3LoXXqBPHyjQX5huSZueVB8G9Ug424zJ9nAvh+tRP0ki5zHHB+yw3Hw
         MCxsTUZ8ON20eCgEZw+u41k8Qce6wNkkUSVZBauBpQQBW2xVVbgS03zNlltgFQki9Xsb
         RvqEBwB9JWM3NKoH+wkNfz6ZuBsSa6fT0oW+vBC2kdO//AJudksiXJdV5yVqTR0Mjnp9
         giDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220962; x=1796825762; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ueA7AoLedaIWAjAg18HM9vw3vfye/YziRnFmX4T7dx4=;
        b=xH2UAu7BGoS73hijBSbumHEEvZBB5l6Ualrs3tRdtUS9xqbD0+8I5l+Fmm7bwrnKky
         rbrWIktNoPmk8j/TeSA6VnWJ0nUmtzzjuTicL4R887AFuU3CYkzjkawYvdYkgPiiwals
         FG8lhwYelXXL6bV4ugvW0c3alg/vFqVU9Et8ZVwUKaF+AuB3xWKDdpsHmWVuv7MUHsU7
         848E1YLHsXJeCH+upIQpDXy7gYaZrr+CrtLcH6jMR5Y/ryzlLiWNvt9hHA4XVfwlbgJN
         xF/5d2sFaJjNvHim0fz2C/NZvxZfZqymAwTF48e2r4DiD8WzoRmjeXKARXC9p491LhI+
         YAOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220962; x=1796825762;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ueA7AoLedaIWAjAg18HM9vw3vfye/YziRnFmX4T7dx4=;
        b=O8iEV7/pJBlvO0QK9CcA5JSjx+ryxLYmko8w+o07ysPaD2RyTOMhs31qSQtIMkNeSL
         hwMA17av3RgOM1dZ+cA3ojCK/G1ZnWHZAuSSIR/KuOQLpRBIty0CEHHbO2Zm/gjgQtOP
         x2SLlXC3XV0qa5hIXfTGFXFjwGcjYA34npFF44tyLvFwmVAH/RetNv8eie4r8TF3sBa1
         J2zfkKpKWqDbsu4h3kIWilGFnxDPKY4ZV37c/tSZ+SR3ne74WXIh8XciuNVi12kGkH4q
         WmanhstmIukufbEdtiGnQnzbsuvBfBb4HybNljSeni2PsMQcDAjNhnGVXWUdpctAR+9X
         5r6A==
X-Forwarded-Encrypted: i=1; AL+hErHnOHmVwgqDikAdEpbAyLLiJCE3WhmC9aDLif8XiJVsi4/SQBfkPj2I55vAY/6REk0IHT374yMSv/T+Zc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6jbKdlFTh854w3eoKszggGG2eZr4k4+IAnUJLccWnKVOAIb2q
	VqYF58XOe0nc/jp2vE5o5nsC/2V+KBViqIB3WQHl4792KFowV5YYkMjKKd5skjOcbRxh8IDbm5G
	owykiDMNmSjrGBYY7kOPU57rM/luWtFU=
X-Gm-Gg: AZFdTZeePoJupI8gCeTnEOBCkzCUaxI1w4ksI9N7MXDFYQHVBtwPpliy/lIUKCEwgj0
	euRZd1G1B3Z0ENtVHtPA/tfg0qSMJK36jQ53hbwvU53e6ggD/Z1Ki7gVd0iCrc24gSXV5FGOkZN
	35BZOyxnWE7a8Yb/Kf4nGjTq+7ZoNBUAD7fe+tiwlWsLNQDyYaojh+GEhjV/T6dBZ+ITlXfWHjX
	MsKNgls1vzw8M7Jlu0LrW7iMppdM6Y9gFCynZmlWmyrpk/P5IxhewP1CnPyfiM7PNmBYydT4AAp
	QM53hukHdRMg6dofOR0+6m0PdXurc1lvbzO43sSlhuJCVCW/Yn7AKhdCGVhYdVH1jAqCgV6GL0s
	GZ5dBRNsEQ7ZSJ3NVJyumY7hS5Obz7iSFZGoQZygPwKkVfBmJsIj9cPLkrZqUQX1jN6pFyOkn2T
	+FG38=
X-Received: by 2002:a05:6402:a541:10b0:6b4:8b1e:2866 with SMTP id
 4fb4d7f45d1cf-6ba1fc1e505mr23328399a12.16.1796220961593; Wed, 02 Dec 2026
 06:16:01 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 06:16:01 -0800
From: m9.akhlaghpoor@gmail.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 06:16:00 -0800
X-Gm-Features: Aa3M54qpXuO8PJm4z1DlCTIRttiFXHJXXLYy2e1Tumy9u70jEEkdV5nqc6tQUs8
Message-ID: <CAFWAxQ-cz1AFdfV1bHYUjfHYZAT=21HrQRkep019qaXsNWiDCQ@mail.gmail.com>
Subject: [PATCH] f2fs: fix dirty quota page accounting during quota transitions
To: jaegeuk@kernel.org, chao@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

F2FS_DIRTY_QDATA relies on S_NOQUOTA to decide whether a dirty page
should be counted. The problem is that this flag can change while a page
is still dirty.

During quota activation, a page can become dirty before S_NOQUOTA is
set and then be cleaned after it changes. We end up decrementing
F2FS_DIRTY_QDATA without a matching increment, which can leave the
counter negative and trigger a BUG in f2fs_put_super().

Fix this by tracking how many dirty quota pages each inode has
contributed to the counter. Updates are serialized with a per-inode
lock, and the count is reconciled when the quota state changes.
The exceptional quota-off paths are handled as well.

I tested this with the syzbot reproducer on a kernel built with LOCKDEP.
The run completed 206 F2FS mounts, exercised the quota-on path 205
times, and reached f2fs_put_super() 206 times without any observed
kernel warnings or BUGs.

Fixes: 2c8a4a282334 ("f2fs: expose quota information in debugfs")
Reported-by: syzbot+467d56faa7809a907f05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=467d56faa7809a907f05
Signed-off-by: Amirhossein Akhlaghpour <m9.akhlaghpoor@gmail.com>
---

diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 6941891..3cb995e 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -959,6 +959,9 @@ struct f2fs_inode_info {
 	unsigned int ioprio_hint;	/* hint for IO priority */
 	struct f2fs_rwsem i_sem;	/* protect fi info */
 	atomic_t dirty_pages;		/* # of dirty pages */
+	spinlock_t qdata_lock;		/* protects quota data accounting */
+	int qdata_pages;		/* pages reflected in DIRTY_QDATA */
+	bool qdata_transition;	/* quota state is changing */
 	f2fs_hash_t chash;		/* hash value of given file name */
 	unsigned int clevel;		/* maximum level of given file name */
 	struct task_struct *task;	/* lookup and create consistency */
@@ -2866,13 +2869,48 @@ static inline void inc_cache_count(struct
f2fs_sb_info *sbi, int count_type)
 		set_sbi_flag(sbi, SBI_IS_DIRTY);
 }

+
+static inline void f2fs_reconcile_qdata_pages(struct inode *inode)
+{
+	struct f2fs_inode_info *fi = F2FS_I(inode);
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	int desired = (fi->qdata_transition || IS_NOQUOTA(inode)) ?
+			atomic_read(&fi->dirty_pages) : 0;
+	int delta = desired - fi->qdata_pages;
+
+	/* Caller holds fi->qdata_lock. */
+	if (!delta)
+		return;
+
+	atomic_add(delta, &sbi->nr_caches[F2FS_DIRTY_QDATA]);
+	fi->qdata_pages = desired;
+
+	if (delta > 0)
+		set_sbi_flag(sbi, SBI_IS_DIRTY);
+}
+
+static inline void f2fs_set_qdata_transition(struct inode *inode,
+					      bool enabled)
+{
+	struct f2fs_inode_info *fi = F2FS_I(inode);
+
+	spin_lock(&fi->qdata_lock);
+	fi->qdata_transition = enabled;
+	f2fs_reconcile_qdata_pages(inode);
+	spin_unlock(&fi->qdata_lock);
+}
+
 static inline void inode_inc_dirty_pages(struct inode *inode)
 {
-	atomic_inc(&F2FS_I(inode)->dirty_pages);
-	inc_cache_count(F2FS_I_SB(inode), S_ISDIR(inode->i_mode) ?
-				F2FS_DIRTY_DENTS : F2FS_DIRTY_DATA);
-	if (IS_NOQUOTA(inode))
-		inc_cache_count(F2FS_I_SB(inode), F2FS_DIRTY_QDATA);
+	struct f2fs_inode_info *fi = F2FS_I(inode);
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+
+	spin_lock(&fi->qdata_lock);
+	atomic_inc(&fi->dirty_pages);
+	inc_cache_count(sbi, S_ISDIR(inode->i_mode) ?
+			F2FS_DIRTY_DENTS : F2FS_DIRTY_DATA);
+	f2fs_reconcile_qdata_pages(inode);
+	spin_unlock(&fi->qdata_lock);
 }

 static inline void dec_cache_count(struct f2fs_sb_info *sbi, int count_type)
@@ -2882,15 +2920,19 @@ static inline void dec_cache_count(struct
f2fs_sb_info *sbi, int count_type)

 static inline void inode_dec_dirty_pages(struct inode *inode)
 {
+	struct f2fs_inode_info *fi = F2FS_I(inode);
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+
 	if (!S_ISDIR(inode->i_mode) && !S_ISREG(inode->i_mode) &&
-			!S_ISLNK(inode->i_mode))
+	    !S_ISLNK(inode->i_mode))
 		return;

-	atomic_dec(&F2FS_I(inode)->dirty_pages);
-	dec_cache_count(F2FS_I_SB(inode), S_ISDIR(inode->i_mode) ?
-				F2FS_DIRTY_DENTS : F2FS_DIRTY_DATA);
-	if (IS_NOQUOTA(inode))
-		dec_cache_count(F2FS_I_SB(inode), F2FS_DIRTY_QDATA);
+	spin_lock(&fi->qdata_lock);
+	atomic_dec(&fi->dirty_pages);
+	dec_cache_count(sbi, S_ISDIR(inode->i_mode) ?
+			F2FS_DIRTY_DENTS : F2FS_DIRTY_DATA);
+	f2fs_reconcile_qdata_pages(inode);
+	spin_unlock(&fi->qdata_lock);
 }

 static inline void inc_atomic_write_cnt(struct inode *inode)
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 1071059..8c4d17f 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -1853,6 +1853,9 @@ static struct inode *f2fs_alloc_inode(struct
super_block *sb)

 	/* Initialize f2fs-specific inode info */
 	atomic_set(&fi->dirty_pages, 0);
+	spin_lock_init(&fi->qdata_lock);
+	fi->qdata_pages = 0;
+	fi->qdata_transition = false;
 	atomic_set(&fi->i_compr_blocks, 0);
 	atomic_set(&fi->open_count, 0);
 	atomic_set(&fi->writeback, 0);
@@ -3359,6 +3362,21 @@ static int f2fs_quota_convert_inline(struct inode *inode)
 	return err;
 }

+static int f2fs_dquot_quota_off(struct super_block *sb, int type)
+{
+	struct inode *inode = sb_dqopt(sb)->files[type];
+	int err;
+
+	if (!inode || !igrab(inode))
+		return dquot_quota_off(sb, type);
+
+	f2fs_set_qdata_transition(inode, true);
+	err = dquot_quota_off(sb, type);
+	f2fs_set_qdata_transition(inode, false);
+	iput(inode);
+	return err;
+}
+
 static int f2fs_quota_on_mount(struct f2fs_sb_info *sbi, int type)
 {
 	int err;
@@ -3375,7 +3393,7 @@ static int f2fs_quota_on_mount(struct
f2fs_sb_info *sbi, int type)

 	err = f2fs_quota_convert_inline(sb_dqopt(sbi->sb)->files[type]);
 	if (err)
-		dquot_quota_off(sbi->sb, type);
+		f2fs_dquot_quota_off(sbi->sb, type);
 	return err;
 }

@@ -3422,7 +3440,10 @@ static int f2fs_quota_enable(struct super_block
*sb, int type, int format_id,

 	/* Don't account quota for quota files to avoid recursion */
 	inode_lock(qf_inode);
+	f2fs_set_qdata_transition(qf_inode, true);
 	qf_inode->i_flags |= S_NOQUOTA;
+	f2fs_set_qdata_transition(qf_inode, false);
+

 	if ((F2FS_I(qf_inode)->i_flags & qf_flag) != qf_flag) {
 		F2FS_I(qf_inode)->i_flags |= qf_flag;
@@ -3463,7 +3484,7 @@ static int f2fs_enable_quotas(struct super_block *sb)
 				f2fs_err(sbi, "Failed to enable quota tracking (type=%d, err=%d).
Please run fsck to fix.",
 					 type, err);
 				for (type--; type >= 0; type--)
-					dquot_quota_off(sb, type);
+					f2fs_dquot_quota_off(sb, type);
 				set_sbi_flag(sbi, SBI_QUOTA_NEED_REPAIR);
 				return err;
 			}
@@ -3593,7 +3614,9 @@ static int f2fs_quota_on(struct super_block *sb,
int type, int format_id,
 	if (err)
 		goto out;

+	f2fs_set_qdata_transition(inode, true);
 	err = dquot_quota_on(sb, type, format_id, path);
+	f2fs_set_qdata_transition(inode, false);
 	if (err)
 		goto out;

@@ -3613,13 +3636,15 @@ static int __f2fs_quota_off(struct super_block
*sb, int type)
 	int err;

 	if (!inode || !igrab(inode))
-		return dquot_quota_off(sb, type);
+		return f2fs_dquot_quota_off(sb, type);

 	err = f2fs_do_quota_sync(sb, type);
 	if (err)
 		goto out_put;

+	f2fs_set_qdata_transition(inode, true);
 	err = dquot_quota_off(sb, type);
+	f2fs_set_qdata_transition(inode, false);
 	if (err || f2fs_sb_has_quota_ino(F2FS_SB(sb)))
 		goto out_put;

@@ -3663,7 +3688,7 @@ void f2fs_quota_off_umount(struct super_block *sb)
 	for (type = 0; type < MAXQUOTAS; type++) {
 		err = __f2fs_quota_off(sb, type);
 		if (err) {
-			int ret = dquot_quota_off(sb, type);
+			int ret = f2fs_dquot_quota_off(sb, type);

 			f2fs_err(F2FS_SB(sb), "Fail to turn off disk quota (type: %d, err:
%d, ret:%d), Please run fsck to fix it.",
 				 type, err, ret);
