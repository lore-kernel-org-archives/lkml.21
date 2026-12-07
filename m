Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618059;
	b=BHb4Z3ssE9mT63L6ZTMBhGWHcoX6x9JZ8I8Ya6T6l3MMXma33dN67iYKGUlbgGfXwebS
	 rlCmGeo+Jos0p0T1z0Fid4NnywObQCvfPRGhn+RfztGRQGwmaaJLDMFjD+UMy4r90euNm
	 ZsMvtl09WpxbIAc9eOe738C++p5tZf+HYeN1fV8LS0rQ8uO0A0k2Gb3KMWUSMo9h1iLCd
	 Vm+XGKJMXG2H60nG+WdcaqirDCrfWR2MM/JCgTpKK00S/b6nQDR4bVaYMg7Ggiah05kuA
	 aqwyKB5pN5EK5N2z1u3HTVbo/Vd88H675TSrt5DSoJCVqyaEJwHWNyh5gpSNdDIXvMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ihZCvaZpiciKmZpqXQelJ/o5PbWbKWd4MyR+62AGlFc=;
	b=Zivdgv9ta5G9ThB2UsFvGomx/p8CVQEOFdpeJgtsFyB1JwHGcPBAFQrkH/F37T2Qn5xs
	 x3jxsIZN3Fw9HXaTrNEiKS2cRdX3agSJn8QwZatfpbqbX+RTnD13TBwYjM6Vrkqq1cFUs
	 gbqykeFPPrAq0PYUD4aUKQU4GlJhy3WkmrcHaMTL9TdBmg2WksIzNr7xSiA4ZAqEG2v2l
	 XQ8KR7nZQA0zbWuzJo6wpRP2z5cK7NkTy5tu3eG6Mhp2wSzLZyerqoHPxzZS/jFLRq1+t
	 ZwmH64nz0asn16O6eUyqjXpma33eO8SjlHTgW5Zif8J2GleRSSWPO8SbisM2+KQ++Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ekVkRRvl;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9866D606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9866D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ekVkRRvl
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5b37993ecso10717141c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618058; x=1797222858; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ihZCvaZpiciKmZpqXQelJ/o5PbWbKWd4MyR+62AGlFc=;
        b=ekVkRRvlnm7dPa3WPwePyJElDFhVZ39lLarA8S2OTarfTSBxgTCyqPqR4rSvDwUL98
         49kb9f+YvFm7VMKu2yMDkguxXgR7+UvCiUlxtzV6sb9f46r4QuLiFge+LBkBnGenMRMd
         bmFARn+AORPEThgOBQkukjgt51ysAeCXPG2jA3bwOIvrrZNocwR/j1RZ2BcVEIbfGKSp
         ss44pfpPfc78p+E3+6wjZW6RhF2bAJqPO9MhcaW9n4EodITgEzIKSBUMqiPkCoj9M9Tn
         VHQqyL75ucd9A5sw2C+dFN3OeK1U8BM4HAtyZ8a1+OijJ47tmIwB2uQ1bv0m6nAlex4f
         iUYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618058; x=1797222858;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ihZCvaZpiciKmZpqXQelJ/o5PbWbKWd4MyR+62AGlFc=;
        b=1Qkz/QgErmdmL90mUSGStR5oUj3qS6qSANr4Py9GB6A8/dGsLy2jJIv4q3IhYEWY7e
         DN0cQPhD7gxx/GtprC/se7BgxEfGb3Ftda33wHM2pPik9yzuVUXj0ilftMykDriDedKC
         7x4sG1DuHi48xC57oK9z1NFsmXrwukXTFZbgbA90bDxr4uHM030pVlaEolb5ckx+iCtV
         TW7OURsTFU7wyCRBlcuufQllP4iBZB5a8+0QsAYjtaHk4Ye/ONVYgg7+P6jH4anTcN+g
         ux0+ZWyDD14Dx8TOc9gGWbL1wKOfg/IfxI8wCr17Uuznx08yMOGqppyTkhHEvqqOcCPr
         h0Ug==
X-Forwarded-Encrypted: i=1; AL+hErHQsLghbSn5r16I8dAxX9bMe9cX/SI4f0cvsC5/wf9wTKMeyJpB/GZYC5PF1LLLOoksGzMsnFozKw82lDA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MozDOD6/SsRKL/Q01Ur6caeGjyR9/6R9+Qutcrr6r/dkE8Eo+
	SRVx+TJ6P8nJ80A2vMIfo1kbAh9sKVyy6i6PDQ/UlqrzsfjWZATBS4KvT499+m83Xvxq1X7/thH
	qVpy2FG06CA==
X-Received: from dli25-n1.prod.google.com ([2002:a05:7022:299:10b0:184:6cc9:b13c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:a4d:20b0:1a7:78a3:bda8
 with SMTP id a92af1059eb24-1b5d70f8d2cmr9000010c88.27.1796618057430; Sun, 06
 Dec 2026 20:34:17 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:00 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-18-irogers@google.com>
Subject: [PATCH v4 17/32] perf dwarf-regs: Add e_machine__same_arch()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The 32-bit and 64-bit variants of some architectures have different ELF
machines, such as EM_386 and EM_X86_64, while others, such as RISC-V,
MIPS and PA-RISC, use one ELF machine for both. Code wanting to know if
two ELF machines are the same architecture either normalized the ELF
machine itself, as in pmu_events_map__e_machine_matches(), or compared
the strings from perf_env__arch(). perf_env__arch() maps EM_386 and
EM_X86_64 to "x86", but distinguishes "riscv" and "riscv64", "mips" and
"mips64", and "parisc" and "parisc64" by whether the kernel is 64-bit,
and computing it requires string lookups.

Add e_machine__64bit(), giving the ELF machine of the 64-bit variant of
an architecture, and e_machine__same_arch() next to EM_HOST. EM_ARM and
EM_AARCH64 remain distinct architectures. Use them when matching
pmu-events tables and in is_pmu_core_len(), which compares a perf_env's
architecture with the host's.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/empty-pmu-events.c |  6 +---
 tools/perf/pmu-events/jevents.py         |  6 +---
 tools/perf/util/include/dwarf-regs.h     | 37 ++++++++++++++++++++++++
 tools/perf/util/pmu.c                    |  5 +++-
 4 files changed, 43 insertions(+), 11 deletions(-)

diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-events/empty-pmu-events.c
index 4ffee7cbb7dc..55c235988f30 100644
--- a/tools/perf/pmu-events/empty-pmu-events.c
+++ b/tools/perf/pmu-events/empty-pmu-events.c
@@ -5811,11 +5811,7 @@ int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 static bool pmu_events_map__e_machine_matches(const struct pmu_events_map *map,
 					      uint16_t e_machine)
 {
-	if (e_machine == EM_386)
-		e_machine = EM_X86_64;
-	else if (e_machine == EM_PPC)
-		e_machine = EM_PPC64;
-	return map->e_machine == e_machine;
+	return e_machine__same_arch(map->e_machine, e_machine);
 }
 
 static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 2d8ba19331c3..ae83cdd62372 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -1922,11 +1922,7 @@ int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 static bool pmu_events_map__e_machine_matches(const struct pmu_events_map *map,
 \t\t\t\t\t      uint16_t e_machine)
 {
-\tif (e_machine == EM_386)
-\t\te_machine = EM_X86_64;
-\telse if (e_machine == EM_PPC)
-\t\te_machine = EM_PPC64;
-\treturn map->e_machine == e_machine;
+\treturn e_machine__same_arch(map->e_machine, e_machine);
 }
 
 static const struct pmu_events_map *map_for_cpu(struct perf_cpu cpu)
diff --git a/tools/perf/util/include/dwarf-regs.h b/tools/perf/util/include/dwarf-regs.h
index 1da915c2683a..07f285a94e03 100644
--- a/tools/perf/util/include/dwarf-regs.h
+++ b/tools/perf/util/include/dwarf-regs.h
@@ -85,6 +85,43 @@
   #define EF_HOST 0
 #endif
 
+/**
+ * e_machine__64bit() - The ELF machine of the 64-bit variant of an architecture.
+ * @e_machine: An ELF machine, such as EM_386.
+ *
+ * The 32-bit and 64-bit variants of some architectures have different ELF
+ * machines, for example EM_386 and EM_X86_64, whereas others, like RISC-V,
+ * MIPS and PA-RISC, use the same ELF machine for both. EM_ARM and EM_AARCH64
+ * are considered distinct architectures.
+ *
+ * Return: The 64-bit ELF machine, or @e_machine if there isn't one.
+ */
+static inline uint16_t e_machine__64bit(uint16_t e_machine)
+{
+	switch (e_machine) {
+	case EM_386:
+		return EM_X86_64;
+	case EM_PPC:
+		return EM_PPC64;
+	case EM_SPARC:
+	case EM_SPARC32PLUS:
+		return EM_SPARCV9;
+	default:
+		return e_machine;
+	}
+}
+
+/**
+ * e_machine__same_arch() - Are two ELF machines the same architecture,
+ *                          ignoring differences in word size?
+ * @a: An ELF machine.
+ * @b: Another ELF machine.
+ */
+static inline bool e_machine__same_arch(uint16_t a, uint16_t b)
+{
+	return e_machine__64bit(a) == e_machine__64bit(b);
+}
+
 #define DWARF_REG_PC  0xd3af9c /* random number */
 #define DWARF_REG_FB  0xd3affb /* random number */
 
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 6d7f4b011f1b..52b0f500c651 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -34,6 +34,8 @@
 #include "print-events.h"
 #include "hashmap.h"
 #include "header.h"
+#include "dwarf-regs.h"
+#include "env.h"
 #include "string2.h"
 #include "strbuf.h"
 #include "fncache.h"
@@ -2104,7 +2106,8 @@ bool is_pmu_core_len(struct perf_env *env, const char *name, size_t len)
 	 * isn't portable, for example, big.LITTLE ARM and Apple core PMUs are
 	 * named after their CPU rather than "cpu_core" and "cpu_atom".
 	 */
-	if (env && strcmp(perf_env__arch(env), perf_env__arch(/*env=*/NULL))) {
+	if (env && !e_machine__same_arch(perf_env__e_machine(env, /*e_flags=*/NULL),
+					 perf_env__e_machine(host_env(), /*e_flags=*/NULL))) {
 		pr_debug("Can't identify core PMUs of a %s perf.data file recorded without hybrid topology\n",
 			 perf_env__arch(env));
 		return false;
-- 
2.56.1.915.g69d5ec7298-goog

