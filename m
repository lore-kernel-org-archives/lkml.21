Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462301;
	b=AujHKwNbbQehoNloRt586xPOBt2fpwfEWbOsPKtEn522/wQcsM+8qRLmrQEFJYrX6dCe
	 rvaZ5eXcOQoaGpvoqyY35PDADz6VyMJRhzaOX6SbCzYRfSqvHRClwGNKDQKU4E4U3Sq2p
	 eeZuAfzgMq7UPkVRvVOZYtTodGJqyKByVld9GCwdWV9rNxvducIwRGrBJtqSACJMcPzRS
	 kQgTMfkFoCk+fjtVFtoibeRLjm+xF7Q+p9/+dRPoP7f78gR0DicVVv8yhx9I5P+Acv2Tc
	 Ni044kSOAKNS5KsHKu7/WT1X38uAOoxVFY2WzzEFgX26Qhdc18fJBHDG7aRrXzltCMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462301;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t79tR03IPKjyJEjFAt+KOFYmpGkdXVMNuTadqYSSp0w=;
	b=tMJIKQ4531M4TgmwjsO7Qc4KQXWFva4DlutzxSlms2VTfznvvK1i490nGS5iwJaH6Wsq
	 GKRlApwwzznclMOcCMOndCrqIz6FnF5YBAlqGyP9np0/EOzeAUQ/z8PeyFraPIbLzLv8Z
	 IFwj3U5+uPtpSv9ipFv9B2GZ7khXUA8Xqs9U2ByRJEkxeFfQSe0te59fB1zHJzanCPb24
	 /nEzLbslsYMHRlJD52MxzzyQqt6KzJfecLyFTvg27/0SAGdx6nG8pFQPTcBMyFROf8SjJ
	 yTOEBbAQadOn988FseiUKRSmQXJOhVs5bctAqTgUuicsr9feUEZOBxeQXaFkJMvzvLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KrphcL2u;
	arc=none smtp.remote-ip=91.218.175.125
Received: from out-125.mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9E7606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB9E7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KrphcL2u
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DwiOAF0VjnbClZFzovYW4JYcbQk1MMAQPewLlNqPW+I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462298; v=1; x=1799067098;
 b=KrphcL2uMNx58QGuU0PXWAXRacF1LYjh/lgqfAvr90vxwLRfSBzyz5eVwiwRthT0UCbfh8G3
 5wiAzrO8Tyf0BF9fRIT0uenStgCL0LVzFEuxhibnxxkKgOYzjVT1ur/HOowT6mEmjhPiLgybWG3
 /mSsofcs3YRVghY5mVLD0kjM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 49671ebe10d44d3e;
	Mon, 28 Dec 2026 12:51:38 +0000
X-Mizu-Trace-ID: 49671ebe10d44d3e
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
Subject: [PATCH v4 7/9] objtool/klp: Add test for a function made notrace on arm64
Date: Mon, 28 Dec 2026 04:50:41 -0800
Message-ID: <20261228125043.92863-8-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228125043.92863-1-dongtai.guo@linux.dev>
References: <20261228125043.92863-1-dongtai.guo@linux.dev>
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

Verified that skipping read_pfe_offset() on the original object makes the
test fail with "no ftrace call site, can't patch".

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

