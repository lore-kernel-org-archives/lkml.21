Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259128;
	b=zyJdZMCJTMQk+dDy3Fz/COEzUoZBJsG2VFk620om/uw7NOkuj5onmowWP4kEcICifkT+
	 A++1arIkFk1prQdeNfGPi6NjGtgAJ2oWTNpdCpOlqTyYjZTXNU4sH4+bkF/nkk5xiOEED
	 fXcPFIWpDaGvC+40gu6jASam1tEz6/WdhbeusvChiQvDRsyc0qRMFxr9INOy2C+Yy/IL2
	 BcFJ6X0i47OIAov4+yMFjAdtCZlfhjcUQWxQnMGwHuUJi2OSf33GbxZfKbMS6EkhP5NeA
	 zFxqapD/4+gCfVd2CyVCfbUWM0cPklmhbazNYNB2NhOaEFJTQe6rfo165Ng/l1jd2pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259128;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mGz0zMxn5yldz+S2bvvsfQQKR0U19P/fQRujtc84s4w=;
	b=r4znOI8+ALBDsUS6vgcrymEYeMlqYibeHNcROp0yOKJCkWnlYqCOn4f4Xa9hl+A+gokN
	 Xb3JAzqQa3HuWXXenP8/AHkdgEsiJxfd+xL/iVhYUKNqbu+ZJXHeKq6CELzC6AbBHG7PI
	 r9zN/a0n39IwV82EFxL1QOMsNDdCl6StoAf9XKJR0LNiKvfQ63qfyQa/DXv8cxM1qAy7f
	 LU+VthEpTUDBlHuWjjU0kT8ru72p8CfsTgVilyCMWWMnsEawa9kOAgaqKIHyfbI0Osh2m
	 hFO1RuB2V+f9vkCujhhSw/QudtAhfxISjTb16LoHZgHfYX7JVCV2/CFEMacXc6BNt6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WCbYfcCX;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7514F606A6A1
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7514F606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WCbYfcCX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=mGz0zMxn5yldz+S2bvvsfQQKR0U19P/fQRujtc84s4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WCbYfcCXinGIxCgz8EuuERlsPCqa1AjhZudeucPuFjllPJjLAdfeNmqW61FpncAdb
	 LKEkQTWZfic9iFj1mvBFJ+VNj/36/8Mtm8EvKmzLa3sE1eqYy0RxVB7iMC3wyxSDyX
	 Ty2QzNsFexcJSCfHYcr6e6VZNFy9yMrTRukVPXYtufv/rj64S2t/PacW1JRIMOf+SL
	 xOyT+o9bUDSl/Uxfl5zgGFG9byQVU2T+1vAvh745+vfCosQSTZF734Kq9q1hCE4/Kl
	 Xfs0bZiWyqO1Sd3KpqmjwFoetkdhSVzCu85xBcsq2fGJ5jiGObcYJZzAJ3JUcXxXvI
	 jMcipI3MmVByQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM2pC7zfvP;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 16/58] sched/deadline: Admit a sleeping task in the root domain it runs in
Date: Mon, 14 Dec 2026 09:38:08 -0500
Message-ID: <20261214143837.763930-7-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264153@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <86f4bbe48d05343b030299fe3b825efa0db7c4b8.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264153@kernel.org>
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

> Can dl_task_admit_cpu() return a stale pre-rebuild dl_bw_cpu when
> called locklessly from arm64 compat_elf_check_arch()?

Yes. This is known. The message of patch 27 states that
compat_elf_check_arch() runs the span check with no lock on arm64, and
that its window stays open. The cover letter lists it under Known limits
(27). v16 does not change this.

> Can the plain reads of p->dl.dl_bw, p->dl.dl_bw_gen, and dl_bw_gen in
> dl_task_admit_cpu() cause data races now that dl_task_check_affinity()
> calls it?

Yes, on the two arm64 paths of the limit stated in patch 27. They hold
neither mutex. In v16, dl_task_admit_cpu() will read the three with
READ_ONCE(), as the other lockless reads of these fields do.
kernel/sched is not built with KCSAN, so the marking documents the
lockless read. The window of patch 27 stays.

The comment is wrong on one point. relax_compatible_cpus_allowed_ptr()
reaches dl_task_check_affinity() under task_rq_lock(), so it also holds
pi_lock. dl_add_task_root_domain() writes the record under pi_lock, so
a rebuild cannot write it meanwhile. A rebuild can still change
dl_bw_gen meanwhile. The conclusion of the comment still holds: read the
record once. Patch 27 rewrites this comment. In v16, it will say that
this caller holds pi_lock, and that a rebuild can still change dl_bw_gen
meanwhile.

> Can a concurrent CPU hotplug cause __sched_setscheduler() and
> sched_dl_overflow() to admit a task against different root domains?

Yes. set_cpu_active() changes the active mask with neither mutex held.
The two calls of dl_task_admit_cpu() can then pick CPUs of two root
domains. The span check then tests one root domain, and the admission
counts the task in the other.

In v16, __sched_setscheduler() will compute the CPU once, and pass it to
sched_dl_overflow(). Both checks then use the same root domain.

> Can dl_task_check_affinity() inspect a stale root domain while a
> sched-domain rebuild is in progress?

Yes. This is the window that the message of patch 27 states for
relax_compatible_cpus_allowed_ptr(). It runs the span check in execve()
with neither mutex, so a rebuild can run meanwhile. A failed check there
ends in its WARN_ON_ONCE(). The cover letter lists the window under
Known limits (27). v16 does not change this.

Thanks,

Mathieu
