Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861031;
	b=DG8qmFfj1guWlUc6uwGS3bhOCP2MM5O79X+c1ZkbU/KMgF5vOfivmAlBb1ftW99TYTLZ
	 SMbSIlTt3TodwLkGEQkxnEnZKw5yTjIeprKnpfrUrDOFcn80gwhu4foQh7zV8E+bEgMk6
	 sdcQ5vX4o6wsgELlEtUe1+w8rSEKdP/54Wjh0WQT3u8OHmnoGf1tChiCllJ7qcxm3Dl7Q
	 lO1cKfWBgtpFLq72E6Ryxl9nEJgo2S9XYzpk5GkDeIzBpR3lqtiOpvPVO/vDKhBSx0U3o
	 yf+JxWL8gMVcYN5Cdgj9FQ7ArraYmcDnovK8YlRQhhYSuH5R0qUXuhcfBghiE2g3Paw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
	b=ZvJFv1GswJ0GwkhEiH9rOPLfRBHjzGfZK93n1c3WEuE2s3H0NkQVuAImEa3y3X9bDKuq
	 PepCz/DGYMGdNkcZtjnSuFfroQRF9yoV9AkA5cl6/AXxvEpxB7t1Mn7pqkyq77ZbqwzPh
	 Nrwg6OW5CsaR1TrT1XdibeiEsVpuF3356tCTSU3sN4ok03kwGdmTFEjrx81KzDL+twYaq
	 4674vvKE1Q8wug6TEINP9mKIv4Pi/1+VwZldRB9/c2BULUR0zVSUxVDPXpX8xjflMRkXL
	 pGK0kGeGLKV7dJaa4OPkVVfre6EzcFYsBExYr7MzEJuGKR+Znbt8y4pwXvr2QiZYUdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhttKJxz;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5F4606A33F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5F4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhttKJxz
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so1252989b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861030; x=1797465830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
        b=jhttKJxzW9mRH4iBMc/xp3ZIfezody00sJOFelWyojyEEuYwEroRX1G9TzB/xEbKW0
         znXaxS/vqAlzW7sQmMrp/oDODOnkwX6cNNXF4pYJLjLb1dN/nYaPuJEvRhPrElSxsQ7+
         5+stZz5Lohp2svtg8zLiTQKxd5Kz+LjOlBUS2gvTTX+4D6q2SLDPsYqIqQ4x8kmiihjO
         2Fjjtvh+DyJcinnCstGrh0YzoJ7LkksJTDWdgvmGkAOEXqukX8IpOC3WZjE7cDvA4A/N
         0fJ+RZVi2oJZ/2gZqyVrRQzWVNRsn20CraIFEdPn9HjUm+k+AEOtUmzC9HmrtusM/Wuf
         EIww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861030; x=1797465830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
        b=ScOHcEtyHn4pNNpwr3lz/B09I/T1Q1iBoq8dYQsbsWAWAucGMHN7jgbx8E0B+65Or6
         CHYmpL+5l7S0SphQfzVUrXnPMk3DCAar31N/OVOjG7Qix9tTMLTry44NjQx1SE1486L/
         /esL3YNWccnaN8gZDXgOc+awpFiZw5SwO525ey2dGCg4Z+7t5lzQs/EwvdUnHQbUNS2n
         T7m2tgPLGPnLhjn1YWw6W+gEvgmEXLNiS/1L4CDnoqt6yIT1x9CwaxnQ76Y3uex0eflW
         nVpIMXqUmkNvrJiMDK2AqtwWq45PMN7IItMzp8VGTmqUkFX5nJ16zZsRhBt1wgKSQVcK
         MLXA==
X-Forwarded-Encrypted: i=1; AL+hErEAAvSUKHSIVzm5A2+ihPtg/GfqaHT7NWFoDzYntG+SYYreLoS85mJwd+qMAFGumeMA0uVjz4FnyE4Zdcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5VRfcsjX3IOeSwnTawW7tHHyVM+Ag9EcUgk6dmx7XBOViNGWe
	wnfXpXwmQjXQPNFBTzcKjdX9U6bH090y8P5FwwQIM1iC1Ea/HkxCZnEX
X-Gm-Gg: AZFdTZdcg0FLUzxuOGd0PYt4uJOPY0LWBRXfzplojQP49mT2zL+XxWFh/1JxWuL3W10
	HL6h+wFarYDfOypTK8cI1NGge/u+N/bmFjYejgHTYYd/WU55Kifm0/5MVG/06IBorROP4p0Iq4F
	GGKkMzMHHi1+4JXteh7n6SEw+06rQX58bjbEq4Xzc1rH59SLZmWqq23lKEm8nuxqPslpFsXDe89
	flKEppn9UyFx4NphX/iMkSoaehxb3Dy5L3ixTu+C/higNEnBZ/tJYRWIWms06D6XiCmP/PJOBOM
	PeaJtS4lK2dAWxKUru6/XpEWJSwRu0xN3UhqxOpeMID3HIvgzXbkJwTV+AJ29zbVxjXdbWeGNb1
	N138/db6hS4d0TJCZYfDYrE5aBkS1VnRS4272WIEH9bfw56fMUNfSUSKXUmGKZH8LaVXwePvAYh
	dwJDGTqUDqYMoL/z14mNBbASxiAjZkesoZqTWcCh0dS5Ss4WeVJNqKGrNJbrifDRIhu/B6aQlez
	nhYqEh3OpdXudKQ1l5S9kWHAeEuNsERO5n6hoJ6PzvsfVYPqKEM6jwrhsPMBOSizA/fH2RxGRHa
	MNvaVqXc+tip1xIbn5vIHWhcamzk1NRSZ5pnTuHktDXDLX8jvNsnWHJT2fmJLxIHOfFVtWRpuYv
	HO61EzPlbLUlsQIo=
X-Received: by 2002:a05:6a00:94d3:b0:89a:19ae:10e9 with SMTP id d2e1a72fcca58-8e5000a73a9mr4422483b3a.38.1796861029755;
        Wed, 09 Dec 2026 16:03:49 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm845569b3a.57.2026.12.09.16.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:03:49 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>
Subject: [PATCH v4 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Thu, 10 Dec 2026 08:03:40 +0800
Message-Id: <20261210000342.1841100-1-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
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

This series adds the PDMA controller driver and DT binding for the
Nuvoton MA35D1 SoC.

The driver supports memory-to-memory, slave scatter-gather and cyclic
transfers.

Tested on the MA35D1 SOM board with Linux v7.4-rc3:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

Changes in v4:
 - Address issues identified by Sashiko AI review:
   - Call vchan_synchronize() in free_chan_resources() before freeing
     descriptors.
   - Add irq_lock to serialize the interrupt handler against
     terminate_all(), avoiding a stale status completing a new
     descriptor. Rename the register lock to reg_lock.
   - Use devm actions for hardware disable and tasklet_kill in probe.

Changes in v3:
 - Use dma_alloc_coherent() for the hardware SG table instead of
   kzalloc() + dma_map_single(); defer descriptor free in terminate_all().
 - Rename ma35d1_desc_submit() to ma35d1_desc_prep_done(); prep() only
   prepares the descriptor.
 - Rewrite the IRQ handler: read and ack TDSTS/ABTSTS once, then iterate
   the set bits.
 - Address issue identified by Sashiko AI review:
   - Terminate the descriptor with vchan_terminate_vdesc() when a cyclic
     transfer is aborted, avoiding a use-after-free in vchan_complete().
 - Request the IRQ after the DMA device is registered.
 - Use devm_of_dma_controller_register() and
   dmaenginem_async_device_register(), and drop remove(); a devm action
   stops the hardware and kills the tasklets.

Changes in v2:
 - Address issues identified by Sashiko AI review:
   - Program registers on descriptor start instead of prep.
   - Fix interrupt completion handling and return IRQ_NONE when idle.
   - Set PDMA_TBINTDIS on intermediate memcpy chunks.
   - Validate scatter-gather lengths and bus width alignment.
   - Fix channel request assignment in of_xlate().
   - Safe controller teardown order in remove().
   - Drop peripheral timeout support to simplify driver.
 - binding: describe the hardware in the description, and drop
   dma-channels and the dt-bindings header.
 - Use a fixed number of 10 channels and trim the includes.

Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>

Shan-Chun Hung (2):
  dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
  dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver

 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     |  71 ++
 drivers/dma/Kconfig                           |  12 +
 drivers/dma/Makefile                          |   1 +
 drivers/dma/ma35d1-pdma.c                     | 685 ++++++++++++++++++
 4 files changed, 769 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1

