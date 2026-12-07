Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637789;
	b=T9w0jAHwhOL/95RUoq3n24w8wsTrkDWEfluRJbARMwB7IIot6Ed1NFIEfvxzCeTBqoHE
	 dnkD2e3/tHokbP/hXr0fcftZ7Z5SMFjGWeWQ6ATi//Meyx++uZIjers7kk+AEAINsb3UF
	 m7NlFUy79X0PVlbElvMlCoRPSu/EiRjjwLrTXycmaMAs1QflXDxdvPl4P+cpOJkcKdCpj
	 KaKwfd+mHYCfi+U1RFnPP8z6g74nzqW+48wFRGlQ8mJH0b4tVivFrzofidTpXtY9B9UmR
	 HrOoNoT+5rfEgG4S1rRMFbbaijZq/twCNE9Jk36K/ezmEhGl2e5fARn0FFED3w8LnSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637789;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=RRXbROHcbgq9n6c5aP6e8u9APZuggstc+qAmWtuIvvg=;
	b=z5p3tKJuq5DchMjto1w5CxLmzsWLts2b74j/TCIGanD9C2XHKHEkupAiR6ZkhCwecKP5
	 qgUZ/XEejsHvSanWBk8sGDhUK1O5z8vAkFHcqPpXZtRNkkQrCxOzs99MnYtKB37kqOTJx
	 bj8ywQ3yr3GeknL2zLqr68oGflKfX2VkzN4312WLF63sXD1bqgPK1n5RwcxCYf4EumHZa
	 UZqwOh9h04I131ozdNomoXvUw1k7jHNXPNzV5xmamOQWrHk9cGd069XEgdNrlK5Qqgj6T
	 bgs9j+7XcPAy5PxwFEJDkluXbBN+y1U93IvjbHKlRpVRJDAybeqUCIAR6H+dTPdyPiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4m3eG7EW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Q+u7XY4j;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69834606A322;
	Mon,  7 Dec 2026 10:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69834606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4m3eG7EW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Q+u7XY4j
Date: Mon, 07 Dec 2026 10:03:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637787;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RRXbROHcbgq9n6c5aP6e8u9APZuggstc+qAmWtuIvvg=;
	b=4m3eG7EWYNydXtnD78FEudV6x/bgLhCFBl5d7+jS8qUfvBNFAP9D+K4SWerVEVxMF51rKV
	mFYYXDZQlf4xVXUBYD+gPR+A8PmKzQlQQXr++ctkRUp5z2utAeU8gO+spbglgUF2AoQoqt
	ehFvLiagckWlmuTOOl/JUxCT4+fW5ngKZC/mwiXx2+Ny1yFF22D2CI4JmiurY7GfYStK8o
	2X/OgwyePb1oxngRidksQuKXHp26TJBhgBFtRgP3hCPAkEt81yFIXVpjgW6zTchVXxHrKA
	S5hzqeU1WCnWUu23/MYsBZu6YbnRSvvgwomd89PBAIcr/6a+AZtKVtVE7ene8Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637787;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RRXbROHcbgq9n6c5aP6e8u9APZuggstc+qAmWtuIvvg=;
	b=Q+u7XY4jOcq8UESDx3CqGwzzMHsbvC5uxqcKckk4I8bGezYqjtW0laKvLn8lrof4sjhFrh
	Iaz++IbzOPo4kmBw==
From: "tip-bot2 for Chen Yu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/urgent] sched/fair: Expand SIS_UTIL scan depth for small
 LLC system
Cc: James Buck <jbuck2005.linux@outlook.com>,
 Vincent Guittot <vincent.guittot@linaro.org>, Chen Yu <yu.c.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261127094038.3422499-1-yu.c.chen@intel.com>
References: <20261127094038.3422499-1-yu.c.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663778575.2286038.4716466604818994813.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/urgent branch of tip:

Commit-ID:     c8d7d8951baad1e88a285148ced25a6173a70c00
Gitweb:        https://git.kernel.org/tip/c8d7d8951baad1e88a285148ced25a6173a=
70c00
Author:        Chen Yu <yu.c.chen@intel.com>
AuthorDate:    Fri, 27 Nov 2026 17:40:38 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Mon, 07 Dec 2026 11:00:40 +01:00

sched/fair: Expand SIS_UTIL scan depth for small LLC system

It was reported that scanning more CPUs on a system with a small LLC
benefits the workload more than limiting the scan depth, because
scanning more CPUs does not cost much and work conservation is
preferred.

Expand the scan depth so that systems with fewer than 32 CPUs per LLC
behave like a 32-CPU system. This way, the scan number can be scaled up
for such small systems.

The effect is as below:
nr_idle_scan before -> after the patch
(LLC =3D 8, 12 and 16 CPUs for example)
Cell format: util_sum : nr_scan before -> after
Load% =3D util_sum / (llc_weight * 1024)

  Load% | LLC=3D8            | LLC=3D12           | LLC=3D16
  ------+------------------+------------------+------------------
   10%  |   819 :  7 ->  8 |  1228 : 11 -> 12 |  1638 : 15 -> 16
   20%  |  1638 :  7 ->  8 |  2457 : 11 -> 12 |  3276 : 15 -> 16
   30%  |  2457 :  7 ->  8 |  3686 : 10 -> 12 |  4915 : 14 -> 16
   40%  |  3276 :  6 ->  8 |  4915 :  9 -> 12 |  6553 : 12 -> 16
   50%  |  4096 :  5 ->  8 |  6144 :  7 -> 12 |  8192 : 10 -> 16
   55%  |  4505 :  4 ->  8 |  6758 :  7 -> 12 |  9011 :  9 -> 16
   60%  |  4915 :  4 ->  8 |  7372 :  6 -> 12 |  9830 :  8 -> 16
   65%  |  5324 :  3 ->  8 |  7987 :  5 -> 12 | 10649 :  6 -> 13
   70%  |  5734 :  2 ->  8 |  8601 :  3 -> 10 | 11468 :  5 -> 10
   75%  |  6144 :  1 ->  7 |  9216 :  2 ->  7 | 12288 :  3 ->  7
   80%  |  6553 :  1 ->  4 |  9830 :  1 ->  4 | 13107 :  2 ->  4
   82%  |  6717 :  0 ->  2 | 10076 :  0 ->  2 | 13434 :  1 ->  2
   84%  |  6881 :  0 ->  1 | 10321 :  0 ->  1 | 13762 :  0 ->  1
   85%  |  6963 :  0 ->  0 | 10444 :  0 ->  0 | 13926 :  0 ->  0
   86%  |  7045 :  0 ->  0 | 10567 :  0 ->  0 | 14090 :  0 ->  0

It was reported that with this change, the regression was fixed on Orange
Pi 6 and Radxa O6. Since Intel servers usually have >=3D 32 CPUs per LLC,
this change does not impact Intel servers much. AMD servers have 16 CPUs
per CCX, testing on AMD Milan showed no significant difference on
redis/mysql, and a slight improvement on hackbench/schbench:

  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  hackbench threads+pipe
    num_runs:      5
    host:          AMD-Milan
    kernel:        7.4.0-rc4-sis-patched+
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  G   FD  | baseline s/se% | patched s/se%  | SPEEDUP | RESULT
  ------------------------------------------------------------------
  1   1   |   6.352/ 7.57% |   5.680/ 5.74% |   1.12x | noise
  1   2   |   6.225/ 8.75% |   5.624/ 7.27% |   1.11x | noise
  1   4   |   8.834/10.23% |   8.799/10.24% |   1.00x | noise
  1   8   |   4.833/ 1.70% |   5.060/ 1.72% |   0.96x | noise
  1   16  |   5.471/ 1.61% |   5.551/ 0.60% |   0.99x | noise
  1   20  |   5.220/ 1.17% |   5.298/ 0.82% |   0.99x | noise
  2   1   |   5.558/ 6.23% |   6.114/ 8.63% |   0.91x | noise
  2   2   |   8.056/10.44% |   8.029/12.53% |   1.00x | noise
  2   4   |   5.292/ 1.26% |   5.152/ 1.89% |   1.03x | noise
  2   8   |   5.493/ 2.15% |   5.403/ 3.38% |   1.02x | noise
  2   16  |   5.557/ 1.68% |   5.407/ 0.88% |   1.03x | noise
  2   20  |   5.224/ 0.68% |   5.341/ 1.19% |   0.98x | noise
  4   1   |   6.047/ 2.89% |   5.797/ 4.41% |   1.04x | noise
  4   2   |   5.597/ 2.19% |   5.791/ 1.77% |   0.97x | noise
  4   4   |   5.397/ 1.62% |   5.501/ 1.18% |   0.98x | noise
  4   8   |   5.468/ 2.67% |   5.155/ 0.95% |   1.06x | IMPROVED
  4   16  |   5.989/ 3.31% |   5.507/ 1.36% |   1.09x | IMPROVED
  4   20  |   5.267/ 0.79% |   5.101/ 0.60% |   1.03x | IMPROVED
  8   1   |   5.322/ 3.12% |   5.273/ 1.96% |   1.01x | noise
  8   2   |   5.531/ 2.38% |   5.367/ 1.64% |   1.03x | noise
  8   4   |   5.672/ 0.70% |   5.814/ 2.60% |   0.98x | noise
  8   8   |   5.037/ 0.93% |   5.100/ 0.97% |   0.99x | noise
  8   16  |   5.455/ 0.45% |   5.290/ 0.39% |   1.03x | IMPROVED
  8   20  |   5.388/ 0.36% |   5.285/ 0.18% |   1.02x | IMPROVED
  16  1   |   5.519/ 2.49% |   5.296/ 2.10% |   1.04x | noise
  16  2   |   5.398/ 0.77% |   5.503/ 3.05% |   0.98x | noise
  16  4   |   5.274/ 1.72% |   5.363/ 1.72% |   0.98x | noise
  16  8   |   5.416/ 0.37% |   5.185/ 0.20% |   1.04x | IMPROVED
  16  16  |   5.596/ 0.41% |   5.337/ 0.24% |   1.05x | IMPROVED
  16  20  |   5.292/ 0.88% |   5.076/ 0.55% |   1.04x | IMPROVED

  redis (redis-benchmark -t set)
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  THR | baseline rps/se% | patched rps/se% | SPEEDUP | p99 ms b/p  | RESULT
  -----------------------------------------------------------------------
  4   |  1492165/ 0.76% |  1480823/ 0.00% |  0.992x | 0.541 0.546 | noise
  8   |  1665556/ 0.01% |  1665501/ 0.00% |  1.000x | 0.490 0.489 | noise
  16  |   984279/ 0.60% |   974545/ 0.00% |  0.990x | 1.124 1.109 | noise
  32  |   887091/ 0.01% |   883212/ 0.44% |  0.996x | 1.713 1.721 | noise

  mysql
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  THR  | baseline tps/se% | patched tps/se% | SPEEDUP | p95 ms b/p | RESULT
  -----------------------------------------------------------------------
  8    |   151897/ 0.76% |   152428/ 0.54% |  1.003x | 0.07 0.08 | noise
  16   |   294014/ 0.59% |   296699/ 0.28% |  1.009x | 0.07 0.07 | noise
  32   |   386817/ 2.18% |   377835/ 0.31% |  0.977x | 0.09 0.09 | noise
  64   |   560950/16.97% |   481494/ 5.68% |  0.858x | 0.19 0.23 | noise
  128  |   752079/ 4.92% |   729685/ 3.89% |  0.970x | 0.36 0.38 | noise
  256  |   772771/ 0.62% |   771630/ 0.21% |  0.999x | 0.79 0.78 | noise

  schbench
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  T   WRK  METRIC   | baseline/se%   | patched/se%    | SPEEDUP | RESULT
  -----------------------------------------------------------------------
  2   8    rps      |  1683.8/ 0.04% |  1681.3/ 0.10% |  0.999x | noise
  2   8    wake_p99 |    10.2/ 1.96% |     9.8/ 3.82% |  1.041x | noise
  2   8    req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
  4   16   rps      |  3369.0/ 0.03% |  3353.9/ 0.44% |  0.996x | noise
  4   16   wake_p99 |    10.0/ 0.00% |    10.0/ 0.00% |  1.000x | noise
  4   16   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
  8   32   rps      |  6724.6/ 0.04% |  6722.0/ 0.16% |  1.000x | noise
  8   32   wake_p99 |     9.8/ 2.04% |    10.0/ 0.00% |  0.980x | noise
  8   32   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
  16  64   rps      | 10933.0/ 4.10% | 11179.8/ 1.80% |  1.023x | noise
  16  64   wake_p99 |    12.0/ 0.00% |    12.0/ 0.00% |  1.000x | noise
  16  64   req_p99  | 10051.2/ 0.13% | 10051.2/ 0.08% |  1.000x | noise
  24  96   rps      | 12970.1/ 0.22% | 12971.0/ 0.48% |  1.000x | noise
  24  96   wake_p99 |    13.4/ 3.81% |    12.4/ 1.98% |  1.081x | noise
  24  96   req_p99  | 10179.2/ 0.21% | 10185.6/ 0.21% |  0.999x | noise
  32  128  rps      | 12613.1/ 0.09% | 12667.2/ 0.11% |  1.004x | IMPROVED
  32  128  wake_p99 |    37.2/ 3.55% |    34.2/ 1.43% |  1.088x | IMPROVED
  32  128  req_p99  | 10467.2/ 0.59% | 10358.4/ 0.06% |  1.011x | noise

Fixes: 61ea17a63719 ("sched/fair: Add SIS_UTIL support to select_idle_capacit=
y()")
Closes: https://lore.kernel.org/lkml/CY5P221MB09262B7D6A68954CC1B3199FBD442@C=
Y5P221MB0926.NAMP221.PROD.OUTLOOK.COM/
Reported-by: James Buck <jbuck2005.linux@outlook.com>
Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
Tested-by: James Buck <jbuck2005.linux@outlook.com>
Tested-by: Vincent Guittot <vincent.guittot@linaro.org>
Link: https://patch.msgid.link/20261127094038.3422499-1-yu.c.chen@intel.com
---
 kernel/sched/fair.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index cf9133e..becbf92 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -12937,8 +12937,9 @@ static void update_idle_cpu_scan(struct lb_env *env,
 	y =3D SCHED_CAPACITY_SCALE - tmp;
=20
 	/* equation [2] */
-	y *=3D llc_weight;
+	y *=3D max(llc_weight, 32);
 	do_div(y, SCHED_CAPACITY_SCALE);
+	y =3D min_t(u64, y, llc_weight);
 	if ((int)y !=3D sd_share->nr_idle_scan)
 		WRITE_ONCE(sd_share->nr_idle_scan, (int)y);
 }
