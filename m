Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721033;
	b=pgypWKI608+4Zvzu/SU65fzjLD/AKx9M55KbYD5cGHqpM567CcNLOO6DN8SuVdR1xoPq
	 J+UBib6ADYBhkRVS9DQZz25b2xad3bhV7mzcy/k01Qf7Maz9Y3l8m/1zTtmAqXSuVWRsG
	 +BJbZ23FiRs/81mXS7A8MWYyhRpBu12rXuqGWI+8mLQEYnqJhC5fcR7zzp3lDjwZvOINa
	 Zg/DH6GikpY9pHs52wMczos5oDT3/asMj0xAjNuZZyN6QIeRYAzZw/iK91RXPdOrVWJUm
	 GiZe+SHme9GK0ZOOlHMTsWsHIyOrChtvX0PycfPO4szZ90YFvZv2Nk+YZRgveBpW3Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q6ex/vABF5x42GzCPTwT03SUFi3TIBLX6yypDrNPgvQ=;
	b=W3KvIrThmxQc3Q3YYN0j7AIGQipWURR3+Hu+DqtVd6Epj99Tr7pgI7E9+KgCxVTiYMfr
	 g7vk+T974D0L36vSmD6K09/KYrxB4RF1gct3a7NnutPjPPCzaXdeJkgMP5SuLAv69yrCU
	 eRInF7tw2FE8ePNxvC9zxb1JmTdnKup0Ei6MK9u0pWSpjqlDcNqJzgeoHEJwQ6hpJWDUo
	 dNYjdhZkZHmu3dbrMBZe7xerveaDdh/XZLewZn6SuAF9CYrB2fWNQkySYjT76FuRT+zFB
	 NtYpAGX7IwUlB6Otx2xGwqS8EgOuTVyWkacLwM3GiQir47HCo5EA4WhDRORTUvKVV4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+8kbYvy;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9861A606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9861A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+8kbYvy
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-980c4258105so1743599241.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721031; x=1798325831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q6ex/vABF5x42GzCPTwT03SUFi3TIBLX6yypDrNPgvQ=;
        b=F+8kbYvyIDxrtnXrbRKW7cwhOPpeH1LamlPu5epNqsZI+x7MFpsp5iJwGc9Ci+occD
         bzX9KrG9pMp3X/CTssPKv6wl9c/QLDTi2mJYDHNyJn9t8dKO+gg4FSfDcgmoxz91l3Wq
         BX0pMHc+s4jCxc/FYRs8zPf6MbtYKj1Bi2/yUIPaGs4kuaJILv0xlvnHoFKQ/FPNzbmr
         aGpzIZUUddQ0pVIvcdK6fof2U4q2qyXfCmseaoT79sFyWJs9pIECqA5Of1033blV638D
         qZX7tP/JpCC5G3nZP3G5FNHFTFUfCnEo+qElKOfdCGTBm/L0VIl7LmJkSNGnULk1HsO3
         Z08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721031; x=1798325831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6ex/vABF5x42GzCPTwT03SUFi3TIBLX6yypDrNPgvQ=;
        b=CtvU5Th3v3mZzTmFvjcn99BBibleiC9X1Gt46as/5nlvk+VgWcEpvuBY7es7V5NwRu
         UEwXO1FHLD2pwTli68QalKtVBNenKj9UC4+h808Q5HUEJljFkKi0FYSySOjA5YEjvkMV
         XC6yBFLoVfPBmNDqQUhCh/vjCIOnxgSjh8DgCaKIeUBAjVP8Ea8QeU4O1R2G6Viw4SP2
         42+1PQVNUYYVrrFA7fz0l0Fce3bkgRKiruh+WW4V2nLh707oCxme/o/fx+T50hIAtxAg
         Qc/IuwZeS2PWAwPph4p0AFnJfvkQBEHaNeNR9IimX+n4wUpGMmkj0m8RSH1s8hoWQ6kW
         K1Qw==
X-Forwarded-Encrypted: i=1; AL+hErFy8BOl7jHlhQfIupr1CHbN9Kqm6AHXj91GBvGsjmVSwBX7s9mlwSI7aRkeFsFNgbOCgQSyOeSe590qJnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuaRR6+w5azUSZOWDLgr3UtOFn80HCF4mRgay85ja2wI+vd3Yo
	CywW6rQvUxUXNyoU/4hT/c3A15Sx95xsM23HWGHfVG+QPbahJEs5H6WV
X-Gm-Gg: AZFdTZc+mV0mjhwhDJUJwwHcZhA8GN7CleXXnFE6kwdzjkiKCiC4tr+vjTz01dY8fmK
	uqSoxgnYQXwG/4Ykf7+VT2sTXSmk0VkPBicVwaGhVrxDiMBY0h200zcOE2H+v8gvEA/mMhkWIJp
	UKAiT3LPKRhorUGsqLpSp6HYMMp8S1LNPo/RF4mxE7Ie3xQKAFKzQ37wHY7JzZlc6SuIahoSrJy
	RYjKzwlnXlVRBMlDfS6U1oLQHQiSF7+ZfUrOMvkTSr/1HyGrpvLGi2ONZmoAtEZjhZUgxMH1Epz
	WTEA2oFPYRXIMqXfqLZpxAq1FFuuZgTgflmTod+6QO3QbHvJITmIyLjf62vhuzc0KeWvfW53QU0
	J5mH88D7AmodQYRpSAsDl77MrTcRsG8DWT1i7hjZsGo6rw0wHP3ENqfRY+zQi+KWWRjOPM1maYC
	0L5FNGQsIkW4mjNADA/0IROJYTy6Ep4h6R9MgDqTvOMnO2S6mgNpbx+aw0AzEEWpedbAfG3OxbF
	tBqq8BAFUSaG3tTaFsE7/ctqpGnApv7PWQEwGfA8YZcKw3aoECpfZvMad+xa+xxm/7S7FZrB2lv
	a+ViN0LxunanYwc8bP+H/09UZjF1ZXjVil+tIlmLGC5MDwo9NgoUxQfE7QRhX/a/RNG1kpakBQf
	hj2vHQH+ZNVXIRHCUohLgkqsdMtHMp3L/cOWE2siWAcMubuyI2jltePEbU0E7hURHpkSTbqyuId
	8tSBjyJH2kRhTj6Rp3uBPC+QQ=
X-Received: by 2002:a05:6102:865a:10b0:7dd:9943:5974 with SMTP id ada2fe7eead31-7dd994359ddmr332399137.18.1797721031496;
        Sat, 19 Dec 2026 14:57:11 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm821712137.3.2026.12.19.14.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:11 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Ketan Mukadam <ketan.mukadam@broadcom.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] scsi: be2iscsi: fix NULL dereference and DMA leak in beiscsi_alloc_mem()
Date: Sat, 19 Dec 2026 22:56:46 +0000
Message-ID: <20261219225647.31479-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In beiscsi_alloc_mem(), if dma_alloc_coherent() fails after at least one
chunk has been allocated (j >= 1) or if kmalloc_objs() for
mem_descr->mem_array fails, execution jumps to free_mem while
mem_descr->mem_array is still NULL (the newly allocated chunks are only
recorded in mem_arr_orig). The error handler then dereferences
mem_descr->mem_array[j - 1], causing a NULL pointer dereference.

In addition, the unwind loop 'while ((i) || (j))' exits once i is
decremented from 1 to 0 with j == 0, leaking the DMA buffers and
mem_array of phba->init_mem[0].

Fix the error path by first freeing any chunks recorded in mem_arr_orig
for the current entry, and then walking backwards through phba->init_mem
from i - 1 down to 0 to free all previously allocated DMA buffers and
mem_array allocations (skipping entries whose mem_array is NULL). Also
cast the stored bus address to dma_addr_t rather than unsigned long.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/scsi/be2iscsi/be_main.c | 31 +++++++++++++++++--------------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -2555,22 +2555,26 @@
 	kfree(mem_arr_orig);
 	return 0;
 free_mem:
-	mem_descr->num_elements = j;
-	while ((i) || (j)) {
+	while (j > 0) {
+		j--;
+		dma_free_coherent(&phba->pcidev->dev,
+				  mem_arr_orig[j].size,
+				  mem_arr_orig[j].virtual_address,
+				  (dma_addr_t)mem_arr_orig[j].bus_address.u.a64.address);
+	}
+	while (i > 0) {
+		i--;
+		mem_descr = &phba->init_mem[i];
+		mem_arr = mem_descr->mem_array;
+		if (!mem_arr)
+			continue;
 		for (j = mem_descr->num_elements; j > 0; j--) {
 			dma_free_coherent(&phba->pcidev->dev,
-					    mem_descr->mem_array[j - 1].size,
-					    mem_descr->mem_array[j - 1].
-					    virtual_address,
-					    (unsigned long)mem_descr->
-					    mem_array[j - 1].
-					    bus_address.u.a64.address);
-		}
-		if (i) {
-			i--;
-			kfree(mem_descr->mem_array);
-			mem_descr--;
-		}
+					  mem_arr[j - 1].size,
+					  mem_arr[j - 1].virtual_address,
+					  (dma_addr_t)mem_arr[j - 1].bus_address.u.a64.address);
+		}
+		kfree(mem_descr->mem_array);
 	}
 	kfree(mem_arr_orig);
 	kfree(phba->init_mem);
-- 
2.43.0
