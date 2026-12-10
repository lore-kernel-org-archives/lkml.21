Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919997;
	b=xBKJOqLX6x4iBFXPSYKeSH0KjxPSLXYi7XVOPFmEAI18Atg9jIccMAOlDW0cs8WpkH2+
	 /WYWaFyyv8wO4X1kTBcM5xkMTkdMF9s/dkwxZe0JHZhCsxOkkGEgaWIa6OAs6ZtgF6PPN
	 4mCnMJZUz4Od2+odRoXIvTIeGSgqErf8+RMWdDTZ7HjudnleiIdlWCPZ4eRVNSZzMC6V/
	 6qqfUfzQHMWZeopFr+0QJcZxx8Sopj+yuw/sMy9ku5DefJ5YMj469oPSHjgNBNQoyBspY
	 iuNNdpRKDINdM9vJOwDW4XrJhAjO7DiaXAow1g+ygydWEfbjJbpTxIIJaAl3dVYQSDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zsd+fkHimyXOaHNt1tvHmLzM0oxFWioZr6/bl7EiNi4=;
	b=vPNnp7q5QdJ+9BKY0SuYjki8qp2HydzWDRZh3ZM7FvZL41tKMxyLnGcgSRFhh+rEZshd
	 zSUA4mUI7+Dxyte64n/e/oWmsVFlVpKrmLNlF4QWPSfpLOLlxTXNa8Bp1qnTzDCWlEekG
	 ssv03cJD+cV+PZ27R+U6Ho/xrl8oEIOGThvTgfPwUwSrqgnFc/bVwWUklJU++gKrBwccU
	 rNXsgp01caCKpUYGKaOoF85YWF/CEgesD48kw7F+GMrybwnasq+5YUSu3oYYtKctsjsyQ
	 222QMpbbLGbaayRqa7BleIrfZbo/0JB13tHBS8I+BfOusmHqsqrfT6bp9XKoAzIJAxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ok23stcv;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0433606A69A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0433606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ok23stcv
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso134275e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919995; x=1797524795; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zsd+fkHimyXOaHNt1tvHmLzM0oxFWioZr6/bl7EiNi4=;
        b=ok23stcvQzg5psRWDF5gSac3xSlFoxcDK6ovDeRYihThoQ3Zfe+lgPgoWTaFk1alxa
         SCci0wpt9nXjkWuXLsn3jtGp5kmT4hQD5U7LtOmQN8QLg0+tr2ZVzg8AGP+fOFOoxGbR
         7CTwoHMsVkfik6DaTHVbb1TCdKTU3vtJhXXwVTkvxVi5qth1eaxN7xC5+6BZnfv0+0OL
         Cym4i7C+EchA7SR6I8CczCaTHvESiEqd4suLNhDbOE16Kq1J1f9LAy7RMe15xw2j6Yvh
         z1Ito5WVRplrblZNsE9Gyl+vZr+2+E+Vj6SmPgDX5DdlGnJcsCZ/V2RHZDJYMtphGlO0
         ++Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919995; x=1797524795;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsd+fkHimyXOaHNt1tvHmLzM0oxFWioZr6/bl7EiNi4=;
        b=q+cMoNB9hQpx5iC0sruYvp9z9Ts9F7fczMxFEjVqGwdk/pASklZOADB+ynYkebTuRL
         SyCwqFxEZwtXSJSMlHkrZ/RBOvbsVTkwzk+K/OLuSHo3ypYSllZMUxIffk4nTnPMJf+8
         usAiMf6nBKkJGkFGOS7QmBGrk7yV2QVEdXUw733984rLpFroCwzdUu8DIDJROp+9qh29
         DyugMxgw9xLFs+Ivkla/i2uvlzknjRaSIOv8vuDcM+T1IlvVBib9UQjUlZqGzrA3sKaw
         Hpg7CFjjHKxHX8iW+udg+0wbslRl8kdK773Q4HDrBeHsTqjK3FKySR2KR8FJEgtlfx23
         9odA==
X-Forwarded-Encrypted: i=1; AL+hErEiUS22/RgWkqtIyNhXWrztKaJe74q5IKExDrx+tuD0E3aF9nJn0rlhi6cwzXpjRgmuNeerz/jgSL686XI=@vger.kernel.org
X-Gm-Message-State: APuU4Z//hx5q0XEEYk/Xg/ZWn7xtFNZPYktbejblyJCSvceXBrmypmE6
	5al0wQSOTzsiol9GFsXLWSi2nOWs/zuTuNEUvvb+nWQWC3oZUmqc/dHrfmMt5zQsuD8=
X-Gm-Gg: AZFdTZceoCeO6GiXIzqiviCdaxnHjepFEL9DuO4A6Q3Ljh+PgW7g/3WzjuyQmXxliiJ
	ILagUZoFmdVPp9AHHE+B03WewGO90euoQppD+AhaBGk7putBZauKFpgxmCSKy5gG0iis+oyuWlu
	aHR9D0TVrUlUKv9ciixX6J8oOypZRq3nPsRSXKWU3sPWbYsMBJLo0gFPugcF5R5fyUgWk8BiFxV
	3reaL+/yMmotHtbTjtqi9xW5ravuz8aQwsHlclKbHY4u/Z9jP6okpWR1mrTWIdk/tz2FfFLtG4i
	uoauDvXt5Un9uzi7+4HjyDaB5888Pekt67lNx7ek/XxMOETgxOxQlXV+YbFMZZvEpVpKAcekaIr
	Tptsa9bu6d8v69piCcraNUl1fSj0/XIVY7604D8DPKGezxxori6nBKgO1VpovadXZAZqCSKLHrZ
	+p7bP7gA9RtZxkpWCUN7Ko7IX48jMfhPNEPj3qM/jR3kHc6HbIeDbANFoLJV0R4EXGmsDQXxZj1
	T8kdTXuetW+XSNLJ0c1XA/e3R8OLzs6cF5PtpAmwOBuljPdqDODiKsFCHXNVixaFu2qcS6fMu+X
	1piT55O2P4yNselcTKRJq2rgXA02mZSY
X-Received: by 2002:a05:600c:4e8a:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bc0ed48385mr122393615e9.24.1796919995146;
        Thu, 10 Dec 2026 08:26:35 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:34 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:54 +0000
Subject: [PATCH v2 34/35] perf test cs-etm: Add an HHVM JIT call stack test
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
Message-Id: <20261210-james-coresight-jit-v2-34-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Record a Hack workload with HHVM's jitdump enabled and compare the
decode matches the expected order of execution.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/hhvm-jit.sh | 99 ++++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/hhvm-jit.sh b/tools/perf/tests/shell/coresight/hhvm-jit.sh
new file mode 100755
index 000000000000..a16453c8c618
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/hhvm-jit.sh
@@ -0,0 +1,99 @@
+#!/bin/bash
+# CoreSight HHVM JIT call stacks
+# SPDX-License-Identifier: GPL-2.0
+
+set -e
+set -o pipefail
+
+perf list pmu | grep cs_etm > /dev/null || exit 2
+# Require TRBE so that the trace always has virtual timestamps.
+if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
+	echo "No TRBE sinks, skipping"
+	exit 2
+fi
+command -v hhvm > /dev/null || { echo "SKIP: missing hhvm"; exit 2; }
+
+tmpdir=$(mktemp -d /tmp/__perf_test.coresight_hhvm_jit.XXXXX)
+cleanup() {
+	ret=$?
+	# KeepPerfPidMap also leaves /tmp/perf-<pid>.map behind
+	for dump in "$tmpdir"/jit-*.dump; do
+		[ -e "$dump" ] || continue
+		pid=${dump##*/jit-}
+		rm -f "/tmp/perf-${pid%.dump}.map"
+	done
+	[ "$ret" -eq 0 ] && rm -rf "$tmpdir" || echo "HHVM JIT test files retained in $tmpdir"
+}
+trap cleanup EXIT
+trap 'exit 1' TERM INT
+
+# Use the control pipe to only trace the two call stacks rather than all of HHVM's startup.
+# Run stacks() twice to test hot and cold versions.
+cat > "$tmpdir/hello.hack" << 'EOF'
+function command(resource $ctl, resource $ack, string $cmd): void {
+  \fwrite($ctl, $cmd."\n");
+  \fflush($ctl);
+  // perf writes sizeof("ack\n"), including the trailing NUL.
+  invariant(\fread($ack, 5) === "ack\n\0", "Missing perf control ack");
+}
+
+<<__NEVER_INLINE>>
+function leaf(string $s): void {
+  echo $s;
+}
+
+<<__NEVER_INLINE>>
+function a2(string $s): void {
+  leaf($s);
+}
+
+<<__NEVER_INLINE>>
+function a1(string $s): void {
+  a2($s);
+}
+
+<<__NEVER_INLINE>>
+function b1(string $s): void {
+  leaf($s);
+}
+
+<<__NEVER_INLINE>>
+function stacks(string $hello, string $world): void {
+  a1($hello);
+  b1($world);
+}
+
+<<__EntryPoint>>
+function main(): void {
+  $ctl = \fopen(\getenv("PERF_CTL_FIFO") as string, "w");
+  $ack = \fopen(\getenv("PERF_ACK_FIFO") as string, "r");
+  command($ctl, $ack, "enable");
+  stacks("Hello, ", "world\n");
+  stacks("Hello, ", "world\n");
+  command($ctl, $ack, "disable");
+}
+EOF
+mkfifo "$tmpdir/ctl" "$tmpdir/ack"
+export PERF_CTL_FIFO="$tmpdir/ctl" PERF_ACK_FIFO="$tmpdir/ack"
+export JITDUMP_USE_ARCH_TIMESTAMP=1
+
+# HHVM deletes the jitdump on exit unless KeepPerfPidMap is set.
+perf record \
+	-o "$tmpdir/data" -e cs_etm//u -D -1 \
+	--control "fifo:$tmpdir/ctl,$tmpdir/ack" -- \
+	hhvm -vEval.PerfJitDump=1 -vEval.PerfJitDumpDir="$tmpdir" \
+	-vEval.KeepPerfPidMap=1 "$tmpdir/hello.hack" > "$tmpdir/out"
+[ "$(cat "$tmpdir/out")" = "$(printf 'Hello, world\nHello, world')" ]
+
+perf inject --jit -b \
+	-i "$tmpdir/data" -o "$tmpdir/injected.data"
+
+perf script -i "$tmpdir/injected.data" \
+	--itrace=b -F ip,sym > "$tmpdir/script"
+
+stacks="stacks a1 a2 leaf a2 a1 stacks b1 leaf b1 stacks"
+printf '%s\n' main $stacks main $stacks main > "$tmpdir/expected"
+sed -nE 's/^.*hello\.hack::(main|stacks|a1|a2|b1|leaf)$/\1/p' "$tmpdir/script" |
+	uniq > "$tmpdir/actual"
+diff -u "$tmpdir/expected" "$tmpdir/actual"
+echo "HHVM JIT call stacks match the expected sequence"

-- 
2.43.0

