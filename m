Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141954;
	b=sXb8Sdd5LBosAkoULvbRvelCFvGzYeDfiTrAVLfOYd5NpioB2ggEyPnvaHS/pL3bC26j
	 Yj2P0rV/oqE7EOl9etiMZsi6uqyALczs+qhN5Q77nr92OSR1uSytZs8qOAttZ/MA3FLbI
	 jJMFthQcdUZslYZziogI9NsxcZbqPYCapjtOyifEivY0lA8W7aYSjEIV4dPhuCiBUeZ7+
	 v+0U2pmmj875cW868l6XeWx5tJBp8EL1dJoXsLD+vHES28uy0hFwubaJu7bttUdUFCNUb
	 JtxpdT134sC0np0MC3bMZhxCyVVSUNUQ5MAlVPOMMsNOAPpQxH3AbBgwZ15I7KLcQvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QotMga/74Dui0IqxP8zRpV0+J2FOWgg7ARHmF8nRGTk=;
	b=HiKHDuzDFuPzSE8jTyq+fnQj8w7ht3a8QhHQgMFwT2VWW6STPoMXROw8byrR7DWgxetS
	 f32qI1xjNLC48qBPltUNNwp5SO3D/phluoL9DXDjDVQ3CvT5d5ApS5fMHD78Huep2ejER
	 MCE+yLJPwrfybCghnDOccoT5Nk5UyjouvdqZOPJcKmR/qz4Ma+EnxK8/KM8HPq7raUxQr
	 QQ+T7IUhCXoZebGmAxNZCFtrG/gkDUuWf5WtBVEEChj7c4u+xuMZnv0KoSLZd0b5JQhOt
	 boRqjtVVixQIbDOb0SYXd/mkdN2a41aI+nwfrGXZYag04pZOSyvnnIr3t6ZjJsA10ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOqTrhJJ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E943260A2614
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E943260A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOqTrhJJ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38190551625so22415125eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141953; x=1796746753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QotMga/74Dui0IqxP8zRpV0+J2FOWgg7ARHmF8nRGTk=;
        b=EOqTrhJJUyaZVeZSarZXjrf50sSvgQrybSUDdKqKbCfB9Amw9WFMxbAQ96cGcedw1I
         RqgMJYpTr60bd3CHYS3KarWCTbZjOefz202xtQZBiOcTV9w/5u+SXIPh0fddJn3Yk/mZ
         cAN8hwvQ7sOylXpKyjNoTBB6YWKteK+heWcwdMnSn+xNIS8OcmTVx6qAmI9eTV4iqU2T
         51cahnrL3jERKyiQaAcLZQSy8NRr2zlEwF7K3+n0kbsxqyR/Yrz92owRU0NDLy1H26PQ
         gJm+IiZHUzpkeeweTpzuIu7B8SfUxlLZHdLDrcANzr44OSnjB1lQSvI6DmS0USvHurqJ
         T/yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141953; x=1796746753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QotMga/74Dui0IqxP8zRpV0+J2FOWgg7ARHmF8nRGTk=;
        b=Bo+bkDHQCoGFO2eAeFHT7C6ibjxheaDvD/DP25xYg8w68ykJsRH+Ao8V6PJaoIDbN3
         vHezuVyXlmBkppRUtA2rPb+9I/MzHCmyveq1VwdAoMZwN9wrrVmcitZtX13dLtYO5RBy
         vut1o0I468TcbpgLia7n09QhxAT3xEnh2qyNjVzOYDy5J2AxYxO31GvXED8Pdb/Bndw3
         40s7dM/69WouV3SM/2ZysqtFV1Pc3pxI7+DXjJjJ+XoKL15afljNI8hl8oRPbtu2/WYj
         OfyImKvPIyY36Mfj3wJzylR198W1Y8sLYRvpVz5NIw5TgfXRDN7LNubIK/BSZNEUD6Ew
         Hg/g==
X-Forwarded-Encrypted: i=1; AL+hErE4+4VT9H30RJg1pzhHj7ajnErQRnPnwpE7K4byRjKHEodmvY18ZO6NrJHSgzt2dfmBg/jCed4pmKZD8Mo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FJy56qOa7EgOzHv5+6Re+Hlp+2V0A5xmNH5B6Wy6IS2Pt+KzP
	1ukkTAlUmvgEioR9hkoQP3WVwbQIbws4fhUpD1F7ZJsvwuxt2uTOBFs7
X-Gm-Gg: AZFdTZd5tO7a3kDQPHYQ7Fo0gMIpEuHnLSSstWrEwXxVjijYZTJCOwaOcCw7z4fZsA7
	UgyrtXEy93WK6TCmVwu+JtDCBs6di/ToEQuRW3OoFH5j5x1504+029N4zc0hWCkt+TcmPhSOh6W
	idS6Vb7GGJMix9JqDaUIwJ4WEAzPNWVGWcQeVNGpjj7ENXD17FXQUyB0o8vMHCSKcJu1eE6sJlP
	SGdz1o1NtcaIui6AARSg1w5wQ/Mn80eCzjvo/8UuQXK/zB/rxVrQ9Xfi4p0M++/PhxsBbGWJga4
	76/1C4Nov8to8QnNWoz8kX1iAjGFMZ8sMU0YyjyNj3jqQIav9eRZwOem+zWkXCxXQ2PZ4XewwDX
	NIvzwQ4OWBA46SpqE9JDM6Y90UtS5jIytSBztQMtr6utSPF8mdMkFRdd9axFso1iGdyOYSk3fWP
	2gL2NJiuAEQPkpIHJ3pUnvTted6jeJJvtSeQjOFki56gA4AEqV8Jxgvow4zbzvjq7duzu/Gnjs2
	i2goi3PuK4iE7Xwfq0/rY4etr3mbwUQbFLZbUfVYo0eZybGi844g4r+D2SN1HhFl48S5dh5D27H
	9CgKI8pOGPbqYoUWLIpTywOZkNmXsE0IqKyycRavh6jYcK6I/UgbR0cRxnmG9vUlgjqAVbEjk3x
	aW4cibkI=
X-Received: by 2002:a05:7300:2301:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-3856c0c9403mr53237292eec.1.1796141952505;
        Tue, 01 Dec 2026 08:19:12 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:12 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 05/17] rcutorture: Add selftests for console writer progress
Date: Wed,  2 Dec 2026 00:18:03 +0800
Message-ID: <20261201161815.1637481-6-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Cover legacy writer-progress detection in parse-console.sh before
changing how it compares or interprets counters.

Require each parser invocation to exit successfully, then check the
diagnostic generated for that case.  Clear any previous diagnostic so a
reused result directory cannot supply a stale expected failure.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../bin/parse-console-progress-test.sh        | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
new file mode 100755
index 000000000000..bc51b598291c
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -0,0 +1,72 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Check writer progress through parse-console.sh and its diagnostic files.
+# Usage: parse-console-progress-test.sh [parse-console.sh [result-directory]]
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+set -u
+
+bindir="$(cd -- "$(dirname -- "$0")" && pwd)"
+parser="${1:-$bindir/parse-console.sh}"
+if test "$#" -gt 1
+then
+	t="$2"
+	mkdir -p "$t"
+else
+	t="$(mktemp -d "${TMPDIR-/tmp}/parse-console-progress-test.XXXXXX")" || exit 1
+	trap 'rm -rf "$t"' EXIT
+fi
+mkdir -p "$t/tmp"
+t="$(cd -- "$t" && pwd)"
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
+	local dir="$t/$name"
+
+	mkdir -p "$dir"
+	cat > "$dir/console.log"
+	printf 'srcud-torture: End of test: SUCCESS\n' >> "$dir/console.log"
+	rm -f -- "$dir/console.log.diags" || exit 1
+	# The parser reports these console failures through its diagnostics.
+	TORTURE_SUITE=rcu LC_ALL=C TMPDIR="$t/tmp" PATH="$bindir:$PATH" \
+		bash "$parser" "$dir/console.log" "$name" > "$dir/output" 2>&1
+	status=$?
+	printf '%s\n' "$status" > "$dir/exit-status"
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

