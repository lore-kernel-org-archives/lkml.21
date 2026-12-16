Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=5NiHXSgDkoGBAq9PYmjzACxe2flnLRsKxIdDvLlisnSrxaP7X5ApJIiJJ75zxn2u/1fp
	 U4MdT+WW5Ssnu2C5ZJ1SHbtDRRM+2Q2AUC0rgbIiFYvrDF7b7OLH5xy41RxfFoXHNB2nT
	 VKfZoudTbAQ6IJmjuQkuAX3c92++hArretr5URWPkt4w86Jpze9dfjSBxpSMBybJe2HKE
	 owxwLRi+g0w5/ij6tR8rosw/wwAshE08wDe6NvYjKenbQRqrzMkl+zUE3g4lBr96M05yh
	 D8FTM1Q8OVRd9tcSQSKAZXq9URdWICYt4RVPtx//eN8bxDGgRXxna8X5397lN8NeqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bdwxHOiNmGsBLh6HsV2NZMNNjrZRVX2YVW3yAfmFI9Y=;
	b=Vdp3uSgMgZQZF6zURZIicxX54xKmmuAXTauSdaW28li1SvpCPFXCTkLeylPWVDDQoP8M
	 BYW0striUAaLmuKFfA5Adf6ovC8TyBzBxyX8TPERR4cvkemlUCVq8oYCntE0jP8kVrKgi
	 npmdy2Gtx2fI5EtXoNBTQB8w5E+BAjEz78tW9ZBxhgEswEfzMiZ2q4KEAA/kmNQufAsXJ
	 Mt3qOML5XFFgfA0ethzwtBz1OdS7QvBdgI4/MAjrSL9CZpUOHdFsXVwwD5Xk3RnoZ30lO
	 gsK6yEcln8XWhG36gkNeETs7QjOJC4NKtjF1dUwjyrHfsP2Z38xh0PGEqX3ubcd5zWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="l740TTk/";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C9D60A2614
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C9D60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=l740TTk/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=bdwxHOiNmGsBLh6HsV2NZMNNjrZRVX2YVW3yAfmFI9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=l740TTk/Bq6m9xvY7GL/j+XW4hVSZqRqHz6nj4oHk7JR0KuHOIYzCDgTNtpj2YDcV
	 rT/eXzXzpyNZryTnS+CWunKJ2JvignTy8EusL0AX6SxGHrXiHmNsbk8FGglU9qscU7
	 muBrJkvMmvCWZFCxshrLfK+qNV0gQQKqKxltikUqDtExDby6s8HfEGlcgDXkOQwPD9
	 q1n3W9QXaJWoYxDnvH5bj+t3kDVmALs1JhD3DxUnNnbSLVjIDxhfuNpJ10yQJLsT3y
	 z3r5c3KAUPIQT/zF38hrJ1smcwQwCOYSnn3IopziBUcjnloAZPAcSpXSqWJ+h4eNoN
	 7x6cE1KjKWw+w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6N3y49zhMW;
	Wed, 16 Dec 2026 17:26:36 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 41/58] sched/deadline: Cancel the replenishment timer with the parameters
Date: Wed, 16 Dec 2026 17:26:20 -0500
Message-ID: <20261216222630.904622-26-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269061@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <137d95b9231ae392e40b8c1c32763681b6bd442f.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269061@kernel.org>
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

> Can cancel_replenish_timer() leave dl_se->dl_timer queued when an
> earlier dl_task_timer() callback is still running on another CPU?

Yes, by reading. hrtimer_try_to_cancel() returns -1 while the handler
runs, even if the timer is queued again. The window is from
task_rq_unlock() in dl_task_timer() to the end of __run_hrtimer(), so
CPU1 must stall there. In that window, the task, just refilled, must
yield. The yield throttles it with runtime left, and arms the timer
again. Another thread must then make it SCHED_OTHER after its 0-lag
time. The timer then stays queued after the release. If the task comes
back and throttles before the timer fires, its refill comes at the time
of the old reservation. If the timer fires on a task out of the class,
it drops its reference: nothing leaks.

By reading, the case where the handler has not taken the rq lock yet
does not get there. The re-arm with runtime left needs a yield, and a
task throttled for this handler does not run. The next version will
state the window in the message of this patch.

Thanks,

Mathieu
