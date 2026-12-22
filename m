Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976861;
	b=iTGJVLf1XWRd++jYMWggFWA1pPWOF91N5vzHPIp/fDc0Kjq/D2rPSl5qkFRb8AyMkwCR
	 0+7595rFv7whHRaw1XsFAFU2lJxOL9gPpyLcjXBNQFLAvR6Ug7pNwRwbBgvS6h2nWaHZx
	 PWgIUkTeN++UEDuhssioMrr3aIB+m3Z1rIxGmxnJU+opNqvs+/K5U60wEosZjOrRek5i9
	 1FWms0V0QQcVAP+s+qmx1Z0wFHOAQWUiVH9aNSTyWUNUXvZ/bAX/i3d92aVbOcazDKesO
	 vF7mo6XwLgpHoIjADbv4iFQnBr42hbDtXCt4S+2jXg1g2Ek9tdzgNzIDnND3Bv+qzrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976861;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=wYHYBbLo2TPFL9Os2BP6cLuic5i+IoLF2mf860yMyds=;
	b=yqHupI2b0sDpUFATDxJ1sWTyJQnGW+cQ54wZnfwHvELhavviJs0iDnvvM6IiiGmE+b3y
	 pz5qaIwJcOB5aceWFtsFm7xSRIanyr3AEolo1T8uqNijKtw8DGgj9So0ZOd2prEpqsVMZ
	 AonMjWGCK2ns+MquIRnX62msbURiDrvptchet5Du+kG7uT9St2+dtSWwM06DTcWO12Qw3
	 p+Za3aGG5gnh58IOQFuUOmd0Bd3H0MbdaV47y26m0rRaq+YSnzZKPvV5yqHbi4Afr2fdr
	 eNuiX2c5ozy8herduBGgc7U//10CLWSKt2CFPsSBLrMfJ5StA5p9zQK0hJ5kCbQ61SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=KvRhhnKd;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480F9606A31A;
	Tue, 22 Dec 2026 22:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=KvRhhnKd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=wYHYBbLo2TPFL9Os2BP6cLuic5i+IoLF2mf860yMyds=; b=KvRhhnKddV0qpP764iAaMzHsQ0
	T+pamG51l1KJr0tc0ehbfKBhCzLagPupzhk0gJL50zOEXTawdzI5ARh1BwEB0edVOjZyLUlj4STgv
	/8TqMeMEeb0Cz9m982pizqdV+y+wRnl0FkaVztnqSmyLptO3o7TH2Y6t9p7Y7w2qtKKg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xg7ug-006dme-O3; Tue, 22 Dec 2026 23:00:54 +0100
Date: Tue, 22 Dec 2026 23:00:54 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: mv88e6xxx: free IRQs when g2 watchdog
 setup fails
Message-ID: <3f837e25-9158-45bc-a305-53d65550bd38@lunn.ch>
References: <20261222215135.2691026-1-bailuyao1997@gmail.com>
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
In-Reply-To: <20261222215135.2691026-1-bailuyao1997@gmail.com>

On Tue, Dec 22, 2026 at 09:51:35PM +0000, Luyao Bai wrote:
> mv88e6xxx_g2_irq_setup() requests the threaded handler on
> chip->device_irq and then returns the result of
> mv88e6xxx_g2_watchdog_setup() directly. If the watchdog setup fails,
> the device IRQ stays requested and the G2 IRQ domain and its mappings
> are not removed. mv88e6xxx_probe() then goes to out_g1_irq, which
> skips mv88e6xxx_g2_irq_free() and disposes the G1 mapping of
> device_irq while the G2 handler is still attached to it.
> 
> mv88e6xxx_g2_watchdog_setup() has the same problem one level down: if
> the irq_setup() register write fails, the watchdog IRQ it just
> requested is not freed.

If a register write fails, you are lost, the hardware is dead. You
don't really need to worry about unwinding, whatever you do is not
going to work, the hardware is dead.

With this in mind, should we care?

> Reproduced in QEMU with a test module that provides a software MDIO bus
> answering like an 88E6352 and fails the write

You must be board if you are modelling dead hardware. Please find some
other way to entertain yourself and don't waste our time.

      Andrew
