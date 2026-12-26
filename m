Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278566;
	b=rae4Lamva3IKklQ0GYuOOLRAmizXTK7L2R0HIuvb6JBwnxpWchgkq9d0Rs3N6ZGFFwM0
	 Q0NeSg6LBEf5knZtbH0g85KyEjzWTBKTaEqGlAPxG1+1A2GNPcB2pGVCrI4Mc8WF8Q55P
	 cgXK4+aJ0tIDPBMLhv4smjrfWqdczTByyPJGPECtVFkC3NvlFsG83Mj2On0vjqjgroVBE
	 TIKTFa8UPcFfcK+xZHuqPHnmyU5xTjt1fIIDy3cNacrp9GCcbMqMW3z0fM5PKYpIe7MaR
	 NKcZDz/hVobX+O/amkUni8OOwFqWo0xO8CWZ4LgMmQema7MD31CGqw7Xj7aD4bYQ/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9NJRC5vrY8VdqgY7FKFCaPuoochz+CflrZcXjEly7SQ=;
	b=s3WZgtc/talXXEkGgvVer7oV33uZs32O0hcs4zBxbMBN2kJQbtwl/Bg1f+M0KtEq0/a9
	 8949BklnjqT7uq73JDhuEFazEoTD+3tCZtWQZgWnAmm+sIRgJjL9iOjNy8uejUTwYWBGC
	 TzUCrofKBLJc64sS6eF9KEDPyNEzUuHha2bQy2QU82aXGqr+G0urCOc6ZZzCKFdIRQBI6
	 kr3psQGpMjd/xYwra+3InP8LrpM6D2OlwSuJEfqaJVq+mPvwjdvEvMaASRhLonSpsJOGH
	 DaHB9k0BoqEYQaUhJNUZDzLBDmRIH6MnZ55k5nzeDqZ7DdCE4rDl0ialnTj2dMxkG6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ceh3doqL;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A084606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A084606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ceh3doqL
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f715bcb8fcso24133135ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278565; x=1798883365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NJRC5vrY8VdqgY7FKFCaPuoochz+CflrZcXjEly7SQ=;
        b=Ceh3doqL798x/XihWM/FH5pRT25WKexbp4pw7hG17+giwJH+HLJUi2LxNPUQQqEn7c
         xwHd46B3e1nS1YirX1db3+gek+tp+V3Ln2zaa16n/dKD0zHK5FK1JilCrxH2tqVfyM9G
         T7VdW5r28J6SfZ5Nmgjv3ExWyy0huE3n5d7IV1/AZqti5W+XnMsDbRZjTKhpAIJSfxod
         Si68QR6Hytd8rtZFTh+IFIHkGK+uUGhqnayCuW2tuFWSRJLURAXc8z71Ds8puKw1/aGz
         SPIzfkdskbhntgJAGd64D6jG6C30U43W6aqW8W4zbG6jp20lxEyWyxFHiqtNLZmaodIS
         Ntvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278565; x=1798883365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9NJRC5vrY8VdqgY7FKFCaPuoochz+CflrZcXjEly7SQ=;
        b=oZ9G6/MQyo+gKbQhXBI+0A2Q10ffYCT/u54hssWGPC4RW+z1lgyXkoP1eiZ2SkwZpr
         Ws3kvj5IzMYiq/RcTbkDkjdDVqeFTvsFgStvAMNWF8fxfdhzINxEDfjWgdW5wZuMAsk6
         S1Zqik7aqDOyjzZOMs/MJcA1tWjjAxLVekXniv8BcvvmHeEO0OzP7pBh2iG2QIJZXIbr
         PJR+jK1RmvkzPWPqiqIA+jy5Pb15j2OB+WBp+1fdjQ/1nNxZ/6TXdyEQ9LY0ux1ERw/m
         ea336sa1dHP3V5AP+1dpxp8badR36U5H2TwGoJYhBEs8THBPGqnXbyiXgxwUfzlOHZo8
         xMFA==
X-Forwarded-Encrypted: i=1; AL+hErGsOpPakkF1Ix6RnSfs47Bs5eEVQpY0ctOKkO5ofC5V+wF6ZHsIhXTBoPJZLaoq/3fFnCkLPXslWBN23go=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKbf2ytRGFNDRrMOOCqQ6NWRzWlxcQhQVSNjIXElhFNxIZmG1+
	S48UnsqD7yAVaIuQ4XFhUIZAJj0mPu5DWIF9OJGO7TxRcejJ50PxNauN
X-Gm-Gg: AZFdTZdh5+139Ry6u7k0L/RHB8zb5/SmwJhMoZBDCgJ5IVYWwHWy2+JbIeRb3eqUa+E
	dNKI96SHSdNwhkJ60tcCyhmtp6hgZLFbF9MYff/bF+w89Qw3la5RVpheiQ4IlUSWPgPNPoB9JPK
	7aKv8l8n+Gq8WWOo6KRAAMaRwOu42fr7FiQsGZOHtx7vubFa1H0E+dIyYF1t8PYvBSaFz1Ms40f
	HoEscs038bCTDFXWVklq/qVUV6VVOKAGiNKAaw6I8kbSPFxBKiEcV5Zlx3nWIXykbDHzCGdI/pH
	6Eeu+sEaLzg24rPZGNsU+cF8pUCGgBcvVtfZC/bBenGKvGDL47Phe3cWwdtxKtunMa2ssgIRUHw
	clyefkZNcVDcV5OU3/U9X6tUc6H+wAQMpiGKXnlOOYEPHrdawwB5xwU4G3PDDLpTGmQfF0o7+eQ
	zgkzX2DFnFCk/89OELxPUOBW87TW4eUplLdeAhbiTK6GAw71vOdhHHwHUcOrosUihfn4lJnk88E
	18+wJhgFaNFKiNC2AYnm1FERAddPuMuZjZALRdUqmpnRn+0b/RFB+jv/hxYK3vkWdv3XpNvAZe3
	7a7FQi+y8weCx0jsel9750yoqn64mpCG2/QdW4d/bVKrn3LIo6rde42XHwlsW3pOQUI1GbyWxJg
	IK8F1qfkAX4csN5G6Gxeb1ivTSuGKz6LgaXtnl5Na4Z4Nw/GWZ7FnTGaVhQEY/dnOjSCxMew0uV
	B6M7eJHj3PuQ==
X-Received: by 2002:a17:903:230f:b0:2ef:e20f:3edf with SMTP id d9443c01a7336-2f7722e7751mr120121515ad.13.1798278565499;
        Sat, 26 Dec 2026 01:49:25 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:24 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 12/17] rcutorture: Check NMI coverage
Date: Sat, 26 Dec 2026 17:48:00 +0800
Message-ID: <20261226094805.1081268-10-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

A kvm.sh run can succeed without exercising the requested NMI path.
Check the saved scenario log after the run so the tester can choose
reader coverage, callback coverage or both.

Periodic statistics use printk continuations and can split across
console lines. Emit a single NMI coverage summary after the perf
events and statistics thread stop and the callback barrier completes.

Require one valid summary followed by SUCCESS from the same flavor.
Return 0 when the requested activity was observed, 4 when a successful
run lacked it, or 1 when the log or run failed a check.

Accept the optional printk priority prefix used with
console_msg_format=syslog when reading the final records. Recognize
malformed summary markers as candidates and reject them even when
the log also contains a valid summary.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2
  - Document post-run usage and SKIP.
  - Accept syslog prefixes and reject malformed summary markers even
    when a valid summary follows.

 kernel/rcu/rcutorture.c                       | 22 +++++
 .../rcutorture/bin/kvm-recheck-nmi.sh         | 88 +++++++++++++++++++
 2 files changed, 110 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index af25b8c46369b..1411d2ba49e26 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3476,6 +3476,27 @@ rcu_torture_stats_print(void)
 	writer_snap_valid = rtcp != NULL;
 }
 
+/* Print one complete record after the NMI sources stop and callbacks drain. */
+static void rcu_torture_nmi_coverage_print(void)
+{
+	unsigned long count, samples = 0;
+	unsigned int too_old = 0;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(rcu_torture_nmi_pipe); i++) {
+		count = atomic_long_read(&rcu_torture_nmi_pipe[i]);
+		samples += count;
+		if (i > 1 && count)
+			too_old = 1;
+	}
+	pr_alert("%s%s NMI coverage: reads=%lu samples=%lu too-old=%u calls=%lu callbacks=%lu\n",
+		 torture_type, TORTURE_FLAG,
+		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_read),
+		 samples, too_old,
+		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_call),
+		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_cb));
+}
+
 /*
  * Periodically prints torture statistics, if periodic statistics printing
  * was specified via the stat_interval module parameter.
@@ -4743,6 +4764,7 @@ rcu_torture_cleanup(void)
 	rcu_torture_mem_dump_obj();
 
 	rcu_torture_stats_print();  /* -After- the stats thread is stopped! */
+	rcu_torture_nmi_coverage_print();
 
 	if (err_segs_recorded) {
 		pr_alert("Failure/close-call rcutorture reader segments:\n");
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
new file mode 100755
index 0000000000000..04476b07a0e3b
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
@@ -0,0 +1,88 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Check NMI coverage after a kvm.sh run.
+# Usage: kvm-recheck-nmi.sh resdir [readers|calls|both]
+#
+# Pass the scenario result directory containing console.log. rcutorture
+# prints the final counts after the NMI sources stop and pending callbacks
+# drain. The log must contain exactly one final NMI coverage summary
+# followed by SUCCESS from the same torture flavor.
+#
+# readers requires at least one protected object sampled from NMI.
+# calls requires at least one callback submitted from NMI and a matching
+# number of completions. both (the default) requires both.
+#
+# Exit 0 if a successful run has the requested coverage. Exit 4 (SKIP)
+# if the run succeeded with a valid summary but lacked that coverage.
+# SKIP alone does not tell us whether the guest supports NMIs. Exit 1
+# if the run failed, a required record is missing or invalid, or a
+# counter check failed.
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+resdir="${1-}"
+mode="${2-both}"
+case "$mode" in
+readers|calls|both) ;;
+*) echo "Usage: $0 resdir [readers|calls|both]" >&2; exit 1 ;;
+esac
+if test -z "$resdir" || test ! -f "$resdir/console.log" ||
+   test ! -r "$resdir/console.log"
+then
+	echo "FAIL: unreadable console.log in $resdir" >&2
+	exit 1
+fi
+
+LC_ALL=C awk -v mode="$mode" '
+function fail(message) { print "FAIL: " message; exit 1 }
+function skip(message) { print "SKIP: " message; exit 4 }
+{
+	sub(/\r$/, "")
+	sub(/^<[0-9]+>/, "")
+	sub(/^\[[[:space:]]*[0-9]+\.[0-9]+\][[:space:]]*/, "")
+	sub(/^\[[[:space:]]*[CT][0-9]+\][[:space:]]*/, "")
+}
+/printk messages dropped/ { dropped = 1 }
+/^[^[:space:]]+-torture:[[:space:]]+NMI coverage([[:space:]:]|$)/ {
+	if (++summaries != 1 || results || NF != 8 || $3 != "coverage:" ||
+	    $4 !~ /^reads=(0|[1-9][0-9]*)$/ ||
+	    $5 !~ /^samples=(0|[1-9][0-9]*)$/ ||
+	    $6 !~ /^too-old=[01]$/ ||
+	    $7 !~ /^calls=(0|[1-9][0-9]*)$/ ||
+	    $8 !~ /^callbacks=(0|[1-9][0-9]*)$/) {
+		malformed = 1
+		next
+	}
+	flavor = $1
+	reads = substr($4, 7)
+	samples = substr($5, 9)
+	too_old = ($6 == "too-old=1")
+	calls = substr($7, 7)
+	callbacks = substr($8, 11)
+}
+/^[^[:space:]]+-torture:(---)?[[:space:]]+End of test:/ {
+	result_flavor = $1
+	sub(/---$/, "", result_flavor)
+	if (++results != 1 || result_flavor != flavor || $5 !~ /^SUCCESS:?$/)
+		bad_result = 1
+}
+END {
+	if (dropped) fail("console reports dropped printk messages")
+	if (!summaries) fail("missing final NMI coverage summary")
+	if (malformed) fail("invalid, duplicate or misplaced NMI coverage summary")
+	if (bad_result || !results) fail("missing matching successful test completion")
+	if (too_old) fail("NMI reader observed a too-old object")
+	# Compare decimal strings exactly, including counts beyond awk precision.
+	if (length(samples) > length(reads) ||
+	    (length(samples) == length(reads) && "n" samples > "n" reads))
+		fail("NMI object samples exceed reader count")
+	if (mode != "readers" && "n" calls != "n" callbacks)
+		fail("NMI callback count differs after cleanup")
+	if (mode != "calls" && samples == "0")
+		skip("no protected object sampled from NMI")
+	if (mode != "readers" && calls == "0")
+		skip("no callback submitted from NMI")
+	printf "PASS: NMI reads=%s object-samples=%s calls=%s callbacks=%s\n", \
+		reads, samples, calls, callbacks
+}' < "$resdir/console.log"
-- 
2.43.0
