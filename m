Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626633;
	b=5W89DbLFWaTg8RCxdIPQfjxrZmzakq1nuX4WebkXxtVfg5G86Fp2kHHQvwoGKNxNpn6B
	 v8T6kOeDCye7BX9yTE55J3eDr/cy7xkvPxOe+nAI1wtVi5PeR9matIjXuPZwJ7yZhPYwR
	 kfiUk7F72KUJJgWPzKwUsOlzuSI3oqoF9QIzk7dt7juFN4Z40ymXukQRDAZwoersshvks
	 0jpjnrbWIEweyyr7FAXKugaJCgXzN+VAJzOehgxNIsunHyihTuMJFUqd3iTfsU33y/T7Y
	 pCqjbGw1CRlpCpERAd2mHqT9l2BhCjktrw+c/MKT8BZUcfHuWvvBn12ZNJPbxWB0C+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626633;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=jvYmkVAdJMAu2r2WGFTSAspNKXEidNF/eZc5ZUaexRw=;
	b=4gK/PZkyEGXZq5onrk4tmFfIlaqoKwzsGY3sGoUvXKf8nZ0SBD5gjAQoJroN2KHvna86
	 H+UfugvbCgMoh3NG7KrHpPpeKI0Sc4nQAajiMFTPs1+WBDt82GsKS1dYJBdI5+vhyMonR
	 +v1ZCZGRnjn9QbgwgqAq9yanF1V1IVHV383vc+0Y4eu5m642hl6mvh9FKvhRmEcx9I1+w
	 43NOphu7oMdNLUKAQwC+8lpgPQ4gX2XoAQ3mfexgCWXOnAjfsbQ9TNFS4TELOD5EL47Y5
	 s/j0cV0dwGImFh9Ow7bR/nbaKo6bTM0oQ1Pb38HmnbiY9yKwVXFhZmYCVX2GP2K6/rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=L682pwSU;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546A9606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546A9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=L682pwSU
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso1158429a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:43:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626632; x=1798231432;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jvYmkVAdJMAu2r2WGFTSAspNKXEidNF/eZc5ZUaexRw=;
        b=CTonEFB93Bs2K9n2tDbC1E3FLjSIfpL08sl/nH9EuRQPJlc9xt+0UUsfbO1iCupMvK
         o9dAohNo5MPs12rQu6E9wUO0grqTiGoLPPkqJDbNB16DULeXdgd3AzscwAjy9iJ8nHKa
         ZjfahC9b7Rxc109MI/pLzQ9wNDW7I2OA4l/30HA7ee63H44uE/tGTn/vj4blcFe1q4ZF
         7l3mfKyti50A9LMUA0oKB31zU1HdcVARKHeooxzuFqsbEo+z5RbaXyOSuxbM1wB1anQ8
         NsHlp859CxHXqkHWymQN0xKbiUqHNZQIg496lJix0m7zVDdCtNyImmY3k81ImZ6ETMkg
         thzQ==
X-Forwarded-Encrypted: i=1; AL+hErEJAyDTnSK1Pk1ER/y66Q+rp77zbf23npyW8ZYvJ4QXjXVhLkMYVot1cikPGsq7XbFEavtr7TPyZ6XVLcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRPhvRzgQhocuKTeLhL3YvvEUjiczJZUN5+g4ZJeeuhuToKp48
	Lm5FJx9CsKLE6P7G15yj+LX6Nnc3n3KT3cWyr1R9wbAMckRq0v0P0ERN1hMbHC974DSo0VYZZNz
	+5sOIhfbVX4MTDhTJUN6hbFYHD1+FPBVMDg31dmfmbh5upS4Xbb0ppjmouU5TZpheQsbKzwunXD
	nPp2R/pFBvReqy+laYPoQTZjQixhFJr43yUyqWm2BDDT1l9hNm7LcHKnXA/CLJwYrnCuERh3HhE
	DIqUaf0ms6Kk3a8
X-Gm-Gg: AZFdTZeeFzWUf35U0yK1K4BHxNLVGfWIovAj9U21sxx9AeQnEXcFGorSdHUDGYVRcTT
	aZMxCVvAjD1wsFXIH6eBfdBaIPECor9MfrSRbGlPUOxYRGXLncJiF5SDd9JeJl8ITvH2AlrFT8v
	0i/ac2DGJM2ANINhpOQRQ3SAWfs6Bx4dSfCvce596iRZKA36mPJp38y5a7dXVc6ZiME/th7QEDg
	wA+Owav425F73VS5oPncJx49J/CJZwtxYW4B1hya+zYVemKNIoyaNDpk7Vy46UFoHK26axPPxjn
	PvwkWaJOLoCjOyd44JQtVNu7x8JJhuj3W3xZ12klJAd2O/+GQy+I0XV8nAJtdHykMupIliH7BjO
	n+eOmhU1pw5kCModb8tmBZT1wy6imGtGXkYeoOIpQoyT6LEd2LZYReZOCjWHVcZJvr9nEEkZ47d
	5Nm4wQVGGgT4ePBkwRDmf0lW2zsE1H82b1+8EuBqlD05k=
X-Received: by 2002:a17:90b:3b44:b0:3b5:a3:442f with SMTP id 98e67ed59e1d1-3b97029e933mr5743737a91.41.1797626632513;
        Fri, 18 Dec 2026 12:43:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6a5f76dsm328016a91.8.2026.12.18.12.43.52
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:43:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b6202bd4a2so5291008c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626631; x=1798231431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvYmkVAdJMAu2r2WGFTSAspNKXEidNF/eZc5ZUaexRw=;
        b=L682pwSUTYKjGMMYNEq/J/cNFtVewJ/0pezNts76Qa6sDeakZ49w6gQMZLc69WamDa
         w9gs32ifG0IVE76w20rEXdHvrIIc7VSJhRusxa8CEsBUw25bKioY7cGIOHUROHXZpyJZ
         CaNG464PvMuoW/S0s5eE998Ip4eZ6F+LzxBHM=
X-Forwarded-Encrypted: i=1; AL+hErFreUcvKa04m5ENWNoKBuKnzfXSKNHNImbr4tfGQmU6wAaEQ0lvAhKNTg61MfmmXLaVNmGRmFHI6VL2Z6g=@vger.kernel.org
X-Received: by 2002:a05:7022:b14f:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1bc0acc8857mr6890613c88.14.1797626630839;
        Fri, 18 Dec 2026 12:43:50 -0800 (PST)
X-Received: by 2002:a05:7022:b14f:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1bc0acc8857mr6890579c88.14.1797626630143;
        Fri, 18 Dec 2026 12:43:50 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:43:49 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Subject: [PATCH v8 0/6] mmc: Add pstore backend for crash dump storage on eMMC
Date: Fri, 18 Dec 2026 15:43:34 -0500
Message-Id: <20261218204340.226441-1-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This series adds mmcpstore, a pstore/zone backend that stores kernel
crash logs, console and pmsg data on a partition of a non-removable
eMMC, and can write from panic().

A panic write cannot use the block layer, as it sleeps and a stopped CPU
may hold the locks it needs. The backend therefore builds its own
requests and completes them by polling, with help from the host driver:
patch 1 adds the panic host ops, patch 2 implements them for SDHCI,
patch 3 for CQHCI, patch 4 allows them in sdhci-brcmstb, patch 5 adds a
card event notifier to the block driver and patch 6 is the backend.
Hosts that do not implement the ops, or use the command queue without a
->panic_disable(), are refused at registration.

Changes in v8 (addressing v7 review):
- SDHCI panic ops are opt-in: a driver sets sdhci_host->panic_write, as
  its register accessors, reset and CQE code must not take locks or read
  the time. sdhci-brcmstb does (patch 4). Hosts with quirks the panic
  path does not handle are refused.
- CQHCI: cqhci_panic_off() needs the host's ->panic_disable(), halts
  from the CQHCI_HALT bit and waits up to 500 ms for it. It also handles
  tasks that are still queued while a recovery is in progress.
- SDHCI: the controller is put back in legacy mode (default IRQs, no
  tuning) in ->panic_prepare(), a request that falls back to PIO fails,
  a controller that does not reset is marked dead and its DMA buffer is
  left mapped, and a poll timeout is no longer reported as success.
- Core: mmc_panic_claim_host() rejects a gated clock, a removed card and
  a host that is tuning, and keeps panic_cqe_tasks across retries.
- Backend: CMDQ is disabled after the user area is selected, write
  errors are picked up after programming, the card is quiesced before a
  panic write, forced programming needs eMMC 4.5, the partition is
  verified after opening and checked against its live size, and the host
  runtime PM reference is kept when runtime PM is not enabled yet.
- Known limitation: the DMA mapping is still done in panic context, so
  hosts behind an IOMMU are refused and hosts that need SWIOTLB bouncing
  are not supported.

Tested on an arm64 STB board (sdhci-brcmstb, eMMC) with the command
queue engine on and off: kmsg panic dump (sysrq crash) and pmsg recovered
after reboot, also after an S3 suspend/resume cycle.

Kamal Dasu (6):
  mmc: core: Add panic-context host operations for pstore backends
  mmc: sdhci: Implement panic-context write support
  mmc: cqhci: Add panic-context CQE off
  mmc: sdhci-brcmstb: Switch off the CQE for panic writes
  mmc: block: Add a card event notifier
  mmc: core: Add MMC pstore backend driver

 MAINTAINERS                      |    6 +
 drivers/mmc/core/Kconfig         |   17 +
 drivers/mmc/core/Makefile        |    1 +
 drivers/mmc/core/block.c         |  108 +++
 drivers/mmc/core/block.h         |   29 +
 drivers/mmc/core/core.c          |   98 +++
 drivers/mmc/core/mmcpstore.c     | 1146 ++++++++++++++++++++++++++++++
 drivers/mmc/host/cqhci-core.c    |   60 ++
 drivers/mmc/host/cqhci.h         |    5 +
 drivers/mmc/host/sdhci-brcmstb.c |    2 +
 drivers/mmc/host/sdhci.c         |  301 ++++++++
 drivers/mmc/host/sdhci.h         |    9 +
 include/linux/mmc/host.h         |   44 ++
 13 files changed, 1826 insertions(+)
 create mode 100644 drivers/mmc/core/mmcpstore.c

-- 
2.34.1

