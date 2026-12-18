Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605961;
	b=g/N+QCoonTcrT/WV4fpn1E/VBXje86nmIx4JuzxioOTUjW//fm5KKfJq+XNLQBrkKI1B
	 SRALaGQbJOUXWw6bGTiIFa4ND1FW36lShSmpfXdC+qQUYgEUIDhuMV3MfM8N7i7gz0Pjr
	 1RlruHEUIM05zmrkChwvnYYURgU5c1vLoSudltD64PGp1x9YgyW3Mqe25LPJapTXxFWZi
	 7yu5bLJ5oppNy1ghA0d2RtVmNfgDfcDdPe4jG3VW3xZii/kVQkIZmf7tatKjQJko3l4Rw
	 yNhjWhdQEVzGeNpf3g0ZT6LnukQsHWpD6xFXze0mOfEBWBHMxPlSLujfTz27xnfADWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605961;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BXNmetsPXakIM4eEaBmMwqFmYwWt4JTRaZHlwr1RNjM=;
	b=jFzfmelqaQO9aCwFQQK2ZkJx+8OTKkvoZOBmBZK6akh9ACqmRi0vVQU/GZtHTS9mUo7I
	 pu/PTE/+DrKRQMig6RtJ1iZp5ME94xR1LQQh3GuXPQDRBbBpTH+YhuHIpAdTh6irFomVH
	 rrL068Mwum36K9NAa/MSloNwAdKvGLdEsxrLjwk1m6WCKpJvss9GQwPx9XuE8FOtVxiju
	 1LVwqClwqOYBol0bfhggbqeis/MFz3rGNHKY5s1mj2LWvcRoO4mB4tCi0v8O3UzfE41VO
	 qsEHsx3SBsdGk4Zg6zIc0UJPr7ORMxOm4efbHFU3TIpRUzFt7AdLPgowpzKRyWNZfIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PRvg8dxm;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DF7606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01DF7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PRvg8dxm
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797605956; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=BXNmetsPXakIM4eEaBmMwqFmYwWt4JTRaZHlwr1RNjM=;
	b=PRvg8dxmC856JdaQO7WuZVHz0GYnxFuwR8OIfvg+2QVj83dAGf3WRbb5B8+R8AjBZxyPmdOiMHXhysa4EcloX/ylLVGZ8b3XsiyVjGlKWS74J6unvOZXuvmGyOWfpyDWZU3Lyo7CXBV10SXz5PAs4hrxfSak0W2TXl4w6YDjA+c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHeoAPO_1797605944;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHeoAPO_1797605944 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 22:59:15 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: joro@8bytes.org,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	will@kernel.org,
	robin.murphy@arm.com
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>
Subject: [PATCH 0/2] iommu/amd: Fix log IRQ disable and stale GA log status
Date: Fri, 18 Dec 2026 22:58:32 +0800
Message-ID: <20261218145834.1269554-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

The AMD IOMMU log interrupt status bits (EvtInt, PPRInt, GAInt) gate
MSIs on 0->1 edges. Two problems in the current log handling can
silence a log permanently:

1. amd_iommu_handle_irq() clears the status up front and drains the
   log in an unbounded loop. Under high-rate logging (e.g. AVIC GALog
   entries for non-running vCPUs), entries arriving mid-drain raise
   intermediate MSIs that count as unhandled while the previous
   thread callback is still running; the spurious detector eventually
   disables the IRQ ("nobody cared"), permanently for a dedicated
   IntCapXT IRQ. The unbounded loop can also keep the thread running
   indefinitely under a sustained storm.

2. GAInt and GALOverflow are only cleared by a system reset or an
   explicit W1C, not by toggling GALogEn. Neither
   iommu_ga_log_enable() nor the kdump disable path clears them, so a
   stale GAInt suppresses the first notification edge and a sticky
   GALOverflow stops log writes without ever raising an MSI, leaving
   the GA log permanently silent after takeover or kdump.

Patch 1 reworks the handler into bounded batches drained from a tail
snapshot fixed at entry, keeping the INT bit set for the whole batch
so no intermediate MSIs are raised, and re-running the thread via
irq_wake_thread() instead of looping. Overflow bits are cleared only
by the restart path, which runs in the same pass; if the readback
still sees overflow, another pass drains and retries the restart.
The existing ERBT1312 readback is kept.

Patch 2 W1Cs GAInt and GALOverflow in iommu_ga_log_enable() and in
the kdump disable path, matching the clear-before-enable step of the
overflow restart flow.

This series is based on Linus' master tree (7.4-rc7); the exact base
is recorded in the base-commit tag below. Patch 1 leaves overflow
clearing entirely to the restart path; neither patch depends on any
other unmerged series.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>

Guanghui Feng (2):
  iommu/amd: Fix spurious IRQ disable from high-rate log MSIs
  iommu/amd: Clear stale GA log status when enabling the GA log

 drivers/iommu/amd/amd_iommu.h |   2 +-
 drivers/iommu/amd/init.c      |  24 +++++
 drivers/iommu/amd/iommu.c     | 166 +++++++++++++++++++++++++++-------
 drivers/iommu/amd/ppr.c       |  18 +++-
 4 files changed, 173 insertions(+), 37 deletions(-)

-- 
2.43.7

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
