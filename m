Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627669;
	b=VNI0nGgZLnW1E7Wjdk+v6H5jEm8uinIRSeQiAkZQ5x7ruBzZhPJluUehjJB3VTAX4zCP
	 wlk0BqP47tEFVEbjz4iEflSqJqMkcifuSHMzo4Dp1H9Pegq/HHfp5l1z4TR/xbsL1JZs2
	 6JrbAKWHr1CwfXPYBAqNqdWPAOL1q+rH9FISLjR2+rQ17MciF0sHni39px2fADinIxhVo
	 tShrQf7mXlTOTQwT0pEnhrzRHajJsClUTMFs0z5w6nY72Tg2dhtuiHFHq4Nfo3g4BGBic
	 0sJJjtCjj5Qh6yPv/uA+SAZNgimvOvZK+q0NHpf8OKfAKVeemda6eMUKn88JpyMyRag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bs/yQbF6XP9x1S8kxNPTY7QEhsht7rxzPdnvQ2XivKY=;
	b=h4ma++MFlmfNAV50xpXCnNWO/DIXo/NBnzOuXgNcf4HGU9E8LvqCCQYfircw73R6GeeI
	 RlBcC/n0uUzwqdwM+UKA1ex9nz0wWIMrq6UdLtPv6qdAbbNw5rDTyUYBXBiiUWcqN5FVD
	 qBolfAFT0vTcQBPC2UlCBWSYtFooUr5sfstZ/sS7th8qDF/M//13CGypJY3OKkSGajZp3
	 3+Vfvym+YBlxM+W5XMi00dxFrOywlTkcmKaX49ZmXshOqPGySTdbGMQ52b1ELS27tubQI
	 F3kWgOSEUwkuDdsnXr1DC7yUN58TWlvdfz6egtTu37nGjiIRMylyR1fxe90ygJT3WYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSpC5mHF;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AAC606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AAC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSpC5mHF
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso4345145a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627668; x=1799232468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bs/yQbF6XP9x1S8kxNPTY7QEhsht7rxzPdnvQ2XivKY=;
        b=TSpC5mHFSfIMFTrLER0hwGybMdhpTwUyt1C8fuoyxBMP1CZiDnT8caeHQ9bzqFxjiM
         0vgnDN+2XBvnb3Ht4LEPWrw7RV1CRnk6872XKdDBMf9gYhekZk63w/a9U/E6CcpdAsjw
         VgX6yYH1XL8yLb29Dw2dkji2ifQNI3L5AYz+BqR+YfkKH6aYIpX5X9LsfhKexLmyljjN
         p9gO91JbnI2Ac/d4Fd/TiXqlxTeEQDan/7GI2yRyIAlQ+inUOtVoKeE0oLycq5rsemX3
         BAECf1gcQ2m5qMTbwFerEDEdomJU0drdRFM5QCLcxeGerwhXjq30MOr98LTT1zX5MH3a
         j1sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627668; x=1799232468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs/yQbF6XP9x1S8kxNPTY7QEhsht7rxzPdnvQ2XivKY=;
        b=AQJl7DaXEVpDwk/5GCtJgbbSQD5em4Po+EIN/t8v/v+TALWUB/7VJX7nG7skfJU+d0
         SaCGly2jlCxanc0V0bZ99urgBrPAkZ2QKmltUSJGnstelSOMgYC5QcohISxFLVvOk7cQ
         MSC86zx5UEJRnWCGPsEiT3TlmRApMS93WnXIvNIw2trl5G+T1FoQUgP94HqUQ3QP5E1B
         /ctU0CAPt4fZfU6hkUZcxkdSP5NzhM1v3k04rJBZZp+6yGfS/bxaV2eTBYYCOMK/2zmL
         tqjLQerJdrzyDwa3NVq8kZXNUpg+D1coE2N/IMlB+qtKsEv7t4YqolOAWGs6iNdJCo2G
         iueg==
X-Forwarded-Encrypted: i=1; AL+hErEnVCt0FsYUa67w4AHJr0IyMXaNLd0urH5qN1AoCt5D+eS4FyHmQFIGRgHmHbcN7wu45rTUX9znm4JloVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsJkMHs/ajfLrto8cwj3rVenb2OKoiYreKBQZ+ENfAlGuQhDuP
	Q9ZC1OCE1l5G2mYcfWZZyRWOc9jmErI8xLsszrm9CCs25EbCBf+sS6mb
X-Gm-Gg: AZFdTZecdgwPiBYT8Dyd9bWKXr4U3gGUMetV1BCYCn0dTHybIsYeOYkD4b4jPpDbbAd
	UffjyoJwnXKg54MLjQVvka1AvT7BFprubpJlS6EmjzFrPBd36Ah4PoKZTgWc6CuFMk5GgL7JmUN
	IJyh7HZGjFF2uZcmOyWIiOrTcN/dFFtu/9ImTYundHLt/6/FpwJnll7ARlswuiRmbW2o0dbNqLw
	ckzg2nF3FYSrFgbEQfJ50SDifSJs8Rrvy3CZzwjOtb06Au1x4arTFBTEtPh7l/hxW4R7CzevihM
	pSNnguxpt9xP33kEBLns0gvPMpj43cPEII9EJJu3sWbt4Mwehn4dHdbXtHtAxZ+YVwEr0NGb25O
	CP1214ZQBytxa/GSXMIWXQSERGcHhEWVbuzIzBOYhwx7Ux3ypbtwqzkGuR1yGy+g+3y4ogh3PIl
	XLDubS3kK0bJzIvUM/86C53YcXpyND0HIXJ3Vlohi/GVqxaFeW80VTC19DhX3VqxqRt52+1gUji
	ewQcb5jwNNKkDPUSKtEchqom10ybaGpbuX8Sm8J3SPD95Aec4LkYcZlRC2yzeAx+4Db5kX5Qw+L
	DkOzn0+qr13GbB5+7WvOkJkKgC8yTMSfSQ9ZOSoKqs8wRpcgOJCXZVEU/8SV
X-Received: by 2002:a05:6a21:8281:b0:42a:558d:fe6d with SMTP id adf61e73a8af0-430ddb173demr23568633637.52.1798627667420;
        Wed, 30 Dec 2026 02:47:47 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4633e8666sm10630440a12.10.2026.12.30.02.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:47:47 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	Zhihao Cheng <chengzhihao1@huawei.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] ubi: Fix races in volume update and atomic LEB change
Date: Wed, 30 Dec 2026 18:47:40 +0800
Message-Id: <20261230104740.428001-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

get_exclusive() prevents other users from opening a volume, but does
not serialize operations on the same volume descriptor.

Starting a zero-length volume update during an atomic LEB change
overwrites vol->upd_buf and frees the new buffer while leaving
changing_leb set, so vol_cdev_release() frees vol->upd_buf a second
time. Concurrent writes can also race on vol->upd_buf and
vol->upd_received.

Serialize volume updates and atomic LEB changes with a per-volume
mutex and reject new operations while either is in progress. Replace
the updating, changing_leb, and direct_writes bitfields with booleans
so flags updated under different locks cannot race.

Free vol->upd_buf and drop exclusive mode if starting an operation
fails, and clear vol->upd_buf after freeing it. Only notify listeners
of a zero-length update on success.

Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
Fixes: e653879c2697 ("UBI: implement atomic LEB change ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/mtd/ubi/cdev.c | 56 +++++++++++++++++++++++++++++++++---------
 drivers/mtd/ubi/ubi.h  |  9 ++++---
 drivers/mtd/ubi/upd.c  | 37 ++++++++++++++++------------
 drivers/mtd/ubi/vmt.c  |  1 +
 drivers/mtd/ubi/vtbl.c |  2 ++
 5 files changed, 74 insertions(+), 31 deletions(-)

diff --git a/drivers/mtd/ubi/cdev.c b/drivers/mtd/ubi/cdev.c
index 8dd005e..64ba4b5 100644
--- a/drivers/mtd/ubi/cdev.c
+++ b/drivers/mtd/ubi/cdev.c
@@ -122,19 +122,23 @@ static int vol_cdev_release(struct inode *inode, struct file *file)
 	dbg_gen("release device %d, volume %d, mode %d",
 		vol->ubi->ubi_num, vol->vol_id, desc->mode);
 
+	mutex_lock(&vol->upd_mutex);
 	if (vol->updating) {
 		ubi_warn(vol->ubi, "update of volume %d not finished, volume is damaged",
 			 vol->vol_id);
 		ubi_assert(!vol->changing_leb);
 		vol->updating = 0;
 		vfree(vol->upd_buf);
+		vol->upd_buf = NULL;
 	} else if (vol->changing_leb) {
 		dbg_gen("only %lld of %lld bytes received for atomic LEB change for volume %d:%d, cancel",
 			vol->upd_received, vol->upd_bytes, vol->ubi->ubi_num,
 			vol->vol_id);
 		vol->changing_leb = 0;
 		vfree(vol->upd_buf);
+		vol->upd_buf = NULL;
 	}
+	mutex_unlock(&vol->upd_mutex);
 
 	ubi_close_volume(desc);
 	return 0;
@@ -324,12 +328,16 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
 			      size_t count, loff_t *offp)
 {
 	int err = 0;
+	ssize_t ret;
 	struct ubi_volume_desc *desc = file->private_data;
 	struct ubi_volume *vol = desc->vol;
 	struct ubi_device *ubi = vol->ubi;
 
-	if (!vol->updating && !vol->changing_leb)
+	mutex_lock(&vol->upd_mutex);
+	if (!vol->updating && !vol->changing_leb) {
+		mutex_unlock(&vol->upd_mutex);
 		return vol_cdev_direct_write(file, buf, count, offp);
+	}
 
 	if (vol->updating)
 		err = ubi_more_update_data(ubi, vol, buf, count);
@@ -339,19 +347,21 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
 	if (err < 0) {
 		ubi_err(ubi, "cannot accept more %zd bytes of data, error %d",
 			count, err);
-		return err;
+		ret = err;
+		goto out_unlock;
 	}
 
+	ret = count;
 	if (err) {
 		/*
 		 * The operation is finished, @err contains number of actually
 		 * written bytes.
 		 */
-		count = err;
+		ret = err;
 
 		if (vol->changing_leb) {
 			revoke_exclusive(desc, UBI_READWRITE);
-			return count;
+			goto out_unlock;
 		}
 
 		/*
@@ -359,8 +369,10 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
 		 * as we want to make sure what we wrote was correctly written.
 		 */
 		err = ubi_check_volume(ubi, vol->vol_id);
-		if (err < 0)
-			return err;
+		if (err < 0) {
+			ret = err;
+			goto out_unlock;
+		}
 
 		if (err) {
 			ubi_warn(ubi, "volume %d on UBI device %d is corrupted",
@@ -372,7 +384,9 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
 		revoke_exclusive(desc, UBI_READWRITE);
 	}
 
-	return count;
+out_unlock:
+	mutex_unlock(&vol->upd_mutex);
+	return ret;
 }
 
 static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
@@ -413,15 +427,22 @@ static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
 			break;
 		}
 
+		mutex_lock(&vol->upd_mutex);
+		if (vol->updating || vol->changing_leb) {
+			err = -EBUSY;
+			goto out_unlock;
+		}
+
 		err = get_exclusive(desc);
 		if (err < 0)
-			break;
+			goto out_unlock;
 
 		err = ubi_start_update(ubi, vol, bytes);
-		if (bytes == 0) {
+		if (!err && bytes == 0)
 			ubi_volume_notify(ubi, vol, UBI_VOLUME_UPDATED);
+		if (err || bytes == 0)
 			revoke_exclusive(desc, UBI_READWRITE);
-		}
+		mutex_unlock(&vol->upd_mutex);
 		break;
 	}
 
@@ -449,13 +470,20 @@ static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
 		    req.bytes < 0 || req.bytes > vol->usable_leb_size)
 			break;
 
+		mutex_lock(&vol->upd_mutex);
+		if (vol->updating || vol->changing_leb) {
+			err = -EBUSY;
+			goto out_unlock;
+		}
+
 		err = get_exclusive(desc);
 		if (err < 0)
-			break;
+			goto out_unlock;
 
 		err = ubi_start_leb_change(ubi, vol, &req);
-		if (req.bytes == 0)
+		if (err || req.bytes == 0)
 			revoke_exclusive(desc, UBI_READWRITE);
+		mutex_unlock(&vol->upd_mutex);
 		break;
 	}
 
@@ -581,6 +609,10 @@ static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
 		break;
 	}
 	return err;
+
+out_unlock:
+	mutex_unlock(&vol->upd_mutex);
+	return err;
 }
 
 /**
diff --git a/drivers/mtd/ubi/ubi.h b/drivers/mtd/ubi/ubi.h
index 8a9ac60..cd76c9d 100644
--- a/drivers/mtd/ubi/ubi.h
+++ b/drivers/mtd/ubi/ubi.h
@@ -304,6 +304,7 @@ struct ubi_eba_leb_desc {
  *                atomic LEB change
  * @upd_buf: update buffer which is used to collect update data or data for
  *           atomic LEB change
+ * @upd_mutex: serializes volume update and atomic LEB change operations
  *
  * @eba_tbl: EBA table of this volume (LEB->PEB mapping)
  * @skip_check: %1 if CRC check of this static volume should be skipped.
@@ -355,15 +356,17 @@ struct ubi_volume {
 	long long upd_bytes;
 	long long upd_received;
 	void *upd_buf;
+	/* Serializes volume update and atomic LEB change state */
+	struct mutex upd_mutex;
 
 	struct ubi_eba_table *eba_tbl;
 	unsigned int skip_check:1;
 	unsigned int checked:1;
 	unsigned int corrupted:1;
 	unsigned int upd_marker:1;
-	unsigned int updating:1;
-	unsigned int changing_leb:1;
-	unsigned int direct_writes:1;
+	bool updating;
+	bool changing_leb;
+	bool direct_writes;
 
 #ifdef CONFIG_MTD_UBI_FASTMAP
 	unsigned long *checkmap;
diff --git a/drivers/mtd/ubi/upd.c b/drivers/mtd/ubi/upd.c
index 962f693..8cc2ebd 100644
--- a/drivers/mtd/ubi/upd.c
+++ b/drivers/mtd/ubi/upd.c
@@ -121,32 +121,29 @@ int ubi_start_update(struct ubi_device *ubi, struct ubi_volume *vol,
 	vol->updating = 1;
 
 	vol->upd_buf = vmalloc(ubi->leb_size);
-	if (!vol->upd_buf)
-		return -ENOMEM;
+	if (!vol->upd_buf) {
+		err = -ENOMEM;
+		goto out_free;
+	}
 
 	err = set_update_marker(ubi, vol);
 	if (err)
-		return err;
+		goto out_free;
 
 	/* Before updating - wipe out the volume */
 	for (i = 0; i < vol->reserved_pebs; i++) {
 		err = ubi_eba_unmap_leb(ubi, vol, i);
 		if (err)
-			return err;
+			goto out_free;
 	}
 
 	err = ubi_wl_flush(ubi, UBI_ALL, UBI_ALL);
 	if (err)
-		return err;
+		goto out_free;
 
 	if (bytes == 0) {
 		err = clear_update_marker(ubi, vol, 0);
-		if (err)
-			return err;
-
-		vfree(vol->upd_buf);
-		vol->updating = 0;
-		return 0;
+		goto out_free;
 	}
 
 	vol->upd_ebs = div_u64(bytes + vol->usable_leb_size - 1,
@@ -154,6 +151,12 @@ int ubi_start_update(struct ubi_device *ubi, struct ubi_volume *vol,
 	vol->upd_bytes = bytes;
 	vol->upd_received = 0;
 	return 0;
+
+out_free:
+	vfree(vol->upd_buf);
+	vol->upd_buf = NULL;
+	vol->updating = 0;
+	return err;
 }
 
 /**
@@ -175,15 +178,15 @@ int ubi_start_leb_change(struct ubi_device *ubi, struct ubi_volume *vol,
 	if (req->bytes == 0)
 		return ubi_eba_atomic_leb_change(ubi, vol, req->lnum, NULL, 0);
 
-	vol->upd_bytes = req->bytes;
-	vol->upd_received = 0;
-	vol->changing_leb = 1;
-	vol->ch_lnum = req->lnum;
-
 	vol->upd_buf = vmalloc(ALIGN((int)req->bytes, ubi->min_io_size));
 	if (!vol->upd_buf)
 		return -ENOMEM;
 
+	vol->upd_bytes = req->bytes;
+	vol->upd_received = 0;
+	vol->ch_lnum = req->lnum;
+	vol->changing_leb = 1;
+
 	return 0;
 }
 
@@ -358,6 +361,7 @@ int ubi_more_update_data(struct ubi_device *ubi, struct ubi_volume *vol,
 		vol->updating = 0;
 		err = to_write;
 		vfree(vol->upd_buf);
+		vol->upd_buf = NULL;
 	}
 
 	return err;
@@ -414,6 +418,7 @@ int ubi_more_leb_change_data(struct ubi_device *ubi, struct ubi_volume *vol,
 		vol->changing_leb = 0;
 		err = count;
 		vfree(vol->upd_buf);
+		vol->upd_buf = NULL;
 	}
 
 	return err;
diff --git a/drivers/mtd/ubi/vmt.c b/drivers/mtd/ubi/vmt.c
index 50192b9..c3df210 100644
--- a/drivers/mtd/ubi/vmt.c
+++ b/drivers/mtd/ubi/vmt.c
@@ -175,6 +175,7 @@ int ubi_create_volume(struct ubi_device *ubi, struct ubi_mkvol_req *req)
 	vol = kzalloc_obj(struct ubi_volume);
 	if (!vol)
 		return -ENOMEM;
+	mutex_init(&vol->upd_mutex);
 
 	device_initialize(&vol->dev);
 	vol->dev.release = vol_release;
diff --git a/drivers/mtd/ubi/vtbl.c b/drivers/mtd/ubi/vtbl.c
index 06d87a3..15f44e3 100644
--- a/drivers/mtd/ubi/vtbl.c
+++ b/drivers/mtd/ubi/vtbl.c
@@ -534,6 +534,7 @@ static int init_volumes(struct ubi_device *ubi,
 		vol = kzalloc_obj(struct ubi_volume);
 		if (!vol)
 			return -ENOMEM;
+		mutex_init(&vol->upd_mutex);
 
 		vol->reserved_pebs = be32_to_cpu(vtbl[i].reserved_pebs);
 		vol->alignment = be32_to_cpu(vtbl[i].alignment);
@@ -626,6 +627,7 @@ static int init_volumes(struct ubi_device *ubi,
 	vol = kzalloc_obj(struct ubi_volume);
 	if (!vol)
 		return -ENOMEM;
+	mutex_init(&vol->upd_mutex);
 
 	vol->reserved_pebs = UBI_LAYOUT_VOLUME_EBS;
 	vol->alignment = UBI_LAYOUT_VOLUME_ALIGN;
-- 
2.34.1


