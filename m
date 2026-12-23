Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033042;
	b=rkSCjPAMBP7ZMv2+Sp7y5MKbzwxduwBtohr12qQn+U9QrOORSUBr8NFRGmR6L+mQscoL
	 VNF98Nyz/e5mTGm2q8/8VISRqB7tgXgzkT1uLNCfw7BY5bARA5DYb0MKEwrY2bto3sy5t
	 AhDKFJoSBrRvhHYuztnV7KhZrvtqz7BQXcNq2HSawQKu3jw+wVr4PyBCCzAPgYFl+D7v4
	 NPDZrBGNIME9rFi3Bzgnsbvaba60xZ9DQSTsnq/X79NU48sGAl+alRZt7gebNm8B0FsWp
	 WsIGU0ilR/qnwNfB1j/eAxHHIrIb45G0GKvi0V2OjWQ2YSd1gmxdMTnYZWN4z3uYLKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033042;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=zSPUfZWaEkRIDczVBkpuDh7Mt9nLIxFK6JAFCBot4ds=;
	b=ZlMByfaGy2HbNUeqRX97N1dn0kqQh4zn2HBejdDKdew33A9tIa3gXBbHxRZn4Hqkxkav
	 8sufVkDsv4HK3iGW3SnCpS34p01K5jgpn+7WjHA2eZcAlFEm5nUwS6Tp+71glqww0URjP
	 3F4yrDjinszfvJ0DrnPmLUxjt/9f/DtxNmnwgx7MZleQ5yaWvAGmjdE2goQ9rCHurOn2e
	 STIlAcRluitRcbzGDpmoWza03VKfhSYMImU5p2NVjY98G93rl00gLdWBB8f4+7Jk4N1+g
	 oAfLxayfSbZsp6bLXLDfejmcbSflvWoPd3LEY7GbntrYABRQCONX+VhVY+ZhlQMNLIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bPwU34AW;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE198606A69A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE198606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bPwU34AW
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CF7521477;
	Wed, 23 Dec 2026 05:37:18 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A6B173F85F;
	Wed, 23 Dec 2026 05:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033041; bh=+yMpQ+uu002ejQffzI+TfVnmnV0RBhmf/AljxEGa/D8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bPwU34AWE/8e0Q3dyZ5vw3fOG/Db9uGbj5+gPnMHWvjt9Gd0ZEg/7oO1xc+C3ED1u
	 5NOszcxShmjwTNt3PBC2qpMC0koEogEnqt/9L1qRmzzglE4P1TVRjZx2FQf+5eTNKv
	 XYCMvCe4ZvG9BLTBJpOxvn/cAQHSlf/J7qVAv244=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:52 +0000
Subject: [PATCH v4 08/20] coresight: trbe: Avoid stale session state on
 enable failure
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-8-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2698;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=+yMpQ+uu002ejQffzI+TfVnmnV0RBhmf/AljxEGa/D8=;
 b=lWGD/hTJOwugJv8ggKWIt2NWD7X2Gkr1LFA7DvFbDpDGnssMADKZPh295lSv7ITMpj1y5uM1J
 SvlmEfoW/iuAQlqjlrn8SdFf8KXcPr2PLDZlc7alOzYQjOB4ai6/8BO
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

Fixes: 04a37a174e56 ("coresight: trbe: Unify the enabling sequence")
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 1383fd127fdb6cf7581995db287e70d98bf66d99..0dd76f2e8b14f99f2460c7f6ffbf11b7fc25dc44 100644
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
@@ -1046,17 +1048,24 @@ static int arm_trbe_enable(struct coresight_device *csdev, enum cs_mode mode,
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

