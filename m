Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=4NzKCu/V5WjHpJfFVg43SNnW0usAbvATbTAivWA2sEECcFVXTjCBiBQjsYuxZ1JiwQfm
	 aV8bs3e7CmOOiGu4kjOvkfCydANrb97u8ZlLf1gaKUx3T912GBC1UJB+SLize9h5/c62Z
	 I1NN6yKAa6QwQJsADlxPy5fLHM5LQrpwOGi1SU9AM/tSgnSXORKrWC5RDSRhFNrZluQtV
	 VQ5M95AoUk98n1f7lYEc6MLydLepgxIHSrIggpm8WduIIXoyASLQYduNL/UWk6t7bSt3M
	 m6q3qGUMj0Sy03J6FyPu4RheLOyvBgyx0K8WxtmiOdDwGhfZHIY8HSs3LgqvlipivTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9iTN4siwHlWlpHvywyD+9px/ubpy0glZaULGR1iWvxs=;
	b=WIpFkGeT3o1foqtWFhKy7HiCNJdhaG22HvO8JXlByAPr2BcJl399ZiWb40djpNg0X30W
	 0nfV9QOk36sDQwX0IQ7GdWFZfu9wMkUUBkMioTswTu9U5Hfyq4IccwONnRQg5BY8UgN87
	 xRkj4AYr/jGPTIh2QnrMDF/DMOCrDs9rpHfV7OO3/r7r8HxCKyh7km/+uc5aT7RhTE1EA
	 S2mf2ZpMO3rLhYh8tkWcoh/Stt+ChwtTN1BohV7KPob2UxogpCS3xLYqiPYx9oq4XXc4C
	 v6AUyU9/Z72da4ETnjg5Zw1IMDGd1QHnGtdYXUXn3Tpz8A8ARrIGi59rCBxPgaxtGfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tCKdR3fZ;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDE460A2606
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDE460A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tCKdR3fZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259121;
	bh=9iTN4siwHlWlpHvywyD+9px/ubpy0glZaULGR1iWvxs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tCKdR3fZCo0feu3opWtpWqeuCV4Z8RKn9Ij3lf4wUVciNQlTMbeEOOjNlJZFTKkVr
	 v8PVPmgT/u6mtZ7NB04M3ht91JS9dEF1MzLTIAvIzpoX20JUna90owQdd4SPFh0aWu
	 mrCvTmQ4csdJ89H+yq1xhbIFm3iryOI/npRHgleB/k3uL0rShUmIq5yoo/NDmOYFdM
	 yXA7LmEkowzczVRogtUKvUJCs0qUIh3mH+o+70DFuzfWCXVANZVTQCXE5xD/QpX6VC
	 LCaJytywdpnVFMyFj9qfBA6d4LSyfSrYkkrrre6F/xWt8KUz6Ru8mbBxXZRaQBmOPz
	 4NUmrkF1UaO4A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP0BthzgN9;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 36/58] sched/deadline: Add dl_task_keeps_root_domain()
Date: Mon, 14 Dec 2026 09:38:22 -0500
Message-ID: <20261214143837.763930-21-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264185@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <b6069acb61593bfe22793fe558ca8f977f78f7a3.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264185@kernel.org>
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

> Can checking TASK_DEAD before taking p->pi_lock race with an exiting
> deadline task clearing its parameters?

Yes, and KCSAN can report it. The outcome is that of a cpuset write made
just before the exit. It can get EBUSY, and the same write passes once
the task is gone. v16 keeps it.

> Should this intersection also mask with cpu_active_mask?

Yes. Offline CPUs stay in the span of def_root_domain, and can stay in
the mask of a task. So a task counted in def_root_domain still matches
when its mask holds none of the active CPUs there. It can then make a
cpuset write fail with EBUSY, until its next wakeup moves its bandwidth.
Getting there needs admission control off for the move, then on again
for the check. In v16, dl_task_keeps_root_domain() will test only the
active CPUs of the span.

Thanks,

Mathieu
