Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983188;
	b=D/+SkBMMcuE5G76Wdp9NbyX3tFtJU6LgsakisV+8AT4H8DqpfM157GMyIi9fJWJHT1ML
	 XlGuwdpQX82YErCORXgbXxg8BmzV4JudRHp4v7nsWsoVj0DyUfXd99kGCjC7O9bziNkPV
	 E2hkGl+zs9ELdCUVswA0Y0FsL6ovuEBy7Bt745H0WtkpjzybuXPL862mLOttsw0ZGnZe6
	 w6JB8D2LiK5BKB6eAGMxGVFLgYstrQuRMhAm0tuf6I4EXcyHX8TQwWAmiFqcS0zyLZKt3
	 WF1guUFwtHcCaeX86B3NHblFa8QAEpBaWbOrA5Q+lK3DOlad4vbWf11tdJNm/tsCK2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z2sIcg2sIuAJ41Kbzhb+loDWRF9XsamQBrgD0HJxt5k=;
	b=ZNdFWsqt19sPtOsiUuZXWzyS8Zw/mfrRnm34dZHQl5onaDGeCD2WWhYnRt+350/iLfU5
	 6Jf3L9RoaKcTL0LYtyfp0tcXDkjw6BoJXxxicRavJSLLi0IFXDTSoTGnDhgbHa3sH6Ewk
	 PX16CtiQHTdG/G4AtZJIDGOJ9n9TORewxhq7olOylA1k7zgf6XyXOL3mcPUahyQGbUZTh
	 P3VVwR1uDR0P/9hDbYhvROIyPFuXmcNFWzyS2qotRcMrq8TzMOUOmYl0A8Hit5Y3sfmqO
	 F0xEhje/5AEKa+XouKIldFqwIFNkCvfpRrBichP0O0gV4tTt53F7Lr7K9HaeA6t/Vdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZ4p59jb;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F812606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F812606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZ4p59jb
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b7839816d1so2368558c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983187; x=1798587987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z2sIcg2sIuAJ41Kbzhb+loDWRF9XsamQBrgD0HJxt5k=;
        b=OZ4p59jb3oVJFKkZvIAq0T7XtLB7j5039lT+VdGv6sOGKHyf+MFSb2G22J+fmtw2ws
         9iUFMA6uBkWWEJNjZqmN2cwJ4PfjYx8wKwNpRujPz3mEb3IEJuhLVG/q7ZWSYqrn9O3D
         7cFhRMt9rbhTdWGgohj9xQfWrg1pAE9DtfIyeyMbUD/7fxen+CZJkwqkcPBLBXZSE/pD
         XB2xqkSakc7CCu6nntp3+c7+H3bufRyRiTeeFKVzOTCjmQ6GRJUpUCDOcHIos2yjGYQp
         25hBFGmz5Ye81nHrEGo5L609mWY/FeFC8sj/0pSFEjWXsPDODCItJD8h6lAoi83TvGRe
         wpZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983187; x=1798587987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2sIcg2sIuAJ41Kbzhb+loDWRF9XsamQBrgD0HJxt5k=;
        b=b7cefhG6EMa/sUPsrCZdFs1R5h1t+Pxrbhvt+BLo2a82FOQT4bBjBACBtR6Vr1i16M
         MhM2WQNu3XwfnQA2FZI4paMRAOLJAJRs4FFNO37Km9Sg8s2ihj+25VS8KchEN21HGz0P
         qEvVYrTMix1KIVvKzjgUMkNSLlIwxSI+cl6F/bZgg1LDUAiVCJbsIIqqGjVzARYZEpZQ
         BbGTZImUz/iBCrc6Tb7883FrdOLcdkg5W9gGYrP1Uhav4EW/C/99+tYRTYO+VIT8yIx4
         sYzfP35HRKzdiWiTaFBT7CLPjIbA2lb+O3Rme33HTjb1EDvLme0t+EkDZG/BQAgtJ12t
         zitQ==
X-Forwarded-Encrypted: i=1; AL+hErEU9MfQkr4iFhsXdJ9K8uhTR4EqICud5QSBi02OnAqvW5w5EIRe61wc1xmzeDwllaxopAAc1y46xKsDwOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBJ2FXJg3F3Q/YXn0/dt5110cQnONnGvUbrCDZFMttB5zMmmSv
	gmJ5kxEmoq889EGv78zBBlW+U/3SgnmrcGebWmqPpj8/znYgblT+si+Y8P8I5EpMpbp5Jw==
X-Gm-Gg: AZFdTZcxRPfumJLt8VaNNoi90oj04MTwvd0/jLIXGicG/K102NgjZibvrJUeWyZYMY3
	xFrRaChw71ofBClH0/YtLtG4ilmg84mceGGxl15u0oWoU84maTsVnl4fafsLKy9gYW9YCgRBlJM
	URDDHxHmmwDlMeeNDA6K4kMSyF9M9YVfwETWKnZQioKdNxbfSY1+aV9Lqu1IA8+Netb1NTSuKlH
	7EvMVsqtuMthgd1bcH46f84UOv56FJ5k8vfO+JY/XhpXz/pv9bFDV5FOcMf9Ni1RhnMU5klYMW3
	fIRf3D4/Xu9WF2sw69nn3nitPCuNIVPyXV3K5/ckVAIex35/f5mD+jKr++yYLWF36kn4/hfONSz
	ymlStIVTmJI2bThnx0sAks8/ai0BUnhnjrThu9nosp2FRVxVKbkaKEo8EFdfDrr6+BQX0kV7W+M
	OSBQ6aGbW3F6hDHdQmx8C9THjldpKk7E5e+9SDTzUs2/oY1ehk2fo8gjLwnhzaSt5JcFm0YzYtF
	dwCA4q/iIn98erT8T4b+XaHS8aOaBCUVgXdnlB0sQvKRdc+Ha9CYCq74CsBeBKsRWXhglFpY+kl
	n3FJMi0Ci5P0W2/R88t9yb+5nT5oAshyRFhwXvQDzvCOR/NIJAIjrpj1r3jDWQaIOK4SDW5QWJA
	SPM7oecC8DfVtUeIGTQ==
X-Received: by 2002:a05:7023:e46:10b0:1b6:b42:34eb with SMTP id a92af1059eb24-1c9b8c29d6emr3585884c88.20.1797983187244;
        Tue, 22 Dec 2026 15:46:27 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm35118127c88.12.2026.12.22.15.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:26 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Tue, 22 Dec 2026 20:44:22 -0300
Message-ID: <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com>
In-Reply-To: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WRITE SAME without NDOB transfers one logical block from the initiator,
and target_cmd_size_check() only rejects a wrong transfer length when the
fabric driver reports DMA_TO_DEVICE. A WRITE SAME sent with no data-out
buffer (DMA_NONE) or with a data-in one (DMA_FROM_DEVICE) is accepted.
With UNMAP=1, sbc_execute_write_same_unmap() then discards the range
without looking at the data; with UNMAP=0, the backend replicates the
zero-filled buffer that core allocated for the data-in transfer.

Such a command also passes a Write Exclusive reservation as a read: the
non-holder check lets DMA_FROM_DEVICE commands through for registered and
unregistered non-holders. Reproduced on an iSCSI fileio LUN with
emulate_tpws=1, initiator A holding a Write Exclusive reservation over a
range it has written: from initiator B, registered or not, WRITE SAME(16)
and WRITE SAME(10) with UNMAP=1 and a 512-byte data-in buffer, and
WRITE SAME(16) with UNMAP=0 likewise, complete with GOOD and A reads the
range back as zeros.

Reject a WRITE SAME whose data direction is not DMA_TO_DEVICE with
INVALID FIELD IN COMMAND INFORMATION UNIT, the sense that
commit 5024fac61bb1 ("scsi: target: core: Reject emulated data-in commands with a data-out buffer")
uses for the opposite mismatch. A WRITE SAME without UNMAP and without a
data buffer is already refused by the iblock and fileio backends, with
INVALID FIELD IN CDB.

sbc_execute_unmap() likewise parses its parameter list from whatever
buffer the command carries. A data-in buffer normally reaches it zeroed,
because core clears the first scatterlist entry of non-data commands,
and an UNMAP sent that way over tcm_loop unmapped nothing. That
clearing covers only the first entry, though, and pages that a fabric
passes through (vhost-scsi) can be rewritten by their owner after it, so
require DMA_TO_DEVICE there too when the parameter list is not empty.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_sbc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32..5f386233e0 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -319,6 +319,18 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 		return TCM_INVALID_CDB_FIELD;
 	}
 
+	/*
+	 * Without NDOB the initiator sends one logical block of data-out.
+	 * Reject a WRITE SAME that has no data-out buffer or presents it as
+	 * data-in: the UNMAP path below never looks at the data, so it would
+	 * discard blocks for a command that was not sent as a write, and the
+	 * write path would replicate a buffer that the initiator never filled.
+	 */
+	if (cmd->data_direction != DMA_TO_DEVICE) {
+		pr_warn("WRITE SAME without a data-out buffer\n");
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+	}
+
 	/*
 	 * Special case for WRITE_SAME w/ UNMAP=1 that ends up getting
 	 * translated into block discard requests within backend code.
@@ -1160,6 +1172,10 @@ sbc_execute_unmap(struct se_cmd *cmd)
 		return 0;
 	}
 
+	/* The parameter list must come from the initiator. */
+	if (cmd->data_direction != DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	if (cmd->data_length < 8) {
 		pr_warn("UNMAP parameter list length %u too small\n",
 			cmd->data_length);
-- 
2.55.0

