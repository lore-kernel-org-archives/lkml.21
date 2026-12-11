Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997437;
	b=Pw7NLWoWkKuckgztI+DDz2fu96MZz5pbQL6krdauDeDG7vg5FOu3+NjtYj5WpBXVzOT2
	 3+F2aWk1FCs1H0pciNYrTF1nhynvRVaK5Lq1XtpmOiMfi5O2QB9Zl1p5nBMBwbXTKwygO
	 b3gDzuJHIzRRdaQ8Qzh045EcGyd0/RIq3EMLcfaDdIxbYuh9EuBbkP8E26ewviUdcnCQe
	 rAlUwmuuLlY6lzp9GYE3qWhsbgfTsPZLXBBAFkz7oXtm46EvHAEIuFy3Hm7sB6EL+p4fH
	 tMrN7vm1YgriiXqKnROI9ORoJbkBabC6OMPlM4FW3UO4EjWRkd8hhpLcB9YB939ovUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0G39OFdGXHqD3sLpCs/DjMrf3fMnY+ZdlzpjBkCxT94=;
	b=GrH7OvHiSvXM1t8Dve1DS+Y4MGGI9gQDRpjFcS37FtgVpLDc4Lenj6PlG+bij1+yMLS3
	 Et9wO1+IKN+9X5Qhg62W6U8zhMMYDlo940OLaMgtD4njEplE22hOLLpRwKDqK2/aUPQ+o
	 qD6vXlGdl68EI/HZnbx+L1ga5HgFXGNFk4z5leBcZV/WItNZDFvOJtWC1TGv6INBjY4rC
	 j7ZORbYRpwMfgxPEgEtW8aVlqu29X2CQivEG/kt2dS3aFhcgdS5FmUSGJfMYu8t5ht62L
	 29nhy4tLwEwv99HOJbKUqh/x97B+jfZu2IDlP0yYMfBcBZ37Y3y++VIs/Al/48qzNLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrG0azU3;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9903C606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9903C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrG0azU3
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1554203c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997436; x=1797602236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0G39OFdGXHqD3sLpCs/DjMrf3fMnY+ZdlzpjBkCxT94=;
        b=PrG0azU3Xi2grH0ZkJ20UmL2Y8BeWuddnsrKY3Yd+bYOC+ZeeH7Tt0RvFQBE5ka7mU
         Z4u1HOk4XIJeeUCc9vuHmPhmTVBoN/F+EW4mrWCK/7L+wYn5SYmhEk3AEqgJu4OkOznd
         KaqXYfObo7Y4XDCuHOw5hg3pKvytc9UHdKaW7SoOS0B0qJnrwRDJZGeJ1uRb52DsJGck
         0/wP6TkA9uAC7sfh6FPCzEthaDJEOlVcl8IPzl9zBjOp8tizp6PZejHHlp0+sed9pa++
         U0N+ofNukq28sFXP8U1TGuUffjy6eXocyRibD5RRr66ELqprtl23YNCMyboj4OFhv681
         hStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997436; x=1797602236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0G39OFdGXHqD3sLpCs/DjMrf3fMnY+ZdlzpjBkCxT94=;
        b=BXrLclBsPbnUzS1WjUnGsLXXMf4eSc49U33+KGutxdqsQThhZidAWxVCy7urUfsJiK
         Tmkiy3LvcVdenjAFoadfL3t1uNwMRabE5bDZ/edpOt5F2SiIdn1aH8J+MKXybPYoLPZN
         HOAzNTs0VCEOu76AmrFsWl8wP8LEbi4i+HOK7XEagI6uBP+7qUzMlWSflSd89mTv13km
         zVbcx0ftsVAb3gW9Ec+ydHFnXsfmqXzub4Dv2HYrrF0cp0pbPu26VwjoDIXpCR8ywQeH
         qDIXHoxHYSiyKm8LPBirH5feKLVBrBYQjNz9NN7wTpcxj3FZdkC+6bziiz4HhgX/Y2RX
         c8sw==
X-Forwarded-Encrypted: i=1; AL+hErFRU3Mf0Tr249qALXKUu+PQYxdXQ4APx+E8YMoHT2zGFTnxLA9NLumeY7ByhJo036RFAH6fYvu90J5apJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVMP5Zf2SaASj+AniF9MkRI7ZovxxWkcUtCWQ4Tlpo7cMAzGDb
	x27nqDa9i2ikHc8yy8bfn5hJQ8+mdvNWeM6eKtvP5tkm9YOfjPZhGRuI
X-Gm-Gg: AZFdTZcJA0IEwUXoCfD23xKVzZ6aLoFWab1Lu5I+OWLdDnpWK4jnmBIWgATXOTaykpm
	B0ZaCuh4Mogy2BR/vaakTXqFD+CZvp5FL1KxZtIVkWRWLnmrqsFgfLBbCdRHpRzqru2LNwivJu+
	by1C179t1sQtvTsjGpPA2oXNNOgkJLJAqvUSRBwEQq0plBzgbT0EXg6HB4w6C9SsvOhQQw47KWb
	LRF7Uw3c49l71jsNMBabxM7OfM4lZjzTaxVamYCIi+ebovgeV7ZcDQAVNL1/6cET/63F8EKbT1N
	TndTzUmu/2GArRjdLBJ6ggoy4y3BkuYhDc6Hon98DeMUe5g8SQBu8nI4giBvjBKn31rUexxEpLI
	/t/xhiXD98yHi9UKfGtlQLhmQmML+qcboFYfg/zP+kwc6r/bQMLJbNM+vaj236SzIv5+MGld0CS
	Zzo+bAiPIDjB4TSiucFaofIS4lwPpN0PTkGx2qHkRAdAcW3qpb7sqXAxsmmWVpho9ggrnSn3Gx5
	AbidXu6ks9u63ap6UCSlZV2kuhPBd896eT8zLykRbrpxAe6xsaWzHgOrHGL8ej+M+yejnD/DGdb
	eY9KMy9PbX+rkPFVEVeL9RRp+tQ5O1BCB/hCI1tyKElXYCHY507GcufGsEnv2HllOrDGwYqlDMD
	AdsCHAvspkmSbdDxNGQ9AQPt2tbTSTeKESPJUSxzVolV2gH3R1jHG1v4v93PqsLc0
X-Received: by 2002:a05:7300:6ca8:b0:386:b0ea:3263 with SMTP id 5a478bee46e88-389e36af07cmr2352262eec.40.1796997435631;
        Fri, 11 Dec 2026 05:57:15 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:15 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 05/17] rcutorture: Add selftests for console writer progress
Date: Fri, 11 Dec 2026 21:56:18 +0800
Message-ID: <20261211135630.1294602-6-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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

Generate synthetic writer statistics and run parse-console.sh on them
to cover its legacy progress checks before changing how it interprets
the counters.

Run each invocation in a fresh directory so that diagnostics from
an earlier run cannot affect its verdict. Pass relative paths to
parse-console.sh so result directories with spaces work.

Require successful parser execution before checking its diagnostics.
Stop if the test cannot create a required directory or input file.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2
  - Use a fresh directory for each run to isolate its diagnostics.
  - Pass relative paths to the parser so result directories with
    spaces work. Stop if setup or fixture writes fail

 .../bin/parse-console-progress-test.sh        | 82 +++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
new file mode 100755
index 0000000000000..b91299b55455b
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -0,0 +1,82 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Generate synthetic console logs and run parse-console.sh on each one.
+# Usage: parse-console-progress-test.sh [parse-console.sh [result-directory]]
+# If a result directory is given, keep each run in a new subdirectory.
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+set -u
+
+bindir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)" || exit 1
+parser="${1:-$bindir/parse-console.sh}"
+case "$parser" in
+/*) ;;
+*/*) parser="$PWD/$parser" ;;
+*) if test -f "$parser"; then parser="$PWD/$parser"; fi ;;
+esac
+if test "$#" -gt 1
+then
+	mkdir -p -- "$2" || exit 1
+	t="$(mktemp -d -- "$2/parse-console-progress-test.XXXXXX")" || exit 1
+else
+	t="$(mktemp -d "${TMPDIR-/tmp}/parse-console-progress-test.XXXXXX")" || exit 1
+	trap 'rm -rf "$t"' EXIT
+fi
+t="$(CDPATH= cd -- "$t" && pwd)" || exit 1
+cd -- "$t" || exit 1
+mkdir -- tmp || exit 1
+if test "$#" -gt 1
+then
+	printf '# Results: %s\n' "$t"
+fi
+nchecks=0
+nfailed=0
+
+stats () {
+	printf '[   %s] srcud-torture: rtc: ffff888012345678 ver: %s tfle: 0 %s\n' \
+		"${3:-5.000000}" "$1" "$2"
+}
+
+check () {
+	local name="$1" expected="$2" pattern="${3:-.}" actual status
+	local dir="$name"
+
+	mkdir -- "$dir" || exit 1
+	cat > "$dir/console.log" || exit 1
+	printf 'srcud-torture: End of test: SUCCESS\n' >> "$dir/console.log" || exit 1
+	# The parser reports these console failures through its diagnostics.
+	TORTURE_SUITE=rcu LC_ALL=C TMPDIR=tmp PATH="$bindir:$PATH" \
+		bash -- "$parser" "$dir/console.log" "$name" > "$dir/output" 2>&1
+	status=$?
+	printf '%s\n' "$status" > "$dir/exit-status" || exit 1
+	actual=pass
+	if test -s "$dir/console.log.diags"
+	then
+		actual=fail
+	fi
+	nchecks=$((nchecks + 1))
+	if test "$status" -eq 0 && test "$actual" = "$expected" &&
+	   { test "$expected" = pass || grep -Eq "$pattern" "$dir/console.log.diags"; }
+	then
+		echo "ok $nchecks - $name"
+	else
+		echo "not ok $nchecks - $name (parser exit $status, $actual, expected $expected)"
+		cat "$dir/output"
+		if test -f "$dir/console.log.diags"
+		then
+			cat "$dir/console.log.diags"
+		fi
+		nfailed=$((nfailed + 1))
+	fi
+}
+
+check legacy-progress pass < <(stats 106 ''; stats 107 '')
+check legacy-stall fail 'GP HANG' < <(stats 106 ''; stats 106 '')
+check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
+check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
+check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
+
+echo "1..$nchecks"
+test "$nfailed" -eq 0
-- 
2.43.0

