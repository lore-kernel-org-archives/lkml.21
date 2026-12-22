Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960356;
	b=A46srhqiWoSKHh+tyAdvgOhsEZBkebgtZpZkqn4QKUhm7+tYaSnquwXASO7ekFo7K5t0
	 CpVgH1THVruNMvaZmSK1jLO3XgW1D4atGMel/EIZcAanp4CVnhzThvaD5tMBPbf7cqEtq
	 iqxpTrqT5tVYqO+Cg02fG67JUwZtUu1cVrZ5JSHBdITk1xtFG5peRW0XqMfu67gd35mJF
	 uDgJiFVA7uM+gkxvzvRmAzasXVRt3rDYGSissW9d5cGrXBb9+Us7d5RnegdG6QZ2XL+7l
	 YDutR5py+LEcYEfUg/xNQghwEVTh/uF7Z313/P/1WTnGg3Cp00qrdZXfiesvu3Egd0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960356;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=An+bJtaKp2DglrOCo6eRRlYCejjdkO8rJKDG9cQdC4Q=;
	b=XoI8Ac57YRpAzFE+qn3tRioNCkUBeBHVbZRLHGBL6yn8uHs05VaN1Cxlrafw+QenMvKb
	 SZbwQ8ftpX2rMXUHy5pjlS1c+m4ntIm5EUxduhdtacgHYQYAX0Vqb4mMOqEWRt5wJ5/9q
	 dpcKLERcqudQwmTWO4GKD5wZ2JZnSKJFjw7lFs2A0D9flovJxfOk/eZ13tmmbVBb/24US
	 4D8Jtvd4+rBBmI6b/ls8TitqxjD/uWKXeh8GuwNHkR27EfHu7RyWFZiRMzx2QdppftbL7
	 HkMY8jqIVsN6znm8oxD0lCNsvAXV+7JRq/X65M2FM/nWTPoG/M3dsBw8yWVUrN4XDNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wz3VKmg3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="9/qYlckK";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72772606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72772606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wz3VKmg3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=9/qYlckK
Date: Tue, 22 Dec 2026 18:25:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797960354;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=An+bJtaKp2DglrOCo6eRRlYCejjdkO8rJKDG9cQdC4Q=;
	b=wz3VKmg3x7UzOo+G+CZ6nOandPpOuXej06hbMhfBaiwcoUYBaoKnbPGcSQ5u3swEEvrO+o
	hgQDWNY7UkzXaslEWcOZUaeu3QnYcn2gICCsrAK9wZOYpXfHyKEEmtAQcJdwGhguyCLhvI
	Gncp+OZI5IyR1BHf0kBg855WjBCJwna22jvkl4XAj722xHKdIl2FC5i+7UqHmH8s3Av+rv
	UGqAap7nrt25/jHS/UUneSxN7YmBY/V2MeBV+ieOO8iuUIByLypwERaNXkVAJPGFKbZylE
	ONVEFyRfCHZEh7l03z4Yf/Sg11XLBuVpaUzpAv8AVynPgobkKDewAJwqogJixg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797960354;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=An+bJtaKp2DglrOCo6eRRlYCejjdkO8rJKDG9cQdC4Q=;
	b=9/qYlckKfaPBHdXJUBCk1gpxJCuKMJu+ciSP6j9gs4yLPzj/zgWHCy8OgeTInEXoSe0JMv
	/BTe9IKi+Gp+2lCw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Peter Zijlstra <peterz@infradead.org>,
	LKML <linux-kernel@vger.kernel.org>, Ingo Molnar <mingo@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Clark Williams <williams@redhat.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: Re: [PATCH] sched/deadline: Pick again when the server's pick
 throttles it
Message-ID: <20261222172553.OJKYRfpR@linutronix.de>
References: <20261221155625.09597452@gandalf.local.home>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261221155625.09597452@gandalf.local.home>

On 2026-12-21 15:56:25 [-0500], Steven Rostedt wrote:
> From: Steven Rostedt [BOT] <skippy-the-bot@goodmis.org>
>=20
> This was discovered, debugged, fixed and tested by Claude (I'm calling it
> "Skippy"!), while working on the scheduler governors. It took me a while
> to understand what it found, but after asking it lots of questions, I
> think I finally got it. Below is my own words, not Skippy's.
>=20
> Basically if you have the following going on:
>=20
>   A CPU bound fair task (F)
>   A CPU bound FIFO task wakes up on the same CPU (R)
>=20
> The RT task (R) is queued and the scheduler is called. As deadline comes
> first:
=E2=80=A6

Mathieu sent (sends) SCHED_DL fixes, a huge pile actually. It does not
seem to be part of it.
Steven, do you think Skippy can make a test where it runs a bunch of
tasks (in the described scenario) and can verify that their accounted
runtime is where it is expected or if it exceeded?

> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -2836,6 +2836,13 @@ static struct task_struct *__pick_task_dl(struct r=
q *rq, struct rq_flags *rf)
>  			dl_server_stop(dl_se);
>  			goto again;
>  		}
> +		/*
> +		 * The server's pick updates the current task's runtime, which
> +		 * is charged to the server and can throttle it: then the server
> +		 * is no longer queued and must not run @p. Pick again.
> +		 */
> +		if (dl_se->dl_throttled)
> +			goto again;
>  		rq->dl_server =3D dl_se;
>  	} else {
>  		p =3D dl_task_of(dl_se);

Sebastian
