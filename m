Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044422;
	b=LgpSqbBjr+LyhhEvykAmud6l+qSRTF5XvNnzGW/4Hcz3X0tRyAp0tisT/qAh77qx7Y2J
	 3DZr2KsvLRsi4qdsXdet6shm0JI3gf2tuxTs86AQpLj6/vsjx6SvgJOvekRNlNJCLxQ3C
	 jqrKcZOcY517QckIOwIXkrCvsOExEQ89mNVS8h1nMPXlc+dYhrWpp8AxYiHhJUva+h9Q3
	 fZqx37Ovg5HVTlHW82dGmmcVYPMWBRB3xjQoU1ptS4uwAETXAl2hKnkVHq5BBda4FLQhd
	 7rpzdaL8mzuNvkbxyWGQF8V/CugKJJY+Kiibft8cy+ZA8FYZsRh4fwbIQxfp1oeOQhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044422;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=+1kCNuH7Nm0VqMlCFMw1g2xHriifr1sF2i0v7j9/YI8=;
	b=GgtcXicGBOgZVSxY1UD1Tb9AxmvylUHvOjj2j0DeqGzzUePxQ22HVC7EPF8QT+aLcwq6
	 IWsv89Qy20zPbmXYAQZqKxafHjpo6qyum1hRLWRw2YB4lxJQhNC35Ew7bNTyMZNTCjune
	 K5Zx+6UkeDwhlsO2vK5ncwYv1CmHO5ikiol3BtJBjox23tR4ow8sORr3c4kuHVvuUFbjv
	 0MaorNAxYj0xugdKsRaFw6mpa5CwEp/zn8y5Kg95xBmjrhgGJfvNWF7kauBqLC6YFiQOx
	 NksPQZ03LLXF2iyUGfnqw7ui8TkYqWHsrTm8W5z9TP254NpdRqOVqFlEX2aJsdmhzoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=NHTGQlyb;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5693606A320;
	Mon, 30 Nov 2026 13:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5693606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=NHTGQlyb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=+1kCNuH7Nm0VqMlCFMw1g2xHriifr1sF2i0v7j9/YI8=; b=NHTGQlybeURpABF5j1qc0J5qxa
	sQu+xQc9IxXyw1OF+mEUCQ315MSrc+z3Iz2RlUC2neUFHWxR6rcbg4Y6t1KGGQo4/YSCaO4HCufit
	59OQZBhhbRlco5ggAqajPO4p4H7oqcY/nc+n4dWi5i+Vx5Kq9bPIpcN23Q3S4cUE/G4s=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xY1C4-002MvW-1H; Mon, 30 Nov 2026 14:13:20 +0100
Date: Mon, 30 Nov 2026 14:13:20 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: George Valkov <gvalkov@gmail.com>
Cc: Gregory CLEMENT <gregory.clement@bootlin.com>, briannorris@chromium.org,
	johannes@sipsolutions.net, krzk+dt@kernel.org, francesco@dolcini.it,
	johannes.berg@intel.com, kees@kernel.org,
	miriam.rachel.korenblit@intel.com, rongqianfeng@vivo.com,
	wenst@chromium.org, rafael.beims@toradex.com,
	avraham.stern@intel.com, error27@gmail.com,
	s.kerkmann@pengutronix.de, sebastian.hesselbarth@gmail.com,
	robh@kernel.org, conor+dt@kernel.org, Frank.Li@nxp.com,
	chunfan.chen@gmail.com, arend.vanspriel@broadcom.com,
	peddolla.reddy@oss.qualcomm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v9 3/3] ARM: dts: armada: WRT3200ACM: add
 marvell,invalid-reg-hint-in-rom
Message-ID: <9f0741a4-825c-4e05-954c-ec2a49ff2e8b@lunn.ch>
References: <20260827175850.89395-1-gvalkov@gmail.com>
 <20260827175850.89395-3-gvalkov@gmail.com>
 <87jyly1esi.fsf@BLaptop.bootlin.com>
 <CADOrJmYw8J7kH+wAhK6P8_J432R2Usn0Tv+Xc73pwFOaXM=_xA@mail.gmail.com>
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
In-Reply-To: <CADOrJmYw8J7kH+wAhK6P8_J432R2Usn0Tv+Xc73pwFOaXM=_xA@mail.gmail.com>

On Mon, Nov 30, 2026 at 11:45:33AM +0200, George Valkov wrote:
> Hello Gregory, and thank you for the update!
> Is there anything else which I need to do or just wait
> for the last patch to get accepted and backport to OpenWrt?

It should appear in v7.5-rc1 in around 4 weeks time, and in v7.5.0
about 9 weeks later.

Backporting to OpenWRT is up to you.

	    Andrew
