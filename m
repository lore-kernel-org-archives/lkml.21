Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073561;
	b=CxLNE48NquxpdaktAg3ieC38wXlmnVuVVVf+hjyk/+79CYdYUW/J5wEs27KA7UedEbsQ
	 LmXjCBiFZ0+OGl0xAtPdM7MNEn0E6g1oQmETY0YxvZ/XJbEEWmK4M+9jMkhaSwSs5wViC
	 VD7nBX4oN3HqvSNUE8C6WslUHH6GxpkzWQUmd4voHKvXp8MBoRrbc8VHplJag52H/9Okt
	 6lLafxeVDBSTx79BTOLFxaCwm2+xakCzZQeJ1NazUZI3UiXNpQ8GSeJ1X+7cSiD2szigs
	 5J7qmlZhK6w6JBhxnNC44mBA1SXyO5n6LScqbIZOQ9yOnSzYZHrcWCzsJY+UOgh2G2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073561;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BLHOjkelOnZOElsVA1ytDVATJMQvuTF8tDbcfVDcTEg=;
	b=q+XhJOOOn/7rYkALm1BFbUTFNmH8JIaRTuLjngFJz/tIFKC0auBi6Nh8NnwBq3WHUNne
	 9Q/SmwmddAudE1z1Mm7B1Q3If6zIZhsDAm3ux46wzu7zBobX9C4gc1XlPyNinxDcUJm13
	 lmCyIGG2nujve9pmyCUvU9xFp49FUa66V2xoa50NCCZapmTmLS6YFeenNIkON3nxGYY6N
	 u9Ia3R14rP2StQytiPbst7OWhAc6M18vrVQLhTYIa6qElv2ayzVkicisTQBHRR1cc2Lxo
	 FgCzEh823ySRVAbFNw9gdGhjsaL0xEmhZKh2pGv/ONtS5wmxTQ24nm/54BXT1z6eNpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VSo15fEj;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20029606A6A9
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20029606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VSo15fEj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796073562; x=1827609562;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=BLHOjkelOnZOElsVA1ytDVATJMQvuTF8tDbcfVDcTEg=;
  b=VSo15fEj9kjejfY8V5CRyYjGCrQFkvwLHuWeLPXIt98YSpTVgS121DA2
   X0iGcaTXJ8DxZ1+yEZcejai+FSfPzlUncxK9+Ef1yF08X7hgvFXzjtMuY
   y5Jsz03zW1Gt+khwnPw1msiisr1vlO3f/5I//28Mgim27AUY4gnzhA5EN
   mEMmjMZxSk/iis7kVbe75i4gAl9UXb5Yq+20SSiKwe4XPJYV00z72PgQ/
   Umhl13J3F2QTxUvRRNQd2DPg1Vcz5GdZLYUlteBVfKa+QIgV59UcvxXEA
   +SiUm2IGCX9N8040LKWclEdyAV633ORIr3nqEPUWYg73wZ1/Cn3Xu6lC2
   w==;
X-CSE-ConnectionGUID: wzWxc3oAQVmlfo21H/1FUQ==
X-CSE-MsgGUID: oeyWubKPTJ6LVBwq1LZVvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4989786"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4989786"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:19:21 -0800
X-CSE-ConnectionGUID: cV5uUd6/TU2y7mXFfcO+rQ==
X-CSE-MsgGUID: fdm3g20HSoinRM3mDnNzGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13166791"
Received: from chang-linux-3.sc.intel.com (HELO chang-linux-3) ([172.25.66.174])
  by fmviesa005.fm.intel.com with ESMTP; 30 Nov 2026 13:19:20 -0800
From: "Chang S. Bae" <chang.seok.bae@intel.com>
To: linux-kernel@vger.kernel.org
Cc: x86@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	weiguixiong@bytedance.com,
	omermetekaya0@gmail.com,
	chang.seok.bae@intel.com,
	Shuah Khan <shuah@kernel.org>,
	kselftest@vger.kernel.org
Subject: [PATCH 6/6] selftests/x86/amx: Test fpstate memory cleanup on exec()
Date: Mon, 30 Nov 2026 20:51:42 +0000
Message-ID: <20261130205143.1258369-7-chang.seok.bae@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130205143.1258369-1-chang.seok.bae@intel.com>
References: <20261130205143.1258369-1-chang.seok.bae@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a test to ensure no memory leak on exec(). If the task's fpstate is
expanded to support AMX large state, but not properly freed up, then it
fails.

The shell script makes the test simple, and relying on a specific symbol
is inevitable for the testing.

Signed-off-by: Chang S. Bae <chang.seok.bae@intel.com>
Cc: Guixiong Wei <weiguixiong@bytedance.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: kselftest@vger.kernel.org
---
 tools/testing/selftests/x86/Makefile    |  1 +
 tools/testing/selftests/x86/amx.c       | 51 ++++++++++++++-
 tools/testing/selftests/x86/amx_exec.sh | 87 +++++++++++++++++++++++++
 3 files changed, 138 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/x86/amx_exec.sh

diff --git a/tools/testing/selftests/x86/Makefile b/tools/testing/selftests/x86/Makefile
index 7565d2cf6a3c9..43619ba2dec13 100644
--- a/tools/testing/selftests/x86/Makefile
+++ b/tools/testing/selftests/x86/Makefile
@@ -71,6 +71,7 @@ endif
 ifeq ($(CAN_BUILD_X86_64),1)
 all: all_64
 TEST_PROGS += $(BINARIES_64)
+TEST_PROGS += amx_exec.sh
 EXTRA_CFLAGS += -DCAN_BUILD_64
 $(foreach t,$(TARGETS_C_64BIT_ALL),$(eval $(call gen-target-rule-64,$(t))))
 endif
diff --git a/tools/testing/selftests/x86/amx.c b/tools/testing/selftests/x86/amx.c
index 40769c16de1bb..0e618825c23ab 100644
--- a/tools/testing/selftests/x86/amx.c
+++ b/tools/testing/selftests/x86/amx.c
@@ -5,6 +5,7 @@
 #include <errno.h>
 #include <setjmp.h>
 #include <stdio.h>
+#include <stdlib.h>
 #include <string.h>
 #include <stdbool.h>
 #include <unistd.h>
@@ -30,6 +31,10 @@
 #define XFEATURE_MASK_XTILEDATA	(1 << XFEATURE_XTILEDATA)
 #define XFEATURE_MASK_XTILE	(XFEATURE_MASK_XTILECFG | XFEATURE_MASK_XTILEDATA)
 
+#define EXEC_TEST_ARG		"--exec-test"
+#define EXEC_TEST_CHILD_ARG	"--exec-test-child"
+#define EXEC_TEST_XSAVESZ_ARG	"--exec-test-xsave-size"
+
 struct xstate_info xtiledata;
 
 /* The helpers for managing XSAVE buffer and tile states: */
@@ -478,11 +483,48 @@ static void test_fork(void)
 	_exit(0);
 }
 
-int main(void)
+static void test_exec(char **argv)
+{
+	int i, times = atoi(argv[2]);
+
+	for (i = 0; i < times; i++) {
+		pid_t child;
+		int status;
+
+		child = fork();
+		if (child < 0)
+			fatal_error("fork");
+		if (!child) {
+			char *args[] = {argv[0], EXEC_TEST_CHILD_ARG, NULL};
+
+			if (!load_rand_tiledata(stashed_xsave))
+				fatal_error("failed to load tiledata");
+
+			execv(args[0], args);
+			fatal_error("exec");
+		}
+
+		if (waitpid(child, &status, 0) != child)
+			fatal_error("waitpid");
+
+		if (!WIFEXITED(status) || WEXITSTATUS(status))
+			fatal_error("exec test child");
+	}
+}
+
+int main(int argc, char **argv)
 {
 	unsigned long features;
 	long rc;
 
+	if (argc == 2 && !strcmp(argv[1], EXEC_TEST_CHILD_ARG))
+		return 0;
+
+	if (argc == 2 && !strcmp(argv[1], EXEC_TEST_XSAVESZ_ARG)) {
+		printf("%u\n", get_xbuf_size());
+		return 0;
+	}
+
 	rc = syscall(SYS_arch_prctl, ARCH_GET_XCOMP_SUPP, &features);
 	if (rc || (features & XFEATURE_MASK_XTILE) != XFEATURE_MASK_XTILE) {
 		ksft_print_msg("no AMX support\n");
@@ -498,6 +540,12 @@ int main(void)
 	init_stashed_xsave();
 	sethandler(SIGILL, handle_noperm, 0);
 
+	if (argc == 3 && !strcmp(argv[1], EXEC_TEST_ARG)) {
+		req_xtiledata_perm();
+		test_exec(argv);
+		goto out;
+	}
+
 	test_dynamic_state();
 
 	/* Request permission for the following tests */
@@ -511,6 +559,7 @@ int main(void)
 	 */
 	test_xstate(XFEATURE_XTILEDATA);
 
+out:
 	clearhandler(SIGILL);
 	free_stashed_xsave();
 
diff --git a/tools/testing/selftests/x86/amx_exec.sh b/tools/testing/selftests/x86/amx_exec.sh
new file mode 100755
index 0000000000000..2168460d6c0b9
--- /dev/null
+++ b/tools/testing/selftests/x86/amx_exec.sh
@@ -0,0 +1,87 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+KSFT_PASS=0
+KSFT_FAIL=1
+KSFT_SKIP=4
+
+NUM_ITERATION=10
+AMX_TEST="./amx_64"
+
+if [[ ! -x "$AMX_TEST" ]]; then
+    echo "# SKIP: $AMX_TEST does not exist or is not executable."
+    exit $KSFT_SKIP
+fi
+
+# While the kernel may have the compacted size, but it has additional metadata
+XSAVE_SIZE=$("$AMX_TEST" --exec-test-xsave-size)
+
+if [ "$EUID" -ne 0 ]; then
+    echo "# SKIP: Please run as root (sudo) to access /proc/vmallocinfo."
+    exit $KSFT_SKIP
+fi
+
+TMP_BEFORE=$(mktemp) || exit $KSFT_FAIL
+TMP_AFTER=$(mktemp) || {
+    rm -f "$TMP_BEFORE"
+    exit $KSFT_FAIL
+}
+
+parse_vmalloc() {
+    # Typical format (e.g.): 0xffffc90000000000-0xffffc90000002000    8192 pcpu_alloc_alloc+0x3b/0x240 vmalloc
+    # Aggregate the size (column 2) grouped by the caller function (column 3)
+    awk '
+    {
+        # Remove offset details like +0x3b/0x240 to group by base function name
+        split($3, caller, "+")
+        # Keep track of caller type if present (e.g. vmalloc, ioremap)
+        type = $4 ? " (" $4 ")" : ""
+        key = caller[1] type
+        sum[key] += $2
+    }
+    END {
+        for (k in sum) {
+            print k "," sum[k]
+        }
+    }' /proc/vmallocinfo
+}
+
+echo -e "[RUN]\tCheck memory leak on exec()"
+parse_vmalloc > "$TMP_BEFORE"
+"$AMX_TEST" --exec-test "$NUM_ITERATION" || {
+    # Let $AMX_TEST figure out AMX capabilities
+    rc=$?
+    echo "# error on running $AMX_TEST (exit code: $rc)"
+    rm -f "$TMP_BEFORE" "$TMP_AFTER"
+    exit "$rc"
+}
+parse_vmalloc > "$TMP_AFTER"
+
+# Join both files on the caller name and compute the differences
+LEAKED=$(awk -v iterations=$NUM_ITERATION -v memory_increase=$XSAVE_SIZE -F, '
+NR == FNR {
+    before[$1] = $2
+    next
+}
+{
+    after[$1] = $2
+    diff = $2 - before[$1]
+    # Search for relevant symbols as many to relax inline sensitivities
+    if ($1 ~ /(fpstate_realloc|xfd_enable_feature)/ && diff > memory_increase * iterations) {
+        leftover=1
+    }
+    # Mark as processed
+    delete before[$1]
+} END {
+    print leftover+0
+}' "$TMP_BEFORE" "$TMP_AFTER")
+
+rm -f "$TMP_BEFORE" "$TMP_AFTER"
+
+if [ "$LEAKED" == "1" ]; then
+    echo -e "[FAIL]\tMemory leak"
+    exit $KSFT_FAIL
+else
+    echo -e "[OK]\tNo memory leak"
+    exit $KSFT_PASS
+fi
-- 
2.53.0

