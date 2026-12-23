Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012722;
	b=KLmHZWQnLIjoBiNTSDYK7Jzu7EdBNWv/lcj5cP4s7s0klHBOp5owZ7VDRBBh5c4caswd
	 1SC99Td5SLse1OWp9bO+VQ7TUdNLvohWS0q0D50gTnirBtaswEKH/CYogBWAqHeYAqN8b
	 rXIOhcxlLX6jz3WIpEptmzTTq9GRqwIYfPSGTwb9c9ZkxZoPeAsF6gkfwvrMiOsBfjqDY
	 x99iYCJYOKuxKtYRtgMt2/BSpVLQ1SLWWBdXQdNHLbBOxMOLw5F4xD4qeTA97353fUORL
	 a6Cq8dLeqqK4b8ycjofg8av4/h8/K6T0nn2mEGGMyofxLWuv4KbdLSYNK8j6cz4n8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=X8fAoOGa2CPXiSB0FJPzQvvN7+AbrnZwjXu1Dkzrsa4=;
	b=OoPEGsFoRzkvoH4c9A7oV32NYiDBo5fEPoiA/60x8CvIl2zbRmDP5rOaMh1oNMVZt3me
	 PKR1SATR8jilvbedPQHfQzcHszQKBKxfsv869OpB4El7nbYiestPrWpSD5jMVf01ZdD89
	 HxA8mOtAR/xubhEzjarlBJGnOtgJaBYr8OolcKRYIi/33B2wPjZSjo+v+h7R3z9NuNCg4
	 8D/VWuOpMJwQB0lenXhmkA5CB8f7yEoUXNQgIxBvKBxKs1rjbfQ46kaNuZxK9IKR03IWf
	 FCbBr7iW/lXngpS2m/bhriEvcsBEjkW8HFat8yH/+Vt5vLoXdZG2Gb1T2WP7joLMOpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/AzipYm";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83CF606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/AzipYm
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so2573405eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012721; x=1798617521; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8fAoOGa2CPXiSB0FJPzQvvN7+AbrnZwjXu1Dkzrsa4=;
        b=v/AzipYmL7yBh1u+mNUO5bNQ+jX5AjEF/Htz7zEuGFg+lzVTDydph8iCY4ImRqhu2c
         5E+QUBaAl6Z3OKgYvpD5oL60grxe+9DxErTr50NDXBsZC9Cv1o4lvyDDcSXKexoJ3IWb
         iwbV6xIyFD0p4d0yYk2WgOgKspxUhWVjhzECJqtL4Hefa3SNhn1H3TlNkaZz6sc2ReoD
         loUpns8KqscXjM0v3o6XzPdwSZAiJpj0Ne2irhOCP/hEHMELpBxQ03wl5iRfsYDvew5V
         lD82YMfGeBR0Qoq0ePfQNtelAWVNak9xSluopydGYn2DMyxfF5eHdO5tA7JJIZipKVZ2
         6Txg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012721; x=1798617521;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8fAoOGa2CPXiSB0FJPzQvvN7+AbrnZwjXu1Dkzrsa4=;
        b=yxOYT/rEQeOBC94Q9zXQkipRJFHrwnByfQEp5Idpat6+Z6qVrVG8ii9RnaudHqX1Nu
         GCuXwDZkYdd5hTwgg1v/gWLnnpXpdLnzbKDlx38gWJ3HyILwYsYSUjMKZtKJviB2vue3
         WnZr2RMlpdX27uzeHtJzXrR9HbsRF8j0SZG0ov/XDY2K6wj3JlWW/wUSpaCVG9C2vOtS
         l1gwZPmlpdW0Ow/wr8h5KdppHnI1i6imZgrDBluvcjkwBacgVIIMaOtm5To6QZfjpxna
         qhOW41B6cGQ9otHsEapXIAhbo0lgtD8X/tAmyOnvImEuUauZDqj1ehuFQYP2dLEflCoq
         LzaA==
X-Forwarded-Encrypted: i=1; AL+hErFsCO9jFjJeqby0ohEoiRylx57TQ1CZ60fhIchJoBW+uimHD8ozrldEBrhdA93CSK/4SEb+UPR/8anUkA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVfRr//SZnkYR+q9z/7gYKUC/8ZHB9yvycX3Rje/+sPHIzOEfV
	Z//tmLsev/WOuAF6lLFzzY0IxIfWvXuzc6dm6yTdfID72ht4Zu2iWx+s
X-Gm-Gg: AZFdTZfCYpLVkf1sskcvddFnSuxWoED+17e86kPRzunCfBdGSgIKlvTOQoDeug6vgCa
	h6fQRfecBllGt/HkeICcHlHBXNp+m5L0HHN4OVer8yBo04jqZFHZ6rxxnCdTHMPPR335cmtUzTl
	uFyq+z40QsdjB9Pf2RmOAG31W4PxbxdhJ6fu8cc0XlYYcn5IF/7FcYdIGl8kiGAQFqWKlKph5lr
	Bgh5p79iuR6x0WTExzCep5zh+IFFxPQRlRS3Tsvwzg4CPut7Ikphm6VhwGcsUMbGmQHxye1wfxt
	1Ckh/1SZjY1HLY/Oibovl2XQymQHpULwesmWNNRvZj3PCqtbFNX/UU6aw5v6/5zugOmrqP1YZ0R
	1DgfEiXfypm5X8dBFbMad20shgOam8s3O65CjZdcG00bmxKK4ffN6qFrCHJqfq0ZmMyLCs6ej1Q
	Y6JUm06wRr6Mkjih1kGIYc3ZB5W4sKWRLx4WCr6j0C9/aEb98rjihgJ2BxUo+TzPBasghGGrm/y
	5coeRPqz35UH+VA29kg9S6d128bwC/eZMRfCNZtT31UnlTTbSurbRYU20YvQGQxFE0mPo257H2f
	HIBlVgyfwkiF/oISF/4jGTnyIWrQquDM1SEfjErzjlugehBuwVLomxHMJ+nqKQ==
X-Received: by 2002:a05:693c:a79e:20b0:38a:cc6f:fbdc with SMTP id 5a478bee46e88-38b2794c362mr4440954eec.26.1798012720826;
        Tue, 22 Dec 2026 23:58:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm39351613eec.21.2026.12.22.23.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:58:40 -0800 (PST)
Subject: [PATCH] scsi: ips: Free the flash buffer in ips_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Adaptec OEM Raid Solutions <aacraid@microsemi.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:58:35 +0000
Message-ID: <179801271593.3143763.9819992114217726352@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ips_flash_copperhead() allocates ha->flash_data with
dma_alloc_coherent() when the first packet of a firmware or BIOS update
arrives. For a multi-packet update it returns with the buffer still held
and releases it only on the last packet or on an error, through
ips_free_flash_copperhead().

ips_free(), the common teardown used by ips_release() and the failed
init path, frees all the other DMA buffers but never calls
ips_free_flash_copperhead(). If the adapter is removed or the module is
unloaded in the middle of a flash update, the coherent buffer is leaked.
When the buffer is the global ips_FlashData, the ips_FlashDataInUse bit
also stays set.

Call ips_free_flash_copperhead() from ips_free(). It handles both the
dma_alloc_coherent() buffer and the global one, and does nothing when no
update is in progress.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    ips_flash_copperhead() (ips.c:1667) allocates ha->flash_data and returns IPS_SUCCESS_IMM
    at line 1699 for non-final packets. Release only happens in ips_free_flash_copperhead()
    (callers at 1680, 1742, 1759, 1996). ips_free() (ips.c:4195) never calls it, so removal
    or unload during a multi-packet flash (or a failed flash left pending) leaks the buffer.
    Trigger needs a privileged flash ioctl followed by removal, hence rare.
    
    Similar fixes:
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing release of a driver buffer in the free path)
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/ips.c.

 drivers/scsi/ips.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/ips.c b/drivers/scsi/ips.c
index c7d6c5aae340..dbaf6af362a2 100644
--- a/drivers/scsi/ips.c
+++ b/drivers/scsi/ips.c
@@ -4237,6 +4237,7 @@ ips_free(ips_ha_t * ha)
 			ha->ioctl_len = 0;
 		}
 		ips_deallocatescbs(ha, ha->max_cmds);
+		ips_free_flash_copperhead(ha);
 
 		/* free memory mapped (if applicable) */
 		if (ha->mem_ptr) {
-- 
2.43.0

