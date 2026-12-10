Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862557;
	b=IB9AN6LWzLOXasYvxRp15TvtldqEf1qixRY1mRheTPXsocVhsQi0+ozSBHJZ+XHlsdLB
	 eA80lHh/lkr2wDULfNPa+dKEvYOe7L7SHOalioK/tc8OpsGtuPCPk6WUlmWnOT0s6XMmm
	 KEsKTG0PphMb88UoWmz4Q66Bky2Uf+vdyTMge8XXmfk+Ly6cvNm8v08AIwdmqUh5DZZOj
	 EOSfVUTboDK6DP0ipOrPG79PgA2osWug6UY+4omnb4kOMkQi7pK1jn1ks6NDvOk+q2IUw
	 lZGSD+ewu9PHVLWS2dV5DQ/SqXSYnGP6RCfaT+wlYACd+/3kGzmXZrN670vhGLS3VRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
	b=2eN8B70yTG9v2yuy4k1kGSD32imYfTVrSxJgDQoLr19j6q2uFtEtL39oqo+sCYsFP7D1
	 0YbZcApsB4Y4QkMGx5LV/ZVfqA0PHkX6K1GUNfkD6vHInUgLzrj4Hc1QLRgubI7Wf1lGz
	 qwDg7lHWu0rz489BbIyk1MAAqa6U1jBmpPHEaUGTgPZAKI11/MmFV3mchnFXMFCaLSqYr
	 zocuj6d7sE43pbi21lInC4IbYGV8kndAh3xTWl2u4ZnCluJ1NGNPeG1uu55AejWDNsuPG
	 A4fgLTu/gmzolityX0rrYuZoLD0BuiRb5dpPF32VClrEOQ2nmjN0xuruDPuRVbRqxkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6GeNyV5;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4B9606A69C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD4B9606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6GeNyV5
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4877837890fso853657fac.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862556; x=1797467356; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=I6GeNyV5605yCLGbZfQik7j/zrClR8x0uBGV8cCLI+KrvahHpfoIzet4SW7a22E4Yw
         IlRWtOSJYVHOxH0VPgjt4XK0SCYlCQuMMZbMzMXXnp2cyoXytrLV9Nv6Z2kCLc2POZQk
         F6ieWHf2wxg9iYD9BVwkR+WaEmT4NYw0v7R6huzpiKq6owrt37FKWnUg+mcKnpYAZzPZ
         fHZkb+C9t5Rzxl9oYCiEnIgvmwp3tlEw1azbNsDdct/ty2LjzZidqWW3SG6FKAurts8x
         fn+WesAd96AHTA+NfYYMjDAdG3DbcXCmgWFylh2nidiMm1lf3inZWUADElyN+km7HjpP
         7qHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862556; x=1797467356;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=YBmMxuso5GNT0WThUB9Zz4YfmErZZe8Bzpy6UXb93CCy4p4F+f4Cwxz6hTcOPUPtTG
         nMEtz6MmDTXYrkeoCQ4SLkdtWU4wWHhmFy685SoJEwGuTgLgkvfxBySiqFBZCbvbomUB
         tElJsnCzpCh9Tb7EclhHKAjgLQTP/qlAb3WAxnGaa+xZIAEKMn7SKS2JUUMrwp86VNOr
         msONfFNaxzOEFcpfhKeaBJD3WDNDw/H3jGF71hdwRwfYsivXxhUciNw2CJvbx8NivxEu
         dUNqTNR7yQCkMGAlV6DoJJJmJwaWM4xVlJSihLuEOm368gNskILQjhZ7DLEtHkci7nHf
         YnEA==
X-Forwarded-Encrypted: i=1; AL+hErH9hHzZ5zlH2+Gb7pzBIHUsUcvttgW4dw0JSMfozo9FWHpzJcXXKozjN/kyPnmluzVUBcXCDG8KIYueBOE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/twWDDPGO3gYjjsVr8laLMUPU7+k+bKjKNL3joGa5ZsmnfjtWd
	pTMTcipEe8AmBDIt19Tzc/3E/sWFqi0CXWXuVr+LcTmHfLMcBKzaZQPi
X-Gm-Gg: AZFdTZfFsGN9kSVZDncwriQPBTf6MuCynWnFfyqiLOkGejyW2qKqbAPMB4sPs29uvEA
	dKJVjpdPpDOnEWXgIxI13D0F/4PFtXFy8k32PtI1oRIlEFd1vcUc8SCZ5WbCogYEnBCjWy7zOHW
	NolN+2EMjwiuKWo2tQTY5CJInw2G5Ci7g9RE4+ijofTl65h4+ZE9QAheZRZJdrSGux6amaB5Y3S
	WlygmfOw3YWT1TGarPOfHi58noxP8b6k6LMe1vQsXvmX++w4IRQQ2ijok6UWh0/7EEu20A0RwE7
	WI86hZJHUmE60WPMmAiLXNjhFZmhAvzRTEISbfj6VFitDJ94CbitvqUoxPte0E838L/CqTvWCSn
	ysVE1liwCIpgEqV3hWZ6fdgv46QvnaYuYmjz+wBbW3vQA4gSxbaInWtv3Jr48BbwQ21bSmIwAKT
	kWafF55IsdQEAFTv6xIY3k/wJoeFKz4au9deIYurhaRKcwzCeDMMcLgylhMeKm0UO56gBtcrRen
	PT/A2yKk/SLDgcJesvdNMyoIZKwnOxkxXtS/5vx99ZahTzLsIlmwnzmwjyURfeYTAzKGf1oLk8k
	GbVnaMRlDKW62vMtdvmTgN+wcFmup5nJNw0RUnIGVkqlV8hQ+dA0rx4ztUtG95hbdibr75SRRf4
	39hivyBvvg+zQ8NOVu0TyXWkvxjNvcXlK2xKF8LVwSBfJgXHZmVsDuZ+X/sDhZeDTLSYgrLnLAM
	IHTN2gYT4oOgnHcmfc90AUKRrqXS9+M6WAaGh5+UDsvUuZmJ0fyFjtH10=
X-Received: by 2002:a05:6870:2110:b0:494:b8f4:9a22 with SMTP id 586e51a60fabf-4f5118408b3mr3392436fac.28.1796862555697;
        Wed, 09 Dec 2026 16:29:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:07 -0700
Subject: [PATCH v7 4/5] mtdchar: bound OOB reads to the data in
 intermediate chunks
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-4-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMREAD on SPI-NAND can return the spare areas of some pages twice and
never return those of later pages, while reporting both lengths in full.

MEMREAD limits the data and the spare bytes of each chunk separately,
each to erasesize bytes. spinand_mtd_regular_page_read() walks the pages
with nanddev_io_for_each_page(), which stops only when both the data and
the spare bytes are done, so a chunk whose spare bytes cover more pages
than its data also reads spare areas past its last data page. The next
chunk starts after the data bytes alone and reads those spare areas
again. mtd_io_emulated_slc() iterates the same way for SLC-mode
partitions of MLC NAND.

For example, on a W25N01GV (2048-byte pages, 64 spare bytes, 64 pages
per block), an 8 MiB MEMREAD in MTD_OPS_PLACE_OOB mode with all 256 KiB
of its spare bytes reads the spare areas of pages 0-2047 in its first
call and those of pages 64-2111 in its second. Userspace gets the spare
areas of pages 64-2047 twice and never gets those of pages 2112-4095.
Other raw NAND reads are not affected, because nand_do_read_ops() stops
at the last data page.

Limit the spare bytes of each intermediate chunk to its data pages, as
adjust_oob_length() already does for MEMWRITE. Leave the final chunk
unchanged so that SPI-NAND still returns spare areas past the data when
no data chunk follows.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 7e1ea2f7584e..c4d4d19adaac 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -790,6 +790,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		if (ops.len < req.len)
+			adjust_oob_length(mtd, req.start, &ops);
+
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=

-- 
2.53.0

