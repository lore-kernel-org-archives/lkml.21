Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033040;
	b=POjlWREFsO8r/itgsYLocxcQJXZuigq951gekkHz+S8W96Fa7C/Klsl4kjuuFHV6fgRd
	 ZQbHx4npjpvS63n/wush3WOLlv/ybc6PBi5iZ78+RdbwVcY7JvEQXufpNkiTYugRgYac1
	 cGxuauR7kl2MfQ1WWqaly6AsZhZ+Ej5y/ZKvrHm2qEcCamD8Z91KwvjIDGpR16z9xxuE6
	 +FckEJaqJnwhayB1XewGDpUm2c99zO7L21poMXoClmrcXcY9dzuPa2zgFeYFj+wX5o0sR
	 4eBkWf1eVPgKyBaLDKUzVVtR7JdIhx9GxQv7GrjCAIugVnyPJ7MlJL9NqmZN583ucog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033040;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=+41OF74iia6cGGa8LYJBrWZVjCBy7S3sYn2ZqQRS5Uo=;
	b=BPdGqQ9ZiG+dziagIPLYMXGnftk+E7snBeOUdTkSyLzCdZ/cxpMM15Bxa+KNvfy+3dl3
	 sM5CNlCMwX2SKDaygvgwC9UI25p4l8Tcn83r60HNHh0BQCP4/D1m6Y6DDUffbwpqwRomr
	 tJvmrXwJzbcPIsXu+KcZ9POztyBryjQLiJtbGrIPHTubpTp/XUaJfonhS6DSdKDGipR5s
	 9z9QXF+tx0aWp8hE7pafUCH7Dc5EsqtG+WXh22zAnSeYfeNz7WPCILabzBw1Pk30VE2r6
	 Wm6AVVXksjpMUsTMomdJI7XBZMqqufNiREcQvMCP4e3pnr/95USLPXNUPoGW2WbGuUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LmYsrxCf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0030606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0030606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LmYsrxCf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A7DC71477;
	Wed, 23 Dec 2026 05:37:16 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7DA7E3F85F;
	Wed, 23 Dec 2026 05:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033039; bh=E4K4h40g8rKTwRXNlqqb7CKo1GvCht7IIPojub1uZhI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=LmYsrxCfIiNzGjmKgofum1ivECHbPZpI1oAL8rVxbBmQkgOkK/RXkHD52mAKTX6Kd
	 B+JCu7MRzA8pYyPzAAmY0Mc/I5ihksm6BvkCvfllllMYrgEylobMK1PJOghiHrUPkG
	 i5lesYi/gltC4jDRQRe/6i75aI7sDCNFpsAI1USk=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:51 +0000
Subject: [PATCH v4 07/20] coresight: trbe: Validate perf handle before
 using sink data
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-7-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2645;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=E4K4h40g8rKTwRXNlqqb7CKo1GvCht7IIPojub1uZhI=;
 b=ku8aSUlxrgD3XbKw4wyiAW4ijD9igN1JkN1yqIMsyh/mf1TnoS2eZDvmerPpiJicrj+stZT5I
 UOGA7Mjv7ujCo0czb925B4sTzwbbSokVHXKn3J5FyKQbRCUbyRmcGmM
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

The TRBE IRQ handler looks up the sink configuration before checking
the per-CPU perf handle and its AUX transaction. This can lead to a
NULL handle dereference in perf_get_aux() or a NULL buffer dereference
after the AUX transaction has ended.

Check the handle and AUX transaction before looking up the sink
configuration. Validate the buffer's CPU association before using it
to drain and disable TRBE.

The per-CPU perf handle belongs to etm-perf and can be reused across
trace sessions. Clear TRBE's handle pointer in arm_trbe_disable() so
a late interrupt cannot access sink data from a subsequent session.
A NULL handle is expected after disable, so return IRQ_NONE without
warning.

Fixes: ac0ba2100298 ("coresight: trbe: Work around the ignored system register writes")
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 1eb5a35a1f058b8fbd7fd83d5800acb8ffc50e77..1383fd127fdb6cf7581995db287e70d98bf66d99 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -1075,6 +1075,7 @@ static int arm_trbe_disable(struct coresight_device *csdev)
 	clr_trbe_status();
 	isb();
 
+	*this_cpu_ptr(drvdata->handle) = NULL;
 	buf->cpudata = NULL;
 	cpudata->buf = NULL;
 	cpudata->mode = CS_MODE_DISABLED;
@@ -1172,12 +1173,18 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 {
 	struct perf_output_handle **handle_ptr = dev;
 	struct perf_output_handle *handle = *handle_ptr;
-	struct trbe_buf *buf = etm_perf_sink_config(handle);
+	struct trbe_buf *buf;
 	enum trbe_fault_action act;
 	u64 status;
 	bool truncated = false;
 	u64 trfcr;
 
+	if (!handle || !perf_get_aux(handle))
+		return IRQ_NONE;
+
+	if (!is_perf_trbe(handle))
+		return IRQ_NONE;
+
 	/* Reads to TRBSR_EL1 is fine when TRBE is active */
 	status = read_sysreg_s(SYS_TRBSR_EL1);
 	/*
@@ -1193,16 +1200,11 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	 * Ensure the trace is visible to the CPUs and
 	 * any external aborts have been resolved.
 	 */
+	buf = etm_perf_sink_config(handle);
 	trbe_drain_and_disable_local(buf->cpudata);
 	clr_trbe_irq();
 	isb();
 
-	if (WARN_ON_ONCE(!handle) || !perf_get_aux(handle))
-		return IRQ_NONE;
-
-	if (!is_perf_trbe(handle))
-		return IRQ_NONE;
-
 	act = trbe_get_fault_act(handle, status);
 	switch (act) {
 	case TRBE_FAULT_ACT_WRAP:

-- 
2.34.1

