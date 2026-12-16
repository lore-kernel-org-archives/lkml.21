Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460002;
	b=v7eoOfW24ZX2TLVDlhrlwIXwCv10m/ddOzni/cNC3QcdqzxthqMn8MJzUaSmVKXPdSLB
	 LNN1S/36v4/2YK/Iuig3tIHFHO3KXyst1rn+NuafWVJfD40mRQ/vMUDW1sO+Fpvju5DJN
	 ti1g+3XEv72Sk7xDLg0LBbaCdNJHsdjDV8NUtnfjJAbnFGRzCB0ZaHlqQ8AwTKv9PmTuY
	 HQVjuyEjfMOFr4x13ElgkRG5Ock/7byyMyyMW34VKWp4ikIylg81X6HjEhwcvBOTHwWpz
	 2gzYzBdZT6x92CTdmj1dKqxaqzPHgIz1c4x/AwtDtncWJED+cxp9QxNFLhuNtzAie4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460002;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/yUjS02lzQxFrPCWWWp6VP3hQ2X6v9a5ZJMXMUzuHhw=;
	b=HdEvjTsw5Wb9tHhVv4hdwKsOK4+GGytAsIeyE2W1QosjUl1r0g0a5mVVYu2tQBTuT+Wj
	 0YJ4vWKe9/kVlpmkM0Cx4mLsoWFfCZQU0CenZSsQ5sj5bWhD+sJexY6YnobclkNwR6W2H
	 X6xLwoiNJJlIaJfJIhPS9hrVoi1AEA2RzPzb+XRWDqDtxT7raIu5RiYd4a7ni1Q2PBq1P
	 fCP2kyqW/9r2Y1C+M+/VcfY2xnVdcquA5cvkdu9pclMC7dMF+jhTqmPzXDDdM60yvjAXV
	 HlsQmnphF/Sx74k0MCXY9lLhOdupt9FRqvv9GLXfknhlwJXd2MuIlWd6bJIByLa61Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="R/Wt5pQ4";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D983606A692
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D983606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=R/Wt5pQ4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=/yUjS02lzQxFrPCWWWp6VP3hQ2X6v9a5ZJMXMUzuHhw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=R/Wt5pQ4ZaqWVhK/kkrfNW6jxwFTedKuBzd5nnAsGPTGljEsL9kiCMI72IsELGeQL
	 omByogf+bRm7J7yOhNLE2HnoYFZJwyiaFhfyC6RubnMgCJJGiBQCLQ1GOKXln0FdyP
	 r8LGGf0ApSPstAkDePbZpxcU22zFsPq9124hQHDXdrgzfOvFCvNFMqHKPMSug7ffru
	 wWcvYL/R18hsXuCXxWbjiavB13gD6OHf5tQ6T5eLIwpYdRgAUwBazp1nIdeWOm7OIj
	 dlGwhpw7cFjT9oBpvjrN+I6cEdsrhkrDaCGS4bxanQH3N9KpVmIsdhDvC2Hkq5Z9c2
	 BCFtIIJZfp9/A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6L25x2zhWq;
	Wed, 16 Dec 2026 17:26:34 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 13/58] sched/deadline: Rebuild the root domains' accounting from the task list
Date: Wed, 16 Dec 2026 17:26:00 -0500
Message-ID: <20261216222630.904622-6-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268864@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <f2bd32bdcccfa93f154efa9998fbdcf52ef67e06.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268864@kernel.org>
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

> Can the unlocked dl_task(p) check here cause an unmarked data race on
> p->prio under CONFIG_KCSAN?

Both reads are plain reads that race with a writer. KCSAN does not
report them: kernel/sched/Makefile sets KCSAN_SANITIZE := n.

The results stay right. The test of dl_task(p) is made again under
pi_lock. A task enters the class under the locks the rebuild holds, or
by a boost, which brings no bandwidth to count. The flags are tested as
on tip, under pi_lock. dl_entity_is_special() tests SCHED_FLAG_SUGOV,
which is clear before and after a dying task clears its flags. The next
version keeps it.

Thanks,

Mathieu
