Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033064;
	b=FUQH3sJDLuoSNaRYsdf05gS7Q9LumzqFSHqMKGkDEMSVtmWHLfJXIqoCn9rH/9bIkfG5
	 EGCuEWA+pNZF5DDW91WZpCJnxnqjgtsUckAw6C4r4k67uozJqUb4aUH2qbnAIMPJAhEle
	 PUtLesxEv6s4cKROAP4FYq3JNBDXQ+fxmKrAqBY7AHq8cbS5XXWjv+xjXBWcOjXBmEfz2
	 Hr9+H0F3BZrmGJfH2QNqcJzhdRr1HVkUdaKmwzQ6N6jOf7DONZjsF0nozb+Y2m+pdTW4s
	 43BM1WFU6V1MSheqF8hQC69n5f5R1+/TbV6lNOX+AvuOY+ZdFLLUwD4Ndze3vEiV2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033064;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Hm9hoBUmabtSeeXJC5G8F5jQyYJcwOYj38z6gyke6hE=;
	b=WfuxGjaFxd+Emdct0sa74JYgoX2S7M0VHSeM4mOY8NxnWxjn+jzNZdBDRP/hAz5VXUoL
	 0gg3HuOD1TJJxayNwE0GWAbvAjWrheOR7CkkxaK4p+giGbfdxT5c9vhFTg7+IZqibNqWO
	 yCUUp4IoWsrKgJsjZFqBnF0nAw86l/H+aISBzTR1v+2lQ7iCXxJA0ywAXGd01gQQPBgi7
	 Kza1FI4koE+3Z4y6khk09hUCUL52GfXtVvxpMGn0iWvpDF+Hsgqa1NO/HjHTCbownDBr1
	 tabFpUmB4gZ/gmVOsSZlld01+Blj+RCmOwdnaKUfC1O81AhgzPKVq7WXmD1awEq4vIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tHEOLC5G;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99FCE606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FCE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tHEOLC5G
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8C45A1477;
	Wed, 23 Dec 2026 05:37:40 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 615133FB90;
	Wed, 23 Dec 2026 05:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033063; bh=Z9d+fKvDG8F/PE7vaYJLrAeRoamg61NsN4zGDYy4L64=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=tHEOLC5GzG4+qzs/8KNHBZ44gJW8R6Dr1Ka2Bm8nVVOQYvtjFylmA0agXUY+0XNoB
	 5fMgF8toz1u1gvTt6yrky/x30oZcy+/1K0FvwY7vImP8JlyRqh13QVIsJ4LRcp5ejq
	 7lvhQK9WikO4l2gXskREYRJKYRtPtW2f3/gEBPSw=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:37:02 +0000
Subject: [PATCH v4 18/20] coresight: trbe: Calculate trace size across
 buffer wrap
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-18-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=4425;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=Z9d+fKvDG8F/PE7vaYJLrAeRoamg61NsN4zGDYy4L64=;
 b=dWrNFEzp+k7+5Z39Z3MtvU4mp2UvIo5FQpZlL4EXbshp5casoo3ZmPfwqT4Fl3EBGemJT+JFG
 VfUCXteSEeLAz95BiM6THJ+/QpwxpMCk/MAxpxsMs4rPj1GTaOiJTWA
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

In Fill mode, trace collection stops when the write pointer wraps to
the buffer base. On a wrap, trbe_get_trace_size() therefore only
needs to count the bytes from the perf AUX head to TRBLIMITR_EL1.

In Wrap mode, trace collection continues after the write pointer
wraps. To prepare for this mode, include any bytes written from
TRBBASER_EL1 to the current TRBPTR_EL1. Without a wrap, continue to
reject a write pointer below the AUX head.

For CPUs affected by the overwrite-fill-mode or write-out-of-range errata,
continue to ignore TRBPTR_EL1 on WRAP and account data only up to
TRBLIMITR_EL1, since bytes beyond the programmed limit are uncertain.

Apply this fallback before validating the write pointer so a WRAP report
with a pointer outside the programmed range still publishes the trace
from the AUX head to the programmed limit.

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 62 +++++++++++++++++-----------
 1 file changed, 37 insertions(+), 25 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index fe2dc7b47495a275c716eb41179e05489e2db461..9d49cc945a42b15357aa7652c5bd95e85276d697 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -747,43 +747,55 @@ static enum trbe_fault_action trbe_get_fault_act(u64 trbsr)
 static unsigned long trbe_get_trace_size(struct perf_output_handle *handle,
 					 struct trbe_buf *buf, bool wrap)
 {
-	u64 write;
-	u64 start_off, end_off;
-	u64 size;
 	u64 overwrite_skip = TRBE_WORKAROUND_OVERWRITE_FILL_MODE_SKIP_BYTES;
+	u64 base = buf->trbe_base;
+	u64 start_off = PERF_IDX2OFF(handle->head, buf);
+	u64 write = get_trbe_write_pointer();
+	u64 limit = get_trbe_limit_pointer();
+	u64 limit_off, write_off, size;
 
 	/*
-	 * If the TRBE has wrapped around the write pointer has
-	 * wrapped and should be treated as limit.
-	 *
 	 * When the TRBE is affected by TRBE_WORKAROUND_WRITE_OUT_OF_RANGE,
-	 * it may write upto 64bytes beyond the "LIMIT". The driver already
+	 * it may write up to 64bytes beyond the "LIMIT". The driver already
 	 * keeps a valid page next to the LIMIT and we could potentially
 	 * consume the trace data that may have been collected there. But we
 	 * cannot be really sure it is available, and the TRBPTR may not
-	 * indicate the same. Also, affected cores are also affected by another
-	 * erratum which forces the PAGE_SIZE alignment on the TRBPTR, and thus
-	 * could potentially pad an entire PAGE_SIZE - 64bytes, to get those
-	 * 64bytes. Thus we ignore the potential triggering of the erratum
-	 * on WRAP and limit the data to LIMIT.
+	 * indicate the same.
+	 *
+	 * Also, affected cores are also affected by another erratum
+	 * TRBE_WORKAROUND_OVERWRITE_FILL_MODE, which forces the PAGE_SIZE
+	 * alignment on the TRBPTR, and thus could potentially pad an entire
+	 * PAGE_SIZE - 64bytes, to get those 64bytes. Thus we ignore the
+	 * potential effects of the erratum on WRAP and limit the data to
+	 * LIMIT.
 	 */
-	if (wrap)
-		write = get_trbe_limit_pointer();
-	else
-		write = get_trbe_write_pointer();
+	if (wrap &&
+	    (trbe_may_overwrite_in_fill_mode(buf->cpudata) ||
+	     trbe_may_write_out_of_range(buf->cpudata)))
+		write = limit;
 
-	/*
-	 * TRBE may use a different base address than the base
-	 * of the ring buffer. Thus use the beginning of the ring
-	 * buffer to compute the offsets.
-	 */
-	end_off = write - buf->trbe_base;
-	start_off = PERF_IDX2OFF(handle->head, buf);
+	/* Should never happen ... */
+	if (WARN_ON_ONCE(write < base || write > limit))
+		return 0;
 
-	if (WARN_ON_ONCE(end_off < start_off))
+	limit_off = limit - base;
+	write_off = write - base;
+
+	if (WARN_ON_ONCE(start_off >= limit_off))
 		return 0;
 
-	size = end_off - start_off;
+	if (!wrap) {
+		if (WARN_ON_ONCE(write_off < start_off))
+			return 0;
+
+		size = write_off - start_off;
+	} else {
+		size = limit_off - start_off;
+
+		if (write != limit)
+			size += write_off;
+	}
+
 	/*
 	 * If the TRBE is affected by the following erratum, we must fill
 	 * the space we skipped with IGNORE packets. And we are always

-- 
2.34.1

