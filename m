Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272004;
	b=PyDl/LbgZBj8CXYEHcA/Pa5pLa2N+cDHttc+OCli9pqnLgvB2dgvDuappGWvk5QXTu+9
	 JOzU4s2b0CaNhlmnbhixVMWFieeRClaOLAqPmYFKtWTqCJ4IGptsFg1BBR3VAz065FemD
	 CjaDzWS7m6AnXXlyHEbUwD6aNZ2fhvhW2SNQVw5uczMlK1uMBG/cy6W25yTRVvMSBJVLJ
	 IJtvQDYJG/0dh7oYSMg91Cp1uUGH049qTH2y2j203hG/NexpcPWKWqi/copmEBULC46vB
	 mlDmcxG1HVzgs9e1FGkL3c1fKIUdYjggsAGuj6SnXooBCwD+48uHjPUwW3X3VCq539w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/Yu8kGrnYq7vpnVPIdET4RhZA00ipFRQZzm02OzUGLk=;
	b=0D8avlOt0iQMLjmOtwj4+uuWH6PjBnH3y18AbZLKURgNVMxU2S+LvVecy5I2tayKVYF9
	 gTjNPbvjrEhGpkx62rQE7ETOTvVqDH4v9Y7BuTVBMdzpVMVfFJSlwLk/k7qtKC9kdi5Ap
	 VfVLJFg4aiPwjVkZEGtNW+rJqdv1Ns2R+lqlnE1mGgFbLDEq4Zep20DCsNQT/GvFAw8vr
	 JlzhfqxXiaReGAe+PVsk9EsO42wQfrmSrUDhnxOTMQ3UN5wNRwMmhh9GXSssyWWIAVm+z
	 6dgZSak192RaiD7odf0lRl2Oz4vcEhDygQPEelksiBAEMkIWDGUTP0B8XmRxYXtqd3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ViiKDZ1l;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688BB606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ViiKDZ1l
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c78aa0dbso5417846eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272003; x=1797876803; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Yu8kGrnYq7vpnVPIdET4RhZA00ipFRQZzm02OzUGLk=;
        b=ViiKDZ1lwdhgZAn3FwjVSCK8CAb+eWT9M1nNfdyXZ5XiVrewifO6Xb9kEZQ6kZtU3Q
         RoCK6243cWuI0qjSRG71W1wfPSS4W5xgxUG7omS8g9vXzblpcVeEL+R5oO0TpVDQadle
         2eeCd7h0ZhfzuN8a2sFFXeHtEMqw0GLpHxe4GxAL1oF0yYw47i3k8HNouv8h9XuoIRL6
         88Ei06hhCc62LNGNoLOZc4IVp0cHTbPLW/8xgXHbHqP9nUlj/4Vc65BUrGdZWT5Cv1Dl
         dRLDF/Qf6NOiL1MOze/pD5AJKcUv1cCRvlbV9OG41Sxuo+0qOywGwYka9Fp1GsekHkXU
         gEhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272003; x=1797876803;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Yu8kGrnYq7vpnVPIdET4RhZA00ipFRQZzm02OzUGLk=;
        b=RAtS7tBWp45q193dZQKSMrCGR9PKtP0fE73MKvmZlspcSFVf8k6Hg6xirK4PHZhX0A
         JnzrL+LqPAsBc0SvNwG7K2BAbcx9oNOiSJGXgKe6sK4eTFp+9zECX8LOat3QsKUUoabU
         HJAkzLc3tK7Lw43r13NPS9z9oreEaSuZkv/cVc+DED9lchyd7EKTTnstU6a3u18mYnS3
         IqV0oqTnm5LSCNJ/xI4kukwOEDfkAYJkVUfqPbHuTCzNwJ9A5yc9ZO1ariqcZHPbQ8Zz
         Ur3+r+PLopRtjufxkjTKPeltpQ0wNzUZcu60Veb6eicxmn0JcdbswnjXYtnzVRiJyVgF
         oWxQ==
X-Forwarded-Encrypted: i=1; AL+hErFfnakCXsCzD2syqmMqvgDJ8QzPWlIK1KjrN55M2sdhtx5fRKAp4nP230MrfZ4iCk3+lcuIZGOs/ejNZWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uElwXQoT/0LPv9RiIJ/4vbSdImw4QDGSvNmT1J6tcNJrHT/qYcK
	CLpqYX2RJnO1WN1U0xzmHqrTx56fSUEY0kSoGZv0T5/nPr487OhRyAwszK9AVYikT9ws347ii8M
	oCbWQbC5g+A==
X-Received: from dycmc9-n1.prod.google.com ([2002:a05:693c:2209:10b0:386:b9bf:ecab])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:5f04:b0:386:acf5:b4b5
 with SMTP id 5a478bee46e88-389fc960de6mr8440607eec.23.1797272003209; Mon, 14
 Dec 2026 10:13:23 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:52 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181252.528192-1-irogers@google.com>
Subject: [PATCH] scsi: bnx2i: Copy isid_lo and isid_hi separately in bnx2i_process_login_resp()
From: Ian Rogers <irogers@google.com>
To: Nilesh Javali <njavali@marvell.com>, Manish Rangankar <mrangankar@marvell.com>, 
	GR-ETH-Storage-Upstream@marvell.com, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

bnx2i_process_login_resp() copies the 6-byte iSCSI ISID from the login
response CQE with:

    memcpy(resp_hdr->isid, &login->isid_lo, 6);

assuming `isid_hi` immediately follows `isid_lo`. In
`struct bnx2i_login_response` (drivers/scsi/bnx2i/57xx_iscsi_hsi.h),
`isid_hi` follows `isid_lo` only on `__BIG_ENDIAN`; on
`__LITTLE_ENDIAN`, `u16 tsih` sits between `u32 isid_lo` and
`u16 isid_hi`. As a result, little-endian hosts read 2 bytes past
`isid_lo` and copy `login->tsih` into `resp_hdr->isid[4..5]` instead of
`login->isid_hi`.

Copy `login->isid_lo` (4 bytes) and `login->isid_hi` (2 bytes)
separately, mirroring bnx2i_send_iscsi_login().

Fixes: cf4e6363859d ("[SCSI] bnx2i: Add bnx2i iSCSI driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Warray-bounds=2) on an x86_64 allyesconfig build;
Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 little-endian + KASAN/UBSAN) via a temporary
KUnit harness calling bnx2i_process_login_resp() with isid_lo=0x44332211,
isid_hi=0x6655, tsih=0xbeef: before the patch, resp_hdr->isid received
"11 22 33 44 ef be" (tsih leaked into bytes 4..5); after the patch, it
receives "11 22 33 44 55 66" with zero KASAN/UBSAN errors.

 drivers/scsi/bnx2i/bnx2i_hwi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/bnx2i/bnx2i_hwi.c b/drivers/scsi/bnx2i/bnx2i_hwi.c
index c22f1c981d02..ba6be05269ad 100644
--- a/drivers/scsi/bnx2i/bnx2i_hwi.c
+++ b/drivers/scsi/bnx2i/bnx2i_hwi.c
@@ -1463,7 +1463,9 @@ static int bnx2i_process_login_resp(struct iscsi_session *session,
 	resp_hdr->hlength = 0;
 
 	hton24(resp_hdr->dlength, login->data_length);
-	memcpy(resp_hdr->isid, &login->isid_lo, 6);
+	memcpy(resp_hdr->isid, &login->isid_lo, sizeof(login->isid_lo));
+	memcpy(resp_hdr->isid + sizeof(login->isid_lo), &login->isid_hi,
+	       sizeof(login->isid_hi));
 	resp_hdr->tsih = cpu_to_be16(login->tsih);
 	resp_hdr->itt = task->hdr->itt;
 	resp_hdr->statsn = cpu_to_be32(login->stat_sn);
-- 
2.56.1.987.g2ec0ab4260-goog

