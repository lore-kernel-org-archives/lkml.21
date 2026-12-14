Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265946;
	b=Iamg0f14gc8pmKBp95a6Ky/pP77j4OD8h+5QBHeZo6R/kWTz/sX8Jw0W2ixPKaXLo8xA
	 QECdyvXzxvJV9vc3/3JrP375fS488JSdGJOSEoL+OBqRANOOq2qreCPFh/71SM7l5GhTN
	 s9kmxvP4ViUIt/am0F4gz1LErXuEIP/Hi4FotSJkzeCvOxqMrVtxfsXbu9bsF89Nev9Mm
	 aClsHzkduGP/swabojNYXV1gjGiZUc9aLQQhVtowLKVNO0UuXFzOe21X+l3jdPXZ84rhb
	 enXBGgG1GEsJQsMknNGqwE8QkgsMGB3LDaIsPC3pTcxq791NZyuWPSu7lfQ3QHbVYhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265946;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AT4AK019FOvMssTuv65FneRo6pPlE1jOcHo/XUL+Nzw=;
	b=nYaz3tSoA/o8V8tTk37QJhGm6I1qRnzQ7cgKUHLwoAjrBaxzTBcl30Gb6AfnQXzjXCSb
	 tQMOwD14Wq0r2hNdoEUvHCReBKUUBV/DuNmX0OLS7+EQjIdeCkAu1B725i6BQ192Jpvy+
	 5j68FRMSNnfp2vidhaJhutRrxr4yY7FKtK00vpM21CWGzF16SoZgQ6ZHDKtKjmxn5dfkD
	 D7yyjxKv55GC4U1FM8NP863uQHwWDlQFXt+8d6Vp6TzoyW1i/TDVRmqnuU0yimTdMmQLc
	 zs5TU62YMTk1hezWCbDWSLH2TiUrFAYh3FRNag7jhyDizOQxmrz2r1gD5ppAliTcm4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CcL2qfvg;
	arc=none smtp.remote-ip=95.215.58.107
Received: from mta1.migadu.com (out-107.mta1.migadu.com [95.215.58.107])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87FB606A686
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B87FB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CcL2qfvg
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HEjLq5TfP8jV6IAkycV0aatpIF9pqQW77OU8NTpwZdQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265943; v=1; x=1797870743;
 b=CcL2qfvgGYTpjGAwhdjudTPC0llvWq2sYIL1Up9CLI/NWlxEPRwzaEA4xvd+xcHHQli+1SLJ
 eU3JrjlPGOrS+g2JCiJvUbbb/WMYHsGKR5kbhdLzLF6wGkK6fDRxoUxuyI8j0kWRqDe6osDhYKw
 oXRHpFsb8VYs5/xX6WpVgRc8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2f0d7be19995902c;
	Mon, 14 Dec 2026 16:32:23 +0000
X-Mizu-Trace-ID: 2f0d7be19995902c
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>
Subject: [PATCH v9 15/15] selftests/ftrace: Walk up parent dirs to find test.d/functions
Date: Tue, 15 Dec 2026 00:30:11 +0800
Message-Id: <db45bdd79c28699cf57cd6955bc59c737e533a94.1797263673.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

When a subdirectory is passed (e.g. an RV monitor's test directory),
ftracetest fell back to its own functions file, losing the RV-specific
check_requires handling for ':monitor' and ':reactor' requirements.

Walk up from OPT_TEST_DIR until a directory containing test.d/functions
is found, stopping after five levels so a stray argument cannot reach an
unrelated functions file further up the tree.  When no such directory is
found the previous default is kept.

TOP_DIR also feeds LOG_TOP_DIR, so logs now follow the directory the
tests were found in: an RV run writes to verification/logs rather than
ftrace/logs.

Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 tools/testing/selftests/ftrace/ftracetest | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/ftrace/ftracetest b/tools/testing/selftests/ftrace/ftracetest
index 95804610e079..fba1ea7a3af1 100755
--- a/tools/testing/selftests/ftrace/ftracetest
+++ b/tools/testing/selftests/ftrace/ftracetest
@@ -162,9 +162,22 @@ parse_opts() { # opts
   if [ -n "$OPT_TEST_CASES" ]; then
     TEST_CASES=$OPT_TEST_CASES
   fi
-  if [ -n "$OPT_TEST_DIR" -a -f "$OPT_TEST_DIR"/test.d/functions ]; then
-    TOP_DIR=$OPT_TEST_DIR
-    TEST_DIR=$TOP_DIR/test.d
+  if [ -n "$OPT_TEST_DIR" ]; then
+    # A subdirectory of test.d can be given; walk up to the directory
+    # holding test.d/functions.  The bound keeps a stray directory from
+    # reaching an unrelated functions file further up the tree.
+    local dir=$OPT_TEST_DIR
+    local depth=0
+    while [ "$depth" -lt 5 ]; do
+      if [ -f "$dir/test.d/functions" ]; then
+        TOP_DIR=$dir
+        TEST_DIR=$TOP_DIR/test.d
+        break
+      fi
+      case "$dir" in /|//|.) break;; esac
+      dir=$(dirname "$dir")
+      depth=$((depth + 1))
+    done
   fi
 }
 
-- 
2.25.1

