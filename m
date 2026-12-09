Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802727;
	b=CKoRkfSHVPmgUN3F6AKsbgNBU4LmS8I093fmY5S60SLjAn9Oa0WoEnAhM0u8CysDudjf
	 uvSR/wd5xCseVoi8RPFX5fdzj/bNlvTS0sxIM38biW1UUTi2xfUoeGdeTiSMVtSoXjLPQ
	 OxlaIQcM82FsMMU6+pefokKRvGd1OTW93FtRaUr1JfuJRjPRVVh5ki4sa/xBuRQPFV+vv
	 QagnxRiQ3Pm6VXlYIp2HoUkn444dk7YbYgj73zltMbrEPb/G41ZeuyPRWgHgT4sfYrKUW
	 edc76ygEn07jRKePi8Gy0CCKMf9tbLya0W7hmq8j7teJPk7bC5cqS1PkxbrCxb8ZmRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802727;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7ekqxHX+7VOjlWP01RJo4FG6P//YTQ/NgoJnLz6Xp9M=;
	b=eUoClMB4w7f0k3TnlzWmsQjfFrl9GSsni79aU5ijc0GyWNwz1cXPQm4rERk9iDXVUB0h
	 SIpQKOyAhSCLzi0xQpegGwiMXsAL4tnUjDnFR/27XdZf0r7Kx4GB2e4QyWK9/LV9b4BWR
	 BShTDO9OQspvQQEMpGP4bCvRccBdPZLlojY4ASeJrteQR8kalIEFh7WXTb4ZC7uzo6Exp
	 p0b7chKzZ/8u3RHX8fYjz4ODODK6gGDtmarOrcqZWi80PIw0Q5PNidQUIdwR7avl8EiZn
	 27jsm3r3FKCVgMpkDfeQn/q3ySUMMpt4gUiePJBDs3mSY9pbGmU+VZSrMlQ+JMrUOVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4JeoK86;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64ECF606A31D;
	Wed,  9 Dec 2026 07:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4JeoK86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8FF1F0092B;
	Wed,  9 Dec 2026 07:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802727;
	bh=7ekqxHX+7VOjlWP01RJo4FG6P//YTQ/NgoJnLz6Xp9M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I4JeoK866zOiz9fkTXemxk+x3msiKGoOTOHdaWyL5WTKD88YOurHlCojMrYxTPZNO
	 uJpaYjhPr/WX47MqcwvJNM4bB0wr/FtpIoJyPlKrTwvem2gjjOuqnOky8tE0cQ0yjP
	 RCOlHCsPHkaepUb8qw6ufcgJCVV+XAwSVmIiqKgXozrbMzP3uO09k07ZhhQ0HOzjjo
	 TpsUPs3+T4MGZ8dYJ8HrNIzyvdWSeNxqouoFdYaIpy2FvaHPMBAC8nztsfIzVzd2oO
	 O/1kKcnWFNPNUf8sL5vo1g+R5qPU5JrWPN8RmgZaizVbOhlVNvuWNwsx3kLKkABTI8
	 /hLnCG1KYZjjg==
Subject: Re: [PATCH net v5 1/2] net/sched: cbs: use signed 64-bit math for
 BYTES_PER_KBIT conversions
From: netdev-bot+sashiko@kernel.org
To: 163wangjack@gmail.com
Cc: vinicius.gomes@intel.com, jhs@mojatatu.com, xiyou.wangcong@gmail.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, victor@mojatatu.com, mhm.dawod@gmail.com,
 esalomatkina@ispras.ru, andriy.shevchenko@linux.intel.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 07:52:05 +0000
Message-ID: <179680272574.3148.16924093930202484349@kernel.org>
In-Reply-To: <20261205073304.86227-2-163wangjack@gmail.com>
References: <20261205073304.86227-2-163wangjack@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch does not finish the ILP32 32-bit-arithmetic fix for
  software CBS.

--

net/sched: cbs: use signed 64-bit math for BYTES_PER_KBIT conversions

This commit casts BYTES_PER_KBIT, and speed in cbs_set_port_rate(), to s64.
The idleslope, sendslope and port_rate conversions in sch_cbs.c then use
signed 64-bit arithmetic on ILP32 kernels. The goal is to fix software CBS
and cbs_dump() on 32-bit kernels, which broke when BYTES_PER_KBIT became an
unsigned long.

> diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
> index 1c93469c56e3d..cb14500a1f7cd 100644
> --- a/net/sched/sch_cbs.c
> +++ b/net/sched/sch_cbs.c
> @@ -335,7 +335,7 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
>  		speed = ecmd.base.speed;
>  
>  skip:
> -	port_rate = speed * 1000 * BYTES_PER_KBIT;
> +	port_rate = (s64)speed * 1000 * (s64)BYTES_PER_KBIT;

[Severity: High]
The commit message says the casts "ensure signed 64-bit arithmetic on all
architectures". Is one 32-bit expression still left in the software path?
cbs_dequeue_soft() divides by port_rate, and this patch does not change it:

net/sched/sch_cbs.c:cbs_dequeue_soft() {
    ...
	int len;
    ...
	len = qdisc_pkt_len(skb);
    ...
	else
		q->last = now + div64_s64(len * NSEC_PER_SEC,
					  atomic64_read(&q->port_rate));
    ...
}

NSEC_PER_SEC is defined as 1000000000L in include/vdso/time64.h. On ILP32,
len * NSEC_PER_SEC is therefore computed in a 32-bit long. The product
wraps for any len >= 3, and it is only widened to s64 when it is passed to
div64_s64().

For example, with len = 1500 the product becomes 1056413696 instead of
1.5e12. At 1 Gbit/s (port_rate = 125000000) the division gives about 8 ns
instead of about 12000 ns. So q->last ends up roughly equal to now.

With q->last close to now, this check in cbs_dequeue_soft() almost never
fires:

	/* The previous packet is still being sent */
	if (now < q->last) {
		qdisc_watchdog_schedule_ns(&q->watchdog, q->last);
		return NULL;
	}

timediff_to_credits(now - q->last, q->idleslope) also counts idle credit
during the frame's own transmission time. With a backlog, the effective rate
becomes about port_rate * idleslope / (port_rate - idleslope). An idleslope
of 50% of line rate would let close to 100% of line rate through. An
idleslope of 20% would let about 25% through.

This is the same pattern as the BYTES_PER_KBIT case: a long constant forces
32-bit math on ILP32. The follow-up commit "net/sched: cbs: use atomic64_t
for idleslope and sendslope" does not change this expression either.

Does this need a matching cast, such as (s64)len * NSEC_PER_SEC, for
software CBS to work on 32-bit kernels?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205073304.86227-1-163wangjack%40gmail.com
