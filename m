Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012672;
	b=OAWrIq4lxQC0nkon3voaVoukV35XuKdZV7n79W+CBK8fea/mZ7bKnPE5KmUzqe8PFPaU
	 eILC/jIL9oY03/rfo081tDRx0DqVl+1C6wJOMwgvmH6zYfWunNpbMssUqDdrsypdFbrk6
	 UgPjI6Kgx0JorfH2xXxscRMJrBDD0TSDTARU/cq8sUlpRVoadJfub3HrZziTBghD5+Iew
	 0Y9Q2+pS7pJ7jOs2jfABOIrp1UswCdswB3P13TbB93PIH4rZjSEmarch3g7nyOi41BOHL
	 UaUESqsSeX0twi58jQWhPWG2i8jVFc17zWYyb797F/YGrtPhJPjIZtpBm/U0deU7Iqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=z574fPOUH93LS6agf606sQvm2OM9D78+OxBX73XQBto=;
	b=vL3/sM3kIKeW/UYCe1DBfXVJwiRmn7iJ5DOZX6XSw+bXa+Q34fG/GywdUtYS5iHXrKSD
	 0XoBkBtxmDUsVtqvK2+XeniDdZZQfHPokP7cgVh8dIvHTkgaB+dm+J0dktEd6QyuiAesc
	 EVXAx2woDrYQt8/dWkBLxvk4IDb/OQr/lT+0su9N77dEN2sGwhvhrp+o0xFkFXgb76kNp
	 FCZeHEY4+c8RB8nx9vxbTCSex90w1CeWYB8vjNQsxxgF6A+0tq5poPvW/ykaHFtO5oV5x
	 AVXkbYnqTGmBXyleoYGCmVItS7O7IoNdQ7GK+evPB60yFmYDjmBtHESqgIGwoucpPoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQyFYiT+;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04580606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04580606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQyFYiT+
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d03109f4cso1718458eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012671; x=1798617471; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z574fPOUH93LS6agf606sQvm2OM9D78+OxBX73XQBto=;
        b=HQyFYiT+rcYsvuc9pDxoVEBM0UNGqtydwjFf/iURvKaH0SZIHyRfrY08uZN4jMm6eH
         Q3HDk7oW39dlOjsSU/Jv34DBf6eCcMGUYeZNo3V38dryeILH0zvyd60c893LjeeK5U3g
         HWHtIYCGHqSnKxT/qGWLKo8Gkr3EkwuyIBkNaxAQfu2GBQg8xfrqAl6X0TIbaTkJo3UV
         X5z4jZZhbrQMTpAJ0D8wJIEvkXeIqngj3EGKRiUE8wj+z49rOWMjKUXfgzkDcVC8u1Mz
         n26bVHQmv3XTM3Tm49Xd9TlPML8bLwizP0CRp3r20KvZo7Z6LzzqreeUI8Su6dUGOPe4
         NI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012671; x=1798617471;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z574fPOUH93LS6agf606sQvm2OM9D78+OxBX73XQBto=;
        b=t1uDmaRRCsllQtLoAKeTtCzlwNQMeW8OyKusnbVhgEFQGMM4WN+ynYheUZpVueIQ+2
         90QlMenTCYtKpG+Ja5TpYn5lGEYBu1+Xmtq0ZbOLKgSzGDlJAxftYcXTcjVE1yI6sbXH
         CTfg8MfCrouuhk09KwASkuXud3caoQlrsil5z+o7Yl9vQnIbXnE6/eP+2kAzkLy6mHBb
         7tcH1RnWjOtBncXDll4qnu5bkNXZI0uYbY+9z6IoVn3MgCV12uUZ/l9mQ5P1DAKJkfnP
         nRQC5XssnW70ls8dJYF9zdOPdGYySItemC8dcYiq6S2PDhvzOeQdIr9aFkTkyviOO3KB
         hTng==
X-Forwarded-Encrypted: i=1; AL+hErG/h3Xo0CNgRLMVKgZEQh4yWv7j9wJ1i7oPX6aLE++XP949JuZ+wpZbGAmk0NajOhi6afjPBH7T3QQsK7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuQmoMRUecyWDOWcjk/aUJrigpTRDJRg52GpLtXHvKiPXsw0Ha
	vS5ErYl9Ia3ANHkEYtN/BiTPSpFkXYt0TSTy073cMOuNzPNavdKQs9/7vKl0tA==
X-Gm-Gg: AZFdTZc04XcMQTTOv1AelZHmw5n0aTnCOK+OI1ULuSuP0grWfcRQhe8fu40U0UN2uig
	MYqprx62aVm8GDsEAd23QTeiLhL5/Lj534rF6Bqdcwih4tCIdYEnBn+/keZNv4g/sf+qgJEM0b9
	Idukq7Fz8AMhY8yRa51lv3zwQglhCjUI431dAvNIT8ddjJNZFw6+o3F+0zUvu2nlD73u4GgQu99
	XekegNqOSvjnls5JeEhS1Y/XAslb5yfJlELNVkrmLepsVwIoJKtKdqegKJq+gWDPvecA3qG5Cdx
	QBccFwk1bujHu3rdxRyRjOgEUuLfvUayXPeR0YN31A8sYJ3CoDiqj5Djrrmdx3u8UD/g5Ebpp42
	MN/qozKV0C5Ezb4FyQjzfhfX4zE//tsI5LsFC4f2FsRopZIKZbIarmpPdbwYCzB/hod+hc43FeZ
	Byq7SYnhB7Pn2WhpiU2q2P29UJ8kW3Zgp8bkgnz0x3kec2swJsNcoZjl0BtpnKqJcXz159mutyY
	/UD3Z2dtcx87Lqd/6ZHBjPv8U8LsR6328a90I/5B6yEMGivH5Pjs24rR/i0WTlz+ykj4tfxiEDe
	rATzgQfOi6nLb7o4Fds8oWcoqyRK7hJX6HVdlaYKn4FZ86C7jCWr+nKP0cekMA==
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr7315542eec.2.1798012671085;
        Tue, 22 Dec 2026 23:57:51 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm40067350eec.14.2026.12.22.23.57.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:57:50 -0800 (PST)
Subject: [PATCH] scsi: be2iscsi: Fix memory leak on beiscsi_enable_port() IRQ
 failure
From: Alex Guo <alexguo1023@gmail.com>
To: Ketan Mukadam <ketan.mukadam@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:57:46 +0000
Message-ID: <179801266651.3142210.6155767892438769334@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

beiscsi_enable_port() calls beiscsi_init_port(), which allocates the
io/eh SGL handle arrays, ep_array, conn_table and the CID tables. These
are only released by beiscsi_cleanup_port(). If beiscsi_init_irqs() then
fails, the cleanup_port error path calls only hwi_cleanup_port() and
leaves them allocated.

BEISCSI_HBA_ONLINE is not set on this path, so a later
beiscsi_disable_port() returns early without calling
beiscsi_cleanup_port() either, and a retry of beiscsi_enable_port()
overwrites the pointers. The allocations are leaked.

Call beiscsi_cleanup_port() after hwi_cleanup_port() on the error path,
the same way beiscsi_disable_port() tears the port down.

Fixes: d1d5ca887c0e ("scsi: be2iscsi: Add TPE recovery feature")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - 4e2bdf7a2b84 be2iscsi : Fix memory leak in the unload path (same driver, same missing beiscsi_cleanup_port-type release)
    - 0c88740dd207 be2iscsi: Fix memory leak in beiscsi_alloc_mem() (same driver, error-path leak of init allocations)
     
    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/be2iscsi/be_main.c.

 drivers/scsi/be2iscsi/be_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa8a5..c7c724df53db 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -5359,6 +5359,7 @@ static int beiscsi_enable_port(struct beiscsi_hba *phba)
 		irq_poll_disable(&pbe_eq->iopoll);
 	}
 	hwi_cleanup_port(phba);
+	beiscsi_cleanup_port(phba);
 
 disable_msix:
 	pci_free_irq_vectors(phba->pcidev);
-- 
2.43.0

