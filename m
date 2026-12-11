Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002511;
	b=g8aGL+c1KOiVcdaz9uitZ9Z42DLo/C3WCjdJdMdsvdKbmahlm6SVygHR5wgRDiiAQ7jP
	 SGGGHzMwcgNqxIB3ESxpDBnljDc1YIBsbqHA9kYvHh0nE00yfD3b1UdjTFwpGYKirw/QF
	 lxTCev6884B0RVwScj6diPxbLo68WBwsh8junkKmu6mug7+7DrPjnJeuUPtQWTbz9zN7Z
	 IFXPmyo4HpDGBuM9wSSjMI2gJ9PojLcOVabUEjX8Cp/2PxVgfahG/sqJU7TwfmyqilFtj
	 uGrIRfEmaSC/VVgaSd3ta/6hSkiAH9j2BByUjocHf+Atif+CwbZmZv9/g22HVM+CRDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002511;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=CCu+PyrKhBpgq1NZe1asSCbz8U2L4Xrwv+G1dO+IN3g=;
	b=BsbWCUlb+fD+FCd9xtWUSk5A6dRfj2fe2sNPZh3ohtj7GYMzMc01RSRGGGSIQNfNpJHg
	 91SOi/rqwubzqYhEt9wDoW6psGpGeftLfje8RkkM74nZdOtH9JXOG7XJcboJCK/wy7DyD
	 hFWHWXkNlhqr9ODIKbycIp4u0duc0kswvU5ofjKHVZXMZmRhXou+Ef49p2hJkBVrxUHIm
	 YlD1kfi39E9IvB/t1y6xuKvsNeZSM5zBK5oVThhxjw9D2z4ZXsd46jlnUgGp5vMjN0yYs
	 xUyapbbAGDniFyz+H130O4k1teH3OuGw6VVnzREZjiPnwlofEiGGnoJSwPpw0X/Y0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="A+2YI/X8";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A08606A31A;
	Fri, 11 Dec 2026 15:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=A+2YI/X8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=CCu+PyrKhBpgq1NZe1asSCbz8U2L4Xrwv+G1dO+IN3g=; b=A+2YI/X8b0I6Eje2ajcdN00+sc
	rIgVw/9wycfNyMGdLdMPZM3ShMBdNTKPa79PxY3+o/urVTKI2tB5CSDt8iRflR2sJUaArL3EqnuFm
	rnV4qwjuFnCoNJHa5cGW27FsXD7xA+y/z8RZ56EQzwjEfkLem9VXslueZvJnaltTlr2M=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xc2Qy-004cq9-Fj; Fri, 11 Dec 2026 16:21:20 +0100
Date: Fri, 11 Dec 2026 16:21:20 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: SkyLake.Huang@mediatek.com, daniel@makrotopia.org, davem@davemloft.net,
	dqfext@gmail.com, edumazet@kernel.org, hkallweit1@gmail.com,
	kuba@kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net] net: phy: mtk-2p5ge: silent LED error in no pinctrl
Message-ID: <b12b4174-34b5-4e6a-a4a5-2f29e2ff53f5@lunn.ch>
References: <2e6d45c3-7d5b-4f89-a69d-a1238e9ab733@lunn.ch>
 <20261211065050.742459-1-amadeus@jmu.edu.cn>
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
In-Reply-To: <20261211065050.742459-1-amadeus@jmu.edu.cn>

On Fri, Dec 11, 2026 at 02:50:50PM +0800, Chukun Pan wrote:
> Hi,
> 
> > Doesn't this mean the DT blob is broken, declaring an LED without
> > matching pinctl. So we do want the error, so that the broken DT blob
> > gets fixed.
> 
> Conversely, if the LED pinctrl is not declared in the DT's phy node,
> this error will occur [1]. So this error should be ignored when there
> is no LED.

If there is no LED, there should not be an entry for it in DT. If
there is no entry for it, why is the pinctrl being selected?

As i said, something is wrong:

1) The LED is listed in DT, even though it does not exist. DT broken

2) The driver is ignoring DT, trying to select pinctrl for an LED
   which does not exist. The driver is broken.

The warning you are seeing appears to be a symptom, not a
cause. Please fix the cause.

       Andrew
