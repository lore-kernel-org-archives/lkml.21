Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259128;
	b=crEs4U+UW58O1qTP/DvFJ/NsSQ15bLpacAbPPuXlVUYGvwdhGp/tHDdDYC8qyjwvLCmV
	 BTfBeT1724y7VsnDR20vBeDMWq/AlR4aHjEFuOeisBF7fs0kuN+Phq9QyCXV089gwDWOG
	 2O7eet46dLYECTqwrBOCit5YRCWkJvb+qRkwucBb7gzJ0YFm87/W9iTdnmL3UpFfdsbdI
	 tLm5YYcdZj3A5CX16HHz7hZaqwSZjt7c6ZvCHhL6kpTZapO/gUqa12TOsVosqCBrlarWF
	 QprdnvGvbyBImA1nxGcbt/HuZi6Kdg+w266J1kdAXy/it51O8lfGkOtdT8RfaUslSbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259128;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XAESL+/HWfYOEDZV9fUlrzSJObocACLH2SvXt9fvyIE=;
	b=A/Adt4N5hHyCCWESnMAo1sBtptGwWXGM7A8V2gNynnGniBtry8qPnUqfdYjYjcW/yLnm
	 YFecYc9zdCUDdWdAGNL191boCgM/O3msR3QbI4AevFh7m4YdcpG9XAViUWRmYAX7waEn4
	 wz6Jq9JsGYobt0TTNM8pfXQUQ2BwXWkRhwbs5dvRo6iuzZKZ5kuAm++msIFQTO0SBXHSk
	 W9s0wPFeMcY2OgPGyYx1HkWNgfs8fhyRJ0dNUG8V40CmxJZ1GPz1DZu/ZYQQW0fqPqkLd
	 oNxAwfbz0T9/+DMlBPYaUba8T/iyQMgVGNXuKo5ntMgFrVlzpqW6Yf8jUjJjYipLLcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=TGdfzULj;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751E0606A6A4
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 751E0606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=TGdfzULj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=XAESL+/HWfYOEDZV9fUlrzSJObocACLH2SvXt9fvyIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TGdfzULjIXIqXAilrsTXzUh2o2LFosFji5BMUBVH+T6VFA4UVUAqvQ9B9SaZKadDX
	 q9VF9pNPsC4SJrmXkqUtD13CO0NZrj4Jt9RshZZNFoimqNKeN49J4cwVroK4rCcGxO
	 UHFdqHXpjgeHObhvwU7OUru2ikGEX8vxK/9bcaJlxMXQGKU1ox4FhuGV6aleeGwej3
	 uyGJzraqqJkdR8hALTf9u0TwYbkGqboXo21pPbZd5f8ZCXVXkaKYpTj1d1qWVaPF9/
	 LlZJ0zzf5bLi03OjUQwF5sIZ6zcCjyCJ5OcP+eZZdw1mP9PmbwL67Cs+e6PFQSzUQd
	 EIh4aeuaNEdvw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM66cJzfZF;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 23/58] sched: Make deadline policy changes wait for a cpuset attach
Date: Mon, 14 Dec 2026 09:38:12 -0500
Message-ID: <20261214143837.763930-11-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264155@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <96699cce20b0dbbce7ac8752235445e8637329b9.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264155@kernel.org>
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

> Is this a data race on attach_ctx.in_progress?

Yes. It is the same read as in wait_attach_done_lock() upstream.
wait_event() reads attach_ctx.in_progress without the lock. The value
is only a hint. The loop tests it again under cpuset_mutex. v16 keeps
it.

> Could cpuset_lock_no_attach() and wait_attach_done_lock() share a
> single wait loop?

They could. wait_attach_done_lock() is the upstream loop, unchanged.
This patch adds the killable form beside it and leaves the existing
callers alone. v16 keeps the two loops.

Thanks,

Mathieu
