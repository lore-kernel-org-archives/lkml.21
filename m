Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159420;
	b=pNWdTlA3oSG+pzR3BFQhpV2IHnIPNaWNg+BlEv+wobZFdDxkFCOCXr/fz56xwPdd4d5J
	 uKyqj+Oxr1fgcX9jvHJsZVQGlzyd7NQxd/SSpTj3Od73Xsboa6X1+butT0VLTV8oxf9b7
	 dwFHOtauKLH7AqiEK23gYcAzey4USNXCU7BV3GvGD4RcpJY6DKftqw1by/EpMfs69GPVA
	 vqE3FkZsp/XM/cRnBFRixnJbuTeLWFyRkK+lLdhQlRSMQNd8mQCpEXq4zYVkXGsboZ4fa
	 VuGaagSwh5xtE3cxh9TkIPyvC0kkw91DCCq9qnT4B7eCkm0C3B5KPdA4UQt+Weewvfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xCK3fLL1MAsv5tb2PF/vKwAiT+T1LmC8PNox4CvD9Ek=;
	b=YsaBWmKfXd4a8Q+RVHXPEy79WfNIEaOqJBsRMp1drUNsnAzrRwroyGxhIkerdSk7dbt3
	 yMryZtM1hiCi6w7DNN10w981lXpzvFc0Xon7Pq9WbzWo67vdPI2Bq0RIVYnjXDLUoWvNW
	 IDVe+ogjuW5aKagg7ceCfYI/64u+9omc3FBWMtG9nS1BnT7hwvT79roQhfy+2stZFOlzg
	 b7jFl7sldmVmfsC8YvjPL/gvwL5oHW3qXxFb8aZDcJnHJQzJBuJ/ZvKYf2CE+bpBQDOUP
	 myyPKcXSTUVtlddQAwc/IJo1jJ4AnCnnt93Rz8ESot/RqoLUQPwlymwfgcJkBozlwsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BEROXLXP;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A8C606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A8C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BEROXLXP
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so14481093eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796159419; x=1796764219; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xCK3fLL1MAsv5tb2PF/vKwAiT+T1LmC8PNox4CvD9Ek=;
        b=BEROXLXPU9qB4ob9cYSLYhFp4hlK7r7yUz4SbcQE8B1zBMRXdIx8dJZ9lJRFxRWwKr
         fDrtt9dm4yEs6PW+DyivDpqLOKERmAsw/61SRzEwmUbwsoGUZY+b9ILHE2lncbagfEhp
         GZUFbCL7HdqflunzDEFAzDtUr9+wLTE02UaPOozigJaEvZ+8uKnGEHVp30swXw4om5kz
         GYZeXPKO23Ys/dcfC8g0Ad3ayurZjQOM5slEbmhuoBtJSiV562R4DuxAHLC9SSDvKlWd
         Dh6W5JsZV2RF6+iSyD/11b4oilxzUTlWAVuGvHABAeUEtcj7GZN7j+hXRJmznVW426Fg
         4ykQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159419; x=1796764219;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCK3fLL1MAsv5tb2PF/vKwAiT+T1LmC8PNox4CvD9Ek=;
        b=QN+3MPZNKulP2litsBli2bQ0K2y9cgVmIHQ24UAx78Xf53Ixek6JArEpXy69aRu9Ed
         Ybl+3NfcHfc0BBZgnd2pXLsB+y5Zb3w/K6Uwtq/8bVJ8FPhJ9DHiKYwNsBztMnNGhMbo
         N6ymXWIs0mxxL3kGAtxEtgjjnzye0vVRzC0U+WHPjL3/XqvohFS2+7tERikQeHPpOyQ3
         UllHKnzPuBBr1ndcaiX/gbWt+1Jg58WQpwZcAhMsmUsCyWCjGP/G9u+UEvqnsYRA8/gR
         yCz0j/FdVxURBOzZIcXqml4pVZLSSoUB+lxK15vTqzv8N74eZCPe1+rDDKk0KRWxaWeX
         Sfnw==
X-Forwarded-Encrypted: i=1; AL+hErHPdCwpke9+X6qsXuZa2bFsNYc++5198dSxa4ik3zeaaTdndGWZhyTSp/14zov/o2AO1KFyf9u2/7D7uLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fd9pWOJOrdz4aEozeaJ4seg0LRWm3xGVi4Gqjv4NLi/TjuhET
	f869jqGaUa8tZIYslufbkZMvrTbrMmyZ9o9G5CS0LImUJAZGmTHXolQbYuw0B1rW4mctNwV3Gwt
	GRHuef7K/+Un5LPqrSw==
X-Received: from dycc21.prod.google.com ([2002:a05:693c:60d5:b0:36d:8068:9180])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:4151:10b0:387:27c3:7fae with SMTP id 5a478bee46e88-38727c38792mr2385509eec.30.1796159418774;
 Tue, 01 Dec 2026 13:10:18 -0800 (PST)
Date: Tue,  1 Dec 2026 13:10:18 -0800
In-Reply-To: <aw8ixo21YMqkLQe9@scheduler.schedules>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com> <aw8ixo21YMqkLQe9@scheduler.schedules>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261201211018.41673-1-penghuang@google.com>
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
From: Peng Huang <penghuang@google.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Waiman Long <longman@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026 at 11:43:10PM +0300, Kayra Cizmeci wrote:
> Even Proxy Exec. wouldn't help that much. You can't make a sleeping
> task run earlier while it is sleeping.

Right, that's why it's under non-results.  This only helps when the
holder is runnable and preempted, not blocked on I/O.

> But aside from that if we really want this, I think it would be better
> to try to make this compatible with Proxy Exec. rather than
> trying to implement a new mechanism, no :-)?

For writers I agree, once PE supports multi-rq and rwsems.  That's why
I asked if we should leave writers to PE and only track readers.

For readers it's harder: there is no single owner pointer (sem->count
only keeps a count) and multiple readers can run concurrently, so PE
has no single owner to donate to.  And the series already works with
CONFIG_SCHED_PROXY_EXEC=y.

Thanks,
Peng
