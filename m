Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997481;
	b=HfsNU7BYeXbZsoHXuLEPdJVEnMJw+cEZGzd82okJObGAELLsfqfpjc01it6+IVC5xh8f
	 4HxJu3eov1aHgvb+PLvypEQv/Ib9Lo59QmoPOdmiv+wAkXd4bfS7B2sBnKjHTwy1dlU/S
	 2S+8hgt/ONeUmA+9nm8Tnce+FOmoRuLtOa8LZNyxTBnO6lcmJV47uGeB78m6QkiijzRJW
	 HHg4XGXvvyMPDU62JYnm9Lzek9TVKIcsixzvMDQBzD3n6nPQgO7llVuwPyM89dAEesN4K
	 fwyU5zSpQwIqrFEa/3TDSYiH/bBEGqyotB9A77NfmRgnPqIu0B1NSp/DLLdbpAqnUyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B6IsB26nhsNtpeLlgU42KmhxPfOEIF/oI0jO1K0MW0Q=;
	b=L4wz/axEc7N8X2iVRWdZ7RaKfzHcXpQ2bWXQux2GSfTZHvbpVVhLq4+sABLdezK03Qku
	 XxYV7Q691T9W+08JApqeDU1NsIgQMMpf87e5hRFnIPOrBYgWy5XOV4fPns6EsMlY1mvtW
	 5MVQG8uwPdVTFikl/waM6f+e/imBbv//4gUNBaGpF4LB3QeqJEv1RHPan2BeWqBCoNT6Z
	 cTnoWb+WRk6fv/2vHp9RFdnbf5K0hqi3XrMoKE7Df+14UTwMjg/V48sOKlvZ0AhPzuHNO
	 NyerpnphzNbgQZbb5aD561jhpemlw0nGtvHCI1rBYfBXz2Eav+DNxQzjxpjdMWX+pyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0y+lXZp;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A5D606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0y+lXZp
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2004953c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997480; x=1797602280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6IsB26nhsNtpeLlgU42KmhxPfOEIF/oI0jO1K0MW0Q=;
        b=n0y+lXZpoGl4LBYDTDdtLMcHlM7mKCWjI2LQCuxI0IouZe/XWFcAC0/ef4Ksh56BYf
         8zP/V49aCct6QJA0tMvIvWZNGMBKj3gZdujZqTo/3dwM2KH6GsR4yy0rHvZlgjUIMNCu
         UK143fuGaQdBqcOkDaz8tVv3oKsdG73uEdWL7BkpjULVKvXmpjossdeOnnjTi3MVF7rL
         ZPAn4h6prv8IH95uf5hb7DykDOxIPm9Uy7H8gtUJhikgclx+YG03ttmWm+4POuMmK7O3
         PvT8WXNZYbtXQxkyPher7TQnLsw/D4td6RYevv9KmQKNUZqO43Ny1s0IIxnuYgMBlRTw
         +jzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997480; x=1797602280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6IsB26nhsNtpeLlgU42KmhxPfOEIF/oI0jO1K0MW0Q=;
        b=Rs5q/vWUUk5MUBodE99SFWCus7bVw3saIULsxRZxV7VCCQyapStf2AsoOIbW5Cuen7
         H3MTFyctBjU5EOAyG9dGzeDv7AfQAMINYL2BLsYQcHpI8eA4Mixpjv43ojf+Z17WjzPR
         HU2tmeO7CkjqmSXP91Xwe8eNps9D9o1Pa2zikse3obN2Dy2eIqLz5DM4lwOQA0Z0ozMG
         pW6HFnTE0LBzrHGF91VK3YTtsicUoUCBv1PCEkNT4wpKFPgeJMxEfMPlYwwxH8UXTezm
         4Y1hFhlwZ5942Q7PCW3R97+ELbxzi27FKxck7+4HMdqUujIPhpYpyITFdNJoywJ1V1ZW
         IunQ==
X-Forwarded-Encrypted: i=1; AL+hErGxQCy5tuuDerGiaFKDUc38oc3JNg+gOfCl4jK1sDAVNRZowGPxofm1U0oVc5kmEeiNrZsIpMXWLQhFpOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo9Dfdl2oKBHROTQJxQhKEO56wDbTzcslV3QkSuWvcbTOzGsVN
	U+x5UHCkk7qOZ/AXPjBaY78m5ltf721lbypjV/HRyhpswjkHMEZrVlyv
X-Gm-Gg: AZFdTZdhc8hojoD1bGdsVo+ZCdW3NykDF08mw9L5Q846okJAMxoygTbs4+u1IxFOnLM
	NfpITwVuV9B8EAnzxRzsmxZSO5aGnIM4FhiL2G+coylsJn/bB8EWoLIskFZ4lBfiS8VYM/X81Fs
	3xOxkOt4giqjno6dyLzhBv6yWuRL2hJ4PvWJwOtOJ95t4Ij381SK3vyYiedHe6b2WcjxCeBbYKj
	4K+o7epRSbjV859oKFFGjYioj1CrwOF35PnL41FilLg9ccFeymEkH19l3aS0vacF/dFmDLifXDC
	BfEmFABHNOLt0bVvqt+UEaMBeItbbiF1g9IZnMP3rWxDaK+eqPLg745VA50OSJ3MsqMfQXnAQsT
	/kgd+fitxnsem2lWub2m5MqRsJiTeVsbukKiiLCia0f48ERhxVSNLBHtMzgV84HLG4NPm5P8kWj
	IEjpqei8Z2NyZzYPGc6QAB+USw6cN9Oxy8C4w+6IL4tWHUsdRXoanzEFVz7wfMdga/30O44U0SF
	+X+JWZzsBId290nlmuET2PWoUFEdqXLFfO5SwBPcjmsUKr86y+jI8FEx+0xJ1Hgw9R6zxkOaelO
	fio3iYBhU9PG6qGXIHNCqQCc2Vj/e6DpLxXxquWKNJ115A3PGFO5OYDN/I0MMyPeBZiQy8OlNNX
	0Gk5Qm5yb/GqEZbFO0ZjBRA7yJBEZqmgLkrUoj6v6vtc=
X-Received: by 2002:a05:7300:ca1:b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-389e3639548mr2717816eec.23.1796997479516;
        Fri, 11 Dec 2026 05:57:59 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:59 -0800 (PST)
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
Subject: [PATCH v2 13/17] rcutorture: Test NMI coverage result classification
Date: Fri, 11 Dec 2026 21:56:26 +0800
Message-ID: <20261211135630.1294602-14-kunwu.chan@gmail.com>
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

Test the NMI checker against synthetic console logs in readers, calls
and both modes. Cover unexercised paths, readers that
did not sample an object, too-old object samples and callback counts
that disagree after cleanup.

Stop if the test cannot write a fixture or open its output file.
Either failure can otherwise look like an expected checker failure.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2
  - Abort if writing a fixture or opening the checker output fails.

 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
new file mode 100755
index 0000000000000..aff3765ab25c7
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
+t="$(mktemp -d "${TMPDIR-/tmp}/kvm-recheck-nmi-test.XXXXXX")" || exit 1
+trap 'rm -rf "$t"' EXIT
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

