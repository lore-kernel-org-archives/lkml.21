Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214666;
	b=jDzspYOoR8yCjZieTpr5VFsR08ZDAyanJDSgpn/2T+IJ1uqsrJYtQ37iP/sVmcR4m/yp
	 yI/sCEbKJxZOlmz1pXGhU7ZwGXFKuigO+AoH/DhDB18QA45ZMo8+8IA7tScJ3ck0opkW9
	 wgZs6QXg496vVJi73J7E4AGG4/qUJObIrPTrqOmsXGfsd41D8Fleqg/0FZ4qaCOoHGtWh
	 HX3TfWhDKfRFBrGna1YbfrzMFKzXjZQ3IRuWMz4NswaY0IR5lxy0z3SyrS/XW0lCrH467
	 AEWJRaP0P6lUDLdUasCAROki3Z+ZUYtkj7zTrK47kg9Tr7Iv+0SOcKs9U1yaeKBvdig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
	b=N+2NeLXuawf1ozugWQk284UfA7AbxKP39wNXLcrSQaZFvQK9F56UQfR3KvS5Om1ZsoUT
	 j4u0hM4ccpDWD2Huq/U1jl5iGSrrK9HfoQspN7SjhZo9ASISpK9ty748mtPguFGXhrqqu
	 v68lm56+YReEb6a4DF8C3O7XvO19Wd3JzVVa61p3BWfQcZwBO26DNl8ObIMYASP481bVH
	 ifFZdmOKYnwBnGwVuze1ferr5Vfo2PxUGM/nJ7BXYyqpSLHEglGaTNCQDHr70XCKlid70
	 sHJcaD0yNjYh+ExV8D871gSyp17rSD9YKW7lorP0/QbLu6nGlydnVFQoLCt7wv5Lz8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+h0g89M;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EC560A6F57
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08EC560A6F57
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+h0g89M
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so940824fac.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214665; x=1797819465; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
        b=N+h0g89MHPfEKdG+Y2Zl0WWy8PKyYhTAnYRelPlR+wgk00hatrohIlsTvr9YjkbspP
         gIM80iw+VbrAtkdN6WLJoyibwAMpu5kJkD+I/yo+ivDPEM/SUz0xTPnwpDIMulBdcSMc
         XycEx8SEVkVIuweZJ8rXqM+anzhzG7s5/rd1yPuUN7JmW01dO00Af0DPfI2zWmkbXA7g
         0OpaDxJa98/a3cWJBw593iZ4ukm9t+0nFQ/Qe+AeDZ2j36gvtISfy/WQmJKbGtx6bDcE
         wlpKbapEKElDR6jwadtKWK9Yxu9IIzrL0khGUovS+ALiWkroWJMJsPOejUyaVYSEokfx
         a58Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214665; x=1797819465;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
        b=jD101sJNoVO0pTOBCB/f4w9iNQHJfOu55MJKjm4yF1N8h6koozMU2M1gguArGZ4j4s
         HC9lIyIMNcrM8++irhp29B3Sw9lu1Sp2r1P9mVHU0bxEXkKthVonvVgrCUmSqVmwqbDX
         9XV7H55SAFvYNiHmKMQhaSyZqagd7rBDwtAqq9xYJUehUvYr8Hhm76TCSrZR5o/kYcWN
         9m4frT1xHcX3byMKvJB9pz41BsCQlKNdNitHyhOnk0RymESD7mtm2WUQImuy6z3OomHa
         dzI6BQf1Tbesbpal143sosht73dYO+iC85cc48x5Eu0HIEMJwNQKRZNzNOvj9m9o494D
         cz8w==
X-Forwarded-Encrypted: i=1; AL+hErEkOBzbmf0BvNgWhCHMdJ7g3+Ar6Vk5kONQ5C1SkTsIZUH1pslwWe4nLbn5FZmcKnVLHnS2mB21RUb/wUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfSQ5EqT7jo+dCqWI9vnCGk02Qi1N9VB8Qz61GRgimuZSV7DLJ
	mN941y/Tc64DcPVq4mRERodwf+3vj+HzJslsj5vmL7yezyVihUvu0jK9
X-Gm-Gg: AZFdTZf6uTqzQROd9/JCArsLiPPSMtEAhSrARDI9gV+UKRyLSXhl9Vc94XCY7uHESLb
	XHmg4D0zuBDJzkMbl4eKYEqS5AX8LQdjMBJBmRxMOUZ7t54vdEC89Eo94DQ06sYhHuFDGV2vy3G
	xR6oyR367D2xXyKLK/exfgS6Hig23toE7kJNJU/Sva5/6TPcwTT8y+QowcF62kCStjGQrlfk4fR
	hlFEj7Dftf88pG+6mD9+/tA3XhqShV1BUPpj9Hqptb2eW4uaG1OLPmx+oM4jkSwSSOLJb7V/jYk
	9uh8g1Gp7nAgGITwZQ+o1HeRPqNXMXaBHv/MufC/KR0PgVc47uO0H1I5eTTTExuUh5PixhoFYEV
	a4Wv90S7bFSkiDcYQlNaE0dyjiuNJxD3+S3VkZikT7CpPpzxzckD77pEZbKrWD1vUFKwB5hiGAK
	FQ1Py/WPP3GRLgmDza5taogRhicX7XUY0x9IguzikuHcNHWE3qsKIIiHFtRYGZhfPNpApl/Uiat
	hy0BHJboTYWHA1x3yWYP0NjBBUbhMw2mYYjkp4/MBMHF4TDkE4GS3MmL3ipFB4elcjNpFuIlAUm
	uivxQXFqSFfY1xWCjaepXXdRjLMQrP694D03gGW9Fsh0OtQdNTfvvnc/aJkHSh0o+/aug77eSlI
	ZjWsIFkMK/i1d/NP/SIqjbjsGAXvAr82MAyd6JLePmuFkhLNLEhsPnA16sBtFhNMv9h1Gk867ni
	FDdi27Se8e6l53b8nR2b9QXc0s+HglN+y/V1CsKy2InrdEu5suXMDahAEL8FbuqdMoLirHdZdv0
	No=
X-Received: by 2002:a05:6871:8782:b0:475:e066:770e with SMTP id 586e51a60fabf-4fef21ca31amr4889118fac.21.1797214664896;
        Sun, 13 Dec 2026 18:17:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:13 -0700
Subject: [PATCH v3 14/19] notifier: Add an SRCU call for events that cannot
 be vetoed
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-14-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

If a clock notifier returns an error on completion, the SRCU walk
stops before later subscribers can release locks or restore their
hardware. Only the preparation phase of a clock change can be vetoed.

Add srcu_notifier_call_chain_all() for events where the caller must
ignore callback return values. Share the existing notifier traversal
so both forms use the same locking, callback checks and tracepoints.
Keep the stopping rule for all existing interfaces.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 include/linux/notifier.h |  2 ++
 kernel/notifier.c        | 38 +++++++++++++++++++++++++++++++++-----
 2 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/include/linux/notifier.h b/include/linux/notifier.h
index 4eeae9741a6e..638bdba01bcb 100644
--- a/include/linux/notifier.h
+++ b/include/linux/notifier.h
@@ -181,6 +181,8 @@ extern int raw_notifier_call_chain(struct raw_notifier_head *nh,
 		unsigned long val, void *v);
 extern int srcu_notifier_call_chain(struct srcu_notifier_head *nh,
 		unsigned long val, void *v);
+void srcu_notifier_call_chain_all(struct srcu_notifier_head *nh,
+				  unsigned long val, void *v);
 
 extern int blocking_notifier_call_chain_robust(struct blocking_notifier_head *nh,
 		unsigned long val_up, unsigned long val_down, void *v);
diff --git a/kernel/notifier.c b/kernel/notifier.c
index 55fbd2be7407..f9a908116e2c 100644
--- a/kernel/notifier.c
+++ b/kernel/notifier.c
@@ -52,7 +52,7 @@ static int notifier_chain_unregister(struct notifier_block **nl,
 }
 
 /**
- * notifier_call_chain - Informs the registered notifiers about an event.
+ * __notifier_call_chain - Informs the registered notifiers about an event.
  *	@nl:		Pointer to head of the blocking notifier chain
  *	@val:		Value passed unmodified to notifier function
  *	@v:		Pointer passed unmodified to notifier function
@@ -60,12 +60,13 @@ static int notifier_chain_unregister(struct notifier_block **nl,
  *			value of this parameter is -1.
  *	@nr_calls:	Records the number of notifications sent. Don't care
  *			value of this field is NULL.
+ *	@stop_on_veto:	Stop the walk when a notifier sets NOTIFY_STOP_MASK.
  *	Return:		notifier_call_chain returns the value returned by the
  *			last notifier function called.
  */
-static int notifier_call_chain(struct notifier_block **nl,
-			       unsigned long val, void *v,
-			       int nr_to_call, int *nr_calls)
+static int __notifier_call_chain(struct notifier_block **nl,
+				 unsigned long val, void *v,
+				 int nr_to_call, int *nr_calls, bool stop_on_veto)
 {
 	int ret = NOTIFY_DONE;
 	struct notifier_block *nb, *next_nb;
@@ -88,13 +89,21 @@ static int notifier_call_chain(struct notifier_block **nl,
 		if (nr_calls)
 			(*nr_calls)++;
 
-		if (ret & NOTIFY_STOP_MASK)
+		if (stop_on_veto && (ret & NOTIFY_STOP_MASK))
 			break;
 		nb = next_nb;
 		nr_to_call--;
 	}
 	return ret;
 }
+NOKPROBE_SYMBOL(__notifier_call_chain);
+
+static int notifier_call_chain(struct notifier_block **nl,
+			       unsigned long val, void *v,
+			       int nr_to_call, int *nr_calls)
+{
+	return __notifier_call_chain(nl, val, v, nr_to_call, nr_calls, true);
+}
 NOKPROBE_SYMBOL(notifier_call_chain);
 
 /**
@@ -654,6 +663,25 @@ int srcu_notifier_call_chain(struct srcu_notifier_head *nh,
 }
 EXPORT_SYMBOL_GPL(srcu_notifier_call_chain);
 
+/**
+ * srcu_notifier_call_chain_all - Deliver an event to the entire SRCU chain
+ * @nh: notifier chain
+ * @val: event passed to each callback
+ * @v: data passed to each callback
+ *
+ * Use for completion events that cannot be vetoed. Ignore all return
+ * values, including NOTIFY_STOP_MASK, so every callback can clean up.
+ */
+void srcu_notifier_call_chain_all(struct srcu_notifier_head *nh,
+				  unsigned long val, void *v)
+{
+	int idx;
+
+	idx = srcu_read_lock(&nh->srcu);
+	__notifier_call_chain(&nh->head, val, v, -1, NULL, false);
+	srcu_read_unlock(&nh->srcu, idx);
+}
+
 /**
  *	srcu_init_notifier_head - Initialize an SRCU notifier head
  *	@nh: Pointer to head of the srcu notifier chain

-- 
2.53.0

