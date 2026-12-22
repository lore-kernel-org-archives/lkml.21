Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932007;
	b=yXVyAhrkQFNeXjuqTjsh0AfVqa8HpbNXRrgxSz5ipsZaXk80pTtIWN/yec18mYy+vPR4
	 SuwqPOQ6Pne7p+Oo3pY+4lJy9LtZir4pmX0THwGexbWLfI17ONeLRV+/Ow2YopLjStW5N
	 XuW4rsqo+OK3VbIU+hPBWfpkm4vR1db5j8KxWbGMGkHERDaRptIHUnXRZZP1ZZ/CptXHW
	 rlANKtk/VYoblsTjNxuljQHD+HZYJNifWtkfJkDpfbId3fwBppM0xMbAL7p/UPMC2tX2f
	 tgwWyleAJQpduuxWVAWz0BU3BCvb48WTYMsusEvs28RjLsk8wAjHQ5o9doGzm5sfqGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932007;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Ev89+Ezri921cwCWmx+vuKmkrBCpqDdKLlVDYoETK9c=;
	b=TcILZfLLCO81whDBsVKX6AjlHZg3SgGH6UnSgUQdguJ4Ic5M+YEEu8MiwZAUWSfk/brB
	 imFYI9ID5mi6aZMv0xHixB0IF7SClqFZkPkod6gTTUUboUdWsoT6BAzNi5byViw7mcw9y
	 nv6K5fJKo3Mryee7rtiliElzlnj264+UyFVzkwuIRbyP/VEoe4BaJlSuhIoeeQowiPDOA
	 DOCYaZyWF5FqiSoMiqqMj19rfdLscuE7xlAaQQ25L7bWyQD1u+bzmAFh4FJsb6+ZGdaX+
	 n0RK3pZvRNFFMJIDBpTxes3ynPiSl8cu63xB8uR9MLyBnACBX7SwQjaT8uhMSSNQvCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=woveM3g9;
	arc=none smtp.remote-ip=91.218.175.79
Received: from mta0.migadu.com (out-79.mta0.migadu.com [91.218.175.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF591606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF591606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=woveM3g9
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dne8d20vC6jouULXEWzXjCcq7pkKDPz2ybKLqz7AaWI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797932005; v=1; x=1798536805;
 b=woveM3g9QyyIG48kvBWMzTyBrIt5u5QVL7ahjD/V3UZEoUUGe33V8WNzgO/oaJ2OjfFqqmZT
 Sv7snsBPl71YfdJUjHK8NvVbvxqdslqd694IvPAWimqkGQSg7xLeI5sOUUCNy0qs4raUpdJ2yGs
 EtnqaHNiPiesvfxJHTwSWbB8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 51bb598cbf6a8322;
	Tue, 22 Dec 2026 09:33:24 +0000
X-Mizu-Trace-ID: 51bb598cbf6a8322
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 22 Dec 2026 01:33:02 -0800
Subject: [PATCH 6/7] drivers/perf: riscv: Handle missing or pre-v3.0 SBI
 PMU with delegation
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
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-6-180055bed085@meta.com>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0

Counter delegation always runs with SBI PMU extension as long as the
firmware is OpenSBI as SBI PMU is always enabled by default. However,
a newer firmware may opt out which will break some assumptions in
counter delegation.

Handle all the scenarios with counter delegation when SBI may or may not be
present.

Without the SBI PMU, firmware events (config bit 63) pass event_map and
format/firmware stays visible, failing only at scheduling time. Reject
firmware events in rvpmu_event_map() and hide format/firmware when SBI
PMU is unavailable.

With a pre-v3.0 SBI PMU and delegation, rvpmu_check_std_events() runs
asynchronously on a kworker while perf_event_open() can start delegated
counters without flushing it:

  CPU 1 (kworker)                  CPU 2 (perf_event_open)
  rvpmu_check_std_events()
                                   rvpmu_deleg_ctr_get_idx() -> ctr N
    pmu_sbi_ctr_cfg_match()
    SBI_EXT_PMU_COUNTER_STOP(RST)  <-- resets active delegated ctr N

Skip rvpmu_check_std_events() when delegation is active, since hardware
events never use the SBI maps.

Because those SBI maps are unpruned under delegation and
sbi_v3_available is false without SBI v3.0, riscv_pmu_get_event_info()
causes KVM's EVENT_GET_INFO to misreport unsupported standard events as
supported and 56-bit raw events as unsupported. Route non-firmware
queries through rvpmu_cdeleg_event_map(), leaving firmware events on the
SBI path since KVM emulates them.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 48 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 7bde7190e8565..ef07538381693 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -132,9 +132,20 @@ static struct attribute *riscv_cdeleg_pmu_formats_attr[] = {
 	NULL,
 };
 
+/* Firmware events go through the SBI PMU, which delegation doesn't need */
+static umode_t rvpmu_cdeleg_format_is_visible(struct kobject *kobj,
+					      struct attribute *attr, int unused)
+{
+	if (attr == &format_attr_firmware.attr && !riscv_pmu_sbi_available_boot())
+		return 0;
+
+	return attr->mode;
+}
+
 static struct attribute_group riscv_cdeleg_pmu_format_group = {
 	.name = "format",
 	.attrs = riscv_cdeleg_pmu_formats_attr,
+	.is_visible = rvpmu_cdeleg_format_is_visible,
 };
 
 #define RVPMU_EVENT_CMASK_ATTR(_name, _var, config, mask) \
@@ -176,6 +187,7 @@ static DECLARE_BITMAP(cmask, RISCV_MAX_COUNTERS);
 static DECLARE_BITMAP(firmware_cmask, RISCV_MAX_COUNTERS);
 
 static int sbi_pmu_event_find_cache(u64 config);
+static int rvpmu_cdeleg_event_map(u32 type, u64 config, u64 config2, u64 *econfig);
 struct sbi_pmu_event_data {
 	union {
 		union {
@@ -583,7 +595,11 @@ static void rvpmu_check_std_events(struct work_struct *work)
 {
 	int ret;
 
-	if (riscv_pmu_sbi_available()) {
+	/*
+	 * The standard event check is only for hardware events, which always
+	 * go through delegation when it is present.
+	 */
+	if (!riscv_pmu_cdeleg_available()) {
 		if (sbi_v3_available) {
 			ret = pmu_sbi_check_event_info();
 			if (ret)
@@ -633,6 +649,20 @@ static bool rvpmu_ctr_is_fw(int cidx)
 int riscv_pmu_get_event_info(u32 type, u64 config, u64 *econfig)
 {
 	int ret = -ENOENT;
+	u64 hpmevent;
+
+	/*
+	 * With counter delegation, hardware events never use the SBI event
+	 * maps, so report what the delegation path can count.
+	 */
+	if (riscv_pmu_cdeleg_available() && !(type == PERF_TYPE_RAW && (config >> 63))) {
+		ret = rvpmu_cdeleg_event_map(type, config, 0, &hpmevent);
+		if (ret)
+			return ret;
+		if (econfig)
+			*econfig = hpmevent;
+		return RISCV_PMU_RAW_EVENT_V2_IDX;
+	}
 
 	switch (type) {
 	case PERF_TYPE_HARDWARE:
@@ -939,10 +969,8 @@ static int cdeleg_pmu_event_find_cache(u64 config, u64 *eventid, uint32_t *count
 	return 0;
 }
 
-static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
+static int rvpmu_cdeleg_event_map(u32 type, u64 config, u64 config2, u64 *econfig)
 {
-	u32 type = event->attr.type;
-	u64 config = event->attr.config;
 	u64 raw_mask;
 	int ret = 0;
 
@@ -984,7 +1012,7 @@ static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
 		 * counterid_mask is config2:0-31; higher bits would silently
 		 * truncate to 0 and read as "no constraint".
 		 */
-		if (event->attr.config2 & ~GENMASK_ULL(31, 0))
+		if (config2 & ~GENMASK_ULL(31, 0))
 			return -EINVAL;
 		raw_mask = RISCV_PMU_DELEG_RAW_EVENT_MASK;
 		/* RV32 has no hpmeventh without Sscofpmf */
@@ -1891,9 +1919,13 @@ static int rvpmu_find_ctrs(void)
 static int rvpmu_event_map(struct perf_event *event, u64 *econfig)
 {
 	if (rvpmu_is_deleg_event(event))
-		return rvpmu_cdeleg_event_map(event, econfig);
-	else
-		return rvpmu_sbi_event_map(event, econfig);
+		return rvpmu_cdeleg_event_map(event->attr.type, event->attr.config,
+					      event->attr.config2, econfig);
+	/* Only firmware events get here with delegation, and they need SBI */
+	if (!riscv_pmu_sbi_available())
+		return -ENOENT;
+
+	return rvpmu_sbi_event_map(event, econfig);
 }
 
 static int rvpmu_ctr_get_idx(struct perf_event *event)

-- 
2.53.1-Meta

