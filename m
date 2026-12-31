Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760081;
	b=eWWDubBubxMm6fh+Quhe4rioJndH5DRFbFIlRSXIQ6Jm+BTjEw84DZIZq5v0+u7Ssl18
	 XxbXnz//K/56iCdFSM2pzX62u4StiaL08rLsAHlpGSWkLrYsG77HB30N/0n0AoTt99KvL
	 e3LglJeqN+QW2B+ymnCjdP8GJc8/CRxgRSfE6wbu8YmgWrivQTe1jYDyOUGYXiPB+xGXF
	 qIqyDtChF5pCsUWynrsKQQ7A4p8+kdAktRO8joCYa5qTPM7cTCTicAy/0BI1tvCQ7zIAe
	 X0Q5ezR/MhQKETbmH9Rkckg/wcxAZbRfia1GvPdLU28EaBm2nzAfkFYHDnD8zuBWLqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760081;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sIdl0JloHhkKYGlGxI3WLojGEHiAh2oISZUfp3mgRjw=;
	b=VuFzfwTrmt5PUHW3ezchPZJwiUfNnPO+vXoOioIY65PMfddiD3N4vf60ZwfwgRpTNl+t
	 lVcvGahA2j6AptSgWUoyqpSztQvn1dpelz3CMJzdNm/S/tfpcuf3umC9ixQyY2Dn99UG5
	 vxEXRuucPAmG1CnF11VOeeVgbGxPihCd0SPvPz65wyhW1Tw/JVI871Bj2xdWnyOeO9IKj
	 7fZ/fsJSWMfeRfPh4wfhYBF1BEslA/pVFdKKHrodbRKTFYW99XkWgDoTpBpZqq2Db41Fn
	 FJPDPcWdzradeSZ5gNzTz6akYY1vcrZprEetpM/GjBh9vXojQstF5nJVShZvV9hET1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ngc9BjyR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D416606A31F;
	Thu, 31 Dec 2026 23:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ngc9BjyR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7AA31F000C4;
	Thu, 31 Dec 2026 23:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760081;
	bh=sIdl0JloHhkKYGlGxI3WLojGEHiAh2oISZUfp3mgRjw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ngc9BjyRwwr+lcE2sZqiplDVnCcyXJj3XGi/Uf0wZ6ZV6LMCH5i3HF3d5K/I+HFaR
	 AWDsgIeWLcNqO1kiI4XqGuSDGiXQCWA1qQUN5mVU0xmhahF3VvvG2LU59IkQ0EIG6p
	 dKmQ39HmuxUQyTO1KiejuT9aBRDD0ERC2cFs/1txwDrvEN2OQ+GGVYYNBQJFTCEWLV
	 g0hdQBJDsooCwJufBmOLN0g5T+j2QS7nYhbptewHKl1X99CqWCFv7Zs2QgqG6qknYG
	 H6tO1A+7dWbj9FZ0mTb5tnJQSclegm0kg+1Rq+DTdWF8rzoVrDjwpnS5J6jrmclmrq
	 /UEK+SduzN+kw==
Date: Thu, 31 Dec 2026 15:34:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Finn Thain <fthain@linux-m68k.org>
Cc: Yuansheng Yang <0xbeac@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Geert Uytterhoeven
 <geert@linux-m68k.org>, netdev@vger.kernel.org,
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net: macmace: free IRQs and DMA rings in
 mace_close()
Message-ID: <20261231153439.2b7d6e1b@kernel.org>
In-Reply-To: <a87ffae7-1dd5-3045-537c-192583ae4b0f@linux-m68k.org>
References: <20261231073810.2236865-1-0xbeac@gmail.com>
	<20261231102822.55dc8de6@kernel.org>
	<a87ffae7-1dd5-3045-537c-192583ae4b0f@linux-m68k.org>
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

On Fri, 1 Jan 2027 09:10:04 +1100 (AEDT) Finn Thain wrote:
> On Thu, 31 Dec 2026, Jakub Kicinski wrote:
> > On Thu, 31 Dec 2026 15:38:10 +0800 Yuansheng Yang wrote:  
> > > mace_open() requests dev->irq and mp->dma_intr and allocates mp->tx_ring
> > > and mp->rx_ring via dma_alloc_coherent(), but mace_close() does not free
> > > them. Instead, mac_mace_device_remove() unconditionally calls free_irq()
> > > and dma_free_coherent() for both rings.  
> > 
> > Please stop sending this. It's an ancient and likely unused driver and
> > you can't get the fix right in 3 attempts.
> 
> I won't object to your "three strikes and you're out" rule for netdev.

Not that, as much as this person has sent us 7 patches for various
ancient pieces of code in last 24h. Mostly ping-ponging with the LLM
review and no human interactions.

If you actually care and review macmace (sorry I missed your reply 
to v2) then it's fine.

Yuansheng, please continue _with this particular driver_.
_One patch / series at a time_.

> But wouldn't it require an actual review of v3?

There's an LLM review coming which will point out things.
The author must wait for AI review to come out before posting next
revision.
