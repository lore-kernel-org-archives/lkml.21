Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=ERpWRQeCBZ6sTVCzqihEQziuFm1VDV71xisUoe92xxhgGPqjHb0gmAnDOJg8Fc88p8Kv
	 IYj5g3mdaCSZA+mHHg+jDt+erxKRmslphWQ0OywdF6DzWg8pvUWrOYMkGFA+uNZCxToLL
	 Ncj1JmWDT8333j39467A2KFnwYewv+w3rBMYWDZk72kHlgarUwsuJpguHqeLOBg2oGTpz
	 deQdWFVbWK14OdtcI1wx+0kMUvJVHytFZBSGGJ8K/0ZMTfanAxDd2pmkd9DEEQ4rLjv/Z
	 XYfH+lDGDI586nC9d4eKIbdLdIN5aY8cTVPL6q7RNw6jl77KClHWpDmUoVr/mjBa3cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=59zyAnfigk2cipMOyDIJ6WUN/+vKkT55EZlPknNc1RI=;
	b=X+M2K/tuFmJyq58Y/qRLWBINTEFQsGsxcCUtzyctkfSIJzyp54sLykOoaUus7nKDUMHU
	 KPB5kYZTnb2vh+NCTbICilLbIZ2BbDHFachpYZIsFGXJErZmEWzt0kvssxHM4iSttQRRT
	 qaQgbye8T8mI48DmhYkymujwIhj+4YCjpGlYm0bXJptv3UyLgXgybqWsCIqGWfEy3QgWQ
	 pCDyZbPUrY0DpmCzBijE3MfhXonLRg1Ttnws2ORbN2sNQlxYNC5I/+byDgmNh2Nly72+D
	 Ed6+ofe4BWyDBjHWKVUakK/CgqnA7mU47eWfYHZpbEkay95/E+UY8k/348vBJYxUoZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="im/xKWC7";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF6F60A260D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF6F60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=im/xKWC7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259120;
	bh=59zyAnfigk2cipMOyDIJ6WUN/+vKkT55EZlPknNc1RI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=im/xKWC7An72YRXGjjBx6dDapBrNaIuXX9wFtZR3zFoBdZQZwPY91O+ksdDJP9BuN
	 vNkEzYzPcd95/edM+yW0ZdyAzgPvmEifAppT4nPCpNj9wdaEh35dvSVBpkVB+MH4Z2
	 ZxAr31dAmSj/kZlr02ozjEjGHztLwzLp0KAJHdqZaSv4viR+5T0T9lpcOwU9cnqDlk
	 CvvMRBwn/z0BIpnuY/BGv7H1RM3mTomAwnyuy9OhNM01vqG+9VaphUXsADZChvemFP
	 4eOyyOyf3zFkUunEhHiNiiN6yB8hmGJtXSaBbgkeZIk4JqF7aZr+fVtNnAItu+sKtq
	 wsoVuPloob5sA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qN39myzgLS;
	Mon, 14 Dec 2026 09:38:40 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 31/58] sched/deadline: Count a task in the root domain it runs in at a rebuild
Date: Mon, 14 Dec 2026 09:38:17 -0500
Message-ID: <20261214143837.763930-16-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264176@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <29fbea0757dd332e0f601c19887df691f47d5aca.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264176@kernel.org>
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

> Can this count a proxy-blocked deadline task in the wrong root domain
> under CONFIG_SCHED_PROXY_EXEC?

Yes. A task blocked on a mutex stays queued. Proxy execution can queue
it on the CPU of the mutex owner, out of its mask. The first test of
dl_task_rebuild_cpu() then takes that CPU, but the bandwidth of the task
does not move there. In v16, that test will skip a blocked task
(task_is_blocked()). The rebuild then counts the task from its mask, in
its own root domain.

Thanks,

Mathieu
