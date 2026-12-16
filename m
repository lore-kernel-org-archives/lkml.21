Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=HrLhrfVwfNk/Mp6t6+LaGvkECG1aaESCcWOg6GYcGMDfewF4A1iuNJ7QFkD3nCqjiMvW
	 JRN4AxXoGku9a8saIU0gIsmIecDpTdwiajF0ICoUtYcyav9pXO2Mm82FT27XrEzTBkxD4
	 DAw26Jnm53SWXX9y43qz7kLk5EI6tZHPP0+pu3ZHLdYnLMs2A3xO84Xl+1soEnnRmMrES
	 kUD6japOClu/h6cyelntTBDfN/8uuki4u6WA8P/gKmjMi884H46JtW55eT5i3tHcdXp1F
	 a2V8MsdfKFYJyJvzxIraXC5vcBgizRD67bYNcdW/c0BKJVHBeJHYNlGZPp6ApT3xUvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mQ2feo/JjDeLHV5oCcSQzM2wFRtwNj/CkZEMsjwtgnU=;
	b=M/moATQDzLDWt5mUplaqDCbFT7SWHiJGZ0zPGrvkIERLEhFgX8T2o0sY673BZ0NN4mgt
	 JVuCxhnfOthb7zo1LaQBj1PljGnqeZDjnC4VTcLCF91DEkNysMqb8HHBhNvv2yU7TdBl3
	 art7U0ISEh+3U1r8o0NoL+fPccg+fWawa1D57VvovK/S3rjfb9r2jzgd+cMJRByRZJ6rm
	 90dHG7jr6g5TkLfBwc8BjIJ03c1rMfDhFVYSt7uP8T6enf/h+SN/3rxQR6AWdMXlFJTv+
	 gq9jrL+GqBNklVLgvQwF/QYf/rQrhuLl3Pqb89m9khB4HYv24hYgEDVRfM3dBxh/yeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jCRxqjOT;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C423A60A261B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C423A60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jCRxqjOT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=mQ2feo/JjDeLHV5oCcSQzM2wFRtwNj/CkZEMsjwtgnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jCRxqjOTZeqKdcT9y4pHkrH2tQpgHoWu4L6IWc9CvBqs6Br+uKDc4xDWw/pvWZ1QR
	 Jex8r7b1r+96DTT1MnTWmDk0riXM1BfcX4mzI2E5EUKqn5a1+BGvL0Su3fjaXuuRGt
	 j7xoTl8SiR6oGaFzCyODMY+I0VQ9hAIRbvwQyN7zjClllFzVL0qH7GX4DaXKcv1P4p
	 9E1Zc4p1rKgIh/Bi1RzS5ngvyu48+FCeQCKL4kRwbAKrY54KepkOGKwrxUmWQr2LpE
	 ohJUJvhpGoeyoCDVrhlLTeOmUWPlYm1eTll7hDjkkSZUEpel1nlu5bMoHHMZ1U5VmF
	 jsb7qJRcX5eeQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6N5YLgzh7P;
	Wed, 16 Dec 2026 17:26:36 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 49/58] selftests/sched: Test parameter changes in deadline_bw_test
Date: Wed, 16 Dec 2026 17:26:22 -0500
Message-ID: <20261216222630.904622-28-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269130@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <ab619a5a6c2d55166b78c4e25493869e08e47a8e.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269130@kernel.org>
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

> Can deadline_widened_asleep() fail spuriously when HRTICK_DL is
> disabled?

The reply to this question on v15 still holds. Without HRTICK_DL, the
runtime of a running deadline task is checked at the tick, and these
cases can fail on a correct kernel. The cover letter lists it under
Known limits.

> Should constrained_after_job() skip rather than fail when the host's
> configured limits do not leave 90% free bandwidth on P?

The reply to this question on v15 still holds. A check of the configured
limits up front would tell a host with too little room from a leak of
bandwidth. A sched_ext scheduler that keeps the fair server is one more
such host. The cover letter lists it under Known limits: some cases
assume the default limits of sched_rt_runtime_us and of the fair server.

> Does constrained_gap_change_running() need a sleep past H's initial
> period before creating T, matching period_rule_case()?

Yes. Without it, T wakes H in the first period of H. If the start is
delayed, the wakeup can shrink the runtime of H, or throttle it in its
gap. T then runs sooner, and the case fails on a correct kernel. In the
next version, the case will sleep for PERIOD + 10ms after H is ready,
before it starts T.

> Can run_p_cases() avoid repeatedly scanning the monolithic
> /sys/kernel/debug/sched/debug file for every metric and poll
> iteration?

The reply to this question on v15 still holds. Each read costs more on a
large system. The wait after a case ends as soon as the values settle,
and stops after 10s. The next version keeps it.

Thanks,

Mathieu
