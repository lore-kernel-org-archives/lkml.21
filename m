Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460001;
	b=Zc0XopU17kBMc9WBcR7pglV9q4EgsHnmtH4TVJCYemNPRbvKp7JqueGhBrnjpwlPAZ3d
	 oa/eT/RaLasY9XM//IzE9hUI0sEzn+sNegPpODtH9BqLO6d0w1wHcMAqUAusYYeanIILD
	 bZ+xICqhRsKM7kue4Ma3uzSe4roR/hEaVx5BOt+hEH4vLrcSJHnf5P+sSsZ6UyYJ4fR2K
	 973RSWRtSpP3EOjD7YSkIy5YaNam1vwbNv9wfH/H6k2MfTm+f2BP0bj65rt3LvRGAHIif
	 hI+6Kha/QZ2mgBEOek0JJjSzIrvKjxVd2gezD2eriHnemEIlfbjJ43KVj7XyL5m4ahw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460001;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSd7h/UCA348EoNldr0+sBpWOHHMdclG9QbP03GBM+w=;
	b=nK75mnli1MLq4q7hizrGuaIQ+CYvwwOL5trLHKW6alPpx7TPwyOad0wu45wgdE1akyZf
	 Geok55O8/DmePH9Y39IbIqO2CfwdbQiKzQEBdvY9Hj2EhVlPZ5NB5E5I8Lye5MTfX9GQv
	 BVO5WxMLpziMMuDm9+SaiWSFgd6QOAFuMTEhRsY8sMrEzykQqJROWvdnqy4YwmpBhC6xf
	 9LCEaqYp1JMyw4Af5cBADYcjN6gy+Nri9IB77ZwIcccIYKKV9VVqE0LqA8jGVvH1FdhHQ
	 2FWVeSlQmEC/5KF9ZU5sclupK2ziORhh/kibS1vn9fCoISWLXXGXE02nObHbIDo85ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GNntAXcW;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F79E606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F79E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GNntAXcW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=tSd7h/UCA348EoNldr0+sBpWOHHMdclG9QbP03GBM+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GNntAXcWye+BDd6NlFDLwE6VRVy1g6zgv3qDmiDnXtymgBqHJ9mXMqd7mb/+2j9R+
	 sC/oaIGcZJ7EbEgnO15Gpy9TwNgly6qVEf6LVqIxiYbKfHRFx9NNSoLYLvTpr5zLDI
	 6HToq1CuB6MJwfbRfbmh+0ilgy38qji1CtpLUoq5mHLIq32GtxMrGFwblEaUIWMK0x
	 HJ7C9nLcnGJNX0+IzFbRR2X8Yy64XcIaFgC5eJRzVz6s08jhrS5e0mmSyq4LSEBF3r
	 JCZoGfkUZrk7jiASwg5G2Fob3JQoKumIQZ+4E/kpOGwbKxrWv06Y0KjvkhUk31uMay
	 n25TlOppAmTEw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6K6qwNzhWn;
	Wed, 16 Dec 2026 17:26:33 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 03/58] sched/deadline: Replenish a throttled task boosted while asleep
Date: Wed, 16 Dec 2026 17:25:57 -0500
Message-ID: <20261216222630.904622-3-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268802@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268802@kernel.org>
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

> Can falling through to replenish_dl_entity() here repay a sleeping
> task's pre-boost overrun using the donor's parameters and postpone its
> deadline?

Yes. v16 refilled the sleeping task from the parameters of its donor.
Each step of the repayment moved the deadline by the period of the
donor, in the timer handler.

As Juri suggested, the next version will no longer refill the task
there. For a boosted task that sleeps, dl_task_timer() will only lift
the throttle. The timer fires at the start of the next period, so the
deadline has passed. The wakeup then starts a new period, from the
parameters of the donor if the task is still boosted, from its own
otherwise.

Thanks,

Mathieu
