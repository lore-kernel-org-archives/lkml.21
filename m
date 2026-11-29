Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977660;
	b=TeOIHVLdM1Egui1FTpQ1YzLI16UBmL+3yj0BpGkpBb/esPhMELzzCuwtQPYi+ndyCaKv
	 TH09dV8jeIzObqBIvMFCVE+m7QeHVJx2VfjWnMXK9laaWFM/DvH9l7bIamwaQzfAFaMBC
	 PhulsDv5i2F+bhe4gJ9f1ToJ0BKnfEC44mlhljl64Kol4KVWy8jo4IxdiAy6Fd+npSLIV
	 EP7FJUIUrikzBVdn1zl/NaRub3eHod7LajG0/KH8Mnar6FHFQTiqEm1G2UU12HbBtStHi
	 d/lqH86j5TH+4ewsWrws22RcSibUZC5A7mCjDFLth4Mu9i1bDxWFV1HvoVlpgB1LFlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TKmsryLjaCINbIHNj2eSJ+s8a+RI0fxs/2DIWYQFwgw=;
	b=jmHQ93oz0RAs2SjYmJ7uQGIQIBtKCUOCmrb3WcMOwZa857bUl69qG+tJdWfWty+QnjS2
	 J6do/9APg7q0DRy7IfpqSMHF5xBBgJggnodfo+MT4+GEv43eDHDGdM9nFbdqPx8Rco0Vt
	 EIQakBW1hmuwJZ825wMiSMXwn46ruyigJ6MlqWuP74wdgtAlCYaikdzdan9vtFKuvHFgI
	 k65OlnQp3Fot3iqn2beDpNroODysQuvIy2VCJHXYb6aXanDRknsAJIzRcWfKGClmolFpf
	 kFyO1O9aVKkvnx2avhoxhQAhbcZaw9MlvOdrT1a4pqykxCVdeUPfukvZdphkI3kghVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IkS1lJ2Y;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08605606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08605606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IkS1lJ2Y
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so47181845e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1795977658; x=1796582458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKmsryLjaCINbIHNj2eSJ+s8a+RI0fxs/2DIWYQFwgw=;
        b=IkS1lJ2Yg6NDncPEBFRLWr8gGRgTQlOUJpLbgmr8eXbfCRb1BOUaKxJ64ktEBmUDYk
         mhgATG4UrCilmBBJaS1ots+P7GHu10HnoB4FX9inoz7T8pcj8HHVuFZMmCXDPxBdZx2M
         6rxdtIxNHNjERu9xkq7gpBDsOIylic/Pwas/++FW9NJATPi9kYFKCXNs/VWBn+TXR8L1
         FsAlgjg8Uf5G426qkTwKPOiUH4jBiyVrlJ2YDcabdY4CD6I/2TL4r6yPFB5ndiaOvbLS
         9f1GhtSsAvluCKsgukH8EqLgWn22VXNAuBmE/rLfBc7aUe7MiRPOoR1aiUl7lKh2ILlr
         ZVVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977658; x=1796582458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TKmsryLjaCINbIHNj2eSJ+s8a+RI0fxs/2DIWYQFwgw=;
        b=kfH9lmlFF8Cb+7uVFpt2IXxlD6Vyn4KvE5+3q9P7+vkbXJfSY6fFDZg0S7lNPoYvUt
         5Ibx46Cwc6DSN2AbcRuOmbiGYxSSGTVaiu322uk/MXUlVC+xi7sCI2xyfAvyNGudGMz/
         SW6KgySPUIZycy1SHs9TYYnpEE1nO+G2NzR8tjXSahP3AhDr4iAp0TY1A5cgADlznUAt
         hUMzqGxr93CX0bxyUWXHmOk6rY7dKdAIc8OSkekjrqAw8n2k9IaPsMHEGFWU5IedH4gz
         O4zE8OrCuwn2kfbqqZtU1ReSuh4mj73W4Zn7ycD82AVjMoFSvT17B1wRWmabzLCWN657
         QV1w==
X-Forwarded-Encrypted: i=1; AL+hErGxvtZL3T95Z5+RMLo63zb9faItTn1EObGpnhBmVRHWbJpotq6MnJY35z3EOEyDG4GyO9RM4Ek7O8BHZz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/t6lJYBJxJZzmuH1fxCglXrUO02tOsL+TDSt7UQDxM7tVt12FT
	BaHnkttq5qqhdEgOGxhrITGzLUt91T8kAgB2CZoSGO+tWI9kdT953jw+OgJk84dm2do=
X-Gm-Gg: AZFdTZdIypVB8yXFjp54hh2GvIM/x/yHCOyjhEVkU6lnBOOJosmnPxG7fF8qt5LncFV
	xJ2PuGvlc7mzbUR8vl7rKzOpHtdNSvlSax5XJ3Vq+E0942xYRd+wmbWI5j4YOsWE+FuITYsesEd
	TJLy92uU14NJwfBb7Qus/KOD82qnT8tNu8XJIwSjnkShavSMg+47LGk6PYiGEcpMZ20TjdxYlWU
	SfjvwY2r9lWC2WFmiXCvPYQL9iO301YyVRdfiCV/dbNH/SuuajOOPKT7uWf/7dLhQ5YxAJgz19w
	FMjxWX8bh3apYnsQdSWjogDjD7XeZQ4KC0EOakJk3ROb2LUGCPNFox7Xd97QeVRFFeIpLzQBtN/
	Hy5L5L/4kywBskKUVM1t/QT+nF3adzrd/he+7Jx+fMR8MCoAJd/0PsTX4qnP353UGYSrTqGMrsz
	u3XQhGNqdEyJe++jSjBhTgL0RY0rWRlm5U4nHApijGxdscjf8c6Ub9fht+ZdlWjBvVSXSnHLfdn
	Gnb6YHcww1N5eOwfGKLDuwNqvuSYi5GUF6T6mCI2qeAk4A+cqRyRpYyY6jIVNUmuBsAJ9iJxfis
	NY5qWRHvLPKDRuqHroXhmT7UY2kPioop0jt0rNBs8AUOJU4GK1b2e65pBuQdhdnBGso4k24gjoy
	WxZtGDTI9
X-Received: by 2002:a05:600c:46d3:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bb88812200mr672068585e9.17.1795977658241;
        Sun, 29 Nov 2026 10:40:58 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm490361645e9.1.2026.11.29.10.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:40:57 -0800 (PST)
From: Qais Yousef <qyousef@layalina.io>
To: Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	linux-kernel@vger.kernel.org,
	Kayra Cizmeci <kayracizmeci@gmail.com>,
	Qais Yousef <qyousef@layalina.io>
Subject: [PATCH v9 1/3] sched/uclamp: Use wrappers instead of open coding UCLAMP_FLAG_IDLE
Date: Sun, 29 Nov 2026 18:40:50 +0000
Message-ID: <20261129184052.15594-2-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129184052.15594-1-qyousef@layalina.io>
References: <20261129184052.15594-1-qyousef@layalina.io>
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

We already have uclamp_rq_is_idle(), but it wasn't used everywhere.
Replace open coding with the function and add new wrapper to set and
clear the flag which enhances readability.

Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/core.c  | 14 +++++++-------
 kernel/sched/sched.h | 10 ++++++++++
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ea89471d4743c..0062df1fdaaba 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -1654,7 +1654,7 @@ uclamp_idle_value(struct rq *rq, enum uclamp_id clamp_id,
 	 * max-clamp.
 	 */
 	if (clamp_id == UCLAMP_MAX) {
-		rq->uclamp_flags |= UCLAMP_FLAG_IDLE;
+		uclamp_rq_set_idle(rq);
 		return clamp_value;
 	}
 
@@ -1665,7 +1665,7 @@ static inline void uclamp_idle_reset(struct rq *rq, enum uclamp_id clamp_id,
 				     unsigned int clamp_value)
 {
 	/* Reset max-clamp retention only on idle exit */
-	if (!(rq->uclamp_flags & UCLAMP_FLAG_IDLE))
+	if (!uclamp_rq_is_idle(rq))
 		return;
 
 	uclamp_rq_set(rq, clamp_id, clamp_value);
@@ -1918,8 +1918,8 @@ static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p, int flags
 		uclamp_rq_inc_id(rq, p, clamp_id);
 
 	/* Reset clamp idle holding when there is one RUNNABLE task */
-	if (rq->uclamp_flags & UCLAMP_FLAG_IDLE)
-		rq->uclamp_flags &= ~UCLAMP_FLAG_IDLE;
+	if (uclamp_rq_is_idle(rq))
+		uclamp_rq_clear_idle(rq);
 }
 
 static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p)
@@ -1958,8 +1958,8 @@ static inline void uclamp_rq_reinc_id(struct rq *rq, struct task_struct *p,
 	 * Make sure to clear the idle flag if we've transiently reached 0
 	 * active tasks on rq.
 	 */
-	if (clamp_id == UCLAMP_MAX && (rq->uclamp_flags & UCLAMP_FLAG_IDLE))
-		rq->uclamp_flags &= ~UCLAMP_FLAG_IDLE;
+	if (clamp_id == UCLAMP_MAX && uclamp_rq_is_idle(rq))
+		uclamp_rq_clear_idle(rq);
 }
 
 static inline void
@@ -2150,7 +2150,7 @@ static void __init init_uclamp_rq(struct rq *rq)
 		};
 	}
 
-	rq->uclamp_flags = UCLAMP_FLAG_IDLE;
+	uclamp_rq_set_idle(rq);
 }
 
 static void __init init_uclamp(void)
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 32f76551a0c5e..7b7291da1fde4 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3853,6 +3853,16 @@ static inline void uclamp_rq_set(struct rq *rq, enum uclamp_id clamp_id,
 	WRITE_ONCE(rq->uclamp[clamp_id].value, value);
 }
 
+static inline void uclamp_rq_set_idle(struct rq *rq)
+{
+	rq->uclamp_flags |= UCLAMP_FLAG_IDLE;
+}
+
+static inline void uclamp_rq_clear_idle(struct rq *rq)
+{
+	rq->uclamp_flags &= ~UCLAMP_FLAG_IDLE;
+}
+
 static inline bool uclamp_rq_is_idle(struct rq *rq)
 {
 	return rq->uclamp_flags & UCLAMP_FLAG_IDLE;
-- 
2.53.0

