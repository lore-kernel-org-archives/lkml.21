Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460001;
	b=sOsYBr/9iiaGy4sjJKGRZclzEfohTtIS0aeJM6w4qTcorBJqIkux///3ZlhWYR5fEAXb
	 KWkdlL4QqXPRG1T9ksCgKNv9mw5zDT94HM0hHmfZAumeqUBldHQA/dpLnvR5dmGr2mgTM
	 Siq7E3JHCCo3ogwBJJvvQMCLAbya+q0egurQx6h6gIE6ZdQbsONLOlccGh0eB5ybNUwRW
	 Ixf98nnw1Eon68kbjIY7etCeP239rsLLbjXPTvyv+Wk4pTdVeR0ou8LU73uOHe4OzPgfO
	 /DWUvfe+aNdMs6k9DORzAuILJNN1MEDH68khTIWe6dbxSs+U2ZtT3WcS5i1BQyDoy8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460001;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F954RB6llHIUWuB3lTC+qCfqNrpwynsZPXha8T99VmI=;
	b=OakECFGepZsuatDkX7qbc8b8LZcZNlmHfxpqwd8zmpSOHlCopmBi4GJApbKwePlS3/rx
	 OPgejQ5ulRnGMCwUbDHNqdoeM407BGf+aI3E1O0cSAp7X8k+UpzNYhQKN9EQmWjCw4Z43
	 ERF6RrVliKIPBWQWSuI8ve5W4OSo5LbybEAPSSXhzWfZT4uM9HHsK8JPwNzpbw/0YmPAu
	 /gPPJe+5kU9nzaGu6RT2rB2m3lc9bAisO06NUcxpJ61SCufjFy753TfJbdL+vw8jL+v/w
	 A2ajSgFE+wFWiz04zVwhFhdkOjh9tNk6qaRz7fKFMow7LS+X7S1SsO36KArr9clV70g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pLiW+x5e;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F982606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F982606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pLiW+x5e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459993;
	bh=F954RB6llHIUWuB3lTC+qCfqNrpwynsZPXha8T99VmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pLiW+x5esZ/pxG2HeEBbNZZUm5ncrlvyovclE6lFVEV5dhE4hOdGdaxk/gFlj2qst
	 WxsFy94yPNm6RvAoay4Ls2vzEZwwxmsuQH46Mr9Pm/xbAPrzI+SbLJ8ZJ9SdzooeKm
	 4Dl8G0mH2bV4Q5sHlbsM7XLYQ+tPg4/4NJ3hovB6nYKnY+U1ogF6My8SXuvHXQKsb1
	 Sr7AASPDkifQ+rOGBQaeJOJFqePdlZOvtiL/Hr4u/lvumAgzFZ2BfT7lA2GpcCHQr8
	 neaweinfuxgVNjPV36pwtbWhOjJtqEEyo3cfjZ8b9/QnhqPBaHClxb+hoXCqGcNDMz
	 BC9tL16Ow17Ug==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6K5CyNzhRJ;
	Wed, 16 Dec 2026 17:26:33 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down the chain
Date: Wed, 16 Dec 2026 17:25:55 -0500
Message-ID: <20261216222630.904622-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268803@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268803@kernel.org>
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

> Can walking the chain unconditionally for any dl_prio() task
> repeatedly postpone a runnable lock owner's deadline and refill its
> CBS runtime?

The reply to this question on v15 still holds. The walk refills O from
its donor: a deadline of now plus the dl_deadline of the donor, and its
full runtime. On tip, a no-op sched_setscheduler() already does this to
the boosted task M itself, through __setscheduler_dl_pi(). The caller
needs the right to change the scheduling of M.

The next version replaces this patch with "rtmutex: Do not stop the
chain walk early at a deadline task". That patch keeps this test in
rt_mutex_adjust_pi(). It does not pass the change of donor down from
__sched_setscheduler(). Its message gives the reason: proxy execution
should replace the donor. The code added to the chain walk would then be
removed again. With equal deadlines, the walk stays bounded by the
chain, as any walk.

Thanks,

Mathieu
