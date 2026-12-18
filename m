Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600315;
	b=xOj81WU/bTBOLoa4HldUAeruBEoQhWXty8msgkQyD0afBKMXAvIaLl5zhIXaabX0zmkv
	 mHQiuPHcvx/IyY//vEZQFN66GFdb3sI3buc9uQC5gtZZpiBMpbBC3xuXT9KpFD6htoGGz
	 G4O1AhfY6X8HV/c2a2dRYfN7zbI5eM2X4G4SEhi3bmnfVz/RwcKs5WGUjBVW8Chds+17t
	 nn28TQClnVnp/SF0bEgGiTD13LIUixhjDdXdrPq3j4FfzGBs0QcXaAfXGjckwXrxAsRZ8
	 AkkSpRH52dMNHyPz0m0ahMZ9vkbsL7ZnueM5+qGQEq1QUlq01glclq35NVyLxyeckhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600315;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=zXQg+FbPOr+zibYYgECRrQa+g5O4ooP3d7QLyu10bxs=;
	b=E0r3RYP/LbTXEEFLE230prmRzf1c/FH5R8tJl4R3cj1kvcgt7hu35d/TTGQWEq21a8mT
	 Yl9iecoUDiZaeskF/py9ikZ68NPeIs7+J0h7QW8aCsO51JyZ2YZNItyST5JxkrWmbaS3g
	 TNNnRKBAwMnJ/9kbXOvDxm7KSylZUdwsiP794WkrSAEwcgqaHjvEw4V0cmpch16QMmiEa
	 xiRZcl9XuKqPm7anaJtQSJxBUHoGl1P2GTpKbMw59Dml4UlNOW1H7ZIqKjYXRV/+/+UMV
	 ln4ERN8b1HFZLGv1RSS79UQRQNLyWzbMypQ/ftM8p+KH+9LFrBj4J+8Tszk8SguQgYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TC0mfJo2;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B62606A331;
	Fri, 18 Dec 2026 13:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B62606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TC0mfJo2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=zXQg+FbPOr+zibYYgECRrQa+g5O4ooP3d7QLyu10bxs=; b=TC0mfJo21ThHK9ak7m8MSlmJF4
	kL1nvhl0Xy632Yvl2zS7KXN5Zx599uHv4n3FnFD1Hysd8m/fTawH5NrL7ggbSB7TutD0X1ey4vsuH
	kO6suaWORB2s59bMdqDWjkvKyeP76ungyiKcT2UUmVVRfbPfHSNeeVnrLQdMMb9KPOyw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeXxA-005thX-I2; Fri, 18 Dec 2026 14:24:56 +0100
Date: Fri, 18 Dec 2026 14:24:56 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 12/13] net: ftgmac100: Guard optional SCU reset and
 handle reset failure safely
Message-ID: <c20629ea-e5f5-4b8e-add9-ada37a024065@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-13-william@wkennington.com>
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
In-Reply-To: <20261218085656.3904602-13-william@wkennington.com>

> +static int ftgmac100_pulse_scu_reset(struct ftgmac100 *priv)
> +{
> +	int err, status;
> +
> +	/* Skip SCU reset when no reset line exists or when this MAC hosts
> +	 * an embedded MDIO bus sharing the MAC reset domain.
> +	 */
> +	if (!priv->rst || priv->mii_bus)
> +		return 0;
> +
> +	err = reset_control_assert(priv->rst);
> +	if (err) {
> +		dev_err(priv->dev, "Failed to assert mac reset (%d)\n", err);
> +		return err;
> +	}
> +	usleep_range(10000, 20000);
> +	err = reset_control_deassert(priv->rst);
> +	if (err) {
> +		priv->scu_reset_failed = true;
> +		dev_err(priv->dev, "Failed to deassert mac reset (%d)\n", err);
> +		return err;
> +	}
> +
> +	err = read_poll_timeout(reset_control_status, status, status <= 0,
> +				10, 1000, false, priv->rst);

This seems like a reset controller bug.

/**
 * reset_control_deassert - deasserts the reset line
 * @rstc: reset controller
 *
 * After calling this function, the reset is guaranteed to be deasserted.

It is pointless to poll if it is guaranteed to be deasserted.

   Andrew
