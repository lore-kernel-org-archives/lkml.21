Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612372;
	b=b0sRSW3oqiO92FDzhFnO+qaBIAtnEkPVOZSh5dq+jJjZHZk8/zISJKM3c0asRP9tyXVv
	 KebIKJgHHnOL7ZUZE2TukUhPwQP7yP7SdcebxYzGflXB8hCyhXH/pBzQT0rycxsD1NmoW
	 TYDUVKYyLP7/Y2arPTiDVXM0j1AKe7kx7OiN3aojvaXZsU5lL6lJ+vwb0G77ATj+v53zQ
	 KvcMIy/1TWVlQW7Jy+LloPUvv9GU93c8/L2nVWMuPrmuQbCJkl3YJYM9AH2BSO9JPKqaq
	 mKPW5tP9brMvSJOvBQiGNzpw8JdVWi3gbytxo0NDgGx8Cxxcex/FNt0Z5AuJ+QXVKVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=smhJgAovuibQCFycytKczb39f0pSiOsHr560OIYR+Kw=;
	b=OQR20IrnoJFsPZjynRVYE8LL3yg7itWCIy9c9cOVqLgwyFRMhKY9kwAbhJtXMHo8jNm1
	 EKB9YaGI/olChSFfqG0AxFJ/2wioDCBh8LFI1hEjK9dSwpXfsKaaofn35bhdAZbh98l2v
	 99f3Tf/wRveEG7iGzlTfA62JfdVjY4WbUttAJDsdvYaYJM2NHJ5T7wy/Sd6aCTSnSeSN6
	 2Nocb6pQVNpkJlYYFCvCvWQP5eaL/gEWybk8OZvAHZAzc1d+0AiuoPOQuCK658eCIXLPk
	 YI/vfqpaQ29FJwugMlRMTwMQNERNUtrUQZkzeF+i/CBvuED/qRqp0mEt2ZT9cP9yuUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tn2eHltl;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56F5606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56F5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tn2eHltl
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso2756633c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612371; x=1797217171; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smhJgAovuibQCFycytKczb39f0pSiOsHr560OIYR+Kw=;
        b=Tn2eHltlQXqMLcEfkJq5QCmxWG5m4Etq6u/V+XzA9919B7D45lJEffwReUn0QxAIye
         xGrvjsdZJgOr34nh0RVif4E0qNMVmYlxFvpRvyic4PcBxahVOvKdHB/zGdlTbeiq+Cq/
         1m9JBug7TptQudzTWJybdufkLMgqskUY6ivki2DUom6QFwfZp77dg9efxsPUXU0mGjA7
         RgAdMh1fr8IDBPZmbCAAWU/DHtltQjxIrnFlHr6/fsU0MhBNQpo0cRZbnO7VfeqnqGHE
         AAxDgRDEO4L/q8DbFPKzttZlc1zgO+1qHnoH2/IpGMJXQ51sOoKFDxxv9AuPWuWXd2f2
         R7Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612371; x=1797217171;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=smhJgAovuibQCFycytKczb39f0pSiOsHr560OIYR+Kw=;
        b=BXsT0yuDfNvzfpvA1qpxR4Ok5s7cTjsnupmVRM2qrPuhOD9ppiJE+lddUuk1tO5ego
         JQ8F477L2WCal9S+kPZ7fIJXTHxJex3D+62xqa5z6KK9XA6LTCWQB+zakjXOh4oZQYXx
         8c2k4Zk1NB4SrtOQjy4VSU5IabR36AM48lh7ewMjqY3OeLNs617VMmBB2n9QBEqL8Vq1
         ePfNZRqK4pl91P64wpGP4IcchWu/VB+Rt+QxXQv7ioB32jLuD3wNJ9OGC5Ub0Y/Yq7Sh
         FWjglsmHbFtLC0OqnjslArGfTM8NmS+IUjcllyV6jYlxv9eTl046ppSv0QxQeUXnvrX0
         Pw9A==
X-Forwarded-Encrypted: i=1; AL+hErGUZQbF4ym8X0gicRiC/sSCg8u3MOStTq6G1vvc6DhRKa2yVsQ5x7Y8gxUHluX4/ieC5Y96AKvzSlfFEeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7VLFecTJk9+paZvgHgjyTEJUulzXi0w8v2fP23nkq42aLYcsc
	5QrYG93g8EOQRv+hh5wUGz0yKg73f2GjNg+DvwoDuJpqHixzyjLzHaoNgkTjvZtJwTlqQ7b7ZLE
	P+kOGlRUH9Q==
X-Received: from dlbur21-n1.prod.google.com ([2002:a05:7022:ea55:10b0:1b5:ce69:6bfd])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e49:10b0:19a:8e3e:530e
 with SMTP id a92af1059eb24-1b5d70ccb48mr8591369c88.8.1796612370801; Sun, 06
 Dec 2026 18:59:30 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:09 -0800
In-Reply-To: <20261207025812.925633-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207025812.925633-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025812.925633-14-irogers@google.com>
Subject: [PATCH v2 13/16] perf test: Auto-create temporary run directory in common/settings.sh
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

When perftool-testsuite scripts are executed directly by perf test (or
standalone from the command line) without a wrapper setting
PERFSUITE_RUN_DIR, common/settings.sh currently falls back to writing
logs and temporary files into the current working directory.

Create an isolated temporary directory with mktemp -d when
PERFSUITE_RUN_DIR is unset and remove it on exit or termination signals
unless PERFTEST_KEEP_LOGS=y is set. Preserve the existing behavior when
an external caller provides PERFSUITE_RUN_DIR.

Also chain _perftest_cleanup on EXIT in base_probe/test_adding_kernel.sh
after sourcing lib/probe_vfs_getname.sh, which installs its own EXIT trap
and would otherwise clobber _perftest_cleanup and leak the temporary
directory.

This keeps temporary directory management local to perftool-testsuite
shell scripts without adding perftool-specific environment variables or
directory lifecycle logic to the C test harness.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../shell/base_probe/test_adding_kernel.sh    |  1 +
 tools/perf/tests/shell/common/settings.sh     | 48 ++++++++++++-------
 2 files changed, 33 insertions(+), 16 deletions(-)

diff --git a/tools/perf/tests/shell/base_probe/test_adding_kernel.sh b/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
index eadac837f108..2b2ea6e83f7d 100755
--- a/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
+++ b/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
@@ -20,6 +20,7 @@ TEST_RESULT=0
 . "$DIR_PATH/../common/init.sh"
 
 . "$DIR_PATH/../lib/probe_vfs_getname.sh"
+trap 'cleanup_probe_vfs_getname; _perftest_cleanup' EXIT
 
 TEST_PROBE=${TEST_PROBE:-"inode_permission"}
 
diff --git a/tools/perf/tests/shell/common/settings.sh b/tools/perf/tests/shell/common/settings.sh
index 9567a5a65f95..ac88753142f0 100644
--- a/tools/perf/tests/shell/common/settings.sh
+++ b/tools/perf/tests/shell/common/settings.sh
@@ -72,23 +72,39 @@ TEST_NAME=`basename $DIR_PATH | sed 's/base/perf/'`; export TEST_NAME
 MY_ARCH=`arch`; export MY_ARCH
 
 # storing logs and temporary files variables
-if [ -n "$PERFSUITE_RUN_DIR" ]; then
-	# when $PERFSUITE_RUN_DIR is set to something, all the logs and temp files will be placed there
-	# --> the $PERFSUITE_RUN_DIR/perf_something/examples and $PERFSUITE_RUN_DIR/perf_something/logs
-	#     dirs will be used for that
-	PERFSUITE_RUN_DIR=`readlink -f $PERFSUITE_RUN_DIR`; export PERFSUITE_RUN_DIR
-	export CURRENT_TEST_DIR="$PERFSUITE_RUN_DIR/$TEST_NAME"
-	export MAKE_TARGET_DIR="$CURRENT_TEST_DIR/examples"
-	export LOGS_DIR="$CURRENT_TEST_DIR/logs"
-	export HEADER_TAR_DIR="$CURRENT_TEST_DIR/header_tar"
-	test -d "$CURRENT_TEST_DIR" || mkdir -p "$CURRENT_TEST_DIR"
-	test -d "$LOGS_DIR" || mkdir -p "$LOGS_DIR"
-else
-	# when $PERFSUITE_RUN_DIR is not set, logs will be placed here
-	export CURRENT_TEST_DIR="."
-	export LOGS_DIR="."
-	export HEADER_TAR_DIR="./header_tar"
+_PERFTEST_TMP_DIR=""
+_perftest_cleanup()
+{
+	if [ -n "$_PERFTEST_TMP_DIR" ] && [ "${PERFTEST_KEEP_LOGS:-}" != "y" ]; then
+		rm -rf "$_PERFTEST_TMP_DIR"
+	fi
+}
+if [ -z "$PERFSUITE_RUN_DIR" ]; then
+	_PERFTEST_TMP_DIR=$(mktemp -d "${TMPDIR:-/tmp}/perf_test_${TEST_NAME}.XXXXXX") || exit 2
+	PERFSUITE_RUN_DIR="$_PERFTEST_TMP_DIR"
+	_perftest_signal_cleanup()
+	{
+		local sig="$1"
+
+		trap - EXIT INT TERM
+		_perftest_cleanup
+		kill -s "$sig" "$$"
+	}
+	trap '_perftest_cleanup' EXIT
+	trap '_perftest_signal_cleanup INT' INT
+	trap '_perftest_signal_cleanup TERM' TERM
 fi
+# when $PERFSUITE_RUN_DIR is set to something, all the logs and temp files will be placed there
+# --> the $PERFSUITE_RUN_DIR/perf_something/examples and $PERFSUITE_RUN_DIR/perf_something/logs
+#     dirs will be used for that
+PERFSUITE_RUN_DIR=$(readlink -f "$PERFSUITE_RUN_DIR")
+export PERFSUITE_RUN_DIR
+export CURRENT_TEST_DIR="$PERFSUITE_RUN_DIR/$TEST_NAME"
+export MAKE_TARGET_DIR="$CURRENT_TEST_DIR/examples"
+export LOGS_DIR="$CURRENT_TEST_DIR/logs"
+export HEADER_TAR_DIR="$CURRENT_TEST_DIR/header_tar"
+test -d "$CURRENT_TEST_DIR" || mkdir -p "$CURRENT_TEST_DIR"
+test -d "$LOGS_DIR" || mkdir -p "$LOGS_DIR"
 
 
 #### test parametrization
-- 
2.56.1.915.g69d5ec7298-goog

