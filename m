Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785750;
	b=kcGWgn37bCPDRJijPbBrSaq8l6JhkPREHCS8mUV2HIeR2JQNi9p+0DH+PHVquCQDrabk
	 Efd2USpyGfsfvwGmOZc10ddNc8WMrlbR+ZLlkBWuvkZiSDC1IlLivlRDVV0Rk3w6eftcA
	 pODdGY0cS7Sgdp3lotKvhmmDbKFiReBqRF3AvuoLWTooBf60JMGx7MyGzqrFvlxaGirvT
	 Bcq5F0BAzP1Vdv2W7MDK7lvHCWQ2fd2PhRkrHtUWehzxolrBU/bS4CtNmWjmBK8Gn35n0
	 53UJOsGSVYnfsj7U0QwEEaTCAe6gpYELDnac9hi3zUZPbeZQf+U/+s5zaJQVOzL9wPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785750;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cSoHEsUIapX/hGZE4ZlKwIQHX7rHU6DP6yyawi33LKg=;
	b=BeifPRfhPcnsHZxQynmTSdCa8Ltjlb7Bje8Hx1z4HFXFC8akqANCJ5mkaw/0bDrDVn40
	 3B+JggGDohE/A/H+oakoe2wlIRIYi/PVKDRPuA07JkMKYlilTocPOAwQOhy/OyKvgOuG5
	 5Kt/FmZQ7zGSc+1k4e2S/U3rxmlFqzdaAyqzOTMoai11XL03sAX3Qy4d0EeM3fXcxnm8T
	 pCdz324lcIc65Lw58TTyWdzvVoMlNdKFeYCXh5+Vu8ksVi+FthY3frDZfuOXrf/0Lkyoc
	 UU4AD3A57/yQ9lAO6qwdL9kNTCCCfzSjWIRuWmcZXX89aKM7BudeEW7DoCCD7BqsAsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ydc6qr+O;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3363606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3363606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ydc6qr+O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=cSoHEsUIapX/hGZE4ZlKwIQHX7rHU6DP6yyawi33LKg=; b=ydc6qr+O3WsqPPbsMahsh/DBo9
	qqzqJDByMzijzfUKlBbcQ5LqUj54GW06n/mEuGnfazVlsSj94I/PyP32XGEci4GAsKMha0lP+o6V2
	a7C7zA1AWNjh2lpWxak2Vx0C8qwfy/b2MPxGcFTGHmhmkjxNPheWHY15t8Kp+vGqNq9E=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfKCI-006Gs0-J9; Sun, 20 Dec 2026 17:55:46 +0100
Date: Sun, 20 Dec 2026 17:55:46 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] ARM: kirkwood: check ioremap() return value and unmap
 cpu_config
Message-ID: <f1eaa8d4-4382-4c21-8f69-69a82ae9dc46@lunn.ch>
References: <20261220153828.26048-1-davemadmaxxx@gmail.com>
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
In-Reply-To: <20261220153828.26048-1-davemadmaxxx@gmail.com>

On Sun, Dec 20, 2026 at 03:38:26PM +0000, David Maximiliano Hermitte wrote:
> In kirkwood_disable_mbus_error_propagation(), ioremap() is not checked
> for NULL before readl()/writel(), and the mapping is never released with
> iounmap().
> 
> Return early with WARN_ON() if ioremap() fails, and call iounmap() after
> updating the register.

As the comment above this code says, if this fails the system is
likely to be dead in the near future. So in practice, this never
fails, otherwise there would of been reports of problems in the last
17 years since the code was added.

   Andrew
