Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079317;
	b=sBu0Rh4eQ4Fg4L66Ji6hLTF4i2D0WOzqbAUzhsLdsnIR2Hz3MA8P1SZedtGXg/ETk1i6
	 +IY4peoi4uO0VOL/nK+LIltDGolBN0tEdYOTM7H0Gt9wuWPk6fyeuZjn6Orvhqb6DBE06
	 aIXzwMoRA6147NVA7TbrWf4zAzn8sWYv8WKOMWSo0TIZKS/GmmBmhaAZV+q899CunuaQv
	 10l/ASUY7cGxTNZQrnCWD/2a7sB3DOG9lmYgV1TdjmbyYL62W5pdMDun1aA/PFIu+rfLb
	 ploOt+sAUv1LLA41GCXMIAdmB8BCzMn+r23eyuJ2HhSDbpT9HFfu+r+YSOjPiaUBskQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
	b=0vqN2MMg5BAti+FMT39tytT3ngZucemZO1H1ogcshEBEdCstMxgCydJ7nRcEPajb913v
	 a2RfALp8cpNUMot7u0Fctg2KsV/52SsVC+JQ+jYs5gin8E5mxtAOJJxAEvWopDehbAziC
	 bSepYHKxrzzVFWwtnjjXElkq48/jKI26ZwgT3XVlurJhONHpxIRvRghexS5N0sg97rxcx
	 5zw8cx6TjfXl0WX4y+ETu22dGWas5NCdg+SMvffdIJiL7BwCKPNhyMxg+JaAXf+W+V+mH
	 w9qMtX8fjHA5MRmyaQCbhR8use7Ta9WD12mcC8z1nb41AW8kG5qxGrfLoruXZ2vJ4gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4IgYMUZ;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B884D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B884D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4IgYMUZ
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f046b0adc0so11012485ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079316; x=1797684116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=r4IgYMUZ9z3xWHWU+O95fu6hRww6+XFl5dQ9t/XvDXy4rXvpR6f0IgpjTk2JdSSJGL
         JLsad5a/G5fCXkJ2isbYc3CEfg9LS+CAs9K3ksfAdIk48XDm5K1nFqPoV0Vm8hkJZP4c
         5gDzYKL7HkpSto2OmB0IZ17MwpoCXNQV36ZC4boLIX8b1XJQbV85oLeo2WGqSDgcFg6Z
         QFsv+vQNEJWIf2J+ZRZmUKxFnGXADIyQ3BTqFrkZUsqMX1TmvCAEeK+eJSinG3PP1wBZ
         9OgcW/BgKXMscjBD4tXcjl5bdTm6KMvm1tzUDoLCriV3ygFG+HeGwvKJ5HVQbVXDcy9T
         IG1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079316; x=1797684116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=fKUBuk6MM7jQZ77I4atdcbcR+zsga1hzVAKkQCmc2iv7W406qBFxJaYHu+zSfyytCn
         S28zi4Wb2omMzpB4+YRbn+BDfRj6pkxI0cD13CG2gCJY7QME0uINCTlHVgMvuZCMGgZ5
         TsvjRHUpOnMipL51iJ59Uu2OjD2+kcUmzajegZvOFqr9+pjcwZ0kYhRhqrfpTA3DaNxR
         omCRy7Cpf1begvJKwBz6P7zcRqHpLMeSqb806fG58s6NZ3xQroPRV5sbbePg8v8TMZMb
         rqPGcaXK78gPdi5ZLJRxQoVVIWqRDcKgLaoPzZJUKAMFr8l5Q+tVvRtERqQhwMz0G17u
         yXew==
X-Forwarded-Encrypted: i=1; AL+hErEiOArSDYXTGy1SUO4NjRCGZpykG7LutX0zDbNMgC7wSAS2jWn1GH8fXJ3WVrAIX0mOgIpJVpH65prAKjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF96gJ+L+gGp6jeem8cpWFv5xWfv3LKvCGLsaDBnNJ+tSF1Ml94
	AiD8kTgon93i4oh29fOGNW6aqkMDhGmzQAbxURHYlMw0hp9G8Or8t2Xb
X-Gm-Gg: AZFdTZd6IhL1VWuzYmICGtcbTv31huplSIz9bR9Z4qosevDuXTvqUvffFv6gtzfbjh4
	FwXSfIuUasDyp7NEbu9swZipDAl4CIcNBLKX1MIMFvXTfirped95MyuHd3MvMJlBGLX1clq+CqH
	QhzBq3d8OdNUs9ORnRnxTMKExOSYpvQkNCjF9PatdLVzfTxNLV07pRgvm8gFCyPgZi0YpRBW9VO
	E8zd+dDeRiUx3C+OTy64xESo291XC3d2ZCblXTYuEizTj0qCFJv2MnFkyGmK1PwmfTlNDU+5RTd
	ehsccn9ACsFjLxsU5j/a5ulMlnSOUHQSYH+GUjYFsVaADqS42wLLNdrv7Xp5jThDwJaOIlfpzqC
	sxNfs6xgSsgOArLb7KjDIv3yZ0uot3M86OeXWAjhBWEbx80hG9o9/Ffamr6RQc4QdXVOXdsNvCJ
	FeoeCeHEefeEcbdCIv5oDz8IhkqnYPx8+lj4wc6j2VVmOJ94tT3dik7aa9YCADMHaAsjJxdvpEg
	1D7xT+Mm6j/wmv5mmmOZT6OGWXW2NZ09vAtzEspmTn5L9/QE/pYOdKpWEnf1RnR/e/W2C5Syj3K
	QQrePuISWU/mKy8iT7kCu8jfJxxg
X-Received: by 2002:a17:902:ef50:b0:2ed:2475:e413 with SMTP id d9443c01a7336-2f49f589469mr11136005ad.74.1797079315224;
        Sat, 12 Dec 2026 04:41:55 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b70e18sm2471935ad.44.2026.12.12.04.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:41:54 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] scsi: target: sbc: reject protected WRITE SAME before DIF processing
Date: Sat, 12 Dec 2026 12:41:32 +0000
Message-ID: <20261212124132.16230-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212103153.13627-1-physicalmtea@gmail.com>
References: <20261212103153.13627-1-physicalmtea@gmail.com>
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

WRITE SAME carries one logical block, but sbc_setup_write_same() passes
the destination block count to sbc_check_prot(). With WRPROTECT set,
this can inflate cmd->data_length beyond the supplied data SGL. A
protected WRITE SAME spanning multiple blocks produces this report
before the backend is reached:

  BUG: KASAN: use-after-free in crc_t10dif_update+0x91/0xf0
  Read of size 1

  Call Trace:
   crc_t10dif_update+0x91/0xf0
   sbc_dif_verify+0x549/0x790 [target_core_mod]
   target_execute_cmd+0x16f/0x580 [target_core_mod]
   vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
   transport_generic_new_cmd+0x2d5/0x690 [target_core_mod]
   __target_submit+0x93/0x190 [target_core_mod]
   target_queued_submit_work+0x56/0x160 [target_core_mod]

The fileio and iblock backends already reject non-normal protection
operations for WRITE SAME. Reject them in sbc_setup_write_same(), before
protection SGL allocation or DIF processing, using the same sense reason.
Checking prot_op also covers protection insertion with WRPROTECT=0.

Restore the original data length before returning the error, since
iSCSI still uses it to allocate iovecs and drain Immediate Data after
a CDB parse failure.

Fixes: afd73f1b60fc ("target: Perform PROTECT sanity checks for WRITE_SAME")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
Changes in v2:
- Restore the original data length on rejection, as suggested by Sashiko,
  so iSCSI error handling uses the length supplied by the fabric.

 drivers/target/target_core_sbc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32b9..b25f7de20e06 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -285,6 +285,7 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	struct se_device *dev = cmd->se_dev;
 	sector_t end_lba = dev->transport->get_blocks(dev) + 1;
 	unsigned int sectors = sbc_get_write_same_sectors(cmd);
+	u32 data_length = cmd->data_length;
 	sense_reason_t ret;
 
 	if ((flags & 0x04) || (flags & 0x02)) {
@@ -342,6 +343,12 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	if (ret)
 		return ret;
 
+	if (cmd->prot_op) {
+		cmd->data_length = data_length;
+		pr_err_ratelimited("WRITE_SAME: Protection information not supported\n");
+		return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
+	}
+
 	cmd->execute_cmd = ops->execute_write_same;
 	return 0;
 }

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0
