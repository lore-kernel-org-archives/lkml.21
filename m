Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079386;
	b=q2rdKVa9yCaIopL2jpHzPIFu5jaWyuroP8bbwfz8VKUXuqkqGcvTR1pUmtZbmmcsHaTe
	 s4l5uIesbRtnxYy2f2u/iKjXSNBiT7RHO/7cek6pO3MjbWGnU74etjYdMDaVna8YutiU8
	 da/v9uomlupbieWcefwimqoeNWaTLuG42yoA+1buyIQ8Nr2SW1/8/50sphOgp0m95Shfb
	 fZuIry9n+hWhUlzE5k36riE7vd2/pOELr/e2Z74PylDEAmvBqF0MoDvGnc6IXQpY91wwe
	 4ObYpX69PcqkftnAiZrO04ewQz8VQxPfAhZquNjdWJ3CA2bZckoS5kZqvSM8o+KhWjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=mNbFLejKL5I9fJ4neHD/xyqqbtlZtEvN+x5pcAERbTk=;
	b=nBdgXzJoJ/0NUU7iQQi7j8Bgo+vdtbwNlGx6WM78zJqxRmWGPK79WoyyPXleE/4ELVOZ
	 R0hkJa3Evye4u1ZuwNOiroJRDzeL9sQSxP2czD/NGAQKVfmyJhkNXUg3Z+97EVe3HyLbS
	 fuckCqUMWDGHhT/hcy7R1NGEhqPWMVB6Ww65KK/ss9ilTSNMuXoadZDcQVokCHQfy2AoY
	 2hqrzm29Ze4Khi0UIaKUxKhWc9pGVPdiTkY45bNX8FLUgK0SY1Cu9cmMEs/ITN95DZ9cW
	 gAvoHV0ccZ4kG8lXl5i9DYuH9uTF9+ttrDgTSp/MB4itNixk1TYQiWONdArekJCV/KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkspbow6;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABB6606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkspbow6
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so793688a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079385; x=1797684185; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNbFLejKL5I9fJ4neHD/xyqqbtlZtEvN+x5pcAERbTk=;
        b=qkspbow6N2PgXcjveWSfUGRdcKBR0ah+6XST4ifZ5SH8jRL9LRV3hNSj+OBf3CMBOk
         FjVH1AL5UiwuT98UkmUTNTiE95YtB+Qc+aroYZndxL7VMgF5J9hQe59GzAOFr4EiXLLc
         ocWFKBZTDhS7/vn6EINfl7LCnwHSNW3FioPFu5LmUGbSflcA70FT264rh0pmJPmEmY6j
         pL/fbeIc9FHOFvbwWU4UScEjb+jkipjeOLEVYSqFJJyicoekKwLro05V5cmvW8MPmeEq
         i0zoMJq8HNc6VIx3KfvdtpWW5uNGd69v5CG2tj1ZuA2cBdgrUFfldbOkK1CfK7DeTOJn
         F4gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079385; x=1797684185;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNbFLejKL5I9fJ4neHD/xyqqbtlZtEvN+x5pcAERbTk=;
        b=dpdchdELHdNZeNvkTDgIDusDXXjZWkaL+lRgfPE3Smm1zGG4fF3IO24tHD5i0+9Edu
         5yI/kGpLlr9VEiCEJhJqu73JXZuckJbYpBArhVLZA9aU23aeBUzpv8W3fVAlwrgl0v8y
         Hn19nKET1chs1OowSh7cqgfaBjv8dGuuxSU/tVnIC8fUQ78jCeMhRDWgXXGIRNEaWlfW
         gWrt7HTYz2S3jfhzfzbgXScgGzLXnJN7h+ZldrWwsx5QEoofsg3OlS12uL18YwLf/Oz1
         OaHOjGNEF6aA1ZR+RNpXGhQZROw1EWTAA3zlh3hirIiJQYBACJLU7Ut3G6VlJiFMqGaP
         5n1w==
X-Forwarded-Encrypted: i=1; AL+hErEB84JOj3IsOSIKSXx2kpPRci4I4gncmzLC7zuJqGYs2poUnGjkrdqzql0snM+j6YjVp38PFGoFmpQde/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpE5qbifPnlL2EJtGszTRhxRwMk/e0wCHdcThkJV1WDxQtRdnn
	gJwNL6fKc6G4iT15c6HbiGVC128hsB9wc6f4+hyK9kQNRj7hlEsXLF1EHnpwT0ZM
X-Gm-Gg: AZFdTZeQqY8WV0EakLo35GR6VRjoKgsGmUlcM1GsdWaR31MsVD2v9xcjaRD32SjSXdx
	7fnWz3YyhWdLOBEJCQxshx223Sc1/wGfzjtxX60idwO/sIQOKLqUz+/5tR/v9gPWUwLlx3Rsos7
	mGfUH8z+DflEjOz4sCjQOPg7ILCPWO7sdL23FIrohfMR+NMCcCXGD/oPeOuvsfvETMWwHCUdQzM
	4CqBl80KSUnzBegISwPV0q6aEq9VW9vnl/c9xN33ltQ6v+6RgdsVKeSfMbdm3FdEUznr17Cp1QZ
	EzF3X0OFBH0KNNA8Egr/wKFGO4F9r4yyfqXpVLSzo56nR3F372D6uIC0xeVQwRFGhBQw8xlPTak
	BYJptzZFFkfEy970Dv/WXKRikmvQmDBka5YNiEZMUt1UrBc4gVsr/RRiIeBYVkZS9wOsuhLn8m+
	hrMY1Ok3YYXZxI1oHZqp7xzPnnBuMVcmSFQimLGWsYGLzA63IZzqNGE8zfv3E1JcH3FLljm0fp8
	Fj4to6vBgy3lkYHIqBmtRgki5PF+DmimdftttImSVqoPrTGT9BOkLMqUsfRRRqr3PKAc7Qk9FCs
	OfCej40v7lAOTkybLwq1SPs6wMsg5hHNkDurKRzN
X-Received: by 2002:a17:90b:58f0:b0:3b5:aa21:c5d2 with SMTP id 98e67ed59e1d1-3b8ea0104e6mr470818a91.54.1797079385185;
        Sat, 12 Dec 2026 04:43:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4564a8edsm182665b3a.46.2026.12.12.04.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:43:04 -0800 (PST)
Subject: [PATCH] scsi: aic7xxx: Free scb_data in ahc_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Hannes Reinecke <hare@suse.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:43:00 +0000
Message-ID: <179707938031.2596106.14312055280278973695@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ahc_softc_init() allocates ahc->scb_data with kzalloc_obj().
ahc_fini_scbdata(), called from ahc_free(), releases the DMA resources
and the SCB array hanging off it, but not the scb_data structure
itself, and nothing else frees it. The pointer is lost when ahc_free()
frees the softc.

The structure is therefore leaked on every controller removal or module
unload, and on a failed attach that reaches ahc_free().

Free ahc->scb_data in ahc_free() together with the other per-softc
buffers.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    The critical_sections table leaked from the same function is handled by
    Guangshuo Li's "scsi: aic7xxx: Fix potential critical section table
    leak" (https://lore.kernel.org/r/20261104-db9e3c75b3-scsi-aic7xxx-1@mail.sdu.edu.cn),
    so this patch only covers scb_data.
    
    Evidence: ahc_softc_init() is the only place that sets ahc->scb_data
    (aic7xxx_core.c, "if (ahc->scb_data == NULL)"); ahc_fini_scbdata() ends
    with kfree(scb_data->scbarray) and never frees scb_data;
    aic7xxx_osm*.c and aic7xxx_pci.c do not touch it.

 drivers/scsi/aic7xxx/aic7xxx_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/aic7xxx/aic7xxx_core.c b/drivers/scsi/aic7xxx/aic7xxx_core.c
index af6115bfb280..266427614ae7 100644
--- a/drivers/scsi/aic7xxx/aic7xxx_core.c
+++ b/drivers/scsi/aic7xxx/aic7xxx_core.c
@@ -4514,6 +4514,7 @@ ahc_free(struct ahc_softc *ahc)
 #endif
 	kfree(ahc->name);
 	kfree(ahc->seep_config);
+	kfree(ahc->scb_data);
 	kfree(ahc);
 	return;
 }
-- 
2.43.0

