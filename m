Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390887;
	b=IjTQv+qjGa/g8y6d++ftlE1YsAJz+pmCEj+tRCXteyVYNaqtSQc6NB9FAZo786av1833
	 3MY6x/vaIhJ+yd7iHLfIIOLMvZRv89FCx4QXI8i4aHdN5P+IoGd9Yg+yhbO1QZSSYHwXI
	 fCPiqf1fjRBXJVpIw+TsHMY0yvt3+aKEdVLh8114VWJ20Mli4nqdJyoaCL0LeEOQA1eur
	 7J8C3zw/Y0itprwoFXe+0S4dtxrT17cbpOJK9caTPS69d4Q34PIqBTkPa5TDL3zUpdwp9
	 e7WAoyPLWitD1gn2JJihkKNWFJj5s87fs4u3/bpLoHXaYJs6omWoKUJ664WKhnmDMJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6UDA50gvdkTR2J+9Wbm8HmP/ZuUz+3ZwZKbqIQ1fmlE=;
	b=I48nkNRa2pC7Ic5BWXYZba5mU51j5VfSQAu88WyDpUWHQ0aqKBM7H+nf7Z2DIe++wONv
	 MvlS4c0bIA/vT1YkQOv7+PdlRQD62qrwEp+Uw2drIhvQKBxRwC0yoebNNsuNz7evsONdZ
	 o/aJgx2NeDnW6PkD2xrIJ8Qi+Losh01qIjr4e/hgLiMaKGjEDaLt/kMwy51NKR4EV8OXN
	 +lGfeAz+0/4CGVIPg+iBLBIMRpV/rs4B3cgD/DF7Scs0Xj6GQhBLNWNOOydDi8TmTmOEj
	 Qxz2vl1PIqf3xH/JnB5YvnhGTeH+ZhW7BtPkfnv5dPWyD1mCpHbqcHCGq8BV2dNiWfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoL7vGFc;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BC2606A326
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BC2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoL7vGFc
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso974636a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390887; x=1798995687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6UDA50gvdkTR2J+9Wbm8HmP/ZuUz+3ZwZKbqIQ1fmlE=;
        b=qoL7vGFcfm9F1S006LIdeY9SLGd84U4OJOEsl7C8/SZyrQTg5pkMHDpziYf9C2Qqw0
         06BNI6XCvgLSlNBI25NMN1sf1jZ7nqngTYNXn233d4jctohpTmywXvC0OyXnT+XEHmQs
         0nqsfyu/6dA21Lb4KmDfcN8Ss5SY+YOaYOfOPQDqMB6YzhQf6bejJiqXsw4O5fMJaCd3
         oHd2l0/UV3VstA6qntJMwLM+4Mt75mYuEWo3SL9ocNjDe3NRwYcUQGKLFtfKNtRWADOQ
         vEPnFqUDdUG0YgPdwrhD+qnJV11WIWLneylj1NozCNgoPJD12r29otBC19YYNafoM8au
         bbhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390887; x=1798995687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6UDA50gvdkTR2J+9Wbm8HmP/ZuUz+3ZwZKbqIQ1fmlE=;
        b=N+bs5I0Rqy++nqWZxeFHwgY6OEFt4hkzE0Ta1RWpwBiARxMuELyvi7iytdV3HWbMD8
         3BC+xN8f6LPicFHF5WvDWKd6YQiszz7t/ZPrXReAZXJGycZK/C5eIoXmDy+LQCyz7a5L
         OWp43J5PW4mq/vaMM3ckTZL48QfIm78jUNqkofwAiI1/D79H1Vfu8nSmHZWVhcdHnfTR
         c68+iaR78UhnaT3Br7DN4Rp8ahmQP/lITmo3Hsk9t1NNzb3v/AnbGixuMRXEHdINGK8L
         tRiQHuWHZxeEj449agTbofIYKZl5TZedMKzTYJ0S5uzGe1LAV3W8oAHF3fObKnBaWACx
         Z8Ng==
X-Forwarded-Encrypted: i=1; AL+hErFqRtMD1t253VCtxX9oEWpi0//tFPL0fnvfI3YFNlYBG/OIYnie4xbLKIEgXXFkjeMnZj/VIqMi2MplQ0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYIAFNNNa/TgfSKLXPYMIGEvGDRRDUhcMpVIdUzRr734OQQOrx
	fpcbhDIqf9furo81i1UC6WT5T3LHPIWYVmtNRB7hmF6iJ18jVLqY54MT
X-Gm-Gg: AZFdTZfWLtIwFDtin3Tihd15iJSiUMEyGF/+ZUD1AM46LpfKNzFr9GqmGOHvhk92RxM
	B7hw0BB5XvLQBsSeQgbJi8InZ0ytNNzGCIfol4AdTppMLQewgD2DGPXqt4NKtkUP7uSyf0uChZs
	YG9WHj3tha4inuTOLYbg3nCBBWnkwKg2vDEVboupvqZcCohzbcLJ9EsGm+8wKcjJZ8bNSdgNxIa
	Zb+1kuc8lsbpyn3spo4XAtXuvXzrLazQwUX3pTvAcicW8Qq4eM7Ph8SxBHiSy5kqVCHIvoK1Lrh
	jUZk0Om7dO7cT1suIcTGLYOH1PAVFGMRsExMsRuhRWmgXV6kG1gt9ADIkc5tlMa7MoMFApUSy1M
	o/hodDaebzPwaOkVlmg/StV0mSS6bT3fW1vPhARSpwP5thbSmnlBVaq53TXk2Z8hWJB9OPm7tF1
	A/q/9qndjbPBdVTuWPaaC9fcdNcxO7/zUAl6WqdWWHmCz+nTAioyvdp2IOsHbbtAfN7SBPcTRnB
	DQPnLtwx045/RziezszJSHpdEWZf+ORYU509a661D1wat24Dthpmu/OSU7oE/vBVyYnqduBKpEr
	Y3kFDP3y9hBNOaMcTFq4g9gCXwusNAT2rm4FqPkHg+2H5wdUjs7zhnOk+gF0NfHjv8zz1a8UR1N
	cdUu1NJyb9Jd1h6fgyk6n2RUlK405tIxQmEpPPAtyH+BNV32jh2mLq189AUP6h+b6uA==
X-Received: by 2002:a17:90b:1c84:b0:3b9:edda:ebb7 with SMTP id 98e67ed59e1d1-3bbbaeb7b09mr15252286a91.7.1798390886589;
        Sun, 27 Dec 2026 09:01:26 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:25 -0800 (PST)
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
Subject: [PATCH 01/14] rcutorture: Wait for the QEMU exit status before clearing build.run
Date: Mon, 28 Dec 2026 01:00:54 +0800
Message-ID: <e94af7f8faa4b128742fa9f6e738163eecdcef3f.1798390398.git.kunwu.chan@gmail.com>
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

The monitor can see QEMU exit before the background shell writes
qemu-retval.  Removing build.run then lets recheck read an incomplete
result.

Once QEMU is gone, wait for the shell that records its exit status.
Skip the wait if QEMU survived a forced stop.

Fixes: b674100e630b ("torture: Use file-based protocol to mark batch's runs complete")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/kvm-test-1-run-qemu.sh       | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh
index 76f24cd5825b..b6e9dc3f24cd 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-qemu.sh
@@ -55,6 +55,7 @@ echo "NOTE: $QEMU either did not run or was interactive" > $resdir/console.log
 # Attempt to run qemu
 kstarttime=`gawk 'BEGIN { print systime() }' < /dev/null`
 ( . $T/qemu-cmd; wait `cat  $resdir/qemu-pid`; echo $? > $resdir/qemu-retval ) &
+qemu_waiter=$!
 commandcompleted=0
 if test -z "$TORTURE_KCONFIG_GDB_ARG"
 then
@@ -180,5 +181,12 @@ then
 	echo Unknown PID, cannot kill qemu command
 fi
 
+# A reaped QEMU can still have a pending status write. Avoid waiting
+# indefinitely if a forced stop left QEMU running.
+if test -n "$qemu_pid" && ! kill -0 "$qemu_pid" 2>/dev/null
+then
+	wait "$qemu_waiter"
+fi
+
 # Tell the script that this run is done.
 rm -f $resdir/build.run
-- 
2.43.0

