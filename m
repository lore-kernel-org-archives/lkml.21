Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=i/3vWRis1CU+vPRnYq7wct7bBGfbH5WzCHNG0ANuJ6HWkhEmAfDPEgtwzL0SF9MNX+Cs
	 megqehbf2kCUCFKOQtfksfhyALCPnVNbu8QXvhy6zrNlcDvafYRXfB5YlZ6Ox4p9yxMVi
	 UCTWViOv2XChcpWB8jSCt2lrggltlVrpsgLRi9O2o1/HZ/9dVAMyJ8/mNDzKhprVPd1ta
	 2arDkpBy0/nSbYZ9cw3WtnZ6t3SH/MMZSfbACSrNk9KYKOevV+bNaObdhrqTm4OVEAusL
	 5aMAP7PC8SFBMq4yHKxt6SEBp6mc0Ai0J+RdPk+Igim1gydVdzrl5Dqwr+gOdTkU0qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YoXpci9NjZlXFyJkyrAwhJPST9BLUTYVJSwXclHFmcM=;
	b=4gDImR323el7AIxQJHetF+W4s5gZEhEMLxSOTpQt462thJw1DcK7NVhyob5SyuidGbSP
	 0QSROji6UqOk4Jq8atfsaklZoAI3OIdCNv1bMZgL7oXQ0j+NszKkaCCqS+7gxDDDYR5Ex
	 Mtzd9yzGNow/8nwwU88UJlZym2ZS7/hPNq+SDGl6hLep7Hd9MF9pQ7E/3KYXAlewVTI9x
	 Upc+Lj8Z9USYhDIe78VWl75GA8miWaMcpK5U9xSNJ9Gf5ekeeWiEftaplrwByKyeDdVue
	 ILWwwbX8cQY1CgzDb6cFk99LgGcgrP7IvcHKvNtY05SJz8eMimCSz3885nctL/0jkXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="NRgv/PcU";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBAE60A2604
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBAE60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NRgv/PcU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259121;
	bh=YoXpci9NjZlXFyJkyrAwhJPST9BLUTYVJSwXclHFmcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NRgv/PcUnQ529k6bOEh6J0lrMZVxdSqHYY+yTkxnH7cWrUCXJe9toNvpkaR/0lTrw
	 4dK7u9XfCjPFZPZ0xzCCZk5ZVKuRjtsd1aWAtzupc5EHpkjtdWVdlKzKG92m/JqEwk
	 cJD5PncwgC2z6KbCWE30D5tWxZlsTffd0Owm7XAbfRKIZu3Ij66268hyb+P2gajNhw
	 Uo8rIv+jl9vWDtH8c4wlKJroDu57o22iGF5p89KaXgedp8PYmpaLkXAGvvveIe+RFP
	 a+AXgmhNNzIALDlojuIJXfq3N3sLLBsUO47ZQdXOFFlh978ezTDj4stpqOu5WVJITH
	 nS/P4zus2NuQg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP5PyBzgLY;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 46/58] sched/deadline: Add a flag to check the runtime at the next enqueue
Date: Mon, 14 Dec 2026 09:38:28 -0500
Message-ID: <20261214143837.763930-27-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264226@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <7dcc9ad7c0a744cc88158fbf07306c165d7bb198.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264226@kernel.org>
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

> Can clearing dl_new_params before the throttled early return and
> skipping update_dl_entity() on ENQUEUE_REPLENISH violate CBS
> bandwidth guarantees?

Yes. A boosted task keeps its timer at the change, so its replenishment
starts the next period from the old period_start, with the new
dl_period. After a change to a shorter period, that deadline can be
close to now while the task gets a full runtime. The timer then cannot
be armed for the next period, which has started already, and the task is
refilled at once.

In v16, a throttled task will keep dl_new_params through the early
return. Its replenishment will then run update_dl_entity() if the flag
was set and the task is no longer boosted. In the example of the
review, the deboost comes before the timer. So the replenishment finds
the overflow and starts a new period.

Thanks,

Mathieu
