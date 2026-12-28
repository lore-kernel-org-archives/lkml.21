Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490076;
	b=zvSsnVUj1Zgk0dRqJ+M1p9VpEsHrbW8DqXrQ61qzsJsZifJ/E0WlxHodywWEDo88V23a
	 QA4ZAkd0XTiN0q+mGsjOAJNoS4wq/j2Rcj0UVVSARQwctdnngiyiypGyqKCECTuHocD5C
	 NwqGSOSge+24EJc0x1zhyGhV1lTu6sulDBv1ui2mHEcGAxEUG01Fhayiu/uLdnm38mXsa
	 fJV93IOra7BHn9kZxFbS4oSPYVnhyyzGS9tZtpcEBZWt26lBuTIRKWEhu+V6SJdljMYDy
	 uj77GPdkD5WgQ8Ij/vWuttnZH8D+8C0HBOdmywPXKREkKbprsxqrHPuCdLQu7eiqfVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490076;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=jUcCFhGKyyRsrIu0NFP/GWu7rx2sbCo9QkvdPAu481k=;
	b=bZghmtR7RA9vstArf5lmBiew+cLNSItoywZ/2ugPDDe57R4Ie0GkGvujHKYLp1LsZiUt
	 oS0HH74gns/Q6DHGvYPBUNeYAeLQT2rGjN1oHzUgir2SdE1U+Mv/8ILSE1Z0OOLnodl/Y
	 nVvOiTAxlQ3EYDZYtgqlQnQcr8zFKFbgp5X/h3vSgm8zhF0B5MGwvZAFQfgfcj6qNoIB5
	 R4avJ+xkDdEdaNpXSLfFyn/7roOzRQpQzPNE0fEO8V78WLGhp/TNzWeOtDigtPcBRTnr8
	 vsKVdQM711W+/L9t//Q5J3pg4krI9ZEyZ3vH9/0kXR+0eX+ak6AHN5ABK/oK82tOpHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ofZ94uQR;
	arc=none smtp.remote-ip=91.218.175.87
Received: from out-87.mta0.migadu.com (out-87.mta0.migadu.com [91.218.175.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72031606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72031606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ofZ94uQR
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vXSj001i67xw4H+yz+p/iJGWBdhwL2lVJBNBny5ifRs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490073; v=1; x=1799094873;
 b=ofZ94uQRasgqNOcwrio6GP/5qRSrXxbYfigQfKzNbBZO91SWMqxLV0wJeiJ8gnMj9bPfB2Mf
 FzN6TWrrMdLgY85U5ipJZ9vCnHAIOEPtbRXo42Bs3ztBZnDL7u7GBBuQJFgt0m+J7ifHhUXNtiO
 kW0AdFwTEH8f35KymF8eBpUw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 11fc871a2464d501;
	Mon, 28 Dec 2026 20:34:33 +0000
X-Mizu-Trace-ID: 11fc871a2464d501
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:19 -0800
Subject: [PATCH v2 4/8] drivers/perf: riscv: Reject raw event codes wider
 than hpmevent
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
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-4-b89216655b07@meta.com>
References: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
In-Reply-To: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0

With counter delegation, raw event code bits 56-62, and bits above 31 on
RV32 without Sscofpmf, never reach hpmevent, so the counter counts a
different event. Reject such codes with -EINVAL.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 620ab0443a6d6..c276653fcbc21 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -919,6 +919,7 @@ static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
 {
 	u32 type = event->attr.type;
 	u64 config = event->attr.config;
+	u64 raw_mask;
 	int ret = 0;
 
 	/*
@@ -961,7 +962,13 @@ static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
 		 */
 		if (event->attr.config2 & ~GENMASK_ULL(31, 0))
 			return -EINVAL;
-		*econfig = config & RISCV_PMU_DELEG_RAW_EVENT_MASK;
+		raw_mask = RISCV_PMU_DELEG_RAW_EVENT_MASK;
+		/* RV32 has no hpmeventh without Sscofpmf */
+		if (IS_ENABLED(CONFIG_32BIT) && !riscv_isa_extension_available(NULL, SSCOFPMF))
+			raw_mask = GENMASK_ULL(31, 0);
+		if (config & ~raw_mask)
+			return -EINVAL;
+		*econfig = config;
 		break;
 	default:
 		ret = -ENOENT;

-- 
2.53.1-Meta

