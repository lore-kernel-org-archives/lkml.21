Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515966;
	b=tkgPYrCTtGVF5p2AAi7oPYWgZ3u/F5jP3JQbzEffrqWY0u5C7uGWxuwhpxNus5Qui5Qu
	 pJHDv6HVeLNMjbRBezWTg7kVsbnKbSgPSF2RS4MDLfI2TXlxTqEFq8b0ZgrMUy64A4JPv
	 5PyPdz7dHFJI8Zo3P2Fdxlby++QKGFsxYqXMQ1095tM9dcFAxDsT8Gh0XqjLVM+kWGnd1
	 ELFv2LHGdGAhmGRTlDGXQIBMJP7dU2fRKqgRQXyMcvEDYfnhXmLdxw+7Do7RF/KTvG0dP
	 2YZTB8aSPnP1ENpg/ByW86ldny99VDUB28Ry3dQ1q7IWEqgmFfOsbxk4ks2CU4Nau+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515966;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=hPKi99mj7JvzrmTMYj8kn/OxZ5FlrLNoHmG4DbqKkvg=;
	b=2BM/4O665byByVhXabO9v43DXsBoAQX4cl1Ag27ndJh/96ZK5FUh+VjZ3K2WiOfAXt5W
	 bRlba0InZI8Y3H/+all3OXnAsyyjqfZZ695FFT9q0INnRLWXK07/5etEq29ZZ0A0xE36n
	 RGTfVm0zXwh+jIzxUlprdIaitIXK+offyl0Tg38JojJYY8tWOAy/x4p6HO6sNgqcdQAA5
	 aPtuuzbLQFHJqd3MQqUfMzIDt00IOziY2U8lDgKgRg0Yy8lVHkPL19GBxqC4b19wkKzel
	 mNtadJjGWXIm7yz8+dzNjaCR0MPKKAeAPdJ+hJXcvUM2Zbtz6fcO6DoieTTd/vwcxPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HHicMWH1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=j7QNYqMw;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA33D606A31D;
	Thu, 17 Dec 2026 13:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA33D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HHicMWH1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=j7QNYqMw
Date: Thu, 17 Dec 2026 13:59:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797515963;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hPKi99mj7JvzrmTMYj8kn/OxZ5FlrLNoHmG4DbqKkvg=;
	b=HHicMWH19oCJguanF3nlDnZf91WLcmRvUChsvo/g715f8Dcp10KFYTSuIT2ap1uuZE5tX7
	m+tkUjmIVMQGiAXXrVF5etFPZZZIA3QtagT5LyQajdZ4oWk/M8PuWu1y5APcBHfBthPoqr
	/2Sdqg0HGphyW2W+Rhu8jLGFNKC+6O5uAk0lDNKVVvgrkhPC/yV8kkqYPkTNvrlw93VswA
	Q4YFK03yQ368bNzPiiQEW44WwEtKpJ8cKigqO/yJjec4lsDsA3c2d9fhEjJHQwFUv3Nmq+
	MvrbFtKD7kRDSDKnFkpcsstw6cxccLmdPAdVzea9dWC8znwNG4PzSYMCpwJ0mA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797515963;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hPKi99mj7JvzrmTMYj8kn/OxZ5FlrLNoHmG4DbqKkvg=;
	b=j7QNYqMwPtyczOHT86B3q+BhIY201u0KnVFojVai7N/LmF0tUdM2NOG4sOjdb54BKLSQBa
	E/KZFMxL42uRC1Cw==
From: "tip-bot2 for Ingo Molnar" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/cpufreq: Improve update_hw_load_avg() comments
Cc: Ingo Molnar <mingo@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Lukasz Luba <lukasz.luba@arm.com>, Qais Yousef <qyousef@layalina.io>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179750475403.3929465.9360280146344342216.tip-bot2@tip-bot2>
References: <179750475403.3929465.9360280146344342216.tip-bot2@tip-bot2>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179751596300.3929465.7101548033126894498.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     225ee624ae3a8f070d51f99429a895faa3de765c
Gitweb:        https://git.kernel.org/tip/225ee624ae3a8f070d51f99429a895faa3d=
e765c
Author:        Ingo Molnar <mingo@kernel.org>
AuthorDate:    Thu, 17 Dec 2026 11:43:23 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Thu, 17 Dec 2026 14:54:00 +01:00

sched/cpufreq: Improve update_hw_load_avg() comments

Fix typos, grammar, capitalization, spacing and phrasing. Also
remove an unnecessary newline between comment and function
definition.

Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Lukasz Luba <lukasz.luba@arm.com>
Cc: Qais Yousef <qyousef@layalina.io>
Link: https://patch.msgid.link/179750475403.3929465.9360280146344342216.tip-b=
ot2@tip-bot2
---
 kernel/sched/pelt.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/pelt.c b/kernel/sched/pelt.c
index d10d57b..cc3c1c6 100644
--- a/kernel/sched/pelt.c
+++ b/kernel/sched/pelt.c
@@ -387,20 +387,20 @@ int update_dl_rq_load_avg(u64 now, struct rq *rq, int r=
unning)
=20
 #ifdef CONFIG_SCHED_HW_PRESSURE
 /*
- * hardware:
+ * Hardware:
  *
  *   load_sum =3D \Sum se->avg.load_sum but se->avg.load_sum is not tracked
  *
- *   util_avg and runnable_load_avg are not supported and meaningless.
+ *   util_avg is not supported and is meaningless.
  *
- * Unlike rt/dl utilization tracking that track time spent by a cpu
- * running a rt/dl task through util_avg, the average HW pressure is
- * tracked through load_avg. This is because HW pressure signal is
- * time weighted "delta" capacity unlike util_avg which is binary.
- * "delta capacity" =3D  actual capacity  -
- *			capped capacity a cpu due to a HW event.
+ * Unlike RT/DL utilization tracking that track time spent by a CPU
+ * running a RT/DL task through util_avg, the average HW pressure is
+ * tracked through load_avg. This is because the HW pressure signal is
+ * a time weighted "delta" capacity, unlike util_avg, which is binary.
+ *
+ *   "delta capacity" =3D  actual capacity  -
+ *			 capped capacity of a CPU due to a HW event.
  */
-
 int update_hw_load_avg(u64 now, struct rq *rq, u64 capacity)
 {
 	if (___update_load_sum(now, &rq->avg_hw,
