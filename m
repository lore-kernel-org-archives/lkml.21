Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098593;
	b=GgrTbpnywIPQfgqJrRzA4VRUgx3T1UzLcG93fSm6sM9XGUEjHs4wSaS1HJBgBLDh+Vya
	 WdXrv6HCrpV1vvBIibsQE6NuD9gmTbaEaMbWqRXaTtWx+89q98Tn2uJGPvDP9giX0dToQ
	 vBjMUnd8Mr7UyETEbq4OvDGMmRh689NL0oQ8u3/r91ihr/fEif820Nvb+vDd/8nLHPms8
	 m20OUFIlYloRBPEvm1RnF8vNcH41NROWh7/eKEXzqvydc/+FddDmPcaRc1uU2kG2L+sNs
	 Hj+nn7vS05XPgRWs191w8V1zO+3d/4Nn82gyI1uJptnCrXnrbay5S/J1ll51ww7xg5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=EaOpr3pQTuH11cLFQBOQhyIHUBXn17Atp4IljUUj8Dk=;
	b=zCgUSOash1Fm3n2UpLqEBoY97q2yUln0FW3WjVQQT3pXSBOww9ZlD8s6oETUm5pCPWXb
	 lAuqTyeSw4salKj73218mfXc02bWjC8JfzQGrwrVRZOy/sw2hZ4sGkWjrbHvu1rSncoLb
	 Sp+UsHDOTPILP/LinhEnLLCec7szdRutpQL8280+eVk00BFua9mBr3//y3ZHEwgNExGGw
	 3kBjWVnzNXELkWpOh9gBYa7B60dd1QxiIFnFX1t3Jf9DVCUkU9GsSDfpuI31RZxbulw1h
	 lTpJyGQR1yJ+1OYksH/Z7MQr8PaIzMYlHsvHWnmuynjmx3g+c9i5tpOoiYVaqDRWCSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDhPioQa;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52E6606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C52E6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDhPioQa
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7470ce351so25922505ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098592; x=1798703392; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EaOpr3pQTuH11cLFQBOQhyIHUBXn17Atp4IljUUj8Dk=;
        b=iDhPioQa7NBtv4Qh9dns+/3/kqiJT9rtW6jhfBV8dNvl+5d8ZlgQ44PftkA0FEeTSr
         mY/AAJTSRWu6/sxpptfXGvLxF3x5jAewu0fpyCpo0i6m+4TLjppnQysDNhpB88S0R6IH
         TAod7patnGRLABulHoPAtKeINhqM81CLCL9xJb2ZfTZ/B7OCKtPVDg1rpyVurlUpPHXO
         Pe0Y5mNuE0abB9H4Fe/oGu2jMaqxe4ZsOjKvjhzRGMJUJDxMEMrF+YTo7Db340vWxTD5
         DTUwFSDGXrzxi+elPpMPfKa9rnZWdOJNAJ2NycDmiGtKXPkzTJ1kNdhalR/icHQiv2g4
         wp9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098592; x=1798703392;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EaOpr3pQTuH11cLFQBOQhyIHUBXn17Atp4IljUUj8Dk=;
        b=OVPxD0zVEmJlCIOdK6tvoGjdV/WhG9zElJthVTduTKiGKwUVKakiVF/UkwntvMI4gh
         kTcQ1cdE1Q14RAsyjKdbkeJrr/6lqMVnJsragjb6C8rlNQ4pocQwJsqjCKRS0dOPbN71
         sR9YIVHW9MpCqmm/+Nl46qGQfPcXMuqnvkdsd8rf7MwFHd4OtV0g9PdG7uCvy/vLi2Lw
         GVEEUtFPp6rKBPYFL0Kr+OSsi+lHallnRCPxOjf14NHtbM/15ChOuu/80sICYdqRLrEL
         5RVTsPJd6vBhpJjiHHURoiGkYuXE9BIQ6Qd3EAaXx8drDgrCp1eJdjN30jYzBDli7Jc6
         13ng==
X-Forwarded-Encrypted: i=1; AL+hErGrezgME+coI7O7W5LvJ+jbFx+FrLMMtsU7E8x+6WQBApjZ0Lga/E22vuRS/ogwvUYHBY0CMT8jouAIHaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnzNhlcsOf1g42iKaW9gPfQGIMRA4eB+AvwXWu0xuwkeTzVb0z
	R8qH9pZY7FyqDTIcS90iFI62y2QWMw2rqozXfhvn+R4bRMvPu/Su0XS4
X-Gm-Gg: AZFdTZdRfxICJ0VnMM7OoEpcDiwXLFCvmftqjDr8XskOiWxyVQb3xObtH749AwVDqjA
	wHiEmkloMgdVxpRz/ca5M8JuaV0ehDsmDyEYMIBZy5gWvF/D7WHqLHHjbQnLQEJ97pVcT7oqFLu
	g6XjEsd9oEqQfYBJbgbSrwiXnhGjp/cQMv76raH0bvYmafNLwM3bivZkjRhQ5mEHaf4lew0n2Cc
	OWxdxjOio7Bec4p4Mv43lsY3pQYiQvqpFncErs2Frjv0hA4NjYaEXzBu+BAHLT2fA/VR7HCcPt4
	q0zyu9mlc0GThrqd6SquBt4PqbBbaQpLh0bFQnTMg1BRaw+VSSeX9yDUF+CoYItHxzUU4GpSkme
	itvzps+8DHT+jrvbYsXM3tLvorCF13qdch+D8cVC+7/H5u4tbTg3UiBYXUmtFZSwN+VRcQXxDS9
	0POmhjwAEI7kRZS4aeDx04vmwB9pL6K33iO+Mfu+++7JPjOBIWL1jCDUCL/iNgxjc41vUnhpBXH
	VdUqW+eSFhHfNF+90T2yPawjc8STCTHHncNZLXEXTz2GMMu2xvrZpepS9v3K4MSxXq5LFaQBt0N
	WBfRuQ1lJ/H+Y+HLF8w3DsVZHzaXUxw3o+IFzmmz7Sa+cCd3Cpk8IDCVgbo1Gg==
X-Received: by 2002:a17:903:98d:b0:2f7:1a51:56cf with SMTP id d9443c01a7336-2f7722ffedemr75829115ad.18.1798098592071;
        Wed, 23 Dec 2026 23:49:52 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm109816165ad.67.2026.12.23.23.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:49:51 -0800 (PST)
Subject: [PATCH v3] scsi: lpfc: Fix vmid_priority_range leak when a vport is
 removed
From: Alex Guo <alexguo1023@gmail.com>
To: Paul Ely <paul.ely@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 07:49:46 +0000
Message-ID: <179809858620.3834502.13977469147243155357@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

lpfc_vmid_res_alloc() allocates vport->vmid_priority_range with
bitmap_zalloc() when VMID is enabled. lpfc_vmid_vport_cleanup() frees the
other VMID buffers, but not this one. The only bitmap_free() of the field
is on the lpfc_create_port() failure path.

As a result the bitmap is leaked for every vport that had VMID enabled
when it is deleted, or when the driver is unbound or unloaded.

Freeing it during the vport removal is fragile, because a QFPA ELS command
may still be outstanding and lpfc_cmpl_els_qfpa() writes to the bitmap.
The bitmap has a fixed size of 256 bits, so embed it in struct lpfc_vport
instead. It then lives as long as the vport and needs no separate
allocation or free. The vport is part of the zeroed Scsi_Host allocation,
so the bitmap still starts out empty.

Fixes: 5e633302ace1 ("scsi: lpfc: vmid: Add support for VMID in mailbox command")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v3:
    - Embed the bitmap in struct lpfc_vport instead of freeing it at the end
      of the vport removal, where a late QFPA completion for an NPIV vport
      could still write to it (Sashiko review). New subject to match.
    - The v2 notes said that QFPA is only issued for the physical port. That
      was wrong: NPIV vports can inherit LPFC_VMID_ISSUE_QFPA from it.
    Changes in v2:
    - Free the bitmap at the end of the vport removal instead of in
      lpfc_vmid_vport_cleanup() (Sashiko review).
    - v2: https://lore.kernel.org/r/179802825210.3373102.13759231852035989493@gmail.com
    - v1: https://lore.kernel.org/r/179801259878.3140591.18386061914640511154@gmail.com
    
    Not fixed here: lpfc_vmid_set_cs_ctl_range() accepts max == 256 and then
    sets bit 256, one past the end of the bitmap. It did so before this patch
    as well.
    
    Similar fixes:
    - dc8e483f684a scsi: lpfc: Fix memory leak in lpfc_create_port() (same VMID allocations, on the create error path)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/lpfc/lpfc.h      | 2 +-
 drivers/scsi/lpfc/lpfc_init.c | 9 ---------
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc.h b/drivers/scsi/lpfc/lpfc.h
index b67ea1730dcf..5516049146b8 100644
--- a/drivers/scsi/lpfc/lpfc.h
+++ b/drivers/scsi/lpfc/lpfc.h
@@ -719,8 +719,8 @@ struct lpfc_vport {
 #define LPFC_VMID_PRIO_TAG_DISABLE	0 /* Disable */
 #define LPFC_VMID_PRIO_TAG_SUP_TARGETS	1 /* Allow supported targets only */
 #define LPFC_VMID_PRIO_TAG_ALL_TARGETS	2 /* Allow all targets */
-	unsigned long *vmid_priority_range;
 #define LPFC_VMID_MAX_PRIORITY_RANGE    256
+	DECLARE_BITMAP(vmid_priority_range, LPFC_VMID_MAX_PRIORITY_RANGE);
 #define LPFC_VMID_PRIORITY_BITMAP_SIZE  32
 	u8 vmid_flag;
 #define LPFC_VMID_IN_USE		0x1
diff --git a/drivers/scsi/lpfc/lpfc_init.c b/drivers/scsi/lpfc/lpfc_init.c
index 6df5f4e7c5d6..d77dce5e908d 100644
--- a/drivers/scsi/lpfc/lpfc_init.c
+++ b/drivers/scsi/lpfc/lpfc_init.c
@@ -4656,14 +4656,6 @@ lpfc_vmid_res_alloc(struct lpfc_hba *phba, struct lpfc_vport *vport)
 		vport->max_vmid = phba->cfg_max_vmid;
 		vport->cur_vmid_cnt = 0;
 
-		vport->vmid_priority_range = bitmap_zalloc
-			(LPFC_VMID_MAX_PRIORITY_RANGE, GFP_KERNEL);
-
-		if (!vport->vmid_priority_range) {
-			kfree(vport->vmid);
-			return -ENOMEM;
-		}
-
 		hash_init(vport->hash_table);
 	}
 	return 0;
@@ -4858,7 +4850,6 @@ lpfc_create_port(struct lpfc_hba *phba, int instance, struct device *dev)
 
 out_free_vmid:
 	kfree(vport->vmid);
-	bitmap_free(vport->vmid_priority_range);
 out_put_shost:
 	scsi_host_put(shost);
 out:
-- 
2.43.0

