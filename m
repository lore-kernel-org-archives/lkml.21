Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523411;
	b=z5YXzRgVQzcOQnKXxjsrNwi/dgJbHOZ4QpUEtBInZ7tgiMXIMCDBcjTcQdmAAD5lGIkJ
	 xFDcDcolSjfWkloXztXAzrDtlSJTf61bRnF0H0t2bpsZ1bbp2tz/MMZKblKYc+MGbNc7D
	 FnVlTna5KJCeVGQAao7rlM/IZX8ElkXqNudPxbZElSAFGd50+e6V8gpq6monfCjegXksK
	 hkDhXISrh+CEgPhfdpGnXT6PM3EhIVQR8FyxJ6B9SSo4W/dtEpvWLGtC3hm3N15475mYv
	 /lRuGniqHXkx2djmuvoNI+/EqetK66lAwi7ac0D7Kctrlh0HU5XJ7HPn+R4d5LGOq+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523411;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=L6BHxFVtAK+hnlKBse3F7ojL50+jrCdv+LyZU/g9KZo=;
	b=e9saIiiOa34tM/8VzKD9duHbraq/leay5dUnQaeQ3wpkNsSRp+R0Q/Tsgx6MiL395X3I
	 yvwb037y54SO9QKBvWaJ+RdPQ78XquIwqY2mBuM5ADUT4H7AcBvozafCIcxxVuYGFYZuM
	 VOZG+zi7IyWkelsBWfCBQnR6mtAxdMMORJGDZzl/6UtJcxBDJ6vGuPONWl1FmuBnvwPrw
	 Qyl97PIdsgAvnwBDitGxAhAFk+R4jyuPmeEt0i2aONcLtX4JHzQhplsYef1sakC1ZmkAB
	 ybn7BONWm1ibUV8bgVYzfXuKEUA21dhVs0aMDB2/Zr/XCEWFd7888PikRPPGucVp1UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HV73qWXP;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46CFF60A6F50
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CFF60A6F50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HV73qWXP
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1E4E4175D;
	Thu, 17 Dec 2026 08:03:28 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EB9A73F632;
	Thu, 17 Dec 2026 08:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523410; bh=KyJhjaD6qnNU/H0oMI5eFRflYjVVe+g3LmLfnrjfB64=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HV73qWXPpJYf3unp35igU67rOG8YCWIKLrSY0yRG+e5LE0M7zvHfOHWq0HpufSWWm
	 v7r/5ef5DQ0xMhzU6wRP2lChzzpL/IK3G5tq2k8J/IcUiB7lSExmKIdO70yT9UEelz
	 7YAXjuqRWXF4qOCBMohTDBU3N9fboIdjDg3TAnms=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:56 +0000
Subject: [PATCH v3 17/20] coresight: trbe: Always classify TRBSR when
 updating buffer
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-17-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=2892;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=KyJhjaD6qnNU/H0oMI5eFRflYjVVe+g3LmLfnrjfB64=;
 b=sBpAvNR3T3lrx2Tq2PzG09z8vhNFDKDhz6W16thFQuqtwvX7yWS10/oQPTeUrGjvcbQTa+MzH
 UOanGDLpWoaDsNrzo1se3pdi+YZeV6nFwMdMTxMB2s6a+vVy402Mx6K
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

arm_trbe_update_buffer() must account trace when perf stops a session,
even if no maintenance interrupt has been handled. Prepare it for
trigger and wrap modes by making the trace-size decision from the
drained TRBSR status rather than gating classification on IRQ.
Acknowledge IRQ only when it is set.

In FILL mode, reaching LIMIT sets WRAP and IRQ and returns TRBPTR to
BASE. Interrupt delivery can be delayed, so update_buffer() may run
before the IRQ handler. The existing IRQ-gated path uses WRAP to size
through LIMIT in that case; preserve this while also classifying
updates without a pending IRQ.

With classification on the no-IRQ path, a normal software stop can
have TRBSR.S clear and an ignored detected trigger can set TRBSR.TRG.
Neither should warn or discard valid trace. Mark fatal status as
truncated and return zero.

Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 0bc9060ef27acdbe5b84babcb821624143f6e7d8..8c7034eedb6a9b256f0ecb0ffb881b50f5fd1e61 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -672,8 +672,6 @@ static enum trbe_fault_action trbe_get_fault_act(u64 trbsr)
 	int ec = get_trbe_ec(trbsr);
 	int bsc = get_trbe_bsc(trbsr);
 
-	WARN_ON(is_trbe_running(trbsr));
-
 	if (is_trbe_abort(trbsr)) {
 		err_str = "External abort";
 		goto out_fatal;
@@ -861,7 +859,6 @@ static unsigned long arm_trbe_update_buffer(struct coresight_device *csdev,
 	enum trbe_fault_action act;
 	unsigned long size, status;
 	unsigned long flags;
-	bool wrap = false;
 
 	WARN_ON(buf->cpudata != cpudata);
 	WARN_ON(cpudata->cpu != smp_processor_id());
@@ -913,23 +910,20 @@ static unsigned long arm_trbe_update_buffer(struct coresight_device *csdev,
 		 */
 		clr_trbe_irq();
 		isb();
+	}
 
-		act = trbe_get_fault_act(status);
-		/*
-		 * If this was not due to a WRAP event, we have some
-		 * errors and as such buffer is empty.
-		 */
-		if (act != TRBE_FAULT_ACT_WRAP) {
-			perf_aux_output_flag(handle, PERF_AUX_FLAG_TRUNCATED);
-			size = 0;
-			goto done;
-		}
+	act = trbe_get_fault_act(status);
 
+	/* If an error occurred, the buffer may be empty */
+	if (act == TRBE_FAULT_ACT_FATAL) {
+		perf_aux_output_flag(handle, PERF_AUX_FLAG_TRUNCATED);
+		size = 0;
+		goto done;
+	} else if (act == TRBE_FAULT_ACT_WRAP) {
 		trbe_report_wrap_event(handle);
-		wrap = true;
 	}
 
-	size = trbe_get_trace_size(handle, buf, wrap);
+	size = trbe_get_trace_size(handle, buf, act == TRBE_FAULT_ACT_WRAP);
 
 done:
 	local_irq_restore(flags);

-- 
2.34.1

