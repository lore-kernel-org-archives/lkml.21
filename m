Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142010;
	b=szMkSIDM3aNColP2MbExZERWi5/LZnVKKD31Sb/1jgxY851BUn3UnwPl1A0Y0QVdsyrN
	 kVXjhpPDx5FpdT2OpQrMavvYHle91FKOhd50iO6mpBeBuLQBgoSSwPfBGVTqPEJJ+MZwb
	 JH8kcwDvVcrHIDk21fDsDBsJgzlJCmrzRCMqoWOhwIMt2qCV5p93dp/xs+sAH4S/fH6Hb
	 Eu0lTqDo8zEQUAhqicwBQq9b/hfZucCgPEBfhu+J6zWkc1JBe70cxNz0RwNWRtkBk9zm2
	 YkDR6GEborflW5iBzEdBfAJYZRBcXKbwBO8lPmY6GuZfNDztKpkxHz1Cl30F0QDiCDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rjf4EIQS3I1smBYbdD3d1MzeO+B6NmavzNqsovLlrDw=;
	b=ZaVdZWFd2jKHZLJqqWMEKl2sFrw47F4h7+FAY5c9FV/2XNNJgm9VAy760ZuwOKj0lYhh
	 S9HbsqdIapl+FlnvbxT+zgmokEtlAPliwB6wfIDi4xFDY55HpWj7/kbPGUeNviPhkYI2b
	 tWOMsJgNt5aRj3SalVQXHFIGwseZYJedqQ6awewiyixVdvyo+SrqkXWkMfy+eVlaY9/zy
	 za69ADBXjiG+SpB8K9Hso2CYuIJhpHpUGRVqZUbqMCEc8XDjVfNDo3G+sCRplnOYKuazK
	 Okra0vmDSUoWICWCo294fFcG0+Edz27jMBzYagviz32uNbO6HevlCHzji5ipVRXuJ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT4PYsMa;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09827606A684
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09827606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT4PYsMa
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso16583469eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142009; x=1796746809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rjf4EIQS3I1smBYbdD3d1MzeO+B6NmavzNqsovLlrDw=;
        b=AT4PYsMaDmB/m5U6nBrba7KDXzjPtPsgruX9buvh5YMKgvZWYi+Oqn4L4Xmjn9RIMP
         i4OPEb1LdFQ2MEi0iduL/RCA8dzcu9I2SrkXhfyuKrFm1ui5Fg5uxkKTp9QunbC36xmw
         afpmectaLYmvADa+KjKQmlyPXguRsYSv5mO8JgrWEuSB0GxGPGs8CALvsx90MpQwLXvR
         fl1USG/KkhSjQp1VxxFqbiCm3hrFkZI874X5Xx4U9m1/myazyxL6+29Az3fyoPY/hRqK
         6djfyNig+XqIIUhOryBzK1GDmxw45C8nIGpxuz3FNjZQavs0eYx6cz1O+ekQOLf2qxYS
         aQ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142009; x=1796746809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rjf4EIQS3I1smBYbdD3d1MzeO+B6NmavzNqsovLlrDw=;
        b=DxSNGyy1xE4dYgu4zyvFR42qfQFfbrdKm5RAc2oYX44Ku+dNoViFh8Tsto3N1XlM6+
         Y+1ch9QENcWLcn4/iRDf/kqvaMY7vB/7Jp2xDD/XO1qL0yli9nPDdz8FjLVkesYNRX4S
         5V4H0z0pw3UFNq+GM4b9W5WAk23lHk0o9eM1JfpTwJyaII2YUcOKWfcAbs5800c3qBqR
         asM+Dd1nDjFbYQU2ql66nMlWoYTkZ0P3VQSOzYU9KI7/hgPAedANtRbMhwgMZRfjGViJ
         qOcMOODlCrR/njd3Vh0vUSpHyk4yBN3j6Rv4KbsL6SvYxwOVe2uQHylY0injoIUTxn1E
         jZyQ==
X-Forwarded-Encrypted: i=1; AL+hErET++1SV8iJb4fERYaeWTz2O8WJHLFgcWwgQXZO4T1imCmO9gEFbdYBTcYqG7SWg/7RltAbq5JXDeS9SKM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9atQ57nMBPczNp9w81qSA7R6JAnv+Q0hgD8iU9dhT/2dg+aCRp
	b2Sn3BvXTkk84um+8ofbeW+puetic3hO3QIXfuAI3YBiHt1/prmJOJQD
X-Gm-Gg: AZFdTZd3rOuaNaaBurvWIQdFLnZre6Hgj+NXqiZjye7CQQU9r1YNxPzBNRj55CEWtlv
	fc3qjaIHvnv+PARZjeJ2WPLZQO6Y5GMjm5J+daG+B4eRJAa2DWlspGuzrG7DXQg3+H7/Zx9a9MS
	bgoPTTdRYnSGhV0yL2CPVpABSTz8mtAxkrOPzEYx6iLPdApvdOhuht8Ats/xeZWzpifH6n7NAYf
	+hxWRyliYPE15CQCsIrt6R0570/EGNhduCkunrXMxDd1JI3JgH0SGw9MUJVblwhzgOVVZzgebyD
	/Llu3GqxLkaseClYjilPoBmzA8wL8/fBgNtzkSSi5Yx2kH+bRUz89GkMJjonQ3k9APQE5EwFEEI
	ZNpKg4EbrtsrBtQMm9AOR0VH0DUa76YWG4tlRQgThHdAvVhlSEZeuYSWwKBcahdubT6WBaXB4z6
	DmgC5GaandLyx0GQ1XnieJcH/90Gi8tQ4/5lajKt1pzYkT3SrnjRRhhJhdlIx9jYJ9TMEhk0r61
	3ckiqvIeG4hSI9Ml0F+t1p7jB1tvLUjFik36VRjXRqePU9iKvvC+AeEmnoQ5HWbMW0gIyzr2D7Q
	XMPOqUJGw9z71xsdFUEmlw8sh/x+ekS80dXXmmvAneH1MCPe/uRUCPkrkQvUkNtnlgNPvOUU/aQ
	yK8we2rI=
X-Received: by 2002:a05:7301:619a:10b0:387:1743:6bb7 with SMTP id 5a478bee46e88-387174371d0mr4525207eec.41.1796142008509;
        Tue, 01 Dec 2026 08:20:08 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:08 -0800 (PST)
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
Subject: [PATCH 13/17] rcutorture: Test NMI coverage result classification
Date: Wed,  2 Dec 2026 00:18:11 +0800
Message-ID: <20261201161815.1637481-14-kunwu.chan@gmail.com>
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

Verify the NMI checker in readers, calls and both modes.  Cover
unexercised paths, readers that did not sample an object, too-old object
samples and callback counts that disagree after cleanup.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
new file mode 100755
index 000000000000..5a3acea8c60b
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -0,0 +1,80 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Exercise the NMI coverage checker, including untested and broken cases.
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
+	local name="$1" expected="$2" mode="$3" actual
+	ntested=$((ntested + 1))
+	cat > "$t/console.log"
+	bash "$bindir/kvm-recheck-nmi.sh" "$t" "$mode" > "$t/output" 2>&1
+	actual=$?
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

