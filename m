Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460003;
	b=jrLYgfSOS6adwoFzeuJp70uLBiERjtXSwuXdoiMq3qF3s+oAhaEg0Xxq3d6O7P0AOshh
	 oa3AbCQc145yiNzwzZq9OAWoC5rRBjnJJIqd6U2nq7D62XT0H0RkvOrOyp1TVKQEOeqW7
	 hMTQgJuAExRfp2AD7sAxAxK9OyW/ayg2tR/vqMbY8VYal/+FJF7zKmRkcmDfiRrehAUf9
	 JFiGOG7PC4lnvlehAaA4qcVMuFwUbVvlPmJr1RiQ3qDYCmM/vqC8cz5dShw+SupuWe43r
	 IQ2C4zEHq+Wln2xJ+WVdU7QAz4dlKYwt4T12e+N5Cwq5JI8/9pVZvHQzp4/9kXVz4vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460003;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x4Zx5bah5tAa+rXA/y1tyyxIEMpRIz50XUt+QlUDxtg=;
	b=Crjt17N0sGk7AUVKAwqNVnd2O7hhAw2wZ759/n5VM+tBB3IuLS8RN6dbTq9dYPVT7f/4
	 8lPzQTr1ymzJtusjjVg0NkBiDsC0hgdvFwIqpP8lEYQboLzWqSC62SLDTRlmRaca/Hwh8
	 shEmUAKT5CEH6GqUfTjC8ZOmz3lX8hIpkpAHwn/ObtZ8GBQ/KC0wwQuTFg9D/GNpikFxj
	 bVG6x+jGmyKxZvapd95VcDWW/DgwuXK4WXcg206FTrIEF0/KXjaBIm6m2PsksSPe+d5S+
	 McH9hEOel4Fj/E6qW8JjvOZ8zYE0RZOhoMZd/t/ORPQ95Kua9l9911yU9uTXkMMjdWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=X4x9PEcP;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA3B606A696
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA3B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=X4x9PEcP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=x4Zx5bah5tAa+rXA/y1tyyxIEMpRIz50XUt+QlUDxtg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=X4x9PEcPFdVASBBnlN0Vinejly3h6fK9K/9xb+8UBAJznhRZdb93skuSMMlYP03lG
	 SHVugKCjOQb/rJQj9cOEg6pYdLsFuZO+HIMPUYqx/1Edugt8A1fwOlf6HEP5/JcvsI
	 7PluWN3h5ND5dzPF5kKFmR831QivI4NHktYds64l90kqegiTRvCAgiAUNaz+mYGYO7
	 Bu4R2oO+4Iu32Z9Jh0d/gMfMyY23D5iRITyKWdOTfloOQwHzi21BJmglz06jO9naP+
	 4xFwuqnHZoOqWwFZJH9MOLcNR5IwuG1yI5hSW8Q+XcwNKkR6SB76V8ZHgghfn/GXbe
	 is3AtVZqZhryw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6L3j5fzhMN;
	Wed, 16 Dec 2026 17:26:34 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 16/58] sched/deadline: Admit a sleeping task in the root domain it runs in
Date: Wed, 16 Dec 2026 17:26:02 -0500
Message-ID: <20261216222630.904622-8-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268897@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <8c0f8b55fd9179bbb927cf019eb91850df9bc5fc.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268897@kernel.org>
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

> Can dl_task_admit_cpu() return a stale p->dl.dl_bw_cpu paired with a
> newer p->dl.dl_bw_gen on lockless callers?

Yes, on compat_elf_check_arch(), which holds no lock. This is part of a
known window. The message of "sched: Keep a rebuild out of
sched_setaffinity() without cpusets" states that the two arm64 checks in
execve() run with neither mutex, and that their window stays open. The
cover letter lists it under Known limits. The other path,
relax_compatible_cpus_allowed_ptr(), holds pi_lock, under which
dl_add_task_root_domain() writes the record. The next version does not
change this.

> Can dl_task_check_affinity() inspect a stale root domain during a
> sched-domain rebuild?

Yes. The reply to this question on v15 still holds: this is the window
of the same two arm64 checks in execve(), stated as a limit and listed
in the cover letter under Known limits. The next version does not change
this.

Thanks,

Mathieu
