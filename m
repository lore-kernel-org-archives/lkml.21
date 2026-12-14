Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292411;
	b=w1i+ft9aryaNxVF+CQYRVtnQcNA2xK5rXssirqZ8Jp0hL8PxFzV/6+KakwvSUpfVCp5E
	 JCN9RSkhMKXkgvH9NH8RdcRQbJ8gDhbIioWFAfsq3VJ4eGzAgmDzLtMO5nXHtHLzwoGdw
	 A6LavGymsVFIekVnaD87yiNSq5UA2zhXkt6nE9ho87mzY4QuMmUbfh6LANELnUPrlupoS
	 y7XPVk10eF5M+xqNeSy0AxY3mPuuDPgyw8c+OwEDXcebxlEZIVb9ML6eCO1SQUrA6Tger
	 F8d6Nv+D7AkVzq6DeAgJO0/T8Dv46NNAgEncAp+3CuSsl1mzDgIBEa4c+Gxz2Fvs0Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+F5W8PeR5x54d80msxj/+dgVf4z1ZFGRKRnVbcBvACo=;
	b=gfNGXDGSPwNV4k+EYkFpajR3AzTcn9GkUKXP6VdSpiWsNlSaOKfiws104+GcHQDnulcZ
	 d6XgcC63ipPh8FUgFnogWYkyI8BcRoEmqCjWCN61wY9maA1fQypYO76vPtds9umqhIF8e
	 CoWIjkZbQoKBXmzpyVEk2RxEy19XjnSfQ7IT/xgez726xxGAkgiaUASwUvR+OfF5uC9S4
	 NEbPPf5MiIJygXFGJvtXYn2vluyuVt7m8XBDtSxYBoCYTquIL+N8nhtgjklB/Ycn8SJBR
	 vvNPNFbdwJd3iWnHabO07gzioooDD9bJ6ylQNwrYUG+DYmnZDzMTHbIBn4ULQkFR5ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WHp7oujI;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AB8606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13AB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WHp7oujI
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so189663eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292410; x=1797897210; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+F5W8PeR5x54d80msxj/+dgVf4z1ZFGRKRnVbcBvACo=;
        b=WHp7oujIxwlqjwnMdAH5Wv1mDidy+Oh+ePKgK+GKlWuz6FF6hZf8txxecshjdYH80G
         Drl9TZXlpKurlsu20doPv4zBSpQKaQbJL98DGsc8Ypd0lRQu1Bwq3Y+FgfMsso/iw9lg
         BF2vlZlKB1B0byh3XJ4bs8JU2wpjzq3PIzCTwmqqrLKFJAjVgSiRWt5P2QN7HT2Ial9L
         YUhVCo4VEZx01Y67Vs/MvHmcEiYgG7VOhS7zDTVfgWzSx1Am6pF1FShXDv+Q6D5VMJFd
         amnAOuwQIQlV2f0Mi7vrckvuP/rOA5+ncAbSXSMitFCnbu40NmJGeCWB8ORzPp7hNaFB
         k7gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292410; x=1797897210;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+F5W8PeR5x54d80msxj/+dgVf4z1ZFGRKRnVbcBvACo=;
        b=OB2W/JRQlzqRw5Ex+nOCzEBgRxEj7l6okol3xGUVR6UQgwP5G8sFIKfuREP6/HrP7G
         Xzul5+YJo3tZXp3eMFgKzjgJt0oWkO/I8edGljXLpXhCKXurFbDgU1bY07Lnfi6SaPqD
         E17OKOVo8Z7suxJl8tddvRs4BCZs/DtV9aR5t+IDxfLyEjRqGqftLKqaI5VJ/cJX1PKT
         /f3NrKXz29e5j1PPiyhB7XNoJ7NdksGrnVYjPptg0RHBh0yCtIaUswNDnYJC2zPpqv5X
         Pu6QgeRN2L5Alw836V5aMEGDCX4Yb/7W28xU1IrtLyqLl5dAMs3eDgA5N3cE/76BC7Yp
         xYDg==
X-Forwarded-Encrypted: i=1; AL+hErEDH2x7m32Chm6SwaHm8mj+gT5KfsUnuNj4wULHXmtV83vr565hjg9DlpUT1lV1aMHuYuomODqtK6n5jjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrpHu+hZiDuawzKAgzAzxmjGMHJmm+n8ltB7ex8K6xPViu2XBw
	VwT8egGXB16rgOdrF3eXT5b83chOwiFruj6CFNCDmAzKW8n1EPLJeIqXygmDtlrrI6UqspqhrOg
	98blSDDaEEg==
X-Received: from dybnb29.prod.google.com ([2002:a05:7300:cc9d:b0:386:9a0b:1f64])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6ca6:b0:386:b08e:4b7b
 with SMTP id 5a478bee46e88-389fc96e361mr10127133eec.29.1797292409822; Mon, 14
 Dec 2026 15:53:29 -0800 (PST)
Date: Mon, 14 Dec 2026 15:53:01 -0800
In-Reply-To: <20261214235301.2946772-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214235301.2946772-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214235301.2946772-10-irogers@google.com>
Subject: [PATCH v2 9/9] perf test: Expand stat_bpf_counters_cgrp.sh for
 multiplexed and >128 events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add two checks to tools/perf/tests/shell/stat_bpf_counters_cgrp.sh:
- check_multiplexed_events: when hardware cycles are supported, verify
  16 multiplexed cycles events under --bpf-counters --for-each-cgroup /
  are all counted and scaled without <not counted>.
- check_many_events: on Linux 6.4+ with readable vmlinux BTF, verify
  150 cpu-clock events (> legacy 128 limit) stay on BPF counters and
  produce 150 counted lines.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../tests/shell/stat_bpf_counters_cgrp.sh     | 94 +++++++++++++++++++
 1 file changed, 94 insertions(+)

diff --git a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh b/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
index d1b4632c17a3..d652a32c7c41 100755
--- a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
+++ b/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
@@ -72,10 +72,104 @@ check_evlist_expand()
 	fi
 }
 
+# Verify multiplexed hardware counters are properly scaled (not <not counted>).
+check_multiplexed_events()
+{
+	if ! multiplex_probe=$(perf stat -a --bpf-counters --for-each-cgroup / \
+		-e cycles -x, true 2>&1); then
+		return 0
+	fi
+	if echo "${multiplex_probe}" | grep -q -F "<not "; then
+		return
+	fi
+
+	# Request 16 hardware events on root cgroup to force PMC multiplexing.
+	# 200ms spans ~50 multiplexing ticks so every event is scheduled.
+	multiplex_events=$(printf 'cycles,%.0s' {1..15})cycles
+	if ! multiplex_output=$(perf stat -a --bpf-counters --for-each-cgroup / \
+		-e "${multiplex_events}" -x, sleep 0.2 2>&1); then
+		echo "Failed to run multiplexed events test"
+		if [ "${verbose}" = "1" ]; then
+			echo "${multiplex_output}"
+		fi
+		exit 1
+	fi
+	if echo "${multiplex_output}" | grep -q -F "<not "; then
+		echo "Some multiplexed events were not counted"
+		if [ "${verbose}" = "1" ]; then
+			echo "${multiplex_output}"
+		fi
+		exit 1
+	fi
+}
+
+# Verify >128 events stay on BPF counters when bpf_iter_num is supported.
+check_many_events()
+{
+	if [ ! -r /sys/kernel/btf/vmlinux ]; then
+		return 0
+	fi
+	if [ ! -r /proc/sys/net/core/bpf_jit_enable ] || \
+	   [ "$(cat /proc/sys/net/core/bpf_jit_enable)" = "0" ]; then
+		return 0
+	fi
+	IFS='.-' read -r kmaj kmin _ <<< "$(uname -r)"
+	kmaj=${kmaj%%[!0-9]*}
+	kmin=${kmin%%[!0-9]*}
+	if [ -z "${kmaj}" ] || [ -z "${kmin}" ] || [ "${kmaj}" -lt 6 ] || \
+	   { [ "${kmaj}" -eq 6 ] && [ "${kmin}" -lt 4 ]; }; then
+		return 0
+	fi
+
+	# Skip when perf was built against libbpf < 1.2 or the kernel/arch JIT
+	# rejects kfunc calls (-ENOTSUPP / -EOPNOTSUPP).
+	many_probe=$(perf stat -v -a --bpf-counters --for-each-cgroup / \
+		-e cpu-clock true 2>&1 || true)
+	if echo "${many_probe}" | grep -q -F \
+		-e "built without bpf_iter_num support" \
+		-e "kernel does not support bpf_iter_num kfuncs"; then
+		return 0
+	fi
+
+	many_events=$(printf 'cpu-clock,%.0s' {1..149})cpu-clock
+	if ! many_output=$(perf stat -a --bpf-counters --for-each-cgroup / \
+		-e "${many_events}" -x, true 2>&1); then
+		echo "Failed to run 150-event cgroup test"
+		if [ "${verbose}" = "1" ]; then
+			echo "${many_output}"
+		fi
+		exit 1
+	fi
+	if echo "${many_output}" | grep -q -F "Disabling BPF counters"; then
+		echo "BPF counters were disabled for 150-event cgroup run"
+		if [ "${verbose}" = "1" ]; then
+			echo "${many_output}"
+		fi
+		exit 1
+	fi
+	if echo "${many_output}" | grep -q -F "<not "; then
+		echo "Some events in 150-event cgroup run were not counted"
+		if [ "${verbose}" = "1" ]; then
+			echo "${many_output}"
+		fi
+		exit 1
+	fi
+	many_lines=$(echo "${many_output}" | grep -c "cpu-clock" || true)
+	if [ "${many_lines}" != "150" ]; then
+		echo "Expected 150 cpu-clock lines, got ${many_lines}"
+		if [ "${verbose}" = "1" ]; then
+			echo "${many_output}"
+		fi
+		exit 1
+	fi
+}
+
 check_bpf_counter
 find_cgroups
 
 check_system_wide_counted
 check_evlist_expand
+check_multiplexed_events
+check_many_events
 
 exit 0
-- 
2.56.1.987.g2ec0ab4260-goog

