Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523397;
	b=nJT7X9CplhTGxwTMGdA4GNDEPMiqLPEBNAhUyYgcnxRTCO7zG2oZaj14eCbzx37imaSH
	 ddE83fl3NAyKRx/Ve3t3mTDnJ6oc6/8LaiXz7IlLf9iIUHJ0PiQiGo3CdLX6D4beLTYQz
	 KW9nkQJyP+IfOTO64wprBPaV5bghnQuDwejA59lgVx10M4rtegp14HuijXB/ICoYXsW+C
	 lB5UwNzvKjhta9COGgKcvAF54Goq3Y/bWv91dIJY3gCWsnWL5ObGjb+78lfZinG8ncrWa
	 3lJWWL8IpFigrRNPXw676hAWbTGLaRcGUeny6W9bXibMi3ajlD8ep6XweSV60zc7TGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523397;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tcFw1WRTxNfL2DJqOadgpscabGvmpnPB5uCi1+hAhZg=;
	b=IKiCkAh0kMkx4kXUOc5MbiHyqifch9353V8rVR69Jl6Eo9vjUsomB8tnxZKrw9QJeq9Q
	 s/n4VCxQMnCHCoR2gmRF/3rUo3ilXrA27ZmvA21V1GbqniOqbIYgQMqrpdjlfjZ83rGAZ
	 0RMb+c2z0BDO4glOp5XztwIjzqyIwkKF2hJMhnWg3WgeKm91HLZkBytf6Uetks2lC/4Pm
	 AcYagrBCADP0d4+Qf+VnIU6SJlYSyIU1w3UbN6dvVxwb7U+fx1Qvct1spGPBejBWI+V3Z
	 UDqNKllsi5OOuVxRKb9C8+kXtgv59U2YLjLrEJBpWybsw5FT8WX5C0C+AmjxFF5APZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uG3rzjSK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 529D160A382B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 529D160A382B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uG3rzjSK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E2132143D;
	Thu, 17 Dec 2026 08:03:12 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C0B8D3F628;
	Thu, 17 Dec 2026 08:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523395; bh=0vU0P8Bt5qTflas4FbiCj6d1FtAPDZBqZVhQdeoZL/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=uG3rzjSKOSubEdjQ78NGoIR03aa68XUAxBW0fsw9TF3vok/PxA7Ooxgp0F7GxvgSl
	 k6nZZf1Wch2fxjbJcNT4N8abdpxnSMG8bR+IyJms+jym64S40onUB4ITHGgdflMwfs
	 9aAKXxWeDEseG8x/QOsrHDUQFXC3/ddi7crPKSdw=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:49 +0000
Subject: [PATCH v3 10/20] coresight: trbe: Publish the session after
 successful enable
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-10-5dd125dcbc15@arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=2628;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=0vU0P8Bt5qTflas4FbiCj6d1FtAPDZBqZVhQdeoZL/k=;
 b=FdrlXfwqNnlnsohLS+PH34O8YtxW9BIgzmqZpNdNtQhzDrLSPeenk1iR1IHQau+vInd/NZo6A
 6daTa5Vqgu2C6FcxxLjZFHJOxjxU3bUJc9a7D/rxtQmC951Cioxyl19
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

arm_trbe_enable() records the session buffer and perf mode before
__arm_trbe_enable() can fail. CoreSight skips the sink disable callback
when sink enable fails, leaving that session state published even though
tracing did not start.

Install buf->cpudata temporarily for the buffer setup helpers, then call
__arm_trbe_enable() before assigning cpudata->buf and cpudata->mode.
Clear the temporary buffer association if setup fails; the inner helper
still truncates and ends the AUX transaction.

After successful enable, retain the buffer association across AUX
transactions and clear it in arm_trbe_disable().

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 33460019bcc48dba167f40df883ac8126a913af1..80923a2355b432444965e28b7f1b2a4a9aaa2a7e 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -69,6 +69,7 @@ struct trbe_buf {
 	int nr_pages;
 	void **pages;
 	bool snapshot;
+	/* CPU used to configure this buffer. */
 	struct trbe_cpudata *cpudata;
 };
 
@@ -137,6 +138,7 @@ struct trbe_save_state {
  * @trbe_align		- Software alignment used for the TRBPTR_EL1.
  * @cpu			- CPU this TRBE belongs to.
  * @mode		- Mode of current operation. (perf/disabled)
+ * @buf			- Buffer configuration retained for the enabled session.
  * @drvdata		- TRBE specific drvdata
  * @errata		- Bit map for the errata on this TRBE.
  */
@@ -1045,17 +1047,24 @@ static int arm_trbe_enable(struct coresight_device *csdev, enum cs_mode mode,
 	struct trbe_cpudata *cpudata = dev_get_drvdata(&csdev->dev);
 	struct perf_output_handle *handle = path->handle;
 	struct trbe_buf *buf = etm_perf_sink_config(handle);
+	int ret;
 
 	WARN_ON(cpudata->cpu != smp_processor_id());
 	WARN_ON(cpudata->drvdata != drvdata);
 	if (mode != CS_MODE_PERF)
 		return -EINVAL;
 
-	cpudata->buf = buf;
-	cpudata->mode = mode;
+	/* Buffer helpers need the CPU association while setting up tracing. */
 	buf->cpudata = cpudata;
+	ret = __arm_trbe_enable(buf, handle);
+	if (ret) {
+		buf->cpudata = NULL;
+		return ret;
+	}
 
-	return __arm_trbe_enable(buf, handle);
+	cpudata->buf = buf;
+	cpudata->mode = mode;
+	return 0;
 }
 
 static int arm_trbe_disable(struct coresight_device *csdev)

-- 
2.34.1

