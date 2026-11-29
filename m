Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980328;
	b=QKhx/u5bqsrhG9k/dhFLaDIRreE6qy123amLSOo0UWCZ+IjDT0ZxHz/wjYEMmyDNqOUK
	 87HnG6KHn5carxFpTurnlWPspWLkhVpUK4PSv/9UiDHhBrDisREgotEgD0OGRZphW06L4
	 OxBiM2U6V8GpksC/UeR0bhf1hIGgA7tOljQa4y+wach3lsnffdoqm6IDjxjvjzjkeiNEd
	 L0DTYAmmPBY/1Vuae4zK62ijmxy0vLJblWb4rPExFfUmwPM+7BB/MPvTFDy3l0F29Mvj9
	 dVVGsKIxAePZT0fsCKPiVOzY5MQqRj12h6YfpTzmYdtc7XYsqHHUL/n20cuiMtxbR4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=iJIZqHw5naJMpfZLUPL/M327CkYTtzK+qIjOVezg8gI=;
	b=qVojudELK0GAYPg0CphPV4ZUK9OrPFNuBCKyrkd/Hmmh4Une+TzbtajElGfJQiRanMYW
	 Whnvwb57QFwUuRfINAix+nG4UlgTKWHSyO7Aiz5bOWuB4oOY9aYbQDI/oFYhxIBw2KFwg
	 gytYcZJ1V0O2fP7FOsInrdvmojlcA9UB1xNYNC16uZWk/lgYFWUhY+adNiXbnNB2OjPxM
	 mdRLvUmXH4XZPuEAxVSEHHPW/hG7fP5n/lBB88rYGqHltjzH23EVe6qilSQAojsPIJLtY
	 n+Sk+tqu6nbJTOe70z789R+eeZk0HBmJHdVKcMwTSJiuF7uM3UGor7qhWuvjWHniiLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iz7FXNNU;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48246606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48246606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iz7FXNNU
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db0791748so10924076d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:25:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980327; x=1796585127; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iJIZqHw5naJMpfZLUPL/M327CkYTtzK+qIjOVezg8gI=;
        b=iz7FXNNU3v8RX84P4pMujV0bkEHQDdrN4LRh5KWFlTj4yftPS63/1oiPKl7vhlz6cn
         +kZOWH0bPKR80QcPQVyCY59DnrYiJlm+4Mmroa2IT9PCiDa7rBhszvRB9ogTd5LFISy7
         riHhRPpADBiG0YlYNLIwCcXuyR2E0aMONvdxs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980327; x=1796585127;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJIZqHw5naJMpfZLUPL/M327CkYTtzK+qIjOVezg8gI=;
        b=eAADzoX7iLveEmKn+LISXWlslMcpJrk4AqFjBmhKwhw9azGy7KJ08/dhP/w5B3dhjs
         ohq/jCWtvtRvxWcuUhHtMPXiK7kGzsRm9/ANQXoodmcpmXIkI4iV9B3b9PuyQ1ZZh6XA
         MuRIlCQCKYZ+SVqlVsKVua7ppBeL0C48BcneWK/al8wEEdPKQ4fu5SgkfKh1+kV892k8
         d1+o6nzB/b3aeZCmQKL+dwquxaAAGLQ9wEKns6DWwWp6IlgUI0l4pjY8Qms9Yh2Gs9ZX
         8/lVJRwDlHgwXm6LvMgr84WTiOIAdVcPlvpcI6wmu0pmyZh/pE8iJoXkV8z8NJnk2KFX
         FPnQ==
X-Forwarded-Encrypted: i=1; AL+hErFxQsjlbRuqGMY+tUy5GnyDQf+eFsNzE6iWH3F2RPmeiKlHyHmfljV7br3cMb5exzsBCDjn8SxpUb64Nqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tsKcOrwt2lKXQuH4X9EnbCsDFtBPuvcIR3A8ButFokv4KHmk9
	gBwWp7WF9+6g+Sb9PRUsBslqgfLTEYSGmhEEToF4SwuEpFHjyh4oPSDUqKi/Cmu1ENk=
X-Gm-Gg: AZFdTZfOQSd4XI+lNElo50ChJwfK8WF9YMHUQvpKn02bCe0jtAKiXD34YvES4WQx5v3
	bMxVDY+rkYxwsIb9lxa9qu80ZEWeETLI1m5m+iXH9aBK06yN2yOpkFdIQ5EBzi9wPnpr1ziSbum
	52QxZpfoX+fWbohnkGTuZW3Ce9tBGNV1WNEG21cgAfeH2pFusmgo51TnC1oulpCgUDvhM8G9cGl
	JS/mCN0PWcjBfOVR9cRLrDRcMS6GJGEAlSNhQsRbkWSl0FWZ7LIBte2ghWrDUDYmi0mPyqfXAZj
	aZXaBZbcJZ17SoueG+Lh69TX9K50iJoeGfQFK62ccelIcPzdfC/NZPgl9xBsKMIQbL7WyXloM/m
	BEiDS8b9rAoPWWid/3kpSM1VaKxnBJuT9gA2TvKN4BzDzIz7grJTWcuGFgD3rn4PhzE+Nm2vkFs
	4hDpEN5oCvTo45I9v0ciqfs50buMtZWtm1Kb91I7buqups2EurwZIIQPlRhHf6IIWDLxS46ahHY
	PU2vmRUnkaA9b1IaitacTck4i0tn3jWLx0ydAALNGCMtsy6vYRR4oHUzqsIJa0ORFbifyr3SxS2
	FvnFK8cUpmDw3kVbjTtAofzuDp8FwWtmvNHAA9wLapAw1/3D6Gnv6IK4aFWft/6Dzsa82m1vH/h
	g1gF0MxL7+IWKYv+G28DhDG+dqRC8LGIpo8j4Ag9h9r0o1Kay1QVUjJO3XFPx9TNh2/ursrVnfx
	I8UbQDPKCaTd1OsLWQEkejXMDmSRJRUTcca99zmuVAm+rOOVkBw/uVQjieDahsMuvVmxTyOEvi3
	9KHaBcIGMwwDVMBFt+WRNw=
X-Received: by 2002:a05:690e:191a:b0:67d:b753:f6ff with SMTP id 956f58d0204a3-67df43ce21emr15370959d50.32.1795980327427;
        Sun, 29 Nov 2026 11:25:27 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b7502sm14225230d50.20.2026.11.29.11.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:26 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:24 -0800
Message-ID: <acdcf31694b29dd80fc9f10a2509121ece0b37de.1795967558.git.chris@chrisdown.name>
In-Reply-To: <cover.1795967558.git.chris@chrisdown.name>
References: <cover.1795967558.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/5] scsi: sd: Fix data corruption in WRITE SAME(10) write
 zeroes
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

In writesame_10_unmap mode we send write zeroes as WRITE SAME(10).
If the LBA or count doesn't fit, we truncate it and can return
success without zeroing the requested range. If the LBA wraps, we
can also corrupt live data near the start of the disk.

The LBA doesn't always fit because WRITE SAME(10) only has 32 bits for
it. Given that, we should only select writesame_10_unmap when a 32-bit
LBA can address the whole disk, and we shouldn't accept it in
zeroing_mode for a bigger disk either. A bigger disk gets WRITE SAME
without UNMAP instead, which already uses the 16-byte command where it
has to.

For the count, let's cap the queue limit when sd selects this mode so
large requests can still unmap in chunks. Writing to zeroing_mode
doesn't change the write zeroes limit, so don't accept
writesame_10_unmap there if max_write_same_blocks is too big for it.

A revalidate changes the capacity and max_write_same_blocks under the
limits lock, so zeroing_mode_store() checks them under it too.

sdkp->capacity is also set to zero as soon as the medium of a removable
disk is found to be gone, while the gendisk keeps the old capacity
until the next revalidate. So, check the gendisk capacity as well.

Fixes: e4b878371b85 ("sd: implement unmapping Write Zeroes")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 13e399631fa8..26f40db3fd75 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -146,6 +146,20 @@ static void sd_large_pool_destroy(void)
 	mutex_unlock(&sd_mutex_lock);
 }
 
+/* WRITE SAME(10) only has a 32-bit LBA field. */
+static bool sd_can_use_ws10(struct scsi_disk *sdkp)
+{
+	sector_t max_blocks = (sector_t)U32_MAX + 1;
+
+	/*
+	 * A removable disk without a medium has an sdkp->capacity of zero,
+	 * but the gendisk keeps its old capacity until the next revalidate.
+	 */
+	return sdkp->capacity <= max_blocks &&
+	       get_capacity(sdkp->disk) <=
+	       logical_to_sectors(sdkp->device, max_blocks);
+}
+
 static void sd_config_wzeroes_unmap(struct scsi_disk *sdkp,
 				    struct queue_limits *lim)
 {
@@ -643,6 +657,14 @@ zeroing_mode_store(struct device *dev, struct device_attribute *attr,
 		return -EINVAL;
 
 	lim = queue_limits_start_update(sdkp->disk->queue);
+	/* A revalidate can change these, so check them under the lock. */
+	if (mode == SD_ZERO_WS10_UNMAP &&
+	    (!sd_can_use_ws10(sdkp) ||
+	     sdkp->max_ws_blocks > SD_MAX_WS10_BLOCKS)) {
+		queue_limits_cancel_update(sdkp->disk->queue);
+		return -EINVAL;
+	}
+
 	sdkp->zeroing_mode = mode;
 	sd_config_wzeroes_unmap(sdkp, &lim);
 	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
@@ -1230,13 +1252,18 @@ static void sd_config_write_same(struct scsi_disk *sdkp,
 
 	if (sdkp->lbprz && sdkp->lbpws)
 		sdkp->zeroing_mode = SD_ZERO_WS16_UNMAP;
-	else if (sdkp->lbprz && sdkp->lbpws10)
+	else if (sdkp->lbprz && sdkp->lbpws10 && sd_can_use_ws10(sdkp))
 		sdkp->zeroing_mode = SD_ZERO_WS10_UNMAP;
 	else if (sdkp->max_ws_blocks)
 		sdkp->zeroing_mode = SD_ZERO_WS;
 	else
 		sdkp->zeroing_mode = SD_ZERO_WRITE;
 
+	/* Split large requests so they can still unmap. */
+	if (sdkp->zeroing_mode == SD_ZERO_WS10_UNMAP)
+		sdkp->max_ws_blocks = min(sdkp->max_ws_blocks,
+					  (u32)SD_MAX_WS10_BLOCKS);
+
 	if (sdkp->max_ws_blocks &&
 	    sdkp->physical_block_size > logical_block_size) {
 		/*
-- 
2.56.1

