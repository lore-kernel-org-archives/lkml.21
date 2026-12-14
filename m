Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227675;
	b=Sa2yN0/vYY2hwMCK+2MEXPmhs9QIL2qbe9uGxE93cNE5ALLNEwYoGGcSfMXweMTEUdQI
	 OqTD8VNTbTPl6N6AZme4yS/UAT668ftMdW+rPYsEy96j926/+aBpgrzQZISoq94Ssd5af
	 rjNOL9Y+weL09Htu92q0U5d16ONDLjpryqKrNnmYoklhOw20urWSgFq9+icdmxY4pALfT
	 m5qa0aOB9uGM/OOb/PLjKwakgDg3a+jNUfkUSXdxIc5YAlGVhln+HUwFEbzzs54TV+jHr
	 UA4rKBCjb3SuCp8RSMQbwLkSgXTxy/BssG3+nqVCfSmei3OGOtKDIV/iJOlPLONJJCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227675;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=cl1ACdSGz7hTFzbqOoxqqbA4lN2KknwcXJ+nrD9/inQ=;
	b=HJWGylMX8c26h3Fa3uogt2zUWhpdVqgflTim40OoRGWfq+u2KwpKj7Fv4svadFvqgZGS
	 bokXRRvPP1tS9UqR7Y87dIphIkaRVTzT8teeqlL0HP+wHgtWdYeUKGtN+TCZ6qIoQBEX9
	 o4LAXHNudcy0jLnQbqo0KibyCLGZye0MAfhIy38uzUjc9qlkwhKy3G44PdiHoLo0j1qnb
	 PxbVHHuFLbWZrREpFdRGUf2WHc1JDVc86yh8APzPvYOwpqzFfKadg/MzEV5o9tbv4ISRG
	 Qwel5B/AenBVNRPmWxr02mrkmyPgIOzN0O9lVRQsstZrSwuyuaU7+thkGTAxEsUrJjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=k9+B13mH;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97630606A31D;
	Mon, 14 Dec 2026 05:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97630606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=k9+B13mH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797227672;
	bh=cl1ACdSGz7hTFzbqOoxqqbA4lN2KknwcXJ+nrD9/inQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k9+B13mHBuaN4fey7EEKzJ16D14WRPGlcJgsBBNQmXnhYmKS+mraYCt9wJD5siQKK
	 /lG58XrHid2cPPwog1x9UqhRmu4Jo0PYQZpYE8Z6XHuvCQ7hd3xiEmPk5cz51sJ+ZD
	 BWizy9rVEnmOhSlKjh0w3wlgdRi+2QNnAyfTTHGCb33cHvJslQeO3Q77IsIj5ZbYLx
	 xIkdYcirtzkNI0G1A+V5lf8jWFn4Gp5ous6agTd8rk0rLzmLqc3auKbgreaiWDJLZm
	 e8T3oWfVA3dD0+pHZ3kzAyJpQSvJJ4yN/cYzpctun3C0zkWla6ACKh0B1KwMMjdCZX
	 rEjVPhPdg3psQ==
Received: from [192.168.12.105] (unknown [159.196.139.42])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 9708E61A53;
	Mon, 14 Dec 2026 13:54:30 +0800 (AWST)
Message-ID: <7252c983dea8c893481aeba8e6ab3bcd49e3852c.camel@codeconstruct.com.au>
Subject: Re: [PATCH net-next v2 1/3] net: mctp: i3c: read drvdata under
 busdevs_lock in mctp_i3c_remove()
From: Matt Johnston <matt@codeconstruct.com.au>
To: felixmarti@microsoft.com, Jeremy Kerr <jk@codeconstruct.com.au>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet	 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni	 <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Sam Agazaryan
 <samagazaryan@google.com>,  Frank Li <Frank.Li@nxp.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, 	linux-i3c@lists.infradead.org,
 netdev@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 13:54:30 +0800
In-Reply-To: <20261213-net-mctp-i3c-v2-1-f9e8ad8b04b0@microsoft.com>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
	 <20261213-net-mctp-i3c-v2-1-f9e8ad8b04b0@microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-13 at 13:21 +0100, Felix Marti via B4 Relay wrote:
> From: Felix Marti <felixmarti@microsoft.com>
>=20
> mctp_i3c_remove() reads the drvdata before taking busdevs_lock. An
> I3C_NOTIFY_BUS_REMOVE for the same bus also removes the device, under
> busdevs_lock: mctp_i3c_remove_device() clears the drvdata and frees mi.
> If that runs between the read and mutex_lock(), mctp_i3c_remove() uses
> the freed mi.
>=20
> The I3C core sends the bus remove notify before it unregisters the
> devices, from the same thread, so the two only overlap when the driver
> is unbound from the device at the same time. One example is unloading
> mctp-i3c: i3c_driver_unregister() runs mctp_i3c_remove() while the bus
> notifier is still registered, so the controller can be removed
> concurrently.
>=20
> Read the drvdata after taking busdevs_lock. The notify path clears it
> under the same lock, so it is either still valid or already NULL.
>=20
> Found during an AI-assisted code audit (GitHub Copilot), which also
> drafted the fix. I checked the ordering by inspection and compile-tested
> the change with W=3D1. I have not reproduced the concurrent unbind and
> have not tested on hardware.
>=20
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>

Thanks.
Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>

> ---
>  drivers/net/mctp/mctp-i3c.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
>=20
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index 978238434c0d..f21ef8d82c30 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -332,16 +332,15 @@ __must_hold(&busdevs_lock)
> =20
>  static void mctp_i3c_remove(struct i3c_device *i3c)
>  {
> -	struct mctp_i3c_device *mi =3D i3cdev_get_drvdata(i3c);
> +	struct mctp_i3c_device *mi;
> =20
> -	/* We my have received a Bus Remove notify prior to device remove,
> -	 * so mi will already be removed.
> +	/* A Bus Remove notify may have already removed and freed mi. Read
> +	 * drvdata under busdevs_lock so that cannot happen after the check.
>  	 */
> -	if (!mi)
> -		return;
> -
>  	mutex_lock(&busdevs_lock);
> -	mctp_i3c_remove_device(mi);
> +	mi =3D i3cdev_get_drvdata(i3c);
> +	if (mi)
> +		mctp_i3c_remove_device(mi);
>  	mutex_unlock(&busdevs_lock);
>  }
> =20
