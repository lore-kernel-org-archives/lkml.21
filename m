Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743513;
	b=xupoinbW1NNLE48hUoE3FgGDr+hNeXSzgqKLTV5AEIjICXmqQjPn5xC2ll8jlpwHo5yY
	 TGJuAQm1UNOpQ8VLD1qrYlGL3W1ZXdze4q/rkLdXupGjX9SWeNYOa6w0giCrpv+9Y1PLM
	 SQnWFBCUnY66MJ5HXsy5xVddIEhKawC1TH8gbi7cbupBKW/5TLEqRP6FoPRSv24mjh1Ke
	 sZ0dLq93quQOUPHnBaS2GoarOBwLUUzQSfWeHyg40x4M8NPf570s5ir5Dk8hTh+VHtKrV
	 IuWf8alSXLojI0I8COAhl2We0Fo7SBfS1mtJ/EyegJqP2LZeonrEHXBBYUCVLkYZohw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743513;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=//wsayjXBCPSNKQaK5tP+ztxvbgPOUvACX9Ty2GpO5A=;
	b=XEXAT4b8R6TeX2Anl1L4Fb9f4hL+XDWKPPKn8cgnNNKpaMBX3VUs4nXP+663uJ/viwda
	 XDqtrKWWTxaOOxGfIkwKLtiL0pKeu67mB6X7pnVqmbB643fDIvBZGWPPm08QVbE4hKlHq
	 PJJ5CV8xrIbzMPyrTtM5pJD67QUUUxAce26Y80kkZzHp2XX+XKUNxIyyqoDCiicDiZJp0
	 zZgPXGFb8C2TvJdrns3zr/lxVIzxL1DHQBfjtFWekkCTPCiTjhkmg29/0rMWmN3nkBvem
	 o4lppK1lU6eEhHDlxuPKxdubPQvpTAK1ylWLxcXavLrnTtgHrXR46cEXV26feVqm2XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=eF6NgyOD;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881E7606A32F;
	Tue,  8 Dec 2026 15:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 881E7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=eF6NgyOD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=//wsayjXBCPSNKQaK5tP+ztxvbgPOUvACX9Ty2GpO5A=; b=eF6NgyODUYtRsDbzDQa/De8Iyk
	Jb9f8655ApMGCSGPICF04DPfTlDXRU98iwSp+Vn1+zFJvAYMqWJjVkwVw6+ySluHQNR47AVm3/Yx8
	w78pFmTdtJpeHdz0qjsgfvMXFTrlyXLJFTvNq6q0tp0TR77LxLfAP7c85t87YZBh7s5Y=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xax3Z-003xB2-If; Tue, 08 Dec 2026 16:24:41 +0100
Date: Tue, 8 Dec 2026 16:24:41 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Javen <javen_xu@realsil.com.cn>
Cc: "hkallweit1@gmail.com" <hkallweit1@gmail.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"nb@tipi-net.de" <nb@tipi-net.de>,
	"maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"daniel@makrotopia.org" <daniel@makrotopia.org>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>
Subject: Re: [PATCH net-next v5 2/4] r8169: hold MDIO bus lock while loading
 firmware
Message-ID: <3f57bda8-a032-4eec-a6c4-541f48a5fe5c@lunn.ch>
References: <20261201094454.1150-1-javen_xu@realsil.com.cn>
 <20261201094454.1150-3-javen_xu@realsil.com.cn>
 <7cbb093d-bfd7-4efb-899d-f888ee20feee@lunn.ch>
 <a3d73fd9133144f28e716ca6f034c5c0@realsil.com.cn>
 <95978163-95dc-4958-a0b3-0885674daea5@lunn.ch>
 <442df8997b3e455894e44c59418822b6@realsil.com.cn>
 <0b501530-ee45-4bea-9217-d0c790c8f3a2@lunn.ch>
 <0e93995e54454161bb84d73361fa7a97@realsil.com.cn>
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
In-Reply-To: <0e93995e54454161bb84d73361fa7a97@realsil.com.cn>

On Tue, Dec 08, 2026 at 05:53:50AM +0000, Javen wrote:
> >
> >> But for single chip, the firmware contains mixed configurations for
> >> both MAC and PHY. It has strict timing requirements. During execution,
> >> it uses PHY_MDIO_CHG to dynamically switch the access target. The
> >> sequence is interleaved and cannot be split to into two separated
> >> phases.
> >
> >I can understand the sequence is interleaved in the firmware file. But what it
> >not clear to me is why you cannot do the split at runtime? The PHY ignores all
> >requests to the MAC. The MAC ignores all requests to the PHY.
> >
> >What goes wrong when you do split it?
> >
> 

> Some of the registers written on the MAC side are shared between MAC
> and internal PHY. The sequence requires the writes on the two sides
> to be interleaved in a fixed order. Splitting it into two part would
> break the order the hardware requires.

O.K, so you have a bad design, which hopefully the next generation of
the silicon will fix.

But there are lots of other layering violations you can fix.

I suggest you start by replacing all calls to rtl_ephy_write() and
rtl_ephy_read() using phy_write() and phy_read(). Being able to
clearly see PHY code in the MAC driver will then make it easier to
move it, step by step, into the PHY driver. I think you can do a lot
of cleanup before converting to phylink. The conversion to phylink
tends to be a single big patch, so doing as much as you can before
hand helps.

     Andrew
