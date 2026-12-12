Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080016;
	b=hFe1s24LeewGml7Kr9I354wq/D96ysd4kGS0Koa7KPJ+bJYjaZA3FrhVeDBbBrk+fuq1
	 bZIJYsTdhuAnw73h4Rd4kVXv28MpiDtGVRrlo7Jkoq1f0bWRijrOkbSzjUmjNs95HHau7
	 GjD1iGCIVPT4/BzHzv698cycGvbAzf1z5nfkD7apjWEjuN+RREu5Q3lU/1GXJJLFznHvN
	 Y/yluNwOqQax2WMwiAmrOnJ8Ksnr1or7xw7xI7mVNQ132M8Jy0uK8MO2Cr54GHVinxg5t
	 vTBkFyq5kSsVGpl5l2/Hlj1d9jeby0Pxqm2BMKOk9w7n2p7/lPj2FTUJI4U1crYxqxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
	b=DPdajhLQ589DwvNS5nqM2R3RAwHACle/euOntvsAohWFgsI4TGVR7r+61K16RulVuxVv
	 95880Ka04sUn4YvspZrKoUFS1nmkFa+wV2hJ6oBbGkAGHW2nsUkpYq5Zh7D8CoI9i0Efi
	 LesN1BWEhBy5+7WIZHwXqwYSNt5Xf6iNyF3iS3ddU8KIP4fCpGP/DfP57wSXZbMloWIJW
	 ZqV0qj6qu48JbGkf4ecv+nBiuwRIRN3Ltd5ykI6H3pMwuBudYDFyMzH2GaOuAUZULdqmJ
	 L69VVfhYKO6wDVT4v87kCuhASJ5QCrXe/Jx7V+hRxtnhgspsLeUS8KUbjLlus/Ozg7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np7Pb2l0;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00177606A335
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00177606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np7Pb2l0
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so995282b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080015; x=1797684815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=np7Pb2l0FfjDG0HHdDAzU7D3tG2HxFP8zx5aA9xppQUkOFIyBHx1RHWm6D624SXdCK
         A3hwvJ8KCporrTpO1SAYMqb6lEjlU8Q/zm6rtBEKo/orec+AN1Rv60CpbZ95NHzk5dNe
         NPFyVCWrtoONAVew385niIQYpg3NkBHqybYmcT3LNu7J2uDe7ObiHEQMTwW14HFa8tUQ
         T6r537Qk1b5lUkzZmEF2XCWS4Td0znppjHs09wYk75tfg8bvcVUA17pz/UAhe1z2tB/H
         CjadiUqaoi5KRTdaO2jPMFvhZOy+RU/DwIWja97BFnndz4rtorkiDUdpkr38yXj8/Fco
         UKHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080015; x=1797684815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=cbhyUkm/d1Dyk8A1d7vMy3N2IajhbvA9QppyswZfd3dz0LCWW/QdkLDzd/0ltu8g/K
         W9XEWyV+u5RYDaywpfu9SPPnSaVHB3YQILfwuhDY2hEHwTQPp3JveJ66EHKPNR8bE1aF
         GBJdQN4IGN3UWRlRjpEsOKjOX/0AO5ateV43rSTKhNphK/zQ8Lqx+mc2wZE6LbWtVIGn
         QWsC10VmKmnHAk+fHqR/jsJPjAt89p5MjYXesbVknexQgSkGKbGusFu/LaCVmzWbGnd9
         2lJS5/r5iVLFzzzcjuiTgf3b0dVUT5HS7qfgwfK7ICE0YuhlFzLjviprj3x8tST4KWvT
         /3OA==
X-Forwarded-Encrypted: i=1; AL+hErG45khDhDFgJJQKKGr3oDFn1E9tYmuMPAWBMadwWbv8S4LIXN8DNuYepluLxZGF1UgsFkc51WVNxqFNRqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZSDFfAdmi0odB5tqBtqjTOnKcA78LAnQudNjdE7VmETfDQmnP
	emNkI1FJ1biTWiAB2iY7Ub3PKFIf0w5p83di1VIseuBpKf/EcMNfN2jz
X-Gm-Gg: AZFdTZdo2WREOIjdXo8tYchy45UTeBSyglz/9GuUXyd/du0Bce6EW4uIP7Efku0ICUM
	l20lZhOrolrHqOXAzY0LDu/xe0XrWFUrGVg5o7RgBKRRYzaoZTzF+nvLwAEWECtNVBiV/fwp5D6
	YcOeHLCBF6HKluNb0zGJvpOkEgN9bIAx0QOKB9d+CVFjySXMCqAGZNhDmkeIBeJTcR/IeE8mP0z
	JCCPsbWrSVFBSPgxq7LFmZLEUKnfeYxinr0EGSUUvs+GqoHiWAsKw8KW5oeKPdBIk4FairXQpfb
	0CHjv0M/Ql4jt5UQOtR481Fa0qSUfYg2lp8VR5Zq2FexeF9gqxbycbUm0KtMllYSE61i9NUVKXx
	D1r8kP7XhueLd1zRr5xNWgDHkQD+6krk6lN7lQAoTdvZnMnSbIraSumVbH6pTFuuCGfBIp1eOR3
	HpnIIWLcKwDtDlKZp7qDQ1iTSMrTOl0s/ce/uOqLwDAyqDazPURZLEjrx/qW9UaqMBUj3E5HtDt
	mmQTkv5ev8dF7gGvnFln5YCF8gkxJegWtFsykMdfIQZ2rrl99yZw+urR0Da3TcxfaxF4aHQwuSi
	OdXK1Jmi+XSkpCiTsTSC2ShCXL2GVapx0ZjsBgvJeqFcnjs=
X-Received: by 2002:a05:6a00:421b:b0:8a0:1e49:71bb with SMTP id d2e1a72fcca58-8e9848f4e80mr1323330b3a.57.1797080014878;
        Sat, 12 Dec 2026 04:53:34 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535df30sm188521b3a.42.2026.12.12.04.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:34 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] scsi: target: sbc: reject protected WRITE SAME before DIF processing
Date: Sat, 12 Dec 2026 12:53:13 +0000
Message-ID: <20261212125313.16890-1-physicalmtea@gmail.com>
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
