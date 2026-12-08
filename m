Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766691;
	b=zKRWYUoYcOl/LrESq1CfZgiE2ExZBakzkoUHYz+xqafPsw22w/IR/WrqF9cAcxNHwmn2
	 7nyJvGiWcF/gpIkX/MjgntVFYV0VFfLkIrWc0z6auRTSuQEscRs12LvpYNb+eAI9rlGWX
	 RHlWKagIJqZwVQ0l6J+8aIarerZvyc4b+Gbv+jJ4Vpw88QzNbeWJQ4SJtFrWWwtAj8tKV
	 bbWQlXa8iTxERNyIGmNv+PSipi3qrNVGq15MyIvJZ3LWm8MUyi0mrXXDJlkItnAyuY3xY
	 5QWZzhZ6DBUFuGoocES1xUwGckqKF8lfG0zXx1Si9oAtidZ3Xqq5sWkPYgdZhUNURgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4xMi3swQS9B/uewtlOdRfS/zW56FCO6wXZmSfLYIfaY=;
	b=EErMtrozC2ysXV+c1bPiCmnd6hb/ph4BTcESAMBDp8J6mSHfkB9An8Z/JxX3IRiVjr+U
	 fuQgwF5b1YpMf4zoE6mOKsxYOEa+0GJsYT53C1EF5q/B7OtCs+fukhjfM5F5xhasryF+Z
	 htsBR5J37Ua2/5hLeq3C6fKc/xD1a8sUfHHwUkrUcNROOroegNswe1t1oYzT3J2dnNN2e
	 g1PAKzBhFxSLNbupAOWkz+XquLlwIulGq7qIXkPtY8wZo08fE029TZcevQuihwDpyCx4f
	 AyjBLJSdA+U2lkX5DZgwelCw6/byuVavb9u0drPB60j4FosRCFf6rZJ5va8/HPpBbvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qF6FaUT0;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8323C606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8323C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qF6FaUT0
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862b952fb06so128902a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766690; x=1797371490; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xMi3swQS9B/uewtlOdRfS/zW56FCO6wXZmSfLYIfaY=;
        b=qF6FaUT0Ju65+3DhtBDjeuRkXGMa4tpUm2oNCOc0ov8YlGCrvHSYcIz1AoVcGKAKh+
         /uEyFQrmEVdc7imZJtvHdpjTDt2QTe5MohFqCJxmDrTgGPldQMeWvZ3bmMShIipHseJw
         djAHrMv/P8gRkKnJu6VcylSvgBFs7KjEz/7D+QSdV1rfn5n4n2XBgBOX1LJ/KdHXkF52
         yuS3skoR1H3ydc/X5CHEWOgJpYihDyW3rGEIsgC5GblwA1F71o/Docnkyrc1dDR07iL5
         +mGjDBFNQMKdbFX8sUVdtquoZ0F9xC6k4dzcPDZEnyHTZiWuAAW8uZOtQ/XJPn10CvQH
         +Czw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766690; x=1797371490;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xMi3swQS9B/uewtlOdRfS/zW56FCO6wXZmSfLYIfaY=;
        b=2ZmK6lGsbtt3ntBk2oGIXaoaBW+lRylT0/fPyYnUjI5upWOBD7Mw1I4mPSzcs6aXxM
         JX384xQU4YocPPkSDtpq/uI9ptAzOJte0VYToo4hPcsj2idgOqkChMxK1KGuvkdZ0WJz
         ve11ohocjhHgs0THfB/L5TYPvfme6UskUhDif5Y52N783KedyOOQ7yfzCRbpohnnLa+L
         fROv2gt15V+vAf2ljZZy8AqD27ozObrxHD05cPmTYWdg27e2HuvPqQMAUhLwhHDeAciN
         JN76/YRcnyKntYUrRAgeQq8zJ6vynw6glWpjBAenqqa/iXXS26qq3k3+nzLLAHoSewE6
         P+OQ==
X-Forwarded-Encrypted: i=1; AL+hErGZjhga640bIG0dsmq8vvdGP9iyX6Ya4L0J2QTdGkj0DlDnUozgxgij4MmZ9j6rPaaXzBSd5yxmBIC/vg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+refs7E6G5trmBbm6FgmdMA9MN2TxYmxpKFtANGAZOCH3ewO3L
	aqeUjyDdquWj0va4Dat2h+zVGYIa8xIQT/M75nygGZCcC2J0gkz5Rm+TvHJaUXc71D5wNysko8q
	uRFCXzZ237g==
X-Received: from otpz24.prod.google.com ([2002:a05:6830:1298:b0:826:a87e:af1b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2e01:b0:862:b2c2:9abb
 with SMTP id 46e09a7af769-8643c2cf721mr557409a34.15.1796766690128; Tue, 08
 Dec 2026 13:51:30 -0800 (PST)
Date: Tue,  8 Dec 2026 13:50:40 -0800
In-Reply-To: <20261208215047.2349040-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208215047.2349040-10-irogers@google.com>
Subject: [PATCH v1 09/16] perf dwarf-regs: Add e_machine__same_arch()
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

