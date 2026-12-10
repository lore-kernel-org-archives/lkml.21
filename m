Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920788;
	b=wE3SusRzWaynl0pFRPoTwo/MzrXiiKRVjCzN0Bc+Wvf/fjh491PIu64IAETllJSAnDCd
	 yqkW20Hyi0EBBKC7vbSKlAVi6s4G+JCkciM5JJQogWPX3QfdU7zQ3tKrEB6WWa7UDVAzK
	 y5pwtLcvaH3qWu+LL/6Wwn2Mn9ePXsSOAJLbykNv569RzFfpxADWpZ5lgAtMiCQsXETva
	 WQoVGIuGMpxt3WFx4ypvKIbXb4n0hbArNtz++cIhynRK24Ecs47c3fVVSEcaWw125Peb+
	 cGjG9KstTvvyKo2KNRqrfmbV9Mml4KKVsVrVIymW0YctsS2BAgeDMNUu4LAHV3QXV4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
	b=eSgDXRJPg0V3GmQGAzg1jHJTKBxtecdrC0wSJCQtluLb4AfK3j8YHdpPd4gDTLzFK3i1
	 +g7fZ8s1+XQcGZrTaYGg1qXOKBjoRcSUptwjSBZ+HFgfiKNyA0l20gvT78L1CRWhdrITq
	 L066Jhrz/C/EYuzqZNtzx2vet1raMAVBdTVAryMG3SEl0de06svwq3Iz66qGCtSN2lw20
	 xFv2BRcmCqtPgTR8W1TZLjFbxJlxbRK1yQkJkqmzveVFFvUwryvaCNeNmpUPuv9NyLPuz
	 8f+fYpuFXgQirN+OR60PQstXWx/in9YjSohwlTyvs5Fg/bvtQ+n5k8ZihIVI4Q7rm5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=a+91iDG2;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D656606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D656606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=a+91iDG2
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f1a4443407so12412395ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796920787; x=1797525587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
        b=a+91iDG2DgfQ/kDhjCpn4eAcuYeUvrQQdeXdd1tZP2I4UJrv6sWBDZsXZ6VbNwRCeK
         164MTpiWJZRGbBLNYcUb88IzIzEQHt/phH9hrdPn6egVQ+8RZJ2sBwT6nEeH8bMLO0bu
         VKm8eXtT0fZB/HVVaT0Owo2XH2LWOBRN1tKoyK98xUCNfGOdCiseKrwJ2uRCvp+yyVCv
         LPblgSF9s05TxJiVUkjIfj9bS1RdsldkZGe7VrLYC8M+4c5x9k+aR+dS1EKXSmWpQQ4H
         ZYtympaBA+q04lKNka6jaavMC5oqexHlvY65Vnco13WYcoz7q3qc94bygnj3tp6rnnu2
         VMnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920787; x=1797525587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m0oebr1rpsOSK4aNYjM8LIkzkq2uAaZer6maUD4haNk=;
        b=LUEFXnjJcmvGo3bb+PBZds3FV9pnfSUZiVpTWzRRd7dMDNkXGZRmBY5xOU0XIeU+HH
         WslGs002A40mDi6Xnf4OdInZx1wYrz3DWZ5rpA/r11hFDOhiI28uQIGMF2suCVtWmpJ2
         OpU4e6pD+mWzPz1zhXvFi7JacOlq2HqHgAeeffIspb9NFe1PQhZjlRTVlIilNymtCroC
         TtaeR09YQ10H1difmqOYlJyuioc6VhoTCWKErHKntn5gTrcTXPi24si1CKTTpeZq/5RX
         tq3DrNMBsq2cq9I/HCR+GxRUuED3LLGJ9BCyQyfYoeuNqkZhDPbURpBxUwqeQMa1upM+
         OpMA==
X-Gm-Message-State: AB4q+uFKPj1ZLCmkyNM3gPZisOZnNqXftS2T/Fm1KdJEfiw6e4ERDt46
	F2o+glE1xbCv3zCm9Flzm+RAJN3AQQqfAd2jIfH+49Zq7izM3l3ItPsboA0DTj6bNvU=
X-Gm-Gg: AZFdTZcBpzGTg4gQlswZz+1CvD8jbawrY0+pD92GqDHHjUqHv/QQd8g9KtWS4tfObzB
	girb5+dmaO6d5IGV9/L+HxqPhl7HuO8IbopGk+Jd5BElmGNIsW/WTDQWesc9MdL3TDdzs3/IRW3
	a8GsAYeVGwPaFk5/uVxM/2uLmxYtuvGVxRRIz5O9GETM7tObpCTG0ADOXcqlntgOoHGdrAB/D3I
	6bzkcsdxtUcg2PHpiRGzEjf0vwd83T8cA6d1KEl3gbxV90KUovwcmv6GEAcKZ172aYnyFbEgFkd
	hKbQ1BM1ehJyuHkne5uSHGhzLIrvGAef8T++zdj+wsPYqocT9LeU11De9wgf3h1YyqvpyLASZqv
	aiaElursqG51JqLjoCM4cmRg9Xk702hVCnFZh5sD3pK5rq2vAo74izOXxXNYoveH72o/Mdx7Xay
	wPbRlRflKT7UAuf7RAOgmFTa+Ri+HgCD2G+KuKNUrUfYyQ3K/xpqTKnS5sNER+6cq+mbLSl9ODx
	4So4evkzaD2p9u0Tr+7f1P35veX6jO8aPz7laT5Jp6lcwePDZegR7fgFIujzP2QNNoQZLABa2k1
	zP9inS46Ji81psFgUySAlOrVYbXV6tjCOwTzAQ==
X-Received: by 2002:a17:903:2f8e:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f42c55eb33mr81649675ad.15.1796920787229;
        Thu, 10 Dec 2026 08:39:47 -0800 (PST)
Received: from F7R9GP321C ([65.152.133.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b571esm43413375ad.15.2026.12.10.08.39.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 08:39:46 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 1/2] erofs: open extra devices when parsing mount options
Date: Thu, 10 Dec 2026 08:39:43 -0800
Message-ID: <20261210163944.67635-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210163858.67419-1-xiang.gao@docker.com>
References: <20261210163858.67419-1-xiang.gao@docker.com>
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

