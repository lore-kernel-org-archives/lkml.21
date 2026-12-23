Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028257;
	b=Yk2H9JvUnJEDVP+rTByAqG34G7KFp/47TQrFLILn02YPpl6N10qPArm+wsinhnJvqIms
	 SnD3y4KcSkBM9fM9o4k9p5OPjsu3diNWKVbYf1YOkWIEskrRaQMlMAfgHVcvSEAuOt2n5
	 Bog0zyFjI9Ca+V3tP9ZL1cK0I7V/ZorUuIyg0vcvF4pgZRCX6gjYUemeRHYoPyKyfIbYR
	 1cpHs6sTn+jTju32pdxtlfboXSK4Fzj+wKSuWULsMvtT2Wuev3As9wd181ouYCWgVnbJd
	 6RdtlJU5ufWwuohjwtzF4lTvkzaeCBPm2FaVaev8iaYiJZuFoRu6D7hJUbC1iKHzOCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=7uP9HRRhMw2WnJk9y1mlTKPj90T8HhC7S1I5Pa9PeFE=;
	b=kJAqxeQAyr1TqJJp+uopuOqOury7CvuEQacNq+NLc+IMeDLl4CimEPi5paaf3jrcn/u2
	 euy8bAgj24UWJUifUp8WZRwN/rkHdLrq7OZB/pvZqgVRGCqUxCPsR8fZ+YtQ6MNTP51z8
	 EuqQvTKaXIOiJXaC8Z1SDKo/Jb5ZAyGbxwJxptl3/VJzYgu4qwpNC6fhG+A8RBUXnNZ0S
	 JK2TyywQwK8PsGMrvrXBOpG5JRwEmnvJWM5vsum8w2/1uoJ1AwEagOvgMe2UiBAXs63W4
	 4yl/JREzVZvJt5sI2xHPbiyjuyCLHWCvW0DQMDr9U+hH/SujoXuXphFiiuOFpAcK8GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECiPbmq1;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FEA606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5FEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECiPbmq1
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f720af013eso12299355ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028256; x=1798633056; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7uP9HRRhMw2WnJk9y1mlTKPj90T8HhC7S1I5Pa9PeFE=;
        b=ECiPbmq1ABeeJPwaag0wsZOiOzRntUuecWorN0X3ItJkg3b2Unc8MBfwac23Vi0FjQ
         +OQt4Q6oWzSjNcjv7gKFLDEX48jHRQxECkPdotG0gWu7+K+d8/heMdAley/gJcpLcjUd
         JhIq7MOaICu19u0y53SlqwURt7tB/O8k8K4CCn5tRs6ZqKuzrf+0nmmeRvM28bOf8c6n
         5/rF2cKoDvei+0+koEeMISS7PBbco+2Mx1muMIR3fSz1L+SpHTdnZOPYJtwh+CvZm4LX
         Ld3U4QwARf2+HFzR/ITvIgW63I5jX5mdh6aYIXbzAYu6ANDGXasffZirMSzL5eVvLGzI
         HPUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028256; x=1798633056;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7uP9HRRhMw2WnJk9y1mlTKPj90T8HhC7S1I5Pa9PeFE=;
        b=cP/vT6xOQJ1wrfxtcapvQX3U96ozdNWfuxDXlmGgWK5cH9qcZlgDZFgwWAurLwUoTZ
         f67IZOJXurqhD18TZ7GuZTaWQUD+wztAsF1E2Hg8UB54RLUTJb8kB/YLQC9BjjlD7gpg
         Dj1Pj8z2+bXZA5flG1Pl97K1hRztN5U1ToaBfHb5ldklc+1In3GxG+9vpXY2nn6E+svh
         69Wskj9Dz5AGON0vehD7z15TBEMRT/5v2C6Yv2OVACwIWo8beNDcqI0y1zMz4xueagr9
         sRdPkps9YYgwrAY79Fc7TF1KmJPtUEr646OlO/3Y3MuhsVUQPaGVfDtUNYIPub3KcKmh
         M4Gg==
X-Forwarded-Encrypted: i=1; AL+hErHrci2un5UkIYPe6zBl4tvjq1gYKo5TKW6I3frYrY5etOfzfWxT+yh4egFZjTsGndtVptRBh82ZIg+B6Sk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWf6CYm8MbXXZgRaPHWTfBDQDX3GW7MVwjd2RsY8TqY7hasjRO
	5iDEmnwxIbORTC+vhhw+ezhNK3iQy/hgktXzzB1B7MHObgxFlanhefgi
X-Gm-Gg: AZFdTZfnpbgdHwazs3wofDZjNED8AhSnGqDctuWA/l1oN+fkCBTKD4nmrtNhMbu3xb9
	mgOz+cL6mwuxe92QHmt2QdGCNd2kz3wAnOtBZlhliG02cd+61D7in6pZBw5n9CTgPaKzadFpzqz
	jv6ciXumgPozNhTCZ4v0tE25hpL7dPcBLDNqdp0xoimutG7YllJkwoedVBxjOTBVcHXziQM6XfR
	d9GSLpYYDLqbM4i7IIF1OgmlY/9FvvUZ7ZVc1FEUTIqYSn2rBMIUDxLPqt+EM+wVl/wekO+Cg1e
	xvpUqiVuhjhpbTB29Bs0m7WZH/xQdbGyJ5TA4UFzDinjd/mEV+aGRz6ZHf3C0fadUEzpyxsbVBd
	Mxyq6qK7GW72q9QX36mveB+9+bPITP8K1AMGObdWn0Yl7MZDsPYIFztRokzdtl0IQlmawfg+Zpi
	yMzJvqn3opGPT55GbSxsAuOPUkYijpOIXfyy4G2n1aI5Whdss0q34ez8i2V4IZJl5anGcEz6CyK
	PKFTmRG8BNSuZqnY6+LT6dnDYyknRzBM3FJ/vGU39TAiH9tSDBR2hL5TfpQym53MCmyCYD1tPoZ
	WU1pU1We7avA/lMIs3cOFFsuUm9BpKGa9ga1Alk0ZslxyPQUlK1D2w2HG+tHqw==
X-Received: by 2002:a17:902:d484:b0:2f5:63ca:fd98 with SMTP id d9443c01a7336-2f772266cd0mr43929305ad.65.1798028256144;
        Wed, 23 Dec 2026 04:17:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50dc98sm92582695ad.42.2026.12.23.04.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:17:35 -0800 (PST)
Subject: [PATCH v2] scsi: lpfc: Free vmid_priority_range when a vport is
 removed
From: Alex Guo <alexguo1023@gmail.com>
To: Paul Ely <paul.ely@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:17:32 +0000
Message-ID: <179802825210.3373102.13759231852035989493@gmail.com>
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

lpfc_vmid_vport_cleanup() is too early to free it. It runs at the start
of lpfc_cleanup(), when a QFPA ELS command may still be outstanding, and
lpfc_cmpl_els_qfpa() writes to the bitmap without checking it. Free it
where the driver drops its last use of the vport instead: right before
scsi_host_put() in the two PCI remove functions and in
lpfc_vport_delete(), and in destroy_port() for the error paths that never
brought the port up.

Fixes: 5e633302ace1 ("scsi: lpfc: vmid: Add support for VMID in mailbox command")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Free the bitmap at the end of the vport removal instead of in
      lpfc_vmid_vport_cleanup(), where an ELS completion could still use it
      (Sashiko review).
    - v1: https://lore.kernel.org/r/179801259878.3140591.18386061914640511154@gmail.com
    
    QFPA is only issued for the physical port (LPFC_VMID_ISSUE_QFPA is set in
    lpfc_cmpl_els_flogi()). For that port the worker thread and the
    interrupts are stopped before the bitmap is freed.
    
    Similar fixes:
    - dc8e483f684a scsi: lpfc: Fix memory leak in lpfc_create_port() (same VMID allocations, on the create error path)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/lpfc/lpfc_init.c  | 5 +++++
 drivers/scsi/lpfc/lpfc_vport.c | 1 +
 2 files changed, 6 insertions(+)

diff --git a/drivers/scsi/lpfc/lpfc_init.c b/drivers/scsi/lpfc/lpfc_init.c
index 6df5f4e7c5d6..771cbf9b5fea 100644
--- a/drivers/scsi/lpfc/lpfc_init.c
+++ b/drivers/scsi/lpfc/lpfc_init.c
@@ -4887,6 +4887,7 @@ destroy_port(struct lpfc_vport *vport)
 	spin_unlock_irq(&phba->port_list_lock);
 
 	lpfc_cleanup(vport);
+	bitmap_free(vport->vmid_priority_range);
 	return;
 }
 
@@ -14111,6 +14112,7 @@ lpfc_pci_remove_one_s3(struct pci_dev *pdev)
 	/* Disable interrupt */
 	lpfc_sli_disable_intr(phba);
 
+	bitmap_free(vport->vmid_priority_range);
 	scsi_host_put(shost);
 
 	/*
@@ -14970,6 +14972,9 @@ lpfc_pci_remove_one_s4(struct pci_dev *pdev)
 	/* Unmap adapter Control and Doorbell registers */
 	lpfc_sli4_pci_mem_unset(phba);
 
+	/* The worker thread and the ELS completions are stopped by now */
+	bitmap_free(vport->vmid_priority_range);
+
 	/* Release PCI resources and disable device's PCI function */
 	scsi_host_put(shost);
 	lpfc_disable_pci_dev(phba);
diff --git a/drivers/scsi/lpfc/lpfc_vport.c b/drivers/scsi/lpfc/lpfc_vport.c
index f4eadc1028a9..0a36ae793ec5 100644
--- a/drivers/scsi/lpfc/lpfc_vport.c
+++ b/drivers/scsi/lpfc/lpfc_vport.c
@@ -777,6 +777,7 @@ lpfc_vport_delete(struct fc_vport *fc_vport)
 	spin_unlock_irq(&phba->port_list_lock);
 	lpfc_printf_vlog(vport, KERN_ERR, LOG_VPORT,
 			 "1828 Vport Deleted.\n");
+	bitmap_free(vport->vmid_priority_range);
 	scsi_host_put(shost);
 	return VPORT_OK;
 }
-- 
2.43.0

