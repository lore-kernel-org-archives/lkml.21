Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352313;
	b=KnzJ1+8seKfy8ggKz7VEJ3QgUibijjzzo1wOAd45Pvkd58Q3RfWEcQ6Tr3BC303xvQhJ
	 G4GsiHppTAtRycNQLVa/TsGxxow+4W1huWxMKOjxV64akB6+twebehJPimNmG84FVEy9v
	 dru3dTnAphycPRw4/Tp7s08IxoFYsJMyFyl9/96uq3iOpcmKTgiOHAWHESwWMm4/ucJ4I
	 c8RS6rb7YfXiR9sjgm1DOG5lPG4HSdfDQgy1w4dpwqTSkdwr11VhjDZJfkJEpnWDi6C5y
	 1zAZDP/rLAzAfXIuP9cTzbbqmDi+FYQycOlw4ngrz+CKvLT4GYZKq223iYKElJQmoMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
	b=ughbCuraWE9P6qg3ZFW/xmlAtuPB5ONRdVygh6Wq/j/vlg9+kec2xOpk2gWXiacj6KKp
	 oh4agpLiNJ/zguIAMPLVCryfnOJwK79a5ZzJkQZUdxJTT0VZuyzzakhhViqy8qpKkTHxL
	 +wMq1s52p/2mKAzl+AASep2+2g7sHgdvqkxaxsFAvvQEO6QFpUMy7U4vG2sDf2+idwGZH
	 PZHeKRO6jADGGq67Y16rFP+a5YF8TaUdCs0GxqWkL6VOEc3BoCA64cS7tH66L0Lum0b0P
	 OvexKab4MUs6+fZXdhCQ2RKMbCiRKUpFJKseBO/4v/sGWVCb+KIBn9D1uqs4dlIB+4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T1tE0/Vm";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE82A606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE82A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1tE0/Vm
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so1450406a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798352312; x=1798957112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
        b=T1tE0/VmxUCFajS3hj8VzTgbudbUi3CPxwSvzT26Ie1xP0Mh0hON47LEQ6X3OuSWud
         WZEcv7UYhfBTr0xWbMIteLw/KnTLEJQc/Y7XwIP44fH2+nrXmhA2cxSuQgqXnSbXAlYc
         ocLkGGG4hfGnmJnqOQ6i9euLZfCdIIObHPgnLIbiGOm5UmKZJ/PnidrXEEhxbCHBRpsO
         dHq5f+dFOF6k8Fv9NuFsGwkonCaAx6FLSs0gXBAd3br6U5MuVj9DDkTUzSSC09bUiF9V
         yYyZGCpVemkkYRGxNTZo3nHAabJe09rcdBT8OVrW2ZWKoMvMonLGOIrldUR/Vu50pqU0
         jTPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352312; x=1798957112;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
        b=JgX0g+t+GYReFrHbfIOkgbVSNR68J2megO96AwMnExzBb5p+sHg0hyKuxTetNcTRsv
         k8ggRr0D8no0EjNmfzeyu098en52BpiHmQPiaeXB1CvP+eEf9MnErq47o+iwW6kpSBfM
         JY0g0aNpR86XrbIU0q5kGl6IdSN/I3gpTz1CDsVMO7XFAWO16S4frDxSBq5sOFDF+YGU
         z/U0YoDZ7QFakxSdq155jlsPlgV2cgE3EoAnlhgQmyiYbdU/RJAqn2JzUCkNK4ynjyI8
         0/XzhxTQKAfiN2lWCr3blA9RKJJPc1+EIkWNYhxkd5T/Ax6mwe7qdKzb9kWZe4oRe8vC
         x1eg==
X-Forwarded-Encrypted: i=1; AL+hErENVoah6eo9LqsmaCNBJvbSWcSWoJ03jc8ThGFsc2iAHrhjzl2m8v30VmfJDxj6RiJhC5KDAZsUgyAD60g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKdzPSqIk1sQo0v+cUuk9QtoIkDEMmCqXWSRotTwc+/+gcXEzY
	Mf6xHH2eZZTq9C+RBuxm0dpRr1EXzMPSkiBLo3bzCRzTho1D+jwb3Jgk
X-Gm-Gg: AZFdTZfaziuyDyvYCrAJ0KHxNHESpNsFvfWcMtxwq8xfyEZxW0Xke8HV5XU1VS25Cwo
	atlcGiJ+rK5qgn6x6prehmO1caMX+Vg2JyLWlkNM2OWcAa5GEa9vj8e3RbHtEfO/OtaxdpLvamO
	y+pNSQqIaBpFGLSBzuyZA0JsYa2X/ZrujnYwy3C2rIBwHOfPnW5X+VAdjJfU/DEnUwAb1hRTPE6
	T6Nd41z+wUn/osA989XRRToFVMwF68nBWnDP8dMBKReGNeCAlX0y02wCO8kAsfZnW1OXFQclohj
	NTapifRNjF1BLB3+sPaaYfCiz4CgWEJd27yPNnJGM8n90z0m2ib3nutpf1UFNIrCxe3E3+Fd3zK
	D7WZVRi+bip5X0x4a0OZ7D9Uwy/L40/Kureg2NZm7EgRsBg1dNB/LT97wb+ka7cfE0Rk2Io41/e
	4kWH5pyfPlzYb6BXCSgR2L5UEMCabi78WqqYH40muPgswDDpHqRpkxmxPTFx0cDLr6pg3w0Knhp
	AI6GhCPfdM5DcwHcM/17vK7C0svKKp6kjNcAMz9Jypoff3EHxuoOdl7vHA2p45wFPO07R65FXEg
	zxNm0alfinYBLf+0c5GUEWd1P7osQdS56neDwQE7f3I2ZyU5MGwCNk8wafxZIc8=
X-Received: by 2002:a17:90b:4a89:b0:3bb:89c0:9ebc with SMTP id 98e67ed59e1d1-3bbbb7cc8f8mr9471962a91.34.1798352312126;
        Sat, 26 Dec 2026 22:18:32 -0800 (PST)
Received: from [127.0.1.1] ([180.154.13.193])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm39647385a91.12.2026.12.26.22.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:18:31 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/3] rtla/tests: Verify instance cleanup in check()
Date: Sun, 27 Dec 2026 14:18:00 +0800
Message-ID: <a27bae8b95a6eef42644ebf1a78bcb21f72795b6.1798352280.git.chaosheng.qu.linux@gmail.com>
In-Reply-To: <cover.1798352280.git.chaosheng.qu.linux@gmail.com>
References: <cover.1798352280.git.chaosheng.qu.linux@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

rtla removes the tracefs instance it creates when it exits, but the
runtime tests only check the exit code and output.  A leaked instance
can then be removed by reset_osnoise() before the next test, so it goes
unnoticed.

After each check(), look for the instances rtla can create and fail the
test if any of them is still present.  Also remove all of them in
reset_osnoise(), including osnoise_trace and timerlat_aa used for trace
output and auto-analysis, so an instance left by an earlier run does not
make every following test fail.

Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
 tools/tracing/rtla/tests/engine.sh | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/tools/tracing/rtla/tests/engine.sh b/tools/tracing/rtla/tests/engine.sh
index df98a7d8ec3a..1cbc7b9f0388 100644
--- a/tools/tracing/rtla/tests/engine.sh
+++ b/tools/tracing/rtla/tests/engine.sh
@@ -1,5 +1,8 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
+# Tracefs instances created by rtla.
+RTLA_INSTANCES="osnoise_top osnoise_hist osnoise_trace timerlat_top timerlat_hist timerlat_aa"
+
 test_begin() {
 	# Count tests to allow the test harness to double-check if all were
 	# included correctly.
@@ -25,7 +28,7 @@ reset_osnoise() {
 	# Remove dangling instances created by previous rtla run
 	echo 0 > tracing_thresh
 	cd instances
-	for i in osnoise_top osnoise_hist timerlat_top timerlat_hist
+	for i in $RTLA_INSTANCES
 	do
 		[ ! -d "$i" ] && continue
 		rmdir "$i"
@@ -71,6 +74,16 @@ check() {
 		failbuf=''
 		fail=0
 
+		# rtla removes its instances when it exits. Make sure none were
+		# left behind, including on error and signal paths.
+		for i in $RTLA_INSTANCES
+		do
+			[ -d "/sys/kernel/tracing/instances/$i" ] || continue
+			fail=1
+			failbuf+=$(printf "# Tracefs instance %s was not removed" "$i")
+			failbuf+=$'\n'
+		done
+
 		# Test if the results matches if requested
 		if [ -n "$expected_output" ] && ! grep -qE "$expected_output" <<< "$result"
 		then
-- 
2.43.0


