Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028426;
	b=uyKHZIYKWNykBaQaGqo+2HnERG0bqWmkPrKejG5r4a9dafU6jQLluVd0wQ4IPGSmFMFf
	 GRQG1Zsvm5SIW9xsTPKK7522EUzKSHTJLy5RciWYDCS8d30cBgkPXtP1GYLn4kMApT8B8
	 H80RXfZl6JkXxf/zXwEfCgF7sdYJpy7Rm9B1Ky3EFHnhy19fbKH3ayeS0U68nQgf1sxIq
	 mbzCOwRXVseeS1klxXlltC987jPFTjPNgdLIS8l+MKFnN3Jt95xz4s3agVg2tTONt+Au+
	 yE/+2q1U32Grv7KwpLi5ETAwXa2Hp00BTEnApOGX2oShTx4VQ+TY3sb9jbguGS+XXKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028426;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QSpS04dyMjGCsZI9+etUCaV0Z1dw+39jCfuObnGzYBA=;
	b=wGCibNTwyWJtmDEQK0eDXrW7Lo55T9w50G3h4UTkZ0HeROuI1DiVVnuLJVVsg+WDHMoX
	 Y2V6Ublj/iKrE7MQ022WBVsRXqPoiRCAI1CgcQ04WFF2WeyzKUNaQdW1u8TrShf7CYDyN
	 8tSi47lINn89GQL5I0vtBx68V2fikfWX4cqHHgZ0ra8lUwoOFV3MpWIBICzjz0VJWU+Bo
	 g/yVo0AeAhGpHKJSuZVWAp0ZeiKLY6GbzOEKf+lGCa+p0CO1t8LCioWMJGEebyqs7oHLg
	 N7ya1l8lxKdbmez3g/XEhabjPUWQdQAqkweRyOuAbBBB3noiDviniuOo8p2pUoaKlgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvgtsG4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011C4606A31A;
	Wed, 23 Dec 2026 12:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvgtsG4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D001F000D9;
	Wed, 23 Dec 2026 12:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028425;
	bh=QSpS04dyMjGCsZI9+etUCaV0Z1dw+39jCfuObnGzYBA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TvgtsG4k33w2mAcjKX/Ylyf065u+XKdauKFNjfz1rYShm+9R1gucsdBdivPiGPAOl
	 alHh+di0AGNDjj5D699rt93deMCVapbRPUTp46WEIzEM5xYvtTt7nRWb820W5kmncp
	 mzAtCretX+0YzZICZyteZ/ScB/NgeUrEJB79AaF1brncuVZ3mn1nQXw9KUSn8rlyFi
	 Jy36RLBweEv4J02Z7CBI+2GtuyUIa38VHigtadrP/kFYqocfRStVSjz0C099zsgVVB
	 GHb7Y6ZqnB+Mm67LcPRlUqU/CTZxGijnkMN2oSRKcxbd939l4WbGBKekHIAbdGjb+Q
	 h22HbEwBWIMtQ==
Subject: Re: [PATCH net] ipv6: mcast: fix UAF in mld_query_work() and
 mld_report_work()
From: netdev-bot+sashiko@kernel.org
To: xy@heapracer.io
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, ap420073@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:20:24 +0000
Message-ID: <179802842463.179043.16954908226779661596@kernel.org>
In-Reply-To: <20261219191612.148848-1-xy@heapracer.io>
References: <20261219191612.148848-1-xy@heapracer.io>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] If ipv6_mc_down() runs on a non-unregister path (idev->dead ==
  0), mc_query_queue or mc_report_queue can be left holding up to…

--

ipv6: mcast: fix UAF in mld_query_work() and mld_report_work()

This patch passes the work-owning inet6_dev into __mld_query_work() and
__mld_report_work() instead of re-resolving it from skb->dev, and checks
idev->dead under the queue locks and mc_lock. It also switches
mld_query_stop_work() to cancel_delayed_work_sync(), replaces
mod_delayed_work() with queue_delayed_work() in the RX handlers, and purges
the query and report queues before ipv6_mc_down() in ipv6_mc_destroy_dev().

> diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
> index 4e86bfb51202b..4c1c801ee1c0c 100644
> --- a/net/ipv6/mcast.c
> +++ b/net/ipv6/mcast.c
> @@ -1166,10 +1166,8 @@ static void mld_dad_stop_work(struct inet6_dev *idev)
>  
>  static void mld_query_stop_work(struct inet6_dev *idev)
>  {
> -	spin_lock_bh(&idev->mc_query_lock);
> -	if (cancel_delayed_work(&idev->mc_query_work))
> +	if (cancel_delayed_work_sync(&idev->mc_query_work))
>  		__in6_dev_put(idev);
> -	spin_unlock_bh(&idev->mc_query_lock);
>  }

[Severity: Medium]
Can this leave mc_query_queue full with no work scheduled? If so, every
later MLD query on the interface would be dropped.

cancel_delayed_work_sync() disables the work while it flushes it. On the
non-unregister addrconf_ifdown() path, idev->dead stays 0. Examples are
NETDEV_DOWN, VRF enslave/unenslave and a disable_ipv6 toggle. Two things
can happen during that window.

First, a running mld_query_work() may have pulled MLD_MAX_QUEUE skbs and
set rework = true. It then tries to re-queue itself:

	if (rework && queue_delayed_work(mld_wq, &idev->mc_query_work, 0))
		return;

	in6_dev_put(idev);

The re-queue fails because the work is disabled. The worker exits and
leaves the rest of mc_query_queue behind.

Second, igmp6_event_query() still enqueues skbs because dead is 0. Its
queue_delayed_work() also fails, so it only drops the temporary reference.

With the old non-sync cancel_delayed_work(), the running worker re-armed
itself and drained the queue.

After this, the work is armed only when an skb is enqueued. An skb is
enqueued only while the queue is below MLD_MAX_SKBS:

	if (!READ_ONCE(idev->dead) &&
	    skb_queue_len(&idev->mc_query_queue) < MLD_MAX_SKBS &&
	    in6_dev_hold_safe(idev)) {
		__skb_queue_tail(&idev->mc_query_queue, skb);
		if (!queue_delayed_work(mld_wq, &idev->mc_query_work, 0))

An on-link flood of MLD queries can keep the queue near MLD_MAX_SKBS while
the worker runs in batches. Once the queue reaches MLD_MAX_SKBS with idle
work, every later query goes to kfree_skb().

ipv6_mc_up() does not purge the queue or re-arm mc_query_work. Only
ipv6_mc_destroy_dev() calls mld_clear_query(). So the stall would last
until the inet6_dev is destroyed.

igmp6_event_report() uses the same arming condition for mc_report_queue.
Two related cases predate this patch:

  - the report side already used the sync cancel;
  - the query side could already stall if the work was cancelled while
    pending with a full queue.

The running-worker case on the query side looks new.

The commit message says that a skb queued during the cancel:

    stays bounded by MLD_MAX_SKBS
    until a subsequent event (while below MLD_MAX_SKBS) or eventual
    destruction (matching existing mc_report_queue behavior).

When the queue is exactly at MLD_MAX_SKBS, can any later event drain it?
Would it make sense for ipv6_mc_up() or ipv6_mc_down() to purge or re-arm
the query and report queues?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219191612.148848-1-xy%40heapracer.io
