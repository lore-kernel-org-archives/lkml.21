Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242314;
	b=pupNzDCD/Sy9vnXT2lbq43UAEIhLSbtBI5CDNZgk9+QpxdlA40jpWWhp48F+kWXMuXf+
	 EYDo6nSwBIoIi3YpaouEb+TYzXGhUXyFFVWXzqd/nk8xjImcOHmxPVptPaE31UsXdmfvn
	 tcn5WuhYXnIjIefIBEYSeBjLK4mQpzUrUUlNDSIxnj63QLqGO5EXvUu6EJ30mNBeefObs
	 EcC4DmEFStt0beHwFT1PEeeQ+mIWWV/kCzK5dh65qSI+M2FNaYudCEAzH9ARVc7PcuIna
	 uNoFtKcV4M3VJotkC8PCEao5XWBr6Pn7R4JA501SYaBQUIVZw9TPFeiXfohonytNzmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242314;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=o2Jm3DdZLx+8hw9DjmFtFYA8b2oxiDVJY4OwdbIkXSo=;
	b=f6DKqHJeEpEur5Eza52Q6hr1i8GfoDI1UtYAOQoewm68LXDsGHQ1uNEiAKHxP/Cnv3Fv
	 wEr0QEg90ur/O2q7YKLo+olbsdb8OBmwbD3lZ/qWvNFwksHvCEambWUBJt0Ig4bP3dHOD
	 ADY0W1HrwSffmxD0Pz6UzR3wJ+9fOLZYrUKAg34ctotyEArHGKLb/9yTyTzk2AZtV4x/x
	 KEr+11gRgdJpLczB3w6OjD0/k4V+AeSWbdHdA5czgG03WcihBlomTFnOJo9ZDW318ASAS
	 BPlS9G8Gqe2Iy9MSp1yUEXV29dY1m3AGrTA3IyBazYGYPAqZtulikAF22LjUw+bABAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fj8iI2ar;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94C5606A31D;
	Mon, 14 Dec 2026 09:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fj8iI2ar
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C40D51F01563;
	Mon, 14 Dec 2026 09:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242314;
	bh=o2Jm3DdZLx+8hw9DjmFtFYA8b2oxiDVJY4OwdbIkXSo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Fj8iI2areL9KTPEZixQAebRgiE4ibeIZ1UKTCf0pOh4FMKvDI8SdMkxqeGhQdjZzR
	 SHmwWIv+g+R2u0ltukHWRRozkHZGqT2vFSyXRxMBR01gI57Uv6ldWWyNzmSv230UyY
	 INDP372uzer3/ycTCvMrdiTCrX7qolrmCBmCJjgVApeVKKjFBB+tqGel7gsDE7Cx8z
	 EIUd/MnhzVe7737dcpYJ5QYhqiahp49lA59EtKUCsGzVWeyBYwmI/AxVsigXQiXOOO
	 go+PVxkTclOXI9ZEdKlMuyCp6MXf8YTaZV8KOixhjmXErzwVy/dvhJ59zYqi6FYBoi
	 hZipmDBhhA1Fw==
Subject: Re: [PATCH net-next v6 2/3] amt: bound the source-state work of one
 Membership Update
From: netdev-bot+sashiko@kernel.org
To: omar@blockcast.net
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org,
 willemb@google.com
Date: Mon, 14 Dec 2026 09:58:33 +0000
Message-ID: <179724231333.3136.7859767765424325292@kernel.org>
In-Reply-To: <20261210091732.4091243-3-omar@blockcast.net>
References: <20261210091732.4091243-3-omar@blockcast.net>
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

- [Medium] amt_report_budget() allows twice the cost of a one-record-per-
  group refresh.
- [Low] This patch has no Fixes: tag, even though its commit message
  describes a remotely triggerable bug: an authenticated AMT gateway can…

--

amt: bound the source-state work of one Membership Update

This patch charges each group record of an IGMPv3/MLDv2 Membership Update
for the walks over its group's buckets and sources and for its per-source
lookups. It stops applying records once the total goes over twice the cost
of refreshing every group the tunnel may hold. The budget is enforced in
amt_igmpv3_report_handler() and amt_mldv2_report_handler().

> Found by review (Sashiko), not seen at runtime; a gateway that completes
> the Request and Query exchange can send such an Update.
>
> Assisted-by: LLM
> Signed-off-by: Omar Ramadan <omar@blockcast.net>

[Severity: Low]
Should this patch carry Fixes: tags? The commit message describes a remote
gateway causing unbounded softirq work under tunnel->lock. Stable
backporters will need to know which kernels are affected.

Two commits introduced the per-record loop with ip_mc_may_pull() as its
only bound:

  amt_igmpv3_report_handler():
    bc54e49c140b ("amt: add multicast(IGMP) report message handler")

  amt_mldv2_report_handler():
    b75f7095d4d4 ("amt: add mld report message handler")

So perhaps:

Fixes: bc54e49c140b ("amt: add multicast(IGMP) report message handler")
Fixes: b75f7095d4d4 ("amt: add mld report message handler")

The earlier patch in this series, "amt: make the A-B source walk linear",
has no Fixes: tag either. The patch "amt: make the per-tunnel group and
source limits configurable" does not add them.

> diff --git a/drivers/net/amt.c b/drivers/net/amt.c
> index 79d68bcc7ccfd..f24964831e87e 100644
> --- a/drivers/net/amt.c
> +++ b/drivers/net/amt.c
> @@ -2157,11 +2157,45 @@ static void amt_igmpv2_leave_handler(struct amt_dev *amt, struct sk_buff *skb,

[ ... ]

> +static u64 amt_rec_cost(const struct amt_dev *amt,
> +			const struct amt_tunnel_list *tunnel,
> +			const struct amt_group_node *gnode, u16 nsrcs)
> +{
> +	u32 nr_sources = gnode ? gnode->nr_sources : 0;
> +
> +	if (!gnode && tunnel->nr_groups >= amt->max_groups)
> +		return amt->max_groups;
> +
> +	return (u64)AMT_REC_WALKS * (amt->hash_buckets + nr_sources + nsrcs) +
> +	       (u64)AMT_REC_LOOKUPS * nsrcs;
> +}

[ ... ]

> +static u64 amt_report_budget(const struct amt_dev *amt)
> +{
> +	return 2 * ((u64)AMT_REC_WALKS *
> +		    ((u64)amt->max_groups * amt->hash_buckets +
> +		     2 * amt->max_sources) +
> +		    (u64)AMT_REC_LOOKUPS * amt->max_sources);
> +}

[ ... ]

> @@ -2194,6 +2228,13 @@ static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
>  		memset(&host, 0, sizeof(union amt_addr));
>  		host.ip4 = saddr;
>  		gnode = amt_lookup_group(tunnel, &group, &host, false);
> +		work += amt_rec_cost(amt, tunnel, gnode, nsrcs);
> +		if (work > budget) {
> +			netdev_dbg(amt->dev,
> +				   "Membership Update over work budget, %u of %u records ignored\n",
> +				   ngrec - i, ngrec);
> +			break;
> +		}

[Severity: Medium]
Can this budget cut short a legitimate State-Change report?

amt_rec_cost() charges every record for an existing or admissible group at
least AMT_REC_WALKS * hash_buckets = 7 * 256 = 1792. With the defaults,
amt_report_budget() returns:

  2 * (7 * (32 * 256 + 2 * 128) + 8 * 128) = 120320

igmpv3_send_cr() and mld_send_cr() emit an ALLOW and a BLOCK record for
every group with pending source changes. If all 32 groups change, the
report has 64 records, and the bucket walks alone cost 64 * 1792 = 114688.

Across those records the stored-source term is at most 7 * 2 * 128 = 1792,
and each record source adds 7 + 8 = 15. So once the report names more
than 256 sources in total, work goes over budget. The break above then
drops the remaining records, usually the ALLOW/BLOCK records of the last
groups. With exactly 256 sources, work == budget and the report is still
accepted.

One example is a full tunnel (128 sources, 4 per INCLUDE group) with a
host that tracks some sources the relay refused at its cap. A source swap
that names 257 sources loses its last record.

The IGMPv3 payload for that is 8 + 64 * 8 + 257 * 4 = 1548 bytes. That
fits on a gateway whose amt device gets a jumbo underlay MTU
(dev->mtu = stream_dev->mtu - AMT_GW_HLEN). Another gateway
implementation could also send it fragmented.

The robustness retransmissions carry the same records and get cut at the
same point. The lost changes only take effect at the next periodic
current-state report. amt_mldv2_report_handler() truncates the same way.

The commit message says:

  A report that refreshes the whole tunnel uses half of that; a larger
  one is truncated

Does that estimate cover this two-records-per-group form?

The later patch "amt: make the per-tunnel group and source limits
configurable" gives the same result at the defaults. Its
amt_report_budget() returns min(120320, 337920) = 120320.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210091732.4091243-1-omar%40blockcast.net
