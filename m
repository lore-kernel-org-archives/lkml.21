Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980332;
	b=Qmrqr1AqeOqK0smwNGTRRW0A1088GRcUESlblYVDpOMqqLvyzAFncevs0vLvvxM8JY0U
	 +A9XjYg0+gMIzMusQzVrxRaCI9W5eV/AppA0DReolypGi7pHTCokQcwEgrao9zyLZfgGh
	 pwCstJaxiSIbkFKE9IBU1BwhNlbGRAZ2nZ4v261t/ZaWiTpgQFtXqeC/C/IrwNpvW0dlr
	 sJhh8Vfq4SpqleYxSq5rIxRk2mEwhSk6d2Db8X/gPRTQwhx6FHcBks8qyOwQQS7w3gFIr
	 J6gpgllIXcHhukAaqBFW6iCfQv/ybjklwxxwFkH5GzrgbNnPdVo0GyQ1LQZwLbRaCFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=NwkJYhmAkXpLuazwmJN4z8QojBUYjaADAb9QxYN1eyE=;
	b=10hPF+YEynaDoJg5XTmAOJNe2aj3iwWN8vl+oGX65k5FP7Bn0EnIVvYWtb90VH+3iDMq
	 VnGwIn1XuMMLo3WX4rDuhd7HFwO9ISkjKJAXsBN4EQE7Iq2qJRM4Ik2UW2aDxdlPVHG8s
	 cQU9ZwWj5TQSTicTpwtKdySMa49dtbI+X66lyPbXPcN1Qq4WvEJWGj5mXrsD9mho10usg
	 uVd5nM2o/ZA8SB/2RKqP6hWv8GkUw/AF4bYMM8EQKSiRJ2niyyWAvqbqBcaXUb97aJpFr
	 o1lrricxaSONjafaSeX8Gvra2QfI+mcYOw0iURTJYsoLC9MUnGYedduYAnU9f+szRDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p7D1+qK0;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAB7606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAB7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p7D1+qK0
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67583c777abso9982438d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980331; x=1796585131; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NwkJYhmAkXpLuazwmJN4z8QojBUYjaADAb9QxYN1eyE=;
        b=p7D1+qK0nmMwXupnQ/CY4XewQXJpj9fTC92EPGlhEzsTXTQn+gJQTAdq2G4QjHnH0X
         wu28KTYzHo/qVxPeqnunwoQ/viPtM/RwwQcT76dst5yBGmbYPjEvfOwAp17cr0grGbjO
         Hw7WUjBmj1OPr8JxcqhaJGoQxcOtwriZ0JxcQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980331; x=1796585131;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NwkJYhmAkXpLuazwmJN4z8QojBUYjaADAb9QxYN1eyE=;
        b=bAtq3I4c65Hsg3ldbiB3Vzfv5nrecfDwOB6MKL6PgAVkRZuXmnUFwXr3ruIDvbIn81
         FVWhkG14TqyeG7SZlKNkng32Fuc12QzljfR3rYg6m5HjOn6wKxMar5saEifaMhSBaL5L
         3JiRcWVppvdvh/ruV6vn+AlUJIdEcaElbhoT+jQGbqPnA5bK1Dr3pUhegKMkLOAsU9gn
         hZ63UuDjHMH5x6UsSMlLYCSB0Ru/JiNKJqvYiSJMWuUkAD9EYPHRAmWExkM/GALGzKp/
         svTcGOCH3ec20drwBuK8mRssXPjXa5mU92sRu72kcQ+40Ntzz8pStIRnIzaFQYoxld9F
         o1LQ==
X-Forwarded-Encrypted: i=1; AL+hErGm9D0hdGy+7l343Ffyb1cgpd1NaE4wjy2fg47sqwMaOGBenXei0sw5nOQPW3m54r5xWiNdL0k+u4RJrmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z88skAJup8sqW4EshOnkzUWusnJOUEhSouiGK6xE4mjAqkjr2HX
	SSYKJEqrupSF5vOfaVc4ozvtl05I/aw3vvUR+e/SpnqO543irRF+39LPmETzCqa/xls=
X-Gm-Gg: AZFdTZctdbf2KcSY3TSHctgLBjt84PdP2eaqdgjv20MsYQgojQ4tGa/ygBo6GpQ/hPl
	3TgCDLgjdMPvgMjYVSrzITMFr9vvNr5EX1nw6uLzVQDhnYgwHnVrk0Kmow/2rS2xgewWpMdHGfr
	jkOc7MCj1BkS0dcLvIW/77QOq0JGKyoGEnzQQbYLC8dHPCV4bac3f4+j1hxh04HL1d7YE7EGvYY
	GVwpa+v1pHKwpr9NoPFrOmaLwG2pH2PizR/BdqsmKexj/nMgMPKlXW7NyvrW/VpMF4dV6OIteI1
	oo7G/Cq6f2euOoTieEGoLdFvo6AOW7Cp60QcGUi1jO8SDRMkRm+MLhSVk2QR4ruIafJASG9xNZx
	twnLImLyD8zaTLiSvzXM7JZs+HMhfzLxM6CEPnqxyYqwpPu3YdbKmJvUEu1q3FkDPHrP9JU79IH
	LN0/45NfTvQF+DNQlzzpKcQeiZsD3NjsY/Cxb2kVtR+L9OBMeuJcreWwLSvoieMgkcqYjvBL4Qg
	NZRw5v8eLzhaeOQydToRUL30LCPqLciunz0HpHKyr6sjM15+6ax5R/rO5dbPBj+tfYAmYcDiFSE
	gfR75a1pCOOAaZOTTTAxVVxODTYRARYjAwrHIb7jvD/ve2SugmNWu6r+p08jKlK96MhVGk8L1/9
	HRcPO2kayPx9xDq6a0cozv+8hbgyBUP/tmAaW1Vs1FLC7wXZjsqJ8GHxGAiGbDAKxeij+BvOgLi
	zE+1XqqJs5NpYPzVpNcWjckDrTEG1cZpdUP7evouweTd0OyDRTv3EBtL72RCGYZ02z3dtB+KUeB
	uP1oF1B4lpJuO5VDZDv8YE=
X-Received: by 2002:a05:690e:1916:b0:677:c281:d685 with SMTP id 956f58d0204a3-67dec491f8dmr12211955d50.34.1795980330781;
        Sun, 29 Nov 2026 11:25:30 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm14284621d50.2.2026.11.29.11.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:29 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:28 -0800
Message-ID: <44956018d53bec003e22fe144cca5543862c346a.1795967558.git.chris@chrisdown.name>
In-Reply-To: <cover.1795967558.git.chris@chrisdown.name>
References: <cover.1795967558.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 4/5] scsi: sd: Fix WRITE SAME(10) count truncation when the
 mode changes
To: "Martin K. Petersen" <mkp@kernel.org>,
    "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: Christoph Hellwig <hch@lst.de>,
    linux-scsi@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Bart Van Assche <bvanassche@acm.org>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sd sets provisioning_mode and zeroing_mode before it freezes the queue
to commit the new limits. Until then, requests are still sized for the
old mode, including the ones that are already queued. For example,
take a slow disk in unmap mode with a backlog of 0x20000-block
discards. Writing writesame_10 to provisioning_mode sends the queued
ones as WRITE SAME(10) with a count of zero. Now that the zeroing mode
depends on the capacity, the same happens to queued write zeroes when a
disk shrinks and sd moves it to writesame_10_unmap.

A request is only sized once it has entered the queue, so none that
were sized for the old limits are left once the queue is frozen. Let's
change the modes at that point, as nvme_update_ns_info_block() does for
its own state.

The same goes for zeroing_mode_store() and
max_write_same_blocks_store(). The latter also sets max_ws_blocks
before it takes the limits lock, so zeroing_mode_store() can accept
writesame_10_unmap for the new value while write zeroes sized for the
old one are still queued. Set it with the queue frozen as well.

sd_revalidate_disk() can't freeze the queue while it's still sending
commands to the disk, so move sd_config_discard() down to where the
limits are committed. That is after the new capacity is set, though.
If the disk has just grown past 2^32 blocks, a request to the new
blocks would then go out as WRITE SAME(10) with its LBA truncated until
the mode changes. So, set the capacity after the modes when the disk
has grown. When it has shrunk it still has to come first, because the
modes for the smaller disk can't address all of the old one.

Committing the limits drops the limits lock, so another revalidate may
have picked the modes for a different capacity by the time we set a
grown one. Take the lock again for that, and set it from
sdkp->capacity, which is what the current modes were picked for.

You might wonder why we don't set the capacity with the queue frozen,
as nvme does. That sends the uevent with the queue frozen, which
lockdep complains about.

Fixes: c98a0eb0e90d ("[SCSI] sd: Logical Block Provisioning update")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 61 ++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 50 insertions(+), 11 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 09cb64ca6db4..f4db971d7abe 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -603,6 +603,7 @@ provisioning_mode_store(struct device *dev, struct device_attribute *attr,
 	struct scsi_disk *sdkp = to_scsi_disk(dev);
 	struct scsi_device *sdp = sdkp->device;
 	struct queue_limits lim;
+	unsigned int memflags;
 	int mode, err;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -622,8 +623,12 @@ provisioning_mode_store(struct device *dev, struct device_attribute *attr,
 		queue_limits_cancel_update(sdkp->disk->queue);
 		return -EINVAL;
 	}
+
+	/* Queued discards are sized for the old mode. */
+	memflags = blk_mq_freeze_queue(sdkp->disk->queue);
 	sd_config_discard(sdkp, &lim, mode);
-	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
+	err = queue_limits_commit_update(sdkp->disk->queue, &lim);
+	blk_mq_unfreeze_queue(sdkp->disk->queue, memflags);
 	if (err)
 		return err;
 	return count;
@@ -653,6 +658,7 @@ zeroing_mode_store(struct device *dev, struct device_attribute *attr,
 {
 	struct scsi_disk *sdkp = to_scsi_disk(dev);
 	struct queue_limits lim;
+	unsigned int memflags;
 	int mode, err;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -671,9 +677,12 @@ zeroing_mode_store(struct device *dev, struct device_attribute *attr,
 		return -EINVAL;
 	}
 
+	/* Queued write zeroes are sized for the old mode. */
+	memflags = blk_mq_freeze_queue(sdkp->disk->queue);
 	sdkp->zeroing_mode = mode;
 	sd_config_wzeroes_unmap(sdkp, &lim);
-	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
+	err = queue_limits_commit_update(sdkp->disk->queue, &lim);
+	blk_mq_unfreeze_queue(sdkp->disk->queue, memflags);
 	if (err)
 		return err;
 	return count;
@@ -722,6 +731,7 @@ max_write_same_blocks_store(struct device *dev, struct device_attribute *attr,
 	struct scsi_disk *sdkp = to_scsi_disk(dev);
 	struct scsi_device *sdp = sdkp->device;
 	struct queue_limits lim;
+	unsigned int memflags;
 	unsigned long max;
 	int err;
 
@@ -736,16 +746,19 @@ max_write_same_blocks_store(struct device *dev, struct device_attribute *attr,
 	if (err)
 		return err;
 
+	lim = queue_limits_start_update(sdkp->disk->queue);
+
+	/* Queued write zeroes are sized for the old limit and mode. */
+	memflags = blk_mq_freeze_queue(sdkp->disk->queue);
 	if (max == 0)
 		sdp->no_write_same = 1;
 	else if (max <= SD_MAX_WS16_BLOCKS) {
 		sdp->no_write_same = 0;
 		sdkp->max_ws_blocks = max;
 	}
-
-	lim = queue_limits_start_update(sdkp->disk->queue);
 	sd_config_write_same(sdkp, &lim);
-	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
+	err = queue_limits_commit_update(sdkp->disk->queue, &lim);
+	blk_mq_unfreeze_queue(sdkp->disk->queue, memflags);
 	if (err)
 		return err;
 	return count;
@@ -3825,7 +3838,9 @@ static void sd_revalidate_disk(struct gendisk *disk)
 	sector_t old_capacity = sdkp->capacity;
 	struct queue_limits *lim = NULL;
 	unsigned char *buffer = NULL;
-	unsigned int dev_max;
+	unsigned int dev_max, memflags;
+	sector_t sectors;
+	bool grown;
 	int err;
 
 	SCSI_LOG_HLQUEUE(3, sd_printk(KERN_INFO, sdkp,
@@ -3879,8 +3894,6 @@ static void sd_revalidate_disk(struct gendisk *disk)
 			sd_zbc_read_zones(sdkp, lim, buffer);
 		}
 
-		sd_config_discard(sdkp, lim, sd_discard_mode(sdkp));
-
 		sd_print_capacity(sdkp, old_capacity);
 
 		sd_read_write_protect_flag(sdkp, buffer);
@@ -3923,10 +3936,36 @@ static void sd_revalidate_disk(struct gendisk *disk)
 
 	sdkp->first_scan = 0;
 
-	set_capacity_and_notify(disk, logical_to_sectors(sdp, sdkp->capacity));
-	sd_config_write_same(sdkp, lim);
+	/*
+	 * The WRITE SAME(10) modes can't address all of a disk with more than
+	 * 2^32 blocks, so don't show a bigger capacity until they are gone.
+	 */
+	sectors = logical_to_sectors(sdp, sdkp->capacity);
+	grown = sectors > get_capacity(disk);
+	if (!grown)
+		set_capacity_and_notify(disk, sectors);
 
-	err = queue_limits_commit_update_frozen(sdkp->disk->queue, lim);
+	/*
+	 * Queued requests are sized for the old modes, so only change the
+	 * modes once the queue is frozen.
+	 */
+	memflags = blk_mq_freeze_queue(sdkp->disk->queue);
+	if (sdkp->media_present)
+		sd_config_discard(sdkp, lim, sd_discard_mode(sdkp));
+	sd_config_write_same(sdkp, lim);
+	err = queue_limits_commit_update(sdkp->disk->queue, lim);
+	blk_mq_unfreeze_queue(sdkp->disk->queue, memflags);
+	if (grown) {
+		/*
+		 * The commit dropped the limits lock, so another revalidate
+		 * may have run since. Show the capacity that the modes are
+		 * for now.
+		 */
+		mutex_lock(&sdkp->disk->queue->limits_lock);
+		sectors = logical_to_sectors(sdp, sdkp->capacity);
+		set_capacity_and_notify(disk, sectors);
+		mutex_unlock(&sdkp->disk->queue->limits_lock);
+	}
 	if (err)
 		goto out;
 
-- 
2.56.1

