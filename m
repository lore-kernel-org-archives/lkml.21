Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998293;
	b=Vo4rUYSZjh55mKMtez4mlxhB2xtDLVX1U+d2lfZYhrk+5mM7e9TNsObrsTiT2C7gl/wA
	 Vb/Pzw6CoEVDEo5mojPq6ekjQOgSl+JS5m1kTIoyoojr2zailCSprN5rxWZWm1vuTTpyo
	 Xf9mVG65PV/YBKtr91iBjzXtXv9OWI4XbuUu/zfqICnlsAtt6dWgTFLT9TPv+Je3B2ndL
	 zolA1xISWVm6C8pCxPMZp1jco5eyYEQdJszjs+2rMTdEMSoxkF6IrFNEvxr9B/yVV7I0Y
	 ca4PdxpDGf0zsWYkCmzjhothjVEWAuBggW6u9fo5ewLtmHM6y/gdJbfT/wCDoP2f9MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9DCg8hhjEiMLC2i0f/iN+dnw0QXNhmKGPfphHIGyvxQ=;
	b=VkigOXskvbW/pXVXQ3I6lTacVly5+TcIE31kndoAOvC15aCnPZ1aAxoBLpU6xuFl3VkR
	 vwcGl5lnkMuCEfJr3M76CSQJR1hDcIqIWM2MX4Z0lkJxfv1qeUComWYTBIgaRhANl2ZoC
	 ru+gG3fhvEpnnL+pDcJcYJQOk/tsl1b61+OmkeuoOKKSISmo7yQn1Ak2ZownIxjWw9UmK
	 55nOxaaJCODIOuPqGj4wCbfa2PcKBmDg6EE96y4zDfxWM8XKjcmawNdwPUM4Me4a1gvF+
	 qTKm7AeuIlJy7hZaJeFr+SKICJFNAfZjSGExFkizLoi3Bc9kg5tY/IR2vALDDNHBMEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=leHfbjFb;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFEB606A689
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFEB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=leHfbjFb
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso572279f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998291; x=1797603091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DCg8hhjEiMLC2i0f/iN+dnw0QXNhmKGPfphHIGyvxQ=;
        b=leHfbjFbZQwqzw5s8fJfk439LnISYytqVdvOfZVl6njRPtWSOHWiG2Cn4szdBN6yGy
         TKc4Ml7coE65gT/jJhKtFKq32kKISQQZn+Dh7MMe7srdJI6z5X36UJdIQsz+dlOBy+aS
         aByrrzwZ8Ew1s12KsnM/ATEkhKd38yZHbzJQRprm7ZvXIHZNaSWV32EvBPxjGNkZOyKg
         crUCuv1AQ5mjaJ0VGkRFo3Szfttx906i+15cJnz7Gn4RAYOOk3hOpYD+yNxb2Yd9+4t8
         jh0zqbu6yhGbcmkKC/rakhYHWqTevrb4pAzlpFQ81sn9MHOFI86AQPrRZ2yWzo9XZiee
         7cQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998291; x=1797603091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9DCg8hhjEiMLC2i0f/iN+dnw0QXNhmKGPfphHIGyvxQ=;
        b=Ix7FIyl25AjnZsplNgmmWbNvy/ysYwwAWJJ3zmhRaydaGCYBxVcyA5R+M7wbKWrCf1
         CF+/QmsQq6+bbOTBcGlUCHiBwEjY7h4DHKtJtEc4EmTWi6mIdHAKIqxERtGMuvVv17oI
         OWeyecq7pyx7urC54BrQeYOG93T/asFPG1465FgNu2ZKD/ymxP2JqoYEjrZLi5x+o4pP
         wVGxDM7mfZAZuQJZ9K0K41g2xvwTBxsNsJXz6AypcMbWS2u6KSVtnDyzmgHE3eNe05W7
         i0TGW4VaqL6DSHOXVlQ+yELeWK0MZiMctz04PZU0h+Mfu2yFmgx4A2ga56SXBNQzeCAb
         FWKQ==
X-Forwarded-Encrypted: i=1; AL+hErEipoNeV5QSeXPW43BgEqqP9tXd8n59V4EDApwdO8TmP8aM3Wm9wwRFYZUJ8947KQVDSKr5XzQXUp5WWkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG966Ty2ziCPPZkCcJ5E3S9iqFlclSTe/omw1iZvI9S+c2yeGDq
	ZagTqx9J0YoollOnzcGhr9YJKZEA9SBj7rqITLxifi93ReffyQCs31Fi3AH71dbqBXE=
X-Gm-Gg: AZFdTZf609aAq/WgaKPTNrs/lHYLSFlo0cva7Lh64V7VKOuY2kGuRvQn1CtzT8ZQNFW
	q/4vXZXOjRx/XNKyXOMueMjYAVWavUm16KE/Jx7txuPG3llZyEk4+YWrJBomDEy4EyzbK2O+kWr
	cn2LYynUzmvb4B3gwJOkYu+zMaV84SqIajWNvFtl+zaIK/qGqHF6/xJQnXDrQEgDjgGd3txafvM
	kN/tN1mG3Thq/wUgAXvKz7IQ8LGhQefhMfLVupHgHca33Vo71D5uEW6zbH+nYs1ZLgEEBBiz/yU
	griozF/wEVqR1BumuAQU3waOuCj0uJ77QICGUkkb0Mi3E7y0KRx7B7LafkWFOYeUkOl5SQQy9/Z
	Siy3tBXTzzGwtvGZchT3/ceuXOEmXYmTcRLwU4fXVtK/aU6ah44OAP3lHHYqbrEVsRr/iTeJbqF
	ujAREySD2M8zoiIC0GETLQtUTwTtqxS+cvCbHqvcQa7DUI2N3IBzW7rQMjPPtr8wPn6+DWnnanT
	LKhRIhFxJ5/cjLmrn+NlIwNR9TarFK7EJ0cpNTD3717gHUPbpRonuHKAFSmwsKDZdFV7Hzq5pXR
	ifWpyCQuDaTPiBpLyfrcUi5gCDWuz6tKjpQbQiGlm/FESKzuwH6UufX9ZrL8caSZPhk=
X-Received: by 2002:a05:6000:454f:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4e33cca1122mr3835640f8f.15.1796998290561;
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:29 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 04/20 v4] sched/eevdf: Reset lag at wakeup when migrating and prev has been idle
Date: Fri, 11 Dec 2026 15:11:02 +0100
Message-ID: <20261211141119.1442608-5-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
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

When prev CPU entered idle while a task was sleeping, we assume that the
latter received enough running time and the lag can be cleared similarly to
what happens for a negative lag.
While migrating the waking task to a new cpu, Check if prev CPU entered
idle in the meantime.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 6a7c7f1ce772..b0bfa5d98760 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -914,6 +914,27 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struct sched_entity *se)
 	return avruntime - vlag != se->vruntime;
 }
 
+static __always_inline
+void clear_entity_remote_lag(struct task_struct *p)
+{
+	struct sched_entity *se;
+	struct cfs_rq *cfs_rq;
+
+	if (READ_ONCE(p->__state) != TASK_WAKING)
+		return;
+
+	se = &p->se;
+
+	if (unlikely(se->vlag == 0))
+		return;
+
+	cfs_rq = &task_rq(p)->cfs;
+
+	/* CPU has been idle in between so the lag has been removed */
+	if (se->vlag_seq != READ_ONCE(cfs_rq->idle_seq))
+		se->vlag = 0;
+}
+
 static __always_inline
 void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
 {
@@ -10098,6 +10119,12 @@ static void migrate_task_rq_fair(struct task_struct *p, int new_cpu)
 	struct sched_entity *se = &p->se;
 
 	if (!task_on_rq_migrating(p)) {
+		/*
+		 * Clear the positive lag of a waking task before migrating to
+		 * the new cpu.
+		 */
+		clear_entity_remote_lag(p);
+
 		remove_entity_load_avg(se);
 
 		/*
-- 
2.53.0

