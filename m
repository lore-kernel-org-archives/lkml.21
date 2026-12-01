Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141996;
	b=OOXtKh3EPW8q5tiCOUxFe0h/J77jLFeSxeuXXUf5cTNgO+ne9Bb7VTsrioNKfnfv50HJ
	 IJr18eW847teO0pP3fydCEQSGfxcbRwCQa+rDa1VwtZsZS3yJJQ4vZUGrEtd/u3hJUvBN
	 JZ8DUvAlj553ga/Fs4wSWQDhSUjC+BWxil2McyUwXvVJGVsEcYpCTzQ2AefmC4LaOMHAf
	 x7cZaVOFQ6A4AfUtlZ2EmjGVJ9RFbBuEJRCDp+5npH4My6yQaNKyGMH+1519Y2Obz37/w
	 skcU5KgKv16O3uAyNzO6+oy0fXTDLhEbiGOjLlny0cBURvVzjreGl3e0m3/UI7ZWOTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/oTzkDdKjk86EZs6B0Sd0wYpg/YDEHfPPwe42pLuDjQ=;
	b=Vz9UY6RBoMO8uUnuRho0IPssjyTcGjEOp3fEXDHglZptlacemvdxWt7Q9239N3uGIi/g
	 WuVgKJ2k7o0igw3he5GyzuMlY9v8uF2SnqEobdj4s0AlAkxSoXuDX92GMu0sqIjt5EHtn
	 p7a/pm1yl5X7K/aDN/1pe6SoRMDkKXs+0tq4yunp8jnrtTV+vHN58dTG8ZoCrprAT2+Ev
	 WCOI9aI5T24KEqVfGzOik9TnU6vkaKoskdK6BQg+Ka92tQLp1vjvWKWfnbrOupTf//IZh
	 FI76ONF2qwfHmQ5dBAEJE2hIWCheRksHR7tDhISAuGecMNSYkLhqjnvw/+IFg8aWhxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vs9THy4C;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B10606E602
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B10606E602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vs9THy4C
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so1024786eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141995; x=1796746795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/oTzkDdKjk86EZs6B0Sd0wYpg/YDEHfPPwe42pLuDjQ=;
        b=Vs9THy4CV0bag9OYNjIVaG3f0r3KM7J8zR8DNZ6Iz4N0UsaI1aOgs0Jqmr6BEcsvRC
         Frk/iGM8m7oHCVpE1mopnzXoWvdUFNkq4pDvwLsgHIjtV/FsH75FW7JovNPPnsMN/Uhi
         ZxxS/73XT2nPJYS1nti5uernfAMHrs09ghGOYIg3UsXswkWYgYPpxAwjQLZTdd70zhVc
         pWMxOZ/6eyZ0kQj9egwowSdAVRrm6K1m76UU+4jq2/5GZNC/mgZ/Bl51qC03dWo57vZx
         LosoGEpMhylhn6c8MyZXn8ujtVA+bl5iARfP9mPK4NhaY7L1i8/QZ4PyI6skN8zAzF41
         K+ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141995; x=1796746795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/oTzkDdKjk86EZs6B0Sd0wYpg/YDEHfPPwe42pLuDjQ=;
        b=LYQgbzAj4Xdq91GVpOjGLfOjDKbL+kfMuGh1qW22HENwjQtbI4B63mSjt0RyYIRMPh
         F0X8oX7a8CvT2zxSJ/wbWIy42JHjhELECOmRU+P0GB+iq1FjW/KApb2erWdIHVMNOZ/5
         SBbfpjw8NnsEp/PYlE2siBOj+VKqA67sBGlH4GLfnpJ+DuFd1tMEUYeWE15oUyky7EC4
         85cuMRD1aHlQ1ImJFppLRZ3SOUCQoSe0MTgjNQ4cQ8wZUhMKzxOQJk0LgRRYCZf1On6X
         i1y+JQAcBAyeKMnzmAqOLyqoTB2Hr18gmcCQg+9lOdpTMqlpDh0MzNp68S9KweOQ4Xs/
         I71A==
X-Forwarded-Encrypted: i=1; AL+hErEQxA0LSJQEokFLIpgEaBuGcIxp0fWMWC6hkqzVjcUQLxvRyHuTQs/HETKUCeRH+4mk/7ymm4Qg1LKIKZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ed28dLHDvv5p8v4Afy9QJG6ehQBcP4tUzRx60mIiv4Bsusmo1
	PX0vT6zlPWWVRyGSk2t85f//+5ebJQOmP6pJshzayCzNVDMF39koIGb0
X-Gm-Gg: AZFdTZczaeV0wEkaMCYG7og84d7GPVDyTwpjykGofeRghx3BJuiZJhVlM4DEsX8pYAp
	FB9yf3NCefdsBGwzMpXb2fbW5p7YJrKXrZzj2OofIaHc1hBQHKxDEURjEhjEVHgA1UAHmJdQx3W
	rdnfp+hb3yQgtKLdbxKA9r4SOcQJ5jdpslYsE0/sviF9Vuy40VtuFFBvTwpEgTh8Xfr9W/To1iN
	AGBpzCDF8X6q/87NBWY3pQM8FK9CjfAFn9A0+K5P8lG5SgClL4GN7MeYtWv5HiGAKbSgbg4/9ym
	dbEK8fKYMgs812tLLRBz9BAIJm2RyhkRLIlXf3yB9MRb8rbTeMCwggtNqf3tSuXNZtvm0yU9L5Q
	KUkXngy8EDgY7uGgK09YeZKmpQ5Jo/2XTfjf0ZrGvPfEYORxHyjUkRw8hQnOy6J1MKvtPaFDAUc
	iCesg4yuw0sNNS0H2kNdxfvHTaUDnF3EZbuqeFewJuTzex5+Sak+5UHU3L0JTk4Bv1st/4PLdqP
	NgoqF41J5ShnTzKQG1w/6WqtQWbOX1/R489bO2XfqyV1mpMsnfLwvM41FXFVb/R/w5HpLgL0Z+b
	gIk2+e7/uWmt4HwbijBJ2PjcDVuEVgXAzjShvU6pPng184Fz5LhwcBPncQHKgSAuFopRfMxhfib
	tgq0ttV0=
X-Received: by 2002:a05:7301:460f:b0:386:c850:1f25 with SMTP id 5a478bee46e88-386c8502211mr25178231eec.21.1796141994293;
        Tue, 01 Dec 2026 08:19:54 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:53 -0800 (PST)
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
Subject: [PATCH 11/17] rcutorture: Add consecutive expedited waits per writer iteration
Date: Wed,  2 Dec 2026 00:18:09 +0800
Message-ID: <20261201161815.1637481-12-kunwu.chan@gmail.com>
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

The writer normally delays and publishes a new object between
expedited waits. Allow multiple waits per iteration, defaulting to
one. Advance the retired-object pipeline after every wait.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 Documentation/admin-guide/kernel-parameters.txt |  5 +++++
 kernel/rcu/rcutorture.c                         | 14 ++++++++++----
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a49523c52c75..b30a473a35a6 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6148,6 +6148,11 @@ Kernel parameters
 	rcutorture.gp_exp= [KNL]
 			Use expedited update-side primitives, if available.
 
+	rcutorture.gp_exp_burst= [KNL]
+			Number of consecutive synchronous expedited waits
+			per writer iteration.  Defaults to one; values below
+			one also perform one update.
+
 	rcutorture.gp_normal= [KNL]
 			Use normal (non-expedited) asynchronous
 			update-side primitives, if available.
diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 3b01c2e5bb5a..8905abe8725e 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / HZ,
 torture_param(int, gp_cond_wi_exp, 128,
 		   "Wait interval for expedited conditional grace periods, us (default 128 us)");
 torture_param(bool, gp_exp, false, "Use expedited GP wait primitives");
+torture_param(int, gp_exp_burst, 1, "Number of consecutive expedited waits (minimum 1)");
 torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP wait primitives");
 torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
 torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait primitives");
@@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
 				break;
 			case RTWS_EXP_SYNC:
 				rcu_torture_writer_state = RTWS_EXP_SYNC;
+				/* Retire the old object even at shutdown. */
 				do_rtws_sync(&rand, cur_ops->exp_sync);
 				rcu_torture_pipe_update(old_rp);
+				for (i = 1; i < gp_exp_burst && !torture_must_stop(); i++) {
+					cond_resched();
+					do_rtws_sync(&rand, cur_ops->exp_sync);
+					rcu_torture_pipe_update(NULL);
+				}
 				break;
 			case RTWS_COND_GET:
 				rcu_torture_writer_state = RTWS_COND_GET;
@@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
 static void
 rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
 {
-	pr_alert("%s" TORTURE_FLAG
-		 "--- %s: nreaders=%d nwriters=%d nfakewriters=%d "
+	pr_alert("%s%s--- %s: nreaders=%d nwriters=%d nfakewriters=%d gp_exp_burst=%d "
 		 "stat_interval=%d verbose=%d test_no_idle_hz=%d "
 		 "shuffle_interval=%d stutter=%d irqreader=%d "
 		 "fqs_duration=%d fqs_holdoff=%d fqs_stutter=%d "
@@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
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

