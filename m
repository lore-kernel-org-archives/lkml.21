Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709061;
	b=HIP3YtRE4Hlyisg2M06QccU5Bk25XFHsQ3EctPYnAGZkg4YiCg41JtkUFXhVyZiDTM5m
	 hKOb2miSf0w73oB0H3E/o5002FEZUcUSjn2wmtQlmALlVw2ucF3inil9JQE8oO5h05+J/
	 MdrIhji0nlLkC2D7ncHKxUh/LwTGCPXilLXaSlC+ahuIiq/Mj3GSPMjjVj+aPmTB5W9vp
	 uHVF6aCeTQbcUiJiavV3PQbMnSV3vgWeWJCoJ/Ia5FS5XD9+N8vhqSac36BnqQXhcBdQn
	 mRRbPvOZK+7o8Zv4BNPiqRnwHL69SM/lol6NNbeqi1Eiq4Ov4w+AJDHCYnha8GxCwwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v24JwFPtfoYa1667VatWlb+2ZtIpTqNu15CbapRkKyc=;
	b=Atbm6RynBSKCQD97aGbO8/gvPMq+a0wERujNosdQw0sWBoks68G09Er0thuIrytURrjO
	 +5moXM7CboobHJLcmLGaKX7sUOK8+3rUwSPxKzgKJosQ/TVu4cXM3INv+cOkhqXOMlm0S
	 3NQ367EQY97yDwFQKLjh7JMxW/lEe2r95/Cj5VzJPBRGD7U/lxBfQ7GZW59u/6UN+nJue
	 PZOU0E0GxkU25FiB4Ir0iviN8cQeJdmwGCfXIP3BPLSX679loyg01QhQIUzTc5s2+hTvm
	 3PCMKwBPoTTFgiwW3kZPPdyIOgHpyS6RWQyLQtoaiRMJA/hPMbN/SnTkU+8mkh6YN/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRAIgzCc;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E274606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E274606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRAIgzCc
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f11b4d6484so4507475ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797709061; x=1798313861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v24JwFPtfoYa1667VatWlb+2ZtIpTqNu15CbapRkKyc=;
        b=CRAIgzCcR73qa2gR7HtY245ZFL/lowiKNwux4cZvHbVSibbLJZaHKXy7uEEF4sRs9P
         qLvKIa6hnqYHTwJlB0dtBM6y1ENfb2M/MBwLVuEllNszPZcOyJYKC72RK9duOVpUA8Xs
         edch9O42g/pUtniek3KtXOALwUm3XDtRI9vw56/x2xswpcibLJrmLLF2omovZ9N/EF28
         qa9V97il9Xs+BlQ46tnu3WXCWjacZrx7mv5Su7bb2hH1rNFpFPXncUJ/LQqu1HmkTz+J
         rr1wzfRMx3NPUpqtYqlt9wXDphpq2N/mqTG1hUQmlWrxQ15HoMqBMvSiYgLwPEnNs8ls
         TRvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709061; x=1798313861;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v24JwFPtfoYa1667VatWlb+2ZtIpTqNu15CbapRkKyc=;
        b=ZSxFPNZLW2qPcSuWo8rUAQ2jmsmc63QHRyQDANKgeabR+4YOvu/FAdf5g2iP9XKVQ4
         0t9bFde1XwoNJM6TxG6/SG5QZ8i7PaMHEI8cWM4UfPK2F8n/C+3TY7/U7tBh3yROq8aR
         5FbcUXGN2ON9vlT8qGQbkoRI5f8pT5YW1b+IaB5/E0SR/7UHGVlCE5GfJGWVwcPMp9Wt
         LvIvHp1ItSp9W9DaclLrDSgYZVm6BRJcRdK4evhRsUHM95/blVK8cmpU74y2Wrbd/Gip
         CjppxfOCkF/XkZ6SwjYyshEjiKC4iRnRm+XOnLZqSTXNLZb8FfyePxY7APUb5L7ILXbs
         1VSQ==
X-Forwarded-Encrypted: i=1; AL+hErGoo4VjtqtJduxu48GsNnRA+zYcYzQT2HBcWRE8BjLwJDFFUzWYHXfBvt+JD+NEnD/8r3sMOIt9EFzsEFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjme1lBvi4EAskeyIOdjaali6kB2QIphiSKesWzsfhkTLjvaLk
	d6dB1rQJkCT/mHJ3Z0KBp7CSOEke+KjpSXKk4cJyGJmnzellVXRD1+pQ
X-Gm-Gg: AZFdTZexzamOY62oSg0UM5bKlIFYHw6woCweXZp44mN7Y0wQ9VR0pgyqxBw0/IAmZNd
	jrPT7zkFFvUN7NbhToCv609d/WF7yqwd7I5pFNBTlSmFwpNPxQM8GksGj6RSEbvlRjnUw3VXcuX
	ztX2+tWsL9IYob9Re1zIwN+Y9uQ/pZotBThnk6nqiEALxh+fysuPQ9HjgRypGf7/0O3Kgplo+xu
	LPvdXpuHPM1uT+FRMSmWAqe9VwirV44bTynfn9zXX/eM3y+Hqc9QWVQegLHMuH3Sg8VQFRr/bMb
	rO/m8Lgjsbm+Rg4gdkdXb0Or/34aO+XxGbkZAlBLlJKwi/wrwuqhLiJA5ml5846+rV2imjUfHoa
	8Bvazs2a2CZolfa2iYPpzKDRy4r2RuUbW5ByorLI3KANH514JRTbkNHmhxJoSkyRP+Nd6x2M9VP
	dVgMw3q6BDFIX37McRV8tHUg2fIYGMscqIyvTEqEvElmuxZuU4ZeCh2LwwR2qfMiuWUF9lH92jL
	M8j8DtE0L1s121DgLoSabmiDdCq2GyuPcBkymCl/rjQNE/7zFwPm/EtL9oYQbbH0FKVt2NDP+bf
	WMGy58flId2LEXvn7O1LkFnhBUVVtYYsLPzWxQ8m1kNdCFbb4Q==
X-Received: by 2002:a17:902:6a86:b0:2f5:9ff9:5c40 with SMTP id d9443c01a7336-2f59ff95da7mr14233165ad.1.1797709060801;
        Sat, 19 Dec 2026 11:37:40 -0800 (PST)
Received: from pohao-GE62-6QD ([211.76.56.141])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm15144725ad.32.2026.12.19.11.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:37:40 -0800 (PST)
From: Phineas Su <pohaotw@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Phineas Su <pohaotw@gmail.com>
Subject: [PATCH] kho: use pr_warn() for non-fatal bootmem reservation failures
Date: Sun, 20 Dec 2026 03:37:34 +0800
Message-ID: <20261219193734.15999-1-pohaotw@gmail.com>
X-Mailer: git-send-email 2.53.0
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

With CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=y, KHO is enabled by default
and kho_reserve_bootmem() reserves the lowmem, global and per-node
bootmem areas on every boot.

If any of these reservations fails, KHO is disabled and boot continues
normally; the err_disable_kho path reports that with pr_warn(). The
individual failure messages before it, however, use pr_err(), so the
fallback of an optional feature shows up as a kernel error (e.g. in
"journalctl -p err") on every boot of an affected machine.

This was seen on a 16 GiB laptop running a distribution kernel, where
crashkernel= reserves 512 MiB at 0x40000000-0x5fffffff and the lowmem
reservation fails (messages from a v7.0-based kernel, before "scratch"
was renamed to "bootmem"):

  KHO: Failed to reserve lowmem scratch buffer
  KHO: Failed to reserve scratch area, disabling kexec handover

Use pr_warn() for all reservation failures in kho_reserve_bootmem() so
that their severity matches the fallback message.

This problem was found, and the change drafted, with the help of an AI
coding assistant (Google Antigravity) while auditing the boot log of the
affected machine.

Signed-off-by: Phineas Su <pohaotw@gmail.com>
---

Notes:
    Testing: Built and boot-tested on MSI GE62 6QD (liveupdate/next
    13278f869c76, 7.4.0-rc4-test-kho+) with kho_bootmem=4G,256M,256M to
    trigger the lowmem reservation failure path. Confirmed "journalctl -k
    -b 0 -p err" reports zero KHO errors, while "-p warning..warning" logs
    both "KHO: Failed to reserve lowmem bootmem" and "KHO: Failed to
    reserve bootmem, disabling kexec handover" at KERN_WARNING and KHO
    cleanly falls back to disabled.

 kernel/liveupdate/kho_core.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 15fb892a4..8408986d2 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -899,7 +899,7 @@ static void __init kho_reserve_bootmem(void)
 	size = max_nr_bootmem * sizeof(*kho_bootmem);
 	kho_bootmem = memblock_alloc(size, PAGE_SIZE);
 	if (!kho_bootmem) {
-		pr_err("Failed to reserve bootmem array\n");
+		pr_warn("Failed to reserve bootmem array\n");
 		goto err_disable_kho;
 	}
 
@@ -909,14 +909,14 @@ static void __init kho_reserve_bootmem(void)
 	 */
 	if (kho_reserve_bootmem_area(bootmem_size_lowmem, ARCH_LOW_ADDRESS_LIMIT,
 				     NUMA_NO_NODE)) {
-		pr_err("Failed to reserve lowmem bootmem\n");
+		pr_warn("Failed to reserve lowmem bootmem\n");
 		goto err_free_bootmem_desc;
 	}
 
 	/* reserve large contiguous area for allocations without nid */
 	if (kho_reserve_bootmem_area(bootmem_size_global,
 				     MEMBLOCK_ALLOC_ACCESSIBLE, NUMA_NO_NODE)) {
-		pr_err("Failed to reserve global bootmem\n");
+		pr_warn("Failed to reserve global bootmem\n");
 		goto err_free_bootmem_areas;
 	}
 
@@ -927,7 +927,7 @@ static void __init kho_reserve_bootmem(void)
 	for_each_node_state(nid, N_MEMORY) {
 		if (kho_reserve_bootmem_area(bootmem_size_node[nid],
 					     MEMBLOCK_ALLOC_ACCESSIBLE, nid)) {
-			pr_err("Failed to reserve nid %d bootmem\n", nid);
+			pr_warn("Failed to reserve nid %d bootmem\n", nid);
 			goto err_free_bootmem_areas;
 		}
 	}

base-commit: 13278f869c76f01ab1a6f6c694f718d9f487bd68
-- 
2.53.0

