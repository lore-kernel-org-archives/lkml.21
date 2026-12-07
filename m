Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610093;
	b=VIZ25k7CauQokYW3Cl+3JJQq2R4KL365CDV59vFzdX1A05TOISR9fnCRkVHtf/tKZG1B
	 lF5Y+rCI5453VSsFBxoceobYAhw/O9sJeFVvwDnrNMx5lpmiRGqiO+uCn8Ozw8bE32DWu
	 OHJPc3Pa+pli4MWzip9wSvLeYfHpTgMHFaj68Zb0TXchkfVhNj6sIDqBNCfQGK6mnjbKC
	 u7ayXISa9N8/4KjfEZ1TY4a46+D9lkFvMJOp0eV1EyqhfRGv/MaOrKSJpWkhAwMUwv47E
	 JwNZ0TkyrhcMCCJIpa32TIJO8BeRpRJcYjn+GjuSb8jlQs60RebtuLTaMTrR1N/nP6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=UZtCQjB9heKOT7JxCXh/8yDSpcd+pw5gD6D96AUbYHs=;
	b=aVi5+1OlidafLtFfDEA2K9NA/bpbONvq8/CSvVJ8Jq+7NlfiwNqdjAlDwSROctVGKPxy
	 RBZb14sVEhwYiu6V3HCwoEapSQij0fY5xsg7+suodZmB/ryT0pJjy9/ge10uHV1hTHj3y
	 JaDs9QOZTxennCi8CENTKE0ZspEsJdZvNJYHeb/R51iLH/G0uVyl47HXbM8xr/AXHyASB
	 FGK1i3NKlV97/0z6aV6FaKWf5G9vCG/i860OKE+pEjnb7ul5ldaA6Xfo6GIeF7eW/9Vc9
	 ZU9g9Ui+G/i3I5iZNqua/3EiUqAZsYGfYV8TAA33s7Qafwx1OP6FYVXhajCjKFIKb8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=byGStGqm;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29087606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29087606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=byGStGqm
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5f67966adso23952777b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610092; x=1797214892; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UZtCQjB9heKOT7JxCXh/8yDSpcd+pw5gD6D96AUbYHs=;
        b=byGStGqmpTfBmBtefv1U1bic3ri/t8eFfQxenLmv3+kMaRhBtVqdT2BArLfLLYSCG1
         AWdnkxvLLJ8DGBInTnprz7lySKCiIMgZIRcyRAITVaAwuEBBwfzoJMA/C/lwrPLwKbH7
         F3ZSumSumi/Csb1q0G5JWoUheFy90PbuMQjDk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610092; x=1797214892;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UZtCQjB9heKOT7JxCXh/8yDSpcd+pw5gD6D96AUbYHs=;
        b=K1vmS8JdgmXjv7Em3XMN6Y0DtYSVq+99vT2tX+wznKYVLIFyz6lo50dTMkyYoImOIa
         /w0yeOoiBufWDDSKH1V9sY4MLXOlLWvTh0wILfyqBsBdTtfX5kWBLTy7yVEu47zWJOfm
         xtkAT7fpZt6dvIHHaD9snPKGBZhmcvWBwjdc66+RPVAl0HIubrmQ+5ywsbGnR9nXYI7X
         WkGZDCyUyE81PAgULUfO/sn7u2BBvEmBRbosecS5q26B94gr6fiqvUFHIiwxKC1mB1Mk
         hBHAAtoJiGfELBM3q/74V9aIKbPnKZGVOA73QIUkrSNBXZkc7eH2BDG9ngj1TgQAAPiG
         N8AQ==
X-Forwarded-Encrypted: i=1; AL+hErGp6zCfSISzmPHKYs4ui4+kOVbnof9GCYszbM/NCZ3Q3/UWv6o0Z1ofP7kybAgMRsb3uksgQNz6HT+6K84=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAmNL6GlQKGbLK9bmrZwPH1+0W0NqTtSov2JO02X4iMads3+g+
	8jc4unjKU8A0+BAWkzvAl7piKVUBo6GuuSIXKlfPM1G9EbiYX6zh5rr+e2z2kv9dthM=
X-Gm-Gg: AZFdTZcblm0mE4Rv7Fp/6s9StANFyud7e0qb8iWvWzzQ4KsKm45lbyNeEoCRUwSl4QV
	aSS54jYezCW1EFjlnQtLofK6k6fmTHLe8UImHvDY/0MUr/V4I43guhHuucCjKhQ9iLSvxmws98j
	7Kdr4clCL+D/63sjAPDyap4CqOJ/0vI/F7Ku74adOOsqNyAASFGjv1Gc9Sa7LyMP+MMNrjc5hd9
	hUwo51Yms74L0hQzYtMzcNAPTe4ujaQtMtk4yOdSIzEsZq0T+9o3mWjlG3cSVWTAwPBtZN+rNrG
	dslXE+CrR/0Ytycv8jEKifPgj4ZzbxSxHUr3TFP2nHbSL7gqdHAj0RSLLD3Nsf6Mw1bbJ+0godi
	dyxTR6cHXuNbeXAgHCLDEUD+XMsqRfnz9l+PJjt8N7Bt2MPdZahldEPe2su2HOV/B4Fc/B51/ed
	5F1Fl9dIq0O9OiIedjL4ZsaQL+g8HPmIAs4vHpi6vMAcx3HkTEps9MwqVHhYU5jhNBisRXwzlYs
	3NAabunJQxbdIrI7aU2Rev1WVcvGXxBldDICBfR+Tgu0HMZ+MJffXpRTIKG03D0PajqEyor9nVI
	lf0rEv49C+yVJ7iBrAnwKr1Rf0m7FctIohzq53KA70etngZLErsowEiBZJe4UIfp6xJ1KU8xyNO
	k3HbFPOOL+Kbvh+ZRemdtBkYJXGYElaZQtAGEOW5mYMNuCP2CNYG+MQU+IEZrogYM5GTEJKqP76
	EEJXDpiE5vWbDf9XSeml/Hmwyu2DWHuR2GHLoib4mR8WygxPM1LHZIfjzG4ciNtFtwLdYSzARt6
	jUlyk47SNtIpGA48bD7xCkNDlq2OXyYNkTAIZw5+DZ2
X-Received: by 2002:a05:690c:4b88:b0:8ad:bc2e:aad1 with SMTP id 00721157ae682-8b66063c53fmr40303527b3.17.1796610092084;
        Sun, 06 Dec 2026 18:21:32 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2c6fcsm4180128d50.22.2026.12.06.18.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:31 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:29 -0800
Message-ID: <f682ea7c8e3da2665b4d2e8d84d43fe6e05fa136.1796609223.git.chris@chrisdown.name>
In-Reply-To: <cover.1796609223.git.chris@chrisdown.name>
References: <cover.1796609223.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 2/4] scsi: sd: Don't use WRITE SAME(10) on devices
 requiring 64-bit addressing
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

WRITE SAME(10) only has a 32-bit LBA, but sd uses it for discard in
writesame_10 mode and for write zeroes in writesame_10_unmap mode
whatever the capacity. On a disk with more than 2^32 blocks, requests
above that wrap around and unmap or zero blocks at the start of the
disk, and still report success.

Don't pick these modes, and refuse them and writesame_zero in sysfs,
unless a 32-bit LBA can address the whole disk. A larger disk that only
supports LBPWS10 now gets discard disabled, and write zeroes without
UNMAP.

The block count is only 16 bits as well, so cap the write zeroes limit
at 0xffff blocks in writesame_10_unmap mode, and refuse that mode in
sysfs if max_write_same_blocks is larger. max_write_same_blocks_store()
now changes max_ws_blocks under the limits lock, so that this check sees
the value the limit was set from.

Fixes: c98a0eb0e90d ("[SCSI] sd: Logical Block Provisioning update")
Fixes: e4b878371b85 ("sd: implement unmapping Write Zeroes")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 43 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 13e399631fa8..c43062feee2c 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -146,6 +146,22 @@ static void sd_large_pool_destroy(void)
 	mutex_unlock(&sd_mutex_lock);
 }
 
+/* WRITE SAME(10) only has a 32-bit LBA field. */
+static bool sd_can_use_ws10(struct scsi_disk *sdkp)
+{
+	sector_t max_blocks = (sector_t)U32_MAX + 1;
+
+	if (sdkp->capacity > max_blocks)
+		return false;
+
+	/*
+	 * sdkp->capacity is zero while a removable disk has no medium, but
+	 * the gendisk keeps its old capacity until the next revalidate.
+	 */
+	return get_capacity(sdkp->disk) <=
+	       logical_to_sectors(sdkp->device, max_blocks);
+}
+
 static void sd_config_wzeroes_unmap(struct scsi_disk *sdkp,
 				    struct queue_limits *lim)
 {
@@ -602,6 +618,11 @@ provisioning_mode_store(struct device *dev, struct device_attribute *attr,
 		return -EINVAL;
 
 	lim = queue_limits_start_update(sdkp->disk->queue);
+	if ((mode == SD_LBP_WS10 || mode == SD_LBP_ZERO) &&
+	    !sd_can_use_ws10(sdkp)) {
+		queue_limits_cancel_update(sdkp->disk->queue);
+		return -EINVAL;
+	}
 	sd_config_discard(sdkp, &lim, mode);
 	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
 	if (err)
@@ -643,6 +664,13 @@ zeroing_mode_store(struct device *dev, struct device_attribute *attr,
 		return -EINVAL;
 
 	lim = queue_limits_start_update(sdkp->disk->queue);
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
@@ -708,14 +736,13 @@ max_write_same_blocks_store(struct device *dev, struct device_attribute *attr,
 	if (err)
 		return err;
 
+	lim = queue_limits_start_update(sdkp->disk->queue);
 	if (max == 0)
 		sdp->no_write_same = 1;
 	else if (max <= SD_MAX_WS16_BLOCKS) {
 		sdp->no_write_same = 0;
 		sdkp->max_ws_blocks = max;
 	}
-
-	lim = queue_limits_start_update(sdkp->disk->queue);
 	sd_config_write_same(sdkp, &lim);
 	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
 	if (err)
@@ -1230,13 +1257,21 @@ static void sd_config_write_same(struct scsi_disk *sdkp,
 
 	if (sdkp->lbprz && sdkp->lbpws)
 		sdkp->zeroing_mode = SD_ZERO_WS16_UNMAP;
-	else if (sdkp->lbprz && sdkp->lbpws10)
+	else if (sdkp->lbprz && sdkp->lbpws10 && sd_can_use_ws10(sdkp))
 		sdkp->zeroing_mode = SD_ZERO_WS10_UNMAP;
 	else if (sdkp->max_ws_blocks)
 		sdkp->zeroing_mode = SD_ZERO_WS;
 	else
 		sdkp->zeroing_mode = SD_ZERO_WRITE;
 
+	/*
+	 * WRITE SAME(10) only has a 16-bit count field. Split larger
+	 * requests so that they fit in it and can still unmap.
+	 */
+	if (sdkp->zeroing_mode == SD_ZERO_WS10_UNMAP)
+		sdkp->max_ws_blocks = min(sdkp->max_ws_blocks,
+					  (u32)SD_MAX_WS10_BLOCKS);
+
 	if (sdkp->max_ws_blocks &&
 	    sdkp->physical_block_size > logical_block_size) {
 		/*
@@ -3426,7 +3461,7 @@ static unsigned int sd_discard_mode(struct scsi_disk *sdkp)
 		return SD_LBP_UNMAP;
 	if (sdkp->lbpws)
 		return SD_LBP_WS16;
-	if (sdkp->lbpws10)
+	if (sdkp->lbpws10 && sd_can_use_ws10(sdkp))
 		return SD_LBP_WS10;
 	return SD_LBP_DISABLE;
 }
-- 
2.56.1

