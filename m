Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033036;
	b=4yym+y55OVGirrXmpSR/bRpO+aB2a3w92UdFdbJoyyNIt5hnOYvk3bAf1Qse1xm9gWaF
	 OOZ9ZbHdewkPCtbOI1FRi7wmlbpMQgTBNKcUQCNB0mmmmqfWSWz0aoDuHqE11smrhBN8W
	 oomddcYFRxZAvNX56UtOdSUGULP7XEriHFTGeX1MSmPigpsraMjXhiskKB0NeKHfn+V6q
	 i3/8ytEnTWeY+T4iOrgMy1ANh8G8bAVr7Aff7y/s4HI7emHLI2Og4plPMMlbVUzQF8a+3
	 UHR+yKdBPQdxcyEZwEUmGUSUPgohV+ZRHeEfcnP5Dx12mH8252uOG3OErAcGGwsDcmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033036;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=O059cg8clErAou7sWRUAtTodT3FbV0yK02fWyHOKgQY=;
	b=cCXOT39H2yOYEsAGwycLD4DOpEaErklP07+zK/fKaAnPB4D3YMNi9ivR3/VolYXAZNti
	 79NH7wVTFDAh0bZZ2b7RCOP4IuQj6zC6zZcDfpyDboUxa7qnr77U91lnvGiFUmMgEHr5V
	 3ia460kLl3o3u4KfVQ8FRUIl/tswi9GfE+X36PEMKFCX9bxTlJDyTX+aa60HK4nxnr+FT
	 rMc26gCeINbVYdVc/2ra8rclTo4OewXOzSYQ0E2tfCBy6mnslpm8T6s2VLb/ZOjBHse0C
	 TOp3d2YqFddTRsTLyslBQTtQaNN6zEz0EqgmrYpUkx/QTb/nsYAq9fbrT25e5gYSoyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="Svnj1Cw/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0D6F606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D6F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Svnj1Cw/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 54F6D1477;
	Wed, 23 Dec 2026 05:37:12 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0981E3F85F;
	Wed, 23 Dec 2026 05:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033035; bh=wtbHEmk+6TxvBkiRl0rdvaRrjKj7e5MuDNLVY7+ZGZQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Svnj1Cw/8ohDbQ9L+0Cvsx+004rtNgdiMe6UTvwubnKavDWjfuBtcXwi310SiGBjj
	 ssM1dAN45kI+pO+Vt/N/pjoJLOB08soLf0oV3yT6YiuBHmwMjH/7n/6cT7Dj1Bbkr9
	 Jzw3iHbL3VfTQZd8XCmJKah8n8OzznbZ3npJFx1o=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:49 +0000
Subject: [PATCH v4 05/20] coresight: trbe: Clear pending interrupts when
 disabling TRBE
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-5-584bcc1bd974@arm.com>
References: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
In-Reply-To: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>, 
 Song Liu <song@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=3015;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=wtbHEmk+6TxvBkiRl0rdvaRrjKj7e5MuDNLVY7+ZGZQ=;
 b=NPzTVq04NAePgtAWutqc7R+9csZjFFwZ6DLGUQcDD8VK8SbpY4OaezSrnDohaOlOZM/ro29R0
 AHy7EHcJ3pXCVQsqo7uqhM+h7sIccuw4LGbax1zgYwUVTQmZSJO0DC0
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Song Liu reported a NULL pointer dereference in arm_trbe_irq_handler()
while testing event throttling:

  Unable to handle kernel NULL pointer dereference at
  virtual address 0000000000000038
  ...
  Call trace:
   arm_trbe_irq_handler+0x58/0x4d8 [coresight_trbe] (P)
   handle_percpu_devid_irq+0x80/0x1b0
   generic_handle_domain_irq+0x3c/0x80
   gic_handle_irq+0x174/0x328

When perf throttles an event group, etm_event_stop() skips
arm_trbe_update_buffer() as PERF_EF_UPDATE is unset. If the buffer
fills while local interrupts are disabled, a pending TRBE interrupt
can be taken after the AUX transaction has ended and the buffer
association has been removed.

Disabling TRBE does not deassert a pending interrupt. TRBIRQ is a
level-triggered interrupt and remains asserted until software clears
TRBSR_EL1.IRQ. Leaving this bit set can cause repeated interrupts
after the tracing session has ended, when the session data is no
longer valid.

Move clr_trbe_status() from trbe_enable_hw() to arm_trbe_disable()
to deassert any pending interrupt before tearing down the session.

Since trbe_handle_overflow() can restart tracing without calling
arm_trbe_disable(), clear the buffer status there as well before
attempting to restart AUX output.

Fixes: 3fbf7f011f24 ("coresight: sink: Add TRBE driver")
Reported-by: Song Liu <song@kernel.org>
Link: https://lore.kernel.org/linux-arm-kernel/CAPhsuW665wcpXxE8pfzRMfdxZwh9ogGsvd1aEBFREq61cz4Y5w@mail.gmail.com/
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 969860c06faa180750839a473b1af321f23620a1..7491ebadbb4ef69461d3457d2f75c7ac9ce2a4e7 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -666,7 +666,6 @@ static void trbe_enable_hw(struct trbe_buf *buf)
 	WARN_ON(buf->trbe_write < buf->trbe_hw_base);
 	WARN_ON(buf->trbe_write >= buf->trbe_limit);
 	set_trbe_disabled(buf->cpudata);
-	clr_trbe_status();
 	set_trbe_base_pointer(buf->trbe_hw_base);
 	set_trbe_write_pointer(buf->trbe_write);
 
@@ -1073,6 +1072,9 @@ static int arm_trbe_disable(struct coresight_device *csdev)
 		return -EINVAL;
 
 	trbe_drain_and_disable_local(cpudata);
+	clr_trbe_status();
+	isb();
+
 	buf->cpudata = NULL;
 	cpudata->buf = NULL;
 	cpudata->mode = CS_MODE_DISABLED;
@@ -1099,6 +1101,13 @@ static int trbe_handle_overflow(struct perf_output_handle *handle)
 	unsigned long size;
 	struct etm_event_data *event_data;
 
+	/*
+	 * No context synchronization is required here, since context
+	 * synchronization will be performed before TRBE is re-enabled
+	 * (see trbe_enable_hw()).
+	 */
+	clr_trbe_status();
+
 	size = trbe_get_trace_size(handle, buf, true);
 	if (buf->snapshot)
 		handle->head += size;

-- 
2.34.1

