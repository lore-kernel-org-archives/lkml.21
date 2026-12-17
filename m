Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523385;
	b=gyEPD3Et6UUwmU79SI+lDZml8qCxfop3tW011QRav0BtcZYXcyXSNVugqwoCjDWGMNvB
	 KHARcoZIEPweuVVk2bZa1Q6BRmDfwcA26YMAZcmYdcBUYsk6SUl2CwidBFoWqIfyLREhk
	 Cf6FMv++XIqxKzck4cwHq4deihkyBFeHehgflc91/yliVnR/ix8quqwGvDEvQn6WTN0yh
	 GEA8G2Q6RqKIux+LTdkO7cbzQADFO7UjjXNBzCIiuYbRpi/hOVri/c/Jw3fhlZIj5lrjA
	 MrclYVv1QcM+wnQBsbb0dGjyS5nZgwVE1sGhAlARDbfEmtyLpVPiGI0hiw1sJg68KlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523385;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=5a8oXPD6qjDzFMiDAZ/eeehb/ZqD+yrCMz8cghQrThg=;
	b=KtdYVRgpmntPY9QXOLCXF9PbcC9B9Su/AP79qkz4+vNDvwm8AlV285KOhkdjFgxEwfff
	 6JFCXsgJDlNH5cibvpQOxyf0LVi2+lYR89NjJaa2EU2RZSJGrZPmnzqDlwTpRRLrtPQC6
	 gaJVTHOuhUhExt0Q549hgnzpt+2WEFZUfyO8GkojmBqdyP5OP/2pvMuibEUXnuHdbl0aA
	 2csYBkJVZOja1e8bRKYRG9ogqT8Fvo5+3o2aY3l1HDAQQcCbd+G/bnbPxESsIE1yfn2Im
	 ND04HvbtN/8uP4SDGxFYElxPGVUXVRJzfTSbrysZglmitQd7CNzGZvBX6ix3/QhB/Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=g+pJvN5c;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E21460A2627
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E21460A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=g+pJvN5c
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1AF5E143D;
	Thu, 17 Dec 2026 08:03:02 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C78553F632;
	Thu, 17 Dec 2026 08:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523384; bh=MPpsklgVBtMHceoU5ik24kgEymVOMzvdxjNYHepiPdc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=g+pJvN5cwQtCkMDhqZ8NPDqMStdiYx3P+hKuZXBJw63dMl9xivh7pVPCoA1QWjxNn
	 4rFInMegLqR5QSU3lx2HG7sQI/1md03RM7aXQfrvDjaQYNbKpx8wyPnv8jwH2bSARP
	 Kr8H3lsLyLkbkCBVPxz4MF5Tb8oXxjALYYnoOSu8=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:44 +0000
Subject: [PATCH v3 05/20] coresight: trbe: Clear pending interrupts when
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-5-5dd125dcbc15@arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=3021;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=MPpsklgVBtMHceoU5ik24kgEymVOMzvdxjNYHepiPdc=;
 b=sOLeQo+oBSGG9VLIyLANAFtbzGW37LM72jN+xeSbMlw+X0rCU8qyFyvQ1s/bZYsEUD/raugiX
 YTlPG3XTgVwD0/U0Ckhb2iZoJK8SYRdIR1wdHxHlkLRZ7hXbZtTJkkL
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
 drivers/hwtracing/coresight/coresight-trbe.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 088ee15bfa4cc5dd938bba908ac28c69badc5ded..14e79a47815daaeea256af6b98846321bd3d56da 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -666,7 +666,6 @@ static void trbe_enable_hw(struct trbe_buf *buf)
 	WARN_ON(buf->trbe_write < buf->trbe_hw_base);
 	WARN_ON(buf->trbe_write >= buf->trbe_limit);
 	set_trbe_disabled(buf->cpudata);
-	clr_trbe_status();
 	set_trbe_base_pointer(buf->trbe_hw_base);
 	set_trbe_write_pointer(buf->trbe_write);
 
@@ -1073,6 +1072,8 @@ static int arm_trbe_disable(struct coresight_device *csdev)
 		return -EINVAL;
 
 	trbe_drain_and_disable_local(cpudata);
+	clr_trbe_status();
+
 	buf->cpudata = NULL;
 	cpudata->buf = NULL;
 	cpudata->mode = CS_MODE_DISABLED;
@@ -1099,6 +1100,13 @@ static int trbe_handle_overflow(struct perf_output_handle *handle)
 	unsigned long size;
 	struct etm_event_data *event_data;
 
+	/*
+	 * Clear the status. No context synchronization is required here,
+	 * since context synchronization will be performed before TRBE is
+	 * re-enabled (see trbe_enable_hw()).
+	 */
+	clr_trbe_status();
+
 	size = trbe_get_trace_size(handle, buf, true);
 	if (buf->snapshot)
 		handle->head += size;

-- 
2.34.1

