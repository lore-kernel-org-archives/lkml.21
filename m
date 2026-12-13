Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165967;
	b=0JNZGQwD3ugM41QjWhUBMulTp9voiS5OVqJSuSNGAzB/oCiZkVHbNUsQCFpr4+ZP5gYL
	 fcRBqTUQlGtYDjgLSwKrrMKiaG2F84a8ZevZ51sp43ejVUOkZgFqcLsv4+OY9SQG6Fo+J
	 05iNJQxRlXqRwUoHlPhRZDulPHSzCtIWS6OwYdqwXzuUh/+cIsZWa0hrunECS2+qxD8pe
	 eu7/C4KUG5Ezaip577Yilt5HEkb6arB/YQpmgxsYrahlBWleJJ3g6GrVta9U78gCQfI2K
	 2dQarYR4iJ5BYlTArSyaCnszpnhYmB5TtlblL/M+TGqJZNiTQ7bWUx0IXQGr952PJ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165967;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ugItIw2vNX8znJl0FHQbVyjPCQopMZb0c2NEFdnLOrA=;
	b=Ed+ku0PxgHDj+0aqhtwJNHsj0aRWzIwy97dshQf6cW/L7asLe67L0yPtHn+HULrEYUmj
	 Uqz5k8C6NazpV8D3I5//nqJCJ+DddIM6SfNOB5XxfIomHyI1Ggrz1u9izh58bztAGmG9g
	 Ekaws7jrWPo1a1S10yOCYmWZf7PefkWiW6qhp+gA7R54EYluflgDxvzsMwverGe/iA9aD
	 muDSSbOg3XppwCcSscHc86Yq1L8KVBsB9e0yIOtFHIX5Z16bY04CCK5HPpylKerz4BCmd
	 DVjq1QNOwtPNoN4NOAsDzoRgg+1qqEMwqsKROyPfPWwdnAZ6E2HOJ0wefJRJSK/JQ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1nXCQBK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8C9606A31D;
	Sun, 13 Dec 2026 12:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1nXCQBK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCF6E1F01562;
	Sun, 13 Dec 2026 12:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797165966;
	bh=ugItIw2vNX8znJl0FHQbVyjPCQopMZb0c2NEFdnLOrA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l1nXCQBKmhNS/8VvXmgRipwA2QubbBGg1ZTko+u8alW506RInulhNMCyx8N5tIm15
	 UBUxJL/MTAzkeOnEKd6B4TgNc9fCaT2xU5EnnPwb1PXIDt+bU8FNkq7oa++1cind/U
	 U3Dwa47awsae0DChZIVcf5MbLN3cUqdXKX15yVz9IngE5RAwqhzJoqW8/uDYdwLXpy
	 QdpH6YH+KYt4jESpoHw256KzuhTb75sltexGbONqaYjNEgwZaIVs6TGwroPLKYRtbQ
	 b4RXYonEUUbpFBg0aKQp9qWtmt8BnjLoYCrawnI+J7XT6MBYrX4yJfEcWKJF6SXKeG
	 qRkL5TeQmyAoQ==
Subject: Re: [PATCH net v6 1/2] net/sched: cbs: use signed 64-bit math for
 BYTES_PER_KBIT conversions
From: netdev-bot+sashiko@kernel.org
To: 163wangjack@gmail.com
Cc: netdev@vger.kernel.org, andriy.shevchenko@linux.intel.com,
 davem@davemloft.net, david.laight.linux@gmail.com, edumazet@google.com,
 esalomatkina@ispras.ru, horms@kernel.org, jesus.sanchez-palencia@intel.com,
 jhs@mojatatu.com, jiri@resnulli.us, kuba@kernel.org,
 linux-kernel@vger.kernel.org, pabeni@redhat.com, victor@mojatatu.com,
 vinicius.gomes@intel.com
Date: Sun, 13 Dec 2026 12:46:05 +0000
Message-ID: <179716596537.3136.4026353927045629898@kernel.org>
In-Reply-To: <20261209121301.66308-2-163wangjack@gmail.com>
References: <20261209121301.66308-2-163wangjack@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch does not finish making software CBS correct on
  ILP32.

Pre-existing issues:
- [High] cbs_change() in net/sched/sch_cbs.c (lines 406-409) stores the
  user-supplied idleslope, sendslope, locredit and hicredit from…
- [Low] After this patch alone, cbs_change() writes the s64 fields
  q->idleslope and q->sendslope with WRITE_ONCE() under RTNL only.

--

net/sched: cbs: use signed 64-bit math for BYTES_PER_KBIT conversions

This patch casts speed in cbs_set_port_rate(), and qopt->idleslope and
qopt->sendslope in cbs_change(), to s64. That makes the BYTES_PER_KBIT
multiplications use signed 64-bit arithmetic on ILP32. Before this, on
32-bit kernels negative sendslope values turned positive and large
idleslope and port_rate values overflowed.

> diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
> index 1c93469c56e3d..9ef31ecdaa058 100644
> --- a/net/sched/sch_cbs.c
> +++ b/net/sched/sch_cbs.c
> @@ -335,7 +335,7 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
>  		speed = ecmd.base.speed;
>  
>  skip:
> -	port_rate = speed * 1000 * BYTES_PER_KBIT;
> +	port_rate = (s64)speed * 1000 * BYTES_PER_KBIT;

[Severity: Medium]
The commit message says the 32-bit math breaks software CBS on ILP32. It
also says the fix was verified on i386. Is the software path fully fixed,
though?

cbs_dequeue_soft() still computes the transmit time estimate with a narrow
multiply:

net/sched/sch_cbs.c:cbs_dequeue_soft() {
    ...
	int len;
    ...
	else
		q->last = now + div64_s64(len * NSEC_PER_SEC,
					  atomic64_read(&q->port_rate));
    ...
}

len is an int and NSEC_PER_SEC is 1000000000L. On ILP32 this is a 32-bit
signed multiply, and it wraps for len >= 3 before div64_s64() sees it.

At 1 Gb/s with len = 1500, the product wraps to 1,056,413,696. That puts
q->last about 8 ns after now instead of 12,000 ns. For small packets such
as len = 64, the product goes negative and q->last lands before now.

q->last is used for the "previous packet is still being sent" check. It is
also where idle credit accrual starts (now - q->last). So idleslope credits
would accrue during transmission, and the class would get more bandwidth
than configured.

Is (s64)len * NSEC_PER_SEC needed here too, to match the casts in this
patch? The follow-up patch "net/sched: cbs: use atomic64_t for idleslope
and sendslope" does not touch this line.

[ ... ]

> @@ -405,8 +405,8 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
>  	/* Everything went OK, save the parameters used. */
>  	WRITE_ONCE(q->hicredit, qopt->hicredit);
>  	WRITE_ONCE(q->locredit, qopt->locredit);
> -	WRITE_ONCE(q->idleslope, qopt->idleslope * BYTES_PER_KBIT);
> -	WRITE_ONCE(q->sendslope, qopt->sendslope * BYTES_PER_KBIT);
> +	WRITE_ONCE(q->idleslope, (s64)qopt->idleslope * BYTES_PER_KBIT);
> +	WRITE_ONCE(q->sendslope, (s64)qopt->sendslope * BYTES_PER_KBIT);

[Severity: High]
This is a pre-existing issue, but cbs_change() stores the user-supplied
idleslope, sendslope, hicredit and locredit from TCA_CBS_PARMS without any
sign or range check. cbs_policy only checks the attribute length.

Take idleslope == 0 with a negative sendslope and a negative locredit. The
first dequeue makes q->credits negative. On the next dequeue,
delay_from_credits() returns S64_MAX:

net/sched/sch_cbs.c:delay_from_credits() {
	if (unlikely(slope == 0))
		return S64_MAX;
    ...
}

cbs_dequeue_soft() then does:

	qdisc_watchdog_schedule_ns(&q->watchdog, now + delay);

now + S64_MAX wraps negative. qdisc_watchdog_schedule_range_ns() arms an
absolute hrtimer with that expiry and does not check whether it is in the
past. The timer then fires immediately and the cycle repeats:

qdisc_watchdog()
  __netif_schedule()
...
net_tx_action()
  qdisc_run()
    ...
      cbs_dequeue_soft()
        qdisc_watchdog_schedule_ns(&q->watchdog, now + delay) /* past */

Can this loop forever and pin a CPU? A negative idleslope seems to behave
the same way. In that case delay_from_credits() returns a negative delay
and q->credits keeps falling with no lower bound.

Changing the qdisc only needs CAP_NET_ADMIN in the device's netns, which
an unprivileged user can get through user namespaces. This has been
reachable on 64-bit since CBS was added. This patch restores signed math
on ILP32, so it becomes reachable there again.

Would it make sense to reject idleslope <= 0 and sendslope >= 0 in
cbs_change(), and to bound hicredit and locredit, using
NL_SET_ERR_MSG_ATTR()? Saturating now + delay is another option.

[Severity: Low]
This isn't a bug introduced by this patch, but q->idleslope and
q->sendslope are s64 fields written here with WRITE_ONCE() under RTNL
only. qdisc_change() calls ops->change without the qdisc lock, and
cbs_dequeue_soft() reads the fields with plain loads:

	credits = timediff_to_credits(now - q->last, q->idleslope);

On 32-bit, WRITE_ONCE() on an s64 is two 32-bit stores. With this patch
the upper word is non-zero for a negative sendslope or a large idleslope.
Could a concurrent dequeue see a torn slope value?

The next patch in the series, "net/sched: cbs: use atomic64_t for
idleslope and sendslope", appears to fix this. It converts both fields to
atomic64_t and uses atomic64_set() and atomic64_read() for every access.
hicredit, locredit and the slopes are still updated together without a
lock, but that is minor.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209121301.66308-1-163wangjack%40gmail.com
