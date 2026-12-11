Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997470;
	b=nqTEzWBwv5F1fznh4skFso2aO5wjHsMtyGleX3keni1oFhO+K9EY+k0Rr10uvF7Vc7Ij
	 p6wFgDgzIppKZuZeqhR+PZ/aDn+qiHcCaMPTlUdSB1UQbqo39ZFB5QcPhz7uNpe5g+Ol1
	 L03zSr7b8dl4jH1jE0fPQloHRGmQnFbyF7KEdpRYn7aKK+c23s93SW2WUZUjmjQA++EFU
	 cedP4davZuphF9Fr1IQpLTNnQGLlTe1Jcgtd7sILJRZsEVJu5MYySTKSE0WI1C2j9qr9t
	 cxckg8QPP5wW6MBZg+0pZDj2PSyQJpRB/zYHBBRli7aFp/ZBobMZx3SGfbbFdifZMFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQ79p2S2GGvoOcP0QFHej/PzCrc6y85kvM4QBLT5B08=;
	b=AGYjr7AORgAX018jfLDX3WItjvX54oLqK4hS671G0MnCB7hUoUiWB030Tow9IaluaB7X
	 tkpuokepSgeL8ssJMPfYx+OZT2nAmRr8DfxFRmwH9rYm8wX8UbSNhCin/HoVWa1wFkrVS
	 wZTMZdGnzZgoKEkhSLUhB0ObO5ul5GZ3Q9waBqDTV2QI1wLNVsP1sulQparspo2fXNU6L
	 vnVpLlu3hYRKUSpB3HunTPyALXE3+YsbcEmq7CX6p507/4FeJnrx8DtUfGKQRxP9qQTAd
	 XZOFXRTZV3dvQqk06VLW0LHzFajYfCmTgi0YjNeQQE6fmfKdleTDhwjVqot1ovpgSUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzLZgNaF;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD12C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD12C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzLZgNaF
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso1198514eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997469; x=1797602269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQ79p2S2GGvoOcP0QFHej/PzCrc6y85kvM4QBLT5B08=;
        b=kzLZgNaFBtTZw0vETEjl7Uo7XmH26twQDKZH7CRfmGSUEkNTbCwOas2Qsqm/NBJ72T
         3S9LXJM8iOUS77XVxeoaJNbyOVMa7rim0VioEs8M20lVfnLmUTpwzNqBq72nJJ/jPZeg
         E4w5vyQ0F3yS3GAy6Gy5wp1wGAv+7dkOabDVjVpq5sCWaqiFht8Bjep9hsZT5YlCHwJO
         5MtuyJTaojefNiz/cSagXGaeyGWcLun06XQZHxBuSc/xkiec86QEt3SoJMs7PjvysBWf
         5x3+yms9+1nu+yut05+fp737Ar1pMLYFzJngJ78hDZ89BSgblKuRIjY1g1WdXFu9/Ej0
         UVYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997469; x=1797602269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQ79p2S2GGvoOcP0QFHej/PzCrc6y85kvM4QBLT5B08=;
        b=e6jm2fEEqhNpqXvRyCkPm0G+g9li5RelYguyjZ1aP63MNsPXSXlZgwIG6SHer/FolL
         i0mJX0V7oJ6rfzO0Loo6uwvFTOSASIhvTc2cFW/A/l7QOtsjg0cq+TY7FVtj9vS5oiCT
         tuhCfC3qF3LCRzqpQ3pKVSDwm/whRORGUDyddK6fz47bHeFx23ToL+FkDFzKBa4/Uz9J
         ewTJGjvCKg0kHDQLJvAX/NNOWCd2+HF6vs5GZxib/kzaEScbVvwutSUC6Zxth2ptP+vI
         nFrXTe9zsheWzo8c8L5bBoyRhavta5Wmue7cwSR4ohEi2z4mG1QfqlpfYVkw4RWJUnf3
         4Stw==
X-Forwarded-Encrypted: i=1; AL+hErFGg9UMZ3OrngQ2QNUsVu28sPVR+23FQgBhlha8zwHPnuX6DG13PcnbLmrLYISqNcqtyMLcLeS2anMc+y4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/sLxYbRouSJIWy5KYT/6KcRkJdxy4sOfVVfcGZJJBZvSgFNIt
	mPDWosuPwKbHNu7tgbcMFMWniNXA3XVHvQj0AFH1R6SQLGlLdeW9vV/K
X-Gm-Gg: AZFdTZenJI9bQ5y4tImGArH396z1X2R3VAXPQhEDN5FeU2euiTvUUs20T9xZK6riPml
	9SlcJj2+j+w3ZciG5/D5OZ55lCyJtj/CUFlzmKnvRzjTFmMp0GzLa+k4vtacZywaRNMgDCPT7xv
	LKdpj+lRnY+VuSjtiOu544JS7zFAhGjwZz222/q5U/Kvxnpi1iBNUaGYmJyX0R4n12YyZmQUUFn
	poDUWRVapJF2x8loU3gcBLgERI+vw8FbwSdXeuJcJsr8efPYYfNpRVq5tf5o7J3ZwAJHBsQfuEP
	DWAZraWDYunDwYp/z4dw36e3b5G9rNzF0OGZwsl+uIgyhRbqgi7ijK5IF3XIn1tzCHhAF41r7+7
	XKgEr9rUE1bfhpwAYigc1bJPtDQULRaD5J3DYoamkktjo0oSCQfePpQQIKkLyVlkb0RmCsISBZ7
	nvrFbysInp1IO5evWPO1QjYNlKJkyWifvxokJGTt0x7CfVF93WpSFwT0A9BFsRpLUjFTrYjxryt
	BZdeU+EXjfz8x/sYA9Ecg2+FwLkw8lTtX9fxWBsUnoROnz8C3K8bNMwwNuTFuK5gnEChU3wWVlF
	sm+bY5tTS8v7Aun0zcc5z4zsnxw39K+GMGIFYTsvzOXCItYqh839ZTRtNKHUM1FY3Imjsw7f6BE
	71g+KjnVFAd3UM0wGlWZ5ugY3G2NBvCFlD5bwFTXRAwc=
X-Received: by 2002:a05:7301:6701:b0:387:428e:611e with SMTP id 5a478bee46e88-389e365231fmr2828375eec.23.1796997468967;
        Fri, 11 Dec 2026 05:57:48 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:48 -0800 (PST)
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
Subject: [PATCH v2 11/17] rcutorture: Add randomized bursts of expedited waits
Date: Fri, 11 Dec 2026 21:56:24 +0800
Message-ID: <20261211135630.1294602-12-kunwu.chan@gmail.com>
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

Exercise the idle SRCU expedited fast path with back-to-back waits
from the same torture writer. When an iteration selects a synchronous
expedited update, choose one to gp_exp_burst wait operations. This lets
one run exercise both single waits and longer bursts without the usual
writer delay between waits. Default to one wait.

Put the old object into the retirement pipeline after the first wait
and advance the pipeline after every extra wait. The writer replaces
one object per iteration, so the pipe check can miss a premature
return from an extra wait while a reader holds the current object.

Suggested-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2 
  - Randomize the burst length when gp_exp_burst exceeds one, using it
    as the cap on the total number of wait operations.
  - Explain what the pipe check can miss during extra waits.

 .../admin-guide/kernel-parameters.txt         |  7 +++++++
 kernel/rcu/rcutorture.c                       | 19 +++++++++++++++----
 2 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a49523c52c759..047185af6ad7d 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6148,6 +6148,13 @@ Kernel parameters
 	rcutorture.gp_exp= [KNL]
 			Use expedited update-side primitives, if available.
 
+	rcutorture.gp_exp_burst= [KNL]
+			Maximum number of consecutive synchronous expedited
+			update operations per writer iteration. When the writer
+			selects this operation, it randomly chooses a count
+			from one to this maximum. Defaults to one. Values below
+			one are treated as one.
+
 	rcutorture.gp_normal= [KNL]
 			Use normal (non-expedited) asynchronous
 			update-side primitives, if available.
diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 9781b7164b94d..ae4d6f266f82b 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -102,6 +102,8 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / HZ,
 torture_param(int, gp_cond_wi_exp, 128,
 		   "Wait interval for expedited conditional grace periods, us (default 128 us)");
 torture_param(bool, gp_exp, false, "Use expedited GP wait primitives");
+torture_param(int, gp_exp_burst, 1,
+	      "Maximum consecutive expedited wait operations per writer iteration");
 torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP wait primitives");
 torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
 torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait primitives");
@@ -1837,6 +1839,7 @@ rcu_torture_writer(void *arg)
 	unsigned long cookie;
 	struct rcu_gp_seq cookie_full;
 	int expediting = 0;
+	int extra_waits;
 	unsigned long gp_snap;
 	unsigned long gp_snap1;
 	struct rcu_gp_seq gp_snap_full;
@@ -1963,8 +1966,17 @@ rcu_torture_writer(void *arg)
 				break;
 			case RTWS_EXP_SYNC:
 				rcu_torture_writer_state = RTWS_EXP_SYNC;
+				/* Retire the old object even at shutdown. */
 				do_rtws_sync(&rand, cur_ops->exp_sync);
 				rcu_torture_pipe_update(old_rp);
+				extra_waits = 0;
+				if (gp_exp_burst > 1)
+					extra_waits = torture_random(&rand) % gp_exp_burst;
+				for (i = 0; i < extra_waits && !torture_must_stop(); i++) {
+					cond_resched();
+					do_rtws_sync(&rand, cur_ops->exp_sync);
+					rcu_torture_pipe_update(NULL);
+				}
 				break;
 			case RTWS_COND_GET:
 				rcu_torture_writer_state = RTWS_COND_GET;
@@ -3534,8 +3546,7 @@ static void rcu_torture_mem_dump_obj(void)
 static void
 rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
 {
-	pr_alert("%s" TORTURE_FLAG
-		 "--- %s: nreaders=%d nwriters=%d nfakewriters=%d "
+	pr_alert("%s%s--- %s: nreaders=%d nwriters=%d nfakewriters=%d gp_exp_burst=%d "
 		 "stat_interval=%d verbose=%d test_no_idle_hz=%d "
 		 "shuffle_interval=%d stutter=%d irqreader=%d "
 		 "fqs_duration=%d fqs_holdoff=%d fqs_stutter=%d "
@@ -3550,8 +3561,8 @@ rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
 		 "nocbs_nthreads=%d nocbs_toggle=%d "
 		 "test_nmis=%d nmi_calls=%d "
 		 "preempt_duration=%d preempt_interval=%d n_up_down=%d\n",
-		 torture_type, tag, nrealreaders, nwriters, nrealfakewriters,
-		 stat_interval, verbose, test_no_idle_hz, shuffle_interval,
+		 torture_type, TORTURE_FLAG, tag, nrealreaders, nwriters, nrealfakewriters,
+		 gp_exp_burst, stat_interval, verbose, test_no_idle_hz, shuffle_interval,
 		 stutter, irqreader, fqs_duration, fqs_holdoff, fqs_stutter,
 		 test_boost, cur_ops->can_boost,
 		 test_boost_interval, test_boost_duration, test_boost_holdoff, shutdown_secs,
-- 
2.43.0

