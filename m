Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918675;
	b=fq4HrtABqcG6lUJqbtmvwbh5PU6yFneVCrWsZKI14WtUbDrXw9RpqgL9T/4X3XcpZZWL
	 Dwwb/MS1gH97QhXEA/q9o8Y6sR4PvcejnlOZnxSv2t9mIhfVOgFTspsK+p3RAxgF7Dxik
	 QjhPqsj4uY4b+VcWy26ydbYpld8RpvOoTvLXpqE0AAYk0uso91WOcZpzcq2//EIF/AVog
	 Xchbgh3YvOkqdgagzuTZ6NHi6UYA49Z6DXdqTIUac1q4Lm5QMIITg2VbTa+5PFFbKrSGR
	 GtwTVYihRHvQyp//EKe/h+nzAozDiAsxzeml/gOYjUzPGZdxZ/LSFz4led9UrLnp2Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TKmsryLjaCINbIHNj2eSJ+s8a+RI0fxs/2DIWYQFwgw=;
	b=acYviRkj9bAusm4IO4JVAvG3wFQtVHVjL2m+ruogz4jZNDcBKyLbQcQPZ9RwVoLsjtCW
	 mividS3dneFO0fF31BAD0ulJOMfEGiAS4Mkla3pWAIBzuscqhRW7x1MMMk2i1ypaclTKY
	 wrqkxrl4q0ICs9qZVqut9m7foGInv/IAsI9Zg20pBzC7oTQFnqrZdYcMZZFKxKu1s3nUu
	 cxsozCMkpXM9I2FUZDMNnEdQcrPxZL0kfEOc54yH86Rhn97s7JkYCzWgSzkgYY6M5OrOD
	 EtlEYOzA9QFIrzFYImY55gX13sV+2vtOgs9MNYwyEpbPtCJBAyvR3rYG5reckYGOpFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="YFY/7nF9";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4336606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4336606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YFY/7nF9
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso114638985e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1795918673; x=1796523473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKmsryLjaCINbIHNj2eSJ+s8a+RI0fxs/2DIWYQFwgw=;
        b=YFY/7nF93rS3huHAOzsv7XKVaSzI4GWw/+F6i181+ohVUm6Zz9stKwbjcgLUCG0S/w
         4fZKwN1J3N5Ursy2nHs3ybYzRUynhEOUSupzW9cgVZ/DRrOFJQ5kfvArJGmjEbWHjy8l
         oVFDnHZAR7hf6l3HsrrF0CdHkLcNeDVJIxwQb2b0yWAUGs3OfmNYQHxuVf6wiXnTMNDb
         G0Fjd7f/W2l1SG2dBuYBvXkumhtlE0pGAl3dNOA7c6x6gDNSu329lQ0OYx1kcw57RZzF
         VYMaWrTyFYimTZvvmiWq37I/yVmeIcCvSQspAGEhndU/pj8xJ9DXg3KC57rxQRReSxbO
         GDXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795918673; x=1796523473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TKmsryLjaCINbIHNj2eSJ+s8a+RI0fxs/2DIWYQFwgw=;
        b=EiWaxqc42PaC8GS1o23Fp8jUMdGgbPisL+RxWXhu78wFpRHOx1qkAxRt99IICNKsOY
         brrqu452TbCNzyprs8Nlkdct0Dhx2CwOTA3q4kcQK/WvJIdt6zEpPYnQGCCPVXlJma8s
         1VOnI6vtwWctYcUdXA6C91BPRwRzGRDP5eoTIyPcShHqff8B2b31j94AVl4sF7Nq3NfN
         31mq59CDOG+g8QuuEwi2SJV/p3upQX1IOkqD7yVS87otnO7lMoNoTICwE9u16002j2cH
         7/Itwm7TxboYEtFvW7k15hL9sDy3fIrW0WRttMjPtVVzwjusI3lyIRccMQWQ4sWfjzT6
         3hyw==
X-Forwarded-Encrypted: i=1; AL+hErHUTHZHdxeBHdgTTA1idwKkZqoVJUUeM6iWo0tZEesSGmJrjAqmf4qkZYHff+SeAgnsv7LEs/9eflaNS58=@vger.kernel.org
X-Gm-Message-State: APuU4Z82uYgTKunZ7FxijsUNtksX/CPBaG8bl0UUzs1Kf6JdbhPNBzR7
	oy9DkuS5/xS+1biSknbyXAQDVOsg66Z5+AbOyvl9TVR79DLgA0j59ZT/lkqzN09wMhk=
X-Gm-Gg: AZFdTZeTfMzH5ycR06eQr6jbt/w4/jlSMrLDNlIV8Lo6st7KNsTK8fCqFQFQ4J4NoS+
	VSd+nRfW3tMrFSydw0BLGcqBlRvlmO3bsfJ9iHOmHxNdMzKbLcrl1WqYzcQakM7fHljflrw4TzF
	28k44JgP7S6awauwbUVzYvMMp4TBEgHXryCUtz6MoauZtytnMv5YouKoDUm5urb3WyHjF0KfUpP
	OnrHgAPY54acUlf/yI04spZfQG5lEWQEgMlGSR0p5HKG3LobzyBl1wwfRg7dUkKhO3DtwCzUlsn
	uSCTWKYVp+ODM8phTxaTN3v1T4P9WAsie5303LZjWaeWH/Ed0wl5n6dyW2Q54wm46ZJnu/Nd5T9
	GudWItnnA6CkZ6r6k3nOIwa678/MMqhpQKgC9F9A+griE7rlVt6H+H/WkAcyQsxwTjgMwYeONtL
	3sOrH0gLxYie+8OKkauhJNJ1ihM2uhDTK18VMGscskKu0R6AzeNmOm3+Gx3QWeT9KTLKway/LzW
	DaETkmwuBLcEoHJ9VoHuyTZ1aez5SYSOmw49CeM64oB/qQNNuXMCxdXsV09gUbhQCfCKZyyciJS
	Q+2t0dvqQ9FOSbV68RJVN/nsW1htMYP+EzRbLdO/t01FFzWQLqtdzRe7kD+nSwEkgrjtoVKq7Ni
	IJtLOV4gX
X-Received: by 2002:a05:600c:37c9:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bb887fe7f7mr507676165e9.5.1795918673416;
        Sat, 28 Nov 2026 18:17:53 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm750281535e9.9.2026.11.28.18.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:17:53 -0800 (PST)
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
Subject: [PATCH v8 1/3] sched/uclamp: Use wrappers instead of open coding UCLAMP_FLAG_IDLE
Date: Sun, 29 Nov 2026 02:17:46 +0000
Message-ID: <20261129021748.8707-2-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129021748.8707-1-qyousef@layalina.io>
References: <20261129021748.8707-1-qyousef@layalina.io>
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

