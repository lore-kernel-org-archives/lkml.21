Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235729;
	b=oDwlSF6UMofQJyY+/dc37sSXKvfFzbU162Y6CEGZiyxkush3LJolKf6ZOay1XjTqixYE
	 ZtvgoVkARsPzgnbRyl0ZD+gYg8ABHYEIaHWgjwmRvD68gVVDuCmq6bNGS248HTYOrenQG
	 HmT1l10LSb0L898WlRizE4FLcN74jQbpmq8PNgpxzfu6djzKSsfKf7C6aTPWmcbCPxGWp
	 gtI/DNaEUPvHyUv1CKKb26Bq+bx6AWajV5ihkDxOwnvpKs2DzKZvOifkTRtTbrT+aCbZ+
	 3uu/xrS5N11MgVD827ICMMiDxcOJkjNkHeBMs0Fgl8w6yFt5PsnSTI1JSbhq4FaygIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235729;
	h=DMARC-Filter:DKIM-Signature:Content-Type:Subject:X-Mailer:
	 Content-Transfer-Encoding:X-Original-From:To:Cc:Mime-Version:From:
	 X-Lms-Return-Path:Date:Message-Id;
	bh=fL+aknpHMXGiAUWLSXGBBmHUKXW46MXBdlJwug1owAI=;
	b=fITpifHhgygI9MqtW5TdZiiBsugNTpu/CfPkd7DbrGA6ckHDjELxjfseoWjbKhCkRKsY
	 TQ/ArHYrQiHa/M67ZvxdgAV9U2JTE2zkRg1LgBwxtyZRfxERlmRKfGIA/RahIrCxZQIgV
	 oxvrz3SOWOu9U76y259tfKFBQf4vLd/5CcBO0wb/LoFvWLAMEe92xVvI77bw7iNr8NOPk
	 ZmftXgZXaY8SFahX5ajvhcTL2neKwI7SbCNpe13jcSsA24HoAW+5BdyO4uTt/Zd7ZMt/T
	 KqNwUVuJCAaTIA70zfrTBjcOWd2HHfi4ihwc3yca+6IHzF3f9djr2brdbPRxzpPZitg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=iJHYrk7i;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E7C606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E7C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=iJHYrk7i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797235724; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=fL+aknpHMXGiAUWLSXGBBmHUKXW46MXBdlJwug1owAI=;
 b=iJHYrk7i7I65G9yGqW8x0rr8RadJ3U2HlVbzYgleH35+s+lrsInLxdyn/ebaROJtgHMuWQ
 3/9Oa4mwLAqQEgC9vDWp+pPVIuUutSYY8JS5Qa0WpTGkU7FmeVO3Q789QEN0PV1hddnzZB
 OA83eym8MnEswACK694FsWpODqQZvQ9W5a2jD9UcEL/nNGRW9iMC/UGtucuY4Yz1X3K0PH
 EGEgdvchSH+dKO00NlJASMlcBGL8grIRc01fPwLuxJSSND2MvutOaDJ5VZmbUmA5ij/Ria
 XVirhtcWr47x93BOKe2dK0dQFtnrSBp3aue0LM/c8nMwGAnj2YEpv5+ROoTmgg==
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH] scsi: sd: validate mode data before MODE SELECT
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: 7bit
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
To: <linux-scsi@vger.kernel.org>
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
X-Lms-Return-Path: <lba+26b1fa40a+1cbc8c+vger.kernel.org+jiacheng.98@bytedance.com>
Date: Mon, 14 Dec 2026 16:08:07 +0800
Message-Id: <20261214080807.1646-1-jiacheng.98@bytedance.com>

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
