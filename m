Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260530;
	b=zuFfF52nM+cGAuZf9edfwG9EJEeAUp70geyODBJ6GITMaYGwOOjCQgPG5KNrArU/zsY8
	 d1LTk07Ld6KRxXCFFx3nGBmDMt5qPB1xFiW4nnkcU2wbwycY6cXbftDK6s+PONWC43nAb
	 g7tG2fPWLjCgNGjXH1w/yhpZB5Uxiefauedx+rOHXI2m5eLBdYtH0N9zgYLeYMQMFPLS4
	 YmyFZqMO17t4G6ERmAEglV7rG4JY83Xyx0r9NYSyUoDGJ69O1Y3hYOqg9+G0e4nibVxF7
	 yX51CUbAO7/CZOwBopVe4+7rADHW/pp0eekgiTXQmTgHuGTF0qiChDTzQVG3fuuRdFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eYO4cqXDHkrN5M8dTSemM9Eg4CuhPUrlhvdmiJxlvys=;
	b=t8Jy+CE49MZc5sE6Dy+k2GqJOTXolo4wuVmjYIPjZl/r299vxxYZW0v0+4iqe3TvOkVq
	 O397gqFp00H/0+MZHXlhODAqPSX+aWzufbimFAqul1+aIosIqYZpO4BVGrhxnFczPZOAI
	 /tt8jMJTgiIzol0E+3el7DaO/+r8nmd8JQ2b0Hdjwa+KMS53NRLqyAik6exXTXlfWjtY4
	 Kd1bf87swcT4Y9DORuMknuwUMxqH2rDWmso7X+cdHCxX9I6zu00mOpQXA4P3VV3jzLFYu
	 TsODEazBB5ihjITqRd+pUWV5NULes7UkBRAxwmZKtmh956MJjO5VZndSVywDqGZQQ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AMMFvITZ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7228A606A6B7
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7228A606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AMMFvITZ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd81927addso9807325e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260529; x=1797865329; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eYO4cqXDHkrN5M8dTSemM9Eg4CuhPUrlhvdmiJxlvys=;
        b=AMMFvITZ//7AYvj3xbnqmWCDIqV+6k2LIY2HaQLwSzbStDd7UfnLtd2fsQoXxN6Vz3
         lcViy31jZwVQ+bm5BfMrDiuujgg1RLIrf15ZbkkUC2TXgEvgtnGq1wZD+fqxxqZY1Z6c
         IrvZawmqVn9KWhBBz3LN6ntVdOMmUYQRe1v6eKW8x+E+8vc2moCpwIcdT9GDwrHFcze3
         joyYp0JaY4qYQXhVJn6HYBVoMT01pQ06Ey0uObWIHQNb/8Q2gxwf7cQm+BZSWKKGfhEY
         Cu6Qn92gBL14EYBtZTKI5RqzBvyh3tg6/Hqym9GuYciSB05ghf5eurfc8nUQDXkL4wKa
         iv6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260529; x=1797865329;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYO4cqXDHkrN5M8dTSemM9Eg4CuhPUrlhvdmiJxlvys=;
        b=snrHj51ngnTj6tMFFyvms0iXBT0J7u+xu3Wy7eNze+MG1d++CZSTwv3O45/O5yrh+y
         DCGOlXPBlwbxbGm1oAMaoWk8V2lCA/CV6YF2t6RzkueF9O047M61/YLF7EGiq0yLD7GU
         BlNtF/EVcBKdVZQwjJ2YDfVvxwdHSS4geOD0VhTC6e7DvhvBCoVsQrr9CG4HvHsLQGNR
         t67LuKJHXsDk7XgnVmX9ienFUhbX597C2Bk6Aw6xcwAFzJSskUtsJ9hEFdv2Ek+Uq+qE
         IjMaob+vbbNb5EiY3OnNu0KOpffTN68fI3S4UImlArAQBcBV2uprcUUmNRnJ55uGAbgL
         NSuQ==
X-Forwarded-Encrypted: i=1; AL+hErFjyudS1HN7v6ma8pQTcxfZXqIFbw/JNsD/DNwpMYDEN2TX+ElxdWjxPUM2LVDqsxyzO9sUzmu4PHWHONM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VeS43DFfNZMFClh+ZibspkFlJbre9mhgfHvmsbXa7rZSDqsmz
	WhC83CrHCR7y+DktPWtn5wQAx1pRkhWekAo8sw8DwNL0fqm2/ZXzJX1iP/+7FMekgXM=
X-Gm-Gg: AZFdTZfc4ByWdsP+Y5bzD1gScGmcDevHsH0wfRJ9hT/j3g08fQaSkwDfwbe2n63fqI4
	T8h8OIcP4A7SxGU6UCu18FViBQHuf79qWBSCSk0Xp4pll3C49iGL4ON+M0+1PMsghZ2TkRJyQ37
	P/ERhCRxnNIjLasJM5vM1OqFvJ3lKmGmOwvj7VqywKpEOjYLzoCtftJ3G5JjlV2t6ZnNyGRWYm/
	x02QnGv2sUY9zN7fdiPkJByzhBAl3KAwV5CTuxsGMnZDM7IdNPE8O/MOVCz6NT9DX5RcEdUXrV2
	gwNlXtAzknQPMzccAf9uq9Df0cf8aYLyCakELU0CHAXDMceoVs4DyaGeQGKrobHlkTjHMoMFzqm
	9nn2MvwBy9BNBYHMPNLKG58ghnpndW3oVl+fYpySBBD+O9eLTiwgJW1+vmSeYsDc9HJTPcchBF0
	EzX3i6FazeuHPAeXUjm3Dy/jgexDXbDUxH7amsHp/RypxkWGqpy0MqbPVcPuARuwNQ3u/D7No4Z
	WfwwYujd9PWDP8mp6tpTCPBFqUuU4WeGi7JASqOAH69/r0lxRWyuO41Pv8J9bZuBMyc/rg0Fz8z
	Yq3ftMkpQIVLJclAGtTXz4I8xOH9fRgLxIeWl31YLI7A+3RHvDL1SQ==
X-Received: by 2002:a05:600c:8b76:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bc34d4f2a8mr132481495e9.13.1797260528981;
        Mon, 14 Dec 2026 07:02:08 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:08 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:10 +0000
Subject: [PATCH v3 05/36] perf cs-etm: Use the exception level to tell
 kernel from user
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
Message-Id: <20261214-james-coresight-jit-v3-5-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

cs_etm__cpu_mode() decides whether an address is in the kernel by
comparing it with the kernel start address. On arm64, modules are loaded
below that, so module code is looked up in the thread's user maps which
results in a decode failure.

The exception level of the trace is known for ETMv4 and ETE, so use that
instead and only fall back to the address when it's unknown. This
enables the ability to decode trace from kernel modules.

Fixes: 20d9c478b01a ("pert tools: Add queue management functionality")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c |  6 ++++--
 tools/perf/util/cs-etm.c                        | 12 +++++++++++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index b9397151748b..f133e11ccc7b 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -462,7 +462,8 @@ cs_etm_decoder__buffer_range(struct cs_etm_queue *etmq,
 	packet->last_instr_type = elem->last_i_type;
 	packet->last_instr_subtype = elem->last_i_subtype;
 	packet->last_instr_cond = elem->last_instr_cond;
-	packet->el = elem->context.exception_level;
+	if (elem->context.el_valid)
+		packet->el = elem->context.exception_level;
 
 	if (elem->last_i_type == OCSD_INSTR_BR || elem->last_i_type == OCSD_INSTR_BR_INDIRECT)
 		packet->last_instr_taken_branch = elem->last_instr_exec;
@@ -607,7 +608,8 @@ cs_etm_decoder__set_tid(struct cs_etm_queue *etmq,
 
 	packet = &packet_queue->packet_buffer[packet_queue->tail];
 	packet->tid = tid;
-	packet->el = elem->context.exception_level;
+	if (elem->context.el_valid)
+		packet->el = elem->context.exception_level;
 
 	/*
 	 * A timestamp is generated after a PE_CONTEXT element so make sure
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a75b550f1267..0bc54c281ad4 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1134,8 +1134,18 @@ static u8 cs_etm__cpu_mode(struct cs_etm_queue *etmq, u64 address,
 			   ocsd_ex_level el)
 {
 	struct machine *machine = cs_etm__get_machine(etmq, el);
+	bool kernel;
 
-	if (address >= machine__kernel_start(machine)) {
+	/*
+	 * Prefer the exception level when it's known, because arm64 modules are
+	 * below the kernel start address.
+	 */
+	if (el == ocsd_EL_unknown)
+		kernel = address >= machine__kernel_start(machine);
+	else
+		kernel = el != ocsd_EL0;
+
+	if (kernel) {
 		if (machine__is_host(machine))
 			return PERF_RECORD_MISC_KERNEL;
 		else

-- 
2.43.0

