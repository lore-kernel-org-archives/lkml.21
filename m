Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447087;
	b=qZwmBH1FFfDQdC2p6hdQyEbz+zV+NtZNQ9HyxNlESuPOdMQ+atoOGFqXF8AoeruncEmH
	 PecjM+hUR9u0lAaqMp8GQXYFjO6XjIOdOj4yo3AQlmUIvR+CSDpIBRc0EDCrQi6r5XbIz
	 0Q8vOuQnK1Fn9ZSyWUSxcgpOL8yfK0Pms8SHwTa/BRE1QKCV4VaicjSeBSa+WggtbKXby
	 XegzuVNAw2NDQmqmv2ckQE7l8qZBg02Txs55pJdU5qy6sZYYzW7HL74aSQP0NZsEmEmgB
	 x3loACyolozg6jcx8kz2HOmVih9EojuzKtF3/kvetEfdGfvO90t1VkVTfjMXsyUOkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447087;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=unyJ++dbcOzBZ544wsntBz5kuHuNO9aUnvLquLFw1u4=;
	b=ZTJ+l/jJIYqL5DdDq5CA8qeo4EVYL2UDahUQC1GlfrEO4yn64MZxXAP7uTb2fshSQVpm
	 o6aN597xIsDb8iSWuwAUw/iPRbaqpOR/4vKFbfiExvJ+d6K3l4IxUmtAhYrp3Uld/2VRz
	 D+3zzDp3ZjBbTxR0L3ntfk+ZAoGZHx2kaeyCUL8HM67h7lPzaOLBidDsnOPUVy8iiaUY6
	 e6WGqvAazaLU3gGd9CStp5cEIBnXXWRzk9sEPmmN/Jie997EKuIHLM1ReNr9LchvvA/7i
	 vmMbrA0spr2Nb4VXDXLWLx68G8AXMM/XE24M2OwENiwAJjgy9qVuaBIy+4QZORL87YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=qKM9FP+s;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA7F606A320;
	Wed, 16 Dec 2026 18:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA7F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=qKM9FP+s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=unyJ++dbcOzBZ544wsntBz5kuHuNO9aUnvLquLFw1u4=; b=qKM9FP+sjYlQqYQMwq99TeEndh
	J6c+HWUEhD7NsriVFvoNFvUlku5NOFFO3sYXsxhyLJuVmd2Bdv7Z79adIBZeQR2ZJnsLCpu7Af+FX
	gWGugJlhHatDQQ9rcDjE7HUZCWjq72c0oYaYfEkCZU6Sb3gTKpmyW/YG2Ak1Ejq3d4wg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdu5n-005YOI-Cc; Wed, 16 Dec 2026 19:51:11 +0100
Date: Wed, 16 Dec 2026 19:51:11 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Rustam Adilov <adilov@disroot.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Taiga Ogawa <zectaiga@gmail.com>
Subject: Re: [RFC PATCH v2 net-next 1/6] net: dsa: tag_rtl8_4: add support
 for RTL9607C tag variant
Message-ID: <dda39caf-e26e-429b-b682-95c7c4bb5f5d@lunn.ch>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-2-adilov@disroot.org>
 <7482ab00-16ac-4335-990a-812f0c4cedb9@lunn.ch>
 <18f875f55868396d0849392ec30c5b47@disroot.org>
 <775b5c14-f21b-4cd2-ab52-17bad95bb8b7@lunn.ch>
 <b1a1a009f688121ac4580c3a174bf3fd@disroot.org>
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
In-Reply-To: <b1a1a009f688121ac4580c3a174bf3fd@disroot.org>

On Wed, Dec 16, 2026 at 06:21:10PM +0000, Rustam Adilov wrote:
> On 2026-12-15 23:07, Andrew Lunn wrote:
> >> Oh yes... i found about this soon after from sashiko review. Clearly i
> >> shouldn't have blindly trusted myself to spot all build issues without
> >> compile testing it first. I spent some time yesterday trying to make
> >> backporting this patch series work on OpenWrt so i can actually build
> >> instead going back and forth with local files like it was originally.
> > 
> > Ideally, you should be testing net-next. 
> 
> The upstream kernel doesn't support rtl9607c platform (yet) if that is an
> acceptable answer. And also i have only ever compiled kernel from the OpenWrt
> environment and no nothing about compiling kernel by itself if that is what
> you mean.

Compiling the kernel on its own it not very difficult. It is a skill
worth learning.

Newer kernels generally work with older user space. So what i normally
do is build the net-next kernel, with all the needed modules
builtin. I use uboot to tftpboot the kernel, and use the existing root
filesystem in the flash. Maybe not everything will work, but if all
you are interested in is testing the switch, do you care if the wifi
does not work?

	Andrew
