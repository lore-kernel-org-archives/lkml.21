Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920745;
	b=HbzbqUza6IJvwbB2PKVsEzgGlBWTMjnurKK0lbGfZTfMYVHmXmxJaQbV6jW5o7b1hYOS
	 qwS8GvEYnBYXp6bUj22yGGSUyFKqDHxm7VETZ6OMVhzpoU8fHC0bVuBAhcPWfP9Ro9Ehl
	 wWCDtyWyhyCLXP/ZZyNCnvnD9ZJsw3ElN2OaMHOdxvaduWAPRFLavyA6TxVBhEBPg7tYJ
	 ZrY8orI2/dEezCIapyTXIRXBmbC2GTVElBcE6rdM5q5dW7kOgpoRkWUf4rw0uLOjDMiJc
	 K3+Zx76Lx12cdBemUFvGpgjb1tdrCxBUyomMBQQFeJFYzsbBjfzTcDwPYU0dC/oaQIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
	b=piYtdbPuFfnizMR/KewnYc/AzAR2Tkb+h4MWdWAd4BeGUa3oftRfz21etIUy+Q9+v0Bs
	 pKJO+YaZoZBWTXmaIpWhjFrQYatkRw8gjl26iophdNfSZt5gfb0FE9gUbKKvRdPs8yeeE
	 FGalNR4iBnC2Mqp+aGhZo41XVVcWftKYUlbs65Z0O3S/Qm9DQdn0RiIjnFNPd47teaLkI
	 vriaCIRUK9XIYukajwVAKDzB+eQ5X96IaiXfJ0DwlK852loswk6ldmXNxChQoGoYyP84y
	 cgF6CbKxS24B8hxO6d3SqDgybPAQ/X5oVk19QRQMMId3ipJyI/c1I9wRAytxdjrF75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=bMTY+XPd;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE744606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE744606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=bMTY+XPd
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso662687a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796920744; x=1797525544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
        b=bMTY+XPd01KoOjQ8/WQRf93Cj4+Vt2sW3pk8DZtAi/p1IselhgRO8y8ECCUJ5GlZDn
         /VC3yMSg+7ySRJfEZdZK5DqGFkvQuknMES2N1pfYJro8vHkuhKlkEj4zyYq74sdBI0uq
         VtVYUqulnN17jD/o24db5m1tLC5zI4QpuA9JlRmyt56NrtBOLezz+WDiXL1qhKNDR5F7
         K/nenBrhG5xxwQKtktR/FrquvD5H8tzexJPIgj2CPpwiH5vTwP1SqaweEdGB4AdNQvYz
         O8sZZ2AUR3oX0f1akOusw+lY1eqwynwX/PyX4avGQ99PczG4Ilf+NDh9n63KI/F46kkk
         z+Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920744; x=1797525544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
        b=120xWu7ZI/0cAkIUnzLjzvpu+Y3ediIJ17OBS+DcrbC10lUuVqbIlymwIagOun/NiY
         TvNJhiovjFbKnlXGV77DKx7npfvb1hyALbDdP89dyqKVME0o5B8BNi5fPeSJ1CQ2/UaM
         rDhC0O27DRRuuEy5nLQzAB9H4PGwEFAjBtNdgX9Ir89m5W7q8ZqvtRciC+5Py/kUUjE9
         2KtQ5+z3jgGX8DwQ7Tn4Oxt2m1vu7fBNkJqGjIK0GV9oAw5ySoptJqe+UgB+ClKeWpHz
         y3hL9v3joEUzSWwyVotJkeO5gDMXdToLhLoquDpLvg+rFkiPOnVKsoIqn3P0wXluIMqk
         ixUg==
X-Gm-Message-State: APuU4Z+3+KdmM0SO5hJIk1QFp/wj0ooqXnNoXFlvGJLvdz2vCKzkQvhs
	F6KWWEoH8WDWXo2dWqyjfMzCBdWHnIH84EjCk0MVtsX3jyJrUej1DyVT9zsIxQm3u54=
X-Gm-Gg: AZFdTZc/l2cRG3TxT1i+idRKvQ9PiTaBDYUvE16YF1afyo0AzLSA2ezPODj/g3vyApY
	DDTyLL9GxvQjRRk4GJCVTrZKzPIhWJm5U1UAPr3Al4a+4kSUflgVUeOZHKc42p2FZoeTZS/5bld
	mY8kJ4JKOpr1PIK4DD911lXhlhb5HyF7KGOv5JrnzNC1haGhrEyFjhWhYvMWgMkr3VUxJp46flc
	/En5dJR9V+5tDx7DJPePBDKD0vqe7GSC7k+e2Hi3L09Yyq3lN0MjQFisFJszqT8ciXHJN6z12hg
	gfmBVZnaKYFf2GG5VpGDUNxqOL1D3Z7P1J5zRWcDswp5/AV36JgqDyHjF94qOr82iolBh2wyeEB
	n2NHAszp9SzvdKDue/i5yONoljHBm5eWLPLnk2jsdNh4tVP2R3twTWTds1758KdxLWvaKSTWlG7
	DfeipsQf2bGR88q3uV8qDVDFJujYJp/IPwvGEK3er6Y+/0+Wa52DNk3c7gtOqc0LqW5GqfhLpJQ
	5M7DemRMDi1AaZgK5gQMrk7PietpdtMMyLxMyqXmSy0N3P+MRFzhLqQzusJRyVqKLS/GgqZku6X
	ZOO9FooyEyCqGysdnhX+vbX6cTIWi0Eeo5MIEA==
X-Received: by 2002:a05:6a21:e08a:b0:3f9:563:a646 with SMTP id adf61e73a8af0-41dace8ce0cmr2864609637.2.1796920744251;
        Thu, 10 Dec 2026 08:39:04 -0800 (PST)
Received: from F7R9GP321C ([65.152.133.111])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475cfd8sm3903650a12.29.2026.12.10.08.39.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 08:39:03 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 1/2] erofs: open extra devices when parsing mount options
Date: Thu, 10 Dec 2026 08:38:57 -0800
Message-ID: <20261210163858.67419-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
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

Open device= paths in erofs_fc_parse_param() and keep the files directly
in erofs_device_info. This removes dif->path and avoids retaining
pathnames for the lifetime of the mount.

For block-backed mounts, claim and register each block device once the
superblock is available. Check that the claimed device matches the
opened file. Distinguish claimed files by their block-device inode so
partial mount cleanup releases each file correctly.

Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/internal.h |  1 -
 fs/erofs/super.c    | 71 +++++++++++++++++++++++----------------------
 2 files changed, 36 insertions(+), 36 deletions(-)

diff --git a/fs/erofs/internal.h b/fs/erofs/internal.h
index c16dfa752cf9..d05d1a224854 100644
--- a/fs/erofs/internal.h
+++ b/fs/erofs/internal.h
@@ -42,7 +42,6 @@ typedef u64 erofs_off_t;
 typedef u64 erofs_blk_t;
 
 struct erofs_device_info {
-	char *path;
 	struct file *file;
 	struct dax_device *dax_dev;
 	u64 fsoff, dax_part_off;
diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index a55f553b24c5..1b02e7c1cc4c 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -137,8 +137,8 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 			     struct erofs_device_info *dif, erofs_off_t *pos)
 {
 	struct erofs_sb_info *sbi = EROFS_SB(sb);
+	struct file *file = dif->file;
 	struct erofs_deviceslot *dis;
-	struct file *file;
 	bool _48bit;
 
 	dis = erofs_read_metabuf(buf, sb, *pos, false);
@@ -146,34 +146,36 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 		return PTR_ERR(dis);
 
 	if (!sbi->devs->flatdev) {
-		file = erofs_is_fileio_mode(sbi) ?
-				filp_open(dif->path, O_RDONLY | O_LARGEFILE, 0) :
-				fs_bdev_file_open_by_path(dif->path,
-						BLK_OPEN_READ, sb->s_type, sb);
-		if (IS_ERR(file)) {
-			if (file == ERR_PTR(-ENOTBLK))
-				return -EINVAL;
-			return PTR_ERR(file);
-		}
-
 		if (!erofs_is_fileio_mode(sbi)) {
-			dif->dax_dev = fs_dax_get_by_bdev(file_bdev(file),
+			struct block_device *bdev;
+
+			if (!S_ISBLK(file_inode(file)->i_mode))
+				return -EINVAL;
+			bdev = file_bdev(file);
+			file = fs_bdev_file_open_by_dev(bdev->bd_dev,
+						BLK_OPEN_READ, sb->s_type, sb);
+			if (IS_ERR(file))
+				return PTR_ERR(file);
+			if (file_bdev(file) != bdev) {
+				fs_bdev_file_release(file, sb);
+				return -ENXIO;
+			}
+			fput(dif->file);
+			dif->file = file;
+			dif->dax_dev = fs_dax_get_by_bdev(bdev,
 					&dif->dax_part_off, NULL, NULL);
 		} else if (!S_ISREG(file_inode(file)->i_mode)) {
-			fput(file);
 			return -EINVAL;
 		} else if (erofs_is_stacked_file(file)) {
-			erofs_err(sb, "%s: file-backed devices cannot be on stacked fses",
-				  dif->path);
-			fput(file);
+			erofs_err(sb, "%pD: file-backed devices cannot be on stacked fses",
+				  file);
 			return -EINVAL;
 		}
 		if (!dif->dax_dev && test_opt(&sbi->opt, DAX_ALWAYS)) {
-			erofs_info(sb, "DAX unsupported by %s. Turning off DAX.",
-				   dif->path);
+			erofs_info(sb, "DAX unsupported by %pD. Turning off DAX.",
+				   file);
 			clear_opt(&sbi->opt, DAX_ALWAYS);
 		}
-		dif->file = file;
 	}
 
 	_48bit = erofs_sb_has_48bit(sbi);
@@ -489,6 +491,7 @@ static int erofs_fc_parse_param(struct fs_context *fc,
 	struct erofs_sb_info *sbi = fc->s_fs_info;
 	struct fs_parse_result result;
 	struct erofs_device_info *dif;
+	struct file *file __free(fput) = NULL;
 	int opt, ret;
 
 	opt = fs_parse(fc, erofs_fs_parameters, param, &result);
@@ -527,22 +530,22 @@ static int erofs_fc_parse_param(struct fs_context *fc,
 			return -EINVAL;
 		break;
 	case Opt_device:
+		if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
+			break;
+		file = filp_open(param->string, O_RDONLY | O_LARGEFILE, 0);
+		if (IS_ERR(file))
+			return PTR_ERR(file);
 		dif = kzalloc_obj(*dif);
 		if (!dif)
 			return -ENOMEM;
-		dif->path = kstrdup(param->string, GFP_KERNEL);
-		if (!dif->path) {
-			kfree(dif);
-			return -ENOMEM;
-		}
 		down_write(&sbi->devs->rwsem);
 		ret = idr_alloc(&sbi->devs->tree, dif, 0, 0, GFP_KERNEL);
 		up_write(&sbi->devs->rwsem);
 		if (ret < 0) {
-			kfree(dif->path);
 			kfree(dif);
 			return ret;
 		}
+		dif->file = no_free_ptr(file);
 		++sbi->devs->extra_devices;
 		break;
 	case Opt_domain_id:
@@ -922,15 +925,17 @@ static int erofs_release_device_info(int id, void *ptr, void *data)
 {
 	struct super_block *sb = data;
 	struct erofs_device_info *dif = ptr;
+	struct file *file = dif->file;
 
 	fs_put_dax(dif->dax_dev, NULL);
-	if (dif->file) {
-		if (S_ISBLK(file_inode(dif->file)->i_mode))
-			fs_bdev_file_release(dif->file, sb);
+	if (file) {
+		/* Claimed files use the block-device inode directly. */
+		if (S_ISBLK(file_inode(file)->i_mode) &&
+		    file_inode(file) == file->f_mapping->host)
+			fs_bdev_file_release(file, sb);
 		else
-			fput(dif->file);
+			fput(file);
 	}
-	kfree(dif->path);
 	kfree(dif);
 	return 0;
 }
@@ -959,11 +964,7 @@ static void erofs_fc_free(struct fs_context *fc)
 {
 	struct erofs_sb_info *sbi = fc->s_fs_info;
 
-	/*
-	 * Freed here only if an error occurs before the sb is set up; at that
-	 * point no block-backed device has been claimed (that happens in
-	 * fill_super), so the NULL sb never reaches fs_bdev_file_release().
-	 */
+	/* Devices owned by the mount context have no superblock registration. */
 	if (sbi)
 		erofs_sb_free(sbi, NULL);
 }
-- 
2.54.0 (Apple Git-157)

