Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552025;
	b=nQ1AXi4qJK8JfMQ40c0sAxsBVBL+KUU1e/b8OASp2S5zPXL/07dkAP/dtIJppvDZTW4J
	 97YyswHZUVPQS7HQA250DmlSpqBrZR+K7doaBYCYZSzVEbffqo+nYqHM0VBB+fxhEk3AG
	 PEQ8nkQzjf4aaAoXLrwXU2Rk+zqWkb5f9Lq9XfhdaaQHvPAu7F9KRCwT4He3u4wjQaMXC
	 6+jBYgIhzDv0pX+g8n4cwOSsMAx3nPC8kzFeRuWNPAGq7JVrGU8h1apHwtU4HRPn6ZSuL
	 Un9vZnof9ppKB9xhuKY7eYZ8WbuvMA1vv9KkP9j2ii0wDnxylnaaqt+E1wJeo0BcMNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552025;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tXxPulSUCJ0XNnS89eSiaVPKkmoyyofaBYnsyZJxQFQ=;
	b=mRa9R8Iugxq8KZNaF/Y2j8S327GTIXRk+71llhFoEIij0mZZ/nJVL6VTNBjH8MUayA+u
	 pc3RUl/O30+TRWpLIV6fRe8sFWnF7N0JmvTEgN8RotTz91vIgwT3OQz9chjLLQqAPA3Lr
	 NcTGFpAHU4a08ou7TVgcX1FGdB9q3O4+B2HcoTUrvUTGFGqiWzqqnEYiLj0PodNm4Pd3l
	 B47sckwkEZqLtBhQAH2qW/DIdItVVdScp7s0QEE1GPAIgSFMuGyOrlWxP/9IY8Ym9VCyx
	 d25JvBm3mDEmzTke42vvh1fw/wJdDxLywOwKX5Y60+Gm9t7dTPWouo6MpGjzNBVCiSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCjmyJbI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830F6606A32F;
	Fri, 18 Dec 2026 00:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCjmyJbI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA5411F000D9;
	Fri, 18 Dec 2026 00:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552025;
	bh=tXxPulSUCJ0XNnS89eSiaVPKkmoyyofaBYnsyZJxQFQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fCjmyJbI210zpuiKOWVLUzNBGIf5LXzwIm3Y/b3cF9QTOu5rEzq/tQeT+lxJmZb5W
	 skK7LkVpxXzvdK8MKNO5nfAkIKpRDOfO164WfRqYm1T16kBOvH2T4wdUNuVGA+pd2S
	 26nIiwZi3xrzzsU9ylOJEURek9i4SQEEWUxEe9QxBVM3wS/tntFEZGHmj6NRo8+Vec
	 3E+iBdxGcn3MTvOfK0vp/q1eEZPjaqUvWcIiSPklZl4Lj+huMyqOzmlMr+Ym/DYsoS
	 m4KU/I9oXHtvotDcVVZWyVs32bB2AgG26Af5RDJlnvvRIsfHZTv82YYeR9PVutI52O
	 1bKQ+G3fNlZ0A==
Date: Thu, 17 Dec 2026 16:00:24 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Simon Horman <horms@kernel.org>, Ivy Lopez <skunkolee@gmail.com>,
 ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernek.org
Subject: Re: Missing from stable Re: [PATCH net-next v3] net: starfire: fix
 ioaddr sign-extension causing ioremap() failure
Message-ID: <20261217160024.205fbc9a@kernel.org>
In-Reply-To: <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
References: <20260908124119.GW40544@horms.kernel.org>
	<20260909002829.224639-1-skunkolee@gmail.com>
	<20260910094328.GR40544@horms.kernel.org>
	<62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 8 Dec 2026 20:36:11 -0800 Ethan Nelson-Moore wrote:
> On 9/10/26 02:43, Simon Horman wrote:
> > On Tue, Sep 08, 2026 at 06:28:29PM -0600, Ivy Lopez wrote:  
> >> ioaddr is declared as a signed long, but is assigned the result of
> >> pci_resource_start(), which returns an unsigned resource_size_t.
> >> On configurations where the BAR address has its high bit set, the
> >> value sign-extends when passed to ioremap(), producing a bogus
> >> 64-bit address and causing device probe to fail:
> >>
> >>    ioremap: invalid physical address fffffffffe480000
> >>    starfire 0000:08:04.0: cannot Remap 0x80000 @ 0xfe480000, aborting
> >>
> >> Change ioaddr to resource_size_t, matching both the return type of
> >> pci_resource_start() and the type ioremap() expects for its physical
> >> address argument, rather than unsigned long, which is not guaranteed
> >> to be wide enough on all configurations. Switch the associated error
> >> print to %pa accordingly.  
> > 
> > Sorry for not noticing this earlier, but probably this should
> > have a Fixes tag. No need to repost just for this but I think
> > it should be:
> > 
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")  
> 
> Hi, Simon (and Ivy),
> 
> This patch didn't make it into stable because the version committed 
> didn't have a Fixes tag.
> 
> It fixes the driver failing to work at all, and was tested on real 
> hardware, so it should absolutely go to stable.
> 
> It's commit f5f0fcfcb30c ("net: starfire: fix ioaddr sign-extension 
> causing ioremap() failure") in mainline.
> 
> Is there a process for forwarding someone else's commit to stable 
> without destroying the attribution?

FTR the bugzilla report is from 10 years ago. I assumed Ivy just
pointed an LLM at bugzilla and doesn't actually care. Hence no stable@.
