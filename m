Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390927;
	b=RHUo97NNxa2h5U6hxXsQZx3v0k8XfAonrPuRqy1M0JZTu6QL+cnR7ubOnO0keQMWGKms
	 elwjHg0LE7GqAXtqX5YI2POzBaLkNLCEJotTUsPO8Eeg7mLkchXveM8JSGJDMQ8YYQq+s
	 p8tqAIoDbbNfVoTTtP2t+4VOi2khx7VJUzJBoIrgcHuXZUnfZ3mVao9DBS0Lbqm2y16Gw
	 nFyT5zWPgFJmXZDB+OxdqQQJOBiUYvFXc23yZL9HJYf2kJrVt/C8h0rcY0e3nQdX4xBEy
	 bAWPqIHclGs3z+T58oqvyqg8Gwl/ISxAgjPbQ7jzoGI7UTR+rhoFx9s2PHHFvvi13cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1YaJT4B2ESU4Y8mxvIewmT33XZJBkGNNKCU121G9Leg=;
	b=WVBfoLn49HdCyHqkWk67eO/nnSnNJXvYn9qvnqxqfMo12DgkfWUyXIdcSRLJIHT9eMmA
	 TasIPZUqxZcEkWDwVSHCzvwimND3d3UnSnqF3sZp0vJYpBpNNomyx5O4LR6mz0JbhXEn+
	 XFY8CIXtkK8ouNspxTUTe/rlmmo/AKep3+zsF5QpAxmaOic1+5XD/ERTwK8WCeDmObXbC
	 cD0KTjfHBCpomZYynQnGkudcA3IWuqeO0EuIz8VHbxQYK3agCrBac42dCQl3/GhdYpLYU
	 EjMqT0MRZzgwMFfVpEGiihTgB++B9+agquUzuMaFYoQchhWb1CTGDt7TeM9K7ZwRfyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yn2Qwe4M;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716E7606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716E7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yn2Qwe4M
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso2447509a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390927; x=1798995727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YaJT4B2ESU4Y8mxvIewmT33XZJBkGNNKCU121G9Leg=;
        b=Yn2Qwe4MQW2pv4Vv3L6+DW3zO99AV2ITRUBYf7j9Ja9arft4opOSPHSvl+8Fu5Rn3S
         YGrSQuDgG65ETr/U+gdcGCNEkmLJNxn3MkmX1/Ft+Oza19hARAs6x5nxOVh2J8K/OtgI
         VXkWyJKpimkJMfo3N5UdpAtHWYbo7wEQgDg1hjSTTPrbwas2/Xle0vEthW7rrAqAWLYR
         FYxwpnRKsRY7V9g1LTS1DDIHeE8/ouu4J6yJU1jF5PgIWGBwuCPvr2XAUWzW6zbQra45
         zF52Y5PqO4bi37jnh698a04uaExP1aj5D3nKBpBDdxFfPCPE20c80g7C73zcF+sq3J/5
         fJzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390927; x=1798995727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1YaJT4B2ESU4Y8mxvIewmT33XZJBkGNNKCU121G9Leg=;
        b=UtZ4tbej1CXDRA7ZlnbGYhFUVTZaoW7/E01tKw4nUYcQUueBncRqwlpYWauMEurEno
         2ZgqK6XR7jrgo9qwpR5APKpQMUOdJDd7DoVaHX0kyKgmn27lEC/nDl93mYXkmYteYwMM
         CPZxS45DBd0UiING24fkRdao2/Op0R2sdwydE+0CVmdf6JaCneQPAhjESFldZ1s6XijZ
         dHwCDSIVpqek8IWih8Rvgm6qRZCNvFUR9naysgmXfTV++qtv+XcN2QYTocdTqiqhZg9C
         QOYRJc/t+XMOyhPkE4h8RFcVeHggtbABfrBuOvMJ6Ps4yW5tytDja2015DpTQSng+mUk
         ip0g==
X-Forwarded-Encrypted: i=1; AL+hErFO/MDytxIx7GGgsai88kS96Qja+ZvXq1/3e0pDXgdgTnDI/BuN6iI4Wo/magoa4ZrMlK/QganalWzwYDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvX5bF3yN9xNwK7uOUSJUcHzXwBVmAJtY7sbm/g+ygYgrkMUHs
	zCKUSOqw1530DXP7CnHD8EPYGS0SD2db8+d1WqmQd0smKYYC9aDqWwNr
X-Gm-Gg: AZFdTZeIhINkEsiOabQu+Yi0VPVO2fGzPqfwG7Dc0X2UPIVeCDcwfr3EQTXGDLvUF5r
	/6D07TyhvGKkDkVc8yfNXXx85JKHG7/Kp5I2IWJxe5Z4PX96FpGO9OpZaek+DspRYDUxlMoJgCL
	f6yMCubmtYOk4D5EqjChZQ8adOlZOff7j32KJVkpI1i1fKQWEJL2TVHi4Tm2G24gid/RCTKIaUa
	900kN4v10y1tUiTzyQ1E1l3sWlOBTmT/cQfjnMmo5R3GOBuZVClBT0mcYV7R0kSvDZcdPZe1ezm
	0WQCkiTW7bu2ZDc8tk7Dc8NL7QQiiq+EdWRomu01pXiUJYHZx8MHdZxGoCYCosj1RY6XWjCPmkH
	oJRhkPVrI8h61u5xZ9jFpTnrMt9e+G0ugV61nWnJoRtxdrJ5eIhKelY44IjbpxmKeL1RuPgfWNc
	ILtJGGRSGSKL7ZXpaiWTlDxQI7qyVedwUfWmQI6cHzpOYlekSPVmLIdYp3BpsRC9Jpm5OjrnGjv
	HEpEBtXCGxcNiqHzIWU57St4UQ6+NaRfFzIiuaO3rCJG1fSUiTx2hjhrTcvOQrauZOgqvHKDY+q
	t5c3iGAqCq7iCSnENhcSL4NL0vKvM7mA+7BSkhyh+oHFLSi7t33if/mdMpvTIEuqTQOMr0CXc00
	kHmVK6d8K6TZNgaF4+jsCC0AaUFhaclfQzHrUydlpf3m84UWQLFumAy7UKJ1AIW8qRDhVR2QMso
	V+rygYabzVnes=
X-Received: by 2002:a17:90b:55cb:b0:3b9:6981:a244 with SMTP id 98e67ed59e1d1-3bbbbbcab1emr13580437a91.62.1798390926620;
        Sun, 27 Dec 2026 09:02:06 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.02.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:02:05 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 09/14] rcutorture: Require a single successful hazptrtorture verdict
Date: Mon, 28 Dec 2026 01:01:02 +0800
Message-ID: <a837215d0af56958931a9411e71fd89102e5bbd3.1798390398.git.kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798390398.git.kunwu.chan@gmail.com>
References: <cover.1798390398.git.kunwu.chan@gmail.com>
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

A stray SUCCESS line can make a hazptr run pass without a verdict.
Two concatenated consoles can also hide which run succeeded.

Require exactly one end-of-test line from hazptr or hazptr-stack
and check that it reports SUCCESS.  Allow the printk priority,
timestamp and caller fields.  Print a summary on failure so
torture.sh reports it.

Fixes: 7fe384584d73 ("torture: Add a hazptrtorture.c torture test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
In patch 11/28 of my November series [1], hazptr.sh checked the
guest verdict.  This patch moves that check to parse-console.sh
and also rejects duplicate verdicts.

[1] https://lore.kernel.org/r/20261104165504.2430480-12-kunwu.chan@gmail.com

 .../selftests/rcutorture/bin/parse-console.sh | 47 ++++++++++++++++---
 1 file changed, 41 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index 8431eb509aba..063b3a00f18c 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -33,9 +33,38 @@ then
 fi
 cat /dev/null > $file.diags
 
+test_succeeded ()
+{
+	if test "$TORTURE_SUITE" != hazptr
+	then
+		grep -q SUCCESS "$1"
+		return
+	fi
+	# Accept a single hazptr result. Strip printk fields as in kvm-recheck-nmi.sh.
+	LC_ALL=C awk '
+	{
+		sub(/\r$/, "")
+		sub(/^<[0-9]+>/, "")
+		sub(/^\[[[:space:]]*[0-9]+\.[0-9]+\][[:space:]]*/, "")
+		sub(/^\[[[:space:]]*[CT][0-9]+\][[:space:]]*/, "")
+	}
+	/^hazptr(-stack)?-torture:--- End of test: / {
+		results++
+		ok = /^hazptr(-stack)?-torture:--- End of test: SUCCESS:([[:space:]]|$)/
+	}
+	END { exit !(results == 1 && ok) }
+	' "$1"
+}
+
 # Check for proper termination, except for rcuscale and refscale.
 if test "$TORTURE_SUITE" != rcuscale && test "$TORTURE_SUITE" != refscale
 then
+	summary_prefix=
+	if test "$TORTURE_SUITE" = hazptr
+	then
+		summary_prefix='Summary: '
+	fi
+
 	# check for abject failure
 
 	if grep -q FAILURE $file || grep -q -e '-torture.*!!!' $file
@@ -60,7 +89,7 @@ then
 			if (normalexit)
 				print sum " instances"
 		}'`
-		print_bug $title FAILURE, $nerrs
+		print_bug "$summary_prefix$title" FAILURE, $nerrs
 		exit
 	fi
 
@@ -133,25 +162,31 @@ then
 		}
 		}' > "$T/seq"
 
-	if grep -q SUCCESS $file
+	if test_succeeded "$file"
 	then
 		if test -s "$T/seq"
 		then
-			print_warning $title `cat "$T/seq"`
+			print_warning "$summary_prefix$title" `cat "$T/seq"`
 			echo "   " $file
 			exit 2
 		fi
 	else
 		if grep -q "_HOTPLUG:" $file
 		then
-			print_warning HOTPLUG FAILURES $title `cat "$T/seq"`
+			print_warning "${summary_prefix}HOTPLUG FAILURES" $title `cat "$T/seq"`
 			echo "   " $file
 			exit 3
+		elif test "$TORTURE_SUITE" = hazptr
+		then
+			echo "Summary: $title expected exactly one successful hazptr verdict"
+		else
+			versions=$(grep --binary-files=text 'ver:' "$file" | wc -l)
+			printf '%s no success message, %s successful version messages\n' \
+				"$title" "$versions"
 		fi
-		echo $title no success message, `grep --binary-files=text 'ver:' $file | wc -l` successful version messages
 		if test -s "$T/seq"
 		then
-			print_warning $title `cat "$T/seq"`
+			print_warning "$summary_prefix$title" `cat "$T/seq"`
 		fi
 	fi
 fi | tee -a $file.diags
-- 
2.43.0

