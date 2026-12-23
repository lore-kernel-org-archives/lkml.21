Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028217;
	b=Q86WflDIb+Xw5LjgRnpIoY4oBDMVmRCKZyHdZTBrI1TelbW807TyJ5ddI1mUKC+ubaTM
	 uKgQuRzFbpxRh7odqTnazHgYMHN257MySsjiMCm5H5dKnxENPaG3W144bdn9LjqF1VDZ4
	 AHGGagucn0uY+iUgr7lmOHFm+mt7OzLeCw8gqzotxnaUrHixmUq3o8dmozoBAQJxJymeT
	 nP/VqApQc2rwJzatZQxNAlm4wg7urKKCSoJqTtpsvJRm4HsHXMhTglLE7rDZBV8Waqagx
	 uLwObuxGh552nX1ivBxntJeYznXGZpwFL9MvH88J+sztf0SheeGfpTw15kjdI1MR2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=SHUYTWMLV4ViSnjU+/Z5Kp6UXv0EWAHOe3tIrNN62uA=;
	b=p53ITMBSiamlEEbDy9VimTVdS3AY/n90DT4Vflv5Oc+OddladB17GAHQjyjFu4/yWI7V
	 fiuudsYHPXqNPz86MZiIGg/9pA+n5sdJ4N2PWu5zO4vYtKVjAMw+LlEh0oTeNfo9VvfWr
	 pnr1H7d6ZPIAdwsK9CN4nVGYP8wXEP0fTjkEB6N9jE+pUfUsyVBfsPQfN+pMvI+9xK05l
	 OTvs5Rs9gIgTpmc2UfyxFQ4s7vxFiZQzafTAu1qhlFkaXZwpldsp+OZ1pf4kH4bLE6/Kq
	 hXj52SslZ/hgOwRFksfr6WxfRs10nmyzAl8D9QKcSnNGgVWP1w8qRwjwPos5TD6ZTrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NocGe9pB;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC27606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC27606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NocGe9pB
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b586179dso1059301a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028216; x=1798633016; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHUYTWMLV4ViSnjU+/Z5Kp6UXv0EWAHOe3tIrNN62uA=;
        b=NocGe9pB1FJ2fsTLdG6pPZUlA0q00SsMJ+vbbvK/wy/rif1jHL9MUKfUc8pAU9Pklb
         O3vSL2TABPyhE1xaG7OhO9urJgPkVrnWvRYDUS1EX69zuV4tPZuCNd9K4P0u3x51At7y
         GmYQ2wPXGmpd5ww5KGDLyPtoAFzOj+8imy4gGww0qh5VgD3IWTH9KFJcjE2YrNsRklmC
         4toypnrvdsDMgkgdn4rLiHOEVowk/vTPVF7A4qJJtb2feR7q1tuqyY1WqWHoCf9BWSKw
         Ej/Sn7ASB5C1wbxekMQA+fsD0cean+JokVJXdVA/uFCRVR9aMU5kqgRGs0Op84TAlqYP
         y1Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028216; x=1798633016;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHUYTWMLV4ViSnjU+/Z5Kp6UXv0EWAHOe3tIrNN62uA=;
        b=BUr/bBhrJaTXzg+7ev6tUmAC76FONMFwDy3IBa0W4tKxXJeIiuhtxxVESeuXFC+lt7
         qnLnrRI0yCcFgKXlWLkGwzXwp/pU+y8NJyNBH8yntbk/ar7nQ4riNdst26tLQBWc8Za0
         731GjdJ+qVbMkmwYQLX73eUtxpxXs3rzmyh/T7VVQZwUGzcblM8cD63VS+SyaFOhuYI9
         Vx3j5BA9lB2yBRMBobM6MrKC1RICLIaHjO1q047LeaHiHXL8r6vX3UW/Z8W2qOuR2TBa
         QYNU7aU355XuuoNbHhcD5uQBo82IVXUHbdmjPJeQrMe3o8lPxMG7UfIrcIG+Txy8MRfn
         R6SA==
X-Forwarded-Encrypted: i=1; AL+hErGIcZROH2SVmwdIV9FTU2r5Lef3RXfGALwSS+g6dxS4cLe3IlYzVFS8t0CFAp7+B7UILqBYtpEGAdtr7QU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhRFxXQtGYrEO/+vLA5ycxYTCQSzXvSO2Hc8A8k+Ryh9bbZlXZ
	HHoGXVpD5m/qxs6lfOooqe2OVNO6iTM7u2Wqw7N8oJQ/ExoqMx0D0rE2
X-Gm-Gg: AZFdTZet/JyiCGIbrZa5FVKM8TFK+cxyfIrumClAwKFMS0YAbhSh3rg4SOq3QP/nuqC
	o36ZqCwVvpmcWO+4p5fZwwSf0LCd4tx2HqAP8GcxssSrd9dM1jsRZs/t95aUHwVgyK87L3OpsQV
	scGS5Pt469SUW3uiM3GLKJCiBcF3oPPW/cvGYqyScAbv0HqncaeW+uAXH8wDxKLfuURz4IC8yWh
	OPMo9zHPB/okcnlySjbKV2SR3GRPGGI6FBtUHTpnLmK8Hjs7ie1WDeg/VQjNU9NEJqy8dUo5gta
	GtSCLFjRwHvHIDYV480aSfnkeKJO1af9gn9RSPMFBKy2rOy+cVaXX6/xug3Jj9tYgNc7cIRt+4B
	utKFk5nzUN/Wei+mwlXRe6auTIJO4eWDws1cLcdOkgeRz+J0JBQZyHm43efX2sjNO0+A5qzonCp
	vChZV1EO2wFHKpvgpAN/29PY9dV+5N//xy4FEeGQMFmapN46XAq8HKdxkejlxgXiKzj67Kclt/H
	V4qn0D0feYLRh4WWYrPJGJkQPyIQWuajFZ1LHpB3KWYc01DpirMA+g0387TVv9WQqCVu6zDweyw
	t8nA6PNHGRu/Kxs4qVkbxyXlvduBKWEt+BwwT9lw6pJ0fuDjsVaNS04JI3KA3g==
X-Received: by 2002:a17:90b:314d:b0:3b8:84a7:d71a with SMTP id 98e67ed59e1d1-3bbbb4424d6mr2889115a91.15.1798028216001;
        Wed, 23 Dec 2026 04:16:56 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm16869836a91.14.2026.12.23.04.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:16:55 -0800 (PST)
Subject: [PATCH v2] scsi: esas2r: Free the firmware buffer in
 esas2r_kill_adapter()
From: Alex Guo <alexguo1023@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:16:51 +0000
Message-ID: <179802821124.3369736.18416661069806693501@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

allocate_fw_buffers() allocates a coherent DMA buffer in
a->firmware.data when a firmware upload or download starts. The buffer
is freed only when the transfer completes or the next transfer starts. If
a user writes only part of an image, or stops reading early, the buffer
stays allocated.

esas2r_kill_adapter() frees the other DMA buffers of the adapter but not
a->firmware.data. If the adapter is unbound or the module is unloaded
after a partial firmware transfer, the buffer is leaked.

Free it in esas2r_kill_adapter() after scsi_remove_host(). By then the
sysfs files have been removed, the adapter is no longer in
esas2r_adapters[], and its SCSI devices are gone. Make free_fw_buffers()
available outside esas2r_ioctl.c for this, and add the driver prefix to
its name.

Fixes: 26780d9e12ed ("[SCSI] esas2r: ATTO Technology ExpressSAS 6G SAS/SATA RAID Adapter Driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Free the buffer after scsi_remove_host() instead of before the adapter
      is taken out of esas2r_adapters[] (Sashiko review).
    - Reuse free_fw_buffers() instead of open-coding it (Sashiko review).
    - v1: https://lore.kernel.org/r/179801307160.3150435.1906067656989953342@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/esas2r/esas2r.h       | 1 +
 drivers/scsi/esas2r/esas2r_init.c  | 3 +++
 drivers/scsi/esas2r/esas2r_ioctl.c | 8 ++++----
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/esas2r/esas2r.h b/drivers/scsi/esas2r/esas2r.h
index a763edd05fe4..d06e5ad426aa 100644
--- a/drivers/scsi/esas2r/esas2r.h
+++ b/drivers/scsi/esas2r/esas2r.h
@@ -986,6 +986,7 @@ int esas2r_init_adapter(struct Scsi_Host *host, struct pci_dev *pcid,
 int esas2r_read_fw(struct esas2r_adapter *a, char *buf, long off, int count);
 int esas2r_write_fw(struct esas2r_adapter *a, const char *buf, long off,
 		    int count);
+void esas2r_free_fw_buffers(struct esas2r_adapter *a);
 int esas2r_read_vda(struct esas2r_adapter *a, char *buf, long off, int count);
 int esas2r_write_vda(struct esas2r_adapter *a, const char *buf, long off,
 		     int count);
diff --git a/drivers/scsi/esas2r/esas2r_init.c b/drivers/scsi/esas2r/esas2r_init.c
index 0a35f1953768..09f477dfe924 100644
--- a/drivers/scsi/esas2r/esas2r_init.c
+++ b/drivers/scsi/esas2r/esas2r_init.c
@@ -630,6 +630,9 @@ void esas2r_kill_adapter(int i)
 
 			scsi_remove_host(a->host);
 
+			/* The sysfs files and SCSI devices are gone by now */
+			esas2r_free_fw_buffers(a);
+
 			esas2r_log_dev(ESAS2R_LOG_INFO,
 				       &(a->host->shost_gendev),
 				       "scsi_host_put() called");
diff --git a/drivers/scsi/esas2r/esas2r_ioctl.c b/drivers/scsi/esas2r/esas2r_ioctl.c
index 3f7c1d131ec3..d3715fa0a171 100644
--- a/drivers/scsi/esas2r/esas2r_ioctl.c
+++ b/drivers/scsi/esas2r/esas2r_ioctl.c
@@ -1525,7 +1525,7 @@ int esas2r_ioctl(struct scsi_device *sd, unsigned int cmd, void __user *arg)
 	return esas2r_ioctl_handler(sd->host->hostdata, cmd, arg);
 }
 
-static void free_fw_buffers(struct esas2r_adapter *a)
+void esas2r_free_fw_buffers(struct esas2r_adapter *a)
 {
 	if (a->firmware.data) {
 		dma_free_coherent(&a->pcid->dev,
@@ -1539,7 +1539,7 @@ static void free_fw_buffers(struct esas2r_adapter *a)
 
 static int allocate_fw_buffers(struct esas2r_adapter *a, u32 length)
 {
-	free_fw_buffers(a);
+	esas2r_free_fw_buffers(a);
 
 	a->firmware.orig_len = length;
 
@@ -1634,7 +1634,7 @@ int esas2r_read_fw(struct esas2r_adapter *a, char *buf, long off, int count)
 		if (length <= off + count) {
 			esas2r_debug("esas2r_read_fw: freeing buffer!");
 
-			free_fw_buffers(a);
+			esas2r_free_fw_buffers(a);
 		}
 
 		return count;
@@ -1790,7 +1790,7 @@ int esas2r_write_fw(struct esas2r_adapter *a, const char *buf, long off,
 			 * that writes a shorter buffer than it claims, and the
 			 * copyin fails.
 			 */
-			free_fw_buffers(a);
+			esas2r_free_fw_buffers(a);
 		}
 	}
 
-- 
2.43.0

