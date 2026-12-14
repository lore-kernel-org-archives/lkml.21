Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227695;
	b=QyUfYXmOPChiPr3w497K7TuPSPjUdGC6o7+6ondNyyPOC9mSHqgCMStxQER8p8JD1/A6
	 n5mzjNSO9aKh7LkTorVAgMU7g+KqqpWXRL94KW0fro9oZ4S9mWY4kZsjyRluSLF8ptxoG
	 wzn4amYHiwKf3tTYYC+6sc5k9kIcuLRP4GIbvHBov48lYxvqOyPuyU4/oNJo3QroHGfhF
	 8545k1c07WafTr/51oUMKleCqVs79T5pZwlrzH5C5yA1JxiGEAz4j8BqxG3kfmegPPAEL
	 nInIXzA47oGJrwRlDoBQXHg02dTxQ3QIAYQIMH64CSjgmF5Bykx6Y88VKr7UuN1mueg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hJo6dlIhPMOLGgOlMHNkiyfW5/M+pn7V9tL4hg4eWnI=;
	b=l5b17OM81+i2okEyA/d1R5I7sSSgVOREtee5VOlumGTRIW0XdYPbP0PYAOpz2YlwhkJ+
	 6kzttqBl8F9X95453Dt0DAjoe4mSJTBfQ8Y0cXM4fJ0iTcaQ4mHuqzEy3HAC1Jc5QMJAF
	 QBQm07Y4ZFi5Jhk/Y60ShudbFPGyTG9qXaB0kUmDxLTKdmrmo8NT8QvCfcgktaMw7gbLv
	 I3UTGAiWVZQ5NOBX6u9QtSKy2MBOLlszHGj46nvF4TYvpQ7BtSfN1ammpGVpRiH0+FRgN
	 dkj0VKHMiTvUFcnkJ6K+97aB79mDI1H3w0LrUT5fHM5ERprnmGX3ZlFjKmbRkO+dgcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ldRJAjHD;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E82E606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E82E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ldRJAjHD
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4ea2c058e67so4154894b6e.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797227694; x=1797832494; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJo6dlIhPMOLGgOlMHNkiyfW5/M+pn7V9tL4hg4eWnI=;
        b=ldRJAjHDZoT0h9SLmPuNTteRC6UbjaYVNi2S18BbO2/Y9GoxG8w/DI7PReDOzQ3h08
         gHf+VFVgIo6xcJP+6FSXok85ZtSDmD6CjMtmB8++k2M2RvGMHss5MQt5lAlqWp7atOQs
         38lw4D9E148bjrO/Eh2xXlAZ2EyQT7hh33nkl7RsnQVC1khm5f/jq9+masEMHK/6fgk8
         Ypx3ydvBeHjHPe9mFi5xNoNQEJFzAJByJrbODKT8Cfm5qFZ7rHYfl7NeAurWdigKv6cx
         bliRaoss+7aFJT6+BkWH8lYu0CoMiGwQxDLKrfsCxKXwZai1wbzeOfLLa3j+vqi2YRWn
         02xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227694; x=1797832494;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJo6dlIhPMOLGgOlMHNkiyfW5/M+pn7V9tL4hg4eWnI=;
        b=Lvio1vmuBlsic8wYZ3j//RmLulvDv+0IKu5EXtjZ7dbj3EPBI9dgj+K4JzhcWocAM8
         IYg++SmGyUJztEMC/LxAGbP6C3K0MtbtITDaUlKT+wdPSUOBJQtgISG5UU6UHActOGgB
         bTLMne/lP0sQ9wV7Q2HJoKRyFGGZyA2+AsclKLwKMimkUfVXYm5IacKhoyYbmWo+FJXI
         EEUOQvtZf4BOlPpSxBhIua4z9rGx/4ZkOMRbWy114VhFpI6zYLAP29wkGACJhzCXIBI9
         miOCCDWgqct7nOST19b/pbkik10C6JwBSpjhY9gse5nNljEIYeAB0VJGXyz0xDiAvqcS
         gtAg==
X-Forwarded-Encrypted: i=1; AL+hErGnGT2Qxn22gExVOwWha71W3fHvzyx7UG6TdTf7Rd0dYZkEY+rmNmuNa/s7Pn7zOxxPEk6Y2GCdNa2SWYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UGl2aRAZeYDqVoX9jBQPY+O2m/cAbB/wMfVAQpa44Ui2r5Zbm
	ItM3uk+DlIRCmstF0JkflvtIVs9JSdovCZVpBDyMFSoCqYtPS5aIfbOMdaAgMWX0OEfa3GX18fD
	PO0mFfypdBA==
X-Received: from oacqa17.prod.google.com ([2002:a05:6871:e711:b0:4b0:22af:a8bf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:13c6:b0:575:39f9:df7c
 with SMTP id 5614622812f47-57fed857f68mr7054105b6e.2.1797227694218; Sun, 13
 Dec 2026 21:54:54 -0800 (PST)
Date: Sun, 13 Dec 2026 21:54:28 -0800
In-Reply-To: <20261214055428.1575757-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214055428.1575757-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214055428.1575757-7-irogers@google.com>
Subject: [PATCH v1 6/6] perf test: Expand stat_bpf_counters_cgrp.sh for
 multiplexed and >128 events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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
 .../tests/shell/stat_bpf_counters_cgrp.sh     | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh b/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
index d1b4632c17a3..e6c5fbe9eeae 100755
--- a/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
+++ b/tools/perf/tests/shell/stat_bpf_counters_cgrp.sh
@@ -72,10 +72,75 @@ check_evlist_expand()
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
+	multiplex_output=$(perf stat -a --bpf-counters --for-each-cgroup / \
+		-e "${multiplex_events}" -x, sleep 0.2 2>&1)
+	if echo "${multiplex_output}" | grep -q -F "<not "; then
+		echo "Some multiplexed events were not counted"
+		if [ "${verbose}" = "1" ]; then
+			echo "${multiplex_output}"
+		fi
+		exit 1
+	fi
+}
+
+# Verify >128 events stay on BPF counters when bpf_for is supported.
+check_many_events()
+{
+	if [ ! -r /sys/kernel/btf/vmlinux ]; then
+		return 0
+	fi
+	IFS='.-' read -r kmaj kmin _ <<< "$(uname -r)"
+	if [ "${kmaj}" -lt 6 ] || { [ "${kmaj}" -eq 6 ] && [ "${kmin}" -lt 4 ]; }; then
+		return 0
+	fi
+
+	many_events=$(printf 'cpu-clock,%.0s' {1..149})cpu-clock
+	many_output=$(perf stat -a --bpf-counters --for-each-cgroup / \
+		-e "${many_events}" -x, true 2>&1)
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

