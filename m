Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278573;
	b=qQedK12NDEussYDEJ6lT7zPvYX/0kXsAmVChTccviU8plwwOGqikEE5h6daxQTp/2OvI
	 gcFBTCfsTERerTafdn+gbK87Z8NGOufCikU0n995Ag0v4eg+OqeweQ+H+7kEHqTfKk0Kc
	 eNYu7f9gTkXVl/DPZmf+go/EJ7L5AXMCT0+1xl2VsBEqMLVCtnfC8+9sKj2rlMg715ORt
	 yEa9SfpuUuZfxMZrd5Vm+o/tgL6KP014EKXE//RgYKRELz24Zh5OqvwQ4kIdyWi9NrLVg
	 MbVwoCAhiJnNA+c+l1ZeuXKK/ypB8yb7DsKWo2whsLC9yViXyRwKry4g3a6wbWQH8zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
	b=r+uM48pgNekYxM36ireSSEYmxdnmpK8ilm2CymFP91A2ayoTsDCOo6/+0+ssovKkfa2D
	 rtw+wQGR3KuU4CORhwxPen0gcgB9q8Xqwr93OWcU0ZY7DLyEUcN+Njo8QjUSDKlxaei3I
	 3US5KqDFqKVsgS3PKrbIKuM20E2GTnv8XD880TTERYAOoNMQZG2oYyjk5sh/alhflyUCz
	 4+48Ige839Rb6yqxpBeA/fYQ6Oc8cat0LASLIYx4sZG98+6rbdUrJHiCPoPf+uBRrFtvJ
	 w2C3oQQjs88hcw6+CinuQ6HRKbYgqjupnPX+1Erh0SYIAtaWsj2EUC3EOvscHrNxDxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q9+hA/PQ";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557C0606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9+hA/PQ
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f743644693so23521845ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278573; x=1798883373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
        b=Q9+hA/PQ8EqtON77ootE4HWa1pbOYMlYC58WrStv1vTW4lW8/rzTxxLSw+6thZBT4p
         +Sms3BTfeZrJMYUtUiWOSLuNc/Q1dlJhwf+MtoF94N2eGQnb7wo/gaJMbC3rWH2nksG5
         mXV+NXxUQUwdIHzZAGjQxtlAlh+/KX8/Adnl/VWukb2gUHNCmmVcu6RFXV+d2piqVa0S
         d/+y/5vP3DgRq0bNV0M0SEEp3FQY1GQHe4T/nL/y+XmdxoAVJ1VptYKe/8zuoOF25M7K
         0vfD1ZezBVvIosz/NJVMyQkLe6SLJ2M2U8ul0a+OGf+NcoznNJQeGcblTouHUdlCm4QU
         E+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278573; x=1798883373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
        b=qAAfuL+bPbeBeiS5wrG/gTCxu/0i7AUwlG+T+rDjYc9rzTHNwQ/fUyUNwf4/ff2FWN
         RO6F6ndJpRPdss2DbcGbf6xlIfUos9jVAd/7WeYCeuvy3vevVOCZC+/yo8uAdKlJ797M
         89mxOIIf+m/UsnDGCSsJGcH7UFEgfm1ip+iHyoia2ELpx8lxoKWO8HORQABEpWFsUGWv
         vEEyh9vfiDwnobVmEAtEq7n9kLjCOBLja0iKLT8+5zRpiu+lOaJOjAOesmQfeflJ/OKw
         CMjqiQFvw+eT5Rw2H1ItuBA0qS4SwT4ghs2T2r7WRopU43/CNkVC7CGJEY5gdI5cglWa
         k9ng==
X-Forwarded-Encrypted: i=1; AL+hErHdfjxaTkfTV6RWYqf9gop25h8giKTbcH4krdTdctacSnCXITRfdqG6ojxuhhz4OyCJDgn3iNf7GiLww0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJWyLDPyE+R4eyk8+KyUbXt7EIXMBCjN57SBO1I3X5uZYp4OZl
	2iRqFxfXjC6wzOxV39w0IFF/E31da4TDBKAa0S/Cor7Me/F5+l5eJzTc
X-Gm-Gg: AZFdTZfRVVJw9mO5T7DMhlCv1C7yjho+myeBu7Hl0qUz1urAruc4MArhMzd1F/M00/d
	jf+3oV4ci0LaYVkxuwsKIcD5nibj+WgdlCo56o01n3hp4bakVlJUrWyq6MxwtxC3UfCGsBjqeSs
	fZy5klIB++NgS0gwk0KIFmbw52yPFLeQ5jr4RBhjBxJJJHQmqsuSmfYTlCLUijtsoxsR4CLt65w
	T6Yj916tfIuQENeAg8nQSjKS2vYA5L2xu3xnfqiGVd6eSfQmVSxw08vD2ckf/h8EJM38Yoip1Va
	llvQuaWQHBrAVLya5LcCcTcDL7aL0OGHy4FOocXC0gzwnrRfG9hMK52h2hdVsDQBdD9oNqVN7Gm
	XG8QDkadbQ9R5OJC+wmgTvuTm8+BAadDmpa1/Z3nU4NYXgY0tgtgUwlNWuNH7hL4TgzvRfFRfwW
	EPY0R8ApzNUUOmGovLnY2VvJ5JZE8fwcYNtFxdXAd9PbO/eJ7FbIaHt3FMIrF9FQUx24Ex3La+W
	Zx5E8mxZxttX+QOfewXCApxvI9q0EyEWP9l2/EDVdCCZ15XpNNbHtlXnHRJL6vDHRnIcrQa0dIY
	1fR0vSFDYEphWdOkzePYwtUPF5/0WpsR1etq7qi+JV+kj7f4M5qVTdoJ67WikRuWETQP1Fr/Wi6
	nE03oVsYz1+fwYzgJ4uSv81zJ+zrMDJt2fv2JzIeGpeE0gSKii1vYPADrkgOgLMiD
X-Received: by 2002:a17:902:f687:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f7720fd602mr121862705ad.8.1798278572669;
        Sat, 26 Dec 2026 01:49:32 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:32 -0800 (PST)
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
Subject: [PATCH v3 13/17] rcutorture: Test NMI coverage result classification
Date: Sat, 26 Dec 2026 17:48:01 +0800
Message-ID: <20261226094805.1081268-11-kunwu.chan@gmail.com>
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

Test the NMI checker against synthetic console logs in readers, calls
and both modes. Cover unexercised paths, readers that
did not sample an object, too-old object samples and callback counts
that disagree after cleanup.

Stop if the test cannot write a fixture or open its output file.
Either failure can otherwise look like an expected checker failure.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Handle an empty TMPDIR or one starting with a dash, matching the
    writer-progress selftest.

Changes in v2
  - Abort if writing a fixture or opening the checker output fails.

 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
new file mode 100755
index 0000000000000..6d170bd64e096
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -0,0 +1,83 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Run the NMI coverage checker against synthetic console logs.
+# Usage: kvm-recheck-nmi-test.sh
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+bindir="$(dirname "$0")"
+t="$(mktemp -d -- "${TMPDIR:-/tmp}/kvm-recheck-nmi-test.XXXXXX")" || exit 1
+trap 'rm -rf -- "$t"' EXIT
+nfailed=0
+ntested=0
+
+check () {
+	local name="$1" expected="$2" mode="$3" actual output_fd
+	ntested=$((ntested + 1))
+	cat > "$t/console.log" || exit 1
+	exec {output_fd}> "$t/output" || exit 1
+	bash "$bindir/kvm-recheck-nmi.sh" "$t" "$mode" >&"$output_fd" 2>&1
+	actual=$?
+	exec {output_fd}>&-
+	if test "$actual" -ne "$expected"
+	then
+		echo "FAIL: $name returned $actual, expected $expected"
+		cat "$t/output"
+		nfailed=$((nfailed + 1))
+	fi
+}
+
+check covered 0 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check no-nmi 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check callbacks-only-not-readers 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check readers-only-not-callbacks 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check no-object-sample 4 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=0 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check readers-only 0 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check callbacks-only 0 calls <<'EOF'
+rcu-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=2
+rcu-torture:--- End of test: SUCCESS
+EOF
+check too-old 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=1 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check too-old-in-calls-mode 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=1 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-callback 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-callback-without-readers 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+check excess-callback 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+
+if test "$nfailed" -ne 0
+then
+	exit 1
+fi
+echo "PASS: $ntested NMI coverage checker cases"
-- 
2.43.0
