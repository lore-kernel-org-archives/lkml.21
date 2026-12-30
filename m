Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624883;
	b=NkbYQ44WnnuBOfzMLCjguqUI1dy1gwxLgHDPnitNNynzsj38Gs5EHhmxGkK66uCfWG2D
	 1oUZBaKWxso4yDQ3GNz0rHhnj0xCa98KUBlLCYan7UM88hcAxxWzXcXfd1oSzPvFnrkgg
	 9o/p9Y094zlInNF6WthSuP6Y4qmbX18vONYLkbaM78UM19p3k8/pz2bOFsiFd6nMiWzIB
	 +6EtiuN6KWW2Po1y1/8yxgbeZISeqc/iyGz8gqI19o2psMN0hXsYPIuXV1wZ17eQWhWnJ
	 Bs2PETm9drkOPlnmz69No7pI4rXeIgc0mmTryL7vzPge3xzuAlXNyJtMyXAJQ5yiHcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624883;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KpB6LKm/flhzfmWntM3sT7+lWUTjzTwLD0eWLbFUpls=;
	b=HyaSMyUc3G/b8kB4Nu0xExtom+rgtOCGumWTeu5bjqnbssKRKVI84jio8s7C6e4VEhQo
	 cKtlY2eApwqSPvJkAjpAIz3GChMlZeA+tfk2QnKEqpKkvHH//9SxuHx/vPvzjM48fDaUT
	 KczNs6n42Zbao8M05EKsYn6+ynGEx/fdqUfWqhsEvnsdWQBxeNpw274yuH+h6gi7s4SfK
	 4EWYV/md5JiBrCGCkODnzWk/qXmV7t17VbemTYGRfsUx+tCy+nZmCkj1PJOgfxwLiiZLE
	 39DTAitPE5JEV9Eehlo1toZyufZkjRHNY+qMfS/Rulcxof93eEYmKHJrIRc2uSjhHpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AWWyNBqP;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52749606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52749606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AWWyNBqP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798624880; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=KpB6LKm/flhzfmWntM3sT7+lWUTjzTwLD0eWLbFUpls=;
	b=AWWyNBqPJasiwO3NE/kh/jAZR17KV3ApoAw86uE2gVt1y9vlhM7xUDdGOPP7zX0McWVGpxmZztxXJEIdWFgIx2IFHG/cBblO/tGpeslJikJKLVyic09t6cbOgmgUEF55jO2NZhGHGRmtOEc9FspuQBov671twdAnriuodnQ8Hhk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XJ5Aqjc_1798624870;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XJ5Aqjc_1798624870 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 18:01:19 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: ankit.soni@amd.com
Cc: guanghuifeng@linux.alibaba.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	linux-kernel@vger.kernel.org,
	robin.murphy@arm.com,
	suravee.suthikulpanit@amd.com,
	vasant.hegde@amd.com,
	will@kernel.org
Subject: [PATCH v2 0/2] iommu/amd: Fix log IRQ disable and stale GA log status
Date: Wed, 30 Dec 2026 18:00:47 +0800
Message-ID: <20261230100049.48356-1-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <mhrnh7cyat4cdc2rkouvrrcowjug2fwgu52jqt5rahzlpe24kd@cgiv6yo2tlqb>
References: <mhrnh7cyat4cdc2rkouvrrcowjug2fwgu52jqt5rahzlpe24kd@cgiv6yo2tlqb>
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

Hi,

This series fixes two problems in the AMD IOMMU log interrupt path:
high-rate log MSIs tripping the spurious detector and disabling the log
IRQ, and stale GAInt/GALOverflow status leaving the GA log permanently
silent after takeover or kdump.

The disable unfolds as follows: the log INT bits (GAInt, PPRInt,
EvtInt) gate MSIs on 0->1 edges. The old threaded handler (NULL
primary handler, so hardirqs return IRQ_WAKE_THREAD) drains in an
unbounded while (status & mask) loop that W1Cs the INT bits at the
top of every round. Each clear re-opens the 0->1 edge gate, so entries
arriving mid-drain -- e.g. AVIC GALog entries for non-running vCPUs --
set INT again and the IOMMU keeps raising fresh MSIs: clear, new
interrupt, clear again, self-sustaining under a logging storm. The
thread thus stays in the loop without returning IRQ_HANDLED, and
desc->threads_handled stalls. genirq defers the spurious check
(SPURIOUS_DEFERRED) and compares threads_handled one hardirq later;
only thread_fn returning IRQ_HANDLED advances it, so these continuously
arriving hardirqs count as IRQ_NONE. When irqs_unhandled exceeds 99900
of the last 100000 interrupts, note_interrupt() disables the IRQ
("nobody cared"); the dedicated IntCapXT IRQ has no IRQF_SHARED peer
or poll recovery, so log notification is lost permanently.

Patch 1 reworks the handler into bounded passes that keep the edge gate
closed while work remains, so threads_handled advances and the spurious
detector no longer disables the IRQ.

Patch 2 W1Cs the stale GAInt and GALOverflow bits in the GA log enable
path and in the kdump disable path, restoring the first notification
edge and log writing after takeover or kdump.

Guanghui Feng (2):
  iommu/amd: Fix spurious IRQ disable from high-rate log MSIs
  iommu/amd: Clear stale GA log status when enabling the GA log

 drivers/iommu/amd/amd_iommu.h |   2 +-
 drivers/iommu/amd/init.c      |  16 ++++
 drivers/iommu/amd/iommu.c     | 149 ++++++++++++++++++++++++----------
 drivers/iommu/amd/ppr.c       |  27 ++++--
 4 files changed, 145 insertions(+), 49 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.7

