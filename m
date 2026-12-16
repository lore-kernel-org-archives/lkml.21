Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411569;
	b=5a0vN5LQAdRuEVaZSOgok3OG/1HZoJlA9Pjk169CIYpYIv6ltUsMhphK1S4iXFc/IwpN
	 kyOqSQ7zMWr7GdqqWsXyJABucM5SkmO27qnOzRVSZhQ/SHIFdPzglzHVU737B2pqKp15p
	 d8+NmvkMRuSH5qyQ6SOajABeyXU1bTjU4fUrYFGJe0Mu3M67Bsog77XtPHMmc1cjshwek
	 DzNx7nLY7mRrmiKkgNU0MQ4UlWhgQh0GMpvLeafWFi2xWgXoPopLhEEQrWQVGrFpLcDEK
	 mIS6Eny4Q5DKsPwKc1jB59ZxrKYTwsdELQb4Mb4JSL3StYieTQROFxsZtCEfeJ/HMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411569;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=AmXARmeoYlMOPFsg9D7zm0yqpSiurAbD8FYyDiGZJDA=;
	b=Z4iQP5ODvfcErrhH8qQ0zphcDR2tBt6wo8K6YC0w+K/DSK4QZnafunpMUH0vl+BpIoJ5
	 fx/7b2pJxT7kM6maVC5jjd61LwaiWwaRULH5z/DL28FVuOYfjSuSTMhRzp/scZc22psUT
	 HMW8G6bh2Rfx35VXMgv9zWDCe8n3lOOUJKWtd5BSj/fZVq7ZWAxf2O5JfXXC6AzCrAK9i
	 sYJkxFKM3Tode3v/j3kgVUsWB/5FN6103N7fIC2kAFg+a/RswKwSs9tP9TkYI9ld6MIqR
	 4D89UyqDco8c9Y+hdlPXZoNx7XhjvPXt4SkNDUtLVwIsXq4PlnqmWAzdG5ruo8GzaWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+Xr8WvR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6DD606A31F;
	Wed, 16 Dec 2026 08:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+Xr8WvR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D10141F00936;
	Wed, 16 Dec 2026 08:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411568;
	bh=AmXARmeoYlMOPFsg9D7zm0yqpSiurAbD8FYyDiGZJDA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h+Xr8WvRBcAdxS+KbimjswfrRUI/6E79xEok97avUl4cp89+NciMcSDhNwP3Plwq/
	 jip5HTIC22oMIYSh/YGYpFgXtVHYXh+ZxC94BBEnj6r0WkY65hmG905uj7FB3jvZb6
	 u1/x4Pz+SA8jX9ApI7ZpwHblQqNPJ8OHjdUREIFgsnjqE8FcX790AKwM8wwYPR+QXw
	 dIBSG4QkOSZ3b0DFprAp22PXJzgUvmgumaXx0ioCpUPa5Rs49Jno/vBTb/f10lgrNc
	 bRLrgbNpHiwQ9gsoxZi28mZklY65kXCAAFzZaVRA+NIES+kvUG6Cxk1eZZs9shn5QX
	 y2dhLHNJXEfLQ==
Date: Wed, 16 Dec 2026 09:59:18 +0100
From: Manivannan Sadhasivam <mani@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, jjohnson@kernel.org, edumazet@kernel.org, 
	linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, 
	andersson@kernel.org, christopher.lew@oss.qualcomm.com, deepak.singh@oss.qualcomm.com, 
	raj.bhagat@oss.qualcomm.com, juha-matti.tilli@iki.fi, jeff.hugo@oss.qualcomm.com, 
	daizhuang.bai@oss.qualcomm.com, jeff.johnson@oss.qualcomm.com
Subject: Re: [PATCH net-next v6 1/4] net: qrtr: Allow the host QRTR to assign
 a unique node id
Message-ID: <q5gas4iq4sr6s7poprng7iidfsm7c6jofbfwhng5cm2prq4gvb@rbim3t7hfhxg>
References: <20261114-qrtr-multi-ep-v6-1-2eb9885659e2@oss.qualcomm.com>
 <179478985187.3136.15328141866524028119@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <179478985187.3136.15328141866524028119@kernel.org>

On Mon, Nov 16, 2026 at 12:44:11AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] A failed node-id insert now drops the packet, where the old
>   code still delivered it, and a dropped HELLO is never recovered.

Node id insertion can genuinely fail when there is a conflict. And when that
conflict happens, dropping the packet and further is the way to go until the
conflict gets resolved at the remote end. Continuing is not preferred.

> - [Medium] In AUTO mode, nid and ep_nid can end up different, which the
>   commit message says cannot happen, and the rewrite logic then…

Fixed in v7.

> - [Low] The TX path now uses node->ep_nid as the destination, but the
>   readiness guard still checks node->nid, so packets can go out…

Fixed in v7.

> - [Low] The new control-packet handling is keyed on the QRTR header type
>   (cb->type), but the consumer acts on the payload cmd field.

The driver was using 'cb->type' as a check in multiple places before this
series. So this concern is not new and can be fixed separately.

> - [Low] The struct qrtr_node kernel-doc describes @ep_nid as the
>   "endpoint's own node id as received", but qrtr_endpoint_post() latches…
> 

Fixed.

pw-bot: cr

- Mani

-- 
மணிவண்ணன் சதாசிவம்
