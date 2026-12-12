Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038023;
	b=FhpnYc/tWl0aWgWbLocWJo8gbAOmQ7ND024njLpsglKCEBUnYjsAcFhfH7PMwkLm4y7r
	 yoeg7ItSzL0JpM5h/UVYrC+Pej/L4hYFQ0tOe3e63usmMePFOaRcEmA+R3mG3Sd6PS9zG
	 upV8riADXQeRNU/c9bsOTIvZI2KCNRAObnWWIk5zB7lltzfG+Y2ViRP7vrYauUBpEIXJt
	 HOQuB/r6HY4mdpuRt5H4cd95HZJL6xgdEDHOnJsk5UqwNflcDmP865+ZdFQK0wF9WDuEZ
	 t39BKfAA3KKte9PthbEA+WhirrUX6kK9jiEHpTlGy+0+fIRlQnjmCMQWCodHKtAqKnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038023;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=dp+h/mMSAHmPd8u6kBD2kVy5Cei5o7vq2iMmqBwME9o=;
	b=gL7rRB4FchKb9tjw/DgJ1rTQlGD0y+vl5UcGXeUnOedZJ8DbzbUghHI46Waa09gcVVW6
	 /Q2kIh+T18NEY5aOSYFG1k7QXWvk/wZaSCFshCT/mkRj7nysRyqQT5GvkvSGYHYuJ6A0L
	 GBuGso4GTUQV+cOukHrRCmpJilLojRtSj/kdDwChemgAgWhTEFzRlTPfi6NXmn5Oc/wxv
	 9Y9HcBNbLPUL5VHQJHlnGrlb1/Tue+FohHxJ+Nx0K08qUUKL0QXDfIgVa4gIpgaRvPcaV
	 c1czQKy/SPx0BniAVWLSCGbp1gp0DASX+w2o2uyx5XN9fiwEt2kMCtIpUR+R7vJJEag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=akwd3cey;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCFE606A31A;
	Sat, 12 Dec 2026 01:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=akwd3cey
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=dp+h/mMSAHmPd8u6kBD2kVy5Cei5o7vq2iMmqBwME9o=; b=akwd3cey8I+S3qKVJeMhCOUrpm
	shviBts1VFKQAHQHtKniuz9C/tkUPjUz1hD7cgG8trKf7l1/NHQknlBvFm9hnqEU+Vnj2EXEQH5mW
	zqb2yVLqU4w9u9OgQzbfFQwN7+eqdScFLznsBf4leNJ29fvDekQLa2Zikg8z2FfCBi8I=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xcBg1-004iEq-Br; Sat, 12 Dec 2026 02:13:29 +0100
Date: Sat, 12 Dec 2026 02:13:29 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Tristram.Ha@microchip.com,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: =?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
Message-ID: <6f142d29-270b-45cf-8011-33021c34af78@lunn.ch>
References: <20261211025047.12777-1-Tristram.Ha@microchip.com>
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
In-Reply-To: <20261211025047.12777-1-Tristram.Ha@microchip.com>

On Thu, Dec 10, 2026 at 06:50:47PM -0800, Tristram.Ha@microchip.com wrote:
> From: Tristram Ha <tristram.ha@microchip.com>
> 
> MAC cannot send PAUSE frames but can handle receiving PAUSE frames when
> PAE function bit is enabled.

Maxime has dug into pause recently, so i will let Maxime correct me if
i'm wrong.

asymmetric pause allows the Rx and the Tx path to the configured
independently. Symmetric pause has the Rx and the Tx path configured
the same.

> I think the capabilities work like PHY advertisement.  Just asymmetric
> pause means the MAC only sends PAUSE.  Having both symmetric pause and
> asymmetric pause means the MAC only receives PAUSE.  It can send PAUSE
> but it won't.

I would say you are wrong here. What you need is independent
configuration of Rx and Tx. That means asymmetric pause.

Plus you need to return -EOPNOTSUPP when the user tries to enable
pause on Tx, since your hardware does not support that. As far as i
understand phylink, you cannot express this using capabilities. You
need the macb set_pauseparam function to enforce this.

     Andrew
