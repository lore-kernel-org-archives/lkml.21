Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414111;
	b=LXf62KsdVQvWxxuXXpDAhwfNeTQ5AFxLh3hga8n12o+87M3GVF6iVKekQD8lkkuW8ZfP
	 01a9pGZhuWIKhz/kLHJ7ce5z8W2NumeiQ06RRk5lVRuDQe+o1g5SDu9X/wO3lX7vnOCQf
	 k7GLi/7qhQoiQ1CDuqV60ClVnqAc+jL7T7OVX2u17asTpacesF9G/H865/vqNr4vXW/Ev
	 F32GZjncn1gfnnvTyx276+GcDwjMSHEd810S9E8ba+9rgYSJw1W/vuoX4vrbvgnDEll8g
	 nnpnLCVoJsQx/yC8IS5J98OPnZ2phwgF0J/UsE+W3VB7QHR8maASo7StWpN/2a6IGAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/RMsJfD3x4MHDR2nEwAhnD04tjX06DeKVX2dXTgKVks=;
	b=0k/t5Wd3BriqC6fxpVc+nuj8j48tBsG9hvvx4/5OmRVY65Cfc21ye/JPKUfBaWq+aVrZ
	 cljy7HXkxc+ZKiaIcMvAnFNOR9R4bEevJQC/l3+M+eQny/nepE8hF2YVj9q8x97hwq51n
	 ZjGSKT27xONG56x/V57gS+ZfvpCFS1wTLrPsfdqg9c7D5hRXYOtzZEJV/SjPnxogsp0Oj
	 i9D8zk98JA2lM0xsSaXsdR4A4Q9tRmZOn50rTk7VMMjxhWnT1qARKymQ2SE4F1XWBr1h3
	 KXsOPnEi1I6x4IhFY8t8SLRWySeSvwJ8tdQqeIxLpaCkTRxkAGIXBNFvL2q/BWtgv2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e3Wv8+aM;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FFB606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e3Wv8+aM
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso1139418f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1798414110; x=1799018910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RMsJfD3x4MHDR2nEwAhnD04tjX06DeKVX2dXTgKVks=;
        b=e3Wv8+aMXbgkISntNS5yG/Qs2ysuzhh3hE6goTK/yywZ3AhepwKkR6OxMF0kgn+jsL
         6WevxcZ6x6TeCAPzsI1kvk6be+/+Fy9AeAMVD+9W2TMnn6zhtiPmznPyG56BhKgQ/Ku9
         vFSZvX0TbFWi0gT4OO74v4QceEQgGb2BQZgqYLInwo7sO9X3m6R/zXnzdH/pCfAiYHQK
         3V+eV+RCD8YN+uEg/6JGnPqbWHt5vwtzIv/XR9VJA1556dVfJk6IQyHvbFxfvVA4bXIF
         oFSADJ3rTRdkAR8c6dwsxCzNSoPbmh3NOmvrMHRBDElA7qLOU2M4PgO/Yr08eijAV02d
         T/Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414110; x=1799018910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/RMsJfD3x4MHDR2nEwAhnD04tjX06DeKVX2dXTgKVks=;
        b=hIdHZyvx+lYvXVplErxnbo9G++N6a2HzGjQ00Rx3x1N9sbwS/kYdDXtiVjQhCqTpph
         kGMORUMTz/iGk7rj33E2TsnTIWw+9VUNvwKorbQCaPD4xelKfwBcmANrUuJQgdNooYtQ
         iJFJM/4fpu/v7q9Mk13pYnfcrMp3nQM2KFVt+btwLWVLhXZytDlljkZ/UkjJFhm9lSPQ
         TJIdBm8IV1J6B45d2AMYS4cHxaPAQb/sF7T/AN5x7eHxhVo/Vab5nlLm5CJ4Vef6v7ds
         fYyYLHPjX3lSXmFAlZZtyncsMHahxXKeA7O65GoEdDGBhYNViOri/7KjcD6FBbzIpLeU
         HmgA==
X-Forwarded-Encrypted: i=1; AL+hErEVFXP0xmwr2k8cHvI8alr8IaN9EEQmUlYFTDRcGTvh87igPH+eDC4UJQ76B7FyXxBW99WxnjXkHzWZUxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGfillf7D/Tj7JOo4t4Oq0iTqrQ9Ivo04p0bFyZAsQOjrqNZys
	Rcw9xt5IK8UY8vpULb74zPauBuoWFN2tTGpbNhevp3+xR6H2wIhC6+Kae+oEC3+KVXY=
X-Gm-Gg: AZFdTZdBqmIfm3f0N8vDoiJBoqZPy5SUtMu/EfBhiHVGT4AO+ZEN88Ega1GlUGUdIZ1
	CW5OQuvFPC7XCZTqliwHttm8fhiyO4TSUlbUHm9dPVULwS6n0fnl19BNiIaxxurUsFw6IHhAz7i
	/OLLNHpewDxjBA14lcRLOOKMEIIGm6t6z4okokDPvQJo8pPA6rTldZWJXLOcm2StiMTAo8wvnVm
	HZ+vnzl0laCX6Oyr+sUVo2HQL84QAFxlk0WAsPcOJ1T6s71KAkL7vW28Pn/cM6jkKAitL4QAxWc
	TinKnBB4LuYXdosYHeKSC5uB18sW6oreabU8yVpOOJ1trQPMNqKZ4ZdAkR6FR8w9N+NnYqeNZla
	9fiM/P2CedeKlcfAu08mDBBgMKebeElw3M5SX558bb2HUOnUqSELLusa+rwZc/x5lUpO1uZ9ROm
	P0Mk2YZM5366hOKuMM/GAQvejww2U5gG1T4909nIro5LUCWNzSU0o7I5CwqaaX2wAhx51LPwVh9
	8tO0+KDAh2Er7DU3L8U7+xRiMFNiRFWhW49aZUqJ05aFy/1MR7E8xHzaR4jE1AkhACLvCAYnQa3
	z42YmM66YKaKi/PQTxzaKObQPP9aMVFBdrxtcvb5duc=
X-Received: by 2002:a5d:5d86:0:b0:4f1:37a2:ce2 with SMTP id ffacd0b85a97d-4f137a20de6mr23590811f8f.40.1798414109833;
        Sun, 27 Dec 2026 15:28:29 -0800 (PST)
Received: from aerith ([37.38.24.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm33880340f8f.55.2026.12.27.15.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:28 -0800 (PST)
From: Qais Yousef <qyousef@layalina.io>
To: Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	"Chen, Yu C" <yu.c.chen@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org,
	Qais Yousef <qyousef@layalina.io>
Subject: [PATCH v4 10/11] sched/fair: Disable util_est when rampup_multiplier is 0
Date: Mon, 28 Dec 2026 02:27:19 +0300
Message-ID: <20261227232720.37002-11-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227232720.37002-1-qyousef@layalina.io>
References: <20261227232720.37002-1-qyousef@layalina.io>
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

util_est is a great feature to enable busy tasks with long sleep time to
maintain their perf level. But it can also be expensive in terms of
power for tasks that have no such perf requirements and just happened to
be busy in the last activation.

If a task sets its rampup_multiplier to 0, then it indicates that it is
happy to glide along with system default response and doesn't require
responsiveness. We can use that to further imply that the task is happy
to decay its util for long sleep too and disable util_est.

Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/fair.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index d13dcd88694c1..6f69eeea6ac85 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6028,6 +6028,13 @@ static inline void util_est_update(struct sched_entity *se)
 	if (!sched_feat(UTIL_EST))
 		return;
 
+	/*
+	 * rampup_multiplier = 0 indicates util_est is disabled.
+	 */
+	if (!rampup_multiplier) {
+		ewma = 0;
+		goto done;
+	}
 	/* Get current estimate of utilization */
 	ewma = READ_ONCE(se->avg.util_est);
 
-- 
2.53.0

