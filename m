Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534472;
	b=pEIabUR0kHlVUjzOQ6QYTGVgwz+4XZB5yBSZ42P1KrQdlJlfZMBguU0wnX5/w5HLgBul
	 55w2gsNXEbtXes9Ru917f6FEGrLhb98wNdlTcq7V9n+ZHPp0XbSyii2OMA2vz66yWO5JU
	 Rhg4AypUTGM4EPOJsh6rbqPPHndjmNxmYIDo+5HfpWjJYpPh4+d6KuzBJv4acIZnwwSPG
	 YzdDZjBDg9Fxy7tWm1BGqkVQFRPkEmoSfG5Sfq/9yDYph1WL4mtuQ86/PwQSOhjdyiXa2
	 uOAOSogJ1dUKZyjOTSXl/BtQqiYtuhdoD18Vo4iVZLDhuUZ9OopUrmApEXwrYafui0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534472;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x7ZkrgPEEPHuLN/9BI5O+yxAdAk8B6xn6c8Iv6abIRo=;
	b=ExBrv04mO9yfTeU5jon2f7gD+y+X7WdxsPRjvc2jRPDNmwnMulukMuwF8Ua8NZXrDYn0
	 636nO4JUFVatb4VYvMHnFju7TVQposDRTojLJ1hmjen0mXiJqyTvxxSkoPgC3B0DC5ERi
	 RuOT50KcDykOUnJA8v9BRvtHtwfQj0IcGBuiVL+cMBYH63VK4Xu4KpTJdipP6U5276IEE
	 Wdl/FdJV3Z7YbGPCJGFDTnjbUGci+6SZLc3+XfVZu5JqcstkEXMsA0FCx3EzoPJk6MFe9
	 gdQU0Z8KhousCdF4yLc5aFzN2vHwZk8aHBh9awtRybnaQ+6qSJe3b2mG5+zR3zUzOxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FUymb0gY;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372F2606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372F2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FUymb0gY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797534471;
	bh=x7ZkrgPEEPHuLN/9BI5O+yxAdAk8B6xn6c8Iv6abIRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FUymb0gYkSVmkk2fpKAfEL8t6Pt33DsMh65/dibYlQNPWbXSmQJtSC97ziioDgEln
	 WEW5m6T+CAHqnzPaeSS/m0noGt8I42i9NJH47inKyVeQJ6JY+Ph1UYwE234dXsLN8s
	 Y+T/hvtifeMXuq5Dtpw9O6nRGYGq79plLKW9q35+vv3JxJGQZDRybCtII8OzgMdwLX
	 YIUsWt/x5lXsy0UFBPv/o9ENDwU6+DnOahz7/1tOr4ksZp8btesxfPjSDTVwOi6lP8
	 fLN1EIYWeud6j8WPBkQuEaZ7mXhAXPT0/1hOYITvb9E2xFbafl33cbhCZ2iLD1BNwz
	 H6/aZ1iANngig==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr0fb1MWJzhYd;
	Thu, 17 Dec 2026 14:07:51 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 7/8] selftests/futex: Wait for the waiter to block in futex_wait and futex_waitv
Date: Thu, 17 Dec 2026 14:07:49 -0500
Message-ID: <20261217190750.953160-2-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-275965@kernel.org>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com> <20261217184253.949709-8-mathieu.desnoyers@efficios.com> <sashiko-outbox-275965@kernel.org>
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

> Could futex_wait.c and futex_waitv.c reuse the existing helpers in
> tools/testing/selftests/futex/include/futex_thread.h instead of adding
> futex_wake_blocked()?

futex_wait_for_thread() waits at most 1s for "futex" in wchan. Then it
logs a message and returns 0. On a loaded system, the wake can then
still come before the waiter blocks, and the case fails. That is the
failure this patch fixes. futex_wake_blocked() repeats the wake until it
wakes the waiter, for up to 5s. The next version will keep it.

> Can this timeout check return early when now.tv_nsec is less than
> start.tv_nsec?

Yes, by up to 1ms. The next version will compute the elapsed time in
nanoseconds.
