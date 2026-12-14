Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242315;
	b=TPpoKY7/cmIy+2wchbN6KZ2Uz+/o/Kb8eoR928bZjJVQiU+ZBXFinL20OGdKQZu1xgsm
	 jkROeJgsRoOKRDj2d8w4Hwhud1LseaZ28HR+bEz4JyL1zg43CPeJBFGU4EYcypT5HICzl
	 FjoXvKV9eqQkUEVqlPbJzC93takhHYnj98tkrJOfU2YKf3M8JhLbl2AcM2Frg0e8ZhTPd
	 nvDSqQlJL450ZIAq+3W9eUBASM3/bbcHjCpLJIP0w6l5PdkCSmfQYA8QAfeYHyeY+PlL1
	 E7ABybFxw5uK96DOR2KD10yK7YIyGWJd24dW2BiGAVkFPLVoMAdW2HeYoZYK21pt5qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242315;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=j36rfaAsKi2wghVUZ61LMCpHhLhGwV+gBK1YO3BNQqQ=;
	b=Ery1tDbg8huNZ+rlPfxGuNaLuWDRT4lJpYd98ygGJy9xFl0oWC+oQT4Wcff4W295ZqFE
	 EsFo6ozy24KakKjs2iAvGR+yRvwf4Cp8GfzJzJvPZYgmpgyTsUzL7rZ7BvrpWXjRrqFEz
	 y9Lm93pNZdWss9yh8QH9R8AdisHwpvpAEm49IfVJVfUhJkzgLKv8M/zyL+385MDdK+58F
	 IrZnqDHHpNHPcOIBZwz+lgDC2rR0RixlqJc8PjIgP0Y/uaCqKyB0OAXeo54jcUW2mwk+R
	 gEll3rCaf5321ZPYWD9raX9RmL/8rJ+Pmeco1mqS5YrtrYNh+SwKyu/joiS0GZeG7Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2eVhurr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C304B606A334;
	Mon, 14 Dec 2026 09:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2eVhurr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040B11F01563;
	Mon, 14 Dec 2026 09:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242315;
	bh=j36rfaAsKi2wghVUZ61LMCpHhLhGwV+gBK1YO3BNQqQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b2eVhurrehjZVjhGZUSufWCY3LoS21B35KUZPPLcuP7pHxoMeIwuC36k9dnrezSPW
	 ujTD6uXt1JW9OIr3JhvxfvHwGnep67y0o0LI5e4VLpHs7XHOmlv4D/uS1EQxJR8jrc
	 g74bG4MTN3vKQs5FMNG9tc4n79B8cBS7R/GCFfOlSnKc+K+kUI2dW+HPvM22Agwe7i
	 j1ZGMi1JBLME4YSy/t9VpMQmf0bLTmFcXoZ7XTF5U5R3J6j9I+Dvp2FzPQ3DzOhrFq
	 uwMMqlw8AUI2sZcrGH2Lkj6Tf7h7ncoiqhO2YqVVziz8VUb7tuBOL0pxIaNd9SeY2p
	 EXll+1gld0p+Q==
Subject: Re: [PATCH net-next v6 3/3] amt: make the per-tunnel group and source
 limits configurable
From: netdev-bot+sashiko@kernel.org
To: omar@blockcast.net
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org,
 willemb@google.com
Date: Mon, 14 Dec 2026 09:58:34 +0000
Message-ID: <179724231455.3136.4045464550964859399@kernel.org>
In-Reply-To: <20261210091732.4091243-4-omar@blockcast.net>
References: <20261210091732.4091243-4-omar@blockcast.net>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] With small configured limits, amt_report_budget()
  (drivers/net/amt.c:2214-2222) can fall below the cost of a single…
- [Low] amt_tunnel_expire() (drivers/net/amt.c:1471-1518) holds the
  device-wide amt->lock with BHs disabled across…

--

amt: make the per-tunnel group and source limits configurable

This adds IFLA_AMT_MAX_GROUPS and IFLA_AMT_MAX_SOURCES, so the per-tunnel
group and source limits of a relay can be set when the link is created.
They are capped at 512 and 4096. Source lookups are now charged by chain
length, and amt_report_budget() is capped at the cost of one MTU-sized
legitimate report.

> diff --git a/drivers/net/amt.c b/drivers/net/amt.c
> index f24964831e87e..5382c84222cc8 100644
> --- a/drivers/net/amt.c
> +++ b/drivers/net/amt.c

[ ... ]

>  static u64 amt_report_budget(const struct amt_dev *amt)
>  {
> -	return 2 * ((u64)AMT_REC_WALKS *
> -		    ((u64)amt->max_groups * amt->hash_buckets +
> -		     2 * amt->max_sources) +
> -		    (u64)AMT_REC_LOOKUPS * amt->max_sources);
> +	u64 mtu = max_t(u64, READ_ONCE(amt->dev->mtu), ETH_DATA_LEN);
> +	u64 srcs = min_t(u64, amt->max_sources, mtu / sizeof(__be32));
> +	u64 recs = mtu / sizeof(struct igmpv3_grec);
> +
> +	return min(2 * amt_report_cost(amt, amt->max_groups, amt->max_sources),
> +		   amt_report_cost(amt, recs, srcs));
>  }

[Severity: Medium]
Can this budget drop below the cost of one legitimate group record when
the new limits are set very low?

Both bounds assume a report names at most max_sources record sources. A
gateway doesn't know the relay's limits, though, and amt_rec_cost() still
charges every source the record lists:

	return (u64)AMT_REC_WALKS * (amt->hash_buckets + nr_sources + nsrcs) +
	       (u64)AMT_REC_LOOKUPS * amt_lookup_cost(amt) * nsrcs;

Take IFLA_AMT_MAX_GROUPS=1 and IFLA_AMT_MAX_SOURCES=1, a relay limited to
one (S,G) per tunnel. The first bound is 2 * (7 * (256 + 2) + 8) = 3628,
and min() picks it.

One IGMPv3 record for the tunnel's existing group (nr_sources=1) that
lists S sources costs 7 * (256 + 1 + S) + 8 * S = 1799 + 15 * S. That is
over budget once S >= 122, and a 1500-byte report can carry about 367
sources in one record. With max_groups=2 and max_sources=1 the budget is
7212, and S >= 361 exceeds it.

In those cases amt_igmpv3_report_handler() reaches this check on the
first record:

		if (work > budget) {
			...
			break;
		}

It then ignores that record and every later one, including IS_IN, TO_IN
and BLOCK records that would refresh or remove state. The MLDv2 report
handler behaves the same way. Without the budget, amt_add_srcs() would
have stopped adding at max_sources, and the group timer would still have
been refreshed.

amt_newlink() accepts any non-zero value up to the policy maximum, so this
patch makes such a configuration possible. The defaults are not affected:
the budget there is 120320, and the largest MTU-sized record costs about
8.2K.

Should the first bound allow for records that list more sources than
max_sources?

[ ... ]

> @@ -3652,8 +3686,10 @@ static int amt_newlink(struct net_device *dev,
>  
>  	spin_lock_init(&amt->lock);
>  	seqcount_spinlock_init(&amt->key_seq, &amt->lock);
> -	amt->max_groups = AMT_MAX_GROUP;
> -	amt->max_sources = AMT_MAX_SOURCE;
> +	amt->max_groups = nla_get_u32_default(data[IFLA_AMT_MAX_GROUPS], 0) ?:
> +			  AMT_MAX_GROUP;
> +	amt->max_sources = nla_get_u32_default(data[IFLA_AMT_MAX_SOURCES], 0) ?:
> +			   AMT_MAX_SOURCE;

[Severity: Low]
With the higher ceilings, does amt_tunnel_expire() now hold amt->lock for
much longer?

amt_tunnel_expire() does the whole teardown under the device-wide lock,
with BHs disabled:

	spin_lock_bh(&amt->lock);
	...
	rcu_read_lock();
	list_del_rcu(&tunnel->list);
	amt->nr_tunnels--;
	amt_clear_groups(tunnel);
	rcu_read_unlock();
	spin_unlock_bh(&amt->lock);

amt_clear_groups() walks all AMT_HSIZE group buckets. For each group,
amt_del_group() walks the group's 256 source buckets and destroys each
source. It takes source_gc_lock once per source and once per group.

At 512 groups and 4096 sources, that goes from about 8K bucket visits and
about 160 source_gc_lock round trips to about 131K bucket visits and up to
about 4600 round trips, roughly 16x.

Meanwhile other CPUs spin on amt->lock in Request handling, new-tunnel
creation on the Update path, event enqueue and key rotation.

A remote gateway can fill its tunnel to the configured limits and then go
silent, which forces this expiry. amt_report_budget() only bounds the
work of one Membership Update, not this path.

amt_dev_stop() already does the same teardown after dropping amt->lock:

		spin_unlock_bh(&amt->lock);
		...
		cancel_delayed_work_sync(&tunnel->gc_wq);
		amt_clear_groups(tunnel);

Could amt_tunnel_expire() also call amt_clear_groups() after dropping
amt->lock, once list_del_rcu() has run and tunnel->dead is set? How that
interacts with amt_dev_stop() would need checking.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210091732.4091243-1-omar%40blockcast.net
