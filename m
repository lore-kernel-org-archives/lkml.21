Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681332;
	b=ZNZ45ih3VcKAVOWEkgYxXCv5wEO/yLmaVeaay4Gxgh2kpwf1jd76pz+juwcm2yoPHdeU
	 BxOVPDaDQQjyl/A4bj7SbuwieBwhOuAF9U+A4V1/sDkHYjxzJ8i+USyflAoDGIaRABeDk
	 Pll/v8M/SndkqLuMYaS1VIguCmsJCaFCauu5w3Waoa4Nu1x8UWxkkqwweZmof2Yzu8zt7
	 ppsE+yo/ESNjbt22FI54TbFlOnY0yhhWKXfcauvNwItJL+9KsQBOmEMA6GjvYzmjZ0GlI
	 i3Mg/JAs31YuWOjBqiv8CvK3EEK7SuyfSq9D8O7ZPwuIGXWZRF5yxUTpQs6mUVMilUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nry7ruxWyxU0sVITwjQCO030IcT4UI9i5LP+uZYk1gE=;
	b=jC6bVIQwMxaavqkhiXp+IIo42p2A1/ZlKbfrN4cd3Kbz4vp36xbNmQ4w4LfGdssWhFoF
	 EJpOP//SIMwb/tJun315rXTm9FTj9cnUu6jzlq5CpXD/vX/BnOfrUsqKAmrJfzSWt3ByG
	 GE32ooFNM+PdFlvrpUBbTnliTMQ+qdVmotEhjKDk2S9gAUIhnAWF1OO+Vx6ckUCVQ+Rr+
	 l8xtgUPX3jIUW5LUhq9X9XawM4EfA614qHEuynjQGiAFVtvGazhnKo8X50tXrNpEt3I3t
	 qND6S5/I+YFP7284IzzV36s8BEgukSaQBiYauAof90vWxEuchrBAt3He1ijetm32EJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=mVu0tt8v;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C2B606A6A2
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C2B606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=mVu0tt8v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681325;
	bh=Nry7ruxWyxU0sVITwjQCO030IcT4UI9i5LP+uZYk1gE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mVu0tt8v/dyrS2Re6HDfKh2MqaCt1Iz/u8hL5fVRMe1pFojXt7yRBaJOuz+WwY5F4
	 Jaj/U01d46xKKnT5B1cz/aREr/UyYOKBvyk/lSDmQMdzSpG4PaqsgLROxcjtED+rvD
	 ko2NdtynNwlNsBwDSmXnQKh/qbT8UvEsyISvKcHrmm4obdrOcJb9sxaySLmhsB1KL8
	 iW0pvA+5jQot3PQLhXasKVrEAr2ZCgkn72IMCMDZMvQEpUXaVKc3Ay7lk7Z4LOgMuV
	 VflaTp9NxwCSiuMMWaAYH3SfGniLFBlhR0WQkaUDPgLvAvVufaRNdwPw9VsI4/5jAS
	 y0YkO3BRtf2eg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7x2pylzbYP;
	Mon, 07 Dec 2026 17:08:45 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 28/39] sched/deadline: Cancel the replenishment timer with the parameters
Date: Mon,  7 Dec 2026 17:08:34 -0500
Message-ID: <20261207220841.513911-11-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248271@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <a964d363f461144804e77eacf4f137ef295041fc.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248271@kernel.org>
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

> Can switched_from_dl() wipe the deadline that dl_release_params() just
> preserved for a constrained-deadline task?

Yes. The block that clears it is the one that resets a task boosted into
the class. It tests dl_runtime, which the release has just set to 0.
This comes from "sched/deadline: Keep the deadline of a departed
constrained task", not from the cancel of the replenishment timer here.
A task that ends its job with sched_yield() reaches it. In v15,
switched_from_dl() will test dl_runtime before task_non_contending().

> Can a racing inactive_task_timer() call dl_release_params() a second
> time and wipe a constrained task's preserved deadline?

Yes, when the CPU of the handler stalls before task_rq_lock(). In v15,
dl_release_params() will return when dl_runtime is 0: the task was
released already.

> What happens if dl_task_timer() fires before inactive_task_timer() on a
> departed constrained-deadline task?

dl_task_timer() refills the task for its next period. At the 0-lag
time, later in that period, the release keeps the new deadline with no
runtime. The review of patch 8 asked the same, in its second question.
In the v13 review, I answered that a task that comes back before that
deadline runs in that period. Since "Keep the deadline of a departed
constrained task", this holds only if the task comes back before the
0-lag time. After the 0-lag time, it has no runtime until the period
after. This errs on the safe side: the task loses runtime, and the root
domain admits nothing too early. v15 will leave it as it is.

> Does cancel_replenish_timer() handle a dl_task_timer() callback that is
> already running on another CPU?

Not always. The window does not come from the cancel. A late handler
can wait for the rq lock while the timer is armed again. "Replenish a
throttled task boosted while asleep", earlier in this series, lets that
handler refill a boosted task that sleeps. If the task is then
deboosted and woken before its next period, it runs on that refill.
The task gains at most one runtime. In v15, dl_task_timer() will return
early when the timer is queued again: the new expiry handles the task.

Thanks,

Mathieu
