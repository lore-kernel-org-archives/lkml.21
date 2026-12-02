Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223273;
	b=bPDwKqnribsXtiV7mXrUhV9diTWaArmnSYBgDU0SpIlFJM2fEa3iJc0yGqi6iHm+FivP
	 zgGhyWbsCBinLhKh9m+PJmu3XEwnMhzlNwy5W1svk+qq3w/6l4SybUkl9BBa1HrOL3S4P
	 JaBXllm/SVpZvhPJZVVXtAPBFWV8QmNXHVk2D3VcZ02Jxsc7cPIoYbHK5u6IRk6UBgClU
	 vaXp/z8cJFj/+29JO4nXl7klAZxLWP+rfzNJ1+bIuVympjxM0N5+rSeYf70dipPuZvyJO
	 KlLp02wHRZKf6YPC3b6JyX44PaPh3km/WsCytaPiXYAHFnmF2Xccx958EPfcAlWIJTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223273;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L1paNapLq3zk/CKCTRDaYkhHuM4pzt8CMv6NrBknP4w=;
	b=qMC2ygON/wHLIrYh7HDRytZAhM/UflreTH+t6o12PFBW/ek81EILyfj71/xM8k3CFkBh
	 5dK5Peak8plfKCkOxLn28+hdZTn482Yh0BLVOM8ul6yYFJy22agWYfoG3dLo5n59lGh/M
	 5VDlsgDlCdUc64QyrgZkG9w3T6YEQuaPbr5q3DyzlI8bckG3xLzwED+4ZGcWQZGQG5Jq6
	 e7/UIyl5zLSiRezIcCqzDNoQWIJoAe6Vuo3AqX8uGRfYibi8hCNY7YHyFHL07L3ZZy54f
	 tkcO12arJS70XlEeCK/X/trX/JkxMllJEVEKlQTDGxINfCPzLLk8/+cRtobw3eTeYoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=MWlubD5Q;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC279606A690
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC279606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=MWlubD5Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796223270;
	bh=L1paNapLq3zk/CKCTRDaYkhHuM4pzt8CMv6NrBknP4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MWlubD5QNb9fLxDOQKgdGI9soL6yyxf1lR51HbcXqqvmlT2DHpmnfLyxyQ7aEg5sR
	 m53gAZfziVTCO3T+1A8SWJC6XSaQjcU3hCH4Y6miMxCe5RYIB18RNmdex8Woiv4x2c
	 nXkf60x/aNvTrD0m10tcL9yvjLgIajqBn1/ZGBCtB0avGvCpcTOHYJGJR06gkwhHMQ
	 1kHwabEHNi+7oOLsfeQVOm7rDC7a8RtyY5dmUMBSGDr9WFSKaLqFj4HLhEMblES6NU
	 9pYsm+OeMVv950s0ZuMlI6BFtXS+N3kTqMBAoop3tCox9jBYvTK09ffrNc8JN8Wjsc
	 PiQKg+87Jcsug==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jfglB4fnjzZVL;
	Wed, 02 Dec 2026 09:54:30 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13 30/36] selftests/sched: Test parameter changes in deadline_bw_test
Date: Wed,  2 Dec 2026 09:54:23 -0500
Message-ID: <20261202145428.341797-6-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-244087@kernel.org>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com> <ad677bee9bb0e8c00dfb4db563b2fba8ba9e55b2.1796146461.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-244087@kernel.org>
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

> Are several new test modes in pi_asleep(), deboost_case(), refill_case(),
> and return_case() missing wrappers and entries in p_cases[]?

Yes. These modes are for the separate series on priority inheritance,
which the v13 cover mentions. That series calls them. They stayed in
this patch when that series was split out. v14 will move them to that
series. The missing post of owner_ready in mode 1 goes with them.

Thanks,

Mathieu
