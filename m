Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744718;
	b=ks/FC8YAXI9rjYKUB+Xzqwec/aVytX2PtM6x9e2ywKdgIW25Qb0Hqg/Qmvgu9MDREM58
	 td0eDE8FiFRxH8ochxQZ5DqlkkziNwnTKJCY+ft6KKq2z4iMAdPkOqkU+w2VzHhaDMjVu
	 Z5c1RFQ16qe/ACsu17VqN1ZvA+5GDNy63ojRlImw8X2Pr9TjuTaKTTmqEVo3WnE1j8NPT
	 iylx8OuzyIRCNUD+7BCG+vhU1jvByhdWK85FX/KLpS4WwBao9B3qP45FGOfGmuhqcnK8e
	 nSdhlcQGumGv7PaFq3vtgdhWcXbkvMIHfoNDm+Tc4tjHd0Eic+jpSOr9/bKnpbE/Ciw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744718;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aqry0CD3u1IVojzF4IswsQ306NTSmdQM3dr/8FG7wuE=;
	b=18ERtwCDKELWkxoUuNxGHLgfKRaDO9Ep31gHUaUg5qZXKlqMrr9tWfvLQMxP2KX218pR
	 urKdkLrSwzq5nl2bS4jcwA1fAxIbpjHxZx1exIdFJ0wj3/NZ7y27zDU9xPY/UfZkeXHd/
	 LxCkUyjj4ImrseB09dBcaarJt9pEJ0o4HugbywvvQRm5zWRQaUh4ttrfcVHmHNEfQj/+P
	 fU3uwAhhPXQp/XS/r542/kjmtLsIGwAB8TaRVSN7DWpbSErLqWqdcP1tQ/rQZFNJ6Mpg+
	 h6N9O+eFxvkpESHFmz/BS+KWGiUzUKvwgLOefzh2gDzooBUuiaDnOdeAKzH9I1PKjIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ia2IkzWm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B50606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ia2IkzWm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469A81F00A04;
	Tue,  8 Dec 2026 15:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744717;
	bh=aqry0CD3u1IVojzF4IswsQ306NTSmdQM3dr/8FG7wuE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ia2IkzWmPH2c6JklG71hhP7y3o9U9jMpu39NMJFLqlva4qotzDlLlZCYDqx8B0qxd
	 HBO74fSvsr832gbGMbddwppdHhVndgIdJuQeI92vd/WzJbf0UdbqvsQFcesVeuwExs
	 Rb6y858byXTSHTepSkzF5ER/YWNv01rf0Gc89bbVu+46TFzxkE7J6+MzpFDRBUapWi
	 ll+yRTAyUyMcooqUJJ6j0kmzymGxuSBxJmuxmL/tyBP6rfgtWo7TyhieFJYwPh9e+S
	 RXNVKFBc7QlwQ54/XhA6/H7suK4k7Yg6dkdtwX/IPPvslSnY3iFrtuORGzcX4CD8MR
	 QFS0jjgkzogvg==
Date: Tue, 8 Dec 2026 08:45:15 -0700
From: Keith Busch <kbusch@kernel.org>
To: Fengnan <changfengnan@bytedance.com>
Cc: Keith Busch <kbusch@meta.com>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, hch@lst.de, tglx@kernel.org
Subject: Re: [PATCH 0/4] timer driven interrupt polling
Message-ID: <axgmCxYxjTkTOa62@kbusch-mbp>
References: <20261207215220.2842115-1-kbusch@meta.com>
 <147571f2-7194-4390-9f1a-2fe78900fe30@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <147571f2-7194-4390-9f1a-2fe78900fe30@bytedance.com>

On Tue, Dec 08, 2026 at 03:44:15PM +0800, Fengnan wrote:
> I'd like to refine the policy on top of this series and run a full
> head-to-head comparison against your current version. Before doing
> that, could you share your thinking behind two of the policy changes
> in patch 4?
> 
>     1. Dynamic period (66% * outstanding * irq_ns, 10us..1ms) and the
>        post-drain period check in nvme_adaptive_poll():
>        Was the main goal to save CPU at higher QDs and filter out low-QD /
>        rate-limited workloads? 

No, CPU savings wasn't the goal.

I couldn't arrive at a universally better period even on just one drive
under different workloads, so the period is derived rather than a set
value.

I only had one model of drive to experiment with, so the resulting
policy here may have overfit that setup. Thanks for sending your data
over. I'll try to incorporate this information into a better policy.

>        On single-drive qd256 we saw CPU drop from
>        99.9% to 68.5%, which is great for CPU efficiency, but the long
>        ~280us period left most of the throughput gain on the table (+3.4%).
>        And on qd64 writes / 12-drive qd128, re-checking period after
>        draining the CQ seems to either prevent entry or kick queues back to
>        IRQs early (as Sashiko also noted).

The post-drain check is a leftover from when the period was recomputed
on every poll, and I agree it ends polling too early. I'll fix that.
> 
>     2. Re-introducing periodic revalidation every 64 poll windows
>        (NVME_ADAPTIVE_REVALIDATE):
>        We had dropped periodic re-sampling earlier because on multi-drive
>        workloads, a single queue returning to IRQ mode while other queues
>        keep polling tends to measure an uncontended (faster) IRQ baseline
>        and then fail its next trial. Was there a specific workload shift
>        case where you found periodic revalidation necessary?

It exists to refresh irq_ns, which the period is built from. It's also
where backoff gets reset. Without it, a long workload that occasionally
fails POLL will ratchet up the backoff, then only reset after an idle
gap, even if polling wins most of the time. No specific workload shift
motivated it, though, and your point about measuring an uncontended
baseline is a good one. If dropping revalidation works better, backoff
just needs another way to decay, like after some number of successful
poll samples.
