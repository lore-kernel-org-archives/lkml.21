Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462287;
	b=I5MrovLKxW0RIYjEy0ZWkP+T1IhEZI6Unjl8/N6L7AScggQU7OpX5RRppLA37xOVCZEQ
	 XuaKnYEXC/z1f4g/2TQXIefA2Ukos10/SPp99XKvrNhOvpUWiSe+ZYX+OUuPo0fG1q2ql
	 lljxJX456OlGhKrtCTqafLYoSdDMhByq2v3gucDxHVOXGCQTqB3WSV1uBGBvJ6k1F5oc+
	 6HhmKstpXyip8gzeKzRODFOBeOA2HC2IVG4y7F3jRcgYaJHvqJpBX4kuGy/iaFIHFF+/9
	 /K36BZhRVYj6MPUHEfn3jXR6hoka+DipQnGN5xWp4NR5RQ/kFbNUPKdoPnmcQzKAqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462287;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rXbl95YP7NaH2Xl0PEWUjmGHlixGhGsTW2Xyj90dGOE=;
	b=2AGxBLxCn/RND6JoIuJ+WV5K9Bhd+MTZpoNdDAxDJKMnLP2UhW/5951C3lYQiH23FMpi
	 JL/mjS7dG3P4EhGZySEgfUBZHIOLJitr17u0+kuTV7j81OUM0gCQmg+TUjL346t6KkBVu
	 RsFm8KJ1xwbf/DTgJ6TMjpeod9eXbddQjCPcF+qMphEYHVNWQiBYW3jbW/8Pj6tzZNV0m
	 iqNIS97IRgPgkeoVjLw1c0rr5FgBkgyXW9CyBtrxKqL94qiGz5S/OwvcespG5ZVQ0Y9+Q
	 P0/i6DAVYMKbU3FyEcx7ljtons2h2sydj9IwdR7uDCQpIwS0bMR0c8iN+RFFK7nLtlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OXjXKqC+;
	arc=none smtp.remote-ip=91.218.175.113
Received: from out-113.mta0.migadu.com (out-113.mta0.migadu.com [91.218.175.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00BE606A68E
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F00BE606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OXjXKqC+
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fyb6x7pfoUdT5q7tUAmQ2TfTfVFUBDzflGwy1J88Vog=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462285; v=1; x=1799067085;
 b=OXjXKqC+H+fiz8Tj/KUeyDUqhPoGddTD9MPgn+gx0ET1nW4YSBnnBQxXQqgi+L9koMgBWKLf
 kAsF8DSnl//wi9BgeLeDAN7OczUaRx9kt9MJUsAdCVHtseznCVKLI2l5ThDr3ffFxrtIgaZ5G4q
 HxzNaHE63XhPbpJcihW5LLL8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 81b948f6ca462e61;
	Mon, 28 Dec 2026 12:51:24 +0000
X-Mizu-Trace-ID: 81b948f6ca462e61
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
Subject: [PATCH v4 5/9] objtool/klp: Build arm64 test fixtures with ftrace
Date: Mon, 28 Dec 2026 04:50:39 -0800
Message-ID: <20261228125043.92863-6-dongtai.guo@linux.dev>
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

klp diff rejects a changed function without an ftrace call site.  The
test fixtures are built with ftrace only on x86, so on arm64 most tests
fail with errors such as:

  error: objtool: target: no ftrace call site, can't patch

Build the arm64 fixtures with -fpatchable-function-entry=2, matching a
kernel built without CALL_OPS.  Allow KLP_TEST_PFE=4,2 to select the
CALL_OPS layout.  Apply the setting to both $CC and $THIN_CC and report
it in the preflight output.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/Documentation/klp-test-design.txt | 1 +
 tools/objtool/tests/lib.sh                      | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/tools/objtool/Documentation/klp-test-design.txt b/tools/objtool/Documentation/klp-test-design.txt
index 2082c277197f..eefad8539136 100644
--- a/tools/objtool/Documentation/klp-test-design.txt
+++ b/tools/objtool/Documentation/klp-test-design.txt
@@ -51,6 +51,7 @@ Useful extras::
 
     tools/objtool/tests/run-tests.sh basic          # one test, by name
     tools/objtool/tests/run-tests.sh --keep basic   # and keep what it built
+    KLP_TEST_PFE=4,2 make -C tools/objtool tests    # arm64: CALL_OPS PFE layout
 
 
 Why unit tests are possible at all
diff --git a/tools/objtool/tests/lib.sh b/tools/objtool/tests/lib.sh
index d07eb07d1561..531a7b94920e 100644
--- a/tools/objtool/tests/lib.sh
+++ b/tools/objtool/tests/lib.sh
@@ -140,6 +140,7 @@ klp_preflight()
 #   compiler  $cc_version
 #   arch      $KLP_TEST_ARCH$([ "$arch" = "$host" ] || echo "  (host $host, cross)")
 #   mcount    ${KLP_TEST_MCOUNT:-n/a}
+#   pfe       $([ "$arch" = arm64 ] && echo "${KLP_TEST_PFE:-2}" || echo n/a)
 #   tmpdir    ${TMPDIR:-/tmp}  (each test builds in a fresh directory here)
 EOF
 }
@@ -172,6 +173,10 @@ if [ "$KLP_TEST_ARCH" = x86 ]; then
 	FTRACE_CFLAGS="-pg -mfentry"
 	[ "$KLP_TEST_MCOUNT" = cc ] &&
 		FTRACE_CFLAGS="$FTRACE_CFLAGS -mrecord-mcount -mnop-mcount"
+elif [ "$KLP_TEST_ARCH" = arm64 ]; then
+	# The layout without CALL_OPS by default.  KLP_TEST_PFE=4,2 picks the
+	# CALL_OPS one, for $CC and $THIN_CC alike.
+	FTRACE_CFLAGS="-fpatchable-function-entry=${KLP_TEST_PFE:-2}"
 fi
 FIXTURE_CFLAGS="$FIXTURE_CFLAGS $FTRACE_CFLAGS"
 
-- 
2.53.0

