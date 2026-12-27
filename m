Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390901;
	b=HPc8zsvJvEm1h/GYYnA/aJuwVJtAaPlCSDnWUOOQqxLb1AaKthFtSBRyxcag2Uky0+M2
	 7WZmJZFskWD4hnTQMnQKuVCxVlvrfKloN2tj/W5VyPzltfbo1utdzlxn+eS258thxnUvd
	 vswfD99NF2hQPbYmVuLXzxx3nFSso5Shvb7kIwgUPxzH9uzVFpw4y0sVkoQjwa2Fpa3JF
	 wFYbFAGYP9Xw3LcMbCtrad1HXgbZE2w5pAJgooxM9UWusflSIBZbtBX0xc0isHLhipqT5
	 FjRWubd9wNyxneuQV3fKjvaoBD1LeDe4alg3q2EdRkk4XBMK/JkY/hLVQCBE8rmZqdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=neMvPwByyNvHbynSlN6BkHTNLYbdlIoKHU972Khmamg=;
	b=zTEBc22wOmIODLMUKPNL4s88JjQfgFkirR+SQQEB67e+WD5GgUXaUCl/nq9VxBrYtm2O
	 cyfsAIRxPUoSH67BEpaNiMMjp7KQ2FgCBAUSItoIZqBlppdbERkz+8Ug9BK7HsPo/NIXY
	 lHxnOFk/j4IGGrpaJkMJZtWy/wlkoCMrdr3LE/NctvZ7cZcNUuyRv4SQKj7PH+Qc7c6b0
	 W99zdA9OAOHfkZvTa9AVF0R7Jcoj3wwWM48G06zxz10zwD+eSPBMOZNYb3CKtLycORFwK
	 jFz1vJfGU8Z4HuKqPhiV7Ke+tBRrONOx8Hjg5GuAoGErYP5HLaxni7wwP9Z1SaiBR/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxVXu097;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7DE606A322
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E7DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxVXu097
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so2915598a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390900; x=1798995700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neMvPwByyNvHbynSlN6BkHTNLYbdlIoKHU972Khmamg=;
        b=xxVXu097/aHkzpw0O5g/PQh2f5xMWAveqNCuTWYHtHgAC8B3+G/I39lKs6lYP/Nk84
         W0Y9CPmv0A24IN+3Oegq1dkWu/zN+Ynti05jGiAJzsiOd58+llYMMCZJp9UKOYAScjpu
         RWNKhnUpKQl/sca5PC33g/FSKyH7kyyy149GmHWcZxEQXHLYjxM0BcVVdh74PJB1uJNw
         GH9iX9ZTQ0uolec8qNhs62FXVP7PCYWUtLD1Vwtwj/synZYnPwHs7zt4KQ6xJjyfwNq2
         m3ReiHglSWVbKh8bdzkt+SbWmpbt6/80tEoOMIwreddhlTdnEL5SaZqsSg1LQ21gzflJ
         Sd+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390900; x=1798995700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=neMvPwByyNvHbynSlN6BkHTNLYbdlIoKHU972Khmamg=;
        b=eipYGGdCwlm5xjc7a6rG9oudyVJ3QFiO0zUD7zcjZb+/Ftly66m/uZIcYB9GXVutaC
         7KyIO7l5bYXQ71i1IlERNI4/PLm3c65gCTTT2covwXxVjADh+j8Qb4+pbo95Vx7VO0z2
         RP4BKQ8ZZ6+ukIueYu+vFgfzdVGxayA2KggelLU96HLhUkA/6fGWUqYC2bI+2BLS312Z
         F2F6VqvANI+ge51pol7w+coER4CXyTrcUSAY2cymxkgIKn+1cOi2YZRIdBGqoBcL6ee8
         jtZ+Rd2sB1RJgWDx7zSAjhd76lTo0NSlnaR+FGZKgoOF4guAAu8sJ9ynLUnVKJFqtGpz
         9SEQ==
X-Forwarded-Encrypted: i=1; AL+hErFoUQ0IcaJZ/pKeQmODcDnKTy6rYqepvXkqG4CtHqa39lpIGP2Mr/ym3pPjDmwZTfbhYF/PdrPq71uWOaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP6YQ+Ju4MD2NywgCzA1FfXOt98F4GkZVc8eKESwQe7klPKHrf
	xWhJnf5jkwFg+F8Z22bjR44MYcGbrn/AS+jXSapygCY+OiOS9dHmx3Iy
X-Gm-Gg: AZFdTZcDrJZJnN4n5VaAGW4jemvFeD90vobTPPWe/vNQKR8VNmNttyPCJGNsndDhibH
	xwxVxrJYeD+FPIwEIYxLUZrKbowqAokb2ge2BN1gHumunWBWxHFyaGqUXJ7OajwKYegvp/1HxA2
	UGhYoHDohFYYlQENyutVgq8RH7+b8XUF23E8iKct0azeuLo7OTrb5eWoJQC5d0Nr3FL41QhHGul
	XhHP7pXPpR+8fuWRucjCai5/8KkNZUh9+QiYa+Vc4nix2ObQlGPQQs7F+lBWUMc9/U5LoxbKXNT
	aPKOuPs1QljJ2TMknwQ9L+u2o2kijm3mI2AUI3oe4rX4xGlmy4YyGMtZeka+MsKF0EZAQ1y5qLr
	2A6gXknmfFzhr/fRPaXIztGl95SL8+9FJJnAXXhojtNoYzDmdrcKrANzcPrPGMoUBk0E7vyiUmv
	QsceYfHfMMfN4JqkerFBuAqUnhwVUOhy65IADcukx/7Uyb/eJYz4yRK0x5O9OohBbvRVBitJfkQ
	g33k5wfjJngs6Fc3xbB1IZGoJSrHUwelu5wcpABXGAdjePKuRRj8WRDF843zH8QDOCKqpHdQDah
	ndkcDPcg5/0VVzRbN1XSV7f4Od2fDVY9e1raOX/Hu8442gbuSaJrNkzJ6aluYDSsZaWfuRJ6vWx
	qCDw6VZ+beH1G0EQrJeKf64o3MC+qlYKs3vOl+Ck8u1lf+54ENORJZh2oxAY9fVj+3w==
X-Received: by 2002:a17:90b:48c7:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3bbbb48d814mr13120228a91.20.1798390900378;
        Sun, 27 Dec 2026 09:01:40 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:39 -0800 (PST)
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
Subject: [PATCH 04/14] rcutorture: Check the entire scenario list before a rerun
Date: Mon, 28 Dec 2026 01:00:57 +0800
Message-ID: <14000a8c2f37f66b09958188452dc08119eb73a4.1798390398.git.kunwu.chan@gmail.com>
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

I left TREE.2 out of a simulated rcuscale rerun and removed its
qemu-cmd.  Recheck still printed the old 7 us 99th percentile for
TREE.2 alongside the new 2 us result for TREE and returned 0.

The reverse can happen too.  If the second batch has no qemu-cmd,
the first can overwrite its results before the rerun fails.

Check that the plan covers every directory with build or guest
records and that each listed scenario has a command.  Reject empty
batches and duplicate scenarios.  Use the same list for local and
remote runs, ignoring comments and blank lines.  Allow names such
as PREEMPT+DBG, which kvm.sh accepts in --configs.

This rules out partial reruns both in place and in a copy.  Either
would otherwise leave old results where recheck could find them.

Fixes: 7cf86c0b6279 ("torture: Add kvm-again.sh to rerun a previous torture-test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/functions.sh     |  10 ++
 .../selftests/rcutorture/bin/kvm-again.sh     | 106 ++++++++++++++----
 2 files changed, 96 insertions(+), 20 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/functions.sh b/tools/testing/selftests/rcutorture/bin/functions.sh
index 6e415ddb206f..590b99c57a2f 100755
--- a/tools/testing/selftests/rcutorture/bin/functions.sh
+++ b/tools/testing/selftests/rcutorture/bin/functions.sh
@@ -360,3 +360,13 @@ extract_ftrace_from_console() {
 
 	capture == 2'
 }
+
+# List directories with build or guest records.  A rerun must account for
+# every scenario that kvm-recheck.sh can find, even without a qemu-cmd.
+kvm_result_dirs ()
+{
+	find -H "$@" \( -name Make.defconfig.out -o -name Make.out -o -name qemu-cmd \
+		-o -name qemu-pid -o -name qemu-retval -o -name console.log \
+		-o -name kvm-test-1-run.sh.out -o -name builtkernel \
+		-o -name kvm-test-1-run-qemu.sh.out \) -printf '%h\n'
+}
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-again.sh b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
index 5ee19e98bff9..f71df5e9f6a0 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-again.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
@@ -28,13 +28,6 @@ then
 	echo "Usage: $scriptname /path/to/old/run [ options ]"
 	exit 1
 fi
-if ! cp "$oldrun/scenarios" $T/scenarios.oldrun
-then
-	# Later on, can reconstitute this from console.log files.
-	echo Prior run scenarios file does not exist: $oldrun/scenarios
-	exit 1
-fi
-
 if test -f "$oldrun/torture_suite"
 then
 	torture_suite="`cat $oldrun/torture_suite`"
@@ -183,6 +176,88 @@ echo ---- Re-run results directory: $rundir
 qemu_binary="$(find "$oldrun" -maxdepth 2 -name 'qemu-cmd' -type f 2>/dev/null | head -1 | xargs -r grep -v '^#' 2>/dev/null | awk 'NF { print $1; exit }')"
 boot_image="`identify_boot_image "$qemu_binary"`"
 
+if test "$oldrun" = "$rundir"
+then
+	# Check for a run having already happened.
+	find "$rundir" -name console.log -print > $T/oldrun-console.log
+	if test -s $T/oldrun-console.log
+	then
+		echo Run already took place in $rundir
+		if test "$arg_link" = inplace
+		then
+			usage
+		fi
+	fi
+fi
+
+if ! test -f "$oldrun/scenarios"
+then
+	echo "Prior run scenarios file does not exist: $oldrun/scenarios" >&2
+	exit 1
+fi
+
+# Use one validated list for local batches and for a remote copy.
+awk -v plan="$oldrun/scenarios" -v names="$T/planned" '
+{ sub(/(^|[[:space:]])#.*/, ""); }
+NF == 0 { next; }
+$1 !~ /^[0-9]+\.$/ || NF < 2 {
+	printf "%s:%d: expected a numbered batch with at least one scenario\n",
+	       plan, NR > "/dev/stderr";
+	exit 2;
+}
+{
+	for (i = 2; i <= NF; i++) {
+		if ($i !~ /^[A-Z0-9_+-]+(\.[0-9]+)?$/) {
+			printf "%s:%d: invalid scenario %s\n",
+			       plan, NR, $i > "/dev/stderr";
+			exit 2;
+		}
+		if (seen[$i]++) {
+			printf "%s:%d: duplicate scenario %s\n",
+			       plan, NR, $i > "/dev/stderr";
+			exit 2;
+		}
+		print $i > names;
+	}
+	$1 = ++batch ".";
+	print;
+}' "$oldrun/scenarios" > "$T/scenarios" || exit $?
+if ! test -s "$T/scenarios"
+then
+	echo "$scriptname: No scenarios to run in $oldrun/scenarios" >&2
+	exit 2
+fi
+
+# Recheck also sees results from any scenario omitted from the plan.
+(CDPATH= cd -- "$oldrun" && kvm_result_dirs . -mindepth 2) > "$T/results" || exit 1
+sort -u "$T/results" > "$T/dirs" || exit 1
+while IFS= read -r dir
+do
+	scenario=${dir#./}
+	if ! grep -Fxq -- "$scenario" "$T/planned"
+	then
+		echo "$scriptname: Scenario missing from plan: $scenario" >&2
+		exit 2
+	fi
+done < "$T/dirs"
+
+# Check every batch before rewriting any commands or starting a guest.
+while read -r scenario
+do
+	dir="$oldrun/$scenario"
+	if ! test -d "$dir"
+	then
+		echo "$scriptname: Missing scenario directory: $scenario" >&2
+		exit 2
+	fi
+	if ! test -f "$dir/qemu-cmd" ||
+	   ! grep -q '^[[:space:]]*[^#[:space:]]' "$dir/qemu-cmd"
+	then
+		echo "$scriptname: No QEMU command for scenario: $scenario" >&2
+		exit 3
+	fi
+done < "$T/planned"
+
 if test "$oldrun" != "$rundir"
 then
 	# Copy old run directory tree over and adjust.
@@ -192,6 +267,8 @@ then
 		echo "Cannot copy from $oldrun to $rundir."
 		usage
 	fi
+	rm -f "$rundir/scenarios" || exit 1
+	cp "$T/scenarios" "$rundir/scenarios" || exit 1
 	rm -f "$rundir"/*/{console.log,console.log.diags,qemu_pid,qemu-pid,qemu-retval,Warnings,kvm-test-1-run.sh.out,kvm-test-1-run-qemu.sh.out} "$rundir"/log
 	touch "$rundir/log"
 	echo $scriptname $args | tee -a "$rundir/log"
@@ -204,17 +281,6 @@ then
 	then
 		rm -f "$rundir"/*/vmlinux
 	fi
-else
-	# Check for a run having already happened.
-	find "$rundir" -name console.log -print > $T/oldrun-console.log
-	if test -s $T/oldrun-console.log
-	then
-		echo Run already took place in $rundir
-		if test "$arg_link" = inplace
-		then
-			usage
-		fi
-	fi
 fi
 
 # Find runs to be done based on their qemu-cmd files.
@@ -235,13 +301,13 @@ done
 grep '^#' $i | sed -e 's/^# //' > $T/qemu-cmd-settings
 . $T/qemu-cmd-settings
 
-grep -v '^#' $T/scenarios.oldrun | awk '
+awk '
 {
 	curbatch = "";
 	for (i = 2; i <= NF; i++)
 		curbatch = curbatch " " $i;
 	print "kvm-test-1-run-batch.sh" curbatch;
-}' > $T/runbatches.sh
+}' "$T/scenarios" > "$T/runbatches.sh" || exit $?
 
 if test -n "$dryrun"
 then
-- 
2.43.0

