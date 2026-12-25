Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220807;
	b=Iu0XmjOLNfoUjGHggyiZfv25AXeyD4GBIIjT/GJUKYCsO3o+ORRi9YUcfTzUbF968eQM
	 L3W0hLy/d116NaSSa/QAJlAPz/akXPKjWt0zrR6q+dau+D3KtpIKXN5IXd18eWvKTX35l
	 ABBwr1S0zehFaeR53dN6lvCROprHoJPoGGiqu/CmICjpUaOO5jqLZkDTs5Rc/jmaFl1ai
	 8KRJTvMTjZ+qMrcQFTTrPcKoUGZCHh7S3pqtufjLwUSY1OT/2SLXCYZOs/wn12ARuTQdk
	 FRM//ygoTpvO9vwgQZaxAPX+bHRcLc1QHz0MiaLg8NbMfE7tDbLNwSPUG8Ck8NaqvgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YkM8MXFWkgUBuN/FbSh64hqJ38Crna3x2DYnEvsobIc=;
	b=VDFskOeqfyVVtKegFXtRF6/pl8NNBqxKFN7pxlIYuP8laPuPD3CCC65r2VVeM/dlVGU0
	 NIyOv16nYBXgIElDOhZpgP0vQEmgs0QyHZByPqkDe/mdcK6csfSwjhS0SvwttN2w85p5i
	 IwIb/O3AFqOyRINLIhWfrNx83kNdjyvOUlBLvAuz8t5Cx4EUV+Y4jup1ry0D71RwQMqX7
	 nyar8jqJtiNx9WmNehvXoX19LODI+FdbX8fqpWu5KQrkkxxaon6L9fW1v508dim99Yv0Z
	 Oi21xJhzgjvoDAz2sfIQSIcNZDZuWC4pxaXAK0aijWeudegvlzG8jhxRpRGC1plC2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=GBctj2Mb;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE26F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE26F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=GBctj2Mb
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so33124735e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220805; x=1798825605; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkM8MXFWkgUBuN/FbSh64hqJ38Crna3x2DYnEvsobIc=;
        b=GBctj2Mbhl8ox0hOLsai/MgubPnOnuMebT+GFjx5Xp0Wsenn0yTberJGzrIrJT+gI5
         WNa2qiTR2p89lYCG8ylhGk/mgCcT01Vti09FytTUqJPjqWA6FcBIQAlXEWjJme50ePPQ
         u1449iSvYnI3fs39yTdnFMU8zFa6PUMs3oNBL4zgD/ahG1ihLuU3g8ljDDkpPIZGBABv
         yCEdr9W+GECYbOZht2Q0rBQ5J/9XMnTCM+j652Oc7URymLqzf5LReUtlG21vbwM2weI2
         6u+IgUAcGP9KYyVQ0b8ba+N7G/1Mq8lCc5xrMy09nrCpBPUTCPIOgfLTumyUDiMO+ZBZ
         WEMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220805; x=1798825605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YkM8MXFWkgUBuN/FbSh64hqJ38Crna3x2DYnEvsobIc=;
        b=KL0vFcTn43iojFvbGYUY7JzhRoIamlpbyQu3jHmrHTdEgzctG4wa0qjLNwMYfNNbD9
         IeD8Da4KRmno9KciI6KzDO4TXmErUqYdCqW+mahduie00btiBmavB//SbLWQ7iRyU3z/
         HdoledWa/2t/kAUDeJQ+WmyvXs11WOv9dlnLQJg2aPPn/9yuY0YIJEFOOmXNXCxRgnjJ
         prbDuQc7lzdxYWtNimH0PfHP/kukUShL4tKRoIKQ014QnINRM7jnv18+eYBuC5Ldox+Y
         kP+H7U9JbGxbUPQthQHdvtTl21lrMu+qqd0AT3ci7l17VMromiC5mix0h2SZrcVZFWAx
         lEYw==
X-Forwarded-Encrypted: i=1; AL+hErEmHScRYgD0uZgUj0m6/yiOvh6uxbqhCh4cUHusYxGVCEFdFQIc5TuTwjVtkBTIewGtgMBVwzsNGpR3PfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU5k8UO5Ovr00JaH7ovuhwuKUKP8/oTVo+wUSVmqaUwasTbPh6
	4TrLV7wkOlq+LM1+K0qJw7qVu2LAmBEL2el0SYdFuYxejLwXV9APnEbcO2I1/w05M2o=
X-Gm-Gg: AZFdTZdopob+z/zBCBpzo+fRajHYgD+gQRh3L+AZDVEYly2GSipfWYiyVCu89KehX2q
	3ZW5j2n4lJiT5Mt6bPuCR60V9YSnjRbSzPI6wecyjLGKh7INIXHXV8EJM1aHAEaxZu+xfiCCMBS
	EfAGAfEwGfNUTnZGaUk/1Q/ueJywbQr4z6+ItVePAOAwry9rsbPlLGUH9J8YUaTUQU6EMim7J7S
	xTaEqUmIBiS1ntLAChfq4GQB0CKGDy8hmbPn/tQZ4G1jwEINodiaraD9ZrV2VYvbXN1TdeMglCu
	3SVG1PrVddYdB7Ujs0wWxZaKX3kL7PpYPev3cje1+SzCxJJw8eJZ2vfmfhZPvfW1JkgZRgr+9i4
	WPWmrSAfJbujVmwmvPfIL128apTvw5l9N2f9OYy32+62WJA1NLx9VOCpktW5yI4iSErf60ffNLL
	Wpl0+cQcfYquSoyQE2Q/bqFAjXkGGDLsUonBFmAvzDmx/zy8qr5ZdTCeJdNIGS4lid06H0ZqP5G
	XrBEYvjXAnZ2zD8TdiE6A2YA/hHf4HMlyxVcqGTVqCl4oZcYPPAsSnMKmtzuvH254N1cRX9oLLQ
	9PAcQcx5mMxbe3hTLAzKFe/eaM6HpSoNev1avj7lKyC/oV0mTCH/nDnrC5u9Cx5YkWe9JIAEJSC
	YKGq+Y57giGMfIHbYO/0QaA==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr182107495e9.9.1798220805227;
        Fri, 25 Dec 2026 09:46:45 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm501972165e9.3.2026.12.25.09.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:46:44 -0800 (PST)
Date: Fri, 25 Dec 2026 18:46:43 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 1/9] block: support SEEK_DATA and SEEK_HOLE on block
 devices
Message-ID: <20f5b21075a420de4f2ecd187468b0767d9c116f.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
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
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

lseek(SEEK_DATA/SEEK_HOLE) on a block device returns -EINVAL, so tools
like cp and qemu-img copy every byte of a thin or file-backed device.
Drivers such as loop and dm-thin know which ranges are unallocated.

Add ->seek_hole_data() to struct block_device_operations, and the
exported helper bdev_seek_hole_data() for lseek and stacked drivers.
The helper maps partition offsets to disk offsets, clamps the answer to
the partition, and returns -ENXIO at or past the end, as filesystems do.
A hole must read as zeroes and have no storage allocated; a driver may
report less hole than exists, never more.

blkdev_llseek() writes back dirty page cache from the start offset
before it asks the driver, so that a completed buffered write is not
reported as a hole. It keeps the mapping's error state for fsync.
Asking only the page cache for the hole range found by the driver would
avoid the writeback, but needs a retry loop for SEEK_HOLE.

A device without the callback returns -EOPNOTSUPP instead of -EINVAL.
Userspace can tell "not supported" from "no holes" and from an invalid
whence, and a stacked driver gets the same code from the helper.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 block/bdev.c           | 56 ++++++++++++++++++++++++++++++++++++++++++
 block/fops.c           | 26 ++++++++++++++++++++
 include/linux/blkdev.h |  3 +++
 3 files changed, 85 insertions(+)

diff --git a/block/bdev.c b/block/bdev.c
index 09fb3ea7da49..cb38c1d133c0 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -156,6 +156,62 @@ int bdev_validate_blocksize(struct block_device *bdev, int block_size)
 }
 EXPORT_SYMBOL_GPL(bdev_validate_blocksize);
 
+/**
+ * bdev_seek_hole_data - find the next hole or data in a block device
+ * @bdev:	block device to query
+ * @pos:	byte offset into @bdev to start the search at
+ * @whence:	%SEEK_DATA or %SEEK_HOLE
+ *
+ * A hole is a range that reads as zeroes and has no storage allocated.
+ * Everything else is data. The driver may report less hole than exists, but
+ * never more. The answer includes all writes that completed before the call.
+ * Writes in the page cache of @bdev that are not yet written back are not
+ * seen; the caller has to write them back first if it needs them.
+ *
+ * The file position of @bdev, or of any file the driver uses, does not change.
+ *
+ * Drivers implement ->seek_hole_data() in &struct block_device_operations.
+ * It works on whole-disk offsets: @pos is checked to be inside the disk, and
+ * a return value at or past the disk size means "nothing found before the
+ * end". It may sleep. A driver loop that can cover a large range checks
+ * fatal_signal_pending() and returns -%EINTR. The block layer does not enter
+ * the request queue around the call, so the driver may send requests to its
+ * own queue to find the answer. As for the other block_device_operations, the
+ * driver keeps the data it uses valid until ->free_disk(), or protects it
+ * itself.
+ *
+ * Return: the offset of the first data (%SEEK_DATA) or hole (%SEEK_HOLE) at or
+ * after @pos. With %SEEK_HOLE and no hole before the end of @bdev, the size of
+ * @bdev. -%ENXIO if @pos is outside of @bdev, or with %SEEK_DATA if there is
+ * no data at or after @pos. -%EOPNOTSUPP if the driver does not report holes;
+ * a stacked driver then treats the range as data. Other negative errors come
+ * from the driver.
+ */
+loff_t bdev_seek_hole_data(struct block_device *bdev, loff_t pos, int whence)
+{
+	struct gendisk *disk = bdev->bd_disk;
+	loff_t start = (loff_t)bdev->bd_start_sect << SECTOR_SHIFT;
+	loff_t size = bdev_nr_bytes(bdev);
+	loff_t ret;
+
+	if (whence != SEEK_DATA && whence != SEEK_HOLE)
+		return -EINVAL;
+	if (!disk->fops->seek_hole_data)
+		return -EOPNOTSUPP;
+	if (pos < 0 || pos >= size ||
+	    start + pos >= bdev_nr_bytes(disk->part0))
+		return -ENXIO;
+
+	ret = disk->fops->seek_hole_data(disk, start + pos, whence);
+	if (ret < 0)
+		return ret;
+	ret = max(ret - start, pos);
+	if (ret >= size)
+		return whence == SEEK_DATA ? -ENXIO : size;
+	return ret;
+}
+EXPORT_SYMBOL_GPL(bdev_seek_hole_data);
+
 int set_blocksize(struct file *file, int size)
 {
 	struct inode *inode = file->f_mapping->host;
diff --git a/block/fops.c b/block/fops.c
index c55cd2ce4733..2a08caa563e8 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -585,6 +585,29 @@ const struct address_space_operations def_blk_aops = {
 };
 #endif /* CONFIG_BUFFER_HEAD */
 
+static loff_t blkdev_seek_hole_data(struct file *file, loff_t offset,
+				    int whence)
+{
+	struct block_device *bdev = I_BDEV(file->f_mapping->host);
+	int error;
+
+	if (!bdev->bd_disk->fops->seek_hole_data)
+		return -EOPNOTSUPP;
+	if (offset < 0 || offset >= bdev_nr_bytes(bdev))
+		return -ENXIO;
+
+	/* the driver does not see dirty page cache: write it back first */
+	error = filemap_fdatawrite_range(file->f_mapping, offset, LLONG_MAX);
+	if (error)
+		return error;
+	filemap_fdatawait_range_keep_errors(file->f_mapping, offset, LLONG_MAX);
+
+	offset = bdev_seek_hole_data(bdev, offset, whence);
+	if (offset < 0)
+		return offset;
+	return vfs_setpos(file, offset, MAX_LFS_FILESIZE);
+}
+
 /*
  * for a block special file file_inode(file)->i_size is zero
  * so we compute the size by hand (just as in block_read/write above)
@@ -593,6 +616,9 @@ static loff_t blkdev_llseek(struct file *file, loff_t offset, int whence)
 {
 	struct inode *bd_inode = bdev_file_inode(file);
 
+	if (whence == SEEK_DATA || whence == SEEK_HOLE)
+		return blkdev_seek_hole_data(file, offset, whence);
+
 	return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
 }
 
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 888da05da931..747ce61f013a 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1668,6 +1668,8 @@ struct block_device_operations {
 			enum blk_unique_id id_type);
 	int (*init_dma_buf_io_ctx)(struct block_device *,
 				   struct dma_buf_io_ctx *);
+	/* contract: see bdev_seek_hole_data() */
+	loff_t (*seek_hole_data)(struct gendisk *disk, loff_t pos, int whence);
 	struct module *owner;
 	const struct pr_ops *pr_ops;
 	const struct blk_se_ops	*se_ops;
@@ -1720,6 +1722,7 @@ static inline void bio_end_io_acct(struct bio *bio, unsigned long start_time)
 }
 
 int bdev_validate_blocksize(struct block_device *bdev, int block_size);
+loff_t bdev_seek_hole_data(struct block_device *bdev, loff_t pos, int whence);
 int set_blocksize(struct file *file, int size);
 
 int lookup_bdev(const char *pathname, dev_t *dev);
-- 
2.53.0

