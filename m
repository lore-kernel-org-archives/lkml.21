Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043383;
	b=IqWlnACxnQ9x10mqqwaeRcTxJM35uqqT6XfFfQWMY2Fzimb/iScj+7PzYRAPP3UrsEMa
	 ZTvk2sHgojNowy3JXj20u4bi9HFx3CKfeFJICRL0dRTQxZaAPFQXBfkTeBvHbZlqnPYU9
	 GlfBvn4htujZFDEFY5hz9Dt+h2lBnd3h3NNFJy/hoD0N0ZgDUGRfebiYl6m+T7q2jp/+O
	 XUUTqDVGdt+cvOSPmyjy+gMztnV5oWFivXrIm4rmKOddEvqWfRZqNtNatYfTmVS+CeAN+
	 uYavAYKCC01uN0PkB2zmoYZIcLvDF4YUtTmMXgUpiUjM052KlFJoKg6Mg1nCidkIVFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=;
	b=MruMY5gQtB0t3tG2bn2qpEcIHKqERgFT5ms+yXqEqwStDthGvEX/IGZZj4BQ6z59YPJr
	 v5rOvePYRQgPHE8Oo8pwBS9jNCpq4TNyRCN5kfiweoIcVVG5+lSkwF5oD8tKoTEPAsxum
	 0AcrQNPGwEf1pWUQc7ZXmC7PCBB3252s6qnKo6DKj5V+j7ILb0x7vwGJL28YGfyZG/ohX
	 VtUnaMtOVY/xQ4ctf7QZQJMEqq2mPvzSashzn7jeJiBXQ+tQfKV9w8xecTZ2syYgvHP+J
	 fMCDS75apzgy+X1i9T3rweXNquHilz43bLHK9hjlj6U1X5fI7SeeL51XbEO/ew3n9Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="R/XmzgCs";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F858606A699
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F858606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R/XmzgCs
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so81750435e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043381; x=1796648181; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=;
        b=R/XmzgCsc4wAyxX59hEj3LZNNluR5n2s5hJJFgTd3C7d4xfalVu8jnkpLFdq+JxsjB
         oofHzWc066DpmAKPU5ozDnIyal5OmqPlT0Va3TACnI5k4shhe1FJnRI+ogL0GjtaJqwV
         s6d7I8VshsKBm19xfMsTW2pTtJfywN6akLDAQ00FDNPvs/B7iE8E3dhCslGzEpoFiyQW
         OhrozgOzEHF/Z8J1YahaPf6zOewuOdNB9npsPzh4KLM2UBpiVkz40LZXl1W1lsG3wmQ4
         6mN8h1iRaWRLayNcNZ6qLiKg968ee5W94+w2OYKebyabbXf0ESy62hZ0s32KA39PSK4T
         DU8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043381; x=1796648181;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=;
        b=yUbNvGjsQLW9ODWihcFyW+jhN/LTDraroB2Z+GVp3CnBVE5uydLiz1tP873qTGg2IS
         59jj2VcrdfGqHePYlyRitFzSoVcBnu1UZ9vDNSdnQBrovqvitpU7cA6hBdgPW06jFi6C
         HfiNkh28LLoObp80axFrXK15P4qlz2HDmf6cObAtmDzGypePnrGpzRrvF2qJvb49GKoM
         7ZiPhHHia9lYk4paZIYeB9Hb7pJYXJ/vFNSUrXi5BF6DiNBCW5eVpH5pF1VCUMhQd37P
         pPCYyMEO+qJKReguTWHcj44KqOCCEVwt51XTGbHdsDvCfl+4k/oclEgvIp8ggvIdeK8I
         reQg==
X-Forwarded-Encrypted: i=1; AL+hErGYpfK+N5ytuTg8vbEbEKmOA1GX02wT6kVgg3haus6jd18wjlokYPuWJP3j+m7v9qGebOd4OpHLNXbKdMs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GRaAvWGG5HbGCe+3hBnvE25G7vQTH0hgFKTlqB51QukNqP5t5
	/ZkhY3lubL7q72kx3tUZDc0AI5eDTf1/WVOlOpDmM+yQtUxZtSK6j04v0/HjT2HUvmk=
X-Gm-Gg: AZFdTZeK8iL8ZET3/Gg4TLN7A78+35ZCd/nCipGepvU/+/Xm7+3H/+HSOXOnQenWSH0
	O25rpTGxHoNWKFIYiCYOzvgFlrxjBxEXgvdwtfg2ppxA3Ye242aMWWkN3bBzDdUjKGoI5sQ2Gzd
	4VnIpMUWRjdlJiCkb0vDv8rVqf8jaGXRtnG0689Rh8WW7yUDg6CMMZnlWoDqus8LHkKdISx8fAN
	aduAc196eGmP9Rk07qEryyGdSFloXCHfyE/NlX4N89eq/j73HGmmPSWwco9+tBQwFbPfmeu/qNC
	9Eife2YdzPyBWrKv2vLe/G6JPYSaCLZzPHHSnJFNhChIFA9mA5lrSgK/lpE8k/nUz96tb1epFtN
	Y0JvbZHJdbyr8WEdnb2nGLQg8tqhIR5Dq/q/BmuDV3Am4RnxDeFSaTHXX1QT7tO/nGvF0RfeH1i
	p7+o53tw36AYWCfj1isnBjuqO8cRjf8EyMj8IBoVDytifnptFwMpGKrrpLaZh2XSC7V0yt2w9tD
	zHEa0MFWSktG2IwRpGcFnBuP5i1+YKU3NsDT6OVG1VguVmqhC9eARxPWNca+ImcavF9rwQdeXCX
	9uM6XePQcovjHHAdbIwPhXebNiIo1FrI
X-Received: by 2002:a05:600c:1548:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bb88814405mr687408385e9.13.1796043381519;
        Mon, 30 Nov 2026 04:56:21 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:21 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:30 +0000
Subject: [PATCH v5 18/19] perf test: cs-etm: Test multiple per-thread
 threads
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-18-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

Launch something that has multiple child threads, attach to it and
make sure that all child threads are present in the samples

This will only work with 1:1 sinks/sources, and looking for TRBE is an
easy way to guarantee this. In theory this could also work for ETR
sinks, but we'd have to attempt to record and skip if that fails, which
would make the test silently skip if the record command started failing
on TRBE too.

Tested-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../perf/tests/shell/coresight/per-thread-multi.sh | 76 ++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools/perf/tests/shell/coresight/per-thread-multi.sh
new file mode 100755
index 000000000000..bace76cb6a51
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
@@ -0,0 +1,76 @@
+#!/bin/bash -e
+# CoreSight per-thread multiple threads (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if ! tmpdir=$(mktemp -d /tmp/perf-cs-per-thread-multi-test.XXXXXX); then
+	echo "mktemp failed"
+	exit 1
+fi
+
+cleanup_files()
+{
+	if [[ $parent ]]; then
+		kill -9 $parent
+		wait $parent || true
+	fi
+	if [[ $perf ]]; then
+		kill -9 $perf
+		wait $perf || true
+	fi
+	rm -rf "$tmpdir"
+	trap - EXIT TERM INT
+}
+
+trap cleanup_files EXIT
+trap 'cleanup_files; exit 1' TERM INT
+
+# Multiple --per-thread events are only supported with 1:1 sinks/sources
+if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
+	echo "No TRBE sinks, skipping"
+	exit 2
+fi
+
+# Launch 2 threads to run indefinitely
+nthreads=2
+perf test -w named_threads $nthreads 0 &
+parent=$!
+
+# While parent still exists, wait for the 2 children to spawn
+while kill -0 "$parent" 2>/dev/null; do
+  threads=(/proc/"$parent"/task/*)
+
+  if (( ${#threads[@]} >= $(($nthreads + 1)))); then
+    break
+  fi
+
+  sleep 0.1
+done
+
+echo "Recording..."
+perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -Se -m,128K --pid $parent > /dev/null 2>&1 &
+perf=$!
+
+sleep 1
+
+kill $parent
+wait $parent || true
+unset parent
+wait $perf
+unset perf
+
+echo "Decoding..."
+perf script -i "$tmpdir/data" > "$tmpdir/script" 2>/dev/null
+
+# Check all threads were traced and they have the correct thread name and symbol
+for i in $(seq 1 $nthreads); do
+	if ! grep -q "thread${i} .* named_threads_thread${i}" "$tmpdir/script"; then
+		echo "Error: thread${i} missing" >&2
+		exit 1
+	fi
+done
+
+exit 0

-- 
2.43.0

