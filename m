Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366284;
	b=bMej2bltJLA7bEG2VNBgstJIeHGMlMzID/U2upt1pKnCkgXWav3OswbsvHlCgEnqE8Me
	 Cbl67x2kZAv3MtGVW1WEf1/w2SbAlAStyX6Kvvi0r8XzVtwYPOxDBPYz1QCKXsoGQMfup
	 hkJkXoeYFRZhr6EDJr/YdzT9bnP54csEaA4JCGnZPSBt+Xlo4ytKhSHUi07n/eLz71ovu
	 tFW7Jksz3sbH30E7AwpMd3TaM5bNyKHNek6n13pWe+amoDIbjPPfHLguSDxuyBZta4vez
	 DvNsq/z/4kBPPlHmUed8DbOieN1c+WAlMbUojIdY7Xq8/6umA+cJSVOLjAq9v4oQg/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=RplW/J+2Nio6sBOaoNdEEacYu0ySfw4wqzfOs9IGlbw=;
	b=HGYgQ7V/dDf/m7hrMw+yZBUNjseN+BfRLBSFM8y6/ib1K2uAu57G3ExhHeHcLJffUFzR
	 ZJO65ILXurdORNG4hXBFWpRGFpEIJ2s0BzNcVa0Uj4MorG8mfVWZDOewKPdg3kXNs0CR3
	 29pvMPuxR41Er/FwueAI6OxGYgIY0ApREiwd5uHOgVw/sfsd3SKzgfgeJ5n9qE/8YjOps
	 jwzbrEWKfbQw0V7/sbfaOZJXJiN0803HfX5JMUPrKFn935K+n50nbqav8J0P1sW+r6HaC
	 zhfQ5xchPefN1eUvXq6YQWq1c9JLb9ob2+Gver4WUEAsLnC8d9N5sfIUleqfPs9b65A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KH04t/uG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D72D606A31D;
	Tue, 15 Dec 2026 20:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KH04t/uG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC9891F01564;
	Tue, 15 Dec 2026 20:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366283;
	bh=RplW/J+2Nio6sBOaoNdEEacYu0ySfw4wqzfOs9IGlbw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KH04t/uGL/HzSWKC7/dW27UfFq+4X1/3TlZGCbjMRMUvT9XTroUJCoAKq+8gresRK
	 v3rNLCi0XkLldGK9J9XDFscxbE3zTKeE/pURxTihNGpR74c61XI88bdotTgwOzcQPW
	 VEUFWpPJowbAMc6g5y58sqsvzo9Paf7/L0aSxjjCmADcLWIZg26pDrGORW6soZdmNf
	 AGMQzInS1fmKf+N/QICGZx3NJKAQhV5sCxOhZeZ5veZ5WH5yt431aWoHD+Snb1JoyY
	 QhadxLgCA6srYxSFDBbYHMTuu6L9XbWF95KGCqFvfDtD6TN3TLg/kNih+vjfzwo3vE
	 1Hg3E3B9FOm0A==
Date: Tue, 15 Dec 2026 20:24:39 +0000
From: Simon Horman <horms@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: yuanfuxie@stu.pku.edu.cn, GR-Linux-NIC-Dev@marvell.com,
	netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: qla3xxx: init workqueue and timer before
 register_netdev()
Message-ID: <20261215202439.GA192805@horms.kernel.org>
References: <CC87EAE3-A7E3-49C7-B04D-0FF426E1C58B@stu.pku.edu.cn>
 <179688615088.3148.4630534709931180308@kernel.org>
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
In-Reply-To: <179688615088.3148.4630534709931180308@kernel.org>

On Thu, Dec 10, 2026 at 07:02:30AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] ql3xxx_probe() in drivers/net/ethernet/qlogic/qla3xxx.c still
>   calls netif_carrier_off(ndev) and netif_stop_queue(ndev) (lines…

It looks like this issue is a legitimate concern regarding the completeness
of this patch.

pw-bot: changes-requested

...
