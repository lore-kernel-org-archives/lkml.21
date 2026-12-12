Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071526;
	b=dK2p01VQnNTUPAcGJq10H+Q2miIdmI9lPWX5txLT0PRpPT6f2aVRJEQor9GpSp7w1mkW
	 2Ohwf3hkfctvjLT0JG+4jYPWaLzNW37owJ2VTWJWdXSPPooqBvcxVSWjzG3SlvXdXV6Su
	 4X9ykfBGfAWW/WNYlsu2T4UaBhv9iQRAt/XpW1WPFzf5g57ZsBFKqZPfetHz/Zg1k+4ip
	 JyCrO+qao5MWThOtQR4Xzd6uMFnJZjthHRQkhYysIu2QtKX8Kpwtz2tovcJqydMfhJc4h
	 hMugDGxKjt0BAQZQQkoKOqcnDtw6ni69OIPPND25akf4TQUzpvw862KqgAHMMwfMyLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O3IX6Cg94V4hVIKYVe7e+wmZexEMkJFBnCSDb86Qapo=;
	b=vEwyhSvF/IhznZOnXT2/arwqqIZb5JlwVO9b1dT84omRrHiCLnfsQen9viATV8oG0SVQ
	 GDEZg9lfsvevplMmdHryRwIB9/lcnk7jY19DQ/w7z89fl7+8jGUUAWOE1jahy47mKdats
	 EvWFu7knCkRSb4Yxxq8HBwXc3BipofpZtiOWaQGToKm1/FY5D/myJ0+AWesxiEXfLLAUR
	 IsZ+Li5l6yCeUD2E6HCR5h3yH8P0/vj9q7EKk6XrWmO3TpJKKAAsoKrX/2GNKuhwpM4Na
	 IfTbZiGWbmOCHIJCQVASlGxdM1FEIUUHjKdz4z2DfAS9PgFoQLWuPIXGpnOrMgnNyQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLL5aT1q;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710F1606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLL5aT1q
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0918f9e6cso8707195ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071525; x=1797676325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O3IX6Cg94V4hVIKYVe7e+wmZexEMkJFBnCSDb86Qapo=;
        b=KLL5aT1qkg4hftE1Kn7LT4M6x3//f8+EHrxA918O++FzVcO6i0tMR2sxLLMB/XQ+1v
         XcQLTUy8s2V7gig07sMSwMgRMg0QvDwdWWzYPxR9Rovx6EOyUH92B+037zUU3UAerg+D
         E3KOpQq7R2GLmvGGuzlQatqo6PiDysZxBf8zCZLDf5+XnsCxo24kEcC5HTQqC77AHZ7g
         gjVkQLsgLc8KxKhHtbofLcJBOD0snoa0CfkkrtXrhBAFeBWIE7byiUu0FAX53PFK8SEt
         Y9TWlYIru+R/pulqKKhYHBdeb5arGyrzNDERye7gY1Sk8HlR1fPELv3KfI8Gk2IzgiJC
         UK0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071525; x=1797676325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O3IX6Cg94V4hVIKYVe7e+wmZexEMkJFBnCSDb86Qapo=;
        b=YaaWrh6QqjdXxYS3sz1t5wRGectxgxRDn9DSzW9ciXAA1TsESn1NDYWtXP9Lfd/Ypv
         vlhFDX9BAQ9xdiXD6Rf5JUtuvvJavV289wId9rGDM1PhhUYSDd8kMfR0K5gzHVrlE4c5
         Tod4vClJyGS92GMqvcyAv7pvMgwUgiUBtwv3uBA+YBt9ESLoDoH14SZSyH/yakUkpsL6
         /M8+ewaQsQb03VHKGdXFoAyA/XuHY4ZkEyPGo2aAbjI/lBJnmUhLDHWxJP4AQR3WQUkE
         uj2rAlp5+6vjWt+TuXfsDGtufUP5edUlWFgy1tuvIaZkBV/Y1fKSGCyE1WHn9tdxY4uc
         Z3RA==
X-Forwarded-Encrypted: i=1; AL+hErFCRs2a9DF3cwH9jMA9emPh7OorAgv+0o2RUKs9biq/UlquVoJRnzqenlt2NU5jipFcaHW4TEA/yT31uGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEROtNNl9lHanv8J2IM3Bl+rME3nBP+eOnBPPi5pu/uMmUOHkVH
	pK2DiaJEhlys9KNY6Rn0iGpV1F+P1MlBTU222sjSvFFBKB+0Gm9cs5oz
X-Gm-Gg: AZFdTZf1Cf3DgFQi4P+noiP9frbgsQKEz1m7zXc46twjF4vvB4JcmT+s6gAr6KfuVWv
	0TZhK5gQ7znMpwic/xKv8z25iyN/qQ6AXwJ4gE7+ziEuQbMDXjJxZ+wWXNLPcdeXd1VAdN+YfsE
	bGEQ1H+kpOP1JHCXW8SCH3uqkz8hVn4QGYSc5mxmW7LroajIOSuENagAXl9XaYSwpPb65CbvwPU
	PCqr9/hyfrlIzUiS6wpnAC03e/W4HIYui3Dzelz5B/BCQIu6/4Xe1L+mlQ3huFYelEEkx+Gxc2J
	bjv6W9O1lyKLMMAuTI/8EkKbWDscUiNIKJl61EjbU+32wvQAPa2d0PTl0txSI4DXfeNbnvgBsxV
	rtAB65BLAI6D/Yjtwlz6YIWroElrbZvVY9AJ4BnYi/iMqxv3H94TQNA66XtWtvsr3azMnPLSx72
	R5R07Zz7GJZkXgQkV99G09AWtAw7URIOdMQXFdcnfXF5996cSLfwLNjbqXc+QbiDuFkcbfLUJa/
	rbaPXRlUjWceGs7pKdPuSbfYwZtwdUX9aayFP5RrGBfAsXG/FKiuQVO8425533oz0cjdEfpFcJ7
	8WbzMTmfhc/C3pD8Cg9pNpfsXz7w1Q==
X-Received: by 2002:a17:902:fc44:b0:2f0:4dea:d2b9 with SMTP id d9443c01a7336-2f49f544f67mr9707675ad.28.1797071524292;
        Sat, 12 Dec 2026 02:32:04 -0800 (PST)
Received: from dbg-srv ([185.220.239.100])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm433095ad.18.2026.12.12.02.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:32:04 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: target: sbc: reject protected WRITE SAME before DIF processing
Date: Sat, 12 Dec 2026 10:31:53 +0000
Message-ID: <20261212103153.13627-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Fixes: afd73f1b60fc ("target: Perform PROTECT sanity checks for WRITE_SAME")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/target/target_core_sbc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32b9..e8b4c17a7994 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -342,6 +342,11 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	if (ret)
 		return ret;
 
+	if (cmd->prot_op) {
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

