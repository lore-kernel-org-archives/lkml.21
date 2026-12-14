Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236553;
	b=Be9LmKvA6LAO4jLJ01uVi269MCcOKLwavMQendOHO602K0KeuURb5orRfBydHlXyLz9Z
	 nnEYL1HEUB4JdjTK3bIWOLnvDUOxIeQHb8jf/KJ4h2X2X0S9jN499Bwq3eGXIiDqFBXqz
	 VCWZf1V1Dvq5TZ6rcILA4/IKAjhgKyNEG66L4pWXVHWGG3Y27In7K4NuqmLGJTZLh1IVV
	 81cGb9A4rf59z48YEX75mK9A2Yh7e/D6WhxC1I1gOK4RnmLkJHx9HpfOFKLSlXb2P1qeg
	 2GeHaWJgvQzaOofNvGBv75kHX3WV78TTQNVF2G1wCieW5qbpdtL+GbPM3QYQgpfz0cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236553;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:Cc:From:X-Mailer:
	 X-Lms-Return-Path:Subject:Message-Id:Mime-Version:X-Original-From:
	 Content-Type:To:Date:Content-Transfer-Encoding:References;
	bh=HvWbg/lmjfmrUfctEgktzTz2tjrVe5rqjmcJNcUzNIg=;
	b=dvc5hyfaETiACNm7QyI5Opn25l0H3H8ZCLM2TzZgvZVI9qczYp67HNEHPyCIlOMJ8VAQ
	 Ldm9pU1j5XuCNxj2y+2b+lfOoJkHxxYVvPK/vW3H28xBwATcICtB1YqzQeqrpQzvgxTNk
	 DQVzocaUlIBlHvzfyQ0h8jjsQpgA1BGR29eHjods8JGBDpM35gZW1OO6dTQ8J0MdlC3tV
	 zO78aIixjpLbVRicRKqiqjkcN5b1pclHUubC1TBalnDgEK4jeFq8v4kVNKRW0arqSPCtB
	 nSnvNdLp7oJdilATDqpf/blr0b62RDsg2gI8DXBTrB4uhYINBHIpjuWKO9kkbZ7ckug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DcAfdHrm;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F97606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DcAfdHrm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797236547; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=HvWbg/lmjfmrUfctEgktzTz2tjrVe5rqjmcJNcUzNIg=;
 b=DcAfdHrmqujGmeUDqDodCykVWK1qmzKYhhvRcd4uIShRbCFiTXf4CioT3bWr7iShDWmL5U
 BJQ37d6mUxMoEYvTRAL4dyndHIY4Wteo7XJMzPpmwXpHN8a9Ro2rKjT3VlE2Q9TlMMWNHi
 F0a1CCbtEKRUCcNsV7NXjtEAjHW7PHetUdw1bdomxXefgmvyPcFqvXTomSK8czL71e/m9Q
 OtH9tNQ/t1zbDgrNTEeac5E//upg+kyPVZFz3x0/pVJGkzbulpoAEH9OgoMzjfBO9l8yto
 NQDwgLEqQE1pkbpLPSQK94yDaUu03d3+LsptMgt1U/TzU0nAlE9/6HY4i6qpkQ==
In-Reply-To: <20261214080807.1646-1-jiacheng.98@bytedance.com>
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, <linux-kernel@vger.kernel.org>
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b1fa741+09c08b+vger.kernel.org+jiacheng.98@bytedance.com>
Subject: [PATCH v1] scsi: sd: validate mode data before MODE SELECT
Message-Id: <20261214082207.71688-1-jiacheng.98@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: <linux-scsi@vger.kernel.org>
Date: Mon, 14 Dec 2026 16:22:07 +0800
Content-Transfer-Encoding: 7bit
References: <20261214080807.1646-1-jiacheng.98@bytedance.com>

cache_type_store() uses a 64-byte stack buffer for MODE SENSE data. It
limits the MODE SELECT payload length to the buffer size, but calculates
the payload pointer independently from the mode header and block
descriptor lengths.

A malformed MODE SENSE(6) response with a length of 68 bytes, a
four-byte header, and no block descriptor makes the current code pass
64 bytes from buffer + 4 to scsi_mode_select(). This reads four bytes
past the end of the stack buffer.

Bound the reported mode-data length by the size of the local buffer, and
validate the header and block descriptor lengths against the remaining
space before calculating the payload pointer. Reject responses that do
not contain the cache mode-page fields instead of reading beyond the
buffer.

Fixes: 6bdaa1f17dd3 ("[SCSI] allow displaying and setting of cache type via sysfs")
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>

---
 drivers/scsi/sd.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index dc45df819c426a01615eeaf8ee23a3c6094bbf7c..9291e794f8ad170dfd1774b546b56ae0b763f4d1 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -227,6 +227,7 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	char *buffer_data;
 	struct scsi_mode_data data;
 	struct scsi_sense_hdr sshdr;
+	size_t avail, offset;
 	static const char temp[] = "temporary ";
 	int len, ret;
 
@@ -268,10 +269,22 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	if (scsi_mode_sense(sdp, 0x08, 8, 0, buffer, sizeof(buffer), SD_TIMEOUT,
 			    sdkp->max_retries, &data, NULL))
 		return -EINVAL;
-	len = min_t(size_t, sizeof(buffer), data.length - data.header_length -
-		  data.block_descriptor_length);
-	buffer_data = buffer + data.header_length +
-		data.block_descriptor_length;
+	avail = min_t(size_t, data.length, sizeof(buffer));
+	if (data.header_length > avail)
+		return -EINVAL;
+
+	offset = data.header_length;
+	avail -= data.header_length;
+	if (data.block_descriptor_length > avail)
+		return -EINVAL;
+
+	offset += data.block_descriptor_length;
+	avail -= data.block_descriptor_length;
+	if (avail < 3)
+		return -EINVAL;
+
+	buffer_data = buffer + offset;
+	len = avail;
 	buffer_data[2] &= ~0x05;
 	buffer_data[2] |= wce << 2 | rcd;
 	sp = buffer_data[0] & 0x80 ? 1 : 0;

-- 
2.47.0
