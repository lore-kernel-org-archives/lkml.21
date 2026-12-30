Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646136;
	b=G6sL5nr8xn89mpyqpVRRNKUiqyKzUhe2UXqVjVNtwrfpH0y293IqtRJiAqiwVFo4BDhC
	 k+lciGieHh/AJyJhoir2LlhYe7agd99NaLF8CSpjNUZ6W8F1oft3WOgQ8mXDoHyievgU6
	 07wmxiBtLX5ss814hl1X/SNzyPjZ+h4ucnCYOuYEJwuwFbwVOwGTgL1EIf6DMU7vLbK/9
	 vw1DFgMSmNvGQeUhmy4SBifsULBsuBDbJ5VMpiynW6lVA5KUiuIWYbarAjcEAnGgJlhGL
	 HCPlEudvWPDu2rx/Wf1KfYemBmt9VSqVPRV39JopZbiDNSs2VgpsFN3zZNrazT3yy1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jWvHMhQ6aaRPHgXyrXQj7GbGtWMu/TiCFK/53bkKSKk=;
	b=BJlRn+Fr7yrLAUWvvOB26RHXq9rL4RoV6CB8NcqBYvnPG7kzcd05iRV7l1zjbU27q6z7
	 igzNF/QoaI49L37ugF9FBJtzuJEY59mCc8HdGTbySwRq7DbdC7fyYcu0Opy6iih4EQsY0
	 +mbymC53JkWmsK0W1hyTlEWQzM4IRbc6/J309z4kG95eV6kvkeyIqZcmEfG1RWZGfnBK0
	 DJNEV8jR4sbPh0xQv4MT3FxywMn5NM4DT4iAV7DuZb8zXMNpqh2MtFSnj+ny0PZsoDinu
	 S+vd08u8j5fRf804Y8DHPyKPlV4P8gTTOAU9zn13CyzllMwyxLIZ3AtSe/UnjX5D+qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EcG1mglW;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9B6606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EcG1mglW
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7325b734cso8197635ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646135; x=1799250935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jWvHMhQ6aaRPHgXyrXQj7GbGtWMu/TiCFK/53bkKSKk=;
        b=EcG1mglW8bX3ZMYUf3LxhQlzctIt7Fyqz5naiFVsMkh9IWviBKJxXxqs6vt+KJRQk7
         Ku0pxnLTeIdQQN8YwmeA8gJQer82uJHJGuJRz8aYaPybi4m1TLt0A5zjRLPHBRk4qRyr
         TvKgsOtTXjT46iiIhEchhghB7mxWI3JkE8BvfyXaDMijlpkIlaPjea1jwAnNJC5TNLhl
         GqbtWFkWbrPiudoJXXsqn5PoXrsUJnsmywIDYGeXBokdla39CpEVTMJYqZfcalsGjH78
         Onu9bkPfFILXcYjXmRuMEDhNLiP+mycWUVm2Fdh8a1xiRq59iyu5E26S3p9o8y3/GfET
         3nDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646135; x=1799250935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jWvHMhQ6aaRPHgXyrXQj7GbGtWMu/TiCFK/53bkKSKk=;
        b=1ZAzYtIiC6/JbuMzowQlOTphJUU3YMAZG//JTiDYNuIGeuuT+lsqF29xmvSfGp5/CN
         VjNvU+IK86JBfgSnsbx+Qhq941gNFESd8CuMjfGR3uxNkjTASjeE9tbBN60Cw06nZ8wd
         DS/LSkLNgGcQLyv+NVBG2Uiu1OzMRR8SprV4QtjsJRRNRhRpXVBrdcM+ffnZgFhyq2y4
         A4s6ZLfxmSc1U2RaQrheuHlrafEEGulJwE2FABy6bUPU4kYwI9IVONTvBTy8uQPU6QA5
         wdKrGoVJVR8y4qG9wSLReLmL2/zgU7dchb+CJpQxvAATxZmMA306F2i0b0gDgM0LS3Y7
         g8DQ==
X-Forwarded-Encrypted: i=1; AL+hErGYO3Gu5VmWCfZhKlbbdH77KOPPw2TIXtuzRr5bxYTonBvrkLNHtbPcFYDNIxmjX4j33qz2j/l50sgjl3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH97blRKepL4BeJ5RXOIl+28AVPSIpl8lB49NCCQ8JYLG2P64BS
	pgSsKcX+IwSTR5zmkznvPMq94PQIMtGCoQsbIUoWHnKAed2hcJnbJw/c
X-Gm-Gg: AZFdTZfF7giKGA3uBD3zvn/9ZbiTw19VItxePI9s7+JIEuoPq7AQUEcQvt/yypc8ShJ
	Z19cE2/olnnRSVfOwBxhjyEO9Iyq2xHovk9dFUQvOjuxz6ZVdZqK2l2j8ipKD2yEBupLTV+oztC
	4EGOE1RvDcyUZj29/Kl1iIIIVEVBjWe+3JtNdtyzSF4nPXtkjgecoYPYQ224tbtDw49bh1qvisL
	JrgPLgh8HREDkFnwGnhu7nuM+tSLMnLOJXi8tBm/WqtB70de4sNKCbe44JzM7D+gX9exoVVuy0z
	PstX6gjRaY+mU0Kte6bCIU15MuEN11NTP+dgYUKCRd6ZDLPilNCHZ1Ju9bb80G8i3Sb5hCyeGca
	5rZUiS5gvEqbGyoLzL896z/rE5IIk3c8aMWjxc7DLJeXNH10TSQEOXNVt13vhpPnaioFsFr3nyZ
	H9kHm+Rov/w5CauA4vvycsEIEOFUcbtN1kgNu0fPxn+zc+9/R8r7abCggVZK8G2hs7n4fi1vAIY
	irNzCTRWxFmmDuTSn3RNK9ItmnZwZQ87A/T+0Owuoc3/ycVJX7494r2jjfBMrNRQ6ef1PmHywVl
	BBxk5CAiKMjXj8f+tG0q5lDhxriXEHmdvZwEfyRw6ygySqo=
X-Received: by 2002:a17:903:32cc:b0:2f7:2bb0:95e7 with SMTP id d9443c01a7336-2f771b01ebamr365133735ad.0.1798646134947;
        Wed, 30 Dec 2026 07:55:34 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f84fadcdeesm42862665ad.71.2026.12.30.07.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:55:34 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>,
	Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] accel/habanalabs: Fix pointer wraparound in CQ and TS offset validation
Date: Wed, 30 Dec 2026 23:55:30 +0800
Message-ID: <20261230155530.2082714-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.98.0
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
set_record_cq_info() to take u64 cq_offset, and logging the record
count instead of the raw kernel end pointer ts_cb_last.

Fixes: 9158bf69e74f ("habanalabs: Timestamps buffers registration")
Fixes: d64a29af120e ("habanalabs: add validity check for cq counter offset")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Changes in v2:
- Rename max_ts_offset to num_ts_records (Konstantin Sinyuk).
- Reword the dev_err() message to report the out-of-range TS index and
  record count, and drop the redundant comment above the check
  (Konstantin Sinyuk).
- Link to v1: https://lore.kernel.org/dri-devel/20261211154449.3721432-1-wirsbf@gmail.com/

 .../habanalabs/common/command_submission.c    | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/drivers/accel/habanalabs/common/command_submission.c b/drivers/accel/habanalabs/common/command_submission.c
index ba4257bda..bff4d728b 100644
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
@@ -3223,20 +3223,18 @@ static int validate_and_get_ts_record(struct device *dev,
 					struct hl_ts_buff *ts_buff, u64 ts_offset,
 					struct hl_user_pending_interrupt **req_event_record)
 {
-	struct hl_user_pending_interrupt *ts_cb_last;
+	u64 num_ts_records = ts_buff->kernel_buff_size /
+				sizeof(struct hl_user_pending_interrupt);
 
-	*req_event_record = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
-						ts_offset;
-	ts_cb_last = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
-			(ts_buff->kernel_buff_size / sizeof(struct hl_user_pending_interrupt));
-
-	/* Validate ts_offset not exceeding last max */
-	if (*req_event_record >= ts_cb_last) {
-		dev_err(dev, "Ts offset(%llu) exceeds max CB offset(0x%llx)\n",
-				ts_offset, (u64)(uintptr_t)ts_cb_last);
+	if (ts_offset >= num_ts_records) {
+		dev_err(dev, "TS index %llu out of range for %llu records\n",
+			ts_offset, num_ts_records);
 		return -EINVAL;
 	}
 
+	*req_event_record = (struct hl_user_pending_interrupt *)ts_buff->kernel_buff_address +
+						ts_offset;
+
 	return 0;
 }
 
@@ -3331,8 +3329,7 @@ static int _hl_interrupt_ts_reg_ioctl(struct hl_device *hdev, struct hl_ctx *ctx
 	}
 
 	/* Validate the cq offset */
-	if (((u64 *) data->cq_cb->kernel_address + data->cq_offset) >=
-			((u64 *) data->cq_cb->kernel_address + (data->cq_cb->size / sizeof(u64)))) {
+	if (data->cq_offset >= data->cq_cb->size / sizeof(u64)) {
 		rc = -EINVAL;
 		goto put_cq_cb;
 	}
@@ -3404,8 +3401,7 @@ static int _hl_interrupt_wait_ioctl(struct hl_device *hdev, struct hl_ctx *ctx,
 	}
 
 	/* Validate the cq offset */
-	if (((u64 *) data->cq_cb->kernel_address + data->cq_offset) >=
-			((u64 *) data->cq_cb->kernel_address + (data->cq_cb->size / sizeof(u64)))) {
+	if (data->cq_offset >= data->cq_cb->size / sizeof(u64)) {
 		rc = -EINVAL;
 		goto put_cq_cb;
 	}
-- 
2.98.0

