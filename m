Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015659;
	b=QgPvuzHQAeHQuGyrjd6J6JT/ajjE1D7hjlgog7baNVFB+zTGONG1nweDzTsLZ9Td6OCF
	 9uUIVHKDclXb0BwB1LFhMa09Cxw2ATAhXSgG+ccenVQDF1c3FP0Tmd9wr0Oanik8Jllkk
	 xv8gc2VfOVXzj/b/RS/ub302f2suptEu0z3l6Q+QWweeIqEJ5IjNeMoVBtZxr95gTQRqG
	 aaMvAbqTE30MOvBXK+Oc1YuTqsIiHxTOXT/b4slmjnMEaUf1JeFw1qG7IIKfFuR7qryYL
	 xcHjrcaF3MaQzuwe3rnMUF5r40UAb1CxP51672MGF4w3PrMRng+J76QKszMKIi63W6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015659;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=yQDgx2cP6JajtdGr4N9T1ZDFYjdh+NXCkzRTrox08mI=;
	b=J1GhwsBoAmYyROY2c3SAvPk2evWpICXVBZbcTpZEqdVpXdMYcMVwsLKA623L3iPL2qJ4
	 yZzG1p1C4CAEewBjhsQj8Olh18bxPoOBiR834GBQiOQZgWp16iLgIlSD6V0f1azUXd89a
	 y9HcWWfHd6Zfy4zWixql/Hyy0aMvNisdG8zbld9mQx0derVAhFTXpRiZDIpHI/PLIrwiZ
	 zBX/l3HrUUvJxyoryDAQU+bty+Lp7fmsNN+6vMVDkVulx+8DdLTfS+km3h8jO1hMdIq1v
	 R9OKu4ZX7/1V2pnSJELDXbKmN8jvn7YZlxpyQaVG+K3y7Z9CDI4VO8J/YVH/3ACsGVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aeHFFQrG;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF9D606A31A;
	Wed, 23 Dec 2026 08:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aeHFFQrG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=yQDgx2cP6JajtdGr4N9T1ZDFYjdh+NXCkzRTrox08mI=; b=aeHFFQrGvslbNtUFcnyOFfkYbm
	u654PzYBalDdkn520EM/UAM+j1/esSaGDNFoZHFeJhW9OHkEee9xa94ti2ooIRIoB2DZxv/JCVHW+
	nbPboPxCAPnuQ/A3T4EV+SOK8//b30cleDv49Zjy3v6//iZvAlcsbvbS9DmnhMLbnYfw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgI0R-006k0e-GF; Wed, 23 Dec 2026 09:47:31 +0100
Date: Wed, 23 Dec 2026 09:47:31 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: mv88e6xxx: free IRQs when g2 watchdog
 setup fails
Message-ID: <39045212-3ca7-4c74-8013-b7c0a5657fa1@lunn.ch>
References: <20261222215135.2691026-1-bailuyao1997@gmail.com>
 <3f837e25-9158-45bc-a305-53d65550bd38@lunn.ch>
 <20261223032912.2922012-1-bailuyao1997@gmail.com>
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
In-Reply-To: <20261223032912.2922012-1-bailuyao1997@gmail.com>

On Wed, Dec 23, 2026 at 03:29:12AM +0000, Luyao Bai wrote:
> On Tue, Dec 22, 2026 at 11:00:54PM +0100, Andrew Lunn wrote:
> > If a register write fails, you are lost, the hardware is dead.
> > [...]
> > With this in mind, should we care?
> 
> The switch is dead in that case, but the machine is not, and the
> interrupt that stays requested points into freed driver memory: reading
> /proc/interrupts oopsed in 2 of my 3 runs.

So what. The purpose of the machine is to be a switch. It might do
other things as well, but generally, it is a switch. If the machine
cannot do what it is designed to do because part of it is dead, do we
care about leaked resources? They are a minor problem in comparison.

Commit 66f35533024f ("net:
> dsa: mv88e6xxx: Free irq if checker setup fails") was applied this
> month for the same sequence in the PCS code: an irq is requested, a
> register access after it fails, and the irq is not freed.

We Maintainers need to decide: Do we just accept useless patches
because they are theoretically correct, but in practice pointless,
because it takes less time than arguing with the developer they are
pointless. It is about minimising the time we waste, so we have more
time to look at useful patches adding new features or fixing things
which bother people. Since you have decided to simulate a dead switch,
i expect there are many more useless patches you can generate. So now
it makes more sense to spend my time stopping all of these dead switch
patches before they are submitted.

> The same return is also reached with a working switch, when
> request_threaded_irq() for the watchdog interrupt fails.

O.K, this is a little bit more useful. Still mostly pointless, why in
practice would it fail? It probably never does, but at least unloading
the module and loading it again, might work. But how many OpenWRT
users are capable of that? ~0.

So, forget about dead hardware, word the commit message about
theoretical recoverable failures.

> 1. Can this one go the same way after January 4, with the changelog
>    rewritten around the second case?

Yes

> 2. Is that the rule for all fixes of this kind in this driver,
>    including those after a failed register access, or do you not want
>    those at all?

I don't want to see resource leak patches about dead hardware anywhere
in network drivers.

   Andrew
