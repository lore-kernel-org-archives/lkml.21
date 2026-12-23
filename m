Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013077;
	b=s/sau1CnB8TwNrNWkUFoUb1tGGGiBCo+qFD9snD15hk0c0oiPybATJ/VKKnxAPFj4S0O
	 40PZl6yxgkDVmen7lcbfpA21WvTYMVjEmAe8IGkwlwHkbmIOjU5THI+jJ1vmFJEzqVBgH
	 dfTNrS+MIvM+/z7/vtVon9Dpt/WCKAROuZ/kTOu7cT8nFO+i5gJvxJR2ksYCwlVP0hRNQ
	 eP0tX9Y/tjCIaFH+fii4b08cVTUdh6soPwcVlCQCv5T9QH+GSEVbxsXj/8+nPhPC1A3HQ
	 q+AJ8/ylpUiB2XnIveCCjRuRdDHe6JW6pimKeUvjqgOHdMkimHf1/sbuyIDa/Q5lVUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=PXDGfoe7zLGy3c3KuqnFq7g8EOeZ801EfTVzV1eM/YY=;
	b=R7j5aVR7+w3r8fEVJdkRKE+rj3SDHiFC1uyJWnbUTyWDZfdm6EgQdFiVkZPfIt2aowth
	 qeLDDIaGqQWQBFTk9VAY96hnvwJ46pxVI3K0zCvAFjS8HOsGGxn6Mweb9K8FgMkkMuuP/
	 dTB2foNgpxhyTHdN7O7s47QG3qU+on9am2BD7fQakhoNY7WwReZvDjGcM7HK7mVx232hr
	 YlylWy2k2OKiuFUqgOT8l5wXlrKmTO1EwAEEbcG9k99v6k14mDObJGRcsmm9dD3we0fvz
	 AzTvwfKbLJHsP1OF1skyH08Fj8fEej2VanBEv0bUctlf19ow15tIdJSyfr/TF3nOjLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPjAvOWV;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EA2606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPjAvOWV
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so2580918eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013076; x=1798617876; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PXDGfoe7zLGy3c3KuqnFq7g8EOeZ801EfTVzV1eM/YY=;
        b=mPjAvOWV9e09P17UlygmF/eG41b3w3ub96zW2VWdQFOK+u2PxASnmc+cNUVQoQQ33d
         y/apCdM4C5fErQHIG2/PeH0s3izLEb+ME63ckrkf41rZdwURAdrZEi6iNNxGUfDy4j64
         Rg7lQPjwrbeCPmU+woaQkIIMJNqn/4zlghM3Fm2SpgxBRSoDTQ8rovmHvZ7ZqxP9fylH
         J8xZtEFKHs58cIcO7Ug5QIHLzbqyMOZ0MQREMuc7hwjzE/NzMG0nDASK8/vpA0l0g5bh
         5qdCaN2uquxt4sUTMoZdDJrpglAiDbjlNOFFsjwW2TwmWUqXlTbZt4FB+8zEHSB0tlWN
         fU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013076; x=1798617876;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PXDGfoe7zLGy3c3KuqnFq7g8EOeZ801EfTVzV1eM/YY=;
        b=jFiSlflqSb0YzTjdvBnVAL8hV/byzwLceerkS2WHCrtXw24W4lR7ySAQTYbbDDYXw5
         d647E8+WYdt5x6vPHP2QoOgjnfL1xlIGVvOc8d7ENHtphk/i4c7cV1VmykBnaLCOspSF
         cmnAwgyR5OdpNgVTUeThb7XxgQ6+/wgZltKtrEM4yJ7dRTwClIiEvVodfHMrfyx++sdY
         TRuk5p5LY0hCR3V6Au3B9iKHF9qnheugQRk2o/r+4GV49bEO9f7mjNEncxd/yzKrDs5I
         APZHDHWTeXtkXh6c7qxWurVI8elUF7yGrKysX0+85eqex+HuR/cpc2pu2b+PCL/8Opco
         LGkQ==
X-Forwarded-Encrypted: i=1; AL+hErE3kLNdS+3E1BJQankK4bqYkLOkf6owtQWTxfX+aDGPHgT6jY2JbSNEnkysb/9ipeRy/YeyAZS67y6voJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXI7ncbi7xZdy4Fwq0f2LAZgLd811RJ+e2OmqXVswOtzMut50V
	ZVvPDa4f65bW91s95aLVodTzUDXpNcFz8U7E71uE9wUfqNB3SptgH1Fu
X-Gm-Gg: AZFdTZeqR+ieuHFpXBrpSd0oqs1xVvBtXCxZ1cxKedBnAN6mRMeEF0duQe2CLH9864R
	IaWIzM7xjWd4X5NcNf8H43PCMnu0lw6DI/PN8fhGHPHrNhiV2GGvJgSYNJKCt3j0eTYHxgCYOyR
	gpT1BJh9sC2I10F+5Gd7kGZ8pm99tchoD7gAdd/hfn9LzFbbyTYpqd8g8kGEuE4esLAy8xEj6su
	Ml4Nb5/BeLYHU2lKsntfHBS4FWQPuaYiLPKxS5zv39TkImdoEZS980hxqM6qfMyGNWexIMnM9NF
	MI/BH0tAlY1fwhiTOj2sHVojrq3tawm3XlpPTKVYD9eYFmfRccYRGRxlbSGJ0yMJbvBgng4CPCH
	sCq4wc8BW/hDMLWKwgiPrw4jKkDCD/m2A/+PvixlqrdocICPW+1lqnq9ShUph21lKQitAfDSibF
	VFHqqk3Py+fm9Dmxhz/KulHYVQl6ce5cy1eMQGnuLxj7lDCxzo5I8zYyQwTpWnd2ygbPGQh+sL4
	2Kt3NXYheB1u0tGuRBbXoXo8Y2j5xjIPt8JW0Y7Ij4iwF3DgFoW1BNn9Z0MLMvPkCfBUyhe8kmm
	ebKuYKDRWbUrol2/TDjWJm64CbqPZNLeNYkB6wW0ezkJlkbC02bttRbp6EaKcA==
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr6584227eec.5.1798013076076;
        Wed, 23 Dec 2026 00:04:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm1757085eec.28.2026.12.23.00.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:04:35 -0800 (PST)
Subject: [PATCH] scsi: esas2r: Free the firmware buffer in
 esas2r_kill_adapter()
From: Alex Guo <alexguo1023@gmail.com>
To: Bradley Grove <linuxdrivers@attotech.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:04:31 +0000
Message-ID: <179801307160.3150435.1906067656989953342@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

allocate_fw_buffers() in esas2r_ioctl.c allocates a coherent DMA buffer
in a->firmware.data when a firmware upload or download starts. The
buffer is freed by free_fw_buffers() only when the transfer completes or
the next transfer starts. If a user writes only part of an image, or
stops reading early, the buffer stays allocated, and the comment in
esas2r_write_fw() already notes this.

esas2r_kill_adapter() frees the other DMA buffers of the adapter
(ioctl buffer, vda_buffer, fs_api_buffer, uncached area) but not
a->firmware.data. If the adapter is unbound or the module is unloaded
after a partial firmware transfer, the buffer (up to 1 MB) is leaked.

Free a->firmware.data in esas2r_kill_adapter(), next to the other DMA
buffers, using the same call as free_fw_buffers().

Fixes: 26780d9e12ed ("[SCSI] esas2r: ATTO Technology ExpressSAS 6G SAS/SATA RAID Adapter Driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing release in the free path)
     
    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/esas2r/esas2r_init.c.

 drivers/scsi/esas2r/esas2r_init.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/scsi/esas2r/esas2r_init.c b/drivers/scsi/esas2r/esas2r_init.c
index 0a35f1953768..7f9299d246ae 100644
--- a/drivers/scsi/esas2r/esas2r_init.c
+++ b/drivers/scsi/esas2r/esas2r_init.c
@@ -571,6 +571,13 @@ void esas2r_kill_adapter(int i)
 					  (dma_addr_t)a->ppfs_api_buffer);
 			a->fs_api_buffer = NULL;
 		}
+		if (a->firmware.data) {
+			dma_free_coherent(&a->pcid->dev,
+					  (size_t)a->firmware.orig_len,
+					  a->firmware.data,
+					  (dma_addr_t)a->firmware.phys);
+			a->firmware.data = NULL;
+		}
 
 		kfree(a->local_atto_ioctl);
 		a->local_atto_ioctl = NULL;
-- 
2.43.0

