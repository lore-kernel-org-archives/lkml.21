Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390917;
	b=gJVfN2lE3tcGAb+2Iq5crwkwQPjLA7ny6dBEKMaFbto1N18ZLl90LHkoD9awRMA/5XUP
	 /2LyPBiPOSr1LgNLfCraPsTrtrl4pWsZ9wCeF96hGYS89nBWf8s5PlmKVjyHxzn45bCyz
	 UGZRFqZYzofPrMLDeHhXge9e8w41vRMAo6ye1U/Ah2TtdPoI/m/EV8KPkKDRanpQwpQu0
	 RzLEMVHFkjTn1Shm8RH0ZXjmfTNBAi6r8iajKp+IH6+0WB7YskFGgAhnHtWnfGuaUG2Zr
	 BSjK/kDvaxRGIReY5hi28isst5hUavSf4MG/adgxq671OYCcWVkemmpUQMiku7loNrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xBy1iqiCCvj/m0XHRPX/yIFpYZqR9PwOtHklYNoYTAw=;
	b=Kaw+6mVQKxe9YT6YvMdZBSQdE5tYz+TA3G+F7EG1oQQvlS4qB4eEVI52D8zqMBf9ku6w
	 /U/vNlrNIo4kOgYfssEu20vcwrJ8s9ol5Mr9XOe5y1syuSP8dOubFj3gyP1BcHM7iv4My
	 BKG2tnaLBiWHGX1dQpcfvO9QnRiaWh2oOFfEw5TuBeeQ0byjdoG8jGky58Uowf/LqBbgy
	 RerB7J/3RvtnOl7fQpxVhPwOO3OYFtdF/EN6qEUh00FeylcW6l/rQeKQ0UtEd1iyECx8f
	 tYBgJNGcNnjKQxXn+NacaPwgwGcLB+KsOVWt4m7J5NamYkl+FdcIYEiDlABuikuTo3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geiqh61a;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDCA606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDCA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geiqh61a
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so331669a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390916; x=1798995716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBy1iqiCCvj/m0XHRPX/yIFpYZqR9PwOtHklYNoYTAw=;
        b=geiqh61axuIJWZTvrXO/7tWZ3xzvGG5G0SLKARf5ktYUsvo8uwQWiE8GZltZZxzZlH
         EciARMGrr90oYMuJgdk+2FEtzpAnxKKiSWSxOmZorN58S8PKCkOwQwkeoYPbELQ9K0NA
         1K8h1EntnP1YWwoEJj4/23A2MOHQlijo5zPXyutnwU871xN2CsenOp9m708Cx/mkUHXy
         5o8EY7mFS9qlw9OuQvgGq05Vo5eizWX/UDUyC/FIn35btLvUlQuCY+0u77Z6ETniqvLq
         Npm1QVmxLrSFzfhrw1xfW+4KyCYOdLr8VIpRMdsw/PxtgoQHF+bg1RKhPyfaAktJv8sH
         RJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390916; x=1798995716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xBy1iqiCCvj/m0XHRPX/yIFpYZqR9PwOtHklYNoYTAw=;
        b=x5OjoRL9X4JA1Bzqq/S++BIBZYRR/kdvrg9g+534krGRPwZYjn4mNQ2zO0XDE4jW/u
         s71NLwmkU89Zgu0/XsBRXu9L90PlrqfTX5Z8IQ2n7+vHXNMu02W8zr8oE4AfvP87nGZJ
         slU29FFyymHGCpdjxYYFnqKLB2Pha99mw7a8WyGEiKIHXKDUUsunZSJCKTcB40Rv3teH
         PuTGml7UpvTeIFUCAtsd6xTV5K4WCV1ry04ghA1fwg9edYvBVaoFOiv9VSOZ5jupAoaj
         GtXIXpa1RrxjuNKFyQboskPru87vXZvR1Ld0wHh/r0727J5lmsh0bafeP18LBrFckc6E
         Rbzg==
X-Forwarded-Encrypted: i=1; AL+hErEdoHD4qZhl2t5suM8wgNavuTDZGsgX0P293TEAKyW/yRuEG/EQXF/JrxZb+KPiv1835GitNEhdzkvwezI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgtVNbR96kFFRgFN7F1qAIMwg0VIgkt3yLOVsXkitjuCjvGV/d
	asMBpXm+92e90vkGfn94+1jU0/JUg1VendpS/7JpjzCSWCR2wbBTpHiB
X-Gm-Gg: AZFdTZfqRwmvqOUUjFbqzU6lfo4xKcWfXf48GZXZNQ9rAQaiWdzSBA9WVuG3q+cBc3b
	IRR5/PjuzVu+aRf6PXJOqA1VdpCOe3CsNqc+6p3+FzIBSiIKB80rchuOV0mrOrK+gnpTm1ArxER
	8fSpcInnO1GuYinGZr04fofp8XA/7HT8v1VlpUvj+TPS7vc/07h0tBz5/mveURxTUxP7FWnX4AF
	IYAuRbUm9STV4vfy/AyWjVk0uB8B2TEhuv9QL0KVN4yM1QC/tasdY9iG27ZSihe/0UGATLz84bd
	kCHQpUGVVF0tZsGCPJQHdUW723XAkEn8rSYH+OyC14+Akosxrmm6QpfDg3MQry0OnkJzhXVtFFj
	6wDDkXHCq0QLYHxiig9O6rcUNlC93oAFHOyWo/i+ljrif/dFdFZuBy4yV89J3QXAnvAdGdUZHBo
	qBR6DCI1xxwxVmFI/gUkVLItjxJbgvdmLFhB3JdlTdjrIiByXNo8ERquCJx9P9TONwoBRpgGACy
	MdvLJpiOcFzUCZmun/O07xHSKTdpPbUfIodvTL72CRdIFtwwIlaVzkXZp/oOrGYhVJlHRvJSf+D
	jYbNoCTmfKgInzyIY1ZNdUMejIijzDDwBs07B5Dj/pmRCcuo8vs6OxmUmXzbTlEDIX0vzdUIJAG
	bkXemQ6ZLHlfiukFc6s1Pec7tVVP8uUaSSFua0ga83Kc7BU4TP4nS4KyvPNzOnSnZ7gLh1Za9Jo
	o7PFG6FWsuImo=
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr13214250a91.66.1798390916034;
        Sun, 27 Dec 2026 09:01:56 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:54 -0800 (PST)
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
Subject: [PATCH 07/14] rcutorture: Plan CPU affinity with gawk before starting a batch
Date: Mon, 28 Dec 2026 01:01:00 +0800
Message-ID: <1091314be5bbbe3301ca5484870a891bc24050a1.1798390398.git.kunwu.chan@gmail.com>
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

The CPU allocator uses arrays of arrays.  With mawk as the default
awk, kvm.sh can report success with an empty batch and a rerun can
lose its CPU assignments.

Use gawk in both paths.  Compute all assignments before starting
jitter or any guest so that a failure on the second scenario leaves
the first one unstarted.  Honor --no-affinity on the initial run
and save it in qemu-cmd for reruns.

Fixes: cdeef67d8fed ("torture: Make kvm.sh select per-scenario affinity masks")
Fixes: a5202e173d3b ("torture: Make kvm-test-1-run-batch.sh select per-scenario affinity masks")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-test-1-run-batch.sh    | 29 ++++++++++++-------
 .../rcutorture/bin/kvm-test-1-run.sh          |  4 +++
 tools/testing/selftests/rcutorture/bin/kvm.sh | 12 ++++----
 3 files changed, 29 insertions(+), 16 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
index f87046b702d8..08ff25699942 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
@@ -45,19 +45,14 @@ done
 grep '^#' $1/qemu-cmd | sed -e 's/^# //' > $T/qemu-cmd-settings
 . $T/qemu-cmd-settings
 
-# Start up jitter, start each scenario, wait, end jitter.
-echo ---- System running test: `uname -a`
-echo ---- Starting kernels. `date` | tee -a log
-$TORTURE_JITTER_START
-kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk
+# Plan the whole batch before starting jitter or launching any guests.
+declare -A affinity_export
+kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk || exit $?
 for i in "$@"
 do
-	echo ---- System running test: `uname -a` > $i/kvm-test-1-run-qemu.sh.out
-	echo > $i/kvm-test-1-run-qemu.sh.out
-	export TORTURE_AFFINITY=
-	kvm-get-cpus-script.sh $T/cpuarray.awk $T/cpubatches.awk $T/cpustate
 	if test -z "${TORTURE_NO_AFFINITY}"
 	then
+		kvm-get-cpus-script.sh $T/cpuarray.awk $T/cpubatches.awk $T/cpustate || exit $?
 		cat << '		___EOF___' >> $T/cpubatches.awk
 		END {
 			affinitylist = "";
@@ -77,9 +72,21 @@ do
 		}
 		___EOF___
 		cpu_count="`grep '# TORTURE_CPU_COUNT=' $i/qemu-cmd | sed -e 's/^.*=//'`"
-		affinity_export="`awk -f $T/cpubatches.awk -v cpu_count="$cpu_count" -v scenario=$i < /dev/null`"
-		$affinity_export
+		affinity_export[$i]=$(gawk -f "$T/cpubatches.awk" -v cpu_count="$cpu_count" \
+			-v scenario="$i" < /dev/null) || exit $?
 	fi
+done
+
+# Start up jitter, start each scenario, wait, end jitter.
+echo ---- System running test: `uname -a`
+echo ---- Starting kernels. `date` | tee -a log
+$TORTURE_JITTER_START
+for i in "$@"
+do
+	echo ---- System running test: `uname -a` > $i/kvm-test-1-run-qemu.sh.out
+	echo > $i/kvm-test-1-run-qemu.sh.out
+	export TORTURE_AFFINITY=
+	${affinity_export[$i]}
 	kvm-test-1-run-qemu.sh $i >> $i/kvm-test-1-run-qemu.sh.out 2>&1 &
 done
 for i in $runfiles
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
index 957800c9ffba..1a223f221e7f 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
@@ -207,6 +207,10 @@ echo "# TORTURE_JITTER_START=\"$TORTURE_JITTER_START\"" >> $resdir/qemu-cmd
 echo "# TORTURE_JITTER_STOP=\"$TORTURE_JITTER_STOP\"" >> $resdir/qemu-cmd
 echo "# TORTURE_TRUST_MAKE=\"$TORTURE_TRUST_MAKE\"; export TORTURE_TRUST_MAKE" >> $resdir/qemu-cmd
 echo "# TORTURE_CPU_COUNT=$cpu_count" >> $resdir/qemu-cmd
+if test -n "$TORTURE_NO_AFFINITY"
+then
+	echo "# TORTURE_NO_AFFINITY=$TORTURE_NO_AFFINITY" >> $resdir/qemu-cmd
+fi
 
 if test -n "$TORTURE_BUILDONLY"
 then
diff --git a/tools/testing/selftests/rcutorture/bin/kvm.sh b/tools/testing/selftests/rcutorture/bin/kvm.sh
index 86dd5c131d22..7ad6aa393665 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm.sh
@@ -487,8 +487,8 @@ echo $scriptname $args >> $resdir/$ds/log
 echo ${TORTURE_SUITE} > $resdir/$ds/torture_suite
 mktestid.sh $resdir/$ds
 ___EOF___
-kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk
-kvm-get-cpus-script.sh $T/cpuarray.awk $T/dumpbatches.awk
+kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk || exit $?
+kvm-get-cpus-script.sh $T/cpuarray.awk $T/dumpbatches.awk || exit $?
 cat << '___EOF___' >> $T/dumpbatches.awk
 BEGIN {
 	i = 0;
@@ -534,7 +534,7 @@ function dump(first, pastlast, batchnum,  affinitylist)
 		print "mkdir " rd cfr[jn] " || :";
 		print "touch " builddir ".wait";
 		affinitylist = "";
-		if (gotcpus()) {
+		if (no_affinity == "" && gotcpus()) {
 			affinitylist = nextcpus(cpusr[jn]);
 		}
 		if (affinitylist ~ /^[0-9,-][0-9,-]*$/)
@@ -620,17 +620,19 @@ END {
 		dump(first, i, batchnum);
 }
 ___EOF___
-awk < $T/cfgcpu.pack \
+# The CPU selection helper uses GNU awk arrays of arrays.
+gawk < $T/cfgcpu.pack \
 	-v TORTURE_BUILDONLY="$TORTURE_BUILDONLY" \
 	-v CONFIGDIR="$CONFIGFRAG/" \
 	-v RCUTORTURE="$RCUTORTURE" \
 	-v ncpus=$cpus \
+	-v no_affinity="$TORTURE_NO_AFFINITY" \
 	-v jitter="$jitter" \
 	-v rd=$resdir/$ds/ \
 	-v dur=$dur \
 	-v TORTURE_QEMU_ARG="$TORTURE_QEMU_ARG" \
 	-v TORTURE_BOOTARGS="$TORTURE_BOOTARGS" \
-	-f $T/dumpbatches.awk >> $T/script
+	-f $T/dumpbatches.awk >> $T/script || exit $?
 echo kvm-end-run-stats.sh "$resdir/$ds" "$starttime" >> $T/script
 
 # Extract the tests and their batches from the script.
-- 
2.43.0

