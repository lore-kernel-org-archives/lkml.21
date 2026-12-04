Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393863;
	b=VO+S1GLVkyy4ivB0pQfaUKVu7fmrNpOgTxMCR3UL4ZOcxbmuJFSVVJ0rrDp8tR712vpY
	 DHMLyadm051LMTdO7YtyDz67LJPfijGmBiJi0H7w5xxsCI/sQg/9xuMYJnq2hFhV4cIdh
	 hBvaC5xq8eYuaFdHtLvVb9l9rZgB0SY1QtGvmzqoEfsEv6VziMxHjUCgrwve2/vFblESv
	 eOOi9IlC8zhETDriad+FeTeAsusTkfRaRLE8ehBEmVcFL0bPIbyZ1CKvm7QM0Pe1BTUYa
	 cK48Sfuu7X+9chE9oDHnYpK7ioSy4CxjKSrbc9MeFmynHMBdJNDKd5zX29UkNzkqe0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393863;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oEVmShVfejqKaELXLNCq0bP6nxjCamvgOJL8Xotaxv4=;
	b=XzT8Ne5YP+p7SYuESp4unzAYMBPmoPVWen+9Cri2/9133g2ZpOcJTuxRjF/ZLeLQSMiA
	 loi6vsi5Gi1ARA/tE+VL15l00aCJH+l2WvTRnmJcno5r60HM0rMh9kc1CmSjgOEHSpTUp
	 EOPT9s+fVNBMAyKEIUJoQqgAFl5bXTzzX7Viho22YqK5THo4AcoieAYtuvr/vpsv65v9u
	 8Nh+Y56op9kwrM+ImfII3pLiXU5amN6w9qxij1bcQcRUh4S54RrQkWRJBxEt17fW6Qrq4
	 b0D8TpqqctWOCeyLLezBsQ8RBGbCKZRjY0mjc7Ht7Pjig4l9hp7PS+z5++Ex/kqvl/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TUGb80K3;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="TbNe2/zt";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DB9606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DB9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TUGb80K3;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TbNe2/zt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796393863;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=oEVmShVfejqKaELXLNCq0bP6nxjCamvgOJL8Xotaxv4=;
	b=TUGb80K3ctSox45EgsbNuPTos9NMGEmBYE7W+2RXVoBT4AqfHQRVcvHVDsS1WSGUgFb1J8
	erY/Whu4USyLmd7l9Uiz0IZw/PNFJDzsgyuaBXxx23yIP8Wu9sCpUSZ00STIQHvlO9A0sz
	zZMXAZ3lRDWD+LaoqEZNeO70uuAulhk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-126-ZX7HhIyHOQ6xTF_cmbfWVQ-1; Fri, 4 Dec 2026 14:17:38 +0000
X-MC-Unique: ZX7HhIyHOQ6xTF_cmbfWVQ-1
X-Mimecast-MFC-AGG-ID: ZX7HhIyHOQ6xTF_cmbfWVQ_1796393857
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so6506875e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796393857; x=1796998657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEVmShVfejqKaELXLNCq0bP6nxjCamvgOJL8Xotaxv4=;
        b=TbNe2/ztFbPQpVURj+SL6K6p/H69GGEw5vFD3I2dd5A1VT19apM7Be3LU0IYGOcCg7
         vle7h5DtY39Dn8igtdRgoo78qcEeqoUWM+voeJJJGVMKLgv4/vEijjZ5wdbsyLWLZomS
         55VQv7P50xq8ol5FL6gG1Bwl2JBhxW6YjWFI8LRs2n3l8ckp8wJ5824ysTFJwVimnNsk
         pDEatKEr1n4dGPqYLRGr63lTYFt9wElPbJKj5+VM+2cJgxDkCPwA/VknrFJDMaHlIGSr
         8kM+Nk0MkNmebZbTsczSTH3TBJV8R2Ggo45XIzQOk7EP3M2ShLkXM5eXeox4ZtuFUdeQ
         wCfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393857; x=1796998657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEVmShVfejqKaELXLNCq0bP6nxjCamvgOJL8Xotaxv4=;
        b=wn/a7MSpIOo2fxgDDs773nNQ8nDkHLzSfQIm46TbOttgS7X3qIGVdcyD6ago3c7f1q
         qUwcufqqVQwTIE5qSt9ReljETNmhqTH9HLuaJFTHoIgryxRqO434vCtAjv38DY0jswyq
         V+osz7O4U3YwPKvqtHyAAQJW5edKfAdDDHzm3/wFyA5McmASiokg+tAOIochdrPMxC0v
         9fiX+kiVtKY8yz0y/hjOuFnWfjttno8vQOdleNd2c+Tcw8YGqk42t8un07BZBS4sgkOC
         LzAfq924/rCubooUpeEI+hwt1vmtQ5xXN3SUdY59NUdxtJI/m6UQgEHxiKgSUWW2iYTZ
         ZGSg==
X-Forwarded-Encrypted: i=1; AL+hErExV2lkk3BDXGK2fK4zMtmf1IX1q3knCfCuqG7ekpUxeGNuRSlUIeqhDgJ38JP6qlUAVGPZ7KuTLoo6kCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z91jQGgzEmXillAac+LQccCqWOHD1bGjN0976X+u1M1/2ABz81f
	JCwL5Q5ywahJaieiUCKqbz1GsxMidGVcCMAQ1sScHrMM+qCAyzqJlmHfNnWQ2u4+5Pqy4rNcFOH
	GJYVdKNcLUF2hlY0/Y1QI3mJaaOutgoOFhF1r1i4q7VrvSDhA8iMp4CQ+4wNYapoGAw==
X-Gm-Gg: AZFdTZdzfwFTLvRexg6PSfC37b3CGjq9o9nVeGsgTrWOFiRVeh+4vwKkj9sHWQ8XbVF
	3nAFPCN+SD9w3lkpaJMPZiFXPvH1+0Ntgb2PPnGlUilc+85i5qEWOwv8+ay/muUqHkkcxbBvMHI
	Q4KXE8k6W4woTHfR4pCSzeaSNNtWx42ekT/eGl/7yftvaeXznVYk27+Xn3hkEBwrXb+nA+hIMjo
	9Dv/ce9DOlRsTmAFUP99B1efAn3HNkCsCHaojOqaYUDJZqqr4CD4kF+d6wKynascTsZajCzVuTk
	X1aZmY3VQvlemd/g7rw3CslHeMGUxT+nmsuAADBYSlqgHUbm2uwNtfpIupbHgvO9p/KzobAMMvL
	MvMigd5dd9n4Uq5NzxfR8PPwzE3v5VTepsfJP3vRLjJGC4kBVOG7FnX6ExMxgEZaw
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr48778905e9.2.1796393857229;
        Fri, 04 Dec 2026 06:17:37 -0800 (PST)
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr48778285e9.2.1796393856802;
        Fri, 04 Dec 2026 06:17:36 -0800 (PST)
Received: from trufa.redhat.corp (mx0.herbolt.com. [5.59.97.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm170680465e9.9.2026.12.04.06.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:17:36 -0800 (PST)
From: Lukas Herbolt <lherbolt@redhat.com>
To: martin.petersen@oracle.com
Cc: target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	michael.christie@oracle.com
Subject: [PATCH] scsi: target: Keep Block Limits VPD page 64 bytes without atomic writes
Date: Fri,  4 Dec 2026 15:17:31 +0100
Message-ID: <20261204141731.1482104-1-lherbolt@redhat.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 710ad826e300 ("scsi: target: Report atomic values in INQUIRY")
changed the Block Limits VPD page (0xb0) length reported by LIO from
0x3c (64 bytes including the 4-byte header) to 40 (44 bytes total) when
thin provisioning is enabled and the backend does not support atomic
writes, which is always the case for fileio.

The SCSI disk driver only reads the thin provisioning fields of the
Block Limits VPD page when the page is at least 64 bytes long (see
sd_read_block_limits() in drivers/scsi/sd.c; this requirement dates
back to the original "buffer[3] == 0x3c" check added in 2011).  With a
44-byte page the MAXIMUM UNMAP LBA COUNT, MAXIMUM UNMAP BLOCK
DESCRIPTOR COUNT, OPTIMAL UNMAP GRANULARITY and MAXIMUM WRITE SAME
LENGTH fields are ignored by the initiator and sdkp->max_ws_blocks and
sdkp->max_unmap_blocks remain zero.

As a result, for LIO fileio LUNs (and iblock LUNs whose backing device
does not support atomic writes) the SCSI disk driver falls back to
SD_MAX_WS16_BLOCKS and advertises a discard limit of 4 GiB - 512 bytes
instead of the max_write_same_len-based limit of the target, so WRITE
SAME based discards larger than max_write_same_len fail with
TCM_INVALID_CDB_FIELD:

  WRITE_SAME sectors: 4097 exceeds max_write_same_len: 4096

Discards are also silently disabled for LUNs that only advertise
emulate_tpu, because sd_discard_mode() requires max_unmap_blocks to be
non-zero to select UNMAP mode.

Restore the pre-710ad826e300 behavior and keep declaring a 60-byte
(64 bytes total) page when thin provisioning is enabled, with the
atomic write fields left zero-filled.  The buffer is allocated with
kzalloc() in spc_emulate_inquiry(), so no explicit zeroing is needed.

Fixes: 710ad826e300 ("scsi: target: Report atomic values in INQUIRY")
Signed-off-by: Lukas Herbolt <lherbolt@redhat.com>
---
 drivers/target/target_core_spc.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index f20bc6ea019b..87ae50eed7bc 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -597,7 +597,15 @@ spc_emulate_evpd_b0(struct se_cmd *cmd, unsigned char *buf)
 	 */
 	put_unaligned_be64(dev->dev_attrib.max_write_same_len, &buf[36]);
 
-	put_unaligned_be16(40, &buf[2]);
+	/*
+	 * The thin provisioning fields end at byte 43, but the SCSI disk
+	 * driver only reads them if the page is at least 64 bytes long
+	 * (see sd_read_block_limits()). Keep declaring the full page
+	 * length including the (zeroed) atomic write fields when atomic
+	 * writes are not supported, as was done before atomic write
+	 * support was added.
+	 */
+	put_unaligned_be16(60, &buf[2]);
 
 try_atomic:
 	/*
-- 
2.56.0

