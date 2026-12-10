Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919962;
	b=Tf92HJEEywOqzNXzbAAMa20acP7z41jIOoCbu/OUhxXFZP+RzjhFIohYUKp41vQdI9or
	 +KsuMvgHLQSmLg5t9mw3E/IRDnHp4TGVbsDKHrWyXvvEbQ5pG6C9zLawP4iHOsMQJrvgh
	 fPs/KjmM9YglK7X0i0H6IcWycBCDnMnjbWdZDoZECOlgqVztu47XrWGnqHa29R89cc21c
	 WG4Wv55oovd7UN7b1FsOowbtrzaYYv+WoLNo6bDvhi3w7zkWElg+MTaNdYvprs303Ia/6
	 DFPurK344CJQ/XAUbWVzlrTCDcgrfSUxq72X8Nyqzy0Bd2W6wLvp2f/4a7NRS2KpINw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GblTLgfSY1wJwx7GKb2W0jKr0lGbG4Q9Q0871+1JfgM=;
	b=eYggvHijbPvi5rMi+xQ5IbUL9FNz67k5ceAnt04qrpm5SlNR0O2c1L+AUtLXvKMol8FI
	 YcHaooLh0SzmnwaMI+Z2TFfAnSx0djjC5ULRE+GEgP8jBbZ3GHVlpvfpKe6xKs2cCKb70
	 hn9LUs3Ko693p7g9P6rMr3iCgFO2alHVKWSGTZbJoK3WD7sSCRd9zoPj6/TwE+1gv19iM
	 EntbaYWjRm+3gBb0pM2+GkPfTPAO11hc2kocOyjnNzlvTR2qxvoeNCnWf9GRo4m1Z2Koq
	 dj3LF6IvRqJwdGZIKqnM1LIhC8xhb8D3Py08ljVMVNUPH/TR1pcwIcPwA2tsAjy9VTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sx4UoFX6;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE84606A6A5
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE84606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sx4UoFX6
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo908629f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919961; x=1797524761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GblTLgfSY1wJwx7GKb2W0jKr0lGbG4Q9Q0871+1JfgM=;
        b=Sx4UoFX6PU8n4gHc5O/l8kC/jcC8guVcs43lfVitwe/En2Ni9u6TGHkraXjwqFrITV
         WLHIpyM+G7XeNQbfJO6JL2FX/wmYxFXHbbN5vxSivMuRKYF943TpQHyK3YGoh7pkaVkA
         f9QCeFZJREAlJv0AKyi0BjVtumaclfOc80bWqwBma8Ij2lp9Yop8uLtomfk001A0htdo
         sjwJVl19NYWphB4bUFqvt1WmcuYl5gFjTvmvNhbnBKDO3zyqSLUVilwDySHoDKwETSfV
         OYor00X34xW2ptxe9lqCRdOYaqPpJImIu6XfsGwXcUXiGrjWlhzHuT2eOtmp8oVpy4Mf
         NNxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919961; x=1797524761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GblTLgfSY1wJwx7GKb2W0jKr0lGbG4Q9Q0871+1JfgM=;
        b=OYK5OLZPV7qdQQZ7ZuTDPFinZkMEo8BAraH0P4GgQuFqKIovuE/FyIRw52rcDDFLTM
         +TsNX4DqtWHH9/kbE5ABpBc9tlqq/hmASsD1PM0HPAb60yrEb8M6c2Bq0iq78sJ1DsZL
         VxIFytznFFZfeMPhsiSDr9XaP5KC+6DOd81fpOA/wD/7E1fIozbUOsDXU6qYWD8ARXiF
         /EknOnQuqWstMAKg3RqWHDhnx+FdKEOQfuux8ewPvK1PrnxWSMuJV6aIvqgfyKF3MmXf
         gKZYwNH+Jua5GdgXk05WRHGpK35F5cqU/xY5o0CRFQh30VfhIvqH9CR5oH4YwqPI/v8O
         O4cQ==
X-Forwarded-Encrypted: i=1; AL+hErHryh4t6pACjLmtAT75yTtKCmMO9rY6D2vfxq+hsTjm0H0AaIGtnodzy6OCFA37lU5HAWjJPOKqhTkZEe4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjqpsf6uV6BD6t/Gzgjm8G6OpfylMS01W6DpK9RttbAdx3pxy/
	R3+RbkoQRCn08QZGjoRFuJSz5FpatZ70TLvsDyyxIfZlL/INa6/TiN/3RHhEGyNleOI=
X-Gm-Gg: AZFdTZd7Lxmmtnpr/i5kvYw2uRkLkLUDTQRdBcLyjZpAAg6HzgE1tBckxb/1Vs+9ljk
	J84WW8wge0oK0OB4O/r1hPhATXp86JK/eYbWaFVhmjpzmXezxG7GFLQaIvCU5PMwkyinPc7wH56
	dWwnrIZXfX6bS4e5jh1TvjxSwXsUutGvGsQszFVozAIjojgGge03jA/n1101N13HhkGpG8vTj8P
	zjeUd1BQRu7yAXHIRSWDRWtxWChiTYL5+USgLl0cA2cNUMKq42pDR907VjDbDBx2iC4v/YUt8z5
	wakxyrwXQnVkUgXKNQSPKzQg5fLY692Nb5A07qopkNchVz8FYUR3aioX3dkkj4+emWCHnJ6XOrp
	m1enummCpGpKt0nZIOwulqEJkydSbJF/gBchOdf5j0xB9y3wOtk/kD4ZFwHXChaEVSCZale1uJV
	iGsxRxa9DtJlsqWDUq5VZzbwt6UvdbdUZjO5VZVz5Arh0SSrNvp0FanQsenYv51WsdGed1b3edy
	9K5+ch8WtGr1MoIc6eXI/71IPls2KcmeVgODj/6t3E8S4Pv1WHu9HMGDAywHP65kIbPz5BVehyJ
	UIYKIAjkhKN7IwMlDHqx3C3/vtFuN+9b
X-Received: by 2002:a05:6000:2204:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4e1b98d0fcfmr6008778f8f.17.1796919960984;
        Thu, 10 Dec 2026 08:26:00 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:00 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:25 +0000
Subject: [PATCH v2 05/35] perf cs-etm: Use the exception level to tell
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
Message-Id: <20261210-james-coresight-jit-v2-5-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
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

Fixes: c9a01a11dfe6 ("perf tools: Add support for decoding CoreSight trace data")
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

