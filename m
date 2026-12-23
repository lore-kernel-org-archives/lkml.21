Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012605;
	b=3lG11y9GoL/UZQuOXt0UNONznmLFjv8gaQlFrSf982I4BRHnQ1oNk0XETtpbvtZ9ujXd
	 MJdaCyJEsZrm+shsorpC0dCCyxqYS8a6hpIkDbHr9H59pRJREO6vGMEZBpnYddngHvjDT
	 kfncnpAYsM6TF6rvk+ucu1XK+yT8+o2vCVQ8JKAqXj/6ON7VYW5Hi/KoP7DJy3N83A3WK
	 4aOp50/Uxy1X0lmHZPwfxl+Hqt81xy9X26S2DJdUOoKMszpICPpXY0D3IOCXxRA7U/eZe
	 IKM9xVRuL6asgtDiGrVN2m5OP5JF75qxLNYJTyN6xWQbUnd296rYHg/kg/1XUlEGtEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=xOV+Y98F2jIqpIhfYA+3g4kGdzow7ivQkeAVfaOa2b8=;
	b=QatQQYda5atqToelY0Es37U7EhE3jhNjWEyUM83chRGXzBeuHYMwZc2/93Wu53AS6sJg
	 bFLPyZ3mck/MZR/KFj8A9zV+0JyrLUka+1Ia3vQDR6FwfEynhZ84G06IZ2tNJHk6CnO7z
	 9aYuLvCH9Kim3YD+8mhi+1Q4zfvYvFwL5thKVesrfjAa8EGD27sL6l4B2FJbcUyyZBPh4
	 HFUCA9FUzd6Lf7SlkBWW6Q3SyqD5TEXApfYlMEJkpsy6dm2OEjbQzdi2vgPNNMj5jPskf
	 XRKOhfmQZWIwKrE+78T4g84CIBQ0FJxxZNT0tjBEa5q+FFV4uujVzrslrFyDiwLmeJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzyVG3fx;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9A1606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C9A1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzyVG3fx
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so3881468eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012604; x=1798617404; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOV+Y98F2jIqpIhfYA+3g4kGdzow7ivQkeAVfaOa2b8=;
        b=mzyVG3fxzDR/jM+UavGqG96o1yqunEf2/jrQAXUX6e0iPoBg+B9dAy6DEEYg9lHs9d
         0wdqbcWc/goHfhtHFTsBrmUAJJBM+uEygOXjys1axjYV26biTf7BJ5yNLszk5rX7LBOr
         yHcTqgEPKcewXXaoVGVNKl9Nlc4KKSBsd6Oi5XhjZtF0O4dnVUrUbzEv3jzFSgJbZp2h
         2nSOGG92+V3pyCAquns1Cfxgeh6vzzOF795je9bizbrfKCwWMZD33FZ6JvcOFmSNGd1p
         lPZXlY38KvJSdR+cb/a3OUZuB3DgjqvZoa/+UdvtA4c499IXTY/BAYmr3A+prHbWS573
         VgfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012604; x=1798617404;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOV+Y98F2jIqpIhfYA+3g4kGdzow7ivQkeAVfaOa2b8=;
        b=IiRfHJTIdK0LMCxhbU82TqE/bgTDLRt6trhmykux6+hxAP8r8sQC80CScwo8suN1tR
         64FyWx1CPZlWEhczuP+33SFDt9Nz3sGHqGQT2O6U8ui5tBvp7XHmzqwEX/C4oVgVfx6v
         S7wiigeASiYs/Ti2r2W9oJ2I6cEGGimClHkXTGmE+faJmw9TGMT77/NuhPCtLvgDdWyE
         0AboAuTiIdj4hEbt3hsCkqa6jSXl2W+ofY7UFZ0EvbgyuTWU9TuaCYpYoSlW76C79fQj
         rAcVsM5QXFYq7bvQRduQX5Qa/yr3iBAM5dWJR8DTPnNR52JTzNR7990F7z2uplDM4Nbm
         BoYg==
X-Forwarded-Encrypted: i=1; AL+hErHty3bihDhsbzX0386APAgpwQsvrMCL9X2j3gpk/9dTXVjRy1Vvxl3OyQuiK0xfdqY1pX/tUiXiyQm7uNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFejZ7GQPJlCG6B/uVvs7S5Xw11wz3tTFYmSgUHZoE+zCWxhRLf
	iOsYpq5pwqOcZ74w0+POmo5EPOio5S+QJeCvQO0b5uDGeMprmuMAvX0X
X-Gm-Gg: AZFdTZcUW+zkLga7viNMCmXdS0UvE2Xa6eSjFR2WEudi0LQ5x34g0AhwDh2HuOmr3mM
	CQ2d3twWuRjjRJUcnvZMo1l1xTSDnnhBU86boBquhOMq87QOA/MQ4V19Uo5oz1s/rlUhZXOv37f
	KK8mq2PIWgalkVAkB/kZoO+mAOBEPQ5Of2tb25w8oBjkfFuQlRxxxkcy70Cgl3EijKvx8qujcq+
	lzb2cVwhqFSIFGzpW/7eKjI2GBmkYuODHinjJ9OzuDpCGiL8LO2gRuDIwJrsp59fuCmhuUPmGI9
	ZdtPsFtzuBQAUele5PTk6qJ6CutSoJj4ndnPxjzh0AWj2bt/1J4k1arfUROBhT9XhLw2IsxzM3E
	aYaU/lsnnwZHSA0DyDlA3tthqH/+AJaievpm1E2GuhFBAX3tr4nWi9YW+nblZEa5EaA+NCKPbwV
	P2Fs/YZukY9wqj7SlFRMvzfkGGKAExPAMlggpkDnjQq8L07J4PN80QTk/Hgppto7VXqPX+RrzTI
	NxIhb8Fwn9V/HF2wbz0t2YPekSE9aWDrhutKStn7SywmI95HJkanim+/wHxN3hc8cTCh56UckWG
	pasQ89uWFCSMCa/7oajDlpviMElu4k4rD1g1/lqlZ+ov8zWkxA4RT7fzBinCEw==
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr6792988eec.16.1798012603526;
        Tue, 22 Dec 2026 23:56:43 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm3809084eec.16.2026.12.22.23.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:56:43 -0800 (PST)
Subject: [PATCH] scsi: lpfc: Free vmid_priority_range in
 lpfc_vmid_vport_cleanup()
From: Alex Guo <alexguo1023@gmail.com>
To: Justin Tee <justin.tee@broadcom.com>, Paul Ely <paul.ely@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:56:38 +0000
Message-ID: <179801259878.3140591.18386061914640511154@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

lpfc_vmid_res_alloc() allocates vport->vmid_priority_range with
bitmap_zalloc() when VMID is enabled. lpfc_vmid_vport_cleanup(), the
teardown helper called from lpfc_cleanup(), frees qfpa_res,
vmid_priority.vmid_range and vmid, but not vmid_priority_range. The only
bitmap_free() of the field is on the lpfc_create_port() failure path,
which runs before the vport is registered.

As a result the bitmap is leaked for every vport that had VMID enabled
when it is deleted, or when the driver is unbound or unloaded. Repeated
NPIV vport create/delete cycles accumulate the leak.

Free the bitmap in lpfc_vmid_vport_cleanup() and clear the pointer like
the neighbouring fields.

Fixes: 5e633302ace1 ("scsi: lpfc: vmid: Add support for VMID in mailbox command")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    lpfc_create_port() -> lpfc_vmid_res_alloc() allocates vport->vmid_priority_range
    (lpfc_init.c:4659) when cfg_vmid_app_header/priority tagging is enabled. Teardown:
    destroy_port() -> lpfc_cleanup() -> lpfc_vmid_vport_cleanup() (lpfc_init.c:3065,
    lpfc_scsi.c:5476) frees the other three VMID buffers but not this one; the only other
    bitmap_free() is the create_port error path (lpfc_init.c:4861). Every vport delete,
    unbind or unload with VMID enabled loses the bitmap.
    
    Similar fixes:
    - dc8e483f684a scsi: lpfc: Fix memory leak in lpfc_create_port() (same VMID allocations, unwinding of the same buffers on another path)
 
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/lpfc/lpfc_scsi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/lpfc/lpfc_scsi.c b/drivers/scsi/lpfc/lpfc_scsi.c
index 3f39cc065029..d0f5d771b24c 100644
--- a/drivers/scsi/lpfc/lpfc_scsi.c
+++ b/drivers/scsi/lpfc/lpfc_scsi.c
@@ -5484,6 +5484,7 @@ void lpfc_vmid_vport_cleanup(struct lpfc_vport *vport)
 	kfree(vport->qfpa_res);
 	kfree(vport->vmid_priority.vmid_range);
 	kfree(vport->vmid);
+	bitmap_free(vport->vmid_priority_range);
 
 	if (!hash_empty(vport->hash_table))
 		hash_for_each(vport->hash_table, bucket, cur, hnode)
@@ -5492,6 +5493,7 @@ void lpfc_vmid_vport_cleanup(struct lpfc_vport *vport)
 	vport->qfpa_res = NULL;
 	vport->vmid_priority.vmid_range = NULL;
 	vport->vmid = NULL;
+	vport->vmid_priority_range = NULL;
 	vport->cur_vmid_cnt = 0;
 }
 
-- 
2.43.0

