Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834504;
	b=wP2ij/R4wJMZvBuC3WO7HkaJOLjMTAArQd54IKAONXXSMA9/sCycRpanq9g4IoucjiOL
	 /2IPeKEXsD4SzXFZsSCG96BL7nykd+irYCE4wFhfxMSuP/JdZNsVG3S8pCk/uw2tRMn/l
	 bvHKbpp0mg7swHBJ3HreTIitHk5TfHMc1HSQGUXGTmVDVVR2dQoCzjN25WemVXHcf7c1M
	 r6SQ1WcXxAqWTUbMpxa4HO6xILjOTI4he/2Rk/gD6UeujiQP4VAsj4eTEiQI+FlFq5jgO
	 6SYPYxFLnXSa9NMLeq5QM1SQhCAf6mQiuNeOd8JsESeQ+GOEnHBfJLt8frekboktYmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834504;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=GFlbwlqNoLrbr0LRvdybctRJWfodeC5uXq/j0Uqhc8k=;
	b=ROfmQoNzMq2hqp3gTDVwqb2PJnJByF3pND3xrxGT8T/SgIQUz7R955AZxsJu16esVBOt
	 4Leey6bZnQrBAQuyCalfqvR3cwYmkgI5iw2jIVfQBpX3fKsKg0+GbMQAyHzSN/wj3jOZC
	 HiLOE+J8BXw4xE9MAuMrtsBFykge5vznh0ty/IpQQldbZi0iidhYReWw4AHqFZR+7Ti2A
	 POU+b/FxkeRzK2hIsz5CuRxFrTDJwuj3IIdhfNfD/9UaiSdhm3bWaEtMvZOw7zCUCSMzM
	 7yduYXoDSfXKvsjHkm6ee7nx4ml0I0YnslTfZ9OiW2xeWPXaodvCLdWmvXSi5LdhFJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OREkc5OQ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4054E60A2631
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4054E60A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OREkc5OQ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EFB291477;
	Wed,  9 Dec 2026 08:41:40 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 053C83F7B4;
	Wed,  9 Dec 2026 08:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796834503; bh=ndj9poKrKEq7Y4nqhE1fj7aBKaJ5YLmYvCiUivjxuTg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=OREkc5OQ7UTgOEzUl72kdhILmfkYcwTcNg7rb1qy9TswOSIFrFIX8J16w2Gy7NU2h
	 3/sz2n58+SJPt++JPkgI1Tr/XGTuT7wOiCFeVEiLoGySP0i2Ll9b481wVTggAMkosi
	 TnUUO4BnqTUq1/o5hF1gd7Y0chgBVwLOLGjsL/14=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Wed, 09 Dec 2026 16:41:06 +0000
Subject: [PATCH v5 13/13] irqchip/gic-v5: Serialise IRS synchronisation
 requests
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
Message-Id: <20261209-host_gicv5_fixes-v5-13-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
In-Reply-To: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
To: Marc Zyngier <maz@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Timothy Hayes <timothy.hayes@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Fuad Tabba <fuad.tabba@linux.dev>, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

IRS_SYNCR writes are ignored while IRS_SYNC_STATUSR.IDLE is clear.
Concurrent calls to gicv5_irs_syncr() can overlap, causing a request
to be dropped. A caller can then observe the earlier request
completing and assume that its own events have been processed.

The existing host caller is serialised by the LPI irqdomain mutex.
Upcoming KVM callers will not share that serialisation and may run
in atomic context. Serialise the request and completion poll with a
raw spinlock, and use atomic polling.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
---
 drivers/irqchip/irq-gic-v5-irs.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
index 4edf787f3f97f..ead76560ea08f 100644
--- a/drivers/irqchip/irq-gic-v5-irs.c
+++ b/drivers/irqchip/irq-gic-v5-irs.c
@@ -10,6 +10,7 @@
 #include <linux/log2.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
+#include <linux/spinlock.h>
 
 #include <linux/irqchip.h>
 #include <linux/irqchip/arm-gic-v5.h>
@@ -22,6 +23,8 @@
 #define LPI_ID_BITS_LINEAR		12
 
 static DEFINE_PER_CPU_READ_MOSTLY(struct gicv5_irs_chip_data *, per_cpu_irs_data);
+/* Synchronization requests must not overlap in an IRS Domain. */
+static DEFINE_RAW_SPINLOCK(irs_sync_lock);
 static LIST_HEAD(irs_nodes);
 
 static u32 irs_readl_relaxed(struct gicv5_irs_chip_data *irs_data,
@@ -507,10 +510,11 @@ void gicv5_irs_syncr(void)
 		return;
 
 	syncr = FIELD_PREP(GICV5_IRS_SYNCR_SYNC, 1);
+	guard(raw_spinlock_irqsave)(&irs_sync_lock);
 	irs_writel_relaxed(irs_data, syncr, GICV5_IRS_SYNCR);
 
-	gicv5_wait_for_op(irs_data->irs_base, GICV5_IRS_SYNC_STATUSR,
-			  GICV5_IRS_SYNC_STATUSR_IDLE);
+	gicv5_wait_for_op_atomic(irs_data->irs_base, GICV5_IRS_SYNC_STATUSR,
+				 GICV5_IRS_SYNC_STATUSR_IDLE, NULL);
 }
 
 int gicv5_irs_register_cpu(int cpuid)

-- 
2.34.1

