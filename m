Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706293;
	b=teRWpG5tgt6euz7RKKAZEVB/05W/Ttkx2GSTJu9gmZ9vBreNa77FKuXoV1AzQ/veB8GD
	 mKhM40lyevvYfQFFfYGObL+M18a1ezMCquHH6O9IGIRSj8x9uhg0GZwpnGmfGgoD9dcTm
	 gVlJw10jPaqLmT2L6bMwA15SlRpgwhJxsynV+zKLvdhoSDqLW1uUCB/8lpwMfvqwzhB8M
	 Tll4WLblYiSAivOzwJnE8ehNvwjEnkrDQwFHmqhEcUGN+TbkeWhxEasV1mKSVcPNAu3zU
	 oqY0gAbwqZ5JrM2hyaaS0C1kkA+fsKzX2cAk7v0yloOWr3apY2Cp5hBi9LbpnjoUNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yLyqH3t2ibB5/Gqh/lR1pvd7wVwzMN+megtZOEItVqk=;
	b=pkar6EqpOEiL5Y4llUJvP20/TUcvom6vL9xmAmt4cIG+fe7AGNg0o8qxBgvgn8BvbatS
	 0SZKosu8DV0f6XQmvIVaOg9DSY/htaD6C0yah4VBCu/799me968nPqjZU5rQUDnq8IBHq
	 xf6xVax0z7KCYqOW3NisxfG3FhUjQ4yq6wkVlOEZC6lSC2vWm25cFhdz/hqa6i9ev6jvS
	 bJOSXktv+RoAilCHmtb9e9P55Ed7aUyJ09H2SogxDWY6Tq8atxGbGDD9iwwXM4kbt+O+o
	 gSTmYX+lO/dfyggedjBMH0K/NbCJEqZJ9t/zIUO/CBAixL12AaPvRzqD6IE3ZKWMo6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZHq3iKAs;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED543606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED543606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZHq3iKAs
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3425098ae4bso502184eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 21:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796706292; x=1797311092; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLyqH3t2ibB5/Gqh/lR1pvd7wVwzMN+megtZOEItVqk=;
        b=ZHq3iKAs+rME9Gffpm1fh/ps4l1sG/3dNOyND35Phfix/dkOma/kQ1aDvLk+qq0vJv
         EV8LwS3htxWDHUIryfRuIXjwLxEoWwyfRPufxPwCHhQHUvns+W5NWadOlAVxtRxU/AgR
         UcInURp5Wn0h1DztyKBHqHXiloS+mEZueqDWmXh386vwga1kcwQ8w4o1J503RPW0SwS4
         BeWeqwwaTMZwTWkMZ0q/+Z2y1Ub5czaiYcLuSWTwDjMpWGgjy27jRDPHSB/7NqmHcwTz
         qPXEsogrXACcAgZAgESe34r9VYm33yX8ugr12HvyDbiOKotQ0zJ7DPr+2mkvTPo/YTkx
         Swjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706292; x=1797311092;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLyqH3t2ibB5/Gqh/lR1pvd7wVwzMN+megtZOEItVqk=;
        b=tQWahUjVOcPgG1NX6Ua8ekbAZjh5CgQeWqQ1Yjk6QmPoX5hpRFQ94g513jsgS/1SUh
         PehkMX7vyhUjd8QYkIsrZ6wlLlSRVEuiED9QGd9Ws4ir6tQ3g4j8GNIQZul5SwOBgGyb
         mJQ3EQu6nIoL2oNj6LjqNeOJ1ZNG3O5VmuUQhE+1/tAa2iYaWrIM/NndZH+4ZBhRtxMF
         hVVJDPPWcjIOdLaC1Z6PGQXne/GNAi9qfH42iOC3Qrmp7IiJkrk8lISKQKc7GBI1Q2mE
         uRZMgnS5ifW03JhMwsxXZYaapYuqMfRGA2zufGuKpfqBWZumDpgSkUpy3xBKYSKnm+jl
         JVgg==
X-Forwarded-Encrypted: i=1; AL+hErHnNBROXLtHn1TUW0gexw+VwIBtZiQVY3TJhvIjJCqqKPvRKDQvzc13kYzB/lrSTtpSLz36ma1m4pKNKQY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+POTfs6+QZyrNEBm4WQVT1J70fnKLEbi/9nQbYwNrpOUGzjb6F
	XTRUvmRewrZZbOd6psJQu1ttzOuAPYloLYspRwuVZomO0xrzGAKJMfPIzXl2+GRw7XxRuEqdfx0
	owGb+NMqZNtF9bKvh7Q==
X-Received: from dloo11-n1.prod.google.com ([2002:a05:7023:a4b:10b0:1b5:58b9:e078])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b053:10b0:1b5:b09c:c575 with SMTP id a92af1059eb24-1b5f377a37cmr1617992c88.10.1796706291545;
 Mon, 07 Dec 2026 21:04:51 -0800 (PST)
Date: Mon,  7 Dec 2026 21:04:50 -0800
In-Reply-To: <20261202060113.1950478-1-penghuang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202060113.1950478-1-penghuang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208050450.121038-1-penghuang@google.com>
Subject: Re: [PATCH v3] sched_ext, sched/fair: Drain blocked load on scx_switched_all
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Peter, Tejun,

Gentle ping on this patch. It carries Vincent's Reviewed-by from v2 and
still applies cleanly on top of sched_ext/for-7.4-fixes (c65f28c86c4b).

Peter, could you take a look at exporting
__sched_balance_update_blocked_averages() so Tejun can pick this up via
sched_ext?

Thanks,
Peng
