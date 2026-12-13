Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151709;
	b=kAR+PfnxgQplLMgz5JBjD2ULGRPrHyIbNFAOBlNyhhGtW4KS6NxZCvqOPCTBwKsGoOzz
	 tTpYy6dASCZwmsvk0JbRoNI93hDXb8VOHSPx0kAnV94QPGIeEqLU7OuycJGJCi9At2pKy
	 qG2+HP79uDAgwrFGWVCizpAR879mfudw02hpHAw+jXl7UQsYCokYdG2l+/JhzC6doC0gP
	 D3Bi9UcV/FkANBKzSTNdiJJWxX0jaxVGDpvtNFpKbWy7P3IzD9Od/t2MPhY8xE+i/Xy6J
	 49mtwYxLhYt1kNKMalzIf86r+k4MrQ9goDwjTmFvoygvG4ItVQsXSbppD5LxWK+H35g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2DV61grgcg3FRv0IGU1KaDCjZiF159EnQ1nOGc3Vuhw=;
	b=MVJ4RLBJMVz6OLeI7ildr6JuQVs2W8wHtZskSpZpQirMQsCTqLcoYnNc9PLCJdbi9D5s
	 4ke1yBoGLUI25n/QbaYnEL05hR5kGvg+jS3hiwDxVO4Tyj+eWSHTDEruYCiP+NnHTgIYL
	 UNZAeE4ThA9io/aBkRE5VQOg9Yq9P/ZbEeelYjVCHu2dvKkdoryqFq7NKrHQVipMEhhQm
	 2e4NlGWgzzNqsUcGf9WIqXGHcHw8n+XhikDcexUHCUqHRezbrtA5jk4NMoIEhcvu3Aa4C
	 /yo5VAMJWM+pfMRbKmRLo6yiBNGKzL4v67hYU1gOzU58nqVTx4H0ttOEazgEkS9d1xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cAmx9CRq;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DE0606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86DE0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cAmx9CRq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so6500135e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1797151708; x=1797756508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2DV61grgcg3FRv0IGU1KaDCjZiF159EnQ1nOGc3Vuhw=;
        b=cAmx9CRqRMagstruC2dDGlXQkz2jLXFR5rZybETQGVObjuxN17JdYbn/0LupAA1rJm
         cs1rpEDuLRhpsY4T4wAWLE1WYIjYiUHpm4iYpazv8GyJrB2YMCkAsE0MHvgRZ4TraWOb
         fgIyzzwSjMYBwN++1efnKoUkJg1856rO0+EKFF6h2lIF137AbYIi8PlRWF3paxEennrB
         /Jz+VREWavOEaYNaXITw8Kf48JzXV/RS7071BQDofV9GThMQiqXgmtXSoILhKlypD6Nz
         9RubOpRfmBsIFWPCtMUc3EpJ9lPJbyahTYj3uuWy/35VHwmT+SWQBxTpv5Aj0cdv5o9K
         MLeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797151708; x=1797756508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2DV61grgcg3FRv0IGU1KaDCjZiF159EnQ1nOGc3Vuhw=;
        b=MnbQVe5P0k3ejS9rx1FTG1/WqPKEW4l/rEPVmI2WAfPSdz5Fbab4WxJ+63SvOutsJ9
         n0B95wbXT/TLiv0btn05cOChcKN4HNt8SK3sg3eucsFFN1Ry9l7/A27nry59nRw6rYh7
         WUYtfPY8QzhcqvwVFTBp2hR2w4V6qA/xHwkIR6U+wHic0zVCueacvSmNaI1R8xdLlPJg
         HUw3fEiCWBXtuFbqVP1ALD/7rrygTDwdur6lDjpcMxvoQ9QmPIamCAH/EXbCjPaWifs0
         WQpCiN+1AcSfsN20omRu36+LzDcExQWr44v3z4Cn0l8omeBr3GDxKouCjr5bSozkqVE3
         VQHg==
X-Forwarded-Encrypted: i=1; AL+hErEmwfjcgNLGt5AHqUVoB0hzBCAbRl+iHNHMTb0+0xwDFTH08dBOSgeiE6xNbmgtKQ2p9a1jPExpdiCBgRU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IRaB2d2gIgvh5ic/eUi1s1LeCcZvkLDoHhbkJX+kZ13K3CuJV
	USqG+mLfc1psEtREz7Jfsd5jTlVtb1KIVhj/VBL9G4VpgS5Z32GYNIogYAPCWlciKrI=
X-Gm-Gg: AZFdTZcdncMid0ymNzV0FLLEHbU+cADJIpLuQN2TjxLMdp5g3+dtb164Qo4FRRTmNQY
	PdisYCliNs+KpyD6wmi2VQQaOQRXAkpsa16dUNz8k4pnSohVY50ekOnRRW1atOHKIVij6HWeDj3
	kSnnKzJNIQVZj62JjCdk7wrO/gNDsl2D4d3LSPq+DK+/e6wmf5i8iLcKBYBLMko/M18JM9rF4ia
	Zxhck8UweePXU/MthqsS1VMTfyZf4mxKBIM63pIELp2nK5+KkK+HQwP/71012ZWPYMhnIbfrXNB
	Ef9JZiutf3Vgqt8bMCcUg7CCbD/vSGE4q7YzRxEB0UEeOaW8pOux9XNv/igtHga+dkAAdIQXJsz
	ZeOKW8AV4mXJ7/rwZdwWm2sJHNg8Ghq/XqTt9eulBlAdX8U2mViskStt6iovBKZlpPwYQw7y46b
	83SwDQpzrabpdeqimUbfDyJRFl8GS2h+N5NZincyvikHC3pSYD9hnI4a6ZSVa2/wzXUvIRXhwDU
	sFDM03TpMchqEXtWegRgI4YYRhfcVKJ4Vt8M4Og7A8crAdxcbUTNB2git/BiytDg3whfl62N61T
	2o4UU6WgrM1KE7Ln3SoGqdP+KUlZRu9ddy8MzqM19VQa13IOCINRYMB1W7x01esvxT9IfaTSG+e
	sf+Dq
X-Received: by 2002:a05:600d:82d0:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bc34d4f02dmr73668595e9.15.1797151707510;
        Sun, 13 Dec 2026 00:48:27 -0800 (PST)
Received: from aerith (host86-135-109-125.range86-135.btcentralplus.com. [86.135.109.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm2448125f8f.59.2026.12.13.00.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:48:27 -0800 (PST)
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
Subject: [PATCH v11 1/3] sched/uclamp: Use wrappers instead of open coding UCLAMP_FLAG_IDLE
Date: Sun, 13 Dec 2026 08:48:18 +0000
Message-ID: <20261213084820.388080-2-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213084820.388080-1-qyousef@layalina.io>
References: <20261213084820.388080-1-qyousef@layalina.io>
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
index 4d6353082339c..0c4a04f62e7be 100644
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
index c6337416d03d7..e37468e119004 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3854,6 +3854,16 @@ static inline void uclamp_rq_set(struct rq *rq, enum uclamp_id clamp_id,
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

