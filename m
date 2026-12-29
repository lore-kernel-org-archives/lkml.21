Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519482;
	b=5ICGEJ9mgQLKHGQHNs9j2wW69ZsDA6hfkgUV0Gl23Fr8uav8kvhDuNx6q6S/3VLCtVRI
	 oR1RREBh/40YxAOJw5MI4Gk5im/jW5ZWq5r3JPkmttPtdCD9iRlBRSXhhqMRJHVlqYyXA
	 DmM/U3Isq4IKz2NVZiXuHorqK7wCnaMQ7h63zK22lDXSbMOhNET9bps77UllNIwEOOBRe
	 wck4iydAon3gvwIbaF59CKwRVBAxqJg1XGFh6qDT1vVwYZDB1xHV8is32CPF6QyuPBI3/
	 K6cy4HPP05G2gwz8UGo05NT1seo01z3xgk5y5FxHbA58QCOKlM6sSYul4vP1FYNoNTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
	b=Eh/+UP1EnvN/fdonUFC4Al7wgvj+heT+LtJUEWfBkBbGNAzQ7NEo4EBQRo+rs3mWE0Hh
	 y1uI/Ns4B7ZFGXK8gApT5xXC2cF/CBr7V996CYsebM4vCFaKhSR4EvbCuHPUhGUGeJ1cb
	 K+Onu4YWkkWMnaInwv9pom6Q3zgpx03t/JLycRCbCuR5Pc8NyCrW5/pMQVo5AroIRtjK8
	 FZQZiF9xWoW6LC/lqBlalwqpk+hpM4WakVi5XppPftNgP6R1Mw9b0fff8zK3vJsUuxaJz
	 G5eJXV3OgTO4iAtzcgQlEN+G55ZnUH51vTE7E1ygFYIOOi4o1PP4MZdJQrHci1A59YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dE4mVRG;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50964606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50964606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dE4mVRG
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso3896859b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519481; x=1799124281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
        b=0dE4mVRG7UFH/RNABN+l0ZX2XByb/rW6LMsWzXbCRqIBS4XNkmOEl++GYRILNy6Pz1
         7et9Ide2MSPXDKx9NdOwa+Pxb/eVu6jagK63wZv3pZmViB4gBYxcIcgHJJnAkaTUzLT9
         LZTpCe5tgVuCL2JhG/nklCcHpSFzBRELXXqfh+K56wBp7QcpC8CfktI8L4qVBp8DCR/2
         RD6Q8hVC1ghr4p2MEOm0d9c2iqA2/Wr333sXMQ+tA+/5ThYnhlvntCiev1odmlBkMymH
         +QGdsjNY0BDu3Np/eofRllT2I8i0xesFnU18L9KA290PqiRWWD747k1gZvRkBfZ+4BBh
         l4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519481; x=1799124281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pu7AFyJYMPYeC73IFzNqL9h7qSX46Mm7+PdvWkoDUxE=;
        b=qcOjWbEWnIAXhoanXTdSGNpr1p0h8QUKC7bTO6+R+6UGhcz0koNes1z/5Hnvoz4AYB
         644+QXwI1dxjwaKkaDlis/gy7+1cLS5KJozu4FKd/XQu5zzYH0hkAanXkIk3aYSWs4UM
         3GowHszzEHpuAWM17RPrMY/st/SYDLmLbpKjM6TFAPOGD5H3ucpiMrkKCkzWsGmNuvnR
         Hw/c6dux4GhIge5JSkRToimPxZg9zIsXe/z48wxXxKrziNhAjIbksSIW0MEF+hYhyJ+Y
         Ke6CPADQShJ0yb/HmTvhl07dn8qwFQAxpxR5L33X5X2CuN7tdv2RZeV/1TZN9j01q39r
         +NKA==
X-Forwarded-Encrypted: i=1; AL+hErHQqwZJCrsOBY152LC9p57eWwqmRgl5aXbq/nudu7ifGRlB1yBYmyqg/lEiI3gJhdpqzwO+L0rThGmgS78=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6EoKakT87zS99/JHvzk67v7Qw3WE42cfwx7l/YIP1JfdgH6l8
	H+P9GBKUZ3hS+3kQByO00MZJDYybeFl4AzuFcSqQeP1Pbh7OekFA4kdE
X-Gm-Gg: AZFdTZey2MMELuOE7n9cNrAEKCSAbPXMsL8UI6C6xqNnSXIK47F6Moi0qSFJmnPAT+A
	T5K7BbzGJc8quJyb0OfXQovySdU5TuNImeI/FZbnnPe0W71PTAyPYuoVQGOsgDw9mLJPzCfhMsd
	ZrKbd46qilF3i45WQhApxWe/SCdqdQxGqFi1A4/qFgosZA5eSJlFsanfPS0ZWJN1E3b5K1Em1nC
	kJC7pyGwcTLzrBVDbXu+9orxJKXY3Qpamw3XoQnb1up5F7T/4NnVEq2JlXFrnlMi9mUFWJEGaDO
	F1tOQjcqkgPp3rURJmCeVmY7tFGjdzzvAl7o7XRpIp5SQEhwIAhtAWOGASwxVIf9UfSl9DROoIX
	8xa3mQaGiXVF1tKQAqa+tTA0N2s0SJiS4Jv60ZsIdTjWy3H+lcH4Xzo1WPUiKw/UU1widXBD+G/
	vJozCMpolrGSHgAInpKDCH1FLXyutAsg9Xiq8v/G/WlyNCd8++DEsLHk0qVPfVcmdFV0H9/ls6H
	HdC9zsB7A8F2hQJbrvz6VOa2nNXrfgLwkVSbD7ZNN+tFHz/4I+8IgEmj6OMEQgzUpw6FUT9BcWU
	Bi57hrTBCgmf8RJNXCRLJL4ukmtD3jQuxyKmt30Ymg67MqTc25lrKDoVLEk=
X-Received: by 2002:a17:90b:3f8f:b0:3b9:9252:b42f with SMTP id 98e67ed59e1d1-3bbbaeb8431mr18318386a91.1.1798519480789;
        Mon, 28 Dec 2026 20:44:40 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm33934425a91.11.2026.12.28.20.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:44:40 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: pscsi: Avoid use-after-free in pscsi_detach_hba()
Date: Tue, 29 Dec 2026 12:44:35 +0800
Message-Id: <20261229044435.197331-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In pscsi_detach_hba(), scsi_host_put(scsi_host) is called before
pr_debug() dereferences scsi_host->hostt->name. If the underlying
Scsi_Host was already removed while the passthrough HBA held the last
reference, scsi_host_put() frees scsi_host and the subsequent pr_debug()
triggers a slab-use-after-free when debug logging is enabled:

  BUG: KASAN: slab-use-after-free in pscsi_detach_hba+0x73/0x100 [target_core_pscsi]
  Read of size 8 at addr ffff88800a35c178 by task rmdir/99
  Call Trace:
   pscsi_detach_hba+0x73/0x100 [target_core_pscsi]
   core_delete_hba+0x62/0x160 [target_core_mod]
   config_item_cleanup+0x8f/0xf0
   configfs_rmdir+0x35f/0x580

Moreover, scsi_host_lookup() only holds a device reference on the
Scsi_Host and does not pin the low-level driver module, so dereferencing
scsi_host->hostt->name is unsafe if the driver module was unloaded.

Log scsi_host->host_no before calling scsi_host_put(scsi_host) instead
of dereferencing scsi_host->hostt->name.

Reproduced under KASAN by detaching a pSCSI passthrough HBA after
removing the underlying Scsi_Host, and verified clean with this fix
applied.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/target/target_core_pscsi.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/target/target_core_pscsi.c b/drivers/target/target_core_pscsi.c
index 399dedd..ecae1fc 100644
--- a/drivers/target/target_core_pscsi.c
+++ b/drivers/target/target_core_pscsi.c
@@ -76,12 +76,10 @@ static void pscsi_detach_hba(struct se_hba *hba)
 	struct Scsi_Host *scsi_host = phv->phv_lld_host;
 
 	if (scsi_host) {
-		scsi_host_put(scsi_host);
+		pr_debug("CORE_HBA[%d] - Detached SCSI HBA %u from Generic Target Core\n",
+			 hba->hba_id, scsi_host->host_no);
 
-		pr_debug("CORE_HBA[%d] - Detached SCSI HBA: %s from"
-			" Generic Target Core\n", hba->hba_id,
-			(scsi_host->hostt->name) ? (scsi_host->hostt->name) :
-			"Unknown");
+		scsi_host_put(scsi_host);
 	} else
 		pr_debug("CORE_HBA[%d] - Detached Virtual SCSI HBA"
 			" from Generic Target Core\n", hba->hba_id);
-- 
2.34.1


