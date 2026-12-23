Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033031;
	b=DOQhvgrCX16Zmwrx/zmva7Xpm6cHGVWWDbnGphNfU4uCxEgKP6p/FlneUlXcmL21L1OR
	 f6DKQCzDMibvFRYiWvQbqfpsEwJ6RcnPmrOQsjanMKSiOmCXaeq+6NXE3UJCK7OhJaYA/
	 i1h6EvtsmHndPgqlQitrwHYUtD4OqzgFYwWXZ+x57PWc4Ul8IKCj5XBL9IsH6LbB3Pc4H
	 XgAfaagwJI96HK/Yp9xj/0YUAwVGM7FQf+kM9/77Nnp9I5rdB9NDuSMnKbRoSGQ+6ItvQ
	 0FMt2/YPo3yPJwtKWmVldlVt63+p9UMBXflVupKZZM5J2CJJu5FrpiGKmcFfmYQZOUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033031;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3OOvY/9Mz5kRyvhONlikYer8VK2SmPQ3uhh9YwwumQg=;
	b=S/c1Gs931Ari+CBkUE53hETSflgmblF5ijGvp25q4ctGc7CancXHyaGdp7DLrZvaYOTy
	 fy5uuR87V/EbPsrb61c7u1FVJVgIx3G1kx0m2p/Rse+HvhRsNoviMAuaPy9s4nyrE1nE6
	 BXBJ6hVp2mm9bo3Jhu5gGBuPmKKTJq55QW5I4xS8PEDVmC+VD6i6ejSLbUChrHlKDJ9pI
	 hLGowgAVo6ZglRLFUWLy6gnad1TBSv7aFKxyoBkCjF7VBekbskFjpYa3DYlb6Xo5a4ddD
	 Px7WgZd8hoO0h95q5TBOSQGBFCPurjw3aIyDMVB0z53DX8mMV01c+14eZ0pXz1xgPjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mo33HVaI;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15221606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15221606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mo33HVaI
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D4C841477;
	Wed, 23 Dec 2026 05:37:07 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A9A303F85F;
	Wed, 23 Dec 2026 05:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033030; bh=qmsrn32ARmQbn2k9S3QUDARDZWpbzuejKxZ0HAGUhw0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mo33HVaIkTmOyX5G6Up4OkkG39xym6y8gI0y8pqHG93UGWSJylqNDHwXQ4OKAAcsb
	 ilZxa8LAyAtqH6Gcs5vEYu1/E5C6DwVJN6gbRp9pa5DfwHxMXg2ZyffqNzMI4Qmf7e
	 wdCreShFWcfQAWrECMMZBBPWESdIonwC+Us9+NQc=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:47 +0000
Subject: [PATCH v4 03/20] coresight: trbe: Clear stale external abort
 status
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-3-584bcc1bd974@arm.com>
References: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
In-Reply-To: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=1280;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=qmsrn32ARmQbn2k9S3QUDARDZWpbzuejKxZ0HAGUhw0=;
 b=BR5XllsQzSYhYOgk2IofUJyjhNQfAoGmYxuZL/ayz9j1NypJrtewuKtUMxUasG6+J9rV/9n+o
 8sVLy5yhfm/BnQTaCJIvZfvYh6IW4bOyVEpEcw785/gn8Lh2ax9xhUi
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

clr_trbe_status() clears the buffer status and syndrome fields, but
leaves TRBSR_EL1.EA unchanged. After an external abort, this indication
can survive into a later perf session on the same CPU.

Clear EA along with the other status fields while TRBE is disabled.
The status captured for the current fault remains available for
classification, so external aborts are still handled as fatal.

Fixes: 3fbf7f011f24 ("coresight: sink: Add TRBE driver")
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 9f4cdb6a208e7970ba8a2fc2ba4a35a7d842ec89..088ee15bfa4cc5dd938bba908ac28c69badc5ded 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -618,6 +618,7 @@ static void clr_trbe_status(void)
 	trbsr &= ~TRBSR_EL1_IRQ;
 	trbsr &= ~TRBSR_EL1_TRG;
 	trbsr &= ~TRBSR_EL1_WRAP;
+	trbsr &= ~TRBSR_EL1_EA;
 	trbsr &= ~TRBSR_EL1_EC_MASK;
 	trbsr &= ~TRBSR_EL1_BSC_MASK;
 	trbsr &= ~TRBSR_EL1_S;

-- 
2.34.1

