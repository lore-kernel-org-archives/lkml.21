Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980330;
	b=Br8aQhWFQNEsvBJD268I+IOBe2TcEGZanI9qnABqcjDmJcL/sYDPm5qXSt7/nXMi9BZN
	 hGVNT35QZVDOQLmx5XWgt+8BlD7iB7vhSo50TCITPlPs5XPsTQnSHSf62S3t14KPVltYp
	 PG8//hZbqfk0Q7V0L9AiFqB4dirJwos+YGvQNHghi6CztIm1bF3yeBPmLjiNqSGJ3B251
	 HZnB8OB8pM1YiMvJ1va8XKwqmxA43bAVkhRUWHYB+RlojmFv4zTVaNW+zi2qD169MZc7A
	 ETNoRbjsx0Uo9rUQ7oNeJeO38SVsTRUw2r/6bM+8Bhy6e4HeKxB3eIzkl0DcfTBEh2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=AdWpTK+3rhiNCzB6LHL9oW5j2wP4I+gZnut/GSskcXU=;
	b=ZX8Dg1FXnaNtTM8EGkdKIjnJFMa0lDXxf7QsqRYTY0QwPy6lQEEI9Za0a/kW4jSxsCHD
	 nImPeRod9NTNBw9Jx8mCUs/ZhFlFmgQV47ogA+Dnf+jCg7wLI6x1cjBm0h0HY+8MAlmOV
	 K6ofpLxvvKJPwCUknIssCUu/Xb0KspabQF2GEzRvxvZuhMfE/2A7Lx7iMq6keAiF4CvsT
	 76x2yg2peDnpjw9tNXPNOwgqdsparCGvPAr9k4RpANmrDWyIDC4YGqlJ5BVxIv9DpVS+I
	 o92F0sUlOKKgSghrrnAXfz3IaRbHMee7IhADqlILgfWuC9a9JWCa+WBrGdHzK786F2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aK5m3G+Q;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCEC606A680
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CCEC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aK5m3G+Q
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-679aeeddc6bso9289956d50.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980328; x=1796585128; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AdWpTK+3rhiNCzB6LHL9oW5j2wP4I+gZnut/GSskcXU=;
        b=aK5m3G+QRBgRoHlTI0ALzG0m5+ac8GEnjjl3jZUmLOJ4NtcMe3rd/SeHnmD1eGNJDJ
         4HQae02XSLjdAEY6Y1J5DXQfNZwxhUopl55U/SVois6hcKHv1vUu/wRU0/meU71I09Qo
         BMOHs5KBCZZhEyej1Z8cxpwnctxjA8G2U71Mo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980328; x=1796585128;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AdWpTK+3rhiNCzB6LHL9oW5j2wP4I+gZnut/GSskcXU=;
        b=NcTBGQi/EA9lIFXxG7AC2g2XjNa6MqyoAfrxcYuSVxQSWtWWI/TaE/rPN815TggQbe
         fRXtsj/DYanyW5D462opw6/RDWOadZddhWFtx3XBbADBHRP48lbF1jiG8eesQP/ETbpx
         F2fANJdlecGnciTfqldkQeahmRBwcGmpuVBfIdncHV6EFxreQ+8t+xHMTBZMMD9Adk8C
         r+uVImMpHPgtfz7zj5XRsXnetUrn1X9DOQY9+DOb5FEdN/+wYx0a+dyWJ8qdTt1xID1s
         Us++kOAJiLUz87ROW7udzeS1MRd9ytovLaNrKp2ODgTYajPw7jnVbaNdXiWKM3EaxmKy
         mTng==
X-Forwarded-Encrypted: i=1; AL+hErHCuiYWQjw+1Q+2BtqwyUeqhvp52SsGECAsh+t2VvmiX+NfvFIA9uehHr5VTi97WJmPOChyWwPjXJiZDk4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LrFwHpSEEOT4F6kQjM4Q8+W8Bo0d1cBNyDL3FWG9Lrg7ZH+3C
	dQKo2os/gikOYhUKST6k2onI8yoJhMrWs0DarWj64fpL2UK8syqHU6Vqdc+Dff9DDDBIlJSx8fr
	0tWPxZQh7KGV86IWsYw==
X-Gm-Gg: AZFdTZfp0OkwzB1GmDkImcuMpt7wrsLL6LSOjXWwRZodHizc8tVZklQhPSf6j7vM2Qx
	YniKPXf9t+JRsxmx+pQxlut4G6xzy1MjPvmTjuc6AluGB2x0AxIXSZ/QMgMVbW6/kV2UzEba/MB
	FnF6Mb7Uir0+1H+XzRAQChAss/oMeFOSk6BpehdSnCy96Lvj04W6Vx8SOaswP92j8Izk6vgH5Y7
	L2sHL5LJn520g60Je0W0rph6Jmo+YHxkeWEBee2xq3qmrFQaZ8CtHGCimjlqGXdMriUZxX4pVhW
	pYFZPIK3BrgQPL90F6U0VEVhYLwF4I3qVeQ+pDpvt2OT3DxKFfdN4cHbL2fQu5wFe1PyyU67jiz
	Zt0Ug0GOKHE3va70+Ur+a0+R/XdQBZEQOzkdC/jXlehf7HvZctCRtTeHouK9SFFAWu/pgwHuHfa
	6W7x2BbIc7vkROandrYMNHPNkaZytj6W0E3kqGfTT30aH5EBRQAN6b34lRIfpD4s2mQojYXGfEN
	95wzQ/Agp186v4rxEFD7c6sA8q7No90BrmjQQ9/yW9JH3953lOcWrR5Ncf7iXIjo97cFp+v8/XV
	H9oJxrN4NFFIToONvXwXmeH8MesMEeSSM9KdpwGfjhNiNMqZBW6CGF6w0pYFiIXk3BI5Ep7/CR1
	/KN41GhXVBxak7nAQ1LokSpmd4faaSwFwFKi/5RAz2tfIuDf1LmMwoCFcmk6k8lQ63nnIwcreEo
	bbc/2f1xFBc7vxYOfYbgb1lOq20WialPYs1lmy3RYCyHPMjgcLX39JCYb3hmomf1rhgMzQ4fFQJ
	m45ak6+ynPg24+G+jR4QbTw
X-Received: by 2002:a05:690e:47c9:10b0:67d:bd3b:3b54 with SMTP id 956f58d0204a3-67df4475a8emr6999188d50.47.1795980328639;
        Sun, 29 Nov 2026 11:25:28 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df338e8fesm14151775d50.16.2026.11.29.11.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:28 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:26 -0800
Message-ID: <c4b1dd375268c744b4d72ca40c1150b145669c01.1795967558.git.chris@chrisdown.name>
In-Reply-To: <cover.1795967558.git.chris@chrisdown.name>
References: <cover.1795967558.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/5] scsi: sd: Fix data corruption in WRITE SAME(10)
 discards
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

We already cap the discard length in writesame_10 and writesame_zero
mode, but we still truncate the starting LBA to 32 bits. A discard at
or above block 2^32 can corrupt live data near the start of the disk
and still report success.

The reason is that both modes send WRITE SAME(10), which only has a
32-bit LBA. Given this, let's only select writesame_10 when a 32-bit
LBA can address the whole disk, and not accept either of them in
provisioning_mode for a bigger disk. This means that a bigger disk that
only reports LBPWS10 ends up with discard disabled.

Fixes: c98a0eb0e90d ("[SCSI] sd: Logical Block Provisioning update")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 26f40db3fd75..09cb64ca6db4 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -616,6 +616,12 @@ provisioning_mode_store(struct device *dev, struct device_attribute *attr,
 		return -EINVAL;
 
 	lim = queue_limits_start_update(sdkp->disk->queue);
+	/* A revalidate can change the capacity, so check it under the lock. */
+	if ((mode == SD_LBP_WS10 || mode == SD_LBP_ZERO) &&
+	    !sd_can_use_ws10(sdkp)) {
+		queue_limits_cancel_update(sdkp->disk->queue);
+		return -EINVAL;
+	}
 	sd_config_discard(sdkp, &lim, mode);
 	err = queue_limits_commit_update_frozen(sdkp->disk->queue, &lim);
 	if (err)
@@ -3453,7 +3459,7 @@ static unsigned int sd_discard_mode(struct scsi_disk *sdkp)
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

