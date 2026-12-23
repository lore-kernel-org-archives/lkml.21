Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033053;
	b=Q48DJN0HwsDD33EpO6eff9SmY8+CxyGdPKSMXtjYD8tKfatC9gO27I3Tg7ozTqNcvoeL
	 2Nu+5ivakYNBulHxmnHGYDCrr0O0oepZ73gXyfEh9l49C1Rjc6sLw072jCmDTaS4eXExB
	 Qz/KkxKibHHvYuPAgEigmVIQqSMb4veCnH4zV6DivihyXheNBondGAr679g0RMylCKke8
	 1W8pknUYNWghv/LTfRH8b7whWYDH2TA1yidcej1nO0lX5lkAJV+FwBhKlIZR8ueP2d7eu
	 ldylZB4ubtSzQ3ZU3kkpVsRaF7tazcUKVJGCM7Jui4Kd0hmwIUWHEBgK2GIVJHkGLKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033053;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=LhiLaYgq72D8Ohbb0xYtcLTbbd0TVXHE5lJqvB1lBIg=;
	b=mIBmRRL9pJa143wzXXF4ozd5gHr8dCuV2D9+q54M7/sX1io7SE+GJi7VDOjY6byreHBQ
	 hs2ybalPeVI5wH8iVkGVx4QdqYcENZhE/wo14NPcPdZvAtT0e/Nerh0ER9u2L32CeUcBe
	 7SchLzUMFPp3h6ApJATLDl2wLSjYp2MZ0oXLIgjJn8OinQM5SdGLCAWsMBHGECEi4uzW+
	 nZePXh4tbgmR37pVKXyjsPtMm0oOoBDi29iWopkZYLhqFQClQQ5T8/UM+uY9hfzVYMZL/
	 YnVZIWIZuUlG+MItKP5ZhvWiBH7GsyxhJSRHEs2clubXRmROxM0C6i7Y973Rj2UXFpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r9v7C9JB;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00063606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00063606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r9v7C9JB
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AEC051477;
	Wed, 23 Dec 2026 05:37:29 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 839A73F85F;
	Wed, 23 Dec 2026 05:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033052; bh=7djseeQdXg2TGaixSutke/u2e9GIvAQOc3Yvfip4ZBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=r9v7C9JBX/9XbhkLT2jC0vIiYBMnimvyoUVpsshzSS0LBIKyBuouD+SMKpP83M4lK
	 5AE4MpO2zc+weCziTz03hxRCv7tcnGEFzwRYgNd4JklrIOeMMyJ57BG0fwL47XetW+
	 pSSYxs0FoXphr/4s3FC5Nl1XCiq4xMnGILuokMuA=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:57 +0000
Subject: [PATCH v4 13/20] coresight: trbe: Keep the perf handle for the
 enabled session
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-13-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2526;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=7djseeQdXg2TGaixSutke/u2e9GIvAQOc3Yvfip4ZBA=;
 b=yIqoCag34EOgIOO649Fz4CF6lT3TSvhmwnzk67ipYYuaWZdiwzV8oPVajPmgDcGiiMXCo7Agj
 u0SBEOT7ortDdo/QO2Fe1Eq4Q/0zKUnDW6TPUQS5CUDGDAG2PUWTsYV
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

The perf output handle is embedded in the per-CPU etm_ctxt and stays
valid across AUX transactions. However, __arm_trbe_enable() assigns
the handle on every restart, and truncation and failed rollover
clear it before the sink is disabled.

Assign the handle once in arm_trbe_enable() after successful setup
and leave it in place until arm_trbe_disable(). The IRQ handler
already checks perf_get_aux() before accessing the sink configuration.

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 20b1f74821b4b98eec890bbccc50fbfbb15d0e51..92ce9171dabc211fc5e2d0c5e0dc196701dd4203 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -302,11 +302,8 @@ static void trbe_report_wrap_event(struct perf_output_handle *handle)
 
 static void trbe_truncate_event(struct perf_output_handle *handle)
 {
-	struct trbe_buf *buf = etm_perf_sink_config(handle);
-
 	perf_aux_output_flag(handle, PERF_AUX_FLAG_TRUNCATED);
 	perf_aux_output_end(handle, 0);
-	*this_cpu_ptr(buf->cpudata->drvdata->handle) = NULL;
 }
 
 /*
@@ -1024,7 +1021,6 @@ static int __arm_trbe_enable(struct trbe_buf *buf,
 	if (ret)
 		goto err;
 
-	*this_cpu_ptr(buf->cpudata->drvdata->handle) = handle;
 	trbe_enable_hw(buf);
 	return 0;
 err:
@@ -1054,6 +1050,7 @@ static int arm_trbe_enable(struct coresight_device *csdev, enum cs_mode mode,
 		return ret;
 	}
 
+	*this_cpu_ptr(drvdata->handle) = handle;
 	cpudata->buf = buf;
 	cpudata->mode = mode;
 	return 0;
@@ -1116,16 +1113,12 @@ static int trbe_handle_overflow(struct perf_output_handle *handle)
 	trbe_report_wrap_event(handle);
 	perf_aux_output_end(handle, size);
 	event_data = perf_aux_output_begin(handle, event);
-	if (!event_data) {
-		/*
-		 * We are unable to restart the trace collection,
-		 * thus leave the TRBE disabled. The etm-perf driver
-		 * is able to detect this with a disconnected handle
-		 * (handle->event = NULL).
-		 */
-		*this_cpu_ptr(buf->cpudata->drvdata->handle) = NULL;
+	/*
+	 * If trace collection cannot be restarted, leave TRBE disabled.
+	 * The etm-perf driver detects this through handle->event == NULL.
+	 */
+	if (!event_data)
 		return -EINVAL;
-	}
 
 	return __arm_trbe_enable(buf, handle);
 }

-- 
2.34.1

