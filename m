Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523414;
	b=BIJdY4yji7oX+O2y/ffHjxPC70a9k9vB0yWuzsqnsPFM2IQj/HPR7DaRuTGDfFAAto1L
	 ZWoAK/472Rk0xVgzRdCnUgT7o1wD/GfGOp0hHBMLV3ao9CaS0wgWHl4fRWxYbVFwmzC0Q
	 I3ioZR9Yh/R4cw0NpRCX42o9Trym93afOSOnTNkwcHGe199jQ1q5x4gG1cyTma1bz+d6n
	 SFgOhRqnovI3bmk7dx6KT6wP5Zk246frMiY+vS/xPZkr+OEs9VOMDw0D16JBQPd5tlOly
	 75OYqySUE/8LOHcFN1hK+xuQD6cf82f46lSnxzFIO7maF8nF4D3xroHVpat/DMAWGSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523414;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=TJLSm2fhMTm3i7cXK36J1hObf/M9fc+zesd6vkGcs60=;
	b=rZRK8z/iQMShixbRJ9rliRmVOJ2u8pptVucr2AyBhIDlLfFDLNvWnE7X0WPCUnPFqY74
	 xNlk3PwklONzZLI215We+sfPzjHSihmzWhIvl0faWck0zWkkJSu3RDkt2qWe6wL6Gxmwy
	 vEwY1W+G4/JGwetjWvR0VqRCzVwb3KK7wSTkYZzaF/jt/HkKMXS3K/a0/87970TpfClxT
	 kBI0s+AysGa5W/s5mYnHAHs5gZPHF+gVgez3VqfxndIcgSU9dPWzJJS0UB9ytTMxaxW8y
	 8lhr4N1ihsko8Godpsvwh98f4bgplCKxvGc3Ad+W4Xh6Q58dbVEyFv1N9t07qQhTI+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HrryLuvV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87CC260A6F46
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87CC260A6F46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HrryLuvV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 441511476;
	Thu, 17 Dec 2026 08:03:30 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2085A3F628;
	Thu, 17 Dec 2026 08:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523412; bh=PdXuU6pDTqVV5hTdHfyZ5iEuh82YzX6/pf8BTzMe8kM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HrryLuvV4zaSMsPSS0Ar2eKXBECD5vmnu2ydmdHgclwen0YlwMuuPoZcOMaEyS/57
	 cg905j9Arph5LFBtsFZ5L4I7DJ92FaDiut/ZE/0A6iTqu8aaqYi1AcscegCzCeE357
	 wml3XQesHCncVvgcdshdM0CCE/EJv9khOHA9GMWw=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:57 +0000
Subject: [PATCH v3 18/20] coresight: trbe: Calculate trace size across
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-18-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=4425;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=PdXuU6pDTqVV5hTdHfyZ5iEuh82YzX6/pf8BTzMe8kM=;
 b=xJKwUGDClbDJ+VvOJD4vcKVWPb+vl916dxZq/xorACl23Pjf5/tfCyygI7VXJ7MyMcCZijnQW
 CryXgPPbhpWAulfiKH5kikvnAS52OLAX8Ehyu9317Kqm01Vui/vJV4r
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
index 8c7034eedb6a9b256f0ecb0ffb881b50f5fd1e61..dda6b3353df22bfe6bb5b52a34b81332cc3cd62d 100644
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

