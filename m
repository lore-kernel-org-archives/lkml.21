Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370051;
	b=JivrMpZ6WCfXFSuCIbGYjLdP8CxnkUZ0YIgY+aEBmJLMluQXEN4PcuuD24WR943aDpu8
	 DCJDoq6ibUIXcVF8FaapXwnR71lYWu3uXBXKYNohKhwgh4KHFjcjV5tAPFHu7o3VbIOod
	 AA8tbF5KTQrwS+yQ/vXus1zKKP6l/101lgF+Pj0CuPVB90xGZ660CNKp0F6NhPHRKQpPP
	 ckym/iosGn3hXiclgP4NzjPtX1i/JnorBFUTSNvoCRLLqK8IJf1M+9poOXR96z7XbcUUH
	 bzELQUch3J0YG0iewDpiL7HPefZ4gQ3RO34BU3t7VXYmYBJXaprmh8Nu1DC9zTQarzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370051;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=ZMNtqhJORsWfb/qQcro4x1vCmQ1SD8GZocv9Kh4u+W8=;
	b=Efajieo5K9VMpDJeVmp6Utjs5jtT9C3VbhYXAe0wL3LN3nNlxmKweVRtqfIH3wRSLfcl
	 nut+FtxAIqbgywAWXCWh/y+YzKkNqRX6SvFnHzF8j2xpJjOiKbFCYBlY34bMJCrCklEpY
	 VSFmyWKKLJOxkhkmuSLdfvAZGDwnmjJYipQqudpgupl+4esoMLPaFm6BjdUCqbJ25GhMr
	 p/nREX8ha8zELR/fVVnYqEv1kzjNJv7tFZCmsJD4ZOSkmCl/BI3WtqBaCkd3f3B4QyTnz
	 pfX9ZI8GFS85qFs0tTobmg99npL3mC95ofpvlVjlMfNeqvgZircek9o+ZlgqZ8AscOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="B9/IcLOl";
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7DB606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E7DB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=B9/IcLOl
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1920253eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:27:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370050; x=1797974850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZMNtqhJORsWfb/qQcro4x1vCmQ1SD8GZocv9Kh4u+W8=;
        b=PuGJlFhL2jONiUZdKnl4CA3rT94Iuw9C/XgQP8ZmF1IJXro5Cnb3N9YHWjLi9GpYl5
         Cou2UzkoU4m4PEZKIElmIG1e2t9U0MBYtIemUEI5NsB8U2UovuAVL2Ca2hB5EbGjHTuB
         E+uaSFuUF8DVtmoX73uzIkdT/GbdosFQUH/tdJUPQ2tKwl7VB6WcWrT8jLDtXM46MvxV
         QAmeUQQM0f7MSDiSqdY2vQUS1WUJAMpG6ma3Fm7JP8rB62qwgaIIPWcE2Q95mNczKrsw
         Ym2aANUp4HW0T1AVRhDoNoIHANcBRhYCcnlLjSZ9ZMJ2nkgZNfx+M6KZTAl8Xq9uUvQg
         Iwgw==
X-Forwarded-Encrypted: i=1; AL+hErGfESOYhJJNdyR4+xWxEu5TsaAfmHTgTSdyNNRrJnY8+wYCkj0PHtcw3RRUmluNLW1tcR6h2JAKx4zrUsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlnTuEbI84AFNzkT09ApEDm/I5BVeTnX4EmLVV3t1L41Y5FpWU
	1qiltrjs2FComX10+M6YiQ1S5NTZ0QsPVC6i634mLSDu025FQCjtWl5pOenf7+30y6qoWm3vl6u
	T0Q06wd49QJhB4p/ouU4gPP2fX52lCFNfxAXXQ4VqyDbSbYboGkAG0cUTgEOjbtpSSyMqG6FqtE
	ioWoYBY9qenHg/OLyKQmZ9px9bTBQHdQUAzXdYxQF31T95idxvBuuP2wRIM7CbIEAlDXs/ygESJ
	IioANIu1jN/na6H
X-Gm-Gg: AZFdTZcSOysnTI8VVSui87G2ggrIEkTeUzAJqZl4p3zeenRfcn5PQpl+/L4ZcMU2HzT
	3gH6FKz4DhLFgE7daYDsDhxHOGPZmxeTQgr7jwdTiczdmt5j6INUdFOArCARlRpXiLOWylL9e/z
	7bi3H5Md3qfuR/ytE4svF8ExzbZFu/0VimMY3d7iTTypmr7LG7Abynf7SjWllqWc7J3nODl5rC7
	a01/3wUEgw1S+vdI6LwT0UXqAL0L2D3nVxdwQEWoCkwByQMH/H31RZZZu9rL4WYFW5JyWkSXdDB
	2tyMjvVVEY/JchcTFPYHraqAAtaNAPQKdB0uhXNtq4pL9xvTEvI3hWh028/aiRSLbiaDBJm93B/
	VlVjtcnbw+lPjBiSvsnV39KufB8cF2R6Y3t3oiZ1VlSti//+ckHzrUP3ZJkJl/8YMSd6xmRnggj
	dFpxd5OGQvlXL60ou/nPiaIQf7auRgGg==
X-Received: by 2002:a05:7300:1913:b0:386:9ba8:2864 with SMTP id 5a478bee46e88-38a53bcb67cmr993164eec.0.1797370049945;
        Tue, 15 Dec 2026 13:27:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a418b6876sm303122eec.9.2026.12.15.13.27.29
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:27:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f81059so1070800c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797370048; x=1797974848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMNtqhJORsWfb/qQcro4x1vCmQ1SD8GZocv9Kh4u+W8=;
        b=B9/IcLOlUkA1BL4CiAiUFzvhyCGUzU+4qrsNI0pvH8MrKFCdF5nxww0FEuUJ/Jlaof
         MlqLQuSpnys+q7b2qeJ+wdv0tSvBdbGN0jR8Cz6XkyuhBpj83R3aBwH2xb0/UwipoeKn
         g9EirHsWdABFpNqOj4U52q/L8yE7Z1cDlmBX8=
X-Forwarded-Encrypted: i=1; AL+hErEXtDQyES2Du5uDxQrbbOH+LoQ0NySPWObA//wuWc/mSi0UgeszUUmtWl2QQHjMdg2y6IjcBbfnI63uIhk=@vger.kernel.org
X-Received: by 2002:a05:701a:cc44:10b0:1ae:b906:7733 with SMTP id a92af1059eb24-1b85922fd61mr718986c88.23.1797370048072;
        Tue, 15 Dec 2026 13:27:28 -0800 (PST)
X-Received: by 2002:a05:701a:cc44:10b0:1ae:b906:7733 with SMTP id a92af1059eb24-1b85922fd61mr718955c88.23.1797370047375;
        Tue, 15 Dec 2026 13:27:27 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm6121651c88.0.2026.12.15.13.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:27:26 -0800 (PST)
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
Subject: [PATCH v7 0/5] mmc: Add pstore backend for crash dump storage on eMMC
Date: Tue, 15 Dec 2026 16:27:13 -0500
Message-Id: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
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
patch 3 for CQHCI, patch 4 adds a card event notifier to the block
driver and patch 5 is the backend. Hosts that do not implement the ops
(or use the command queue without a way to switch it off) are refused at
registration. Controller drivers are not touched by this series.

Changes in v7 (addressing v6 review):
- The panic write path is now lock-free: new ->panic_request() and
  ->panic_poll_completion() ops start and poll a request using only
  udelay(), without host->lock, timers or ktime.
- New patch 3 switches the CQE off from panic context (halt it and
  discard queued tasks), as CQE requests cannot be polled. It needs no
  change in controller drivers.
- ->panic_prepare() refuses hosts that are runtime suspended, not using
  ADMA/auto-CMD23 or with a custom request op.
- Fix 32-bit build failure (u64 modulo) reported by the kernel test
  robot.
- Check R1 status errors after writes and switches, handle unaligned
  buffers, reject overflowing offsets, use an exclusive bdev holder.
- Fix an unload race between the block notifier and the pstore device.
- Known limitation: the DMA mapping is still done in panic context, so
  hosts behind an IOMMU are refused and hosts that need SWIOTLB bouncing
  are not supported.

Tested on an arm64 STB board (sdhci-brcmstb, eMMC) with the command
queue engine enabled: kmsg panic dump (sysrq crash) and pmsg recovered
after reboot, also after an S3 suspend/resume cycle.

Kamal Dasu (5):
  mmc: core: Add panic-context host operations for pstore backends
  mmc: sdhci: Implement panic-context write support
  mmc: cqhci: Add panic-context CQE off
  mmc: block: Add a card event notifier
  mmc: core: Add MMC pstore backend driver

 MAINTAINERS                   |    6 +
 drivers/mmc/core/Kconfig      |   17 +
 drivers/mmc/core/Makefile     |    1 +
 drivers/mmc/core/block.c      |  103 ++++
 drivers/mmc/core/block.h      |   27 +
 drivers/mmc/core/core.c       |   87 +++
 drivers/mmc/core/mmcpstore.c  | 1051 +++++++++++++++++++++++++++++++++
 drivers/mmc/host/cqhci-core.c |   44 ++
 drivers/mmc/host/cqhci.h      |    6 +
 drivers/mmc/host/sdhci.c      |  270 +++++++++
 drivers/mmc/host/sdhci.h      |    7 +
 include/linux/mmc/host.h      |   42 ++
 12 files changed, 1661 insertions(+)
 create mode 100644 drivers/mmc/core/mmcpstore.c

-- 
2.34.1

