Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504764;
	b=DiSa5wggoHhGM9OGuyv882mcv3KaZ0yZWqyFhefh8XIeHcWb4CY7ryfTOro2enVH9l0g
	 7pXd4ADYIOtYmvLyvS+44e7ZS3ixo7lewRHgepqtTtFTQqhH87WzZq8lSWtYIHhyEzCOz
	 GOI8r6muMpbeeGZppKxYnK4rzKU0HtpVrY42gaKeDWOjFHGWs8wp0gDNQmv35FlfPVrI1
	 kC3FgrNVOAiODzM6r9Ex+0amyltyjGIoBwfSv6kn6A/qKkC+jpKXQ9+L9cWO8pWk1gEQx
	 qu++mP7+27YqbQGsmHZvo0qa/jh5Zu8OdVjPfuf52y5s6fPPd3DtE3eunPqPD0zKvGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504764;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Gv7ZuTYvzzXS9j67oDmjqmtxuZQcivw/xuK/PQz8zNM=;
	b=Wn+QyDv5bY3pbcuaNV8qdDGSa0BDqC+u+u8yJD/eqiwkZjd2/5VIAKLBRhT4NsMFdsoV
	 tn4Q3T8AliAyh4/00oAvyxLd54GJLce3npiQt5GJT6TB3sr8x3ks+5y2pGwmVvZnVP4tk
	 Yp2j5FlUEoRmVyvC+eSidLfy6gjmacnUq/jSgCOA0dNd0nBWRO4VUiknc15ObraTF88X0
	 OVsDM8F3PQzolN4eHNf7V5Cd2j/56RH5WQy0wDIRs3AfWTMZk/JbcHmQH2v+FUql+ca93
	 8HMrmBSmFno8tqxclOpb3jwZz1aSd0BPDJw5ZkNEy+Fb/38Rz1sB32eTtz9TlyWOYiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ERqWgbt4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pFOZzbK6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7668E606A31D;
	Thu, 17 Dec 2026 10:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7668E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ERqWgbt4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pFOZzbK6
Date: Thu, 17 Dec 2026 10:52:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797504754;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=Gv7ZuTYvzzXS9j67oDmjqmtxuZQcivw/xuK/PQz8zNM=;
	b=ERqWgbt4HCqyTVlXeIBWi46SjxGizLTCkbtI22te103pQmCBps+wOqbN3jntpBG6+Pfkyf
	TuPe35pfmIaCwWeWGYjxbfjTozytz57xVOYztpcgJHkA18IM1eKcsviXsw7X2GvbpZKWaC
	A1beVBsfNX4zm8/HCsZccOOmYJkVmffPQV/f1+xeAbnUEen1Vtx/YPSzWgCE0NKrTDdYMk
	Ujilj+tecXOhHXw10JzhXrSDqxt077yR6ZlR0+9PC97tFaB5ajSIr5zDOm43ySx7C1O8px
	T7XrMyXVfjw2ePVtm1u2xmeffCpaq9nEI1+CvOeRpt6JIGG3CYm4cMWcmpapBg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797504754;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=Gv7ZuTYvzzXS9j67oDmjqmtxuZQcivw/xuK/PQz8zNM=;
	b=pFOZzbK6vCiIuFSa4W0xSF1Ry4XbIGGFW5g8Rem92WOmcRd7B9STV3ql51b9pruqecI6mk
	IxNupAMPUdcbC9Dg==
From: "tip-bot2 for Ingo Molnar" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/cpufreq: Improve update_hw_load_avg() comments
Cc: Ingo Molnar <mingo@kernel.org>, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Lukasz Luba <lukasz.luba@arm.com>, Qais Yousef <qyousef@layalina.io>,
 x86@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179750475403.3929465.9360280146344342216.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     1cbf1dad77b33b6a63de4821d86c4a71c60572cc
Gitweb:        https://git.kernel.org/tip/1cbf1dad77b33b6a63de4821d86c4a71c60=
572cc
Author:        Ingo Molnar <mingo@kernel.org>
AuthorDate:    Thu, 17 Dec 2026 11:43:23 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Thu, 17 Dec 2026 11:47:16 +01:00

sched/cpufreq: Improve update_hw_load_avg() comments

Fix typos, grammar, capitalization, spacing and phrasing. Also
remove an unnecessary newline between comment and function
definition.

Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Lukasz Luba <lukasz.luba@arm.com>
Cc: Qais Yousef <qyousef@layalina.io>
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
