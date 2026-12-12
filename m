Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079595;
	b=0yHm9hrwYkWcYIb/x+Yhzh0Nw1BhjhGWnMHdGa/2B8x7uPJLx0lK+vYSPmzQOubgCy0W
	 Qh03bm7yGU8BY3Ks1yv2hrs6GdQf9ruv4Scb1mvp5HZIpTRJ7fg/0kbZ5STSvlqYi4m3f
	 3VpaDxotuAKLzvtouuZAp/fhrtAPU42qfexyLSi7lzywNYmedJ3xY0YVI8/OMXe83F/06
	 hzuoHxxorZZ9NQOYjhKSrRM/jyOLT6bjwrEFPWoI2A25gD0dt2qwkcEuLjvEc7y2LZ5N4
	 t+A/EGYCFIsN/hIGGzlRpU1wXef7nCq+NiGchTtdrcju/1/KSrK76RcjwCjeMe2s3oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=w0grpE/xrUEN+KJb+owiLwKfK0nJBY3R75UkTq8XN2w=;
	b=oPFs0Rm5vZcs1AuxchZX+W4OcCCffRVDzZJUKUcN4FK6/IYTHAmUZDM1hUUv6Pu78ICv
	 LPRoPnvcwGwThHyaegPFV1DgdeVPwwRNeLZt1R7JYMtWZgmjlzdrctuBk7CDatyov8lsw
	 9LRCiGG0lQUCHLYHQjvK+++sxHAWMGiOip+BdHt3rPrbGagGouqlG6zgrIK3PmwRvYiTO
	 k3sui3rBhkq0YuqJlup8yhVB+C3W5t71uxexRIgxS/W6u7kG0HFfoveiiCi6htOtomFtR
	 1O8JdsYGzIxT6kwP9gflilje1aQDdOuak6BMcMBUf8+ZRxl6goaQ1aPm2A4ugbT0ppA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6E4gZ54;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A585A606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A585A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6E4gZ54
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so431788a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079594; x=1797684394; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w0grpE/xrUEN+KJb+owiLwKfK0nJBY3R75UkTq8XN2w=;
        b=u6E4gZ54jYaY/Sk6i8hN3lAHEwWauYlzSHoyrA7FLBHDDSq5hqu0MpMFb5b3NwgZr0
         tlDxUHHw9HS2xESVx+KNcalGRNfsOUoBBrQzhPwMAX91Ds/gI9aNbcmB94mMpnNQMCHv
         YY8B7/UEjTGSrfbF9B+tHnZgRD0AVHv/N1+8n50t00WsWVuR9zdo2GdTpQLjyCfz4mVZ
         CHTPtYKzCGc12khiF8QI6d0tyujh8xXhB9zd0LPUK+LGbs1P9vQpR8NO8GIdD/3Iqq6L
         sGJXC68WshvG6TmGE4+dvwRudag9U2RZDD9bWGNaKIqcL4JM0x27x/DghwKO+zpDNzvT
         pGPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079594; x=1797684394;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w0grpE/xrUEN+KJb+owiLwKfK0nJBY3R75UkTq8XN2w=;
        b=hi883fq/UMb4yATgQMwal+aDyZ5WZz9ZtIkIZTvfVw0MliKUtQ4oGGIBWE2T+8aFDz
         0r8Pc4SoZg87adqnk++4NRXBTNh8b873L3XtG4t15ttHSbIsq7HWxrVrRqY8dQhv0NpP
         0zrTgvQ1pCpwRIl4U0aOSrAfpyO7rQN7c2ALfWXa6y22OMIcFbP2TQhrPOWPQ5ScvGBj
         MW8/zTLrPJgdb/+j2xPWVyjb+7U6WD8unG3GTp30LmgMRFhTmxNRCeIYkIwqXKfGMw1t
         NWKXRq5kxhVGQkyXBbg9ryaLhRmdyp1r18eQE0DhAziWCprs3WElTxywhcjvQu4K4xN/
         ieew==
X-Forwarded-Encrypted: i=1; AL+hErEcI3OtUTovCqVRm8mh5VZg6e266KosmoFGzXIAqKsn1DN0ywv2Hz86d8G93CYMZlUvZwcm/SokCffEkoI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wNcdsSD6QCIivv6bjb/g+oc5P9HuhuBkS39zC00Cz0BXok6Dl
	GfY5mCswNCYUMMPAvQUsKX0t4gY+oXipCxRZC5eSvOM9bSEbC3dmTbkw0O3dp5CK
X-Gm-Gg: AZFdTZfSZj/184WVywFPgYbyFg7tKZwohSMmjNaI673hWQ4gB5YD61EeQ05Q3jdB0vF
	6G/GzSIpw+CxCllnhkK/aDt6hfnlI9XoHwPs47uBKffmsuVCWZkpAWdgCCYQbgJ/Dm/ai94ziLn
	Ta6yANpyvY0Vypgzoyd39Gsp4qnZemaQD1uGA5GWqE/skCaiYlhGEonY1POhoeErHa+7PeNYRxP
	NnVYAMwNC1lBmk1rUMMvgEt4Z0v+27/C9mCh7U+MVjxSmtRwo3hQ4TVh4ycggSv+dakTyPqckEC
	xBrLd2kqJtqLVVoEtMScFqm5jteWzZ1l1IPKWxpRQCYDAUGMs6vDXU7t7VUtf+Fk7mPln7OisIn
	JNG44/gBHoSnWBgFrheVfqVxoZikECYNvxIvnimdq/reP0ogo3YnMkKqoo8OUUmvtsjQWnP4WrO
	DJ5hcuqTkjcTQKsEDO8qFbe/FU1lH6yYziPH4tX46NujQHmtbQ3jVJrgzo2LXErWoCgwqrwN0QG
	nhIEEryDpJGSgDmrEM1QVTsKtj4uQd33bswtgDnA5DMDNG1sQh4mmVMZoHMsy4soxarhp4KLZEB
	6lHNURFfu7XkasDOy8e/mSNIw7b7dQcjaE3OP8ic
X-Received: by 2002:a05:6a21:e081:b0:41e:20c0:9dad with SMTP id adf61e73a8af0-422f434760amr1099327637.47.1797079593913;
        Sat, 12 Dec 2026 04:46:33 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c871d3sm3440927a12.19.2026.12.12.04.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:46:33 -0800 (PST)
Subject: [PATCH] scsi: qla2xxx: Free fcp_prio_cfg in qla2x00_mem_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
 GR-QLogic-Storage-Upstream@marvell.com,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:46:16 +0000
Message-ID: <179707957684.2597722.7785771577355176070@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ha->fcp_prio_cfg is allocated with vmalloc() either in
qla24xx_proc_fcp_prio_cfg_cmd() (QLFC_FCP_PRIO_SET_CONFIG) or in
qla24xx_read_fcp_prio_cfg() during chip initialisation. It is released
only on the validation failure paths of those two functions. When a
valid configuration is kept, nothing frees it: qla2x00_mem_free(), the
common teardown helper, does not know about it.

The buffer is therefore leaked on every driver unbind or module unload
after a valid priority configuration was read from flash or set through
the BSG interface, and on a failed probe after chip initialisation.

Free it in qla2x00_mem_free() and clear the pointer, like the other
buffers released there.

Fixes: 09ff701a177b ("[SCSI] qla2xxx: Add APEX support.")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
    qla2x00_initialize_adapter() path -> qla24xx_read_fcp_prio_cfg() (qla_sup.c:4430, called
    from qla_init.c:2898) and the BSG command QLFC_FCP_PRIO_SET_CONFIG
    (qla_bsg.c:234) vmalloc() ha->fcp_prio_cfg; vfree() exists only on validation failure
    (qla_bsg.c:258, qla_sup.c:4464). qla2x00_remove_one()/probe_failed ->
    qla2x00_free_device() -> qla2x00_mem_free() never frees it. Any controller whose flash
    has a valid FCP priority config leaks it per unbind/unload.
    
Similar fixes:
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing release in the free path)
    - dc035d4e934e scsi: qla2xxx: Avoid that qla2x00_mem_free() crashes if called twice (shows mem_free must NULL freed pointers, done here)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/qla2xxx/qla_os.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 3c412c7fb6fe..89a35c2f5aac 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -5189,6 +5189,8 @@ qla2x00_mem_free(struct qla_hw_data *ha)
 
 	vfree(ha->optrom_buffer);
 	ha->optrom_buffer = NULL;
+	vfree(ha->fcp_prio_cfg);
+	ha->fcp_prio_cfg = NULL;
 	kfree(ha->nvram);
 	ha->nvram = NULL;
 	ha->fiv = NULL;
-- 
2.43.0

