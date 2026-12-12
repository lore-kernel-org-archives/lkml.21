Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079838;
	b=Q2HZralaQ4c0LHrLjwjIQe2Mv2TB0uDMT4GQ7BLtdK/SCqJHzC6KEOE61/vvS9hoVcYy
	 NZaB+W5kBFyovTb5qZdeCgscfRxbRONtuJtp0rO3FJg09CRPJLAr5kqt4sRqysSg8Gqak
	 xpCFatYnLJbIP6xGsHV4e58hu3u22WGqCv4t/7mFMSTYVHRyrzmsaIts03AlyVVhL/7FE
	 bGyTJGgp+1arcTFEZ/E1e6mNbU7cshbt9HnfQgCYiz5feaEgm6O7rhoqVT9E+ptn5iksj
	 nyQuRxzP+QPB47W9BxZN5kIu4NGjqOsHzhDKAEBuBGYz3gJLnA0UISotBKaCrN6jtQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=XB5Mt62VyGt+IPe+gyVw7JRPk+vOBkAeEsW5LWDapAE=;
	b=DWxV57gOJUs1Z/CakqwDUYvtehlIHa9ESyEAFDTlh/562JzwPJufXW0Tt7biY88dJgGH
	 S6E49/CveDfC8ILfFBA0+jZggSZRZom9kxqYYJF0NRZJ369z0IG5nr6aLVGY4p2L7jlYW
	 ldpJcKUDncBnDWcbH6dFrnb9eBHDH+eOHbvlzkQ9I2lCiumCO1NvhUFh5aLY2KRptZszV
	 VJuFmi2JLBYa/czaPuPm36GFF7Xe6hc6sAUUmJhIJTUZIiPlSzqLSjr2VgUhDGc403Txn
	 bpQE1jYWPFlNW0glyU8Sb93AxthmeFt5TlN11iqvzxRCNY63L2sqp9eZ0tTO+WgoBug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8lgQ+wH;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FE6606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8lgQ+wH
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so899984a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079838; x=1797684638; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XB5Mt62VyGt+IPe+gyVw7JRPk+vOBkAeEsW5LWDapAE=;
        b=D8lgQ+wHJNBBlboUXFgD/jR7Jsh3AVXotLAbx5B5lQlmPnFDG12pujHwer3WUgQ/En
         +QYwOt1A+qk2RMtN0+v+pQ8X6rkYOlkUtoZNnX8NdSrvhfASMedDtlz98Z4DW8gdBTDZ
         p6TS7f9T6cW+Y/L4oWSrRw6JSJ98NJzrJFh/StiZSCbbvywJet1wFA15qV6ZOQQfu3gw
         lCFNcoQrdCkAATQ7Ea5X7a0Hq9xzIOo7jSYfcZypYd3ljXLcbPqMKtVVjqKPBF/nb+wO
         zbprMMgtu/tZFxUCD6Rt58C0j1WWv9MLnddLBCJl/a56DeUevfZGuPrKLMC9VS919qY9
         4oPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079838; x=1797684638;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XB5Mt62VyGt+IPe+gyVw7JRPk+vOBkAeEsW5LWDapAE=;
        b=WeiVNrmQj7I20nxUzm2TDmNYNDNYeucvvnLjBKaRhjEfvieG8RTT23/ba2biEvm4Ci
         k58SSfGQAllxTQUI6llI/dUgvKegemJg7qOXtRKXWFASFvAr6Ee2xRcJTl6JOro98AoP
         oQ/45Xd4PYQp1U1tC3Qe5jrzGywoyGfMfuJ+GWS1nPczQB8FcEL9OhawpdV06KT74GjI
         zeLJjSgShToOieQkEqjZwFK4FgDfvfawKcEREr2Gk8acdWG6PQRyFGQaHqJnAGUOQ7ga
         szcBCR6I64HNZ44YEXs0Cse411fctLxitATucV9X5F9lMyTn3U7L2HTt9+AOk6AOzfDM
         J+ww==
X-Forwarded-Encrypted: i=1; AL+hErGfXqUSSQjMa+YK+AiW79OfTFywx5nSO0UVyOqOiubzunyhYmq4v6Psk64Ymtmh8H7htmZdxa9/Lwrr5RA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDxlnOUzedsZhaq/TW+fcwPXAWvDPviv51H74YgMBp84e3ZCk7
	A5Wy0muElICPaocB3eyFzUUSI4f1bPiFqxA8yOVQQinE6UB22Vo44h7R
X-Gm-Gg: AZFdTZfkz0XRUip9RE+n5eoCCN4/ACBJkTLmLKSOpIihnffvyYnwwopsd68e6N9rVpo
	NR6olcLPYDexIGf+plNwOhpe4g6RxDAs+n2gmNrw+4nJjkvDJ15TA9vW91U9gzC1rZiRKhkoqmS
	BJf1FK+TIQ6EBzJh8IZ4xDpbKDUFreN/7aBGXoSHJk+rH2icBScKAGF74dVP904MxkXE8XWf93O
	R5UwPpoGb2QP4cj2nWv+LkVnlqB0vdPC7fmx1A9zHdv7ONDMS1aGCl1o47ti3+iWdRftJTHo5lA
	iStcU4SxxqvRMJB04sMciqzgf6vWNsmdn33C0PX7Bta3vmM2GFNT+ozchtJsOyRGtu3lBMmoPtr
	RQ2H+vmvIVu1ir21KBRPS0kBh3zITocxIqTAlWb9Lwh6Pe950hD7bJ8uLLWqHPRuTuS0aivubyT
	TZBy7A3Eg0Z9v+OO0LQcH/xsfkaRU11MthJfbeC+P5Ciw257RXX6RBLWKodvnUs+XhS+hcM9Aua
	iM8spAoHBqlRkOBSSpo8nqu1KOjweHx8iznAvBiMfRg/0RV/y05ligrouvI3d8EFsTHaSFtzF/O
	4DErt4VDHDX6snRtJZMaojTyGvod2sFF4AFyWYdU
X-Received: by 2002:a17:90b:2d88:b0:3a7:9e3d:b3 with SMTP id 98e67ed59e1d1-3b8ea02dee6mr491159a91.66.1797079837899;
        Sat, 12 Dec 2026 04:50:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm8413580a91.15.2026.12.12.04.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:50:37 -0800 (PST)
Subject: [PATCH] scsi: mpi3mr: Free driver_pg2 in mpi3mr_free_mem()
From: Alex Guo <alexguo1023@gmail.com>
To: Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
 Kashyap Desai <kashyap.desai@broadcom.com>,
 Sumit Saxena <sumit.saxena@broadcom.com>,
 Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: mpi3mr-linuxdrv.pdl@broadcom.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:50:32 +0000
Message-ID: <179707983250.2599090.7641438081229323020@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

mpi3mr_refresh_trigger() reads driver page 2 into a kzalloc()ed buffer
and stores it in mrioc->driver_pg2, freeing the previous buffer if there
was one. Nothing frees the last buffer on teardown: mpi3mr_free_mem()
releases the diag buffers, throttle_groups and logdata_buf, but not
driver_pg2.

The page is therefore leaked on every controller removal, and on a
failed init that happens after the triggers were refreshed.

Free driver_pg2 in mpi3mr_free_mem() and clear the pointer, next to the
other per-controller buffers, as done in commit f305a7b6ca21 ("scsi:
mpi3mr: Fix throttle_groups memory leak").

Fixes: d8d08d1638ce ("scsi: mpi3mr: Trigger support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
    mpi3mr_refresh_trigger() (mpi3mr_app.c:734-748) kzalloc()s drvr_page2 and stores it in
    mrioc->driver_pg2; it is called at init and on trigger changes. The only kfree of
    driver_pg2 is the replace-on-refresh at mpi3mr_app.c:747. mpi3mr_free_mem()
    (mpi3mr_fw.c:5018, called only from mpi3mr_os.c:5775 remove and 5854 probe failure) does
    not free it. Every unbind/unload leaks the page.
    
Similar fixes:
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (same function, same missing kfree)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/mpi3mr/mpi3mr_fw.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/scsi/mpi3mr/mpi3mr_fw.c b/drivers/scsi/mpi3mr/mpi3mr_fw.c
index f0d3cd398dd0..99b1e9cf7a40 100644
--- a/drivers/scsi/mpi3mr/mpi3mr_fw.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_fw.c
@@ -5186,6 +5186,9 @@ void mpi3mr_free_mem(struct mpi3mr_ioc *mrioc)
 	kfree(mrioc->throttle_groups);
 	mrioc->throttle_groups = NULL;
 
+	kfree(mrioc->driver_pg2);
+	mrioc->driver_pg2 = NULL;
+
 	kfree(mrioc->logdata_buf);
 	mrioc->logdata_buf = NULL;
 
-- 
2.43.0

