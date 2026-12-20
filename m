Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782284;
	b=KUywEGV1h00gscDG+wG39ha2d9YGrkzoAh4nshRR3YSo1N6w/yIEDbUCqSaYXv62vQ0j
	 9yLb7aGhJ1zSDHOLU3KNJpIlSlV6v7C4xJCDIy7npKImCOtBSKmc8hE6j/km6NpKiktBL
	 YrHzYwq0R3tyV4vgY5vabvs7J3Q/LeY1VZI/w9Lr22i2VzPCplnJoFi9aaSSSubwRfN2G
	 7JGjHOV9VJeWE5t+UXLd72PxEhgZ5VYGtVNDe6t5l7DP2IR2HZKSt+zBJAizkZmYo+lt5
	 84ncupvJn6ocQaRGN8Oj+BWMnNrbmzmShSkRNaKCOZXka77pTOkuFUOntxyb01doJ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782284;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K9yMx69zmowzatIXHRlFwvc6B22Ogqj7CYn+N3tYQCA=;
	b=b6fT4aLBgrbebrb+n4Al4W1HpXGFYmDbJ1nZcmUE/Xk5pVR92T5k4Ohr1FCUCpu2Q50+
	 RQLgQbbuzM2D/hV63JDUxtc7SCLH/GQErgTvtsv2Rc/hDRyU35X5JmLp65OTzR/9uky9R
	 QFwp9tFDKGPEtt8idOzRXYCoj4ABr0BvFPbc/dMz/JO2ect5ERwFWiYO0aEOOuXVcowJs
	 S3qVwJ+4hhcGFN+UXihEqpcwbOrpfnZQn64RkcXYA2612uJf1UwI3Z4F52FQgVeDc7aHb
	 c0RpNcd1BOrQ5huJW2JsPbL87+Patb6J5KbGlrc9P8wkHtimvMZ0UKBaUCH8yI4ORRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g8g+2YUE;
	arc=none smtp.remote-ip=91.218.175.117
Received: from mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF64E606A334
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF64E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g8g+2YUE
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NnEM733aFxlEmTSphC1eGrfaeqNjwuqY4h6rOLJCsGQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797782282; v=1; x=1798387082;
 b=g8g+2YUERxCmamMMwXq0wO6LQixSZQi6DwgdUVQeRP2fG2iYhCGK0W4DVhk5u2SDWTP/aBV3
 plfOSH7jhoYtUlcfaY7zSsIJ887RCXY90QFA28peR3OPhqtNeUKa0yqgMF/vXqNjb72P+mesyfd
 ksrU2d9OmnnpQ74c9yLJ7004=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d0da50e05d5b0616;
	Sun, 20 Dec 2026 15:58:01 +0000
X-Mizu-Trace-ID: d0da50e05d5b0616
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: jpoimboe@kernel.org,
	puranjay@kernel.org
Cc: peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	mbenes@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/5] objtool/klp: Add test for a function made notrace on arm64
Date: Sun, 20 Dec 2026 07:57:39 -0800
Message-ID: <20261220155739.400833-6-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220155739.400833-1-dongtai.guo@linux.dev>
References: <20261220155739.400833-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

With CALL_OPS, the PFE entry is 8 bytes before the function.  Making the
only function in an object notrace leaves the patched object without any
PFE entries, so the offset has to come from the original object.

Check that klp diff still finds the original function's call site and
accepts the change.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 .../tests/arm64/fixtures/pfe_notrace.c        | 17 +++++++++++
 tools/objtool/tests/arm64/test-pfe-notrace.sh | 29 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_notrace.c
 create mode 100755 tools/objtool/tests/arm64/test-pfe-notrace.sh

diff --git a/tools/objtool/tests/arm64/fixtures/pfe_notrace.c b/tools/objtool/tests/arm64/fixtures/pfe_notrace.c
new file mode 100644
index 000000000000..318cf9ac58b2
--- /dev/null
+++ b/tools/objtool/tests/arm64/fixtures/pfe_notrace.c
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: GPL-2.0
+
+static const char __modinfo[]
+	__attribute__((section(".modinfo"), used, aligned(1))) = "\0name=vmlinux";
+
+/* Match notrace with CC_USING_PATCHABLE_FUNCTION_ENTRY. */
+#ifdef PATCHED
+__attribute__((patchable_function_entry(0, 0)))
+#endif
+int target(int x)
+{
+#ifdef PATCHED
+	return x + 2;
+#else
+	return x + 1;
+#endif
+}
diff --git a/tools/objtool/tests/arm64/test-pfe-notrace.sh b/tools/objtool/tests/arm64/test-pfe-notrace.sh
new file mode 100755
index 000000000000..156a898bb2cb
--- /dev/null
+++ b/tools/objtool/tests/arm64/test-pfe-notrace.sh
@@ -0,0 +1,29 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# CONFIG_DYNAMIC_FTRACE_WITH_CALL_OPS puts the original PFE entry eight
+# bytes before target.  Making the only function notrace leaves no PFE
+# entry in patched.o from which to infer that offset.  The original
+# function still has a call site for livepatch to redirect.
+
+. "$(dirname "$0")/../lib.sh"
+
+setup
+build_pair pfe_notrace.c -fpatchable-function-entry=4,2
+
+assert_input_symbol target
+in_symbols "$orig_obj" |
+	awk '$4 == "FUNC" && $8 == "target" && $2 ~ /^0*8$/' | grep -q . ||
+	fail "original target does not start at offset 8"
+in_relocs "$orig_obj" | awk '/\.rela__patchable_function_entries/,/^$/ {
+	if ($3 == "R_AARCH64_ABS64" && $5 == ".text.target" && $7 == "0") print
+}' | grep -q . || fail "missing PFE entry at .text.target + 0"
+has_input_section "$patched_obj" __patchable_function_entries &&
+	fail "patched object still has a PFE section"
+
+assert_checksum_differs target
+run_diff
+assert_patched target
+assert_no_section __patchable_function_entries
+
+pass "original CALL_OPS function can be replaced by a notrace function"
-- 
2.53.0

