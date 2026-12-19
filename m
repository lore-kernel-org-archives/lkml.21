Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677654;
	b=hB3r4yVJ5KDytSxORaYxmJQ7/DxdtZzg4Z6VJjjTLv5obwXT2K9BtRI24rlqIFyb2Zj1
	 UFkuUMFNmI4+MTDsDwHptpgZiQ3//dmp6rUuppgc+6/dcIZEvNhiVOen+zwHcZirDprk1
	 KAQhoSWmAYSGkG5c6ejZ/fwC1JOjMqsmc3sTSG+pzGfERVh0LmE+sa+WZdXH7G+rMVE0G
	 DgvUmscnjNojjqyzlrzH/I23njsYdHFxHHZ0eSw09m9n22atp5RYCMiMswo5J2Z3w47qM
	 eDQ+XEuaD1PqFLE+N+YsJ/t2CoDOC5bnvdzAnXP2l4Ixnp0CkPnig6kvddCbZ38PKsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677654;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=FNLZkp3VkOtDc4+oJwiSVzwSbYZTBJSj62pmOlI42r8=;
	b=lrq437x5xc+tiVsNCoFaBmpTIG9QR3Er4iit9+CsUOoMq8LvfP4lsWxgAk3DejukYDfd
	 Mw5gz8Q8s6YWfhK33HoGGclOpwmyHHn4RuOkvWtEeqMjyBcgZiv2y14m82iLfPJ8QY3N1
	 husWi8XPJMqjrErXto07bmCI1nzzMalZuKv/M3yu0WRhhLmA6eveEmmy7EZGa++AW9//c
	 FWjrnS2SB690x7RXsJdn76WTzMt+0+ez2uwKVUyV/OU1AWG94X0LGeUQnbvxSyJgk/8ia
	 BrvpBUIhc8WsqzOyUsncPO7ouKaRqM5oOpRpHTsgS8uO3C7fj7kdgrPCFyinKjDwP1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MyN+zCKv;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95237606A32F;
	Sat, 19 Dec 2026 10:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95237606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MyN+zCKv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=FNLZkp3VkOtDc4+oJwiSVzwSbYZTBJSj62pmOlI42r8=; b=MyN+zCKvAbviO4H5sZ30TO2v/V
	e1qu7AUbDGkZ3e3ClPyjfT1ejpPgLmsAAemAAW0LmtPpMkDOPnq+rgqyhlyPhIO7XCLGXt5qP4zdE
	PKkOnQnNoOBQ3FtZd097hC3/ZLM8gZj//jq8P9BSn6ybF8lhhFtnD0dywIZMLthoMbtU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xes4a-0063r5-HO; Sat, 19 Dec 2026 11:53:56 +0100
Date: Sat, 19 Dec 2026 11:53:56 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Hanyang Zhou <justiceupholdyqm@gmail.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Luke Howard <lukeh@padl.com>
Subject: Re: [PATCH net-next v2] net: dsa: mv88e6xxx: size ATU snapshot
 buffer and region by num_macs
Message-ID: <fb150991-fbaf-435f-b4a2-9a8ddcaa9d37@lunn.ch>
References: <CA+TLk-6LpuYsCkHdUnhPJuL7ZaXKBMGprxWQJU2PgGd61oQkJw@mail.gmail.com>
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
In-Reply-To: <CA+TLk-6LpuYsCkHdUnhPJuL7ZaXKBMGprxWQJU2PgGd61oQkJw@mail.gmail.com>

On Fri, Dec 18, 2026 at 08:01:23PM -0800, Hanyang Zhou wrote:
> From: Luke Howard <lukeh@padl.com>
> 
> The ATU devlink region and its snapshot buffer are both sized by the
> number of forwarding databases, but the ATU can hold up to
> mv88e6xxx_num_macs() entries (which is 8192 on the 6352 series).
> 
> Fixes: bfb255428966 ("net: dsa: mv88e6xxx: Add devlink regions")
> Assisted-by: Claude:claude-opus-4-8
> Signed-off-by: Luke Howard <lukeh@padl.com>
> Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
