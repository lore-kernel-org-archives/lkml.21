Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523381;
	b=pIi4BsbHH5r5HF8QrctAZKpNd0TQbUAeHX6Y13WntRoP2CDQWlH0sn/shxuAxmAPNpKj
	 Nq2ffc1WahdHJ8H/dCJhhs+mC/qYFwzhkC6nPDrD0z9xQQZC1t3hnLeq1Qvthz2FP0Buj
	 UDxb84VOOYTnf8Pe/e65ufuEvRHfkzp/838CyTLWeCck+q+OERuFK/0rYkgNu29N9fI/9
	 4UucHovTt1LHG0UJTaDOIQIktpLywhxSth8CIAg6aEfEul2FgpYr2+0ymSlwFqhXCc3d3
	 UGiJ0uqtvRiu3yXCesVSQsxZHcFav+lqsNisDwGho6KvRZaZ67Pxt3eg1ZRmedLSx5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523381;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=hXGqCsemvXP9EaVdmnZO/kt6HwfXU6BCIz5Lg0s4ls0=;
	b=euMZawn4VWVBWyHavOyVXiWskYOq8eIF9+OO+GtvLt1/BFDgZ9maDK/eszG3PB+2uc/9
	 KaQECasYGAcXsTE+Ln68eeSH0mDUlTrewTmUc0FUKeyEsrBZtWSeq9LMdBLdtULRVnHuc
	 VAKusOhZnPsIo/oN080vpndhD/+esHOo6AMgI7MKNCvCYbxHswx6u7dqM4dq0ZVStyizc
	 zgfDhIYXk4ja3u/qLqe+4AallTyd6hZsqen5kLizl2WSg5sKewW9fbS2aeGTRDyZIwt1A
	 qo5mPRLcWXv2TMrMD+K8bEDFAgQbziDrLmhxQqDNgfqHHKYVYe3OQjnRX690vYD2aqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="tH6/kuUT";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00D86606A6B4
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D86606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tH6/kuUT
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9DCF8143D;
	Thu, 17 Dec 2026 08:02:57 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 776E93F632;
	Thu, 17 Dec 2026 08:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523380; bh=mZ/+lZBwwlSmm0zcI+XRh8VlQO+72dnudizMGY8VPyc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=tH6/kuUT049Nui1X6s/aEGEcfkWPWYVNTzWFrM4NRr+I/EkBA0lCbpkE3X1M5Xog/
	 l893OngfAZJBH/kMfytrlt4bnz5f+2cObfg2GAMN0f1dPu6dcmpmOr0pA4D7b1eVEb
	 VP/pHLiVn6EUJFiwL7Nf6FzUVJ+nibPyAQtFXRm8=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:42 +0000
Subject: [PATCH v3 03/20] coresight: trbe: Pad snapshot buffers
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-3-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=2637;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=mZ/+lZBwwlSmm0zcI+XRh8VlQO+72dnudizMGY8VPyc=;
 b=pgBTUzmvzU42ri7h3SdBULijkw3MLa3dGnd/myQIpxyoYrxQcX9VQ0VLDD10R8xRA9YlJ/4aF
 VO5D85ZvQnZC/9ZTJ2QwAjuVUWL5yXwlYiVOwE6tEVtD/8Yp5z1VyQ8
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Snapshot buffers use the head as the write pointer without checking its
alignment or the space remaining before the limit. After a stop or a
move to another CPU, the head can be misaligned for the current TRBE.
It can also leave too little space for the Fill mode out-of-range
workaround.

Pad the head to the current CPU's alignment. If the remaining buffer
cannot hold the minimum trace region, pad to the end of buffer. Update
the head for setting next write pointer.

Fixes: 3fbf7f011f24 ("coresight: sink: Add TRBE driver")
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 36 ++++++++++++++++++----------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 02d12445763a86d58c79bdf5143f761827456bc3..9f4cdb6a208e7970ba8a2fc2ba4a35a7d842ec89 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -374,18 +374,6 @@ static void trbe_pad_buf(struct perf_output_handle *handle, int len)
 		perf_aux_output_skip(handle, len);
 }
 
-static unsigned long trbe_snapshot_offset(struct perf_output_handle *handle)
-{
-	struct trbe_buf *buf = etm_perf_sink_config(handle);
-
-	/*
-	 * The ETE trace has alignment synchronization packets allowing
-	 * the decoder to reset in case of an overflow or corruption.
-	 * So we can use the entire buffer for the snapshot mode.
-	 */
-	return buf->nr_pages * PAGE_SIZE;
-}
-
 static u64 trbe_min_trace_buf_size(struct perf_output_handle *handle)
 {
 	u64 size = TRBE_TRACE_MIN_BUF_SIZE;
@@ -405,6 +393,30 @@ static u64 trbe_min_trace_buf_size(struct perf_output_handle *handle)
 	return size;
 }
 
+static unsigned long trbe_snapshot_offset(struct perf_output_handle *handle)
+{
+	struct trbe_buf *buf = etm_perf_sink_config(handle);
+	struct trbe_cpudata *cpudata = buf->cpudata;
+	u64 buf_size = (u64)buf->nr_pages << PAGE_SHIFT;
+	u64 head = PERF_IDX2OFF(handle->head, buf);
+	u64 next = round_up(head, cpudata->trbe_align);
+
+	/*
+	 * A task event may migrate to a CPU with a different alignment or
+	 * errata. Make sure it has enough space, pad up to the alignment
+	 * required by the current TRBE.
+	 */
+	if (buf_size - next < trbe_min_trace_buf_size(handle))
+		next = buf_size;
+
+	if (next != head) {
+		__trbe_pad_buf(buf, head, next - head);
+		handle->head += next - head;
+	}
+
+	return buf_size;
+}
+
 /*
  * TRBE Limit Calculation
  *

-- 
2.34.1

