Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113568;
	b=Xhh0rVHcaCM6ZjQsMlwhSqpp/UwRbCoRyveRyDE8gNcUnDdemFkuG/J0sGmSeluQH1d5
	 d9zUYmrvi+lnz40RYXqTfd/hOcU2jhK7slrxxItyVcGD3g0c3LHJK2634bqYNs82p/Zd6
	 /Kc9WPAjtovbGHuwh9+V8V0eT5HfUCnzNJJohoYKYJnz51CaJ2SpX65HnausF0Lqu/exZ
	 hnu7fMKsaOuxL2ihPUCvh8HLKemMYvIOI02C+7EbNju7REZX/IXmRTXFiFzr0Tn4+OSGf
	 KBxoYL2ZHfIAke8QZx1p4JbO4E/gSJA+x0hmtQd8/Kj5R83emU2Dq7xIgW8udTc9pjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IDYQ923i9EN32SWOcrjMFVXRqIbFT68oqrZB7X4Waog=;
	b=DD9I7qUwavX9CqoJdcT9TR+tTM/lSCFQlSdIHE9ScZf3D3+dnyCSz7riBkE9gUhQUoSw
	 oI4OGnPl38zYqP9H6+eJPFrJ+KcVnrHIF36YZvpZGWcZ/15h5PVMGJkL4dGCxQFRg7hDN
	 wdx4ObEFg+BEjUANFWHiidDZLN5CHewFujXJqayGwLbfGoHW0BFzV/a337tSPLzBbte8r
	 qS4HB9og3ZeSCxShWDxZ9tfk+k/O5Ok75TVdiMigrdl8QQgp9O2y97p2IDVMA9TKvQO9i
	 D96G8Z4T986xUv4tqnh9q8ipeBFMrlB/mr5VI0lMbFl0sx42DumHniPGvYqTtK5jf4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtmJ5uvD;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C096B606A32A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C096B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtmJ5uvD
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1914615c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113567; x=1798718367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IDYQ923i9EN32SWOcrjMFVXRqIbFT68oqrZB7X4Waog=;
        b=mtmJ5uvDK81EvfW8EvOYCKp7C4vr9/+bv0BUIU/DX/zcgwHHj3IXUUMLVhsPC27B3S
         pdiXPFl+w2T8jRl3KJW6/bUZPaB2KndTDB7K2nsOibevV87EC0JBB+96Bz/quqP+EuSY
         DR6n4kt2Qr8Mu112+BCtOq69V/wKmkVgCABuN7ulu1euxc80L/Rrtlvkwiqt+2CRSkKg
         iTIfGgdVDM6wyn6AkmhZUWbC/Iz6MLWsaPZWFqTUjoXEsWyd1g+QFYadiAkUtEBmA87v
         anulpaOOPc/Kp//u+we38lxE9j9bZrF78+UftKXs9xZBEXjwYP/05UE1rNOvCBUm0RJ0
         P46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113567; x=1798718367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IDYQ923i9EN32SWOcrjMFVXRqIbFT68oqrZB7X4Waog=;
        b=W8BRAsGK1gXPCucnqNcPeOuxO4DHZ/4+quI1z/OoUBDv/BuSPcd6WfnyfFpTLgz/gs
         c66YF7RnJVrOkxc/XEkfl+I5/yvN3ha5ur4tI8OzDTvjJiMLBDbO/4Ju6X8scAEINofr
         HWouyHwEv2BzmLAwNLmfU0dQ5KBWa9jkfUF/X08oGFjhgPHa6aCvTbu6O8tYMpeblXEn
         m7hcwnB+GRKwki4FOEnyseISR+jrES1+9OSWRvf1ZOII4sIJU76+pJ5IcrPcuOBf2nmh
         WL1dPyWy6Qs3XPdBOgW2AUy1KJZEltS1aKfE1zZN04qbO7fVUo77MgbyAoxLSsLyBDog
         OhZA==
X-Forwarded-Encrypted: i=1; AL+hErE11K3t2c1wRBVN2Zy7fYVkNd/WsWIFQlhXq1kXD+NNhH3bAdpj0NvROQaOcloIWNPoGfhhbDgC0MsxiKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG838DcCOODS7gVVvoB+PeqNd3G8fyxRZ192pllBP7okok51pTc
	jove+bgIiRWje63lwCIZlRw0r+4X01CpOt6D7WukXWzcw55cObX89F38
X-Gm-Gg: AZFdTZci/ZR2QtxjcqZ+VCqx0fMan8V+LSeJni9XisQaLVf9PL6JTN6ToJufbyliV44
	89+4YpO8z6XXjaFezHMQ6rw/lHEMXS6yRfyEkqddlOV9P9jofUl/0V5C3P/vfZjt5O23yAHWzmM
	JIgUVc5T+0+IhXz/kpFXAWf5ENvSouCYkxMULqe1BShrSBb4wKmgfYBE7QItdkUkPzSG66kCsoQ
	NkLwQcLeSBaTc6BgKSmnbUUlwPuIRRrMAedVUQ2Y2NS2UyZZtC7UmmO/9cj90AJWDkcNuUSL+EW
	j2KC7TEx7iwLeWDyLBlkZ/C1DrfqeTc4LczzmVW6CZT6dkPPEnqbX1EDqpPjdF7VXUHaEI87IkJ
	jh1Y0uG4QAZ3pFFcsxZEiFwfYLjZJv6zY/HqA+1KRez4q0CJArkM/gfOWAENqTxmYLWvfHHkuZb
	3M/QNLFOEtImbYBJRHoVh+wG9am2dOP7hOdUoRlvC7n2kNUULD/aAtNM8sCwc3U1B3DpPUhwD9u
	CCb38hYjAfxfzJ1LZQEAL3+qCRO2UjFDF5ffGEPbiMlz1FgYsZvKeiyqNJFbRQNLy2yNAjpYuY4
	k8NDqiyPbO2Y2BJjihDqQzY/r02Na/pyTsQujjmPEp9fmD1CjB+g9h3HmApsX6OPz4PtGwE0aF7
	63uVYZubfjNV+2urkbFv88+JUieZvMuirhw==
X-Received: by 2002:a05:701a:cc02:10b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c9b8c2a1c9mr8765072c88.23.1798113566757;
        Thu, 24 Dec 2026 03:59:26 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm54640212c88.8.2026.12.24.03.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:59:26 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 2/2] locking/rtmutex: Remove rt_mutex_wake_q_add_task()
Date: Thu, 24 Dec 2026 19:58:59 +0800
Message-Id: <20261224115859.64364-2-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261224115859.64364-1-jiangshanlai@gmail.com>
References: <20261224115859.64364-1-jiangshanlai@gmail.com>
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

Commit 9321f8152d9a ("rtmutex: Wake up the waiters lockless while
dropping the read lock.") split rt_mutex_wake_q_add_task() out of
rt_mutex_wake_q_add() for __rwbase_read_unlock(), which wakes the
writer directly now. That leaves rt_mutex_wake_q_add() as the only
caller.

Fold the helper back into rt_mutex_wake_q_add().

No functional change.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 kernel/locking/rtmutex.c | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 5a9534c715b8..fee426104369 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -548,26 +548,19 @@ static __always_inline void rt_mutex_adjust_prio(struct rt_mutex_base *lock,
 }
 
 /* RT mutex specific wake_q wrappers */
-static __always_inline void rt_mutex_wake_q_add_task(struct rt_wake_q_head *wqh,
-						     struct task_struct *task,
-						     unsigned int wake_state)
+static __always_inline void rt_mutex_wake_q_add(struct rt_wake_q_head *wqh,
+						struct rt_mutex_waiter *w)
 {
-	if (IS_ENABLED(CONFIG_PREEMPT_RT) && wake_state == TASK_RTLOCK_WAIT) {
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && w->wake_state == TASK_RTLOCK_WAIT) {
 		if (IS_ENABLED(CONFIG_PROVE_LOCKING))
 			WARN_ON_ONCE(wqh->rtlock_task);
-		get_task_struct(task);
-		wqh->rtlock_task = task;
+		get_task_struct(w->task);
+		wqh->rtlock_task = w->task;
 	} else {
-		wake_q_add(&wqh->head, task);
+		wake_q_add(&wqh->head, w->task);
 	}
 }
 
-static __always_inline void rt_mutex_wake_q_add(struct rt_wake_q_head *wqh,
-						struct rt_mutex_waiter *w)
-{
-	rt_mutex_wake_q_add_task(wqh, w->task, w->wake_state);
-}
-
 static __always_inline void rt_mutex_wake_up_q(struct rt_wake_q_head *wqh)
 {
 	if (IS_ENABLED(CONFIG_PREEMPT_RT) && wqh->rtlock_task) {
-- 
2.56.1

