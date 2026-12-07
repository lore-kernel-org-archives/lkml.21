Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610091;
	b=PjTRMHdGY56DK9Lz+b3hm4S64RGbmjqdMTJ8CEcyHIqcKwGugAMBlCCtSD85qN87oMbh
	 rh3vG30hmBRQKCn86/J64Yv/IIv7eoTnt6CwvuARWDtj+fX9hbKJHhthbbXGolOQxe5Q3
	 VgZFiiW40miB3Ct3lH9LklptdcqPZIjVbeTR3Pz5lIn82IjGocih9n3EUBKhYaw6rYlSu
	 mqT3BlWwLuCX07uiiVzltboOk9bOYNTHBPmSeSzvQv1m4HOszhK0J9/zvHstIjrvsDN8v
	 w2Xi5Wov9XlQ/e8Ki4jeRTulWuYTVn4/rabNspY2eAWjp7y7JHXJS9aqPPwkXybYMTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=2k9QbXNcAg0Eq587KUde/T3FUw1/R9m9HoOvFmwkKP8=;
	b=scVZtIhR3WAHbg1PaESMaPzPisTIGlLPoJvUoo0hHlTxoiY070STde0FKo2c+eLO8b61
	 4H2iaErTOPpW/VCKAKI5KRcvVLMfkOuHPvkOWrQsLIDQaM0UvQKq9T7LxMYxLZfZrKgFL
	 Ki9KWE5MhqRGZp7tN9BzFAAcfdAqT4ao/WcZ53a1F/MlKxobwF8XruSKxVnNBysgD3q+m
	 9D2y0S+tuMrwIkWE5uJW3pfcP4HXxap3AiFrwfCTom+ulq6CuuY6U9PAZEJGAM+EkirxG
	 Z8UR4kC6GHs3YDEWCXFot4CMGnaJeBPP3G0+WkmZeKcpkm5WPNu3cEG4zqgydLGIFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KnrouWpN;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C675606A680
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C675606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KnrouWpN
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b60548d721so21353927b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610090; x=1797214890; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2k9QbXNcAg0Eq587KUde/T3FUw1/R9m9HoOvFmwkKP8=;
        b=KnrouWpN8s8wbL11KrUADGPa2EjRLaIAKlk/72N4OMyuTCOnYN/7DJnQvUwia1mUix
         lOlvtYsluEcAVpTYIvSkl5O6juMCUTrOQwoZl7HZmTqo+PnRR0swF4reV8mxQPwEN30Z
         TsQb/E/01Snr5oVAeNhtISGJAK7bYaEx0QzQc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610090; x=1797214890;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2k9QbXNcAg0Eq587KUde/T3FUw1/R9m9HoOvFmwkKP8=;
        b=nVcA8U99wd7XX2zeG3g227ZebjYQDY9DshB4s/Z/K9+qszRRbauFynckxElvrffXp+
         2bdOkaskS/ElBbagnl+soLeXhXK2ZxgA8prU3lfC4UGP92IwB8L1MEZmipmSX1JHDxxS
         rqn2bp4+l90Uhrp95d8Nu9s9BuSjOJQ/tMq40wwYBcPcfADgYnIWZBa8QLppci9PA9qk
         pNavwfqdz87y6Pn/BBv/kz1rKCZtKfvwfsHUJT86WRBXbPg9EUAbMY0zuI88LS0xyl+m
         iSoYm+Rv+pFZPvHodkTP9ycxXwLon73CgaHW7Sip+c5i0Z0kRP7/w8t/nbKC4XlSkQVe
         kE0Q==
X-Forwarded-Encrypted: i=1; AL+hErHbAm8GRf9uab/bAIa3DzyaF0wBPFG530ywaRAEfaY/J2qQGVwSV/NZeZfPSpenYh8zq60aoa4C8XN9Svo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdQPqrbtlVq3LPVmw5yzBOwt3hTahAwCNMbUf+PbR40Ha2qV0T
	5St5/Ws3jUvFhwhpmnl6iQoiKVCDUPU7g4o242ggEShB3SuXwHDHU/deM+WF1qwmFvY=
X-Gm-Gg: AZFdTZcRKSFwrUgUOtE/e/mtx3X3ff5YlWiAQj5dONe/m0qCPwx4B7mAizeXkY2+Tnp
	wmFgKPQmcSjOyS0e01JYoWClNe8Y4l+MoOABckQhjL/GUV6UhIS0AWtx4zeYfjDR7EenU7EgDrD
	bSCa9ZrExB+xoRd7Ey1uKzOvmdWpT0sXqk5iEJ9vtjnxuLQeSvnK8s8WZwYqrsfFZaz3TLIaiI0
	F9K20OgdHQp4BBt2r7nyfMlLb7l+ahKNRRv48k+gwoeT6xJjPkYd/wvm2C0U1A21pHT7fSwrxAJ
	GkTb4vd89r1kPHj4Cjl2pHngzDAl6mxzfT2EQGj7SCX0sFZsrs7gBK12LurYrPj006KDZidIDk9
	Odlsryh3uNNu4nvD9B/BqtcKvDnGyLIjZhvjRWTo1G8Y9YiCPOE3XXxNnyRUzuc5Q5GPwEnCfut
	IVsTsleAjZ7xankFBBryaEuQ1985tlh+HU/5UjPLWmlpe7P5d3MopYd//iFUvVqk3uUtwo5MzCo
	nCCDBJGxNbrNqzoj7MF5BNqnVDfslWlt+iquhaVyTgxQB6hLW4wAScVvGS1uhEOogRSrzdvLj4S
	YX0UxBjoj6Ih6Gljh5YgSDWWKqw3fW4FwDUNfxBmykOow4p/rIoqMBCotLJ3IyYB6fWtQ8k1dG8
	msR/lKC0eJvr+BBnRsZkwOGeHAQSSd6BDKX5tyIx/bRNURM3XNJqfbrHYOOInInK1PD1Rj7iJEX
	yu0WH86GUe8SWOf+sp0P7sZbj1y1Ekn8+skNxcIp09vBUHep/bmnxPm1WbtjSJde58iYNxnXtgP
	95HBuxvy0/Xr0LuREHtt48=
X-Received: by 2002:a05:690c:692:b0:8b4:cb03:c8bd with SMTP id 00721157ae682-8b660df123fmr35023817b3.68.1796610090226;
        Sun, 06 Dec 2026 18:21:30 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d59e7esm39964527b3.19.2026.12.06.18.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:28 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:25 -0800
Message-ID: <bf0b160bf12518df4fe4d4f931341155e317259f.1796609223.git.chris@chrisdown.name>
In-Reply-To: <cover.1796609223.git.chris@chrisdown.name>
References: <cover.1796609223.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] scsi: sd: Fix stale max_hw_wzeroes_unmap_sectors after
 a mode change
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

sd_config_write_same() sets max_hw_wzeroes_unmap_sectors for the unmap
zeroing modes, but nothing clears it when the mode changes to one that
doesn't unmap, and zeroing_mode_store() doesn't update it at all. The
queue then keeps reporting unmapping write zeroes that won't happen.

blk_validate_limits() also requires max_hw_wzeroes_unmap_sectors to be
either zero or equal to max_write_zeroes_sectors, so a stale value makes
it reject any update that changes the write zeroes limit. This can
already happen from sysfs. On a disk in one of the unmap modes, writing
"write" to zeroing_mode and then 0 to max_write_same_blocks makes that
store fail with -EINVAL, and so does the limits update in each
revalidate after it. The next patch makes the zeroing mode depend on the
capacity, so a resize can hit this too.

Clear the limit when the mode doesn't unmap, and set it from the new
mode in zeroing_mode_store().

Fixes: 6dffe079fe36 ("scsi: sd: set max_hw_wzeroes_unmap_sectors if device supports SD_ZERO_*_UNMAP")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index dc45df819c42..13e399631fa8 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -146,6 +146,17 @@ static void sd_large_pool_destroy(void)
 	mutex_unlock(&sd_mutex_lock);
 }
 
+static void sd_config_wzeroes_unmap(struct scsi_disk *sdkp,
+				    struct queue_limits *lim)
+{
+	if (sdkp->zeroing_mode == SD_ZERO_WS16_UNMAP ||
+	    sdkp->zeroing_mode == SD_ZERO_WS10_UNMAP)
+		lim->max_hw_wzeroes_unmap_sectors =
+				lim->max_write_zeroes_sectors;
+	else
+		lim->max_hw_wzeroes_unmap_sectors = 0;
+}
+
 static void sd_disable_discard(struct scsi_disk *sdkp)
 {
 	sdkp->provisioning_mode = SD_LBP_DISABLE;
@@ -621,7 +632,8 @@ zeroing_mode_store(struct device *dev, struct device_attribute *attr,
 		   const char *buf, size_t count)
 {
 	struct scsi_disk *sdkp = to_scsi_disk(dev);
-	int mode;
+	struct queue_limits lim;
+	int mode, err;
 
 	if (!capable(CAP_SYS_ADMIN))
 		return -EACCES;
@@ -630,8 +642,12 @@ zeroing_mode_store(struct device *dev, struct device_attribute *attr,
 	if (mode < 0)
 		return -EINVAL;
 
+	lim = queue_limits_start_update(sdkp->disk->queue);
 	sdkp->zeroing_mode = mode;
-
+	sd_config_wzeroes_unmap(sdkp, &lim);
+	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
+	if (err)
+		return err;
 	return count;
 }
 static DEVICE_ATTR_RW(zeroing_mode);
@@ -1245,10 +1261,7 @@ out:
 	lim->max_write_zeroes_sectors =
 		sdkp->max_ws_blocks * (logical_block_size >> SECTOR_SHIFT);
 
-	if (sdkp->zeroing_mode == SD_ZERO_WS16_UNMAP ||
-	    sdkp->zeroing_mode == SD_ZERO_WS10_UNMAP)
-		lim->max_hw_wzeroes_unmap_sectors =
-				lim->max_write_zeroes_sectors;
+	sd_config_wzeroes_unmap(sdkp, lim);
 }
 
 static blk_status_t sd_setup_flush_cmnd(struct scsi_cmnd *cmd)
-- 
2.56.1

