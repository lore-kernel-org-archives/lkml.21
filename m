Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523405;
	b=nxRGBCeXrr0KjanJKdjzP8UfMsN1zjqTNjoxYK93XOYiMSD5mSiMOLXJZ2eAjYgMDpHh
	 xPOkKVz+eTuNRsYw0/VthmBPd+pfOvXqy0W0gggcVVNaFaE8RKwpLwpuZVTkvPF1uQJkp
	 kRKvAi4b76bETFS4lrKpPstNxmTo0KmaHYETe3OoPsG6MYoKurcEuO1VCGNNtOOmGnvWH
	 aLWXc8f+G0r8vry8PbdPKe6bm5bF/fC2tKJYY6H5Obq0FOlL3/NYV+E8r/DAQDMyDxARG
	 QnTP/nBveAtgv8dRPQNr8rmlJnzSamZlVDlKSEtT99F51tD63KykGypG8fu35eUfIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523405;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=TNntx5G2V3KzugAn+44o9QvThQnvsSiNSX6ALebDOZQ=;
	b=KhsYqwnrtPcbNdKiY6u0UnrERYEsboSTGcnrtf75IlylHSQRbtEGChXEcUEI/cYFfIHH
	 Rbv4pg6cIsfOXfehpY+y7mIxf8PhNAh6QjM/iiC9+R/Bczi6w1yGBNZg/orP56/gSjBe/
	 LrVyigObfXjbSkYzkN8RCvcTmD5491PbzkrEA1qcMcBq50SrNsrLrYvpVh2LX+RtTnjen
	 3UDrTLj6kX522RSamos48HLnnVhKQb5bUbwntqLggzkcrfPuBW7yIC5sLAOcmnDuI8iT7
	 3kvmzEEQkXR2h0KB427TcfCBomezlC4+dYS1wb2p3P5lzCbOK47+JB6UQA6OcMkNagg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vfFPZ9XC;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB8BD60A3833
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8BD60A3833
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vfFPZ9XC
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 947291476;
	Thu, 17 Dec 2026 08:03:21 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 70A043F632;
	Thu, 17 Dec 2026 08:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523404; bh=rbJtpOVdIed3eJvJxZNf991dSDGVTI5AzLDMWotbj4M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=vfFPZ9XCWPUfinpNhh0qalxI6jolV6O/EVcUXRZCq5cgaQVDe3alXxoqnt305E0pe
	 mQKz7accTJlfNZvi7vl/UwNFYaEVbee6XcVay7/lkcplwDdcvtdcRJvrdobhgGipFl
	 LDk6lQaURT3uSBlKBjps2QtkVfyoYNMup1UkNnmM=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:53 +0000
Subject: [PATCH v3 14/20] coresight: trbe: Simplify wrap status handling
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-14-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=2746;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=rbJtpOVdIed3eJvJxZNf991dSDGVTI5AzLDMWotbj4M=;
 b=b6mM6R2vg/auUTjsIyp9ef1Hofca45ZfybFu6tSQPXzFS8dmmHz7yF4UNCDZX41b/e/rf4lrq
 7ko1S63UnPIBgWtmBYLjmXZGSgCABNuMajR7ej+5B4YMWhElVluM+17
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

After explicitly decoding the TRBSR_EL1 EC/BSC values, the driver
handles unsupported or unexpected stop reasons before the WRAP check.

TRBE sets WRAP when the write pointer wraps to the buffer base.
WRAP stays set even if the overwrite erratum causes the pointer to
advance past the base.

Remove the redundant pointer comparison and erratum check. Use
TRBSR_EL1.WRAP to detect a wrap and drop the unused perf handle
argument from trbe_get_fault_act().

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index e3fba44bb2991284a0d1853591deac451b11592f..0563bf0d5fa924ecca3af4b3f38711f5ad64ead1 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -667,14 +667,11 @@ static void trbe_enable_hw(struct trbe_buf *buf)
 	set_trbe_limit_pointer_enabled(buf);
 }
 
-static enum trbe_fault_action trbe_get_fault_act(struct perf_output_handle *handle,
-						 u64 trbsr)
+static enum trbe_fault_action trbe_get_fault_act(u64 trbsr)
 {
 	const char *err_str;
 	int ec = get_trbe_ec(trbsr);
 	int bsc = get_trbe_bsc(trbsr);
-	struct trbe_buf *buf = etm_perf_sink_config(handle);
-	struct trbe_cpudata *cpudata = buf->cpudata;
 
 	WARN_ON(is_trbe_running(trbsr));
 
@@ -722,14 +719,7 @@ static enum trbe_fault_action trbe_get_fault_act(struct perf_output_handle *hand
 		goto out_fatal;
 	}
 
-	/*
-	 * If the trbe is affected by TRBE_WORKAROUND_OVERWRITE_FILL_MODE,
-	 * it might write data after a WRAP event in the fill mode.
-	 * Thus the check TRBPTR == TRBBASER will not be honored.
-	 */
-	if ((is_trbe_wrap(trbsr) && (ec == TRBSR_EL1_EC_OTHER) && (bsc == TRBSR_EL1_BSC_FILLED)) &&
-	    (trbe_may_overwrite_in_fill_mode(cpudata) ||
-	     get_trbe_write_pointer() == get_trbe_base_pointer()))
+	if (is_trbe_wrap(trbsr))
 		return TRBE_FAULT_ACT_WRAP;
 
 	return TRBE_FAULT_ACT_SPURIOUS;
@@ -910,7 +900,7 @@ static unsigned long arm_trbe_update_buffer(struct coresight_device *csdev,
 		clr_trbe_irq();
 		isb();
 
-		act = trbe_get_fault_act(handle, status);
+		act = trbe_get_fault_act(status);
 		/*
 		 * If this was not due to a WRAP event, we have some
 		 * errors and as such buffer is empty.
@@ -1243,7 +1233,7 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	clr_trbe_irq();
 	isb();
 
-	act = trbe_get_fault_act(handle, status);
+	act = trbe_get_fault_act(status);
 	switch (act) {
 	case TRBE_FAULT_ACT_WRAP:
 		truncated = !!trbe_handle_overflow(handle);

-- 
2.34.1

