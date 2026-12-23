Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013753;
	b=SEc0N8HPDTlGGM+EPPT9TssPGRVexfk8T0j0B7PX0c9+EaidIHEP2piSqSs5yYhvDmoW
	 ph7Aml+FRbj3RYqDP7qfF/QXXNnkBCG9XSfkBpTMAo6kjLWgOSZMuBsyR/ClKZ7DfnBRU
	 19sdoW7YVA5HHVUDNRK6Smav9ZIF9QYbduDqauZX7y6BHOGmIyYOJpikx6OhArYG0SbI1
	 PVNUO+BMVqwS+JU902tQuNfBQccLgsb8yUrxDBOkFShJJYFnlSJAAQtaEtZR85gwQOAnU
	 HN6k8GA/Yuzf6gGv4HdDSZX2fhONdCHpFI6NhqPINoc17i7HhvgBS2xOzcHQsVjpbBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=8jDpCvskVrrInSHY66iiMV34TEL+qZWp/9NroAd5Ihc=;
	b=z0hpiZA81/2mZkGgRBJb8kDQ5kxfhbeMJobbQXU6i9QI57kCb7uMpto2BQucX2D1E+mS
	 /wlTBp6+JBWzK9l5bGUbmVuVU4OYumL55+sdb2fBxqvyk5EZhlsWmCf7zzX6WO1qY+PgR
	 Ok3Q3hQ7actdOo8fMSUDd8NkozLpJvYhOMK0X2ULhvBJOcFuW+8o7phB4QNcOF1G6A6fD
	 7Rm3AOFRNpk0wRoX/y/njMfrGtWTdLN4BAVj3rKZrpyXtCxelC0z5+TzZ7CGNtAszQ6/Z
	 159NGzGpfRBwEx8BO9QVfsPF5Q92RLugZl4+jCsfOjbf4esDXcHF4/LLEQxcJu3x+8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbDiZroh;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017FE606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017FE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbDiZroh
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1097616c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013752; x=1798618552; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jDpCvskVrrInSHY66iiMV34TEL+qZWp/9NroAd5Ihc=;
        b=BbDiZrohB3nvNVafUjKIUdJ4YtYREiWegfoTiLXGqACPVbf+Bg13SbfL/auCqLv7xE
         mFab891BQtJS5teEY+d8UeMdcL4oakxuWhkbGyzNYKMvJ+s67R89DLeW2hzla4Dd625B
         Xvg5HwgYGZqkAqBj1zkD5BD+TOCjleEUCDSs6klthE8dTnKPCvuGVCOUzY1+Qa57v7w1
         /T8ClqLowuPPMCHHhZKI4jnOm9V8imiqBinlq1OBo2+zdP0qR8wJfwAMLBYBlGVSdDfM
         utpUYjVbpK2JJf7at4j8dmPTHSEuvvQQogl7Z2RetsCaARWzTP/0rgDg9mA6phWkOBCr
         Osbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013752; x=1798618552;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8jDpCvskVrrInSHY66iiMV34TEL+qZWp/9NroAd5Ihc=;
        b=KfCXqFAob8ohtPYVJKjV49m38u/6Y/ndybxUYwwCs1T2G1R6N6i4dOp5GSnkZlBvRS
         ZWxz2y71UnCGjuA69y7V8Xy8l3YuhyZ0r59kU1knH+0PskhO9MEa1OJYg6FNtHKsf0Yn
         zQZQbeMmj3jhNiEbQcpJ+eLcRH2CV5KITzh2b/nxSb6zg9dwRxYkTLNuLW6Cc4tf1cul
         IDNNQOYL7dYDefWeXYaqLf73tZWB3c8NglGjSCBcL+31dGm497/y9J3DSTn/nPP9n9Y5
         /g1Y08ZH0RtKOzKWiG8XkbueOFHAwfxqNxRwHFU/eEvw8pzH63gVG80infqYwTewGekx
         Ln9A==
X-Forwarded-Encrypted: i=1; AL+hErFfFKEEBp89Cvbbi5gJIeX6NLOF3jhY9sE4ZVD4XQZoAphgEaEGKY328cA9CkE0rXKIMUhVtRI9fU8xAp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7pbf9k6HumfY3LGMy8+gG8s4fheix93mVNoedBicewkRsbwax
	9l5pcMy8D4UrLkYK44Jf0aB2i/HWL3VcKHuV0qBwWlOD+e2UAVmC6lBa
X-Gm-Gg: AZFdTZfR81vIAoR3Pb+9CL2ItIh9EVvZo3TLzEJlE8wftCrBxCYSGopXMeRa4cpSMwa
	m0HyGyBCH9Dl7Wu5oDAG0iGO3XKP9e64ATUU5hZN9ynUiQ3J8ZCBB1x0tbbPtQOClv+3ZFgmXJ/
	T1wYwWEQJHmthZFuFL8J+6k7CNYJhqnZvSPmYD0vJB1K5osNMafbQrKvxMsBg/10+Mj+EYT90ej
	MKLk8EeFSSuXwcn5JKMMKBcO8bIcnleWZthXfYsb45Fy4dNLhlfbmht3LNDLsp2Qc03qrbm55/K
	pKcyzE9i/+KB4mqZtoaBl8IHyy2OSt8MjLPoPRSB3HID1x/uLxp1G9bLXNmS5S77CZipfKeLEsj
	0uZ9FyJr3tWOLBCnkAHyoEFO6cwp9MmYEu5bYugmLzzn0A1tX5cLilsYLSscyzcz7mFiArCEIrh
	6VkH/MQUBVPoLFQt0guG47PFUBw1Wze8Wfos3eEV7No0OpCzsThokDKzOHZU1ifImpFEi/w6gEX
	ekyTXsZaeKE5I30gcNzDck42UYABlCrv8l0s/nmQ35uyxG9QnqJzBNIgQ3ybHPQqyo8yRl1bMK9
	SEyoQwXrBe5xroQqSMWJt9vkFUReGHEmc0iJVihi26nUu27CE344HGKB1d+2hw==
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr4077027c88.1.1798013751991;
        Wed, 23 Dec 2026 00:15:51 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm29103694c88.4.2026.12.23.00.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:15:51 -0800 (PST)
Subject: [PATCH] scsi: qla4xxx: Free saved_acb in qla4xxx_mem_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
 Manish Rangankar <mrangankar@marvell.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:15:45 +0000
Message-ID: <179801374531.3162511.7450072616346321423@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

qla4_84xx_config_acb() allocates ha->saved_acb when called with
ACB_CONFIG_DISABLE (internal loopback test on ISP8042) and frees it only
when called later with ACB_CONFIG_SET, which restores the ACB. If the
adapter is removed, or the module is unloaded, between the two calls,
the saved ACB is never restored and nothing else frees it, so the buffer
is leaked when the host is freed.

Free ha->saved_acb in qla4xxx_mem_free(), the common teardown helper
called from qla4xxx_free_adapter(), and clear the pointer.

Fixes: 7ab284c9fb8b ("[SCSI] qla4xxx: Implementation of ACB configuration during Loopback for ISP8042")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
   
    Similar fixes:
    - f65241e7294e qla4xxx: Fix memory leak for ha->saved_acb (same field; moved the free to the exit path of qla4_84xx_config_acb)
    - 7b963c055570 qla4xxx: Fix memory leak in func qla4_84xx_config_acb() (same function, same buffer lifetime)
    
    Not done: no reproducer; not run on hardware.

    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/qla4xxx/ql4_os.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/qla4xxx/ql4_os.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/scsi/qla4xxx/ql4_os.c b/drivers/scsi/qla4xxx/ql4_os.c
index c9d9fc7c81fb..7b7c950ebcdb 100644
--- a/drivers/scsi/qla4xxx/ql4_os.c
+++ b/drivers/scsi/qla4xxx/ql4_os.c
@@ -4224,6 +4224,9 @@ static void qla4xxx_mem_free(struct scsi_qla_host *ha)
 
 	vfree(ha->reset_tmplt.buff);
 
+	kfree(ha->saved_acb);
+	ha->saved_acb = NULL;
+
 	pci_release_regions(ha->pdev);
 }
 
-- 
2.43.0

