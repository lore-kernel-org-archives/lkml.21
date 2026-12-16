Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460005;
	b=BEX2RP8CnXAZbK5EL+ZKqkGgI4wWhinBHLBd0RKJhHWn/pNakqV2/G4sLaHsYapQQYzX
	 ZOqQmHCHdPpqRvBwJOrIgioT08dSikWpN7UPyIvl2I/qzn0BTmfgua0lVFqFesylEvAOq
	 79cYQf67qfzu6Xpu3F+410cIMT4RhD7VbOOnWoQuy6tqzkSo1kwipJ6/Ox4DNVuLbYfuZ
	 ynyNorZn8UONTsmRk02bx36yfUBq6rLy/+IyUn5guyHnashcBYwP5MkUfw90jFWd6DTPw
	 bOgp4lXbnWOL/Ub2ZCq0fC7y8kr0hX4WvJQd9xmHoQh6BwqlOy/+l+HHx35IrdJRFDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460005;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vsWs51xaI8I+8kIkRiROAsPOTJFZO0sNmWyktSfl7jU=;
	b=XNXxxnPqCG390SqARGEGi7PlruuQYFLlIrSvDekyx1QZsOZcvIuC+3A8309T/brTl0BD
	 J4fu5arl566htQQ61Tgk9T1Du9OKhwaUFs+X3BewVW9Ux4aqjhSHXPWXYyWVAbK9sDkV0
	 oQ5rVp5VH/MDvFtjKKKW/B8haY5oALAHCp19j4A5t+tKEH8clXKWlBB/zHmEzkClhSLny
	 6elJmPxGV47DC4TPJ50zTKiUfEg3C15ZGC7k2Z/EXNrnJeXHIUIEFzl+5Qatw+YnaBz4N
	 p2xLoS8AJdOUuo+7HnwuaXc8loNzFP4QFuD1QpzrDULfPEIFrJj8jqvriWbuyj8iYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ZJ4wBeWJ;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC60560A2635
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC60560A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ZJ4wBeWJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459997;
	bh=vsWs51xaI8I+8kIkRiROAsPOTJFZO0sNmWyktSfl7jU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZJ4wBeWJrXPX+8MzxvQtG5DynlIi4MB0vA/e7MJJJqb9CH3nm5PNoZ/ut8loDkTCM
	 mLjrREzUt6g7l0Sn+46p6btKQL/7pjGURNr38/9MgXN53esVf2K3FZif5SPtEcV5Co
	 roOYOK2/bpqKVYBlNqJFUj/iiYyZtP/bfUxHpYxqfJotM6kAi5/rTrhglctivfI/5u
	 53O/jqqhb+WYqIpSnDO0IwV59E3yo60z4Aoo65mN4wa97n3RPLkxCMLasmosL7fDa+
	 uSs9bkvGusqM20v2/UHqTkBzzX9zkdxGv2Fcrpc2DHD4OdYmZyhiKr6glkZhrt/mdU
	 /1LsXzSJ6zs1g==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6P03Ttzh7Q;
	Wed, 16 Dec 2026 17:26:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 52/58] sched/deadline: Count again a departed task that a boost brings back
Date: Wed, 16 Dec 2026 17:26:24 -0500
Message-ID: <20261216222630.904622-30-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269140@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <532fa6fdab36b3b7db896ac00e2080fdb815c6fe.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269140@kernel.org>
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

> Can setting dl_bw_skip_gen here expose a torn read of dl_bw_cpu and
> dl_bw_gen in dl_task_bw_elsewhere()?

The reply to this question on v15 still holds. dl_task_bw_elsewhere()
and dl_task_bw_rd() read dl_bw_cpu before dl_bw_gen, so they can pair an
old CPU with a new generation. The task then runs in one root domain
while another counts it, until its next wakeup, move or rebuild. In
dl_task_bw_rd(), the outcome is a needless EBUSY. The cover letter keeps
it in the question to Juri on this window during a rebuild.

Thanks,

Mathieu
