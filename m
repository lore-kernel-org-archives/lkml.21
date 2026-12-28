Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435814;
	b=nAp9IQrKxz29uqCvPoFJpq6iYFuLnPE7W0sA9VlIAknry54MesZbGH6OvXDRIaHYJDXG
	 6RAfU+88Q0sfhFhKZAG3i9BuuxhyYwjlGB+WD6IYvXjsMUybuDYRxAVRm/UJRh/Q0b/Ni
	 S3XGbayuG/LSNRNQZyT8CW+P/C1Uop4OwinbL0u9QfnaLn4sa3ia0B5TmwrfUJ9pWyKPS
	 S294JFIQ0gJRKLU4qWDPwT3wd7fstgsrDsYFbF/qTMK0DoxfRK2Lmalp9e2Pd9356eBzC
	 SkAocPJPtDFwUwvR1jg447KqCU7ipsv9pai5r/+GnTLYXglpbxUJ1PLPQRLxBRRXrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Os//u0U1XMC7x2Xs0M6CyTTgjucHT4xM2cn55Rg9D3M=;
	b=qX6tr5zW8m5u3hS4YHAc++KrivTgDaMkySFWkxmEr2Z2g9qWhQp4hzyz0qgFH4geno4D
	 44GVAFAiDOAitXS/EsVEJmywZnMBX4EPriolHMh1Qqw61mv/F6ku5QARfyYjSy374XGmS
	 oPXPPy3+PFrxFGtqy96EPyMhsP4JJw8nixW6ibvXe+8YLLvxMU4eBnsNFoj6ptDXDgTvc
	 YxqZJnXF2ADULNKrGROzGhFMqi8rjBVBVHundWYqx/+qX5W3oKkKf/JcVmaKP3NX+5ACq
	 nGwlKFpmLjFS21JCmlLiMMSx/Y/N7VG+RSSyLAKwjEqmeA+DxvQHecd5M/yRn9vYbSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VZs/Ryxg";
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407A1606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZs/Ryxg
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b90d6e5074so43582487b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798435813; x=1799040613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Os//u0U1XMC7x2Xs0M6CyTTgjucHT4xM2cn55Rg9D3M=;
        b=VZs/RyxgI1AbwFA8LhWyKx48tExoMtXR9cdz0o/KYD088M5bAgK6ZluvvTYcahg+K+
         41RyhhYG74TXlOlP1GlfUdq0jzYRncdVq2QQPegl7Sz0d0QcuC6bzMbHSLOqbl1LMVu3
         kYRDFx8+nOHYEKv/JAJ24Zqi2uhOUUToCZGYLyV8yC8Poz7cSdSLrJTDFICy4R9q160D
         ENEhv/bFe3r/Kbi1Volfaj/ULqITuu0MiwcKx2U8JbdX3m7Q/OdAPp577EUUOXjR0+r5
         qgV+/QFkRik7kPDCL7GhKO5KRgDhnzDpyDU5guEOaArV61agXjb2h54w8SvZZWRD6CUD
         8IWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435813; x=1799040613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Os//u0U1XMC7x2Xs0M6CyTTgjucHT4xM2cn55Rg9D3M=;
        b=z2FSisfwbJ0h3OsTDGe762UXmu+//ZWa7x5NU/vPzbhu0wGz+FLSrDewnVLSMKxj53
         Sx30ovDe3B6U3kAXGOHlGey4Nz1qHXheE7+2jYiB6Hg4o2pl3uv/viohcfufH8Afen4W
         KDvSPT03ZowzmwRh8BUGC0BHjLJbIUX3FapD0nCIqTohshq46Vob2HSCGGgzbDtWA7Mx
         Hs/PbpwNoT9Gj8b862zSPOJDYU6Ck97JE5K7URvNnwPeJCw8LPCiLpiN4DK7UwHQAisl
         PL3qNnfHzBLGqWcRkrdOWFl7ClilZFM91rEbybJd/WkcAb4vEiQ4mqt0cgrkoB29NCzR
         pV/Q==
X-Forwarded-Encrypted: i=1; AL+hErFqyfy9msjVYF//zphe59i41KMOJbxyUr9CkrTMmqJ+kpymJuhgoILy6aBb+3OLXunojVqRYDh2QDhjDb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0HvxIrpn9JgAQq6eL51RQuNGqxGUq7jEjlFm3IH+pKGpJbihN
	zxMQOCH7DQIQsv7kWeoWmPV7SfVRH+Mv44qCcR7rnH1iG3Q1ovVdwTgv
X-Gm-Gg: AZFdTZdhM3OYbY9lQvD8pWQVHdhl3ETIJ/scVzg3nVWNXrNQbjsyMUZE9vzx6l/Wodn
	X8jsH0JsnY8xbaIG32/bFpXjuHi1lSVUDPV87eE/z3Va6qit4K8y/69Lp3DvhUVTdPvbxMDEf8Z
	lIjdIYxE7Io47O+A84PHc9z9pf4cF6BXVVyj8IJPMFeE6byGTL5umT7V9H62SbnuG5Ue5phMLkO
	2XkAHamJkz8vPMvn8ItTgN3ZADbNnAkm2bqBg5D7cgQCgrJDwwkk7JbcnomP5NeVU241LcGUfgf
	5MV8w7cGqnttRCEx3fNa+zAlwpmq2pk+cG+8jSKq41xiRXcY08TJuaC5L5Aaz3CcZUh5xd/GGmG
	by/oTpEyYBiBXOcTnle+QDXr9XHv8Op0UnIHNszZNcDCX0ZUc18iz8Fv6dJMvHXolmagyva+J17
	V20ZavEr9ucJOHkIo4Msn94YmKA0hZp5rADTelRaZnW/hJA6V3dWVo5ig/f/HkpqNLLkCW5A+LM
	vsRTfWGq3daSQe1PMK7LfF0ZSqMPJXRArGaSKXo/Br9t/KrrjSBQn/B89bpTuUnW7l+LZVgBSWr
	zZ3orka7/NmziIVpXsGRPvVCxhD7iGNyZMzXdLtQF5CyBhDMOKkZyW4jFoY0bQjqj+OvPvDQ5sh
	MmPHej+MXZcyYTHFqrdG6G2KIOcqOhoVtm4/ZYJC9QgOvwVGL0fcSArT9F+4Lu4SnyQ==
X-Received: by 2002:a05:690c:31a:b0:8b8:fb32:840 with SMTP id 00721157ae682-8b9192989b6mr42854487b3.73.1798435813270;
        Sun, 27 Dec 2026 21:30:13 -0800 (PST)
Received: from AC44917.jackstech.net ([2600:1701:480:546f:f1ec:9f37:2276:9675])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef25dbsm118987197b3.34.2026.12.27.21.30.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 21:30:12 -0800 (PST)
From: Jack Sweeney <jackhsweeney1@gmail.com>
X-Google-Original-From: Jack Sweeney <JackHSweeney1@gmail.com>
To: dlemoal@kernel.org,
	cassel@kernel.org
Cc: linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ata: libata-core: Quirk INTEL SSDSC2KB240G8 max_sectors
Date: Mon, 28 Dec 2026 00:29:44 -0500
Message-ID: <20261228052944.72682-1-JackHSweeney1@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Commit 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP") increased
the default max_sectors_kb from 1280 KiB to 4096 KiB.

INTEL SSDSC2KB240G8 with FW rev XCV10120 times out when sending I/Os of
size 4096 KiB:

  ata1.00: exception Emask 0x0 SAct 0xffffffff SErr 0x0 action 0x6 frozen
  ata1.00: failed command: READ FPDMA QUEUED
  ata1.00: cmd 60/00:40:e2:bb:81/20:00:0d:00:00/40 tag 8 ncq dma 4194304 in
  ata1.00: status: { DRDY }
  ata1: hard resetting link

This reproduces on demand with parallel 4 MiB O_DIRECT reads: with
max_sectors_kb set to 4096, commands start timing out immediately, while
the same workload with max_sectors_kb set to 4095 completes without
errors.

INTEL SSDSC2KG480G8 and SSDSC2KB480G8 with the same FW rev have the same
problem, and are already quirked with ATA_QUIRK_MAX_SEC, with value 8191
(sectors). Do the same for the SSDSC2KB240G8. The SSDSC2KB240G8 keeps
ATA_QUIRK_ZERO_AFTER_TRIM, which it previously got from the "INTEL*SSD*"
entry.

The timeouts were diagnosed, and this patch written and tested, with the
help of Claude Code.

Fixes: 9b8b84879d4a ("block: Increase BLK_DEF_MAX_SECTORS_CAP")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Jack Sweeney <JackHSweeney1@gmail.com>
---

Seen on a Supermicro SYS-5018D-FN8T (Intel 8086:8c02 AHCI) running the
Proxmox VE kernel 7.0.14-36-pve.

Tested on the unpatched kernel by changing queue/max_sectors_kb, using 24
threads doing random 4 MiB O_DIRECT reads from hugepage backed buffers:

  max_sectors_kb  duration  data read  avg request  timeouts
  1280            19 s       9446 MiB  1021 KiB     none
  4095            31 s      15835 MiB  2041 KiB     none
  4096            142 s        96 MiB  3937 KiB     yes, 128 failed commands

At 4095 each 4 MiB read is split in two, hence the lower average. All 10
timeouts logged during the five days before the test also had a 4096 KiB
command outstanding.

Also tested with this patch applied to the Proxmox VE 7.0.14-36 kernel
source (reduced driver config, started with kexec), with nothing else
limiting max_sectors_kb:

  ata1.00: Model 'INTEL SSDSC2KB240G8', rev 'XCV10120', applying quirks: zeroaftertrim maxsec
  ata1.00: maxsec quirk is using value: 8191

  max_hw_sectors_kb and max_sectors_kb both came up as 4095. The same
  workload ran for 61 s and read 31567 MiB, with no timeouts and no
  failed commands.

Build-tested on mainline at a79543c10b20 (x86_64, drivers/ata only, W=1,
no warnings). Not booted on mainline.

Same problem as the recent SSDSC2KB480G8 fix:
https://lore.kernel.org/linux-ide/20261203141140.1480089-2-cassel@kernel.org/
I kept a separate entry instead of widening the 480G8 pattern, so that it
does not match models I can't test.

 drivers/ata/libata-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index d4d6759..51ddd46 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4203,6 +4203,7 @@ static const struct ata_dev_quirk_value __ata_dev_max_sec_quirks[] = {
 	{ "LITEON CX1-JB*-HP",		NULL,		1024 },
 	{ "LITEON EP1-*",		NULL,		1024 },
 	{ "DELLBOSS VD",		"MV.R00-0",	8191 },
+	{ "INTEL SSDSC2KB240G8",	"XCV10120",	8191 },
 	{ "INTEL SSDSC2K[BG]480G8",	"XCV10120",	8191 },
 	{ "INTEL SSDSCKKB240G8",	"XC311102",	8191 },
 	{ },
@@ -4470,6 +4471,8 @@ static const struct ata_dev_quirks_entry __ata_dev_quirks[] = {
 
 	{ "Micron*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
 	{ "Crucial*",			NULL,	ATA_QUIRK_ZERO_AFTER_TRIM },
+	{ "INTEL SSDSC2KB240G8", "XCV10120",	ATA_QUIRK_ZERO_AFTER_TRIM |
+						ATA_QUIRK_MAX_SEC },
 	{ "INTEL SSDSC2K[BG]480G8", "XCV10120",	ATA_QUIRK_ZERO_AFTER_TRIM |
 						ATA_QUIRK_MAX_SEC },
 	{ "INTEL*SSDSC2CT*",		NULL,	ATA_QUIRK_ZERO_AFTER_TRIM |

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.0

