Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003895;
	b=I9/D3oqnqUNoQ8arhvL2XHkXnGWVw7EwNpsi9Ss0J8wtVMV0QpVU2RtyX3lnuI2tdJSv
	 CdZSd1LDr3jGXnNy4cbtPlHU4Mmdddvm3+RXY/1cqsUwQaXa9g3Wl1LG7RatDQHe/7x9/
	 tXCnISaqr1ly2S4vCpaqSDgov14shGF3sQqEldm7ELZml0OqX66Hn9PiKY+zOPNt2lzWM
	 r6aoMDsAT3t16cKJ5Q5SmDWSIUTGcYvYuCSivbV1TbOpY+hdgP50UJrLfy4T8pXj66Lbw
	 3hnB8W3z4MdAkQm4JGiCNUjNK2OGhz/9IWytnkPVMgJJXS7Ewl9s2LaKDIgvjlgsNVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k4PODutta/WlRBg4JGVRqkqlfPDq41ytPrGN5kIu+Pc=;
	b=q2DSI/Yl31yXwgpG9tJO5Xh6YZ9R7N3K1Lsxs+FTc6AlBp6nVPZSDwJ8Y0j9/2V+Uh4o
	 SnYJtxW5ImT2p9KjSgByz9IIilu1jvsX+XGZ7w/SqBd50PNsN5+gMCdfZ3NoUT2Rflr66
	 0sdyaWTWgQvt7aiNXcmPRmEowX2HKyaB55hfkqGT1aORefybyILnh/tH+UaM0Efh+D54a
	 9hQOH5EGawzHuMjZXPFLFJ0pNxZLUpue7dNDf0y9Tv0Ykx6ESRbcyJ/maaYVpcDvO3MO4
	 8MQK+IWrARpWWBEaBnx/XKFEBGuiLCAPeoDnEeGAVH2Iar9kBylakMZjYcb5vTQ2jzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGB22iYP;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA285606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA285606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGB22iYP
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e3ec810d05so150967b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797003894; x=1797608694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4PODutta/WlRBg4JGVRqkqlfPDq41ytPrGN5kIu+Pc=;
        b=VGB22iYPqWNA7zB09cX4WgbuIGFEHWfxpVTNvo00oa+skueKTh9HZ7x8GGssDulMsG
         +UBNMsOI0CiNE2UxJuYkqZErGEDvIICM6/BJV8kle7hJtCoH4s7zp8GWPUCaWOCvxVVG
         brMmAPicBnXUxVq5UOKm5C/2tdXzs3pEBa2Z3DL38N8adBl0Wd/5hb6i1P3Z6mf1a/Po
         MaMp2GWT7RZvkk6Et5z+IXp+I5l7IhZow9IFQuZfFgfWkNGtTOnDdOfQsHeVx7G1jIps
         8Nil1e5x7u9jDC8UMaiBkQWZ/v8UdkAHjIHOfxZJUzYYljuQVBhm5Jnrjg6T4m2Grwpu
         zHdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003894; x=1797608694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4PODutta/WlRBg4JGVRqkqlfPDq41ytPrGN5kIu+Pc=;
        b=2guKrvQjNuO15nVJpslkG9IBnY+yC7FRLKtHFDsrDxpN0xl7GwmcG2nJXqmf2CcPzH
         HzkbwFhD2K9KfK332m7Q6RogPlPc7Px1wjptueN+E5xRaorMykBHZwTu3XnRwUNptGDO
         wUFOiqJshG2HZ0UQCQ1q7l2i1fY8A6sHjFaFBDtq7zFOthpeEruv3dPf+R0HSS5jKoKf
         +e1lyG4g78HJTb1y5XyYXXJEpobg08hIa0/XSr6tl060hOvGwMbmvCjGDUPUGimdQgwn
         WLrrYQDSyETaxM1WRM/3rkbW8nYQzpnnliXAqs9Gj+RaEgzWMB71xaH/hSI8jU2lNZ8c
         j2YQ==
X-Forwarded-Encrypted: i=1; AL+hErE57PQ2AzMlRM8L96cT7st3yrGBhK3MRguxZkXlR3bWgm7tAULMmsjV98gFp/tIhO9UxJcA0bOIABocD+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHbQxf+2WM/vF/4JFtZktb3t6sqkMJ+1E0DsvULrnNrgZUznmN
	9yEiT818xBu46av7ZTdJlPx1Pl9DVmuJn3uZNOP+WqIJSBILp443XxSF6uSWwY8Kt/M=
X-Gm-Gg: AZFdTZe4Ncvo4+rMmg70Hq9WkXE/bW+jQPa4sRHtGftAAAHwUa34GpBQnIZTPBGrJj0
	oizYFaqGiOwDD1YqmQ7UhiOw+3+qvzLL3fKN/7pu2Wgy5W3n2EQyS5BDmheKrm1zDkvViGXrEk1
	yNPLrvV9nLn5QMQ1xzKm8tHQ/HOq89ts2Xwm7+RfKnQi7RN+cixSfEXHTRYMTgehAotQkd01vyC
	XEZ8ymbuhFzbgwG7SDAWzzdPvlyBI2gpXlW+a3Iyq/pVisBXq6IF0c71yn4H+3ds+7UpQiK1/o1
	9nuZCFiFzw//PbGim7F8jSnqSC17zxlES6SNs7MCuCJFsX4wtrtt2p2ijp1BFuEbIaRjIy4sZJy
	3dAq6zQdy4DGGuuhWPPyFT5tm3dkkhLrq7YA8w4YOz4wg6tW97ikr32tA0bgDxAIasf1F1gHJEO
	gBXSxB+8mrdz2sFtuacWm6VjZG6CfeiLygtjK+fSv8Vdf2697eHXqEz9kSqFXATUGODEsm2nI2z
	L06atVnj5EyYEGSM5SD3fRf/JLO47JyBnvc1DnxyDOcrqJaDpPedn0fNxKlblzYoVnVpWVBWJmV
	HB2rLpVNL991tXRk9Fp1qudQ6g==
X-Received: by 2002:a17:90b:46:b0:3b4:f23:43f6 with SMTP id 98e67ed59e1d1-3b8ba8a0c8emr3816124a91.4.1797003894144;
        Fri, 11 Dec 2026 07:44:54 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm4305930a91.0.2026.12.11.07.44.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:44:53 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>,
	Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] accel/habanalabs: Fix pointer wraparound in CQ and TS offset validation
Date: Fri, 11 Dec 2026 23:44:49 +0800
Message-ID: <20261211154449.3721432-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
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

validate_and_get_ts_record(), _hl_interrupt_ts_reg_ioctl(), and
_hl_interrupt_wait_ioctl() add user-supplied 64-bit offsets (ts_offset
and cq_offset) directly to kernel pointers before comparing against the
end of the buffer. A large u64 offset wraps around the 64-bit address
space and bypasses the bounds check, allowing out-of-bounds kernel memory
reads and writes via DRM_IOCTL_HL_WAIT_CS. In addition,
set_record_cq_info() silently truncates the u64 cq_offset to u32.

Fix this by comparing the u64 offsets directly against the maximum
element counts before any pointer arithmetic, widening
set_record_cq_info() to take u64 cq_offset, and logging the maximum
element count instead of the raw kernel end pointer ts_cb_last.

Fixes: 9158bf69e74f ("habanalabs: Timestamps buffers registration")
Fixes: d64a29af120e ("habanalabs: add validity check for cq counter offset")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 .../habanalabs/common/command_submission.c    | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/drivers/accel/habanalabs/common/command_submission.c b/drivers/accel/habanalabs/common/command_submission.c
index ba4257bda..a6cbb3adc 100644
--- a/drivers/accel/habanalabs/common/command_submission.c
+++ b/drivers/accel/habanalabs/common/command_submission.c
@@ -3212,7 +3212,7 @@ static int hl_cs_wait_ioctl(struct hl_fpriv *hpriv, void *data)
 }
 
 static inline void set_record_cq_info(struct hl_user_pending_interrupt *record,
-					struct hl_cb *cq_cb, u32 cq_offset, u32 target_value)
+					struct hl_cb *cq_cb, u64 cq_offset, u32 target_value)
 {
 	record->ts_reg_info.cq_cb = cq_cb;
 	record->cq_kernel_addr = (u64 *) cq_cb->kernel_address + cq_offset;
@@ -3223,20 +3223,19 @@ static int validate_and_get_ts_record(struct device *dev,
 					struct hl_ts_buff *ts_buff, u64 ts_offset,
 					struct hl_user_pending_interrupt **req_event_record)
 {
-	struct hl_user_pending_interrupt *ts_cb_last;
-
-	*req_event_record = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
-						ts_offset;
-	ts_cb_last = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
-			(ts_buff->kernel_buff_size / sizeof(struct hl_user_pending_interrupt));
+	u64 max_ts_offset = ts_buff->kernel_buff_size /
+				sizeof(struct hl_user_pending_interrupt);
 
 	/* Validate ts_offset not exceeding last max */
-	if (*req_event_record >= ts_cb_last) {
-		dev_err(dev, "Ts offset(%llu) exceeds max CB offset(0x%llx)\n",
-				ts_offset, (u64)(uintptr_t)ts_cb_last);
+	if (ts_offset >= max_ts_offset) {
+		dev_err(dev, "Ts offset(%llu) exceeds max CB offset(%llu)\n",
+			ts_offset, max_ts_offset);
 		return -EINVAL;
 	}
 
+	*req_event_record = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
+						ts_offset;
+
 	return 0;
 }
 
@@ -3331,8 +3330,7 @@ static int _hl_interrupt_ts_reg_ioctl(struct hl_device *hdev, struct hl_ctx *ctx
 	}
 
 	/* Validate the cq offset */
-	if (((u64 *) data->cq_cb->kernel_address + data->cq_offset) >=
-			((u64 *) data->cq_cb->kernel_address + (data->cq_cb->size / sizeof(u64)))) {
+	if (data->cq_offset >= data->cq_cb->size / sizeof(u64)) {
 		rc = -EINVAL;
 		goto put_cq_cb;
 	}
@@ -3404,8 +3402,7 @@ static int _hl_interrupt_wait_ioctl(struct hl_device *hdev, struct hl_ctx *ctx,
 	}
 
 	/* Validate the cq offset */
-	if (((u64 *) data->cq_cb->kernel_address + data->cq_offset) >=
-			((u64 *) data->cq_cb->kernel_address + (data->cq_cb->size / sizeof(u64)))) {
+	if (data->cq_offset >= data->cq_cb->size / sizeof(u64)) {
 		rc = -EINVAL;
 		goto put_cq_cb;
 	}
-- 
2.56.1

