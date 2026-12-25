Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220821;
	b=f9qECG3Ct+zetXXhYHgdAzkPufn11CvlFFqFaks73/7r4GhOuJe02/NkyD1pBSbxHk7Z
	 x0JKPbWhuW7zMuR6QwLE0pWb/pdnsxe7tGBTGwu3mbGlMh4knsJ9pxD2r/fcZ82KQEA3z
	 RwAKzoisZIIk+WlPSGCU6ia6/QnFUPTQT78X3/Sl3hMmN60kp8Qmocrm9nSTGClU4LcyE
	 i4wLD4uPwzgIL+bdvZCLcAHhLpk6WTc1w4OL44Nk0XBCDz+AKImu8egG81Mu3DYLDqRNX
	 5yVB1UlhDeoWBRd04tPL8rpH4zML4gmuHO6PcLbyc4OJAmh31h1bJ1uGyeddUfdu3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R07wQDuSEiFWaUmcev05Bd8KTeDy6xX1sivgZ+Fi3tE=;
	b=dHiWUDQyFu2awVlK2HvUjM73Oy8QcOvPrVoya0M5zmUzP9y6cWb8JBA54iHxwYTMVX26
	 r1ETCakXSF0S6/0ZTtuWB6LbyRdMI9MPVTOeedwlbcrDaZVC+Ii7wehiJpVUA6Iqub8ET
	 ID/EU3wZcxXdCjDBGCqgDCqrq8RF7NTR/ZAd+C4IDWkKnSOKYyI1vkbzlh1kOrdD9uiJ8
	 aDIemGRyKzTVMbQD+Ih48z+kTt/pRXSzxSnM9BHrkhgfsFuVGUJnncvKCN3PdLKjgLmmK
	 yhzMJhNlc/IOr4GuuxEJMoUsAxtFni+11Uwf3HUm2dvD3y9rJMvMvt3Dsh+vJbljOtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="Af16/hfU";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C53C606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C53C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Af16/hfU
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso30738735e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220819; x=1798825619; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R07wQDuSEiFWaUmcev05Bd8KTeDy6xX1sivgZ+Fi3tE=;
        b=Af16/hfUaR4Gxr9v6guGt9FY/MtX338GptH2sFKY/6p+zcv/pZNVXGkFHY9bFNRvFq
         jNtlcaPtMGNoWD0h+MWHyq8GrZttQguGChUGGAHn6EcQn5oGwu7LLwAAiJsWfT+ntnWr
         YXMYM8COPYE3oC1d3j0dXYqDl/OTN3UYQQ6+QlyP5aUlSOag4qQtWvGbScd1Z3Ns5FSZ
         NpdWlcFREos1m4oklwYpTU53Dr9Yo2xEdxHVGnrr55cKiU++cHEr+21bL98rnVnI1KX2
         KhTW4Wdgccs1anrpimYsck/07ZMy36f6RPRSpeMVtMBj3NMwAX8W6RAHYB+HSOOGrJPu
         aE6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220819; x=1798825619;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R07wQDuSEiFWaUmcev05Bd8KTeDy6xX1sivgZ+Fi3tE=;
        b=NFNpWqoii9L8HJBQJ0r09SlvHU017/OCgiNKbG/QjJ6iSRje76nowohElcYcZZTluf
         GrqC+MZUh8ib7UOEp/3pA536Q+SDfDGhXO6aRBXPbteQ+EZd6G28GyxSlLEEFPCAPi8X
         Ui9GnoogbfWkwG42GsMeQr9Kx/aJ6XG3uFJpOg7VfuDkNo/Ur3ldPtBwGKzqCY4A0fCY
         tkMvV1zaY9G3rnF0sgoJFFYHbOk7wzK5v7l5xWwZKMHfn7XbSRPDGgcJeZG1EdFj+3XH
         R4Ao/TjVAsz6gXiUKZguSlWdVlSEM/VkkLW6wmAjJwvFztH06QJBRxI0x0fTmnjqhyKh
         iyew==
X-Forwarded-Encrypted: i=1; AL+hErGuFqcqxTkLCniJ08hqLhaTD1gKrVHFd/TBE92QGh00VuQALAhYCnzl+Zg/aXOqaPW2MZw3HBMVkqTEjYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ7mW8f9+WOvT+iB9BxeibSWYIImzeDf3j6v0MlVoU5wVgEpyd
	MBOyoHZ6267mAtD5Rl0u4buXAAidAs8y8yzfnfjq3M+dAARJYcMjY/F/6bR720E0Ndk=
X-Gm-Gg: AZFdTZeEBTleDhGCZ7htKMpC1iM5n0eCucRTsY5QLibhkzo6/Zg+aDB2ezpealFugaj
	btGNe/LeWaEwmHRXZrkttiqcFaB/kQpBvZbCPzBD5Ow6WU2RmSdlayz2R+Cbf565PGE4PaCqcq0
	GfDpa/CrJq8O6GjYItuCWQzAMvNCDvzK0iTVkjaQBj7zT9fYWLsTG1Urc2/BKptUwnCll96nkXk
	XQuHV4g2ucf7ZZATefx3cX2isDZgRQy/Hdiqfz4eWgEJqhDMcQPJEQoYVK/o2Bxz0jinRugZT5I
	Kg6ysemk31tO5CXuVKKcStLuFG3+0G5KKX7YzRcIjs+MJO477L2mOH9xaA4dk/GccG+OrSMuBNM
	2qs1pFiwB969lHFfWeYINi+FMWGIrNJ8tAvPFn0nEgFiwkCKdwI3ZfyjvBLa7xSrOq7aWgHYES8
	lamLxidgVQD0TojTjd/GpvEWzIVauAcw9MTd0aLWS+VszZRvzTQ5Ysm3rXT4fMxQLGbozql4ajR
	Lm4J6pBRRgbdodNYwxaSyuHTTTXgirqEZzz9sLPRdVugh6K6/wQt21hnCOGqU4rNCJ+Vkz8e05j
	XbL8EMp/gCsHXZsRl+ZnsH3b1gLP++LUk7Y3QyY6MNEklK+wgstoEcnZMcXVp3ng8Xb6WGf7wxY
	e7G517hdWXyeSWNX8TEpEqA==
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bdcf85c8e6mr217756265e9.1.1798220818874;
        Fri, 25 Dec 2026 09:46:58 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm425640815e9.6.2026.12.25.09.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:46:58 -0800 (PST)
Date: Fri, 25 Dec 2026 18:46:57 +0100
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
Subject: [RFC PATCH 3/9] dm: support SEEK_DATA and SEEK_HOLE
Message-ID: <6c08429d2dd574338a75f3d6bc1b0268681b21e5.1798220518.git.lars.ellenberg@linbit.com>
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

lseek(SEEK_DATA/SEEK_HOLE) on a device-mapper device is not supported,
also when every target maps to storage that knows its holes.

Add ->seek_hole_data() to struct target_type and implement the block
device callback for bio-based devices. A table in which no target has
the callback is not supported (-EOPNOTSUPP, as for a driver without
the callback). Otherwise the walk starts at the target that holds the
start offset and asks each target with a target-relative offset. A
target without the callback, or one that returns -EOPNOTSUPP, is data.
When a target has no match, the walk continues with the next target,
so a hole that crosses a target boundary is found, and SEEK_HOLE does
not stop at a target without holes.

Add dm_bdev_seek_hole_data() for targets that forward the query to a
device. It reports the range past the end of that device as data, as
I/O there fails, also when the device shrinks during the query.

Request-based devices do not get the callback. The walk holds the live
table's SRCU read lock, so a table swap waits for a running query.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm.c               | 90 +++++++++++++++++++++++++++++++++++
 include/linux/device-mapper.h | 14 ++++++
 2 files changed, 104 insertions(+)

diff --git a/drivers/md/dm.c b/drivers/md/dm.c
index 27463872da0a..435370cfb7d5 100644
--- a/drivers/md/dm.c
+++ b/drivers/md/dm.c
@@ -410,6 +410,95 @@ static int dm_blk_getgeo(struct gendisk *disk, struct hd_geometry *geo)
 	return dm_get_geometry(md, geo);
 }
 
+/**
+ * dm_bdev_seek_hole_data - bdev_seek_hole_data() for a target's device
+ * @bdev:	device that a target maps to
+ * @pos:	byte offset into @bdev
+ * @whence:	%SEEK_DATA or %SEEK_HOLE
+ *
+ * I/O past the end of @bdev fails, for example after @bdev shrank, so that
+ * range is data. A device without hole support is all data.
+ *
+ * Return: the offset into @bdev of the first data or hole at or after @pos,
+ * %LLONG_MAX if there is none, or a negative error.
+ */
+loff_t dm_bdev_seek_hole_data(struct block_device *bdev, loff_t pos,
+			      int whence)
+{
+	loff_t size = bdev_nr_bytes(bdev);
+	loff_t ret;
+
+	ret = bdev_seek_hole_data(bdev, pos, whence);
+	if (ret == -EOPNOTSUPP)
+		return whence == SEEK_DATA ? pos : LLONG_MAX;
+	if (ret < 0 && ret != -ENXIO)
+		return ret;
+
+	/* before and after the query: a concurrent resize never adds a hole */
+	size = min(size, bdev_nr_bytes(bdev));
+	if (whence == SEEK_HOLE)
+		return ret == -ENXIO || ret >= size ? LLONG_MAX : ret;
+	if (ret == -ENXIO || ret > size)
+		ret = size;
+	return max(ret, pos);
+}
+EXPORT_SYMBOL_GPL(dm_bdev_seek_hole_data);
+
+static bool dm_table_reports_holes(struct dm_table *t)
+{
+	for (unsigned int i = 0; i < t->num_targets; i++)
+		if (dm_table_get_target(t, i)->type->seek_hole_data)
+			return true;
+	return false;
+}
+
+static loff_t dm_blk_seek_hole_data(struct gendisk *disk, loff_t pos,
+				    int whence)
+{
+	struct mapped_device *md = disk->private_data;
+	struct dm_target *ti;
+	struct dm_table *map;
+	loff_t begin, len, ret = -ENXIO;
+	int srcu_idx;
+
+	map = dm_get_live_table(md, &srcu_idx);
+	if (!map)
+		goto out;
+
+	ret = -EOPNOTSUPP;
+	if (!dm_table_reports_holes(map))
+		goto out;
+
+	ret = LLONG_MAX;
+	while ((ti = dm_table_find_target(map, pos >> SECTOR_SHIFT))) {
+		begin = (loff_t)ti->begin << SECTOR_SHIFT;
+		len = (loff_t)ti->len << SECTOR_SHIFT;
+
+		ret = -EOPNOTSUPP;
+		if (ti->type->seek_hole_data)
+			ret = ti->type->seek_hole_data(ti, pos - begin, whence);
+		if (ret == -EOPNOTSUPP)
+			ret = whence == SEEK_DATA ? pos - begin : len;
+		if (ret < 0)
+			goto out;
+		if (ret < len) {
+			ret = begin + max(ret, pos - begin);
+			goto out;
+		}
+
+		/* nothing found in this target, continue with the next one */
+		pos = begin + len;
+		ret = LLONG_MAX;
+		if (fatal_signal_pending(current)) {
+			ret = -EINTR;
+			goto out;
+		}
+	}
+out:
+	dm_put_live_table(md, srcu_idx);
+	return ret;
+}
+
 static int dm_prepare_ioctl(struct mapped_device *md, int *srcu_idx,
 			    struct block_device **bdev, unsigned int cmd,
 			    unsigned long arg, bool *forward)
@@ -3813,6 +3902,7 @@ static const struct block_device_operations dm_blk_dops = {
 	.ioctl = dm_blk_ioctl,
 	.getgeo = dm_blk_getgeo,
 	.report_zones = dm_blk_report_zones,
+	.seek_hole_data = dm_blk_seek_hole_data,
 	.get_unique_id = dm_blk_get_unique_id,
 	.pr_ops = &dm_pr_ops,
 	.owner = THIS_MODULE
diff --git a/include/linux/device-mapper.h b/include/linux/device-mapper.h
index cd4faaf5d427..512e06f35686 100644
--- a/include/linux/device-mapper.h
+++ b/include/linux/device-mapper.h
@@ -115,6 +115,17 @@ typedef int (*dm_report_zones_fn) (struct dm_target *ti,
 typedef int (*dm_report_zones_fn) (struct dm_target *dummy);
 #endif
 
+/*
+ * Find the next data (SEEK_DATA) or hole (SEEK_HOLE) at or after the byte
+ * offset @offset, relative to the start of @ti and below the target length.
+ * Returns a target-relative offset; a value at or past the target length
+ * means "none in this target". -EOPNOTSUPP means the target is all data.
+ * Holes must read as zeroes and have no storage allocated, as for
+ * bdev_seek_hole_data(). Without this callback, the target is all data.
+ */
+typedef loff_t (*dm_seek_hole_data_fn) (struct dm_target *ti, loff_t offset,
+					int whence);
+
 /*
  * These iteration functions are typically used to check (and combine)
  * properties of underlying devices.
@@ -216,6 +227,7 @@ struct target_type {
 	dm_message_fn message;
 	dm_prepare_ioctl_fn prepare_ioctl;
 	dm_report_zones_fn report_zones;
+	dm_seek_hole_data_fn seek_hole_data;
 	dm_busy_fn busy;
 	dm_iterate_devices_fn iterate_devices;
 	dm_io_hints_fn io_hints;
@@ -623,6 +635,8 @@ void dm_sync_table(struct mapped_device *md);
  * Queries
  */
 sector_t dm_table_get_size(struct dm_table *t);
+loff_t dm_bdev_seek_hole_data(struct block_device *bdev, loff_t pos,
+			      int whence);
 blk_mode_t dm_table_get_mode(struct dm_table *t);
 struct mapped_device *dm_table_get_md(struct dm_table *t);
 const char *dm_table_device_name(struct dm_table *t);
-- 
2.53.0

