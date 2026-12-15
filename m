Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317322;
	b=20ytaZUYDMEGi7pkCBvCBKVQRSXPizQ+6MpmaYoOh5skSs0ed07Buh5AF54wcU3yETxS
	 QSp8VNjR/Bte0LvdP54EOkfxCrDKhGzzaZ1+vxqqptq83PT1LkXNoq59a+wOOVmG7x0s6
	 +lqFYNqyngfywnrhb1M6ABKuYcQxNkEM5Jf+jorGhglhJUR08XTazIex3SA8XLTvMVU0E
	 2Rcjdtng0AFwgzsaQezbQ7FmwKMMX+QibXjF4/Q3FCDNm8jJqORrTe0eS37YzLMtZyDZS
	 JY9C1AO23paq0bAd0VCsUCYn+hSDl4KKDVYSI70h6wlRfjXnXsxLh9lRSuRZCO8om4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317322;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:
	 X-Original-From:To:Cc:Message-Id:X-Mailer:Content-Type:
	 X-Lms-Return-Path:From:Subject:Mime-Version:Date;
	bh=69zOrA+OlFr4nLbxAxlFuOYpjWLtcrDsdfgxji0jM3I=;
	b=hfc9SJo4peVq6bGD16jnbESIrPX0MvJCwAAjhrq0jX9pp6ptAVhM6dsnB40yvHlYmc93
	 Me6ImM4ZVwHHmeprqiLHRdb/Poq3/nlx8WlasRkB3L65AWr87ybcu7Zr+cslHSnYf3lwM
	 WKiVIHq4J5X1hqrsHcvXssbB3iJBWPsMoqaYA/M1PWQQNVd1kWhQ1cKY7Q98wRC3oOkm1
	 BtzZi5zw3w2rumJXeY1zwI2gzWIWB+x/+cqvI0Efzp5K9U+yi8Fz21I1nnebvnUVSOm6c
	 6AKjJ2DQ+4VODJhpDuery4KJGBi9Yvzf5E8a+10HfBIS7AtrFSOiXWkWyTB6LMFK1IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=E9uY4gZU;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8D7606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=E9uY4gZU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797317315; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=69zOrA+OlFr4nLbxAxlFuOYpjWLtcrDsdfgxji0jM3I=;
 b=E9uY4gZUF5B0O+kyF0dDFCC6gD3lb2DiwT5+0l81pjk2Rb2PoT2I5fiJux/7pFpjc/w2kp
 l0PYFVeFMfu46sXQEzqYyeqPFBF8JOYks70/mwizmMGsvFBbl/DXhOHfPr/JfALE4P8ATF
 Y5Tr04SUpc2lem78E5nrckxMlqON+zgTGmgjpw2k1Gn3MNWy3NY6bbFROhZDCZRdBuc2Iv
 vt3iFmENodjaE9cVOpL6Bvhy5rVixLpq6dCRg0hvgQveq375m2MNFdsg5ITBrtFvxm9Zx6
 Ytn+yQCzr9v2A0X6WaP0PYXc1xSiNuemNqCjR1aARDP2FhZI+d329sEdosCRNw==
Content-Transfer-Encoding: 7bit
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
To: <linux-scsi@vger.kernel.org>
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, 
	"Bart Van Assche" <bvanassche@acm.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
Message-Id: <20261215064818.62214-1-jiacheng.98@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b20e2c1+5d9ab5+vger.kernel.org+jiacheng.98@bytedance.com>
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
Subject: [PATCH v3] scsi: sd: Fix out-of-bounds accesses in cache_type_store()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Date: Tue, 15 Dec 2026 14:48:18 +0800

cache_type_store() caps the MODE SELECT payload length at 64 bytes but
does not account for its offset into the stack buffer. A MODE SENSE(6)
response reporting 68 bytes, a four-byte header and no block descriptors
therefore passes 64 bytes from buffer + 4 to scsi_mode_select(), reading
four bytes beyond the buffer.

If data.length is smaller than the combined header and block descriptor
lengths, the unsigned subtraction wraps and len becomes sizeof(buffer).
The payload pointer can also lie beyond the buffer, causing
out-of-bounds writes to buffer_data[0] and buffer_data[2] and an
out-of-bounds read in scsi_mode_select().

Validate the combined offset and require at least three payload bytes.
Reject lengths exceeding the buffer instead of sending a truncated mode
parameter list.

Clear block_descriptor_length and longlba before MODE SELECT: the
payload excludes block descriptors, so the outgoing header must reflect
this even if the device ignores DBD.

Fixes: 6bdaa1f17dd3 ("[SCSI] allow displaying and setting of cache type via sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>
---
Thanks to Bart Van Assche for the review.

Changes in v3:
- Reject mode data larger than the buffer instead of truncating it.
- Simplify the offset and payload length checks.
- Describe unsigned underflow and the resulting out-of-bounds accesses.
- Clear block_descriptor_length and longlba to match the payload.
- Add Cc: stable@vger.kernel.org.

 drivers/scsi/sd.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index a1b21ea14e54919ba9f8718d67c48e71618b1af9..9000d445b840fa95bdb473f76df16077eae06a71 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -227,6 +227,7 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	char *buffer_data;
 	struct scsi_mode_data data;
 	struct scsi_sense_hdr sshdr;
+	size_t offset;
 	static const char temp[] = "temporary ";
 	int len, ret;
 
@@ -268,10 +269,13 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	if (scsi_mode_sense(sdp, 0x08, 8, 0, buffer, sizeof(buffer), SD_TIMEOUT,
 			    sdkp->max_retries, &data, NULL))
 		return -EINVAL;
-	len = min_t(size_t, sizeof(buffer), data.length - data.header_length -
-		  data.block_descriptor_length);
-	buffer_data = buffer + data.header_length +
-		data.block_descriptor_length;
+	offset = data.header_length + data.block_descriptor_length;
+	if (data.length > sizeof(buffer) || offset > data.length ||
+	    data.length - offset < 3)
+		return -EINVAL;
+
+	buffer_data = buffer + offset;
+	len = data.length - offset;
 	buffer_data[2] &= ~0x05;
 	buffer_data[2] |= wce << 2 | rcd;
 	sp = buffer_data[0] & 0x80 ? 1 : 0;
@@ -282,6 +286,9 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	 * received mode parameter buffer before doing MODE SELECT.
 	 */
 	data.device_specific = 0;
+	/* The payload contains only mode pages, not block descriptors. */
+	data.block_descriptor_length = 0;
+	data.longlba = 0;
 
 	ret = scsi_mode_select(sdp, 1, sp, buffer_data, len, SD_TIMEOUT,
 			       sdkp->max_retries, &data, &sshdr);

base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
2.39.5
