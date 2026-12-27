Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391739;
	b=cyDpHVWL7xVYQkH0D6y9tV0Qm0n0hwcW67JvqXDuJDWZ51mY9M9Jv4//pTAQXykzCfCe
	 eHV3cZ1gbbHvvGWG2R+DT2hyv0lJQnS7iONmx2UKU+jH0QOs1YzjGbvsc0chTSfGMWK7C
	 3eYZ/scws0pNP3zHAghiXwtQ6YBHVX1icdShKRz+pA0NKE9+WyETM5txh/iIvmLGPRVGJ
	 PpX48+PO5+jPRUHR7/OLaEj3cVhW6jIZyuG0CiVqJ+og+jUmxQhWvBfTH8sI1xEwr4tc5
	 kDuxM8TgC/AQdRrEMjWc00FTl36UnQCAr/U4XjQpmX/smEbuzbnnvNAuxxoXiK3DAug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pAjjsmt1bZ2ap7Y2kSx6aLaO5Gx3/XTiWW+U1zKQgDs=;
	b=QliLGCedLV82HkTnL3CSeSBzzSB6+JEr08uaTc/JRNW+kx7zRZxGD9lu5fB4fK5d6yni
	 h2DAs0MeHWg6Vzt3ajJDP7XBwyDagc/DSkU9v2yzz4BdHY2Cd/ntHMELc5rDbME57oIn+
	 9My6tmjGkPnok7nckjd8K88uL+bIXi42RG8dXhh6jAeDNzLl3gYmSNAL7B/hldcB5vJOE
	 KglFy6vUA7TYO/6BaZ1hw6EAHz3lRpVUq17TVK1Zpw3cVzq3p6CLM4pc7UTAdVNrDXiNy
	 DTXkiDNBb/aUIUaZaPHawhMTJ29AjhiI7g9hqQceCh2gXhv6iCptqZfGnwq3+9ZKJBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bupBw50l;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7802E606A33D
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7802E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bupBw50l
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so597929eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391738; x=1798996538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pAjjsmt1bZ2ap7Y2kSx6aLaO5Gx3/XTiWW+U1zKQgDs=;
        b=bupBw50lRiaZV4lXu5HuFIJZNjavLFVvA9tD+PbNYmLECXQQu96kz0KpmE0/Uf22Hi
         h7z5UocqFR4IB+RKkI7ijfAylBCADOy2mw5oNcczUwJfx5zbI1daJatsmkTFQfs7OOzu
         ZEn+z7vFp4i7mzv7TVFr5L2o2xrRFVOba+ofJ53qp7dALGTTfFfr9yN9ikeEs9jteMd8
         3fHaHjlLNAKkHU165AQOoZyPBL5hO3NaABwV/KElLw8OlrA0koNheDFgE6X+z15rNZg0
         rr524xnadwte+vJ16L6AL61GAPGsoWHxcaflWmuVS5c/gpEYjaj5rTObf3bpkGIRfoNT
         YnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391738; x=1798996538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pAjjsmt1bZ2ap7Y2kSx6aLaO5Gx3/XTiWW+U1zKQgDs=;
        b=AZDT4pjVy0CEuqXBhmMQ10JVRuETw9cM+9xytS+PzhEej1JwmLcIYvblEoTPfOp61h
         T3VS+7JmCenbOS6Fyy1MhlbYG2zjx8PBGQPdSf9ym0GaTVT6jv9nIzZCB8x3umZTRp5l
         fsUWGm+gFhlK8IQ1a06rVzyeDO7Q1Cnxpy532vRMJyTPggAxYNPPeq1A57LDVUJW3RWV
         t9u3UYUhKQL8dKhEeVc4CANdGPui/eToEJ7AI8e+Z10ZCgQRC2Kea63Df5bWb+ZSFyTh
         FVB6Mm32mDVwoCzCEJtFiodXmboc+CcQaOtUl4xq7lASVzkCdF5BZUrbTHq9Nz8rSI6T
         +P3Q==
X-Forwarded-Encrypted: i=1; AL+hErFN1KudihI42Xfbf8ZlcFTmh4Hkr2mi1LNOudYaeT+lb7on+L13+7RxgC5QukwSZUY8xDxj60MN/dyui7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLtMDEmbsmqOIgeBeonzDLngs1dA2oxPuzXd7EPGPvD/36MyVM
	U7G6KU7U+Efp84BYeuXAbNoL2ae2whd4nx2jlAooz79BmLUy/9SjrIe8
X-Gm-Gg: AZFdTZecFMXLqGnpYkOAdzPdEbjVygVAO9O//txiE1WmW/TAh5Drc7IsEsWhT2RdIxg
	5cBKKWtJM9QKEEnFph2SLxH5qFYel7J4i1zzknH28n/ASg3fi/DL4i68FolPyjDJ0B0IiztgJ3a
	YAZSlctWH/Iwgxm/NlsvACKMffUofphSj4sG8bzBzooUR96LIx00RQpvfRarwsZ5f5RQE1Sn5eN
	BjMRx+C8NdFWTKntN6vxN7+4MuErSllPw0YoE4dia8yZS2gE4Oi6VWKdLOCdqWGkNoah/dA/Hjb
	bGDj+Fn0ArsNN546cT9hOhHAFdVxjvJXK7RBmF9s7f20nSUer2hFNwCyPsEShYwTbbW82B3EzQs
	BQRbkkydxXlmUix/8u92WQavHNyO7zclfiao2RPmi7YYM4TxWp1yb/ZaHj0J72ku8T9YQlPgXr4
	2HjY6EKkFeCCiTnG+NvLb0KapXgRch3WiMvRFRPZwrFw4sK9iq5pPt4jcIqxMz94o4tPNG0STyl
	ejeOvOnUaLmQBvCNQSHRsyr/n9HcogHXi+8F/Q9k+OoHmkm53UxllXhPRF2SqGVMs8RXb2bhTfk
	Ue7dyoa8o/U7LSUwRBzLRZgZq3wc6C5k7EFCj6gLiFDrg6EHnpfrNnFPOH8MJwiFa8pvZHByR3I
	WNJTPBv0gWZl8MRSZBgCTKQRv0IEH6IDtZA2hTezV33vKLvQEVUeohG+uYDqHklLpnQ==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr28156549eec.27.1798391738359;
        Sun, 27 Dec 2026 09:15:38 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm16920703eec.19.2026.12.27.09.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:15:38 -0800 (PST)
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
Subject: [PATCH 12/14] rcutorture: Report failures to write console diagnostics
Date: Mon, 28 Dec 2026 01:15:14 +0800
Message-ID: <c50b585625c28165d7c49d16e0bdbb69bddef614.1798390398.git.kunwu.chan@gmail.com>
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

When the filesystem fills up, parse-console.sh can lose a warning
before it reaches console.log.diags.  Recheck then reports success.

Check writes to the scratch files and the final diagnostics.  Count
a parser failure even if there is no diagnostics file to read.

Fixes: 63b29eaed6f5 ("torture: Make kvm-find-errors.sh and kvm-recheck.sh provide exit status")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/kvm-recheck.sh   |  6 +++++-
 .../selftests/rcutorture/bin/parse-console.sh | 19 +++++++++++--------
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
index 10456ef54d7b..645194bfbff1 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
@@ -226,7 +226,11 @@ do
 			then
 				cat $i/Make.oldconfig.err
 			fi
-			parse-console.sh $i/console.log $configfile
+			if ! parse-console.sh "$i/console.log" "$configfile"
+			then
+				print_bug "Summary: $configfile failed to check console"
+				parseerrors=$((parseerrors + 1))
+			fi
 			if test -r $i/Warnings
 			then
 				cat $i/Warnings
diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index 063b3a00f18c..0f0b17f97b72 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -31,7 +31,7 @@ if grep -Pq '\x00' < $file
 then
 	print_warning Console output contains nul bytes, old qemu still running?
 fi
-cat /dev/null > $file.diags
+: > "$file.diags" || exit 1
 
 test_succeeded ()
 {
@@ -160,7 +160,7 @@ then
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
 		}
-		}' > "$T/seq"
+		}' > "$T/seq" || exit 1
 
 	if test_succeeded "$file"
 	then
@@ -168,14 +168,14 @@ then
 		then
 			print_warning "$summary_prefix$title" `cat "$T/seq"`
 			echo "   " $file
-			exit 2
+			exit 0
 		fi
 	else
 		if grep -q "_HOTPLUG:" $file
 		then
 			print_warning "${summary_prefix}HOTPLUG FAILURES" $title `cat "$T/seq"`
 			echo "   " $file
-			exit 3
+			exit 0
 		elif test "$TORTURE_SUITE" = hazptr
 		then
 			echo "Summary: $title expected exactly one successful hazptr verdict"
@@ -189,9 +189,12 @@ then
 			print_warning "$summary_prefix$title" `cat "$T/seq"`
 		fi
 	fi
-fi | tee -a $file.diags
+fi | tee -a "$file.diags" || exit 1
+# Check the writer-progress pipeline as well as tee.
+test "${PIPESTATUS[0]}" -eq 0 || exit 1
 
-console-badness.sh < $file > "$T/diags"
+# grep returns 1 for no matches.  Check the redirections separately.
+{ console-badness.sh || test $? = 1; } < "$file" > "$T/diags" || exit 1
 if test -s "$T/diags"
 then
 	print_warning "Assertion failure in $file $title"
@@ -243,13 +246,13 @@ then
 		summary="$summary  Starves: $n_starves"
 	fi
 	print_warning Summary: $summary
-	cat "$T/diags" >> $file.diags
+	cat "$T/diags" >> $file.diags || exit 1
 fi
 for i in $file.*.diags
 do
 	if test -f "$i"
 	then
-		cat $i >> $file.diags
+		cat $i >> $file.diags || exit 1
 	fi
 done
 if ! test -s $file.diags
-- 
2.43.0

