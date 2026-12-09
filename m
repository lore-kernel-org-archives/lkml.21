Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788806;
	b=YPdb1rxXOFsN90JdkKeCYVGTP2AceFGU+ZTEWtUm8iR2hwfmiUC5pGgU5k22hlCZfNif
	 Vz6F3VKPija+GkCR+72xITWGBicnUZwIZfMBwMNX8v9x5yT5bLyb3UgxBCu1DVQtyCCUN
	 CdhtB4d4AMelR6GHyvk8khpy1gAzUzLT1fRnA3Z50EvKvIEgGQ+1n0yBjUJI9avM8byTv
	 gCBJwPp+C62WmmNdNrbQqOgv12Tk9j7LpLqxmTsR1Qvz65WUY+FEbziKLkwu6JCPRGbkm
	 IzGn0kPpNF2JusJQiJuoxFEIXBiBaWWNpMqlAtb92NThMvYv0swM60hmLXcTH7mEkPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4xMi3swQS9B/uewtlOdRfS/zW56FCO6wXZmSfLYIfaY=;
	b=gmyeoK32YH5RpUdbOm4J0wGzyYsMahj5eBFiR8Asup40/eb8hhYkJkOVaHAUlw+/Y0LK
	 njckcoSdUGRLGrbd3X7MrePFsVDpzT9Kws/9Ql0fKxQBSCJQ1iz+djh2yBmk149OIlUY8
	 f3hdRL+cNx8yiAq4/Me8PSvjJC+RhtPnfY7BTxSo/OYpDO3mLLsDjMZNzwlYKXSxUSHaI
	 Pu1V9P6Gp81lOsuOTnlUhLF0COmGO2Ys0iEP8aadHkV/oECla5A7lUWbIn+3ZVqbfCLd3
	 kION0puN0zXeT09FKhPmROvbiMjcoqIhfIYfnpL8BQej3aGP1U7AargnfRMetA0dhvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IAKb7lbV;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE88606A693
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE88606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IAKb7lbV
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so871111eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788805; x=1797393605; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xMi3swQS9B/uewtlOdRfS/zW56FCO6wXZmSfLYIfaY=;
        b=IAKb7lbVnpoyLRBRazkMRb64+viV+2kw/ct5g8+PM9BCaoopwER4LXEdHOqFgqAL/j
         F0Ztu/DtpKqEJWCFghaJGZUhUv4Se5NtrDWu9yiWPKKyCqPBj7Rz7G0BCMp5RRyKG8KK
         Y5kPn5CQed1bE7QOgKLiJ0CGGRaJgMvDshpaWk1nW8I6Rw37RwhtP6BoG5BluUFL/YGe
         m+9umxOCH4Wz4tpN+zqXBSFc7SUW2V5vrUiCSUogp8Ji92qxOZfZjdvLnW6DFINeLqUo
         GBwVtPthVXmYd4OaRXy9cKZGGD7SZn+NJaSfBhrrDMyk+qJapjPjwbMmjuHBi7iSC9nj
         SVpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788805; x=1797393605;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xMi3swQS9B/uewtlOdRfS/zW56FCO6wXZmSfLYIfaY=;
        b=NerC61c5s1PS+DHgcvmlBrhasCQiJm5v8n/OGta9RDbxqVeoKI95/Ua+LnY/eTF55k
         iKUhjLy3jGH9iEngAc5lFk9beI4/5QveRevapX4IdxfR8Oi6TTHbm+AhN9mwd5nly+x1
         JsNMlGFCLd/f4hlq2KGJUe5g0M2amzK1s04Tvv+qNwST24i1OG6MRDCRL6oripW30hxI
         zlbJ8Vw13smcMaN065RPXM0nsD5TF+91qZqSeuX8nuA/Fj+DorWCiQXNxN94TbtuvNGP
         6CURp2YlWPsfpJc/f3xfBMfe52xsl8qrPUYR7yYW9h2oyUD/+bv9AuGuvXWvf7UX6dME
         VYLg==
X-Forwarded-Encrypted: i=1; AL+hErHYgtQ6p/WUNuNJv6sl34EjZidV5FTjBOpM6gZW5W1pFtr6wQbuEMZtKSp9q2ByPKn/2hn32MA/ExilGPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8MzvuhXmAfyc2Pzs1bc3moWfWLAlC9HcCYm3XdnA5iiVC8fwt
	jrjRunB6x0frwoJit529luvUd27atkiBxEzRummBHbEzogkaD8+PH70OWbWBuahjCSqph7JkhNf
	vnVDNtqO7qg==
X-Received: from dyrp27.prod.google.com ([2002:a05:693c:69db:b0:387:2478:62bc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d191:b0:386:ea18:7868
 with SMTP id 5a478bee46e88-389abcc19camr4155758eec.2.1796788804482; Tue, 08
 Dec 2026 20:00:04 -0800 (PST)
Date: Tue,  8 Dec 2026 19:59:35 -0800
In-Reply-To: <20261209035943.18788-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com> <20261209035943.18788-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209035943.18788-10-irogers@google.com>
Subject: [PATCH v2 09/16] perf dwarf-regs: Add e_machine__same_arch()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The 32-bit and 64-bit variants of some architectures have different ELF
machines, such as EM_386 and EM_X86_64, while others, such as RISC-V,
MIPS and PA-RISC, use one ELF machine for both. Code wanting to know if
two ELF machines are the same architecture either normalized the ELF
machine itself or compared the strings from perf_env__arch().
perf_env__arch() maps EM_386 and EM_X86_64 to "x86", but distinguishes
"riscv" and "riscv64", "mips" and "mips64", and "parisc" and "parisc64"
by whether the kernel is 64-bit, and computing it requires string lookups.

Add e_machine__64bit(), giving the ELF machine of the 64-bit variant of
an architecture, and e_machine__same_arch() next to EM_HOST. EM_ARM and
EM_AARCH64 remain distinct architectures. Also provide fallback
definitions of EM_NDS32 and EM_RISCV for older <elf.h> headers. Use
e_machine__same_arch() in is_pmu_core_len(), which compares a perf_env's
architecture with the host's.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/include/dwarf-regs.h | 45 ++++++++++++++++++++++++++++
 tools/perf/util/pmu.c                |  5 +++-
 2 files changed, 49 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/include/dwarf-regs.h b/tools/perf/util/include/dwarf-regs.h
index 1da915c2683a..40f9d3f16b0e 100644
--- a/tools/perf/util/include/dwarf-regs.h
+++ b/tools/perf/util/include/dwarf-regs.h
@@ -22,6 +22,14 @@
 #define EM_LOONGARCH	258 /* LoongArch */
 #endif
 
+#ifndef EM_NDS32
+#define EM_NDS32	167 /* Andes Technology compact code size embedded RISC */
+#endif
+
+#ifndef EM_RISCV
+#define EM_RISCV	243 /* RISC-V */
+#endif
+
 /* EM_HOST gives the ELF machine for host, EF_HOST gives additional flags. */
 #if defined(__x86_64__)
   #define EM_HOST EM_X86_64
@@ -85,6 +93,43 @@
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
2.56.1.987.g2ec0ab4260-goog

