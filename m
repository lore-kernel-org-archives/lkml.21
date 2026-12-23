Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033029;
	b=v4qsoxbnOZrVt9fzwJW95yV34mspds3y4GA7gsfr7bjzcNUUF82oT7mD9PYJvVRsubr3
	 eeu3pGMKcjmvsT3W4OXwIvGKJuqyeG3D9Ah1+BsSHSPLGlrq8i93qKIhw+yO+GHNZcGJC
	 LcL5E6aUKg22EqBMC70uYNGtHMXtuLvdrEchT8443N1VQBqgcKq9xzyDb8RrF3yOUjykE
	 XSdyoq+YTpW3YB8/OWED+OcM9QcQK4D9OSdaM0EuiH/g0u4kDN/G7ssdsIlF58fWXIzLe
	 YEP/TgNZALRs+eDF5JShOUbHqNOUv0gEaS2CTw6xgoxQKsVVXRY9umjb0SJSgNM4Z9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033029;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=hXGqCsemvXP9EaVdmnZO/kt6HwfXU6BCIz5Lg0s4ls0=;
	b=uLV7efOP1HXX937pZE6xb9hnG8BwM1HB/4RNTt9AJVJ1cEO0CudoBXMC9/GxRlQChs4+
	 jzPFUf2txIP8BdA9in3JpyaaMthi9Eg+v7adZ15O+mRrhHW3Ya2gyenEv0nTh1ohteD1K
	 VUg7ZSVgR/JxaK4rZQyEl3E08SU9wCJWN8ojc4GcegvG6ywceFCmipKG4xZrS1peJf6kY
	 9jNVtkm0416EAMVWHZyXYwyZwMoFq5TV0qtrEIj+O4GTbrOLvgfwl+IVNF+w0cunkWn2Y
	 ffLDEmwoeb/W5JI8nKKQuXYiOs0rtvjf+hMjArnHwOfS5HEqfbpRLPS2naIZm/q30Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rZnbBSAv;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF959606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF959606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rZnbBSAv
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A96FF1575;
	Wed, 23 Dec 2026 05:37:05 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7FD873F85F;
	Wed, 23 Dec 2026 05:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033028; bh=mZ/+lZBwwlSmm0zcI+XRh8VlQO+72dnudizMGY8VPyc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=rZnbBSAvO4i3Ffvezy7NvsFzSO6Iwn+HV3vGhjabVJeIfCKshLiqUlAlb3j4iErOd
	 SrjplaGuQNdhDLkyr9gMTBq5PlNtqsef4PiWN0BIecf7s9WS8Gr3s5XT3sSOvVmN0e
	 +coZk3/+5uecJtBR+VwqqL1+FG4knS6ncZCOmIw8=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:46 +0000
Subject: [PATCH v4 02/20] coresight: trbe: Pad snapshot buffers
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-2-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2637;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=mZ/+lZBwwlSmm0zcI+XRh8VlQO+72dnudizMGY8VPyc=;
 b=CCQNN5mF9DY3k2dMVFYJ92BCinWCSQO20MpsBsv4CARtuFBOE14531u/SyttjDGwF0dNLywYV
 KU8wtSFmdDyBi2tyMPnP6yY23I9dwyqd0UViGgavSrpblGDC/Tz4wgP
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

