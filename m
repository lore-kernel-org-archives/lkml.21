Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378561;
	b=kiJunkiRz0pZ+nvftA8bOeBCIFOwonBec6Ph2PMxA9hdq9Kbt6/GOsESW7usBjcjblQQ
	 ePFk64tW8SVPeWV5TehF3ST8ko7QsL48bAu1qmK/vdXXx9VAUTfGJbLjI1O5RRX5nxX9I
	 J/ebfUTHJJ/q6bn9G+2EwxY0/USj6ShGpIUtJZywu1WthRCyu7ig3xm395VpnIT2d3z1j
	 pejTgq2izjxdJIF1UqME4/DYGm7YbVr9fJ+acQlSpsfOF2CxyUS2E1imkWAs+GlpNkM6f
	 yiu3DmMDTn6vAdaJLaNT0AtNeIlTjwozPsC1puu4nxHsn6yBX7ptqXWk96xIaLMxnZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mYOmGRFNdcTfqGuyXmJVGBjR4/+bXcYiXxGwg5ngBP4=;
	b=FdB9rCCXflkiA3qfIV3wxekdB5+ZI9azIvBuZZ6H85QU9GxYhdGU8+yiV3HinH0T+5bK
	 ErPy1GaFQZF4uksmKzrEoEEoJM5JIeISFWPhtI9bua4TeH+34yrvGQFRRDxPt6fNeXIQS
	 bNn3KG0BSDc4HVPaXGplGA6rS8jdnt3IiffirTQ9QeiCtTN3Tx7EEiSJYVf43bOeKe3fF
	 BFg3X5KoWOClAEjWI8rTsx1ngRvOWSzEGbPDUDb/hU6Bm9EM0HwAEp2OrXohEHwOM2yfE
	 yI60LZhBRkIVDiB9do09yW+JlorhFsr1vTfiTI8hi3tUthGg2ZAJdwEBVI1kfxMCohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KoqHs0lv;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE74A606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE74A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KoqHs0lv
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b620482f57so1103477c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378560; x=1797983360; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mYOmGRFNdcTfqGuyXmJVGBjR4/+bXcYiXxGwg5ngBP4=;
        b=KoqHs0lvuxwc+8jyMdRxr/RcZCRdMrHp7rX58gidfvHZwc2K+Zl6MrRRjcwIaBjtoT
         ttzZTSQAu12xP9zB1N58ISzmQ0rjtBQhe4MJCaBXM7W9vz/49JxsjOer19CEz79TWij5
         xpbsnwCWhzF63m6dfOqNqiUs9Niuj0ZvEkMBTYSz3q+Dz97H++7KfAZ+qSGV8RXB1HC6
         yalMYvphCDyCdBzH6YmTTSezd5bQpJfHKHYM150vUrhFJpfrMsBAR7Pgk6uXVFgvaJdv
         veCKJ5NAlSdB5iRZeH0tDD+SS9f1vHYwsOWRhOcvKPEGSgMQ2LB+XsVcRTbNbGRnGew0
         af/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378560; x=1797983360;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mYOmGRFNdcTfqGuyXmJVGBjR4/+bXcYiXxGwg5ngBP4=;
        b=XRfx+vrVRax6McpbYLuqFfK5uCtxU6wZTyvISnmFcviX8N30vClJ4isYZSSxTnDhux
         zMqRGyICl6SWxJvHYgHa87fGI+0sIhv5yuUnJ+/DkhcMA87nhBKKYBsmAZy7FP83opch
         bwX18s3fQLL3pyImZ6Io5WKDm3dKhopwcy17lh9rwKY8qKAEyliT0Y9MlXMvLpTAuoHq
         tuAPQhjvmFJIBbD3lrD3zVDA69zw/47p4BFhLo6TihD/3w6T/8cbYqR2dbtFD9GuO6ly
         AiqyyycThnk+8TCibjSMBpQHsCzZknC3KkWvl8oEEJ5U84r9YhcUeh5X2/Chi0e3Afgh
         EOyA==
X-Forwarded-Encrypted: i=1; AL+hErEHpkKpe+NuDFZgQ/WJnl7VMc/J99+c9tBG0jzwxKt0XsjwMexk+ti0141BBRbcS+L+NWd+Z2ZW9obdDNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG03qIKHbbIp700L9t6XmrTPoxpepTgPXXkjD7u4S3PJgr8QvEx
	5jmDK6SH1qnqkaOfGwmCyhwhowhtCQwb1R9Ezkes5q/6DC2bp0UI/RmaKP3fPmTLQEtJrd8mg5x
	hC3dQLfCxvA==
X-Received: from dlbqk6.prod.google.com ([2002:a05:7022:ec86:b0:1b7:8009:6c21])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9c3:10b0:1a2:fa1d:1de5
 with SMTP id a92af1059eb24-1b8ed72c188mr309336c88.20.1797378559612; Tue, 15
 Dec 2026 15:49:19 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:30 -0800
In-Reply-To: <20261215234834.2625121-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215234834.2625121-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215234834.2625121-14-irogers@google.com>
Subject: [PATCH v5 13/16] perf header: Support CPUID matching across all architectures
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

strcmp_cpuid_str() had architecture specific overrides of a __weak
regular expression matching implementation in arch/x86/util/header.c
and arch/arm64/util/header.c, so a CPUID could only be compared using
the rules of the architecture perf was built for. In addition, the
HEADER_CPUID strings written by get_cpuid() on x86 ("vendor,family,
model,step" in decimal) and PowerPC ("pvr_ver,pvr_rev" in decimal)
differ from the get_cpuid_str() formats ("vendor-family-model-stepping"
in hex and "0x%.8lx") matched against the pmu-events mapfile.csv
tables. As a result, finding the core events or metrics table for the
CPUID of a perf_env, such as from a perf.data file recorded on a
different architecture, failed.

Move the architecture specific comparisons into util/header.c and
select them using the ELF machine of the CPUIDs: EM_NONE for the test
and common tables compares exactly, arm64 strictly parses hex MIDR
strings and compares part, variant and revision fields, x86 matches
with an optional stepping (limiting the incomplete-CPUID diagnostic to
matching vendor prefixes), and other architectures match a regular
expression. Convert valid x86 and PowerPC (unsigned 16-bit PVR
version/revision) HEADER_CPUID strings before matching.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/arch/arm64/util/header.c |  48 -------
 tools/perf/arch/x86/util/header.c   |  64 ---------
 tools/perf/util/header.c            | 196 +++++++++++++++++++++++++++-
 3 files changed, 191 insertions(+), 117 deletions(-)

diff --git a/tools/perf/arch/arm64/util/header.c b/tools/perf/arch/arm64/util/header.c
index ee28add836b5..181836613087 100644
--- a/tools/perf/arch/arm64/util/header.c
+++ b/tools/perf/arch/arm64/util/header.c
@@ -1,5 +1,3 @@
-#include <linux/bits.h>
-#include <linux/bitfield.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <perf/cpumap.h>
@@ -10,8 +8,6 @@
 
 #define MIDR "/regs/identification/midr_el1"
 #define MIDR_SIZE 19
-#define MIDR_REVISION_MASK      GENMASK(3, 0)
-#define MIDR_VARIANT_MASK	GENMASK(23, 20)
 
 static int _get_cpuid(char *buf, size_t sz, struct perf_cpu cpu)
 {
@@ -79,47 +75,3 @@ char *get_cpuid_str(struct perf_cpu cpu)
 
 	return buf;
 }
-
-/*
- * Return 0 if idstr is a higher or equal to version of the same part as
- * mapcpuid. Therefore, if mapcpuid has 0 for revision and variant then any
- * version of idstr will match as long as it's the same CPU type.
- *
- * Return 1 if the CPU type is different or the version of idstr is lower.
- */
-int strcmp_cpuid_str(uint16_t e_machine __maybe_unused, const char *mapcpuid, const char *idstr)
-{
-	u64 map_id = strtoull(mapcpuid, NULL, 16);
-	char map_id_variant = FIELD_GET(MIDR_VARIANT_MASK, map_id);
-	char map_id_revision = FIELD_GET(MIDR_REVISION_MASK, map_id);
-	u64 id = strtoull(idstr, NULL, 16);
-	char id_variant = FIELD_GET(MIDR_VARIANT_MASK, id);
-	char id_revision = FIELD_GET(MIDR_REVISION_MASK, id);
-	u64 id_fields = ~(MIDR_VARIANT_MASK | MIDR_REVISION_MASK);
-
-	/* Compare without version first */
-	if ((map_id & id_fields) != (id & id_fields))
-		return 1;
-
-	/*
-	 * ID matches, now compare version.
-	 *
-	 * Arm revisions (like r0p0) are compared here like two digit semver
-	 * values eg. 1.3 < 2.0 < 2.1 < 2.2.
-	 *
-	 *  r = high value = 'Variant' field in MIDR
-	 *  p = low value  = 'Revision' field in MIDR
-	 *
-	 */
-	if (id_variant > map_id_variant)
-		return 0;
-
-	if (id_variant == map_id_variant && id_revision >= map_id_revision)
-		return 0;
-
-	/*
-	 * variant is less than mapfile variant or variants are the same but
-	 * the revision doesn't match. Return no match.
-	 */
-	return 1;
-}
diff --git a/tools/perf/arch/x86/util/header.c b/tools/perf/arch/x86/util/header.c
index b65856f3b846..5203e5cd151c 100644
--- a/tools/perf/arch/x86/util/header.c
+++ b/tools/perf/arch/x86/util/header.c
@@ -5,7 +5,6 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
-#include <regex.h>
 
 #include "../../../util/debug.h"
 #include "../../../util/header.h"
@@ -73,66 +72,3 @@ char *get_cpuid_str(struct perf_cpu cpu __maybe_unused)
 	}
 	return buf;
 }
-
-/* Full CPUID format for x86 is vendor-family-model-stepping */
-static bool is_full_cpuid(const char *id)
-{
-	const char *tmp = id;
-	int count = 0;
-
-	while ((tmp = strchr(tmp, '-')) != NULL) {
-		count++;
-		tmp++;
-	}
-
-	if (count == 3)
-		return true;
-
-	return false;
-}
-
-int strcmp_cpuid_str(uint16_t e_machine __maybe_unused, const char *mapcpuid, const char *id)
-{
-	regex_t re;
-	regmatch_t pmatch[1];
-	int match;
-	bool full_mapcpuid = is_full_cpuid(mapcpuid);
-	bool full_cpuid = is_full_cpuid(id);
-
-	/*
-	 * Full CPUID format is required to identify a platform.
-	 * Error out if the cpuid string is incomplete.
-	 */
-	if (full_mapcpuid && !full_cpuid) {
-		pr_info("Invalid CPUID %s. Full CPUID is required, "
-			"vendor-family-model-stepping\n", id);
-		return 1;
-	}
-
-	if (regcomp(&re, mapcpuid, REG_EXTENDED) != 0) {
-		/* Warn unable to generate match particular string. */
-		pr_info("Invalid regular expression %s\n", mapcpuid);
-		return 1;
-	}
-
-	match = !regexec(&re, id, 1, pmatch, 0);
-	regfree(&re);
-	if (match) {
-		size_t match_len = (pmatch[0].rm_eo - pmatch[0].rm_so);
-		size_t cpuid_len;
-
-		/* If the full CPUID format isn't required,
-		 * ignoring the stepping.
-		 */
-		if (!full_mapcpuid && full_cpuid)
-			cpuid_len = strrchr(id, '-') - id;
-		else
-			cpuid_len = strlen(id);
-
-		/* Verify the entire string matched. */
-		if (match_len == cpuid_len)
-			return 0;
-	}
-
-	return 1;
-}
diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
index 184e1306f677..114ca969335c 100644
--- a/tools/perf/util/header.c
+++ b/tools/perf/util/header.c
@@ -11,7 +11,10 @@
 
 #include <byteswap.h>
 #include <dirent.h>
+#include <elf.h>
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
+#include <linux/bits.h>
 #include <linux/compiler.h>
 #include <linux/ctype.h>
 #include <linux/kernel.h>
@@ -44,6 +47,7 @@
 #include "data.h"
 #include "debug.h"
 #include "dso.h"
+#include "dwarf-regs.h"
 #include "evlist.h"
 #include "evsel.h"
 #include "evsel_fprintf.h"
@@ -978,12 +982,87 @@ char *get_cpuid_allow_env_override(struct perf_cpu cpu)
 	return cpuid;
 }
 
-/* Return zero when the cpuid from the mapfile.csv matches the
- * cpuid string generated on this platform.
- * Otherwise return non-zero.
+#define MIDR_REVISION_MASK	GENMASK_ULL(3, 0)
+#define MIDR_VARIANT_MASK	GENMASK_ULL(23, 20)
+
+/* Is @id a full x86 vendor-family-model-stepping CPUID, with 3 hyphens? */
+static bool is_full_x86_cpuid(const char *id)
+{
+	const char *tmp = id;
+	int count = 0;
+
+	while ((tmp = strchr(tmp, '-')) != NULL) {
+		count++;
+		tmp++;
+	}
+
+	return count == 3;
+}
+
+static bool parse_arm64_midr(const char *s, u64 *val)
+{
+	char *end;
+
+	if (!s || s[0] != '0' || (s[1] != 'x' && s[1] != 'X') || !isxdigit(s[2]))
+		return false;
+
+	errno = 0;
+	*val = strtoull(s, &end, 16);
+	return errno == 0 && *end == '\0';
+}
+
+/*
+ * Compare arm64 MIDR values. Return 0 if @idstr is the same CPU type as
+ * @mapcpuid and its version, the Variant[23:20] and Revision[3:0] fields, is
+ * greater than or equal to that of @mapcpuid. Therefore, if @mapcpuid has 0 for
+ * the revision and variant then any version of @idstr will match as long as
+ * it's the same CPU type.
+ *
+ * Return 1 if the CPU type is different or the version of @idstr is lower.
  */
-int __weak strcmp_cpuid_str(uint16_t e_machine __maybe_unused, const char *mapcpuid,
-			    const char *cpuid)
+static int strcmp_arm64_cpuid_str(const char *mapcpuid, const char *idstr)
+{
+	u64 map_id, id;
+	char map_id_variant, map_id_revision;
+	char id_variant, id_revision;
+	u64 id_fields = ~(MIDR_VARIANT_MASK | MIDR_REVISION_MASK);
+
+	if (!parse_arm64_midr(mapcpuid, &map_id) || !parse_arm64_midr(idstr, &id))
+		return 1;
+
+	map_id_variant = FIELD_GET(MIDR_VARIANT_MASK, map_id);
+	map_id_revision = FIELD_GET(MIDR_REVISION_MASK, map_id);
+	id_variant = FIELD_GET(MIDR_VARIANT_MASK, id);
+	id_revision = FIELD_GET(MIDR_REVISION_MASK, id);
+
+	/* Compare without version first. */
+	if ((map_id & id_fields) != (id & id_fields))
+		return 1;
+
+	/*
+	 * ID matches, now compare version.
+	 *
+	 * Arm revisions (like r0p0) are compared here like two digit semver
+	 * values eg. 1.3 < 2.0 < 2.1 < 2.2.
+	 *
+	 *  r = high value = 'Variant' field in MIDR
+	 *  p = low value  = 'Revision' field in MIDR
+	 */
+	if (id_variant > map_id_variant)
+		return 0;
+
+	if (id_variant == map_id_variant && id_revision >= map_id_revision)
+		return 0;
+
+	/*
+	 * Variant is less than mapfile variant or variants are the same but
+	 * the revision doesn't match. Return no match.
+	 */
+	return 1;
+}
+
+/* Return 0 if all of @cpuid matches the extended regular expression @mapcpuid. */
+static int strcmp_regex_cpuid_str(const char *mapcpuid, const char *cpuid)
 {
 	regex_t re;
 	regmatch_t pmatch[1];
@@ -1007,6 +1086,113 @@ int __weak strcmp_cpuid_str(uint16_t e_machine __maybe_unused, const char *mapcp
 	return 1;
 }
 
+/*
+ * Compare x86 CPUIDs of the form vendor-family-model[-stepping]. A full
+ * @mapcpuid is stepping specific and requires a full @cpuid, otherwise the
+ * stepping of a full @cpuid is ignored.
+ */
+static int strcmp_x86_cpuid_str(const char *mapcpuid, const char *cpuid)
+{
+	unsigned int family, model, step;
+	char norm_buf[128], buf[128];
+	char vendor[32], extra;
+	bool full_mapcpuid, full_cpuid;
+
+	/* x86 get_cpuid() writes "vendor,family,model,step" in decimal. */
+	if (sscanf(cpuid, "%31[^,],%u,%u,%u%c", vendor, &family, &model, &step, &extra) == 4) {
+		snprintf(norm_buf, sizeof(norm_buf), "%s-%u-%X-%X", vendor, family, model, step);
+		cpuid = norm_buf;
+	}
+
+	full_mapcpuid = is_full_x86_cpuid(mapcpuid);
+	full_cpuid = is_full_x86_cpuid(cpuid);
+
+	/*
+	 * Full CPUID format is required to identify a stepping specific
+	 * platform. Error out if the cpuid string is incomplete, logging only
+	 * when @cpuid shares @mapcpuid's vendor prefix so non-x86 CPUIDs don't
+	 * spam the output.
+	 */
+	if (full_mapcpuid && !full_cpuid) {
+		const char *dash = strchr(mapcpuid, '-');
+
+		if (dash && !strncmp(cpuid, mapcpuid, dash - mapcpuid + 1))
+			pr_info("Invalid CPUID %s. Full CPUID is required, vendor-family-model-stepping\n",
+				cpuid);
+		return 1;
+	}
+
+	/* If the full CPUID format isn't required, ignore the stepping. */
+	if (!full_mapcpuid && full_cpuid) {
+		size_t len = strrchr(cpuid, '-') - cpuid;
+
+		if (len >= sizeof(buf))
+			return 1;
+		memcpy(buf, cpuid, len);
+		buf[len] = '\0';
+		cpuid = buf;
+	}
+	return strcmp_regex_cpuid_str(mapcpuid, cpuid);
+}
+
+/* Compare PowerPC PVR CPUIDs, matching @cpuid against the regex @mapcpuid. */
+static int strcmp_powerpc_cpuid_str(const char *mapcpuid, const char *cpuid)
+{
+	const char *comma = strchr(cpuid, ',');
+	char norm_buf[32];
+
+	/* PowerPC get_cpuid() writes "pvr_ver,pvr_rev" in decimal. */
+	if (comma && isdigit(cpuid[0]) && isdigit(comma[1])) {
+		unsigned long pvr_ver, pvr_rev;
+		char *end1, *end2;
+
+		errno = 0;
+		pvr_ver = strtoul(cpuid, &end1, 10);
+		pvr_rev = strtoul(comma + 1, &end2, 10);
+		if (errno == 0 && end1 == comma && *end2 == '\0' &&
+		    pvr_ver <= 0xffff && pvr_rev <= 0xffff) {
+			unsigned long pvr = (pvr_ver << 16) | pvr_rev;
+
+			snprintf(norm_buf, sizeof(norm_buf), "0x%.8lx", pvr);
+			cpuid = norm_buf;
+		}
+	}
+	return strcmp_regex_cpuid_str(mapcpuid, cpuid);
+}
+
+/**
+ * strcmp_cpuid_str - Compare a pmu-events mapfile.csv CPUID with a CPUID.
+ * @e_machine: The ELF machine of the CPUIDs' architecture.
+ * @mapcpuid: The CPUID from the mapfile.csv, a regular expression for most
+ *            architectures.
+ * @cpuid: The CPUID from get_cpuid_str() or HEADER_CPUID.
+ *
+ * The test and common tables use EM_NONE and are compared exactly, arm64
+ * compares MIDR values and other architectures match @cpuid against the
+ * regular expression @mapcpuid. HEADER_CPUID values written by get_cpuid() on
+ * x86 and PowerPC differ from the get_cpuid_str() format of the mapfile.csv
+ * and are converted before matching.
+ *
+ * Return: 0 if the CPUIDs match, otherwise 1.
+ */
+int strcmp_cpuid_str(uint16_t e_machine, const char *mapcpuid, const char *cpuid)
+{
+	switch (e_machine) {
+	case EM_NONE:
+		return strcmp(mapcpuid, cpuid) ? 1 : 0;
+	case EM_AARCH64:
+		return strcmp_arm64_cpuid_str(mapcpuid, cpuid);
+	case EM_386:
+	case EM_X86_64:
+		return strcmp_x86_cpuid_str(mapcpuid, cpuid);
+	case EM_PPC:
+	case EM_PPC64:
+		return strcmp_powerpc_cpuid_str(mapcpuid, cpuid);
+	default:
+		return strcmp_regex_cpuid_str(mapcpuid, cpuid);
+	}
+}
+
 /*
  * default get_cpuid(): nothing gets recorded
  * actual implementation must be in arch/$(SRCARCH)/util/header.c
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

