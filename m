Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680302;
	b=CMQ5q2uiGHZcl1yhBGFruulyeVVSWnLdydx+huvmYMhIctxDvX+GxNCQbwIKDjLBptIi
	 B83sRnR6ILoKuz2ajvpN6+bO2MdDHK5hqFadlFlE/cWbqOhbY3EEPm1L1rG18dHaTNZYG
	 QFgMXdfzG8tGLbq73cT9ZqUezslu2bEtVeKwZaQ+6YHWrJCy8fEuPK//3URkDMCYyrdM2
	 /19LHmn+gaKqU+k2Rwsdw9V//zVeQw5Y6EGf7HpgkN/eTHXrLaiOba4dwMEhqus8ETM+x
	 b0y/bNEHjrH9TBVy+SWtDL+TCDKgE0SX7vpAX+XZHne3liWKkmGxUUKFCA8Aqd2CSgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=z0GKZZjI//cPqf7cb6xcr0Jah5XJ7VvOSsABgRvSJYk=;
	b=kBPcgUg2iapuIs4E82RgcpSy9FUq/Xiy0edvOQ0slNkD1Jsg/GptqVVB9n5EtSx347lf
	 dVxcEikeqa4Nn3/k9u7GZqV7Oo2l5WR2ElFernIwNJhMvt7EBtOOUXCKZQABi2nM/P/e6
	 6hk6Ykb3SZTU5I67awU7o/QHFmuvhWIQWJbyariJ16L7bufT/l1c0aPf+I0zC4vj3E/j5
	 6rXF6FWOqBr7Xk/noNVpiaL5GK/hLHO0KwTCR8iPdTmPhTdHfNbnP6l0pJC47vfI+lcOw
	 mjbsXNBkv2nLrki3Qk0vOltoalGidXTJQe/uV3yQzPlCkVVWDY7UBvZmYNFxjHamo7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TjqdrisC;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B376606A33B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B376606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TjqdrisC
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86320da67fdso5500730a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796680301; x=1797285101; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0GKZZjI//cPqf7cb6xcr0Jah5XJ7VvOSsABgRvSJYk=;
        b=TjqdrisCgXj1BPPUmFdd2vilWWo8UKqrcHmwig7mrk/EdoWHJSt3CZo4dX6D1Ocf6A
         zLTbyOExL9w5ApZKtXlxgR8jEYPt87NhzWgepYtPsoTGvTDWWgubY+GyxQBHuPebvp0e
         05W5LlI/yup3OXXjWu05OOSC8wrWRjD1YK6ZW0+TCKDkp7kIQ+fcJ04c2XrA9JSH7ZCX
         ncLuYZtLHqtR1wzVzFX4dxbltc0V0SrsO4a/sQMnrKgBuV5CaLa38YwegBqtxe76bmDE
         JRrZNLRovkv7mcgecAjR/Vvhp0ojPs+aXUAgvOaG4f8C9RzDTVVoPeRydXQrc/d8axPU
         fs+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680301; x=1797285101;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0GKZZjI//cPqf7cb6xcr0Jah5XJ7VvOSsABgRvSJYk=;
        b=RkIVLS+0uKApRZhJTEsrnzNwwEF9ajwgQrlFQpiqvvXYNROr7naqG8jOHX8yUyEgQ6
         P+Nk6A73JoO82fiTPuURFjGSx9fDE4IMtFHGDw9gvV9jssSUCR+zvC9QXMwlRXryVjtB
         l5IXtt4E2mndv/8Z2aN7r/rv/F7SJE3cS/Y9n/wtcQdsgigWtAFkaJQp3niRMQKtFtee
         rNGyNgAXX9EniltU4abuU0oWdrmxFDcFnIOe8bn0kmXy4jFoz1yhsq1LeRGSTnIbaN0s
         ZspM3bYCWvQr2mWW+yeQOv+fqC1KdgWO3ZWZv5mxCurI4jc+cEp2WJ9FetR3S7IvL8tQ
         +L5A==
X-Forwarded-Encrypted: i=1; AL+hErEYVgpSr4YV/SZURtj3Jjb/2imqFj/KU6UuuikLXZ1gLGIl+xCq8sEOLq05Hgh/DgfYh5sKTTQZfe45Yxo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9O/aS0xzNFpcXSV95+U09QKs2szdlsxml6brkgxmvXAaeTWtP
	7yfoCUhJB8QM3I8M46FNSZ/mDY4IrATcQz6TM6ySx3c0EDMvZi5RyaZ1XPwhEMa8pH7PwgbX+b5
	4KhZh/lti/Q==
X-Received: from otev13.prod.google.com ([2002:a05:6830:18cd:b0:863:b95e:afbd])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:4107:b0:862:cc8d:abc5
 with SMTP id 46e09a7af769-863f89a467cmr12955855a34.12.1796680301148; Mon, 07
 Dec 2026 13:51:41 -0800 (PST)
Date: Mon,  7 Dec 2026 13:51:32 -0800
In-Reply-To: <20261207215132.1626163-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207215132.1626163-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207215132.1626163-3-irogers@google.com>
Subject: [PATCH 2/2] perf test: Define host metadata variables in common/settings.sh
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

base_report/test_header.sh (previously part of base_report/test_basic.sh)
validates perf report --header-only output using MY_HOSTNAME,
MY_KERNEL_VERSION, MY_CPUS_ONLINE, and MY_CPUS_AVAILABLE, but none of
those four variables were defined or exported in common/settings.sh.
Unless exported externally, bash expanded them to empty strings and the
unanchored regexes passed on the field labels alone, even making BASIC
runmode's $RE_NUMBER fallback stricter than STANDARD mode.

Define and export MY_HOSTNAME (uname -n), MY_KERNEL_VERSION (uname -r),
MY_CPUS_ONLINE (getconf _NPROCESSORS_ONLN, matching
sysconf(_SC_NPROCESSORS_ONLN) in header.c), and MY_CPUS_AVAILABLE
(highest CPU number in /sys/devices/system/cpu/present + 1, matching
cpu__max_present_cpu() in header.c, with getconf _NPROCESSORS_CONF /
nproc --all fallback) in common/settings.sh, while respecting external
overrides.

Also escape regex metacharacters and anchor the header field patterns to
end-of-line in base_report/test_header.sh so dots/pluses in hostnames or
kernel releases match literally and prefix matches (e.g. "2" matching
"28") or empty values cannot falsely pass.

Fixes: 61f87151839b ("perf testsuite report: Add test for perf-report basic functionality")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../tests/shell/base_report/test_header.sh    | 19 ++++++++++++-------
 tools/perf/tests/shell/common/settings.sh     | 17 +++++++++++++++++
 2 files changed, 29 insertions(+), 7 deletions(-)

diff --git a/tools/perf/tests/shell/base_report/test_header.sh b/tools/perf/tests/shell/base_report/test_header.sh
index 08a155bb695e..6dbb9da77deb 100755
--- a/tools/perf/tests/shell/base_report/test_header.sh
+++ b/tools/perf/tests/shell/base_report/test_header.sh
@@ -31,16 +31,21 @@ $CMD_PERF report -i "$CURRENT_TEST_DIR/perf.data" --stdio --header-only \
 	> "$LOGS_DIR/basic_header.log"
 PERF_EXIT_CODE=$?
 
+escape_re()
+{
+	printf '%s' "$1" | sed 's/[][\.^$*+?(){}|/]/\\&/g'
+}
+
 REGEX_LINE_TIMESTAMP="#\s+captured on\s*:\s*$RE_DATE_TIME"
-REGEX_LINE_HOSTNAME="#\s+hostname\s*:\s*$MY_HOSTNAME"
-REGEX_LINE_KERNEL="#\s+os release\s*:\s*${MY_KERNEL_VERSION//+/\\+}"
-REGEX_LINE_PERF="#\s+perf version\s*:\s*"
-REGEX_LINE_ARCH="#\s+arch\s*:\s*$MY_ARCH"
-REGEX_LINE_CPUS_ONLINE="#\s+nrcpus online\s*:\s*$MY_CPUS_ONLINE"
-REGEX_LINE_CPUS_AVAIL="#\s+nrcpus avail\s*:\s*$MY_CPUS_AVAILABLE"
+REGEX_LINE_HOSTNAME="#\s+hostname\s*:\s*$(escape_re "$MY_HOSTNAME")\$"
+REGEX_LINE_KERNEL="#\s+os release\s*:\s*$(escape_re "$MY_KERNEL_VERSION")\$"
+REGEX_LINE_PERF="#\s+perf version\s*:\s*\S+"
+REGEX_LINE_ARCH="#\s+arch\s*:\s*$(escape_re "$MY_ARCH")\$"
+REGEX_LINE_CPUS_ONLINE="#\s+nrcpus online\s*:\s*$(escape_re "$MY_CPUS_ONLINE")\$"
+REGEX_LINE_CPUS_AVAIL="#\s+nrcpus avail\s*:\s*$(escape_re "$MY_CPUS_AVAILABLE")\$"
 # disable precise check for "nrcpus avail" in BASIC runmode
 if [ "$PERFTOOL_TESTSUITE_RUNMODE" -lt "$RUNMODE_STANDARD" ]; then
-	REGEX_LINE_CPUS_AVAIL="#\s+nrcpus avail\s*:\s*$RE_NUMBER"
+	REGEX_LINE_CPUS_AVAIL="#\s+nrcpus avail\s*:\s*$RE_NUMBER\$"
 fi
 "$DIR_PATH/../common/check_all_patterns_found.pl" \
 	"$REGEX_LINE_TIMESTAMP" "$REGEX_LINE_HOSTNAME" "$REGEX_LINE_KERNEL" \
diff --git a/tools/perf/tests/shell/common/settings.sh b/tools/perf/tests/shell/common/settings.sh
index d47c251b8435..61baaed75615 100644
--- a/tools/perf/tests/shell/common/settings.sh
+++ b/tools/perf/tests/shell/common/settings.sh
@@ -70,6 +70,23 @@ DIR_PATH=`dirname "$(readlink -e "$0")"`
 
 TEST_NAME=`basename $DIR_PATH | sed 's/base/perf/'`; export TEST_NAME
 MY_ARCH=`arch`; export MY_ARCH
+MY_HOSTNAME=${MY_HOSTNAME:-$(uname -n)}
+export MY_HOSTNAME
+MY_KERNEL_VERSION=${MY_KERNEL_VERSION:-$(uname -r)}
+export MY_KERNEL_VERSION
+MY_CPUS_ONLINE=${MY_CPUS_ONLINE:-$(getconf _NPROCESSORS_ONLN 2>/dev/null || nproc)}
+export MY_CPUS_ONLINE
+if [ -z "${MY_CPUS_AVAILABLE:-}" ]; then
+	if [ -r /sys/devices/system/cpu/present ]; then
+		MY_CPUS_AVAILABLE=$(awk -F'[-,]' \
+			'NF { v = $NF + 1 } END { if (v) print v }' \
+			/sys/devices/system/cpu/present)
+	fi
+	if [ -z "${MY_CPUS_AVAILABLE:-}" ]; then
+		MY_CPUS_AVAILABLE=$(getconf _NPROCESSORS_CONF 2>/dev/null || nproc --all)
+	fi
+fi
+export MY_CPUS_AVAILABLE
 
 # storing logs and temporary files variables
 _PERFTEST_TMP_DIR=""
-- 
2.56.1.987.g2ec0ab4260-goog

