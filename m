Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046633;
	b=ALhRVgmjIZ4+4q+ersXkaB6qlK/N4Z1mrz4xdXfOeyFpoWqfE0t7d3fe/xgt0925tlTp
	 t4r1HOwECwCCVA4lcdcOg/OS1yrVciedZrqXtOdg4dnvmmCAUDKYDTGWIZRwk3wCuetOD
	 TpVXGQ8hgPKKST5CCz5I4SzLeSV6Z0upQxHdF+yD0xmSOnL5rvImTaURluC7bkS2Pnu5m
	 7IGaQ7dWWWtXhYbAw5HhVX9DUGCETif9oAlsNQxUq0u3QRCTFZCDRfvUrG/b8czzQMgWA
	 D/rDkEAARRZCJxETwW+pHSI9bcJ9NEn70JmabDWixY0MzhL3Vxl1o1ap88P2hJcl7dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rtfUW9QIqCnsNmyQhE7NlRfNQHVr34eP3cWady6TeBI=;
	b=LVFNjzUI7dUUkS+Rm/WgrMOy4I8hLw/PdAyXLHKly0wS0yDbyhFe54K2+1kx8RpTHmzG
	 xbMeaMgNJ4tsHQsayiF0ZMEc5gYEyaBhUmeZTZfDO7/Ms89wswMA2oI8HhV2fbaPvFr9W
	 qeZ7j01Tv4tWzuqJd5QkxCYsxHxfE/8oA3owo0dz3gPQZD167rhFZgxrj19M9FBZR/3Eo
	 OtNq0uS8vCDSPlzGyu0d4a6mhhd4aFVGG8ROPIvAFU24jMpFZQKK7nWLY871V77T0U2Kv
	 xfpukq7niyrYOC/mQVtBg7TRWGHZ3V7EoM1MyQZprdX3Xfenp/sdLo30ygvvtAq6aEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YQ63uqwO;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE66C606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE66C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YQ63uqwO
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a9be758734so6658696f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1796046631; x=1796651431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rtfUW9QIqCnsNmyQhE7NlRfNQHVr34eP3cWady6TeBI=;
        b=YQ63uqwOXrNrskJ5kNn7hBZ37RmsYSS1iTuvY27UHZQboBTcchgnfQzr0uH1t709bh
         tGk6joBx0+EMVWaXY1fA3LuJi/P+lPJgOButxb0fGENi/H7hyWq/gciaaOn/qRTIivRu
         TT4NkbCeHYSqUp2DFeKOrglAdPYqm6pEkvOWUweVx1boonbwO8QCmDU9kbMJ2SuOjdWQ
         Rd3JrUXuwp04n5KrdOB6RaCODaMV2GSqBY4Ua9lu4R3hMrfn7np6yBBxwsApjN3v3TqU
         zXHHV75wfJEGLf61fOEi+kgFeSMuvrD6RfzAlTYtvvAGM/IyyAJ0cO9GRifn6RBjhgeu
         YpMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046631; x=1796651431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rtfUW9QIqCnsNmyQhE7NlRfNQHVr34eP3cWady6TeBI=;
        b=niZANSXQN3jV7w22uQGdUfgaHHEeNx4ghwwdU4ao3oixmYF2OScMnYyhlwiPnbINAz
         3vNg9k01e7+4TFwGhOCXpTnjLppKWsMK2yFTN8uGL1nFat+s0De0B6LUByce7K2N72Aq
         maTlRYKLdPOi2abXKLd8qK6QniQUnFI4jUJZO6Esw425D53M/gfAypisP578bSVikMss
         VGhfCSSms9I3H1qqr3VL9CryY00hVUwpeWEOnslvLWiH7ET9WE155e7ReRdNfOq2/rNi
         Scr4+bZA3H94KpVS7V1AdePgZpjGgLO253fUUXJ4WA33V5j7k1CsoiMxx1trDmCcEYCS
         yl3Q==
X-Forwarded-Encrypted: i=1; AL+hErFdF7wSyra4xmswyFYrBwGo0SpiLoxQYm9TskYLgxLasV18uPncI2rlx9EGLal69I8d063euSKhmVC6qkA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mIrAS4ViL6FXsr3qlpj2N+qK9qYRfoque8mbOhZaJQNTg4U/V
	EYT+WuBT6nMJ7AqBcxd5UPrCme2eer2LARRk6ZLE4cnyMOFrmT5787Gf5+7TGVhFBVQ=
X-Gm-Gg: AZFdTZcVBCPkJ97q+8/0V1oDyQIWn/CBnXt/RdpP4NUjG7IEXxZH421xxRa2WIRiQlm
	izxu/4iGA9zQtaM9swAh4Vnpsikm+p5eLvBc8xJOfwaW4/z6fuPinwNg6TmPigMTJEVc9S1AB7O
	xU5xCI/N/AArAzifNM3ETrCYJcc2fH6HNTXcRe9q5Um0QaMlja9JfVTOIG7nYaW8hQ0x3aFovX5
	/jwddfaS7d6zJKsZg0E0brxFyrPQiW8+c1Qol7LYMVxOZ2qP/DN529+634tbdS6Lj2RuqMY2mMs
	/kc6eE7KN6VQpZLSWpUYRqJvOrOMTfqPw2IDhxgTlriDRAd1u2UsSGTXbV6WPzlUCAWqeJ7l5yv
	JTPdPO+Edm+57MgIfpagkxGp9VeohX3KefoSu6+9wkrJEVJV2U1BkQ/3pEUGMAI6LFxFge/UTku
	4e43PV3M2vUODatHI/p1zm8SvyzOffYQgckOR4hCV006YSsZ+zmuw4xDXmiX4VHyacEHIEYukEF
	hjRY7cmnCKnS5VB/mRSzWr4oFa0BwBvTFfEr5Sdpbx9MP9O8e/g+hjs4/c/ueAHyba4IfHpzcfn
	VYr5Tcf/ORTSGVWzW4djrYKyF+ML7cVYHcSBGzct3tEy+LMJy/knxEE0hG6vSR9ANWcfhQCprIp
	Doj9Vq2Lm
X-Received: by 2002:a05:6000:4b1e:b0:495:5c83:51b9 with SMTP id ffacd0b85a97d-4abb4b84368mr62765004f8f.50.1796046630917;
        Mon, 30 Nov 2026 05:50:30 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm63374017f8f.30.2026.11.30.05.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:50:30 -0800 (PST)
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
Subject: [PATCH v10 1/3] sched/uclamp: Use wrappers instead of open coding UCLAMP_FLAG_IDLE
Date: Mon, 30 Nov 2026 13:50:24 +0000
Message-ID: <20261130135026.163835-2-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130135026.163835-1-qyousef@layalina.io>
References: <20261130135026.163835-1-qyousef@layalina.io>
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
Reviewed-by: Christian Loehle <christian.loehle@arm.com>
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

