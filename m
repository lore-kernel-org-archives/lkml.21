Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033057;
	b=yWfE/AfnzLfSGE/xR1yNqrnZ+FYgZIBCa2aULkkDMYzsyj/zUJN8LicoynQwr9xlsOZ8
	 Cj9BOXwoZx34CnGgXNQqDPmQ2D6D6YqzsJd0llq6gLW/KUTRCEKwffPGlI4m3fVz7fFrR
	 FxG5ZzHt8r7rQXCM//4ZjMJEmltMlr35sJtJUPHKjfD8v7YOwYnY5KrSI5W2yngqvg2HI
	 6JcXyZS83AB/MDhjKuHRIIn8lbatbZnzzXjRi7kAbeG9AiUzfkKMXjkLRb42Zo3fy6WPX
	 HhgNHzchCiwZWdqBSi04zcpXxY3sb8eEVcQDq2kGBZcBI2Lu392nvXiCeo8rIQPHihQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033057;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=BQq3nyxJAFyhPi9CJfSz6WCJ4C/TpiN2cckFanliIl8=;
	b=hBwo6Z1v02S6VtVgLaydHOE5b4svK+mW7WCqGHR31V6HOeUf+RUGBQTf/aonL2rZ76WJ
	 pyFsEX1YDiv9xbL61h0vvgDwjsvEH5tWXRBWZv580r1fqyU601Jzn9OT/W4jL9E4tL6Np
	 TTlIcMO0pjPIMolgwQ6gisRUuRkKn5kWkxKb7oi/WalWWRVgeYkLSCIonV0S5qt8uQO7c
	 OqMKyBslSu/M78kVeXVPiFXYFjQyNtKXtyUAJ01ZzX1ZK7Nf3ft8dBXFjZABgwCnOtGut
	 pI97JUGpLS4W5fEN0av8oVDJi9mIbs0PQsj/KEYqRxW6uVBLu1GArPUNg3hoUibLiSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k6CVWIVf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 535B8606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535B8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k6CVWIVf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0EDB71477;
	Wed, 23 Dec 2026 05:37:34 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D7B7E3F85F;
	Wed, 23 Dec 2026 05:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033056; bh=H/NUfuzXxt+dZHwZbFAw0zZK2Acce7yNkLWR2HWHCJw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=k6CVWIVf5CB++Q7TA2iID5HivT+9cPwlg0xDI3GQYTJ9AfQAF6Sc3I0EvNV7zF2Iu
	 l3/muaMZnzL4cTuCd2Qe/+L5Fi5Z+j0+ysYm+fApZG7HA1mJLeP50id0xDz8uVp12p
	 YeJ/C2BikOqoZ7z9AK1X0yB50b57puCdoChziPnQ=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:59 +0000
Subject: [PATCH v4 15/20] coresight: trbe: Simplify wrap status handling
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-15-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2746;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=H/NUfuzXxt+dZHwZbFAw0zZK2Acce7yNkLWR2HWHCJw=;
 b=avcKKW7BDShi+UX+wm82+MxQLsrvFYiyZlgJaimOg/Fj0p4JROk4/BkSEDeDoWXx11tdRPcCm
 5ZZlMgA/jZ+A9BQdnT8tHz5LLNxpH3pcr9YLm4Ljof5Gncqi/zReqZH
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

After explicitly decoding the TRBSR_EL1 EC/BSC values, the driver
handles unsupported or unexpected stop reasons before the WRAP check.

TRBE sets WRAP when the write pointer wraps to the buffer base.
WRAP stays set even if the overwrite erratum causes the pointer to
advance past the base.

Remove the redundant pointer comparison and erratum check. Use
TRBSR_EL1.WRAP to detect a wrap and drop the unused perf handle
argument from trbe_get_fault_act().

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 8c41ab850583b41aed78c769ad336fac34aeacb2..712c24737859e11c8c184ae5a30896e0e5c0f4a3 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -666,14 +666,11 @@ static void trbe_enable_hw(struct trbe_buf *buf)
 	set_trbe_limit_pointer_enabled(buf);
 }
 
-static enum trbe_fault_action trbe_get_fault_act(struct perf_output_handle *handle,
-						 u64 trbsr)
+static enum trbe_fault_action trbe_get_fault_act(u64 trbsr)
 {
 	const char *err_str;
 	int ec = get_trbe_ec(trbsr);
 	int bsc = get_trbe_bsc(trbsr);
-	struct trbe_buf *buf = etm_perf_sink_config(handle);
-	struct trbe_cpudata *cpudata = buf->cpudata;
 
 	WARN_ON(is_trbe_running(trbsr));
 
@@ -721,14 +718,7 @@ static enum trbe_fault_action trbe_get_fault_act(struct perf_output_handle *hand
 		goto out_fatal;
 	}
 
-	/*
-	 * If the trbe is affected by TRBE_WORKAROUND_OVERWRITE_FILL_MODE,
-	 * it might write data after a WRAP event in the fill mode.
-	 * Thus the check TRBPTR == TRBBASER will not be honored.
-	 */
-	if ((is_trbe_wrap(trbsr) && (ec == TRBSR_EL1_EC_OTHER) && (bsc == TRBSR_EL1_BSC_FILLED)) &&
-	    (trbe_may_overwrite_in_fill_mode(cpudata) ||
-	     get_trbe_write_pointer() == get_trbe_base_pointer()))
+	if (is_trbe_wrap(trbsr))
 		return TRBE_FAULT_ACT_WRAP;
 
 	return TRBE_FAULT_ACT_SPURIOUS;
@@ -909,7 +899,7 @@ static unsigned long arm_trbe_update_buffer(struct coresight_device *csdev,
 		clr_trbe_irq();
 		isb();
 
-		act = trbe_get_fault_act(handle, status);
+		act = trbe_get_fault_act(status);
 		/*
 		 * If this was not due to a WRAP event, we have some
 		 * errors and as such buffer is empty.
@@ -1244,7 +1234,7 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	clr_trbe_irq();
 	isb();
 
-	act = trbe_get_fault_act(handle, status);
+	act = trbe_get_fault_act(status);
 	switch (act) {
 	case TRBE_FAULT_ACT_WRAP:
 		truncated = !!trbe_handle_overflow(handle);

-- 
2.34.1

