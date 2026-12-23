Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033062;
	b=ojZaS3I/UrS/i3dB9144PJxq7T1gG82WQN8SOQxfNJsUpzgnmfOcaQ1KDUpoLW/PP/d/
	 iBD9vjMc9/UrSAoUIr4Mo8CjUsG/bvVtRdBDCOUVLCvPDJBI0Bahra7rDDw3Hl9FdcK5y
	 UiQKQ3qN40kONuAPQZkMDONGZ+ST97IB6LPTg2O8M/kUqR3pXpSFXiuBMLG6XrkUz0zte
	 MKHgJrwXLvM8J9l/QcNv3HQRKCccpbpkY8JFBE0iCtvjbJvW+KRif+peyNiY2npacKsL6
	 5ySo6tJdESqgduPF71ghP5EXKkKaXQPoNGc38D2EIc1rrzZgC34cdonQiPJSVyXRSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033062;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=loOoaN3z/cTkDmFFR7WUduTrGu7MeHuo7NX0BVjPc/k=;
	b=Ihcus5z4GsfC8cAp+LMU1dGPZ9kDa8pDBBKAluFkvL9/HAoUm1/EtHX48v+ED7+Dzgpe
	 5efoajM5HBBRFAvIOMvcMgAC9vHz87NTwNYt6QaErX4/L3oqn6T51j9vnZBDpvuytXtgQ
	 aemn4MmL3ItAUqkGSnhn7siqMwbodCARFtDrO/iLWztKCKrg18Mq01kYNFBmpIt1BTprT
	 sn5vIqyRPJ4k9Zd2kopD9dPSCJoH6uV+izQYiaihGPg0XfCZHXN8FfLqcKHPgS3v3nUPn
	 qQ+OwXIfcpQiiClHfcY61yrjysrUgxrURYRJkywXOsxiBHpwbQGZajXkzs0Nm8UIc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZDPj0XEO;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6A65606A338
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A65606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZDPj0XEO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 623621576;
	Wed, 23 Dec 2026 05:37:38 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 377253F85F;
	Wed, 23 Dec 2026 05:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033061; bh=YBPQIiQFsMokYJK1kqFyVKx450s9mOvJjibcqYS5HCo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ZDPj0XEO/k5lB652TxMK36lWoFmcqPJXdEp+VsZhOHVH0Q/H4skIh30mgtlRSrTH6
	 0g1CEjAZsF4X2YaS5BlqBPm+nrW/xf4vl7+Ti0Hl7fSAD/cFVyAl06XtyOIzsI44Yk
	 KncwspDmQzO0yLOoiemYwqt8YBD00ou5u5I9j1Sk=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:37:01 +0000
Subject: [PATCH v4 17/20] coresight: trbe: Always classify TRBSR when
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-17-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2892;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=YBPQIiQFsMokYJK1kqFyVKx450s9mOvJjibcqYS5HCo=;
 b=E2GsC0P7dcx4wsD9OpLTPo2tVTV8W4iKB3C3QauD13pM/fHP22Uwhvmlzbyo0d8UkBPp8j+8r
 bXr0Y3NTxmaAqRisCEnaOdW6Q8yRdRzLXH29euuLO/bYj/a6Tbpmy+r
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
index e76daa01068bdb2c35853d1906a040e23508f12e..fe2dc7b47495a275c716eb41179e05489e2db461 100644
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

